"""Turaev-Viro weight of an octahedral cell at the proton-pin q0 (bean qou-h1e0, route 2).
Readings and predictions P1-P5 in PREREGISTRATION.md (committed before this ran).
No AME value is used. All arithmetic in mpmath."""
from __future__ import annotations
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
import itertools, json, os, sys
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.precision import f64_repr_strings  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"),
                os.path.join(COMP, "..", "tools", "qou-substrate", "python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
from q_parameter import q_at
Q = q_at(mp.mp.dps)

def qn(n):  # symmetric q-number [n]
    return (Q**n - Q**-n) / (Q - 1 / Q)
def qf(n):
    r = mp.mpf(1)
    for i in range(1, int(n) + 1):
        r *= qn(i)
    return r
def d(j2):  # quantum dim of spin j2/2
    return qn(j2 + 1)
# spins are carried as doubled integers (2j)
def adm(a, b, c):
    return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b
def tri(a, b, c):  # Delta(abc), doubled labels
    s = (a + b + c) // 2
    return mp.sqrt(qf(s - a) * qf(s - b) * qf(s - c) / qf(s + 1))
def sixj(j1, j2, j3, j4, j5, j6):
    """symmetric q-6j {j1 j2 j3; j4 j5 j6}, triads (123)(156)(426)(453), doubled labels."""
    T = [(j1, j2, j3), (j1, j5, j6), (j4, j2, j6), (j4, j5, j3)]
    if not all(adm(*t) for t in T):
        return mp.mpf(0)
    pref = mp.mpf(1)
    for t in T:
        pref *= tri(*t)
    S = [sum(t) // 2 for t in T]
    Qd = [(j1 + j2 + j4 + j5) // 2, (j2 + j3 + j5 + j6) // 2, (j3 + j1 + j6 + j4) // 2]
    tot = mp.mpf(0)
    for z in range(max(S), min(Qd) + 1):
        den = mp.mpf(1)
        for s in S: den *= qf(z - s)
        for qd in Qd: den *= qf(qd - z)
        tot += (-1) ** z * qf(z + 1) / den
    return pref * tot

EDGES = [(u, v) for u in range(6) for v in range(u + 1, 6) if not (u // 2 == v // 2)]
def z_oct(lab, axis):
    """lab: dict frozenset({u,v}) -> doubled label for the 12 edges; vertices 0..5, opposite
    pairs (0,1),(2,3),(4,5). axis = index of the pair used as diagonal."""
    N, S = 2 * axis, 2 * axis + 1
    others = [p for p in range(3) if p != axis]
    a, b = others
    ring = [2 * a, 2 * b, 2 * a + 1, 2 * b + 1]  # cyclic equator
    L = lambda u, v: lab[frozenset((u, v))]
    tot = mp.mpf(0)
    for k in range(0, 40):
        term = d(k)
        for i in range(4):
            x, y = ring[i], ring[(i + 1) % 4]
            term *= sixj(k, L(N, x), L(S, x), L(x, y), L(S, y), L(N, y))
            if term == 0: break
        tot += term
    return tot


CLS = lambda u: u // 2          # corner pair (2c, 2c+1) = one class
def make_lab(x, y, z):
    pair = {frozenset((0, 1)): None}
    t = {(0, 1): x, (0, 2): y, (1, 2): z}
    return {frozenset((u, v)): t[tuple(sorted((CLS(u), CLS(v))))] for (u, v) in EDGES}
def admissible_triple(x, y, z):
    return adm(x, y, z)
def main():
    rows = []
    q1_bad = q2_bad = q3_bad = 0
    triples = [(x, y, z) for x in range(3) for y in range(3) for z in range(3) if adm(x, y, z)]
    zs_by = {}
    for (x, y, z) in triples:
        lab = make_lab(x, y, z)
        zs = [z_oct(lab, ax) for ax in range(3)]
        zs_by[(x, y, z)] = zs
        mods = [abs(v) for v in zs]
        ok1 = all(abs(m - mods[0]) <= mp.mpf(10) ** -40 * (1 + mods[0]) for m in mods)
        if not ok1: q1_bad += 1
        zsame = d(0) * sixj(0, x, x, z, y, y) * sixj(0, x, x, z, y, y) * sixj(0, x, x, z, y, y) * sixj(0, x, x, z, y, y)
        pred = (d(x) * d(y)) ** -2
        ok2 = abs(zsame - pred) <= mp.mpf(10) ** -40
        if not ok2: q2_bad += 1
        rows.append({"labels_doubled": [x, y, z], "Z_diag_A": mp.nstr(zs[0], 20),
                     "Z_diag_B": mp.nstr(zs[1], 20), "Z_diag_C": mp.nstr(zs[2], 20),
                     "Z_same_A": mp.nstr(zsame, 20), "pred_Q2": mp.nstr(pred, 20),
                     "Q1_modulus_equal": bool(ok1), "Q2_holds": bool(ok2)})
    import itertools
    for (x, y, z) in triples:
        base = abs(zs_by[(x, y, z)][0])
        for p in itertools.permutations((x, y, z)):
            if p in zs_by and abs(abs(zs_by[p][0]) - base) > mp.mpf(10) ** -40 * (1 + base):
                q3_bad += 1
    out = {"q0": mp.nstr(Q, 30), "n_triples": len(triples), "Q1_violations": q1_bad,
           "Q2_violations": q2_bad, "Q3_violations": q3_bad, "rows": rows}
    uni = [r for r in rows if r["labels_doubled"] == [2, 2, 2]]
    out["Q4_uniform_j1_Z_full"] = uni[0]["Z_diag_A"] if uni else None
    json.dump(_WB.stamp_staleness_metadata(q0_stamped(f64_repr_strings(out), "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), open(os.path.join(HERE, "octahedral-coset-labels.witness.json"), "w"), indent=1, default=_mpf_json_default)
    print(json.dumps({k: v for k, v in out.items() if k != "rows"}, indent=1, default=_mpf_strict_json_default))
    for r in rows: print(r["labels_doubled"], r["Z_diag_A"], r["Z_diag_B"], r["Z_diag_C"], r["Z_same_A"])
main()
