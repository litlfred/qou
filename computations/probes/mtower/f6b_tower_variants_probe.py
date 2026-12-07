"""F6b: colour-tower variants, pre-registered as CHECKS, not selections (owner rulings 2026-11-30:
colour tower; framed (ribbon) mass explored, others backup; stopping rule by divided growth, others backup).

Charts:   link   J_k   (framed-corrected, Markov + conjugation invariant)
          ribbon J^fr_k (blackboard framing; conjugation + framed Markov invariant; sees bonds)
Orientation (F3c request): r_k = J_k/J_(k-1); 1/r_k with g = f - f(1) ("1/r"); 1/r_k with f ("1/r f").
Normalisation (lead request): raw, and unknot-normalised J_k / [k+1]^c, c = number of components.
Nuclei: atom by the exact bond lemma; free = SEPARATE nucleon towers (F2b correction):
  B/A = (Z S_p + N S_n - S_atom)/A.
f = -Li2q(-.) everywhere; g = f - f(1) shown for the 1/r orientation (F3c's slot function).

Run from the repository root:
    python3 computations/probes/mtower/f6b_tower_variants_probe.py [KMAX]
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f6b_colored_trace_probe as C  # noqa: E402
import f6b_growth_probe as G  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

mp, X, M = F.mp, F.X, F.M
q, h = X.q, X.h
ONE, ZERO = mp.mpf(1), mp.mpf(0)
f = M.tower_term_li2q
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 5
EN = G.Engine(q)
NUC = tuple((_lab, *_nuclide(_lab).zn) for _lab in ("p", "n", "2H", "4He", "12C"))


def e(v, d=10):
    return mp.nstr(v, d)


def qint(k):
    return (q ** k - q ** (-k)) / h


def components(word, n):
    perm = list(range(n))
    for g, _ in word:
        perm[g], perm[g + 1] = perm[g + 1], perm[g]
    seen, c = set(), 0
    for i in range(n):
        if i not in seen:
            c += 1; j = i
            while j not in seen:
                seen.add(j); j = perm[j]
    return c


def values(terms, n, k, chart):
    a = (q + 1 / q) ** k
    if chart == "ribbon":
        return mp.fsum(c * a ** n * EN.W(w, n, k) for c, w in terms)
    return mp.fsum(c * a ** n * q ** (-k * (k + 1) * sum(sg for _, sg in w)) * EN.W(w, n, k) for c, w in terms)


def main():
    print(f"q0 = {mp.nstr(q, 25)}  dps = {mp.mp.dps}  KMAX = {KMAX}")
    T = {nm: C.lift(M.atom_braid_word_3A(Z, N, q=q)) for nm, Z, N in NUC[:2]}
    comp = {nm: components(T[nm][0][1], 3) for nm in T}
    for nm in T:
        assert all(components(w, 3) == comp[nm] for _, w in T[nm])
    print(f"components of the closure: p {comp['p']}, n {comp['n']} (all lift terms agree)")
    J = {}
    for chart in ("link", "ribbon"):
        for nm in T:
            J[chart, nm] = [ONE] + [values(T[nm], 3, k, chart) for k in range(1, KMAX + 1)]
            print(f"  {chart:>6} {nm}: " + "  ".join(e(v, 12) for v in J[chart, nm][1:]))
    theta = lambda k: q ** (k * (k + 1))
    for chart in ("link", "ribbon"):
        for norm in ("raw", "unknot"):
            for orient in ("r", "1/r", "1/r f"):
                print(f"\n== chart {chart}, {norm}, orientation {orient}: S_K per nucleon (K = 1..{KMAX}) and B/A ==")
                S = {}
                for nm, Z, N in NUC:
                    A_ = Z + N
                    w = M.atom_braid_word_3A(Z, N, q=q, include_inter=True)
                    bonds = [(c, d) for c, d, g in w if g % 3 == 2]
                    cnum = Z * comp["p"] + N * comp["n"] - (A_ - 1)   # connected sum merges one pair per bond
                    Jk = [ONE]
                    for k in range(1, KMAX + 1):
                        v = J[chart, "p"][k] ** Z * J[chart, "n"][k] ** N / qint(k + 1) ** (A_ - 1)
                        if chart == "ribbon":
                            for c, d in bonds:
                                v *= (1 + d / h) * theta(k) + (-d / h) / theta(k)
                        if norm == "unknot":
                            v /= qint(k + 1) ** cnum
                        Jk.append(v)
                    tot = ZERO; row = []
                    for k in range(1, KMAX + 1):
                        r = Jk[k] / Jk[k - 1]
                        tot += f(r) if orient == "r" else (f(1 / r) - f(ONE) if orient == "1/r" else f(1 / r))
                        row.append(tot)
                    S[nm] = row
                for nm, Z, N in NUC:
                    A_ = Z + N
                    line = f"  {nm:>4} S/A: " + " ".join(f"{e(v / A_):>14}" for v in S[nm])
                    if A_ > 1:
                        B = [(Z * a + N * b - c) / A_ for a, b, c in zip(S["p"], S["n"], S[nm])]
                        line += "   B/A: " + " ".join(f"{e(v, 8):>12}" for v in B)
                    print(line)
    print("\nscope: real q0, not a root of unity; any Li2-like large-colour reading is outside the volume"
          " conjecture's proved range (unproved in general) and is not claimed here.")


if __name__ == "__main__":
    main()
