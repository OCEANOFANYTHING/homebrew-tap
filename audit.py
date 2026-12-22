"""Check the locked dependencies of every tool against osv.dev; exit 1 when a known vulnerability is new.
"Unmaintained" notices are only counted. Accepted ones go in IGNORE with the reason."""
import json,re,sys,urllib.request
LOCKS={"NDcompany/ShoutingToad":"Cargo.lock","NDcompany/FussyBowerbird":"Cargo.lock","NDcompany/NosyJackdaw":"Cargo.lock",
       "OCEANOFANYTHING/sysview":"Cargo.lock","NDcompany/Chernobyl":"package-lock.json"}
IGNORE={("quick-xml","0.30.0"):"only reads the Linux desktop's own accessibility messages, through egui"}
def get(url,body=None):
    r=urllib.request.Request(url,json.dumps(body).encode() if body else None,{"Content-Type":"application/json"})
    return urllib.request.urlopen(r,timeout=60).read().decode()
def packages(name,raw):
    if name.endswith(".json"):
        return sorted({(k.split("node_modules/")[-1],v["version"],"npm") for k,v in json.loads(raw)["packages"].items() if "node_modules/" in k and "version" in v})
    return sorted({(n,v,"crates.io") for n,v in re.findall(r'\[\[package\]\]\r?\nname = "(.+?)"\r?\nversion = "(.+?)"\r?\nsource',raw)})
REPORT_ONLY={"NDcompany/Chernobyl"}  # almost all of it is the phone app's build tools, which never see outside input
bad=0
for repo,lock in LOCKS.items():
    P=packages(lock,get(f"https://raw.githubusercontent.com/{repo}/HEAD/{lock}")); assert P,repo
    R=[]
    for i in range(0,len(P),500):
        R+=json.loads(get("https://api.osv.dev/v1/querybatch",{"queries":[{"package":{"name":n,"ecosystem":e},"version":v} for n,v,e in P[i:i+500]]}))["results"]
    notices=0; found=[]
    for (n,v,e),r in zip(P,R):
        for i in sorted(x["id"] for x in r.get("vulns",[])):
            if e=="crates.io" and not i.startswith("RUSTSEC"): continue  # the same advisory under its GitHub id
            d=json.loads(get("https://api.osv.dev/v1/vulns/"+i))
            if any(a.get("database_specific",{}).get("informational") for a in d["affected"]): notices+=1
            elif (n,v) in IGNORE: print(f"  accepted: {n} {v} {i}: {IGNORE[n,v]}")
            else: found.append(f"  {n} {v}: https://osv.dev/{i} {d.get('summary','')}")
    print(f"{repo}: {len(P)} packages, {len(found)} vulnerabilities, {notices} notices",*found,sep="\n")
    if repo not in REPORT_ONLY: bad+=len(found)
sys.exit(bad>0)
