# Generator for QOU/BringsSurface/BringH1Standard.lean: runs the model + certificate
# computations (exact rational arithmetic, no floats) and splices the packed tables in.
import subprocess, sys, os
here=os.path.dirname(os.path.abspath(__file__))
for s in ("step2.py","step3.py","gentab2.py"):
    subprocess.run([sys.executable,os.path.join(here,s)],cwd=here,check=True,stdout=subprocess.DEVNULL)
t=open(os.path.join(here,"template.lean")).read()
tabs=open(os.path.join(here,"tables2.inc")).read()
rest=open(os.path.join(here,"rest.lean")).read() if os.path.exists(os.path.join(here,"rest.lean")) else ""
out=t.replace("--@@TABLES@@",tabs).replace("--@@REST@@",rest)
open(sys.argv[1],"w").write(out)
