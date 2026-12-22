"""Regenerate Formula/ (Homebrew) and bucket/ (Scoop) from the latest GitHub releases."""
import json
import os
import urllib.request
from pathlib import Path

ROOT = Path(__file__).parent
TOOLS = [
    {
        "name": "shouting-toad", "cls": "ShoutingToad", "repo": "NDcompany/ShoutingToad", "license": "AGPL-3.0-or-later",
        "desc": "SEO crawler that audits websites, as a desktop app and a command",
        "home": "https://ndcompany.in/open-source/shoutingtoad",
        "mac_arm": "shouting-toad-aarch64-apple-darwin.tar.gz", "mac_intel": "shouting-toad-x86_64-apple-darwin.tar.gz",
        "linux_intel": "shouting-toad-x86_64-unknown-linux-gnu.tar.gz",
        "win": "shouting-toad-x86_64-pc-windows-msvc.zip",
        "scoop": {"bin": [["shouting-toad.com", "shouting-toad"]], "shortcuts": [["shouting-toad.exe", "ShoutingToad"]]},
    },
    {
        "name": "fussybowerbird", "cls": "Fussybowerbird", "repo": "NDcompany/FussyBowerbird", "license": "MIT",
        "desc": "Renders and checks cover images written in HTML and SVG",
        "home": "https://github.com/NDcompany/FussyBowerbird",
        "mac_arm": "fussybowerbird-aarch64-apple-darwin.tar.gz", "mac_intel": "fussybowerbird-x86_64-apple-darwin.tar.gz",
        "linux_arm": "fussybowerbird-aarch64-unknown-linux-gnu.tar.gz",
        "linux_intel": "fussybowerbird-x86_64-unknown-linux-gnu.tar.gz",
        "win": "fussybowerbird-x86_64-pc-windows-msvc.zip",
        "caveats": "fussybowerbird uses the Chrome, Chromium or Edge already on your computer.",
        "scoop": {"bin": "fussybowerbird.exe"},
    },
    {
        "name": "sysview", "cls": "Sysview", "repo": "OCEANOFANYTHING/sysview", "license": "MIT",
        "desc": "System stats in the terminal, a web dashboard and Prometheus metrics",
        "home": "https://oceanofanything.github.io/sysview/",
        "mac_arm": "sysview-mac-universal", "mac_intel": "sysview-mac-universal",
        "linux_arm": "sysview-linux-aarch64-musl", "linux_intel": "sysview-linux-x86_64-musl",
        "win": "sysview-windows-x86_64.exe",
        "scoop": {"bin": "sysview.exe"},
    },
]


def latest(repo):
    req = urllib.request.Request(f"https://api.github.com/repos/{repo}/releases/latest")
    if os.environ.get("GH_TOKEN"):
        req.add_header("Authorization", "Bearer " + os.environ["GH_TOKEN"])
    release = json.load(urllib.request.urlopen(req, timeout=30))
    files = {a["name"]: (a["browser_download_url"], a["digest"].removeprefix("sha256:")) for a in release["assets"]}
    return release["tag_name"].removeprefix("v"), files


def formula(tool, version, files):
    def block(system, arms):
        out = [f"  on_{system} do"]
        for cpu, key in arms:
            if key in tool:
                url, sha = files[tool[key]]
                out += [f"    on_{cpu} do", f'      url "{url}"', f'      sha256 "{sha}"', "    end"]
        return out + ["  end", ""]

    single_file = not tool["mac_arm"].endswith(".gz")
    install = f'bin.install Dir["{tool["name"]}*"].first => "{tool["name"]}"' if single_file else f'bin.install "{tool["name"]}"'
    lines = [
        f"class {tool['cls']} < Formula", f'  desc "{tool["desc"]}"', f'  homepage "{tool["home"]}"',
        f'  version "{version}"', f'  license "{tool["license"]}"', "",
        *block("macos", [("arm", "mac_arm"), ("intel", "mac_intel")]),
        *block("linux", [("arm", "linux_arm"), ("intel", "linux_intel")]),
        "  def install", f"    {install}", "  end", "",
    ]
    if "caveats" in tool:
        lines += ["  def caveats", f'    "{tool["caveats"]}"', "  end", ""]
    lines += ["  test do", f'    assert_match version.to_s, shell_output("#{{bin}}/{tool["name"]} --version")', "  end", "end", ""]
    return "\n".join(lines)


def manifest(tool, version, files):
    url, sha = files[tool["win"]]
    if url.endswith(".exe"):
        url += f"#/{tool['name']}.exe"
    return json.dumps({
        "version": version, "description": tool["desc"], "homepage": tool["home"], "license": tool["license"],
        "architecture": {"64bit": {"url": url, "hash": sha}}, **tool["scoop"],
        "checkver": {"github": f"https://github.com/{tool['repo']}"},
        "autoupdate": {"architecture": {"64bit": {"url": url.replace(version, "$version")}}},
    }, indent=4) + "\n"


for folder in ("Formula", "bucket"):
    (ROOT / folder).mkdir(exist_ok=True)
for tool in TOOLS:
    version, files = latest(tool["repo"])
    (ROOT / "Formula" / f"{tool['name']}.rb").write_text(formula(tool, version, files), encoding="utf-8", newline="\n")
    (ROOT / "bucket" / f"{tool['name']}.json").write_text(manifest(tool, version, files), encoding="utf-8", newline="\n")
    print(tool["name"], version)
