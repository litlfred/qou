"""Einstein-oscillator reading of the fixed layer spacing: omega = hbar sqrt(V''/m_N) for a Yukawa-type bond of unit U1 and range lam.
Two ranges only (lambda_pi-bar and lambda_pi-bar/2; the shell thread's half range), declared before scoring. Scope (a)."""
import io, contextlib, sys
from mpmath import mp, mpf, sqrt, exp
with contextlib.redirect_stdout(io.StringIO()):
    import spacing_radius_law_probe as m
q = m.q; P = m.P
f = q**2*(q**2-1)/(q**4+1); U1 = mpf(str(m.M_E_MEV))/f
mN = m.m_n; lam_pi = P.R0_FM
print("U1", mp.nstr(U1,6), "lam_pi", mp.nstr(lam_pi,6), "mN", mp.nstr(mN,6))
for nm, lam in (("lam_pi", lam_pi), ("lam_pi/2", lam_pi/2)):
    w = P.HBAR_C_MEV_FM/lam*sqrt(U1/mN)       # hbar sqrt(U/(m lam^2))
    r = m.score(lambda a, w=w: m.Lp2(a)*w/12)
    print(nm, "omega", mp.nstr(w,5), "B mean", mp.nstr(r["B_mean"],5), "Q med", mp.nstr(r["Q_med"],5))
print("ratios: E0[3]q/eps_F", mp.nstr(m.E03/m.EPS,5), " 4*E0[3]q vs c=4 eps_F")
