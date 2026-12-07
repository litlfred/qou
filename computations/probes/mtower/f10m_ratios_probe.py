"""F10m (v): chart-free ratios for the bar fidelity R*_1 at K = 1 (whole word, F10j(c) set-up), both orientations.

T1 and T2 (conjugation and both stabilisations) passed exactly at k = 1, 2, 3 (f10m_probe.out.txt). Cauchy-Schwarz does
NOT hold for * (R* < 1 occurs), so the orientation is not forced. Report x = 1/R* (the analogue of the def) AND x = R*.
M = w_0 f(1) + w_1 f(x_1), f unsubtracted; B = Sum_i M(x_i) - M(bound); k = 0 term (A-1) w_0 f(1) shown separately.

Run from the repository root:
    python3 computations/probes/mtower/f10m_ratios_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10m_probe as P  # noqa: E402

mp, C, F2C = P.mp, P.C, P.F2C
q, qi = P.q, P.qi
f = F2C.M.tower_term_li2q
AME = P.RH.AME
shifted = P.RH.shifted


def e(v, d=10):
    return mp.nstr(v, d)


def coupled(order, T):
    k = len(order)
    n = 3 * k
    W = {"p": F2C.WP, "n": F2C.WN}
    base = []
    for i, Y in enumerate(order):
        base += shifted(W[Y], 3 * i)
    if T == "T2":
        coup = []
        for i in range(k - 1):
            coup += C.R33(3 * i) + C.R33(3 * i)
    else:
        coup = C.full_twist(n)
        for i in range(k):
            coup += [C.SINV(3 * i + 1), C.SINV(3 * i)] * 3
    return base + coup, n


def main():
    W = {"p": (F2C.WP, 3), "n": (F2C.WN, 3)}
    R = {Y: P.Rstar(w, n, 1) for Y, (w, n) in W.items()}
    print(f"q0 = {e(q, 25)};  R*_1(p) = {e(R['p'])}, R*_1(n) = {e(R['n'])}")
    nuclei = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
    f1 = f(mp.mpf(1))
    res = {}
    for nm, s in nuclei.items():
        for T in ("T1", "T2"):
            if nm == "2H" and T == "T2":
                res[(nm, T)] = res[(nm, "T1")]
                continue
            wd, n = coupled(list(s), T)
            Rb = P.Rstar(wd, n, 1)
            for orient, xf in (("1/R*", lambda r: 1 / r), ("R*", lambda r: r)):
                Mfree = mp.fsum(f1 + f(xf(R[Y])) for Y in s)
                Mb = f1 + f(xf(Rb))
                res.setdefault((nm, T), {})[orient] = Mfree - Mb
            print(f"  {nm} [{s}] {T}: R*_1(bound) = {e(Rb)};  B(1/R*) = {e(res[(nm, T)]['1/R*'])}  B(R*) = {e(res[(nm, T)]['R*'])}"
                  f"  (k=0 term (A-1) f(1) = {e((len(s) - 1) * f1)})", flush=True)
    print("\n== ratios vs 2H (AME 3H 3.8128, 3He 3.4695, 4He 12.720); K = 1 only ==")
    for T in ("T1", "T2"):
        for orient in ("1/R*", "R*"):
            b2 = res[("2H", T)][orient]
            print(f"  {T} x = {orient:>4}: B(2H) = {e(b2, 8)}  " + "  ".join(
                f"{nm}/2H = {e(res[(nm, T)][orient] / b2, 6)}" for nm in ("3H", "3He", "4He")))
            b2k = b2 - f1
            print(f"  {T} x = {orient:>4} (k>=1 part): " + "  ".join(
                f"{nm}/2H = {e((res[(nm, T)][orient] - (len(nuclei[nm]) - 1) * f1) / b2k, 6)}" for nm in ("3H", "3He", "4He")))
    tail = qi(2) ** 2 - 2
    print(f"  remainder: for x = 1/R* > 1 the bound 0 <= f <= 1 no longer holds; no rigorous tail bound at K = 1 (tail mass {e(tail, 5)}).")


if __name__ == "__main__":
    main()
