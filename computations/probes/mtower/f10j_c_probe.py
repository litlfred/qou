"""Front F10j(c): the provisional formula M = Sum_k w_k f(1/R^_k) on WHOLE coupled nucleus words vs the piece-local
control (register: briefs/f10j_cable_register.md, section F10j(c), committed before this file).

This file is the K = 1 slice, computed exactly in the TL link-state modules (validated in f10j_cable_probe).
K >= 2 needs F7's multiplicity-space engine (requested); the colour-k >= 2 cost on 6-12 strands is reported here.

Correction to the register (stated, not hidden): colour k = 0 does NOT cancel in B. M(free) carries one k = 0 term
w_0 f(1) per nucleon and M(bound) one in total, so B contains (A - 1) w_0 f(1), the unsubtracted vacuum term, which is
linear in A. B is reported as defined (k = 0 included), with the k >= 1 part shown separately.

Rigorous truncation remainder (0 <= f(x) <= x <= 1 on (0, 1]): |B_true - B_K| <= (A + 1) Sum_(k>K) w_k
= (A + 1)([2]^2 - Sum_(k<=K) w_k) (A free terms plus one bound term, each bounded by the tail mass).

Run from the repository root:
    python3 computations/probes/mtower/f10j_c_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10j_rhat_probe as RH  # noqa: E402  (TL-module R^, couplers, units)

C, mp = RH.C, RH.mp
q, h, qi, shifted = RH.q, RH.h, RH.qi, RH.shifted
F2C, QB, E0, ME, AME = RH.F2C, RH.QB, RH.E0, RH.ME, RH.AME
f = F2C.M.tower_term_li2q
KMAX = 1


def e(v, d=10):
    return mp.nstr(v, d)


def w(k):
    return qi(k + 1) / qi(2) ** k


def Mtower(Rhats):
    """M = Sum_{k=0..K} w_k f(1/R^_k), R^_0 = 1."""
    return w(0) * f(mp.mpf(1)) + mp.fsum(w(k) * f(1 / r) for k, r in enumerate(Rhats, start=1))


def rhat1(word, n):
    return RH.rhat(RH.blocks(word, n))


def main():
    print(f"q0 = {e(q, 25)}  K = {KMAX}  w_0 = {e(w(0))}  w_1 = {e(w(1))}  Sum_k w_k = [2]^2 = {e(qi(2) ** 2)}")
    tail = qi(2) ** 2 - mp.fsum(w(k) for k in range(KMAX + 1))
    print(f"  tail mass Sum_(k>K) w_k = {e(tail)}")
    W = {"p": F2C.WP, "n": F2C.WN}
    R = {Y: rhat1(W[Y], 3) for Y in W}
    Mfree1 = {Y: Mtower([R[Y]]) for Y in W}
    print(f"  nucleons: R^_1(p) = {e(R['p'])}, R^_1(n) = {e(R['n'])};  M(p) = {e(Mfree1['p'])}, M(n) = {e(Mfree1['n'])}")

    def coupled(order, T):
        k = len(order)
        n = 3 * k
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

    pair = {}
    for a, b in (("p", "n"), ("p", "p"), ("n", "n")):
        wd, n = coupled([a, b], "T2")
        pair[(a, b)] = pair[(b, a)] = Mfree1[a] + Mfree1[b] - Mtower([rhat1(wd, n)])
    print("  pair bonds (R33^2): " + "  ".join(f"b({a}{b}) = {e(pair[(a, b)])}" for a, b in (("p", "n"), ("p", "p"), ("n", "n"))))

    nuclei = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
    res = {}
    for nm, s in nuclei.items():
        A = len(s)
        for T in ("T1", "T2"):
            wd, n = coupled(list(s), T)
            Mb = Mtower([rhat1(wd, n)])
            Bw = mp.fsum(Mfree1[Y] for Y in s) - Mb
            vac = (A - 1) * w(0) * f(mp.mpf(1))
            pairs = [(i, j) for i in range(A) for j in range(i + 1, A)] if T == "T1" else [(i, i + 1) for i in range(A - 1)]
            Bp = mp.fsum(pair[(s[i], s[j])] for i, j in pairs)
            res[(nm, T)] = (Bw, Bw - vac, Bp)
            print(f"  {nm} [{s}] {T}: B_whole = {e(Bw)}  (k>=1 part {e(Bw - vac)}; vacuum (A-1) w0 f(1) = {e(vac)})"
                  f"   B_piece-local = {e(Bp)}   remainder bound +-{e((A + 1) * tail, 4)}")

    print("\n== ratios (AME 3H/2H 3.8128, 3He/2H 3.4695, 4He/2H 12.720); K = 1 only, see remainder ==")
    for T in ("T1", "T2"):
        for idx, lab in ((0, "whole"), (1, "whole k>=1"), (2, "piece-local")):
            b2 = res[("2H", T)][idx]
            print(f"  {T} {lab:>11}: B(2H) = {e(b2, 8)}  " + "  ".join(
                f"{nm}/2H = {e(res[(nm, T)][idx] / b2, 6)}" for nm in ("3H", "3He", "4He")))
    print("  pair-additivity (T1, whole): 4He/2H vs 6 = "
          f"{e(res[('4He', 'T1')][0] / res[('2H', 'T1')][0], 6)} vs 6")

    print("\n== MeV (diagnostic; Q_beta(n) scored, E_0 and m_e unscored), whole word, K = 1 ==")
    for T in ("T1", "T2"):
        print(f"  {T}: " + "  ".join(f"{nm} {e(res[(nm, T)][0] * QB, 6)} [E0 {e(res[(nm, T)][0] * E0, 5)}, me {e(res[(nm, T)][0] * ME, 5)}]"
                                     for nm in nuclei) + "   AME " + " ".join(e(AME[nm], 6) for nm in nuclei))


if __name__ == "__main__":
    main()
