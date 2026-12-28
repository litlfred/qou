"""Exact Markov trace of the atom word, plain and paired, in O(A), and the local slot expectations.

Bean `qou-n93b`, option B. The atom word of `atom_braid_word_3A` is laid out block by block:
nucleon k uses generators 3k, 3k+1, and one interface letter at 3k+2 joins it to nucleon k+1.
Cut the word wherever all letters below generator m come before all letters at or above m.
Then the cut lemma (Lean `QOU.Brings.Dictionary.cut_trace`, `paired_cut_trace`) gives

    tr(x)      = prod over pieces  tr(piece)
    tr(x^† x)  = prod over pieces  tr(piece^† piece)

and, for the slot projector P_{-,g} = (q - s_g)/(q + 1/q), every piece outside a window of at
most four strands cancels from <P_{-,g}> = tr(x^† P x)/tr(x^† x). The window for g is the
piece holding g together with the piece directly below it when g is that piece's lowest
generator. Here the dagger reverses the word and keeps each letter c s + d (real c, d).

The script checks every factorization against a direct computation in H_6 (the deuteron) and
H_9 (A = 3), then tabulates A <= 12. It runs a hypothesis that is not yet proved: that the
Markov conditional expectation sends the upper generator range to scalars (the cut lemma's
hypothesis), and the shift invariance of tr on a generator window. The direct checks test both.

Run from the repository root:
    python3 computations/probes/local_hamiltonian/exact_atom_trace.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sys
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
import mass_at_3A_proper as M  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

q = Q_MP
h = q - 1 / q
z = q ** 3 / (q ** 2 + 1)


# ---- H_n(q) on the permutation basis, s^2 = h s + 1, and the Ocneanu trace -----------------

def inv(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def rmul_gen(x, g):
    """x * s_g on the T_w basis; w is a one-line tuple, w s_g swaps positions g, g+1."""
    out = {}
    for w, c in x.items():
        ws = list(w); ws[g], ws[g + 1] = ws[g + 1], ws[g]; ws = tuple(ws)
        if w[g] < w[g + 1]:
            out[ws] = out.get(ws, 0) + c
        else:
            out[ws] = out.get(ws, 0) + c
            out[w] = out.get(w, 0) + h * c
    return out


def mul_letter(x, c, d, g):
    y = rmul_gen(x, g)
    out = {w: d * v for w, v in x.items()}
    for w, v in y.items():
        out[w] = out.get(w, 0) + c * v
    return out


def word_elem(word, n):
    x = {tuple(range(n)): mp.mpf(1)}
    for (c, d, g) in word:
        x = mul_letter(x, c, d, g)
    return x


@lru_cache(maxsize=None)
def tau_basis(w):
    """Ocneanu trace of T_w, tau(1) = 1, tau(a T_{n-1} b) = z tau(a b) for a, b in H_{n-1}."""
    n = len(w)
    if n <= 1:
        return mp.mpf(1)
    if w[n - 1] == n - 1:
        return tau_basis(w[:-1])
    # w = w' * s_{n-2} s_{n-3} ... s_k with w' fixing n-1 and lengths adding
    p = w.index(n - 1)
    # moving value n-1 from position p to the end by right multiplication by s_p, s_{p+1}, ...
    u = list(w)
    for j in range(p, n - 1):
        u[j], u[j + 1] = u[j + 1], u[j]
    u = tuple(u)  # u = w s_p s_{p+1} ... s_{n-2}, fixes n-1, l(u) = l(w) - (n-1-p)
    # so T_w = T_u T_{n-2} ... T_p, and tau = z tau(T_u T_{n-3} ... T_p) in H_{n-1}
    x = {u[:-1]: mp.mpf(1)}
    for j in range(n - 3, p - 1, -1):
        x = rmul_gen(x, j)
    return z * sum(c * tau_basis(v) for v, c in x.items())


def tau(x):
    return sum(c * tau_basis(w) for w, c in x.items())


def tr_word(word, n):
    return tau(word_elem(word, n))


def dag(word):
    return list(reversed(word))


def shift(word):
    m = min(g for _, _, g in word)
    return [(c, d, g - m) for c, d, g in word], m


def strands(word):
    return max(g for _, _, g in word) + 2


def P_minus(g):
    """(q - s_g)/(q + 1/q) as a letter c s + d."""
    k = 1 / (q + 1 / q)
    return (-k, q * k, g)


# ---- pieces and windows ---------------------------------------------------------------------

def pieces(word):
    """Cut points m where every letter of generator < m precedes every letter of generator >= m.
    Returns the pieces as letter lists, in order, and checks the cuts."""
    gens = sorted({g for _, _, g in word})
    cuts = []
    for m in gens[1:]:
        last_low = max(i for i, (_, _, g) in enumerate(word) if g < m)
        first_high = min(i for i, (_, _, g) in enumerate(word) if g >= m)
        if last_low < first_high:
            cuts.append(m)
    bounds = [gens[0]] + cuts + [gens[-1] + 1]
    out = []
    for lo, hi in zip(bounds, bounds[1:]):
        out.append([t for t in word if lo <= t[2] < hi])
    # the pieces, concatenated, are the word
    assert sum(len(p) for p in out) == len(word)
    assert [t for p in out for t in p] == list(word)
    return out


def trace_factored(word):
    ps = pieces(word)
    tr = mp.mpf(1); trp = mp.mpf(1)
    for p in ps:
        s, _ = shift(p); n = strands(s)
        tr *= tr_word(s, n)
        trp *= tr_word(dag(s) + s, n)
    return tr, trp, ps


def slot_expectation(ps, g):
    """<P_{-,g}> from the local window: the piece holding g, plus the piece below when g is
    that piece's lowest generator."""
    j = next(i for i, p in enumerate(ps) if any(t[2] == g for t in p))
    lo = min(t[2] for t in ps[j])
    win = (ps[j - 1] if (g == lo and j > 0) else []) + ps[j]
    s, m = shift(win); n = strands(s)
    num = tr_word(dag(s) + [P_minus(g - m)] + s, n)
    den = tr_word(dag(s) + s, n)
    return num / den


def tower_li2q(V):
    """The paper's tower (ident:mass-endomorphism-tower; the default term of
    mass_at_3A_proper.mass_from_tower_safe): |prod V| + sum T(|V_i|) + z^2 sum_{i<j} T(|V_i V_j|),
    with T(x) = -Li_2^q(-x) (tower_term_li2q). No clip enters."""
    n = len(V)
    single = mp.fsum(M.tower_term_li2q(float(abs(v))) for v in V)
    cross = mp.fsum(M.tower_term_li2q(float(abs(V[i] * V[j])))
                    for i in range(n) for j in range(i + 1, n))
    return float(abs(mp.fprod(V)) + single + z ** 2 * cross)


def tower(V, cap=0.98):
    """HISTORICAL Phi_q form (term="phi_q", not the paper's): |prod V| + sum Phi_q(|V_i|)
    + z^2 sum_{i<j} Phi_q(|V_i V_j|), Phi_q clipped at cap * q (phi_q_safe). Kept to show
    that in this form the clip sets the binding."""
    f = [float(v) for v in V]
    phi = lambda u: M.phi_q_safe(u, q=float(q), cap_frac=cap)
    single = sum(phi(abs(v)) for v in f)
    cross = sum(phi(abs(f[i] * f[j])) for i in range(len(f)) for j in range(i + 1, len(f)))
    return abs(float(mp.fprod(V))) + single + float(z) ** 2 * cross


# Reference binding energies per nucleon (AME2020, MeV), for ordering only; not an input.
BA_REF = {"2H": _NI.AME2020_BA_H2_MEV, "3H": _NI.AME2020_BA_H3_MEV, "3He": _NI.AME2020_BA_He3_MEV, "4He": _NI.AME2020_BA_He4_MEV, "6Li": _NI.AME2020_BA_Li6_MEV, "7Li": _NI.AME2020_BA_Li7_MEV,
          "8Be": _NI.AME2020_BA_Be8_MEV, "9Be": _NI.AME2020_BA_Be9_MEV, "10B": _NI.AME2020_BA_B10_MEV, "11B": _NI.AME2020_BA_B11_MEV, "12C": 7.680}


def spearman(a, b):
    ra = {k: i for i, k in enumerate(sorted(a, key=a.get))}
    rb = {k: i for i, k in enumerate(sorted(b, key=b.get))}
    n = len(a)
    return 1 - 6 * sum((ra[k] - rb[k]) ** 2 for k in a) / (n * (n * n - 1))


# ---- checks against the direct computation --------------------------------------------------

def direct_check(Z, N):
    w = M.atom_braid_word_3A(Z, N, q=q)
    n = 3 * (Z + N)
    tr, trp, ps = trace_factored(w)
    d_tr = tr_word(w, n)
    d_trp = tr_word(dag(w) + w, n)
    worst = mp.mpf(0)
    for g in range(n - 1):
        loc = slot_expectation(ps, g)
        dir_ = tr_word(dag(w) + [P_minus(g)] + w, n) / d_trp
        worst = max(worst, abs(loc - dir_))
    return abs(tr - d_tr), abs(trp - d_trp), worst


NUCLEI = [(_lab, *_nuclide(_lab).zn) for _lab in ("2H", "3H", "3He", "4He", "6Li", "7Li", "8Be", "9Be", "10B", "11B", "12C")]


def row(Z, N):
    A = Z + N
    out = {}
    for tag, inter in (("atom", True), ("free", False)):
        w = M.atom_braid_word_3A(Z, N, q=q, include_inter=inter)
        tr, trp, ps = trace_factored(w)
        used = {g for _, _, g in w}
        gens = list(range(3 * A - 1))
        # an empty slot carries the identity, so <P_-> there is tau(P_-) = w_[2,1]
        P = [slot_expectation(ps, g) if g in used else tr_word([P_minus(0)], 2) for g in gens]
        by = {}
        for c, d, g in w:
            by.setdefault(g, []).append((c, d, 0))
        Vhat = [tr_word(by[g], 2) if g in by else mp.mpf(1) for g in gens]
        prodV = mp.fprod(Vhat)
        out[tag] = dict(tr=tr, trp=trp, sumP=mp.fsum(P), P=P, gens=gens, prodV=prodV,
                        npieces=len(ps), Vhat=Vhat, tower=tower(Vhat), li2q=tower_li2q(Vhat),
                        pole=sum(1 for v in Vhat if abs(v) >= q))
    return out


def main():
    mp.mp.dps = 40
    print(f"q = {mp.nstr(q, 15)}  h = {mp.nstr(h, 15)}  z = {mp.nstr(z, 15)}")
    print("direct checks (|factored - direct| for tr, tr x^dag x, worst slot <P_->):")
    for Z, N in [(1, 0), (0, 1), (1, 1)]:
        a, b, c = direct_check(Z, N)
        print(f"  Z={Z} N={N}: {mp.nstr(a, 3)}  {mp.nstr(b, 3)}  {mp.nstr(c, 3)}")
    print()
    print(" nucleus  pieces  slots>=q  tr/prodV     dlnTr(x^dag x)/A  dSum<P->/A"
          "  dTower/A Li2q (paper)  dTower/A Phi_q clip .98 (historical)   B/A ref")
    cand = {"lnpair": {}, "P": {}, "towerLi2q": {}, "towerPhiClip": {}}
    for name, Z, N in NUCLEI:
        r = row(Z, N); A = Z + N
        a, f = r["atom"], r["free"]
        dl = (mp.log(a["trp"]) - mp.log(f["trp"])) / A
        dP = (a["sumP"] - f["sumP"]) / A
        dT = (f["tower"] - a["tower"]) / A
        dL = (f["li2q"] - a["li2q"]) / A
        cand["lnpair"][name] = float(dl); cand["P"][name] = float(dP)
        cand["towerLi2q"][name] = dL; cand["towerPhiClip"][name] = dT
        print(f"  {name:>4}   {a['npieces']:>4}   {a['pole']:>4}    {mp.nstr(a['tr'] / a['prodV'], 6):>10}"
              f"   {mp.nstr(dl, 6):>12}   {mp.nstr(dP, 6):>12}   {dL:>14.6g}   {dT:>16.6g}   {BA_REF[name]:>6}")
    print("Spearman rank correlation with B/A ref (11 nuclei):",
          "  ".join(f"{k} {spearman(v, BA_REF):+.3f}" for k, v in cand.items()))
    print()
    print("per-slot <P_-> on 4He (atom), by generator:")
    r = row(2, 2)["atom"]
    print("  " + "  ".join(f"{g}:{mp.nstr(p, 5)}" for g, p in zip(r["gens"], r["P"])))
    print("per-slot <P_-> on 8Be (atom), interface generators 3k+2 only:")
    r = row(4, 4)["atom"]
    print("  " + "  ".join(f"{g}:{mp.nstr(p, 6)}" for g, p in zip(r["gens"], r["P"])
                           if g % 3 == 2))


if __name__ == "__main__":
    main()
