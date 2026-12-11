import subprocess,json,datetime as D,sys,collections
from concurrent.futures import ThreadPoolExecutor
def p(s):return D.datetime.strptime(s,"%Y-%m-%dT%H:%M:%SZ") if s else None
def g(u):
    r=subprocess.run(["gh","api",u],capture_output=True,text=True)
    try:return json.loads(r.stdout)
    except:return {}
repo=sys.argv[1]
runs=[]
for pg in range(1,6):
    runs+=g(f"repos/litlfred/{repo}/actions/runs?per_page=100&page={pg}&created=>2026-12-03").get("workflow_runs",[])
runs=[r for r in runs if r["conclusion"]!="skipped"]
print(repo,"non-skipped runs",len(runs),"oldest",min(r["created_at"] for r in runs))
def jobs(r):return r,g(f"repos/litlfred/{repo}/actions/runs/{r['id']}/jobs?per_page=100").get("jobs",[])
tot=collections.defaultdict(lambda:[0,0.0,0.0])
agg=collections.defaultdict(lambda:{"n":0,"q":[],"d":[],"c":collections.Counter()})
with ThreadPoolExecutor(8) as ex:
    for r,js in ex.map(jobs,runs):
        for j in js:
            a=agg[(r["name"],j["name"][:45])];a["n"]+=1;a["c"][j["conclusion"]]+=1
            if j["started_at"] and j["completed_at"]:
                t=tot[j["conclusion"]];t[0]+=1;t[1]+=(p(j["completed_at"])-p(j["started_at"])).total_seconds();t[2]+=(p(j["started_at"])-p(j["created_at"])).total_seconds()
            if j["started_at"] and j["created_at"]:
                a["q"].append((p(j["started_at"])-p(j["created_at"])).total_seconds())
                if j["completed_at"]:a["d"].append((p(j["completed_at"])-p(j["started_at"])).total_seconds())
print("TOT",{k:(v[0],round(v[1]/3600,1),round(v[2]/3600,2)) for k,v in tot.items()})
