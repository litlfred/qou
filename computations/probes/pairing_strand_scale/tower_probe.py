"""PREREGISTRATION_TOWER.md (preregistration 10). Diagnostic only, scope (a), nothing wired.

Exact pairing (constant-G pairing Hamiltonian) on the orbit tower: seniority-zero matrices on windows of 2t+1 corpus Nilsson orbits,
lowest eigenvalue as an Arb-certified enclosure. Every input is a closed-form cut (q0 certified ball, CAL constants as exact rationals,
Arb ball arithmetic). Conditional on PairClosure27 and RadialSpinOrbitReductionHypothesis (no instances). AME2020 comparison only.
Usage: python3 tower_probe.py [stride]  (stride > 1 = smoke run on every stride-th point; the committed witness uses stride 1)
"""
import os, sys, json, itertools
from fractions import Fraction as Q
HERE = os.path.dirname(os.path.abspath(__file__)); R = os.path.join(HERE, "..", "..", "..")
sys.path[:0] = [os.path.join(R, "tools", "qou-substrate", "python")]
from flint import arb, arb_mat, acb_mat, fmpq, ctx
PREC = 240
ctx.prec = PREC
from qou_substrate.exact import q0_ball
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
from qou_substrate.constants import M_P_MEV_STR
STRIDE = int(sys.argv[1]) if len(sys.argv) > 1 else 1
ex = lambda s: arb(fmpq(Q(str(s)).numerator, Q(str(s)).denominator))
q = q0_ball(PREC)
HBARC = ex("197.3269804152"); MPI = ex("139.57039"); MP = ex(M_P_MEV_STR); EPS = ex("0.449")   # as coulomb_energy.py / probes
LBAR = HBARC / MPI
DIMQ27 = (q ** 2 + 1 + q ** -2) ** 2 * (q ** 4 + 1 + q ** -4)
C, D = -(q - 1), -(q - 1) / 4
def hbar_omega(A):
    return arb(5) / 4 * (arb(3) / 2).root(3) * (HBARC ** 2 / MP) / LBAR ** 2 / arb(A).root(3)
NMAX = 9
def orbits():
    out = []
    for Nsh in range(NMAX + 1):
        for l in range(Nsh % 2, Nsh + 1, 2):
            for al in (True, False):
                if not al and l == 0: continue
                ls = arb(l) / 2 if al else -arb(l + 1) / 2
                e = Nsh + arb(3) / 2 + D * (l * (l + 1) - arb(Nsh * (Nsh + 3)) / 2) + C * ls
                twoj = 2 * l + 1 if al else 2 * l - 1
                out.append((e, Nsh, l, 0 if al else 1, (twoj + 1) // 2))
    # order by energy; certify the order is decided (balls disjoint) or fall back to the preregistered tie rule
    def key(o):
        return (float(o[0].mid()), o[1], o[2], o[3])
    out.sort(key=key)
    for a, b in zip(out, out[1:]):
        assert not (a[0] > b[0]), "orbit order not certified"
    return [(e, Om) for e, *_r, Om in out]
ORB = orbits()
def lowest(M):
    ev = acb_mat(M).eig()
    re = sorted((e.real for e in ev), key=lambda x: float(x.mid()))
    if len(re) > 1:
        assert re[0] < re[1] or re[0].overlaps(re[1]) and abs(float(re[0].mid()) - float(re[1].mid())) < 1e-60, "lowest not separated"
    return re[0]
_cache = {}
def pair_energy(es, Oms, M, g):
    """Lowest seniority-zero energy (units of hbar*omega) of M pairs on levels es with capacities Oms, strength g."""
    key = (tuple(Oms), M, id(es), g.mid().str(30))
    basis = [m for m in itertools.product(*[range(o + 1) for o in Oms]) if sum(m) == M]
    if not basis: return None, 0
    if len(basis) == 1 and M == 0: return arb(0), 1
    idx = {b: i for i, b in enumerate(basis)}; n = len(basis)
    H = arb_mat(n, n)
    for i, m in enumerate(basis):
        H[i, i] = sum((2 * es[k] * m[k] for k in range(len(m))), arb(0)) - g * sum(m[k] * (Oms[k] - m[k] + 1) for k in range(len(m)))
        for kp in range(len(m)):
            if m[kp] == 0: continue
            for k in range(len(m)):
                if k == kp or m[k] == Oms[k]: continue
                m2 = list(m); m2[kp] -= 1; m2[k] += 1; j = idx[tuple(m2)]
                H[j, i] = -g * (arb(m[kp] * (Oms[kp] - m[kp] + 1)) * arb((m[k] + 1) * (Oms[k] - m[k]))).sqrt()
    return lowest(H), n
def window_energy(es, Oms, nw, g):
    if nw % 2 == 0:
        return pair_energy(es, Oms, nw // 2, g)
    best, dim = None, 0
    for b in range(len(es)):
        if Oms[b] == 0: continue
        O2 = list(Oms); O2[b] -= 1
        E, d = pair_energy(es, O2, (nw - 1) // 2, g); dim = max(dim, d)
        if E is None: continue
        E = E + es[b]
        if best is None or float(E.mid()) < float(best.mid()): best = E
    return best, dim
def fermi_index(n):
    tot = 0
    for i, (e, Om) in enumerate(ORB):
        tot += 2 * Om
        if n <= tot: return i
    raise ValueError(n)
def model_d3(A, n, t, dimcap=None):
    f = fermi_index(n); lo = max(f - t, 0); hi = f + t
    below = sum(2 * Om for e, Om in ORB[:lo])
    es = [e for e, Om in ORB[lo:hi + 1]]; Oms = [Om for e, Om in ORB[lo:hi + 1]]
    g = DIMQ27 * EPS / A / hbar_omega(A)
    if dimcap is not None:
        # dimension check before any eigen work: the largest seniority-zero block among the three particle numbers
        def dimof(Ms, Om):
            return sum(1 for m in itertools.product(*[range(o + 1) for o in Om]) if sum(m) == Ms)
        big = max(dimof((n + d - below) // 2, Oms) for d in (-1, 0, 1))
        if big > dimcap: return None, big
    Es = []; dmax = 0
    for d in (-1, 0, 1):
        nw = n + d - below
        if nw < 0 or nw > 2 * sum(Oms): return None, 0
        E, dim = window_energy(es, Oms, nw, g); dmax = max(dmax, dim)
        if E is None: return None, dim
        Es.append(E)
    return (-Es[0] + 2 * Es[1] - Es[2]) / 2 * hbar_omega(A), dmax
ame = json.load(open(os.path.join(HERE, "..", "..", "data", "ame2020.json")), parse_float=str)["entries"]
B = {(int(e["Z"]), int(e["N"])): Q(str(e["binding_energy_total_keV"])) / 1000 for e in ame
     if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
pts = []
for (Z, N), b in B.items():
    if N % 2 and (Z, N - 1) in B and (Z, N + 1) in B: pts.append(("N", Z, N, N, (B[(Z, N - 1)] - 2 * b + B[(Z, N + 1)]) / 2))
    if Z % 2 and (Z - 1, N) in B and (Z + 1, N) in B: pts.append(("Z", Z, N, Z, (B[(Z - 1, N)] - 2 * b + B[(Z + 1, N)]) / 2))
pts = sorted(p for p in pts if 17 <= p[1] + p[2] <= 400)[::STRIDE]
bins = [(17, 30), (31, 56), (57, 100), (101, 150), (151, 220), (221, 400)]
def median(v):
    v = sorted(v, key=lambda x: float(x.mid())); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()  # before fl() lifts arb midpoints to mpf
fl = lambda x: mp.mpf(x.mid().str(60, radius=False))  # exact midpoint as mpf (was float64)
def _dec(x, k):  # exact k-decimal string for the witness (replaces float round; raw-float64 ratchet)
    x = mp.mpf(x.numerator) / x.denominator if hasattr(x, "denominator") else mp.mpf(x)
    n = int(mp.nint(x * 10**k)); s = "-" if n < 0 else ""; n = abs(n)
    return f"{s}{n // 10**k}.{n % 10**k:0{k}d}" if k else f"{s}{n}"
res = {0: {}, 1: {}, 2: {}}; skipped2 = 0
for i, (s, Z, N, n, d) in enumerate(pts):
    A = Z + N; dm = ex(Q(d))
    for t in (0, 1, 2):
        m3, dim = model_d3(A, n, t, dimcap=120 if t == 2 else None)
        if m3 is None:
            if t == 2: skipped2 += 1
            continue
        res[t][(s, Z, N)] = (dm, m3)
    if i % 200 == 0: print(i, len(pts), flush=True)
out = {"q0": q.mid().str(20), "prec_bits": PREC, "stride": STRIDE, "n_points": len(pts), "t2_skipped_dimcap": skipped2, "trials": {}}
for t in (0, 1, 2):
    rs = {(s, Z, N): dm / m3 for (s, Z, N), (dm, m3) in res[t].items() if fl(m3) > 0}
    nonpos = sum(1 for v in res[t].values() if fl(v[1]) <= 0)
    med = {}
    for lo, hi in bins:
        for sp in "NZ":
            v = [r for (s, Z, N), r in rs.items() if s == sp and lo <= Z + N <= hi]
            med[f"{lo}-{hi}{sp}"] = median(v) if v else None
    vals = [fl(v) for v in med.values() if v is not None]; mean = mp.fsum(vals) / len(vals)
    out["trials"][f"t{t}"] = {"bins": {k: (_dec(fl(v), 4) if v is not None else None) for k, v in med.items()},
                              "spread_pct": _dec(100 * (max(vals) - min(vals)) / mean, 2), "median_r": _dec(fl(median(list(rs.values()))), 4),
                              "n_used": len(rs), "n_model_nonpositive": nonpos}
    print(t, out["trials"][f"t{t}"], flush=True)
common = [k for k in res[2] if k in res[1] and fl(res[2][k][1]) != 0]
rel = [abs(res[2][k][1] - res[1][k][1]) / abs(res[2][k][1]) for k in common]
out["filtration_median_rel_change_t1_to_t2"] = _dec(fl(median(rel)), 4) if rel else None
out["filtration_n"] = len(common)
T = out["trials"]
m = mp.mpf  # predictions read the recorded (rounded) strings, as they read the rounded floats before
out["predictions"] = {"P54_t1_spread_lt_25": m(T["t1"]["spread_pct"]) < 25,
                      "P55_t1_median_r_in_0p67_1p5": m("0.67") <= m(T["t1"]["median_r"]) <= m("1.5"),
                      "P56_filtration_settles_lt_20pct": out["filtration_median_rel_change_t1_to_t2"] is not None and m(out["filtration_median_rel_change_t1_to_t2"]) < m("0.2"),
                      "P57_t1_spread_lt_V1_35p4": m(T["t1"]["spread_pct"]) < m("35.4")}
print(json.dumps(out["predictions"], default=_mpfj))
_awj(os.path.join(HERE, "tower.witness.json" if STRIDE == 1 else f"tower-stride{STRIDE}.smoke.json"), q0_stamped(out, "proton"), indent=1)
