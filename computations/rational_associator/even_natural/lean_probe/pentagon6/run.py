import subprocess,resource,time,os,sys
from concurrent.futures import ThreadPoolExecutor
env=os.environ.copy()
def comp(mod):
    src=f"src/P6/{mod}.lean"; o=f"out/P6/{mod}"
    if os.path.exists(o+".olean"): return (mod,0,0,0,"cached")
    t=time.time()
    p=subprocess.Popen(["bash","-c",f"ulimit -v 14000000; exec lean -s 65536 --root=src {src} -o {o}.olean -i {o}.ilean"],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    out,_=p.communicate()
    _,status,ru=os.wait4(p.pid,0) if False else (0,0,None)
    return (mod,p.returncode,int(time.time()-t),0,out[-500:])
lits=[f[:-5] for f in os.listdir("src/P6") if f.startswith("L_")]
with ThreadPoolExecutor(3) as ex:
    for r in ex.map(comp,lits):
        if r[1]!=0: print("LITFAIL",r,flush=True)
print("lits done",flush=True)
for c in open("checks.txt").read().split():
    t=time.time()
    p=subprocess.run(["python3","-c",f"""
import subprocess,resource,sys
p=subprocess.run(["lean","-s","65536","--root=src","src/P6/C_{c}.lean","-o","out/P6/C_{c}.olean","-i","out/P6/C_{c}.ilean"],capture_output=True,text=True)
r=resource.getrusage(resource.RUSAGE_CHILDREN)
print(p.returncode, r.ru_maxrss//1024, (p.stdout+p.stderr)[-300:].replace(chr(10),' '))
"""],capture_output=True,text=True)
    print(c,int(time.time()-t),"s",p.stdout.strip(),flush=True)
