"""Compile the generated modules one at a time (never two kernel checks at once on 15 GB).

usage: python3 run.py Lits checks.txt      # after gen.lean
       python3 run.py ELits echecks.txt    # after gen2.lean
Skips modules whose .olean exists; prints module, seconds, exit code, peak MB, output tail.
"""
import subprocess, time, os, sys
first, listfile = sys.argv[1], sys.argv[2]
mods = [first] + [l.strip() for l in open(listfile) if l.strip()]
os.makedirs("out/L6", exist_ok=True)
for mod in mods:
    o = f"out/L6/{mod}"
    if os.path.exists(o + ".olean"):
        continue
    t = time.time()
    code = f"""
import subprocess,resource
p=subprocess.run(["bash","-c","ulimit -s unlimited; exec lean -s 1000000 --root=src src/L6/{mod}.lean -o {o}.olean.tmp -i {o}.ilean"],capture_output=True,text=True)
r=resource.getrusage(resource.RUSAGE_CHILDREN)
print(p.returncode, r.ru_maxrss//1024, (p.stdout+p.stderr)[-800:].replace(chr(10),' '))
"""
    p = subprocess.run(["python3", "-c", code], capture_output=True, text=True)
    out = p.stdout.strip()
    if out.startswith("0 ") and os.path.exists(o + ".olean.tmp"):
        os.rename(o + ".olean.tmp", o + ".olean")
    print(mod, int(time.time() - t), out, flush=True)
print("ALL DONE", flush=True)
