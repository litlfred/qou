from motion import *
import time
Vs=[6,7,8,9,10,12,14,20,30]; f=lambda r:" ".join(f"{x:9.4f}" for x in r)
print("V/K                      "+" ".join(f"{v:9d}" for v in Vs))
T0=time.time()
def show(s,n,r): print(f"{s:22s} n={n:2d}",f(r),f"[{time.time()-T0:.0f}s]",flush=True)
print("E/K at total momentum 0 on a torus of side n (every step projected back on the antisymmetric sector)")
for n in(4,5,6,7,16): show("A=2",n,run(n,2,*model(2,2,0,1,0),Vs,250))
for n in(4,6,8): show("A=3 B3",n,run(n,3,*b3(3),Vs))
for n in(4,5): show("A=4 B3 S=0 T=0",n,run(n,4,*b3(4),Vs))
for nm,x in(("B2",0),("B4",.736)):
    for S2 in(1,3): show(f"A=3 {nm} S={S2}/2 T=1/2",6,run(6,3,*model(3,S2,1,1,x),Vs))
    for S2 in(0,2,4): show(f"A=4 {nm} S={S2//2} T=0",4,run(4,4,*model(4,S2,0,1,x),Vs))
for n in(3,): show("A=4 B3 S=0 T=0",n,run(n,4,*b3(4),Vs)); show("A=5 B3",n,run(n,5,*five(),Vs))
