#!/usr/bin/env python3
"""
qclt_tl_fourth_moment_closed_form_probe.py -- exact fourth moment of the centred
Temperley-Lieb generator sum under the Markov trace (spin-chain quantum trace of
PR #9817, epsilon = 1/delta), in exact rational arithmetic.  Bean qou-e1uf.

Claim checked (no floats, no fitting: every point is a direct evaluation):

    tau(S_N^2) = N v
    tau(S_N^4) = 3 v^2 N^2 + B N + 2 v,
    v = 1 - eps^2,  B = delta^2 - 9 + 14 eps^2 - 6 eps^4,  eps = 1/delta,

with S_N = sum_{i<N} (e_i - eps).  Hence tau(S^4)/tau(S^2)^2 = 3 + B/(v^2 N) + 2/(v N^2)
-> 3: the classical Gaussian, at every q.  The closed form was found by exact
interpolation in N (degree 2) and in delta (degree 6 over delta^4) and is confirmed
here on 5 N values x 9 q values, i.e. on points far beyond the coefficients used.
Since a Markov trace on TL(delta) is fixed by (delta, eps), the identity is a
statement about every Markov tower with eps = 1/delta (Lean proof open).
"""
from __future__ import annotations
import sys
from fractions import Fraction as F


def mom(N,q):  # N generators, N+1 sites; TL e_i spin chain, quantum trace weight g(0)=q,g(1)=1/q
    qi=1/q; d=q+qi; eps=1/d; L=N+1
    # build as matrix action directly: output(tau)=a(tau)*(q*v[tau01]-v[tau10])
    def Eapply(v,i):
        out={}
        keys=set()
        for b in v: keys.add(b ^ (1<<i) ^ (1<<(i+1)) if ((b>>i)&1)!=((b>>(i+1))&1) else None); keys.add(b)
        keys.discard(None)
        for t in keys:
            x,y=(t>>i)&1,(t>>(i+1))&1
            if x==y: continue
            a=F(1) if x==0 else -qi
            t01=(t & ~(1<<i)) | (1<<(i+1)); t10=(t|(1<<i)) & ~(1<<(i+1))
            val=a*(q*v.get(t01,0)-v.get(t10,0))
            if val: out[t]=val
        return out
    def S(v):
        out={}
        for i in range(N):
            for b,c in Eapply(v,i).items(): out[b]=out.get(b,0)+c
            for b,c in v.items(): out[b]=out.get(b,0)-eps*c
        return out
    def wt(b):
        w=F(1)
        for j in range(L): w*= q if ((b>>j)&1)==0 else qi
        return w
    m2=m4=F(0)
    for b in range(2**L):
        v2=S(S({b:F(1)})); v4=S(S(v2)); w=wt(b)
        m2+=w*v2.get(b,0); m4+=w*v4.get(b,0)
    Z=d**L
    return eps, m2/Z, m4/Z


def main() -> int:
    ok = True
    for q in (F(2), F(3), F(3, 2), F(5, 4), F(4), F(5), F(7, 3), F(6, 5), F(7)):
        d = q + 1 / q; e = 1 / d; v = 1 - e * e
        B = d * d - 9 + 14 * e ** 2 - 6 * e ** 4
        for N in range(3, 8):
            _, m2, m4 = mom(N, q)
            good = (m2 == N * v) and (m4 == 3 * v * v * N * N + B * N + 2 * v)
            ok &= good
        print(f"q = {q}: closed form holds for N = 3..7: {ok}", flush=True)
    print("PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
