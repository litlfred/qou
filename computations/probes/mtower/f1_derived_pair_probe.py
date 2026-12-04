"""M_tower F1: derive the pair term instead of choosing it (owner 2026-11-30: "keep toptions open and
explore", then "or derive first").

Within the ruled slot sum Sum_k f(R_k) (owner 2026-11-30, "Use Sum f(R_k)"), with
R_k = tau(E_k(x)^+ E_k(x)) / tau(E_{k-1}(x)^+ E_{k-1}(x)) (front F3's definition and code), the pair
term is not a separate choice. Claim tested here (PIECE LOCALITY):

  Cut the word at generator m, x = x_lo x_hi (all letters < m before all letters >= m). If
  E_m(x_hi) = tau(x_hi) 1 (the cut hypothesis exact_atom_trace checks), then
    k <= m:  E_k(x) = tau(x_hi) E_k(x_lo)               -> R_k(x) = R_k(x_lo)
    k >  m:  E_k(x) = x_lo E_k(x_hi)  (bimodule)        -> tau(E_k^+ E_k) = tau(x_lo^+ x_lo) tau(E_k(x_hi) E_k(x_hi)^+)
             (trace cyclicity + Ocneanu multiplicativity across the cut), so R_k(x) = R_k(x_hi, shifted).
  Hence Sum_k g(R_k) = Sum_pieces Sum_{k in piece} g(R_k(piece)): no cross-piece term exists, and an
  empty generator gives R_k = 1, i.e. g(R_k) = 0 with g = f - f(1) (free-strand stabilization).

Checked against the FULL-word R_k for p, n, 2H (H_3, H_3, H_6) and 3H (H_9). Then the derived binding
  B_der = Sum_k g(R_k)[free word] - Sum_k g(R_k)[atom word]
for A <= 12, piece by piece. f = -Li_2^q(-.) (all R_k > 0). No fitting; AME B/A only for rank order.
Run from the repository root: python3 computations/probes/mtower/f1_derived_pair_probe.py
"""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f1_qbase_jensen_vacuum_probe as P  # noqa: E402  (COMPUTE_DPS, f, slots, NUCLEI)
import f3_presentation_invariance_probe as F3  # noqa: E402  (E_k, ratios on the permutation basis)

mp, f, F1, M, X = P.mp, P.f, P.F1, P.M, P.X
s = P.s


def g(x):
    return f(x) - F1


def word(Z, N, inter):
    return M.atom_braid_word_3A(Z, N, q=X.q, include_inter=inter)


def R_full(w, n):
    x = X.word_elem(w, n)
    R, _ = F3.ratios(x, n)
    return R  # R_1 .. R_n


def R_pieces(w, n):
    """R_k, k = 1..n, assembled piece by piece; generators absent from the word give R_k = 1."""
    R = [mp.mpf(1)] * n
    for p in X.pieces(w):
        sw, m = X.shift(p)
        npc = X.strands(sw)
        Rp, _ = F3.ratios(X.word_elem(sw, npc), npc)
        # piece strands m .. m+npc-1  <->  global R index (k-1) for k = m+1 .. m+npc; R_p[0] = 1
        for j in range(1, npc):
            R[m + j] = Rp[j]
    return R


def main():
    print(f"q0 = {s(X.q, 15)}  z = {s(X.z, 15)}  f(1) = {s(F1, 15)}  dps = {mp.mp.dps}")
    print()
    print("== piece locality: full-word R_k vs piece-assembled R_k ==")
    for name, Z, N, inter in (("p", 1, 0, True), ("n", 0, 1, True), ("2H free", 1, 1, False),
                              ("2H atom", 1, 1, True), ("3H atom", 1, 2, True)):
        n = 3 * (Z + N)
        w = word(Z, N, inter)
        t0 = time.time()
        try:
            Rf = R_full(w, n)
        except MemoryError:
            print(f"  {name}: full word too large"); continue
        Rp = R_pieces(w, n)
        d = max(abs(a - b) for a, b in zip(Rf, Rp))
        print(f"  {name:>8} H_{n}: max|R_full - R_pieces| = {s(d, 3)}   ({time.time() - t0:.0f}s)")
        print(f"           R = {[s(r, 8) for r in Rf]}")
    print()

    print("== derived binding B_der = Sum g(R_k)[free] - Sum g(R_k)[atom], piece by piece ==")
    print(f"{'nuc':>4} {'A':>2} {'pieces a/f':>10} {'Sum g(R) atom':>16} {'Sum g(R) free':>16} {'B_der/A':>14} "
          f"{'Sum ln R atom-free /A':>22}")
    BA = {}
    for name, Z, N in P.NUCLEI:
        A = Z + N
        n = 3 * A
        wa, wf = word(Z, N, True), word(Z, N, False)
        Ra, Rf = R_pieces(wa, n), R_pieces(wf, n)
        Sa, Sf = mp.fsum(g(r) for r in Ra), mp.fsum(g(r) for r in Rf)
        La, Lf = mp.fsum(mp.log(r) for r in Ra), mp.fsum(mp.log(r) for r in Rf)
        b = (Sf - Sa) / A
        if A > 1:
            BA[name] = b
        print(f"{name:>4} {A:>2} {len(X.pieces(wa)):>4}/{len(X.pieces(wf)):<5} {s(Sa, 10):>16} {s(Sf, 10):>16} "
              f"{s(b, 10):>14} {s((La - Lf) / A, 10):>22}")
    print()
    BA_REF = {"2H": _NI.AME2020_BA_H2_MEV_3DP, "3H": _NI.AME2020_BA_H3_MEV, "3He": _NI.AME2020_BA_He3_MEV_3DP, "4He": _NI.AME2020_BA_He4_MEV_3DP, "6Li": _NI.AME2020_BA_Li6_MEV_3DP, "7Li": _NI.AME2020_BA_Li7_MEV_3DP,
              "8Be": _NI.AME2020_BA_Be8_MEV, "9Be": _NI.AME2020_BA_Be9_MEV_3DP, "10B": _NI.AME2020_BA_B10_MEV_3DP, "11B": _NI.AME2020_BA_B11_MEV_3DP, "12C": 7.680}
    ra = {k: i for i, k in enumerate(sorted(BA, key=BA.get))}
    rb = {k: i for i, k in enumerate(sorted(BA_REF, key=BA_REF.get))}
    nn = len(BA)
    rho = 1 - mp.mpf(6) * sum((ra[k] - rb[k]) ** 2 for k in BA) / (nn * (nn * nn - 1))
    print(f"  B_der/A 12C / 4He = {s(BA['12C'] / BA['4He'], 8)}   Spearman vs AME B/A (order only) = {s(rho, 4)}")
    print()
    print("== stabilization: append an identity strand to the 4He atom word ==")
    wa = word(2, 2, True)
    Ra = R_pieces(wa, 12)
    Ra1 = R_pieces(wa, 13)  # same word on 13 strands: the extra strand carries no letter
    print(f"  Sum g(R) on 12 strands = {s(mp.fsum(g(r) for r in Ra), 15)}; on 13 = {s(mp.fsum(g(r) for r in Ra1), 15)}")
    print(f"  Sum f(R) changes by f(1) = {s(mp.fsum(f(r) for r in Ra1) - mp.fsum(f(r) for r in Ra), 15)}")


if __name__ == "__main__":
    main()
