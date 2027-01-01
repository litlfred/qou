from motion import *
import time
T0=time.time()
def go(s,n,A,B,D,Vs):
    for V in Vs: print(f"{s:16s} n={n} V/K={V:5.1f} E/K={run(n,A,B,D,[V])[0]:9.4f} [{time.time()-T0:.0f}s]",flush=True)
go("A=2",8,2,*model(2,2,0,1,0),[5,6,7,8,9,10,12,14])
go("A=4 B3",6,4,*b3(4),[5,6,7,8]); go("A=4 B2 S=0",5,4,*model(4,0,0,1,0),[8,9,10,12,14,17,20,25]); 
go("A=4 B2 S=2",5,4,*model(4,4,0,1,0),[17,20,25]); go("A=5 B3",4,5,*five(),[8,12]); go("A=4 B2 S=0",6,4,*model(4,0,0,1,0),[10,14]); go("A=4 B3",7,4,*b3(4),[6,7])
