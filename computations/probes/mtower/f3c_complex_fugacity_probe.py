"""F3c leg 3: complex fugacity x e^{i phi}; a quantum Kenyon term; the exact knot eigenphases.

Owner approval 2026-11-30 (~18:42Z, via the lead): "do -- Lead 1 is the cheapest and most decisive.
... F3c takes 1, 3 and 4". Pre-registered (posted before computing; nothing tuned):
(a) Kenyon's edge term K(c) = (2/pi) Ti_2(c) = (2/pi) Im Li_2(ic) = -(2/pi) Im f_cl(c e^{-i pi/2}),
    f_cl(x) = -Li_2(-x). Define the quantum Kenyon term
        K_q(c) := -(2/pi) Im f_q(c e^{-i pi/2}) = -(2/pi) h Sum_m arg(1 - i c q^{-(2m+1)})
    (product form, principal branch; 1 - i w never meets the cut). Test K_q -> K as q -> 1, and
    dK_q/d ln c = (2/pi) h Sum_m Re[...] : the q-analogue of Kenyon's P_UST = 2 theta/pi.
(b) At q0, rotate by the exact knot eigenphases instead of pi/2: phi in {theta_V (arg/pi 0.674759...),
    psi (0.0242772725...), pi - theta_V}; is -(2/pi) Im f_q(c e^{-i phi}) equal to Kenyon's K(c') for
    c' = tan(phi) or tan(phi/2) at any ladder conductance c (F11b, bond R, K3 rungs)? Prediction: no.
(c) Infinite Haar ladder (leg 1 limit): Z(s) = Sum_k (1-p) p^k/(1 + s p^k), every term positive-real,
    sum converges uniformly on Re s >= 0 (|term| <= (1-p) p^k): Z is positive-real (meromorphic,
    poles only at s = -p^-k < 0). Spot-check Re Z > 0 at complex s.

Run from the repository root:
    python3 computations/probes/mtower/f3c_complex_fugacity_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X, M = F3.mp, F3.X, F3.M
q0 = X.q


def Kq(c, qq, phi=mp.pi / 2, tol=None):
    hh = qq - 1 / qq
    tol = tol or mp.mpf(10) ** (-mp.mp.dps + 5)
    tot = mp.mpf(0); m = 0
    while True:
        w = c * qq ** (-(2 * m + 1))
        tot += mp.arg(1 + w * mp.expjpi(-phi / mp.pi))
        if w < tol:
            break
        m += 1
    return -(2 / mp.pi) * hh * tot


def Kcl(c):
    return 2 / mp.pi * mp.im(mp.polylog(2, 1j * c))


def main():
    print(f"q0 = {mp.nstr(q0, 25)}  dps = {mp.mp.dps}")
    print("== (a) quantum Kenyon term K_q(c) = -(2/pi) Im f_q(c e^{-i pi/2}) ==")
    for c in (mp.mpf("0.5"), mp.mpf(1), mp.mpf("1.7320508075688772935")):
        line = f"  c = {mp.nstr(c, 8)}: Kenyon K(c) = {mp.nstr(Kcl(c), 15)};  K_q at q0 = {mp.nstr(Kq(c, q0), 15)}"
        for j in (2, 3):
            qq = 1 + mp.mpf(10) ** -j
            line += f";  q = 1+1e-{j}: {mp.nstr(Kq(c, qq, tol=mp.mpf(10) ** -25), 15)}"
        print(line)
    print("  derivative at q0 (quantum P_UST): dK_q/dln c vs Kenyon 2 theta/pi, theta = atan c:")
    for c in (mp.mpf("0.5"), mp.mpf(1), mp.mpf(2)):
        d = mp.diff(lambda u: Kq(mp.exp(u), q0), mp.log(c))
        print(f"    c = {mp.nstr(c, 6)}: dK_q/dln c = {mp.nstr(d, 15)}   2 atan(c)/pi = {mp.nstr(2 * mp.atan(c) / mp.pi, 15)}")

    print("== (b) rotation by exact knot eigenphases (q0) ==")
    thV = mp.acos(-(q0 ** 4 - q0 ** 2 + 1) / (2 * q0 ** 2))
    h = q0 - 1 / q0
    psi = 3 * mp.acos(-(1 + h * h) / 2) - 2 * mp.pi
    phis = {"theta_V": thV, "pi - theta_V": mp.pi - thV, "psi (V^3)": abs(psi)}
    for k, v in phis.items():
        print(f"  {k}: phi/pi = {mp.nstr(v / mp.pi, 15)}")
    qn = lambda n: (q0 ** n - q0 ** -n) / h
    conds = [mp.mpf(r) for r in ("3.00513830639828", "3.91408959993093", "5.62020373073422")]
    conds += [1 / c for c in conds]
    conds += [q0 ** (-(2 * m + 1)) * qn(k) / qn(k + 1) for k in range(1, 7) for m in range(3)]
    best = []
    for lab, ph in phis.items():
        for c in conds:
            val = Kq(c, q0, phi=ph)
            for nm, cp in (("tan phi", abs(mp.tan(ph))), ("tan phi/2", abs(mp.tan(ph / 2)))):
                ref = Kcl(cp)
                best.append((abs(val - ref) / abs(ref), lab, nm, c, val, ref))
    best.sort(key=lambda t: t[0])
    for rd, lab, nm, c, val, ref in best[:3]:
        print(f"  closest: rel {mp.nstr(rd, 4)}  phase {lab}, c = {mp.nstr(c, 10)}: -(2/pi)Im f_q = {mp.nstr(val, 12)}"
              f" vs Kenyon K({nm}) = {mp.nstr(ref, 12)}")
    print(f"  equality (1e-30): {best[0][0] < mp.mpf(10) ** -30}")

    print("== (c) infinite Haar ladder Z(s) positive-real ==")
    p = q0 ** -2
    def Z(s):
        return mp.fsum((1 - p) * p ** k / (1 + s * p ** k) for k in range(2000))
    for s in (mp.mpc(0.01, 50), mp.mpc(1, -3), mp.mpc(1e-6, 1e6), mp.mpc(5, 0)):
        print(f"  s = {mp.nstr(s, 6)}: Re Z = {mp.nstr(mp.re(Z(s)), 12)}")


if __name__ == "__main__":
    main()
