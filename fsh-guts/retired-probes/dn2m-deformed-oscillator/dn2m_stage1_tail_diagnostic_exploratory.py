#!/usr/bin/env python3
# polynomial_q_not_applicable: EXPLORATORY, not preregistered (qou-dn2m stage 1 follow-up): per-shell change of the shell correction at three corners, full vs ladder-truncated Y40 vs D variants. Output quoted in RESULTS_dn2m_stage1.md; selects nothing.
# float64_declared: model-only diagnostic.
# EXPLORATORY (not preregistered): per-shell change of delta e at selected corners, full vs ladder-truncated Y40
import sys, numpy as np
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import deformed_oscillator_dn2 as d
CK=0.0671073757711012; D=11/500; HW=7.7134242078
MS=list(range(70,91))+list(range(96,128))
NC=32
ops={p:d.operators(NC,p) for p in (1,-1)}
offs={p:d.shell_offsets(ops[p]["states"],NC) for p in (1,-1)}
trunc={}
for p in (1,-1):
    st=ops[p]["states"]; Nv=np.array([s[0] for s in st])
    q=ops[p]["q40"].copy(); q[np.abs(Nv[:,None]-Nv[None,:])>2]=0
    trunc[p]=dict(ops[p]); trunc[p]["q40"]=q
pts=[(0.35,0.0,0.12),(0.35,0.0,0.0),(0.35,60.0,0.12)]
for name,O,DD in (("full",ops,D),("ladder-Y40",trunc,D),("D-low",ops,0.020137),("D-zero",ops,0.0)):
    for g in pts:
        s=d.volume_scale(*g,1.0)
        H={p:d.hamiltonian(O[p],*g,1.0,CK,DD,s_scale=s) for p in (1,-1)}
        cache={}
        def ev(p,last):
            if (p,last) not in cache:
                k=offs[p][last+1]; cache[(p,last)]=np.linalg.eigvalsh(H[p][:k,:k])
            return cache[(p,last)]
        prev=None; out=[]
        for n in range(19,NC+1):
            lv=np.sort(np.concatenate([ev(p, n if (-1)**n==p else n-1) for p in (1,-1)]))
            r=d.shell_corrections(lv,MS)
            if prev: out.append((n, round(max(abs(r[m]-prev[m]) for m in MS)*HW*1000,3)))
            prev=r
        print(name,g,out,flush=True)
