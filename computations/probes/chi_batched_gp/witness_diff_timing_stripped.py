"""P2 helper: compare two witness JSONs with wall-clock and provenance fields removed (preregistration P2)."""
import json,re,sys
T=re.compile(r'(_sec|_secs|_s|_ms|elapsed.*|computedAt|timestamp|speedup.*|durationMs|duration.*|wall.*|generated.*|.*_time.*|runtime.*|commitSha|scriptCommitSha|scriptHash|cache_path|engineVersion|environment|.*_secs|.*seconds)$',re.I)
def strip(x):
    if isinstance(x,dict): return {k:strip(v) for k,v in x.items() if not T.match(k)}
    if isinstance(x,list): return [strip(v) for v in x]
    return x
a,b=(strip(json.load(open(f))) for f in sys.argv[1:3])
if a==b: print("IDENTICAL (timing stripped)"); sys.exit(0)
def walk(x,y,p=""):
    if type(x)!=type(y): print("DIFF",p,str(x)[:80],"|",str(y)[:80]); return
    if isinstance(x,dict):
        for k in set(x)|set(y):
            if k not in x or k not in y: print("KEY",p+"/"+k)
            else: walk(x[k],y[k],p+"/"+k)
    elif isinstance(x,list):
        if len(x)!=len(y): print("LEN",p,len(x),len(y)); return
        for i,(u,v) in enumerate(zip(x,y)): walk(u,v,f"{p}[{i}]")
    elif x!=y: print("DIFF",p,str(x)[:80],"|",str(y)[:80])
walk(a,b); sys.exit(1)
