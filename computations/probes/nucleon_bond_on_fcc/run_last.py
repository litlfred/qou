from five import *
for V in (9,10,11): print(f"A=5 B3 n=4 V/K={V} E/K={run3(4,5,V)[0]:.4f}",flush=True)
for V in (8,10,14): print(f"A=4 B2 S=0 n=6 V/K={V} E/K={run(6,4,*model(4,0,0,1,0),[V],60)[0]:.4f} [{time.time()-T0:.0f}s]",flush=True)
