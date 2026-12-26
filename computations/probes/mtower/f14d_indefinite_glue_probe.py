"""F14d: the indefinite (non-PSD) glue escape. Register: briefs/f14d_indefinite_glue_register.md; Lean (first):
f14d_indefinite_glue.lean.

F15c's network (nucleon = colour ladder T_N, diagonal q + 1/q, off-diagonal -1) with each pair glued by its CORPUS
knot-pair transfer matrix (tm-knot-pairs*.md): T(c, d) = [[c h + d, c], [c, d]], pp (1, 0), nn (1, -h), pn T_mix
(1, -h/2), scale 1 (corpus entries), added as a 2x2 block on the pair's contact sites. F(L) = Sum_eig f (production
f, F15c's, extended to negative arguments x > -q). B_str = F(L_A) - A F(M) (F15c orientation), B_vac = -B_str; ratios
vs 2H are orientation-independent. Choices (grid, none adopted): N, contact-site rule (single / distinct), the
orientation of T on (u, v). mpmath 50 digits, no float64. AME ratios are comparison only.

Run from the repository root:  python3 computations/probes/mtower/f14d_indefinite_glue_probe.py
"""
import itertools
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402
from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
)

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(50, mp.mp.dps))
q = +Q_MP  # proton pin, rounded to mp.dps
h = q - 1 / q
q2 = q ** 2
TPAIR = {("p", "p"): (1, 0), ("n", "n"): (1, -h), ("p", "n"): (1, -h / 2), ("n", "p"): (1, -h / 2)}
NUC = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "3He": AME_B_HE3_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}


def f(x):
    """Production f = h Sum_m ln(1 + x q^-(2m+1)), x > -q: direct sum while |x eps_m| > 1e-3, then the exact tail."""
    assert x > -q, x
    tot, eps = mp.mpf(0), 1 / q
    while abs(x * eps) > mp.mpf("1e-3"):
        tot += mp.log(1 + x * eps)
        eps /= q2
    n, tail = 1, mp.mpf(0)
    while True:
        t = (-1) ** (n + 1) * (x * eps) ** n / n / (1 - q2 ** (-n))
        tail += t
        if abs(t) < mp.mpf(10) ** (-55):
            break
        n += 1
    return h * (tot + tail)


def T(c, d):
    return [[c * h + d, c], [c, d]]


def ladder(N):
    M = mp.zeros(N, N)
    for i in range(N):
        M[i, i] = q + 1 / q
        if i + 1 < N:
            M[i, i + 1] = M[i + 1, i] = -1
    return M


def F(L):
    ev = mp.eigsy(L, eigvals_only=True)
    lo = min(ev[i] for i in range(L.rows))
    if lo <= -q:
        return None, lo
    return mp.fsum(f(ev[i]) for i in range(L.rows)), lo


def build(flav, N, rule, k, orient, pairs=None):
    """Glued operator on the nucleons `flav` (string). pairs: the subset of K_A pairs glued (default all).
    Contact site of nucleon a towards partner b: rule 'single' -> k; 'distinct' -> (k + rank of b among a's partners
    in the FULL nucleus) mod N. orient 0: the lower-index nucleon takes T's first row; 1: the higher one."""
    A = len(flav)
    full = list(itertools.combinations(range(A), 2))
    pairs = full if pairs is None else pairs
    L = mp.zeros(A * N, A * N)
    M = ladder(N)
    for a in range(A):
        for i in range(N):
            for j in range(N):
                L[a * N + i, a * N + j] = M[i, j]

    def site(a, b):
        if rule == "single":
            return k
        partners = [x for x in range(A) if x != a]
        return (k + partners.index(b)) % N
    for a, b in pairs:
        first, second = (a, b) if orient == 0 else (b, a)
        c, d = TPAIR[(flav[first], flav[second])]
        Tm = T(c, d)
        u, v = first * N + site(first, second), second * N + site(second, first)
        L[u, u] += Tm[0][0]; L[u, v] += Tm[0][1]; L[v, u] += Tm[1][0]; L[v, v] += Tm[1][1]
    return L


print(f"q0 = {mp.nstr(q, 25)}  h = {mp.nstr(h, 20)}")
for key in (("p", "p"), ("n", "n"), ("p", "n")):
    c, d = TPAIR[key]
    print(f"  T_{''.join(key)} = [[{mp.nstr(c * h + d, 10)}, {c}], [{c}, {mp.nstr(d, 10)}]]  det = {mp.nstr(d * d + c * d * h - c * c, 12)}")
print("AME ratios: " + "  ".join(f"{nm}/2H {mp.nstr(AME[nm] / AME['2H'], 6)}" for nm in ("3H", "3He", "4He")))

rows = []
print("\ncolumns: N rule k orient | B_str(2H) | 3H/2H 3He/2H 4He/2H | excess(A) = B(A) - Sum_pairs B(pair) for 3H, 3He, 4He"
      " | min eigenvalue | stable")
for N in (2, 3, 4, 6):
    FM, _ = F(ladder(N))
    for rule in ("single", "distinct"):
        if rule == "distinct" and N < 3:
            continue
        for k in range(N):
            for orient in (0, 1):
                B, EX, stable, lo_all = {}, {}, True, mp.inf
                for nm, s in NUC.items():
                    Fl, lo = F(build(s, N, rule, k, orient))
                    lo_all = min(lo_all, lo)
                    if Fl is None:
                        stable = False
                        break
                    B[nm] = Fl - len(s) * FM
                    if len(s) > 2:
                        tot = mp.mpf(0)
                        for pr in itertools.combinations(range(len(s)), 2):
                            Fp, lop = F(build(s, N, rule, k, orient, pairs=[pr]))
                            tot += Fp - len(s) * FM
                        EX[nm] = B[nm] - tot
                if not stable:
                    print(f"  N={N} {rule:8s} k={k} o={orient}: UNSTABLE (eigenvalue {mp.nstr(lo_all, 6)} <= -q)")
                    continue
                r = {nm: B[nm] / B["2H"] for nm in ("3H", "3He", "4He")}
                rows.append((N, rule, k, orient, B, r, EX, lo_all))
                print(f"  N={N} {rule:8s} k={k} o={orient} | B2={mp.nstr(B['2H'], 8)} | "
                      + " ".join(f"{mp.nstr(r[nm], 7)}" for nm in r) + " | "
                      + " ".join(f"{mp.nstr(EX[nm], 6)}" for nm in ("3H", "3He", "4He"))
                      + f" | {mp.nstr(lo_all, 6)}", flush=True)

print(f"\nGRID: {len(rows)} stable points")
for nm in ("3H", "3He", "4He"):
    vals = [rw[5][nm] for rw in rows]
    print(f"  {nm}/2H in [{mp.nstr(min(vals), 8)}, {mp.nstr(max(vals), 8)}]  (AME {mp.nstr(AME[nm] / AME['2H'], 6)})")
esc = [rw for rw in rows if rw[6]["4He"] * rw[4]["2H"] > 0 and rw[4]["2H"] != 0]
print(f"  4He super-pairwise in the orientation that binds 2H (excess same sign as B(2H)): {len(esc)} of {len(rows)} points")
print(f"  B(2H) sign: positive (stretch binds 2H) at {sum(1 for rw in rows if rw[4]['2H'] > 0)} points, "
      f"negative (vacuum binds 2H) at {sum(1 for rw in rows if rw[4]['2H'] < 0)}")
print(f"  4He/2H reaches 12.72 at a stable point: {any(rw[5]['4He'] >= mp.mpf('12.72') for rw in rows)}  (diagnostic; selects nothing)")
