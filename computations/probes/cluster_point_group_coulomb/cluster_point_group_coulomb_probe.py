"""Coulomb shape factor of maximal-symmetry alpha-cluster shapes (bean qou-usft, issue #11208).

Preregistration: preregistration.md in this directory (committed before this file).
Each alpha cluster carries the derived s-shell q-Hankel charge density (f0 = 0.520011). Cluster
centres sit on a configuration whose stabiliser fixes only the scale line (checked exactly with
sympy), so by Michel's theorem it is critical on shape space for every similarity-invariant
function. Energy = cluster self-energies + exact shell-shell interactions (overlap included).
mpmath 40 dps. No measured value enters f.
"""
from __future__ import annotations

import itertools
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p_ in (COMP / "substrate", COMP, COMP / "probes"):
    sys.path.insert(0, str(p_))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from coulomb_shape_factor_qbessel_probe import hahn_exton_on_lattice  # noqa: E402

set_compute_dps(40)
STEP = Q_50_DIGIT_STR
LAT = 1 / mp.mpf(STEP)
TAIL = mp.mpf(10) ** -25


def orbital(nu, n_shift=0):
    """Same construction as coulomb_pshell_shape_probe.orbital (copied: that file runs on import)."""
    out, kmin, small = {}, -2, 0
    while small < 4:
        kmin -= 1
        w = LAT ** (2 * kmin) * hahn_exton_on_lattice(nu, kmin + n_shift, STEP) ** 2
        small = small + 1 if w < TAIL ** 2 else 0
    kmax = int(mp.ceil(2 * mp.log(TAIL) / ((2 + 2 * nu) * mp.log(LAT)))) + 5 - n_shift
    for k in range(kmin, kmax + 1):
        out[k] = LAT ** (2 * k) * hahn_exton_on_lattice(nu, k + n_shift, STEP) ** 2
    tot = mp.fsum(out.values())
    return {k: v / tot for k, v in out.items()}


RHO = orbital(mp.mpf(1) / 2)       # {k: weight}, unit total charge, radius LAT**k
KEYS = sorted(k for k, w in RHO.items() if w > mp.mpf(10) ** -30)
R = [LAT ** k for k in KEYS]
W = [RHO[k] for k in KEYS]
W = [w / mp.fsum(W) for w in W]
_W_SUFFIX = [mp.mpf(0)] * (len(W) + 1)
for _idx in range(len(W) - 1, -1, -1):
    _W_SUFFIX[_idx] = _W_SUFFIX[_idx + 1] + W[_idx]


def self_energy():
    """½ ΣΣ w_i w_j / max(r_i, r_j) (unit charge)."""
    return mp.fsum(W[i] * W[j] / max(R[i], R[j]) for i in range(len(R)) for j in range(len(R))) / 2


def second_moment():
    return mp.fsum(w * r ** 2 for w, r in zip(W, R))


def shell_pair(a, c, d):
    """Interaction of unit shells of radii a, c with centres d apart (exact)."""
    lo, hi = abs(d - c), d + c
    tot = mp.mpf(0)
    if lo < a:
        top = min(hi, a)
        tot += (top ** 2 - lo ** 2) / (2 * a)
    if hi > a:
        tot += hi - max(lo, a)
    return tot / (2 * c * d)


_cache = {}


def cluster_pair(d):
    key = mp.nstr(d, 30)
    if key not in _cache:
        # R is strictly decreasing (LAT < 1). Whenever R[i] + R[j] <= d, the two
        # shells do not overlap and shell_pair(R[i], R[j], d) == 1/d identically.
        n = len(R)
        terms = []
        inv_d = mp.mpf(1) / d
        far_w = mp.mpf(0)
        j_hi = n
        for i in range(n):
            ri = R[i]
            wi = W[i]
            while j_hi > 0 and ri + R[j_hi - 1] <= d:
                j_hi -= 1
            if j_hi == 0:
                far_w += wi * _W_SUFFIX[0]
                continue
            if j_hi < n:
                far_w += wi * _W_SUFFIX[j_hi]
            for j in range(j_hi):
                terms.append(wi * W[j] * shell_pair(ri, R[j], d))
        if far_w:
            terms.append(far_w * inv_d)
        _cache[key] = mp.fsum(terms)
    return _cache[key]


E0 = self_energy()
B2 = second_moment()            # alpha rms^2 in lattice units
F0 = E0 * mp.sqrt(B2)           # = 0.520011 (Q^2 convention, unit charge)

# ---- configurations: exact coordinates and generators of the stabiliser ----
s3, s5 = sp.sqrt(3), sp.sqrt(5)
CONF = {
    "k2 dumbbell D_inf_h": [(0, 0, 1), (0, 0, -1)],
    "k3 triangle D3h": [(1, 0, 0), (-sp.Rational(1, 2), s3 / 2, 0), (-sp.Rational(1, 2), -s3 / 2, 0)],
    "k4 tetrahedron Td": [(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)],
    "k4 square D4h": [(1, 0, 0), (0, 1, 0), (-1, 0, 0), (0, -1, 0)],
    "k4 centred triangle D3h": [(0, 0, 0), (1, 0, 0), (-sp.Rational(1, 2), s3 / 2, 0),
                                (-sp.Rational(1, 2), -s3 / 2, 0)],
    "k5 pentagon D5h": [(sp.cos(2 * sp.pi * j / 5), sp.sin(2 * sp.pi * j / 5), 0) for j in range(5)],
    "k5 tetrahedron+centre Td": [(0, 0, 0), (1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)],
    "k6 octahedron Oh": [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)],
    "k8 cube Oh": [tuple(v) for v in itertools.product((1, -1), repeat=3)],
}
BIPYRAMID = "k5 trigonal bipyramid D3h (family)"


def bipyramid(h):
    """Equilateral triangle of unit circumradius plus apexes at ±h·√2 (h=1: all edges equal √3)."""
    z = h * sp.sqrt(2)
    return CONF["k3 triangle D3h"] + [(0, 0, z), (0, 0, -z)]


def signed_perms():
    for perm in itertools.permutations(range(3)):
        for signs in itertools.product((1, -1), repeat=3):
            M = sp.zeros(3)
            for i in range(3):
                M[i, perm[i]] = signs[i]
            yield M


def rot_z(t):
    c, s = sp.cos(t), sp.sin(t)
    return sp.Matrix([[c, -s, 0], [s, c, 0], [0, 0, 1]])


def candidate_ops(n):
    """Signed permutations, rotations about z by 2πj/n and the reflections z→-z, y→-y combined."""
    ops = list(signed_perms())
    refls = (sp.eye(3), sp.diag(1, 1, -1), sp.diag(1, -1, 1), sp.diag(1, -1, -1))
    for j in range(n):
        rz = sp.simplify(rot_z(2 * sp.pi * j / n))
        for refl in refls:
            ops.append(rz * refl)
    return ops


def stabiliser(pts, n_rot):
    """Elements g in a generous finite subset of O(3), with the induced vertex permutation."""
    P = [sp.Matrix(v) for v in pts]
    P_num = [[mp.mpf(sp.N(c, 25)) for c in v] for v in pts]
    tol = mp.mpf(10) ** -12
    out = []
    for g in candidate_ops(n_rot):
        g_num = [[mp.mpf(sp.N(g[a, b], 25)) for b in range(3)] for a in range(3)]
        perm = []
        for idx_v, v in enumerate(P):
            vn = P_num[idx_v]
            img_n = [mp.fsum(g_num[a][b] * vn[b] for b in range(3)) for a in range(3)]
            cand = [j for j, un in enumerate(P_num)
                    if max(abs(img_n[a] - un[a]) for a in range(3)) < tol]
            if not cand:
                break
            img = sp.simplify(g * v)
            hit = [j for j in cand if sp.simplify(img - P[j]) == sp.zeros(3, 1)]
            if not hit:
                break
            perm.append(hit[0])
        else:
            out.append((g, perm))
    return out


def fixed_dim(pts, n_rot):
    """dim of Fix(H) in centroid-zero configuration space (R^3)^k, exact."""
    k = len(pts)
    H = stabiliser(pts, n_rot)
    # Build exact row-echelon basis incrementally over Q(radicals) using deduplicated rows.
    # Keep exact zero-check via simplify/radsimp only on non-trivial entries.
    seen_rows = set()
    uniq = []
    for g, perm in H:
        # action: (g·x)_{perm[i]} = g x_i  ->  constraint x_{perm[i]} - g x_i = 0
        for i in range(k):
            for a in range(3):
                row = [sp.Integer(0)] * (3 * k)
                row[3 * perm[i] + a] += 1
                for b in range(3):
                    val = g[a, b]
                    if val != 0:
                        row[3 * i + b] -= val
                trow = tuple(row)
                if any(x != 0 for x in trow) and trow not in seen_rows:
                    seen_rows.add(trow)
                    uniq.append(row)
    for a in range(3):
        row = [sp.Integer(0)] * (3 * k)
        for i in range(k):
            row[3 * i + a] = sp.Integer(1)
        trow = tuple(row)
        if trow not in seen_rows:
            seen_rows.add(trow)
            uniq.append(row)
    # Incremental exact Gaussian elimination over SymPy expressions so we never
    # blow up on hundreds of redundant rows (only at most 3*k pivots exist).
    pivots: dict[int, list] = {}
    for row in uniq:
        r = list(row)
        for col in sorted(pivots):
            c = r[col]
            if c == 0:
                continue
            prow = pivots[col]
            r = [sp.cancel(r[j] - c * prow[j]) if (r[j] != 0 or prow[j] != 0) else sp.Integer(0)
                 for j in range(3 * k)]
        pcol = None
        for j, val in enumerate(r):
            if val != 0:
                sv = sp.simplify(val)
                if sv != 0:
                    r[j] = sv
                    pcol = j
                    break
                r[j] = sp.Integer(0)
        if pcol is not None:
            inv = sp.Integer(1) / r[pcol]
            pivots[pcol] = [sp.simplify(x * inv) if x != 0 else sp.Integer(0) for x in r]
            if len(pivots) == 3 * k:
                break
    return 3 * k - len(pivots), len(H)


def f_of(pts_num, x):
    """Shape factor at centre-rms / cluster-rms = x (both in lattice units)."""
    k = len(pts_num)
    cen = [mp.fsum(v[a] for v in pts_num) / k for a in range(3)]
    P = [[v[a] - cen[a] for a in range(3)] for v in pts_num]
    rc2 = mp.fsum(mp.fsum(c ** 2 for c in v) for v in P) / k
    scale = x * mp.sqrt(B2) / mp.sqrt(rc2)
    E = k * E0
    for i in range(k):
        for j in range(i + 1, k):
            d = scale * mp.sqrt(mp.fsum((P[i][a] - P[j][a]) ** 2 for a in range(3)))
            E += cluster_pair(d)
    r_rms = mp.sqrt(B2 + rc2 * scale ** 2)
    Q = mp.mpf(k)
    return E * r_rms / Q ** 2           # per-alpha unit charge; f is charge-scale invariant


def num(pts):
    return [[mp.mpf(sp.N(c, 50)) for c in v] for v in pts]


def x_prod(A):
    return mp.sqrt((mp.mpf(A) / 4) ** (mp.mpf(2) / 3) - 1)


if __name__ == "__main__":
    checks, out = [], {"f0": mp.nstr(F0, 12)}
    checks.append(("alpha density reproduces f0 = 0.520011", abs(F0 - mp.mpf("0.520011")) < mp.mpf("5e-7")))
    # shell_pair sanity: far apart -> 1/d; concentric -> 1/max
    checks.append(("shell pair far = 1/d", abs(shell_pair(1, 2, 10) - mp.mpf(1) / 10) < mp.mpf(10) ** -30))
    checks.append(("shell pair concentric = 1/max", abs(shell_pair(1, 3, mp.mpf(10) ** -12) - mp.mpf(1) / 3) < mp.mpf(10) ** -10))
    checks.append(("shell pair symmetric", abs(shell_pair(1, 2, mp.mpf("1.7")) - shell_pair(2, 1, mp.mpf("1.7"))) < mp.mpf(10) ** -30))
    BALL = (mp.mpf(3) / 5) ** mp.mpf(1.5)
    PSHELL = {6: mp.mpf("0.5097"), 8: mp.mpf("0.5088"), 4: mp.mpf("0.5117")}
    rows = {}
    nrot = {n: (3 if "triangle" in n else 5 if "pentagon" in n else 4) for n in CONF}
    for name, pts in CONF.items():
        k = len(pts)
        dim, order = fixed_dim(pts, nrot[name])
        A = 4 * k
        xp = x_prod(A)
        band = {mp.nstr(x, 3): mp.nstr(f_of(num(pts), x), 6) for x in (mp.mpf("0.5"), mp.mpf(1), mp.mpf("1.5"), mp.mpf(2), mp.mpf(3))}
        fp = f_of(num(pts), xp)
        rows[name] = {"A": A, "Z": 2 * k, "dim_Fix": dim, "stabiliser_found": order,
                      "x_prod": mp.nstr(xp, 6), "f_prod": mp.nstr(fp, 8), "band": band}
        print(f"{name:28s} A={A:2d} dimFix={dim} |H|>={order:3d} x={mp.nstr(xp,5)} f={mp.nstr(fp,7)} band={band}")
    fam = {}
    for h in ("0.5", "0.75", "1", "1.25", "1.5"):
        pts = bipyramid(sp.Rational(h) if "." not in h else sp.nsimplify(h))
        fam[h] = mp.nstr(f_of(num(pts), x_prod(20)), 8)
    dimb, _ = fixed_dim(bipyramid(1), 3)
    rows[BIPYRAMID] = {"A": 20, "Z": 10, "dim_Fix": dimb, "f_prod_by_h": fam}
    print(BIPYRAMID, "dimFix", dimb, fam)

    isolated = [n for n, r in rows.items() if r["dim_Fix"] == 1]
    checks.append(("all listed candidates isolated mod scale (dim Fix = 1)", len(isolated) == len(CONF)))
    checks.append(("bipyramid not isolated (dim Fix = 2)", dimb == 2))
    fp = {n: mp.mpf(r["f_prod"]) for n, r in rows.items() if "f_prod" in r}
    pre = {
        "P1 all f_prod in [0.48,0.58] and above ball": all(mp.mpf("0.48") <= v <= mp.mpf("0.58") and v > BALL for v in fp.values()),
        "P2 cluster f > p-shell f for 12C, 16O": fp["k3 triangle D3h"] > PSHELL[6] and fp["k4 tetrahedron Td"] > PSHELL[8],
        "P3 Td lowest f among k=4 at x=1": min((mp.mpf(rows[n]["band"]["1.0"]), n) for n in rows if n.startswith("k4"))[1] == "k4 tetrahedron Td",
        "P4 bipyramid f varies < 2 %": (max(map(mp.mpf, fam.values())) / min(map(mp.mpf, fam.values())) - 1) < mp.mpf("0.02"),
    }
    from coulomb_energy import coulomb_energy_mev  # noqa: E402
    eff = {}
    for name, (Z, A) in {"20Ne (bipyramid h=1)": (10, 20), "24Mg (octahedron)": (12, 24), "32S (cube)": (16, 32)}.items():
        fc = mp.mpf(fam["1"]) if A == 20 else fp["k6 octahedron Oh" if A == 24 else "k8 cube Oh"]
        Eb = coulomb_energy_mev(Z, A, shape="uniform_ball", cell="one")
        eff[name] = {"E_C_ball_MeV": mp.nstr(Eb, 6), "E_C_cluster_MeV": mp.nstr(Eb * fc / BALL, 6),
                     "rel_change": mp.nstr(fc / BALL - 1, 4)}
    pre["P5 |dE_C| < 15 % at 20Ne, 24Mg, 32S"] = all(abs(mp.mpf(v["rel_change"])) < mp.mpf("0.15") for v in eff.values())
    print("effect:", eff)
    for k_, v in pre.items():
        print(("HELD  " if v else "MISSED"), k_)
    for k_, v in checks:
        print(("PASS" if v else "FAIL"), k_)
    out.update(rows=rows, effect=eff, predictions={k_: bool(v) for k_, v in pre.items()},
               checks={k_: bool(v) for k_, v in checks}, ball=mp.nstr(BALL, 8), n_shells=len(R))
    from qou_substrate.witness import atomic_write_json
    atomic_write_json(HERE / "cluster-point-group-coulomb.result.json", out, default=str)
    sys.exit(0 if all(v for _, v in checks) else 1)
