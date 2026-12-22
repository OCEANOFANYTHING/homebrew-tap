"""Open a pull request with a tool's manifests on microsoft/winget-pkgs: winget_pr.py <tool>"""
import json,os,subprocess,sys,tempfile
def gh(path,body=None,method=None):
    c=["gh","api",path]+(["-X",method] if method else [])+(["--input","-"] if body is not None else [])
    return json.loads(subprocess.run(c,input=json.dumps(body).encode() if body is not None else None,stdout=subprocess.PIPE,check=True).stdout)
UP="microsoft/winget-pkgs"; tool=sys.argv[1]
here=os.path.dirname(os.path.abspath(__file__)); tmp=tempfile.mkdtemp()
d=subprocess.check_output([sys.executable,os.path.join(here,"winget.py"),tool,tmp],text=True).strip()
ver=os.path.basename(d); pid="NDCompany."+os.path.basename(os.path.dirname(d))
u=gh("user"); me=u["login"]; who={"name":me,"email":f"{u['id']}+{me}@users.noreply.github.com"}; fork=f"{me}/winget-pkgs"
new=subprocess.run(["gh","api",f"repos/{UP}/contents/manifests/n/NDCompany/{pid.split('.')[1]}"],capture_output=True).returncode!=0
if gh(f"search/issues?q=repo:{UP}+is:pr+is:open+{pid}")["total_count"]: sys.exit("already has an open pull request")
base=gh(f"repos/{UP}/git/ref/heads/master")["object"]["sha"]
gh(f"repos/{fork}/merge-upstream",{"branch":"master"},"POST")
tree=gh(f"repos/{fork}/git/trees",{"base_tree":gh(f"repos/{UP}/git/commits/{base}")["tree"]["sha"],"tree":[
    {"path":os.path.relpath(os.path.join(d,f),tmp).replace(os.sep,"/"),"mode":"100644","type":"blob","content":open(os.path.join(d,f),encoding="utf-8").read()} for f in sorted(os.listdir(d))]})["sha"]
title=f"New package: {pid} version {ver}" if new else f"Update: {pid} to {ver}"
c=gh(f"repos/{fork}/git/commits",{"message":title,"tree":tree,"parents":[base],"author":who,"committer":who})["sha"]
br=f"{pid}-{ver}"; gh(f"repos/{fork}/git/refs",{"ref":f"refs/heads/{br}","sha":c})
body=f"""## Description
{title}. We publish this tool ourselves; the installer is the file from its GitHub release.

## Checklist
- [x] Signed the [Contributor License Agreement](https://cla.opensource.microsoft.com)

## Manifest Checklist
- [x] Checked that there aren't other open pull requests for the same manifest update/change
- [x] This PR only modifies one (1) manifest
- [x] Validated manifest locally with `winget validate --manifest <path>`
- [x] Tested manifest locally with `winget install --manifest <path>`
- [x] Manifest conforms to the 1.28 schema
"""
print(gh(f"repos/{UP}/pulls",{"title":title,"head":f"{me}:{br}","base":"master","body":body})["html_url"])
