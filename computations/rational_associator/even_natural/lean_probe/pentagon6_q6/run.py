import subprocess,time,os,resource,sys
def comp(mod):
    src=f"src/Q6/{mod}.lean"; o=f"out/Q6/{mod}"
    if os.path.exists(o+".olean"): return (mod,0,"0 cached")
    t=time.time()
    code=f"""
import subprocess,resource
p=subprocess.run(["bash","-c","ulimit -s unlimited; exec lean -s 1000000 --root=src {src} -o {o}.olean -i {o}.ilean"],capture_output=True,text=True)
r=resource.getrusage(resource.RUSAGE_CHILDREN)
print(p.returncode, r.ru_maxrss//1024, (p.stdout+p.stderr)[-400:].replace(chr(10),' '))
"""
    p=subprocess.run(["python3","-c",code],capture_output=True,text=True)
    return (mod,int(time.time()-t),p.stdout.strip())
print(*comp("Lits"),flush=True)
for c in open("checks.txt").read().split():
    print(*comp(c),flush=True)
print(*comp("Assemble"),flush=True)
print("ALL DONE",flush=True)
