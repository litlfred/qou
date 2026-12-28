"""Presentation (in)variance of the mass-tower slot sum, and the telescoping
conditional-expectation ratios on the Markov tower H_1 c H_2 c ... c H_n.

Epic qou-mtwr, front f3_presentation_invariance (PR #10489).

ITEM 1. The code's single-slot tower sum is Sum_i f(|V_i|), f = -Li_2^q(-.)
(mass_at_3A_proper.tower_term_li2q), with V_i = tau(W_i) and W_i the product of
all letters c sigma_i + d of the word that sit on generator i
(mass_at_3A_proper.per_generator_V_hat_3A: `word_by_gen`, then the scalar
alpha/beta collapse). The corpus has two presentations of a nucleus word:
intra_order = "borromean" (core (s0 s1^-1)^3, live since 2026-09-05) and
"grouped" (s0^3 then s1^-3). We compute Sum_i f(|V_i|) in both, exactly
(Ocneanu trace on the permutation basis, convention D z = q^3/(q^2+1)), for
p, n, 2H, 4He, and cross-check against the production per_generator_V_hat_3A.

We also apply the same slot rule to two words for ONE element (beta_Bor and a
braid-relation rewrite of it), which is the real presentation-invariance test.

ITEM 2. E_k : H_n -> H_k the Markov conditional expectation, computed exactly
from E_{m-1}(T_u T_{m-2} T_b) = z T_u T_b (u, b in H_{m-1}), the same reduction
exact_atom_trace.tau_basis uses. Dagger: the real-linear anti-involution
T_w -> T_{w^-1} (reverse the word, keep real coefficients c, d), which is the
one exact_atom_trace.dag uses. NOT the bar involution q -> q^-1 (that is not an
operation on an element evaluated at the numeric q0). R_k = tau(E_k(x)^+ E_k(x))
/ tau(E_{k-1}(x)^+ E_{k-1}(x)), E_0(x) = E_1(x) = tau(x) 1, so R_1 = 1 and
prod_k R_k = tau(x^+ x)/|tau(x)|^2.

Run from the repository root:
    python3 computations/probes/mtower/f3_presentation_invariance_probe.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
sys.path.insert(0, str(ROOT / "computations" / "probes" / "local_hamiltonian"))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
import exact_atom_trace as X  # noqa: E402  (H_n permutation basis, Ocneanu tau, conv. D)
import mass_at_3A_proper as M  # noqa: E402
from pyhecke.atom import nucleon_word_letters  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

q, h, z = X.q, X.h, X.z
f = M.tower_term_li2q
NUCLEI = {_lab: _nuclide(_lab).zn for _lab in ("p", "n", "2H", "4He")}


def e(v):
    return mp.nstr(v, 25)


# ---------------------------------------------------------------- algebra -------------------

def add(a, b, s=1):
    out = dict(a)
    for w, c in b.items():
        out[w] = out.get(w, 0) + s * c
    return out


def reduced_word(w):
    """A reduced word (list of generators) with T_w = T_{g1} ... T_{gl}."""
    w = list(w); gens = []
    # bubble sort from the right: w = w' s_g with l(w') < l(w) when w[g] > w[g+1]
    while True:
        for g in range(len(w) - 1):
            if w[g] > w[g + 1]:
                w[g], w[g + 1] = w[g + 1], w[g]
                gens.append(g)
                break
        else:
            break
    return list(reversed(gens))


def mul(x, y):
    out = {}
    for v, c in y.items():
        t = x
        for g in reduced_word(v):
            t = X.rmul_gen(t, g)
        out = add(out, {w: c * a for w, a in t.items()})
    return out


def dag(x):
    """T_w -> T_{w^-1}, real coefficients kept."""
    out = {}
    for w, c in x.items():
        wi = [0] * len(w)
        for i, a in enumerate(w):
            wi[a] = i
        out[tuple(wi)] = out.get(tuple(wi), 0) + c
    return out


def E_step(x):
    """E_{m-1}: H_m -> H_{m-1} (elements kept on m strands, last strand fixed)."""
    out = {}
    for w, c in x.items():
        m = len(w)
        if w[m - 1] == m - 1:
            out[w] = out.get(w, 0) + c
            continue
        p = w.index(m - 1)
        u = list(w)
        for j in range(p, m - 1):
            u[j], u[j + 1] = u[j + 1], u[j]
        y = {tuple(u): c * z}
        for j in range(m - 3, p - 1, -1):
            y = X.rmul_gen(y, j)
        out = add(out, y)
    return out


def E(x, k, n):
    """E_{H_k}(x) for x in H_n, as an element of H_n supported on S_k x id."""
    for m in range(n, max(k, 1), -1):
        x = _E_on(x, m)
    return x


def _E_on(x, m):
    """Apply E_{m-1} to an element of H_m sitting inside H_n (strands >= m fixed)."""
    n = len(next(iter(x)))
    tail = tuple(range(m, n))
    y = E_step({w[:m]: c for w, c in x.items()})
    return {w + tail: c for w, c in y.items()}


def norm2(x):
    return X.tau(mul(dag(x), x))


def ratios(x, n):
    Es = [E(x, k, n) for k in range(n, 0, -1)][::-1]        # E_1 .. E_n
    N = [abs(X.tau(x)) ** 2] + [norm2(Ek) for Ek in Es]      # E_0 .. E_n
    return [N[k] / N[k - 1] for k in range(1, n + 1)], N


def diff(a, b):
    return max([abs(v) for v in add(a, b, -1).values()] + [mp.mpf(0)])


# --------------------------------------------------------------- slot sums ------------------

def slot_V(word, n):
    """Per-generator slots exactly as per_generator_V_hat_3A: V_i = tau(prod of letters on i)."""
    V = []
    for i in range(n - 1):
        lets = [(c, d, 0) for (c, d, g) in word if g == i]
        V.append(X.tr_word(lets, 2) if lets else mp.mpf(1))
    return V


def slot_sum(V):
    return mp.fsum(f(abs(v)) for v in V)


def nucleus_word(Z, N, order):
    return M.atom_braid_word_3A(Z, N, intra_order=order)


def main():
    print(f"q = {e(q)}  h = {e(h)}  z = {e(z)}  dps = {mp.mp.dps}")
    print("\n== ITEM 1: single-slot sum S = Sum_i -Li2q(-|V_i|), grouped vs borromean ==")
    for name, (Z, N) in NUCLEI.items():
        n = 3 * (Z + N)
        wg, wb = nucleus_word(Z, N, "grouped"), nucleus_word(Z, N, "borromean")
        Vg, Vb = slot_V(wg, n), slot_V(wb, n)
        Sg, Sb = slot_sum(Vg), slot_sum(Vb)
        # production cross-check (borromean is its default; it passes no intra_order)
        try:
            prod = [d["full"] for d in M.per_generator_V_hat_3A(Z, N)]
            dprod = max(abs(mp.mpf(a) - b) for a, b in zip(prod, Vb))
        except ImportError:          # H_12 seminormal build needs scipy
            dprod = mp.nan
        # the elements themselves
        if n <= 6:
            trg, trb = X.tr_word(wg, n), X.tr_word(wb, n)
        else:
            trg, _, _ = X.trace_factored(wg); trb, _, _ = X.trace_factored(wb)
        print(f"{name:>4}: S_grouped = {e(Sg)}\n      S_borromean = {e(Sb)}"
              f"\n      S_g - S_b = {mp.nstr(Sg - Sb, 5)}   max|V_g - V_b| = "
              f"{mp.nstr(max(abs(a - b) for a, b in zip(Vg, Vb)), 5)}"
              f"   |prod V - code V| = {mp.nstr(dprod, 3)}"
              f"\n      tr_M(grouped) = {e(trg)}  tr_M(borromean) = {e(trb)}  (different elements)")

    print("\n== ITEM 1b: same slot rule on two words for ONE element ==")
    s, si = (1, 0), (1, -h)            # sigma, sigma^-1 = sigma - h
    a = lambda L, g: (L[0], L[1], g)
    bor = [a(s, 0), a(si, 1)] * 3                                   # (s0 s1^-1)^3
    # s1^-1 s0 s1 = s0 s1 s0^-1 => bor = s0 s0 s1 s0^-1 s1^-2 s0 s1^-1
    bor2 = [a(s, 0), a(s, 0), a(s, 1), a(si, 0), a(si, 1), a(si, 1), a(s, 0), a(si, 1)]
    x1, x2 = X.word_elem(bor, 3), X.word_elem(bor2, 3)
    print(f"  |x(bor) - x(bor2)| = {mp.nstr(diff(x1, x2), 3)}  tau = {e(X.tau(x1))}")
    for lab, w in (("(s0 s1^-1)^3", bor), ("s0^2 s1 s0^-1 s1^-2 s0 s1^-1", bor2)):
        V = slot_V(w, 3)
        print(f"  {lab:>30}: V = {[mp.nstr(v, 12) for v in V]}  S = {e(slot_sum(V))}")
    print(f"  difference S(bor) - S(bor2) = {e(slot_sum(slot_V(bor, 3)) - slot_sum(slot_V(bor2, 3)))}")
    # same-element in H_4 via a far commutation that moves nothing, and a braid move
    x3 = [a(s, 0), a(s, 1), a(s, 0), a(s, 0)]          # s0 s1 s0 s0
    x4 = [a(s, 1), a(s, 0), a(s, 1), a(s, 0)]          # = s1 s0 s1 s0
    print(f"  s0s1s0s0 vs s1s0s1s0: |dx| = {mp.nstr(diff(X.word_elem(x3, 3), X.word_elem(x4, 3)), 3)}"
          f"  S = {e(slot_sum(slot_V(x3, 3)))} vs {e(slot_sum(slot_V(x4, 3)))}")

    print("\n== ITEM 2: telescoping R_k (dagger: T_w -> T_{w^-1}, real coeffs) ==")
    tests = {}
    for name, (Z, N) in (("p", (1, 0)), ("n", (0, 1))):
        for order in ("grouped", "borromean"):
            tests[f"{name}/{order}"] = (X.word_elem(nucleus_word(Z, N, order), 3), 3)
    tests["bor"] = (x1, 3); tests["bor2 (same elt)"] = (x2, 3)
    # conjugate of beta_Bor (same closure, different element), and the strand flip
    tests["s1 bor s1^-1"] = (X.word_elem([a(s, 1)] + bor + [a(si, 1)], 3), 3)
    tests["flip(bor)"] = (X.word_elem([(c, d, 1 - g) for c, d, g in bor], 3), 3)
    # an H_4 element and its braid-relation rewrite, plus a Markov stabilisation of bor
    y1 = [a(s, 0), a(si, 1), a(s, 2), a(s, 0), a(s, 1), a(s, 0), a(si, 2)]
    y2 = [a(s, 0), a(si, 1), a(s, 2), a(s, 1), a(s, 0), a(s, 1), a(si, 2)]
    tests["H4 y"] = (X.word_elem(y1, 4), 4); tests["H4 y' (same elt)"] = (X.word_elem(y2, 4), 4)
    tests["bor . s2 (Markov stab)"] = (X.word_elem(bor + [a(s, 2)], 4), 4)
    rows = {}
    for lab, (x, n) in tests.items():
        R, Nn = ratios(x, n)
        tele = abs(mp.fprod(R) - norm2(x) / abs(X.tau(x)) ** 2)
        # E is a tau-preserving bimodule map and commutes with dagger
        bim = max(abs(X.tau(mul(E(x, k, n), X.word_elem([a(s, k - 2)], n)))
                      - X.tau(mul(x, X.word_elem([a(s, k - 2)], n)))) for k in range(2, n + 1))
        comm = max(diff(dag(E(x, k, n)), E(dag(x), k, n)) for k in range(1, n + 1))
        SR = mp.fsum(f(r) for r in R)
        rows[lab] = (R, SR)
        print(f"  {lab:>24}: R = {[mp.nstr(r, 15) for r in R]}\n"
              f"  {'':>24}  |prodR - tau(x+x)/|tau x|^2| = {mp.nstr(tele, 3)}"
              f"  E-bimodule {mp.nstr(bim, 3)}  [E,+] {mp.nstr(comm, 3)}"
              f"\n  {'':>24}  Sum ln R = {e(mp.fsum(mp.log(r) for r in R))}  Sum f(R) = {e(SR)}"
              f"  tau(x+x) = {e(Nn[-1])}  [source slip: tau(x+x) alone != prod R unless |tau x| = 1]")
    print("\n  pairwise checks:")
    for l1, l2 in (("bor", "bor2 (same elt)"), ("H4 y", "H4 y' (same elt)"),
                   ("bor", "s1 bor s1^-1"), ("bor", "flip(bor)"),
                   ("p/grouped", "p/borromean"), ("n/grouped", "n/borromean")):
        R1, S1 = rows[l1]; R2, S2 = rows[l2]
        print(f"  {l1:>14} vs {l2:<18} max|dR_k| = {mp.nstr(max(abs(u - v) for u, v in zip(R1, R2)), 3)}"
              f"  dSum f(R) = {mp.nstr(S1 - S2, 5)}")


if __name__ == "__main__":
    main()
