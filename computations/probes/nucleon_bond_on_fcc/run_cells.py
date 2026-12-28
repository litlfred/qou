"""Triangle and tetrahedron terms, PREREGISTRATION_3_cell_terms.md. Run: python3 run_cells.py <path-to-qou>"""
import sys, time, motion as M, five_b4 as F
sys.path.insert(0,sys.argv[1]+"/computations")
import _path_bridge, mpmath as mp
from q_parameter import q_at
q=q_at(60); two=lambda n: sum(q**(n-1-2*k) for k in range(n))      # quantum integer [n]
rho=round(float(mp.sqrt(two(2)*two(3)/two(4))),4)                   # today's ratio, rounded as in the recorded run
T0=time.time()
def p(s,e): print(f"{s:36s} E/K={e:9.4f} [{time.time()-T0:.0f}s]",flush=True)
def small(n,A,V,c3,c4): M.cells(c3*V,c4*V); return M.run(n,A,*(M.model(4,0,0,1,0) if A==4 else M.model(3,1,1,1,0)),[V])[0]
F.cells(1.5*8,2*8); a=F.run(4,4,8,0,tol=1e-5)[0]; b=small(4,4,8,1.5,2); print("check: two programs, A=4, W3=1.5V W4=2V, V/K=8:",round(a,4),round(b,4))
F.cells(1.5*8,0); a=F.run(5,3,8,0,tol=1e-5)[0]; b=small(5,3,8,1.5,0); print("check: A=3:",round(a,4),round(b,4),flush=True)
for nm,c3,c4 in(("C1",rho,rho**2),("C2",rho,0)):
    for V in(5,6,7,8,9,10,12):
        for n in(4,5): p(f"A=4 {nm} V={V} n={n}",small(n,4,V,c3,c4))
        for n in(6,8): p(f"A=3 {nm} V={V} n={n}",small(n,3,V,c3,c4))
for V in(8,9): F.cells(rho*V,rho**2*V); p(f"A=5 C1 V={V} n=4",F.run(4,5,V,0,tol=3e-3)[0])
