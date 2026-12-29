from five_b4 import *
T0=time.time();b5=-2/3
def p(s,x): print(f"{s:34s} E/K={x[0]:9.4f} steps {x[1]} [{time.time()-T0:.0f}s]",flush=True)
B=[(4,4,4),(4,4,5),(4,5,5),(5,5,5)]
for nm,r in(("B2",0),("B4",.736),("B5",b5)):
    for V in(8,9,10):
        for b in B: p(f"A=4 {nm} V={V} box {b}",run(b,4,V,r,tol=1e-4))
for V in(9,10):
    for A in(2,3,4):
        for b in((4,4,4),(5,5,5),(6,6,6))[:3 if A<4 else 2]: p(f"{A} neutrons B4 V={V} box {b}",neutrons(b,A,V,.736)); p(f"{A} neutrons B5 V={V} box {b}",neutrons(b,A,V,b5))
for nm,r,V in(("B5",b5,9),("B4",.736,9),("B4",.736,8),("B2",0,9),("B5",b5,8)): p(f"A=5 {nm} V={V} box (4,4,4)",run(4,5,V,r,tol=3e-3))
for nm,r,V in(("B4",.736,9),("B5",b5,9)): p(f"A=5 {nm} V={V} box (4,4,5)",run((4,4,5),5,V,r,tol=3e-3))
