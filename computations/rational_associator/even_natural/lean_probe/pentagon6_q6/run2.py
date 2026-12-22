import subprocess,time,os,resource
def comp(mod):
    src=f"src/Q6/{mod}.lean"; o=f"out/Q6/{mod}"
    t=time.time()
    code=f"""
import subprocess,resource
p=subprocess.run(["bash","-c","ulimit -s unlimited; exec lean -s 1000000 --root=src {src} -o {o}.olean -i {o}.ilean"],capture_output=True,text=True)
r=resource.getrusage(resource.RUSAGE_CHILDREN)
print(p.returncode, r.ru_maxrss//1024, (p.stdout+p.stderr)[-1500:].replace(chr(10),' '))
"""
    p=subprocess.run(["python3","-c",code],capture_output=True,text=True)
    return (mod,int(time.time()-t),p.stdout.strip())
for m in ["Lits2"]+[f"C348p{k}" for k in range(8)]+["C348n","C366","C368","Assemble","Bridge"]:
    print(*comp(m),flush=True)
print("ALL DONE",flush=True)
