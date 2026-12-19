#!/usr/bin/env python3
# EXPLORATORY (labelled, not preregistered, no scoring, reads no data): l(l+1) projection of the corpus
# folded-Yukawa well (nuclear_shell_term.ShellTerm geometry: R = lambda_bar_pi A^(1/3), range lambda_bar_pi/2,
# depth E_F + B/A) within each oscillator shell N, weights 2l+1, in hbar*omega(A) units -> D_N(A).
# Run from computations/: python3 nuclear/dn2m_stage5_l2_from_folded_yukawa_exploratory.py
import sys; sys.path.insert(0, str(__import__('pathlib').Path(__file__).resolve().parents[1]))
import numpy as np
from mpmath import mp
import nuclear_shell_term as nst
st = nst.ShellTerm(938.272, mp.mpf('1.11'))  # q0 only enters spin-orbit, unused here
def proj(A, bpa, Nsh):
    R,h,r = st._grid(A)
    V = -(st.e_fermi+bpa)*st.fold_shape(r,R,nst.RANGE)/st.fold_shape(np.array([0.0]),R,nst.RANGE)[0]
    hw = st.hbar_omega(A)
    out={}
    for N in Nsh:
        ls=list(range(N%2,N+1,2)); E=[]; L=[]; w=[]
        for l in ls:
            nr=(N-l)//2
            ev=st._radial(V,h,r,l)
            E.append(ev[nr]); L.append(l*(l+1)); w.append(2*l+1)
        E,L,w=map(np.array,(E,L,w))
        if len(ls)<2: continue
        Lm=np.average(L,weights=w); Em=np.average(E,weights=w)
        slope=np.sum(w*(L-Lm)*(E-Em))/np.sum(w*(L-Lm)**2)
        out[N]=(round(-slope/hw,5), round(float(E.max()),1))
    return hw,out
print('E_F',st.e_fermi)
for A in (60,100,150,208,240):
    for bpa in (0.0,8.0):
        hw,o=proj(A,bpa,range(2,9))
        print(A,bpa,round(hw,2),o)
