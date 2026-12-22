"""Write winget manifests for a release: winget.py <tool> <outdir>"""
import io,json,os,subprocess,sys
T={"ShoutingToad":dict(repo="NDcompany/ShoutingToad",id="NDCompany.ShoutingToad",name="ShoutingToad SEO Spider",lic="AGPL-3.0-or-later",asset="ShoutingToad-Setup-x64.exe",moniker="shoutingtoad",
 short="Free, open-source SEO crawler that audits websites, as a desktop app and a command",tags=["accessibility","audit","crawler","seo","spider","website"],home="https://ndcompany.in/open-source/shoutingtoad"),
"sysview":dict(repo="OCEANOFANYTHING/sysview",id="NDCompany.sysview",name="sysview",lic="MIT",asset="sysview-windows-x86_64.exe",moniker="sysview",cmd="sysview",
 short="System stats in the terminal, a web dashboard and Prometheus metrics, in one binary",tags=["cli","dashboard","monitoring","prometheus","system-monitor"],home="https://oceanofanything.github.io/sysview/"),
"FussyBowerbird":dict(repo="NDcompany/FussyBowerbird",id="NDCompany.FussyBowerbird",name="FussyBowerbird",lic="MIT",asset="fussybowerbird-x86_64-pc-windows-msvc.zip",moniker="fussybowerbird",cmd="fussybowerbird",inner="fussybowerbird.exe",
 short="Renders and checks cover images written in HTML and SVG",tags=["cli","cover","html","image","svg"],home="https://github.com/NDcompany/FussyBowerbird")}
t=T[sys.argv[1]]; out=sys.argv[2]
r=json.loads(subprocess.check_output(["gh","api",f"repos/{t['repo']}/releases/latest"]))
v=r["tag_name"].lstrip("v"); a=next(x for x in r["assets"] if x["name"]==t["asset"]); S="1.28.0"
d=os.path.join(out,"manifests","n","NDCompany",t["id"].split(".")[1],v); os.makedirs(d,exist_ok=True)
def w(kind,suffix,body):
    head=f"# yaml-language-server: $schema=https://aka.ms/winget-manifest.{kind}.{S}.schema.json\n\nPackageIdentifier: {t['id']}\nPackageVersion: {v}\n"
    io.open(os.path.join(d,t["id"]+suffix+".yaml"),"w",encoding="utf-8",newline="\n").write(head+body+f"ManifestType: {kind}\nManifestVersion: {S}\n")
w("version","","DefaultLocale: en-US\n")
if "cmd" not in t: inst="InstallerType: inno\nScope: user\nInstallModes:\n- interactive\n- silent\n- silentWithProgress\nUpgradeBehavior: install\nFileExtensions:\n- shoutingtoad\n"
elif "inner" in t: inst=f"InstallerType: zip\nNestedInstallerType: portable\nNestedInstallerFiles:\n- RelativeFilePath: {t['inner']}\n  PortableCommandAlias: {t['cmd']}\n"
else: inst=f"InstallerType: portable\nCommands:\n- {t['cmd']}\n"
extra="  InstallerSwitches:\n    Custom: /CURRENTUSER\n" if "cmd" not in t else ""
w("installer",".installer",inst+f"ReleaseDate: {r['published_at'][:10]}\nInstallers:\n- Architecture: x64\n  InstallerUrl: {a['browser_download_url']}\n  InstallerSha256: {a['digest'][7:].upper()}\n"+extra)
w("defaultLocale",".locale.en-US",f"PackageLocale: en-US\nPublisher: N&D Co.\nPublisherUrl: https://ndcompany.in\nPublisherSupportUrl: https://github.com/{t['repo']}/issues\nPackageName: {t['name']}\nPackageUrl: {t['home']}\nLicense: {t['lic']}\nLicenseUrl: https://github.com/{t['repo']}/blob/HEAD/LICENSE\nShortDescription: {t['short']}\nMoniker: {t['moniker']}\nTags:\n"+"".join(f"- {x}\n" for x in t["tags"])+f"ReleaseNotesUrl: {r['html_url']}\n")
print(d)
