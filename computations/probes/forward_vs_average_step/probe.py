"""Forward vs average step on the p/n pair. Exact mpmath arithmetic; run: python3 -I probe.py (PYTHONPATH tools/qou-substrate/python)."""
import json, random
import mpmath as mp
from qou_substrate.constants import q_at
from qou_substrate.precision import set_compute_dps
set_compute_dps()
import os, sys  # noqa: E402
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "substrate"))
from codata_constants import M_E_MEV, M_P_MEV_VALIDATION, M_N_MEV_VALIDATION  # noqa: E402
q = q_at(); lam = mp.log(q); o = mp.tanh(lam)
P = json.load(open("computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
mp_, mn_, Q, D, M = (mp.mpf(P[k]) for k in ("m_p_MeV", "m_n_MeV", "Q_beta_MeV", "Delta_m_pn_MeV", "M_N_MeV"))
me, mpo, mno = M_E_MEV, M_P_MEV_VALIDATION, M_N_MEV_VALIDATION  # CODATA 2022 comparison values (m_n was previously typed as its CODATA 2018 value)
Qexp = mno - mpo - me
Freq = Qexp / Q
print("q0", mp.nstr(q, 15), "lambda", mp.nstr(lam, 8), "o", mp.nstr(o, 8), "F_req", mp.nstr(Freq, 8))
print("exact: (1+o)/(1-o)-q^2 =", mp.nstr((1+o)/(1-o) - q**2, 3), " trapezoid x=o is exact bilinear transform")
ppm = lambda a, b: float((a-b)/b*1e6)
F = (1+o)**-2; Qp = Q*F; Dp = Qp + me
print("\nAnchoring with Q' = Q (1+o)^-2 (Delta' =", mp.nstr(Dp, 10), "):")
for name, p, n in (("forward (m_p pinned)", mp_, mp_+Dp),
                   ("midpoint (M_N held)", M-Dp/2, M+Dp/2),
                   ("midpoint (M_N' = m_p+Delta'/2 held)", mp_, mp_+Dp),
                   ("backward (m_n scored held)", mn_-Dp, mn_)):
    print(f"  {name:36s} m_p {ppm(p,mpo):+9.2f} ppm  m_n {ppm(n,mno):+9.2f} ppm  M_N {mp.nstr((p+n)/2,10)}")
print("  scored (F=1) m_p/m_n offsets:", f"{ppm(mp_,mpo):+.2f}", f"{ppm(mn_,mno):+.2f}", "ppm")
# discretisation analogues of the weak-vertex multiplier
cands = {}
for xn, x in (("lambda", lam), ("o", o), ("2 sinh(lambda/2)", 2*mp.sinh(lam/2)), ("sinh", mp.sinh(lam))):
    cands[f"fwd Euler (1+{xn})^-2"] = (1+x)**-2
    cands[f"fwd Euler 1/(1+2*{xn})"] = 1/(1+2*x)
    cands[f"bwd Euler (1-{xn})^2"] = (1-x)**2
    cands[f"trapezoid ((1-{xn}/2)/(1+{xn}/2))^2"] = ((1-x/2)/(1+x/2))**2
    cands[f"exp(-2 {xn})"] = mp.e**(-2*x)
uniq = {}
for k, v in cands.items(): uniq[k] = v
print("\nF_req", mp.nstr(Freq, 8), "; analogues (percent from F_req):")
hits = 0
for k, v in sorted(uniq.items(), key=lambda kv: abs(kv[1]-Freq)):
    r = float((v-Freq)/Freq*100); hits += abs(r) < 1
    print(f"  {k:36s} {mp.nstr(v,8):>12s} {r:+8.3f} %")
# decoy null: random exponents/bases of the same form near the o,lambda family
random.seed(7); N = 20000; cnt = 0
for _ in range(N):
    x = mp.mpf(random.uniform(0.02, 0.4)); kk = random.choice((1, 2, 3)); form = random.randrange(3)
    v = (1+x)**-kk if form == 0 else (1/(1+kk*x) if form == 1 else (1-x)**kk)
    cnt += abs(v-Freq)/Freq < 0.01
print(f"\nanalogues within 1 %: {hits} of {len(uniq)}; decoy rate (random x in [0.02,0.4], k in 1..3, 3 forms): {cnt/N:.3f} per candidate, expected {cnt/N*len(uniq):.2f} hits")
