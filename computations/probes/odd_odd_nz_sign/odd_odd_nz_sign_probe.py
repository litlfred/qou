"""Odd-odd N = Z sign probe: P1-P5 of PREREGISTRATION.md. Scope (a), nothing wired.
Representation theory in exact integers / Fractions; model rows in mpmath (30 dps), as PR 12670.
Needs ../binding_error_budget/rows_cache.json."""
import os, sys, json
from fractions import Fraction as Fr
from itertools import product
import mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped
from coulomb_energy import HBAR_C_MEV_FM, R0_FM

# ---- SU(4) spin-isospin ground shape (exact) -------------------------------------------
def casimir4x(r):  # NucleonSU4Characters.lean: 4*C2 = 4(sum l_i^2 + sum l_i(5-2i)) - n^2, i = 1..4
    n = sum(r)
    return 4 * (sum(x * x for x in r) + sum(x * (5 - 2 * i) for i, x in enumerate(r, 1))) - n * n

def dominated(m, lam):  # sorted m ⊴ lam (same size)
    m = sorted(m, reverse=True); a = b = 0
    for x, y in zip(m, lam):
        a += x; b += y
        if a > b: return False
    return True

def shapes4(n):  # partitions of n with at most 4 parts, as 4-tuples
    for a in range(n, -1, -1):
        for b in range(min(a, n - a), -1, -1):
            for c in range(min(b, n - a - b), -1, -1):
                d = n - a - b - c
                if 0 <= d <= c: yield (a, b, c, d)

_gs = {}
def ground_shape(Z, N):
    """Least-casimir4x shape (reduced mod full columns) containing the balanced (spin) weight of (Z, N)."""
    A = Z + N; k = A // 4  # strip k-1 full columns where possible to keep the search small; casimir4x is column-invariant
    strip = max(0, min(Z // 2, N // 2, (Z + 1) // 2, (N + 1) // 2) - 2)  # each column takes one of each of the 4 states
    z, n_ = Z - 2 * strip, N - 2 * strip
    key = (z, n_)
    if key not in _gs:
        m = ((z + 1) // 2, z // 2, (n_ + 1) // 2, n_ // 2)
        best = min((casimir4x(s), s) for s in shapes4(z + n_) if dominated(m, s))
        _gs[key] = best
    c4, s = _gs[key]
    return c4, tuple(x + strip for x in s)

def P_labels(s):
    r1, r2, r3, r4 = s
    return Fr(r1 + r2 - r3 - r4, 2), Fr(r1 - r2 + r3 - r4, 2), Fr(r1 - r2 - r3 + r4, 2)

def lit_C(Z, N):  # literature table (Van Isacker et al. 1995)
    T = Fr(abs(N - Z), 2)
    if Z % 2 == 0 and N % 2 == 0: P = (T, 0, 0)
    elif (Z + N) % 2: P = (T, Fr(1, 2), Fr(1, 2))
    elif N != Z: P = (T, 1, 0)
    else: P = (1, 0, 0)
    P, Pp, Ppp = (Fr(x) for x in P)
    return P * (P + 4) + Pp * (Pp + 2) + Ppp * Ppp, P

# ---- model rows (PR 12670 arms) --------------------------------------------------------
F = lambda x: mp.mpf(str(x))
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"])
rows = {(r["Z"], r["N"]): r for r in d["rows"]}

def lad(n, dd):
    m = n // 2
    return dd * m * (m - 1) if n % 2 == 0 else dd * m * m
def ladder_coeff(N, Z):  # = pauli_ladder_conditional.ladder_shift / eps_F, exact
    a = N + Z; dd = Fr(8, 3 * a); mr = Fr(a, 4)
    return lad(N, dd) + lad(Z, dd) - 2 * dd * mr * (mr - 1)

def strong(r):
    s = zD ** (F(r["n_t"]) / F(r["n_e"]))
    return s * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) + F(r["shell"])

kappa = Fr(4, 3)  # times eps_F
def B(Z, N, arm):
    r = rows[(Z, N)]
    src = rows.get((N, Z)) if (arm.endswith("_m") or "_m" in arm) and Z > N else r
    if src is None: src = r  # mirror not in table: keep own (reported)
    b = strong(src) - F(r["Cc"])
    A = Z + N
    if arm.startswith("LE"):
        c = ladder_coeff(N, Z)
        if arm == "LE_mP":
            _, P = lit_C(Z, N); c4, s = ground_shape(Z, N); P = P_labels(s)[0]
            c += Fr(8, 3 * A) * ((2 * P) ** 2 - (N - Z) ** 2) / 8
        b -= epsF * F(c)
    if arm == "E_m+W_P":
        c4, _ = ground_shape(Z, N); b -= epsF * F(kappa * Fr(c4, 4) / A)
    return b

pts = []
for (Z, N) in rows:
    if Z % 2 and N % 2:
        nb = [(Z - 1, N - 1), (Z + 1, N + 1), (Z - 1, N + 1), (Z + 1, N - 1)]
        if all(x in rows for x in nb): pts.append(((Z, N), nb))
pts.sort()
arms = ["E", "E_m", "LE", "LE_m", "LE_mP", "E_m+W_P"]
needed = {c for c, nb in pts} | {x for _, nb in pts for x in nb}
T = {arm: {k: B(*k, arm) for k in needed} for arm in arms}
T["AME"] = {k: F(rows[k]["Bame"]) for k in needed}
missing_mirror = sorted(k for k in needed if k[0] > k[1] and (k[1], k[0]) not in rows)

# shape check against the literature table, on every nuclide the stencils use
shape_mismatch = []
for (Z, N) in sorted(needed):
    c4, s = ground_shape(Z, N); C, _ = lit_C(Z, N)
    if Fr(c4, 4) != C: shape_mismatch.append([Z, N, str(Fr(c4, 4)), str(C)])

Dl = lambda t, c, nb: t[c] - mp.fsum(t[x] for x in nb) / 4
def Dfr(f, c, nb): return f(*c) - sum(f(*x) for x in nb) / 4
mean = lambda v: mp.fsum(v) / len(v)
sets = {"S1 A<=40": lambda k: k[0] + k[1] <= 40, "S2 all": lambda k: True, "S3 N=Z": lambda k: k[0] == k[1]}
out = {"eps_F_MeV": mp.nstr(epsF, 10), "kappa": "4/3 eps_F", "odd_odd_points": len(pts),
       "shape_vs_literature_mismatches": shape_mismatch, "proton_rich_without_mirror_row": len(missing_mirror)}

# P1: exact coefficients (units kappa) at each S3 centre
WT = lambda Z, N: -Fr(abs(N - Z), 2) * (Fr(abs(N - Z), 2) + 4) / (Z + N)
WP = lambda Z, N: -Fr(ground_shape(Z, N)[0], 4) / (Z + N)
p1 = []; P1 = True
for c, nb in pts:
    if c[0] != c[1]: continue
    A = 2 * c[0]; a, b = Dfr(WT, c, nb), Dfr(WP, c, nb)
    p1.append({"centre": f"Z{c[0]}N{c[1]}", "Delta_WT_over_kappa": str(a), "Delta_WP_over_kappa": str(b)})
    P1 = P1 and a == Fr(5, 2 * A) and b == -Fr(5, 2 * A)
out["P1_table"] = p1

M = {}; MD = {}
for sn, f in sets.items():
    Pp = [p for p in pts if f(p[0])]
    out[sn] = {"n": len(Pp), "mean_DeltaAME_MeV": mp.nstr(mean([Dl(T["AME"], c, nb) for c, nb in Pp]), 8)}
    for arm in arms:
        M[(arm, sn)] = mean([abs(Dl(T[arm], c, nb) - Dl(T["AME"], c, nb)) for c, nb in Pp])
        MD[(arm, sn)] = mean([Dl(T[arm], c, nb) for c, nb in Pp])
        out[sn][arm] = {"mean_Delta_MeV": mp.nstr(MD[(arm, sn)], 8), "miss_MeV": mp.nstr(M[(arm, sn)], 8)}
out["S3_per_point_MeV"] = [{"centre": f"Z{c[0]}N{c[1]}", "AME": mp.nstr(Dl(T["AME"], c, nb), 6),
                            **{arm: mp.nstr(Dl(T[arm], c, nb), 6) for arm in arms}} for c, nb in pts if c[0] == c[1]]
S3 = "S3 N=Z"; S2 = "S2 all"
P2 = MD[("E_m", S3)] < MD[("E", S3)]
P3 = MD[("LE_mP", S3)] < MD[("LE_m", S3)] and M[("LE_mP", S3)] < M[("LE", S3)]
P4 = MD[("E_m+W_P", S3)] < 0
P5 = M[("LE_mP", S2)] <= M[("LE", S2)]
out["predictions"] = {"P1": P1, "P2": bool(P2), "P3": bool(P3), "P4": bool(P4), "P5": bool(P5)}
v = "failed"
if P1 and (P2 or P3): v = "structural source identified" + ("; sign fixed at the ladder scale" if P4 else "")
out["verdict"] = v
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "odd-odd-nz-sign.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, val in out.items(): print(k, val)
