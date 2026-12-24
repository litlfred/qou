from qou_substrate.constants import M_P_MEV_STR, Q_MP  # noqa: E402
from mpmath import mp, mpf, cbrt
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
HC = mpf('197.3269804'); MPI = mpf('139.57039'); MP = mpf(M_P_MEV_STR)
q = Q_MP; zD = q**3/(q**2+1)
lam = HC/MPI; hb2m = HC**2/MP
hw5 = mpf(5)/4*cbrt(mpf(3)/2)*hb2m/lam**2/cbrt(5)
cands = {"W1=1/2": mpf(1)/2, "W2=tau(P+)": (zD+1/q)/(q+1/q), "W3=1/(q+1)": 1/(q+1), "W4=Dirac omega-equal (2/(q-1) ref)": mpf(2)/(q-1)/2}
for k, w in cands.items():
    C = (q-1)*w
    print(k, "w=%s" % mp.nstr(w, 8), "C=%s" % mp.nstr(C, 8), "r(5He)=%s" % mp.nstr(mpf(3)/2*C*hw5/mpf('1.20'), 6))
print("1/2 exact:", [k for k, w in cands.items() if abs(w-mpf(1)/2) < mpf(10)**-30])
