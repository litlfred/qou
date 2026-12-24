"""F3c L2/leg 3: the slot polylog inside the Faddeev-Volkov star-triangle model (BMS hep-th/0703041).

Library: arxiv-hep-th-0703041v2 (ingested 12b5b5db7), arxiv-0706.3077v2 (121bc9e49).
Pre-registered checks (exact; formulas as quoted from the papers):
F1  (B.6) phi(z) = (-q e^{2 pi z b}; q^2)_inf / (-qt e^{2 pi z / b}; qt^2)_inf, q = e^{i pi b^2},
    qt = e^{-i pi / b^2}, valid for Im b^2 > 0. Take b^2 = i ln(q0)/pi (so the FV nome is Q = 1/q0
    and qt = e^{-pi^2/ln q0}, F3b's dual nome) and x = e^{2 pi z b} > 0. Then the numerator is our
    E(x) = prod(1 + x Q^{2m+1}) exactly and |e^{2 pi z/b}| = 1, so
        f(x) = h ln phi(z) + h ln(-qt e^{2 pi z/b}; qt^2)_inf,   |second term| <= h qt/(1 - qt^2).
    NB b^2 in i R_+ lies OUTSIDE FV's physical regimes (9): (i) b > 0, (ii) |b| = 1, Im b^2 > 0.
F2  (30) A(theta|rho) = i Li2(-e^{rho - i theta}) - i Li2(-e^{rho + i theta}) - theta rho
    = -2 Im f_cl(e^{rho} e^{i theta}) - theta rho  (f_cl = -Li2(-.)): the FV classical edge action
    is the slot function at complex fugacity, theta = the rhombus angle.
F3  (sub-agent derivation, not in the papers) (1/2 pi) Int_0^theta z dz / sin z
    = (1/pi) Ti_2(tan(theta/2)) = K(theta/2)/2, K = Kenyon's per-edge term.

Run from the repository root:
    python3 computations/probes/mtower/f3c_faddeev_volkov_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X, M = F3.mp, F3.X, F3.M
q0, h = X.q, X.h
f = M.tower_term_li2q


def qpoch(a, qq):
    tot = mp.mpc(1); k = 0
    while True:
        t = a * qq ** k
        tot *= (1 - t)
        if abs(t) < mp.mpf(10) ** (-mp.mp.dps - 5):
            return tot
        k += 1


def main():
    print(f"q0 = {mp.nstr(q0, 25)}  dps = {mp.mp.dps}")
    b2 = 1j * mp.log(q0) / mp.pi
    b = mp.sqrt(b2)
    qF = mp.exp(1j * mp.pi * b2)
    qt = mp.exp(-1j * mp.pi / b2)
    print(f"== F1 == b^2 = {mp.nstr(b2, 12)}, |b| = {mp.nstr(abs(b), 12)};  FV nome q = {mp.nstr(qF, 15)} (= 1/q0: "
          f"{mp.nstr(abs(qF - 1 / q0), 3)});  qt = {mp.nstr(qt, 6)} (F3b dual nome e^(-pi^2/ln q0) = "
          f"{mp.nstr(mp.exp(-mp.pi ** 2 / mp.log(q0)), 6)})")
    worst = mp.mpf(0); corr = mp.mpf(0)
    for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
        z = mp.log(x) / (2 * mp.pi * b)
        num = qpoch(-qF * mp.exp(2 * mp.pi * z * b), qF ** 2)
        den = qpoch(-qt * mp.exp(2 * mp.pi * z / b), qt ** 2)
        phi = num / den
        worst = max(worst, abs(h * mp.log(phi) + h * mp.log(den) - f(x)))
        corr = max(corr, abs(h * mp.log(den)))
    print(f"  max |h ln phi + h ln(den) - f| = {mp.nstr(worst, 3)};  max |h ln(den)| = {mp.nstr(corr, 4)}"
          f"  (bound h qt/(1-qt^2) = {mp.nstr(h * abs(qt), 4)})")
    print("== F2 == FV classical action = -2 Im f_cl(e^rho e^{i theta}) - theta rho")
    w2 = mp.mpf(0)
    for rho, th in ((mp.mpf("-0.4"), mp.mpf("0.7")), (mp.mpf(0), mp.pi / 3), (mp.mpf("1.2"), mp.mpf("2.5"))):
        A = 1j * mp.polylog(2, -mp.exp(rho - 1j * th)) - 1j * mp.polylog(2, -mp.exp(rho + 1j * th)) - th * rho
        B = -2 * mp.im(-mp.polylog(2, -mp.exp(rho + 1j * th))) - th * rho
        w2 = max(w2, abs(A - B))
    print(f"  max |A - (-2 Im f_cl - theta rho)| = {mp.nstr(w2, 3)}")
    print("== F3 == (1/2pi) Int_0^theta z/sin z dz vs (1/pi) Ti_2(tan(theta/2))")
    w3 = mp.mpf(0)
    for th in (mp.mpf("0.3"), mp.pi / 3, mp.mpf("2.0")):
        # Exact closed forms:
        #   int_0^th u / sin(u) du = th * ln(tan(th/2)) + Cl_2(th) + Cl_2(pi - th),
        #   Ti_2(c) = int_0^c atan(t) / t dt = Im(Li_2(i * c)).
        lhs = (th * mp.log(mp.tan(th / 2)) + mp.clsin(2, th) + mp.clsin(2, mp.pi - th)) / (2 * mp.pi)
        rhs = mp.im(mp.polylog(2, 1j * mp.tan(th / 2))) / mp.pi
        w3 = max(w3, abs(lhs - rhs))
        print(f"  theta = {mp.nstr(th, 8)}: lhs = {mp.nstr(lhs, 20)}  rhs = {mp.nstr(rhs, 20)}")
    print(f"  max dev = {mp.nstr(w3, 3)}")


if __name__ == "__main__":
    main()
