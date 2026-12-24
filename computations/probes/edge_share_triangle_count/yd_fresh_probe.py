import sys, json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).parent))
from tl_core import *
def sig_letter(vec,i,n): return apply_sig(vec,i,n,False)
def run_word(ops,n):
    vec={ident(n):mp.mpf(1)}
    for op in ops:
        if op[0]=="C": vec=letter(vec,op[1],op[2],n)
        else: vec=sig_letter(vec,op[1],n)
    return tau(vec,n)
rows=[]
lz=mp.log(zD)
for A in (3,4,5):
    comp=ev.complex_for_a(A)
    E=sorted({(min(u,v),max(u,v)) for u,v,_ in comp["edge_caps"]},key=lambda e:(e[1],e[0]))
    T=sorted({tuple(sorted(t[:3])) for t in comp["tri_caps"]})
    nt=len(T); n=A+nt
    We=[("C",u,v) for u,v in E]
    te=run_word(We,n)
    r={"A":A,"n_e":len(E),"n_t":nt,"strands":n,"t_e":mp.nstr(te,15)}
    def rep(tag,ops):
        t=run_word(We+ops,n); rho=t/te
        r[tag]=dict(rho=mp.nstr(rho,12),e=mp.nstr(mp.log(abs(rho))/(nt*lz),10),sign=int(mp.sign(rho)),err_vs_zD_nt=mp.nstr(abs(rho-zD**nt),5))
    V0=[("S",A+m-1) for m in range(nt)]
    V1=[("C",T[m][0],A+m) for m in range(nt)]
    V2=[("C",c,A+m) for m in range(nt) for c in T[m]]
    rep("V0",V0); rep("V1",V1); rep("V2",V2)
    # reversed order of faces
    rep("V2rev",[("C",c,A+m) for m in reversed(range(nt)) for c in T[m]])
    rows.append(r); print(r,flush=True)
from qou_substrate.witness import q0_stamped
json.dump(q0_stamped({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/yd_fresh_probe.py","audit_only":True,"free_parameters":0,"result":rows},"proton"),open(Path(__file__).parent/"yd-fresh.witness.json","w"),indent=1)
