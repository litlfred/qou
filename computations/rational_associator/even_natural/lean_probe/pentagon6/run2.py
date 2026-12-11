import subprocess,time,os,resource
from concurrent.futures import ThreadPoolExecutor
def comp(mod, lim=True):
    src=f"src/P6/{mod}.lean"; o=f"out/P6/{mod}"
    if os.path.exists(o+".olean"): return (mod,0,"0 cached")
    t=time.time()
    code=f"""
import subprocess,resource
p=subprocess.run(["lean","-s","65536","--root=src","{src}","-o","{o}.olean","-i","{o}.ilean"],capture_output=True,text=True)
r=resource.getrusage(resource.RUSAGE_CHILDREN)
print(p.returncode, r.ru_maxrss//1024, (p.stdout+p.stderr)[-300:].replace(chr(10),' '))
"""
    p=subprocess.run(["python3","-c",code],capture_output=True,text=True)
    return (mod,int(time.time()-t),p.stdout.strip())
lits=sorted(f[:-5] for f in os.listdir("src/P6") if f.startswith("L_"))
with ThreadPoolExecutor(3) as ex:
    for r in ex.map(comp,lits):
        if not r[2].startswith("0 "): print("LIT",r,flush=True)
print("lits done",flush=True)
checks=["C_"+c for c in open("checks.txt").read().split() if c!="Fin"]
with ThreadPoolExecutor(1) as ex:
    for r in ex.map(comp,checks):
        print(*r,flush=True)
print(*comp("C_Fin"),flush=True)
print(*comp("Assemble"),flush=True)
print("ALL DONE",flush=True)
