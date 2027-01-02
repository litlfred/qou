"""Turaev-Viro weight of an octahedral cell at the proton-pin q0 (bean qou-h1e0, route 2).
Readings and predictions P1-P5 in PREREGISTRATION.md (committed before this ran).
No AME value is used. All arithmetic in mpmath."""
from __future__ import annotations
import itertools, json, os, sys
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default, WitnessBuilder as _WB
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
Q = mp.mpf(str(q_at()))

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

def tet_ref(j):
    return sixj(j, j, j, j, j, j)

def main():
    out = {"q0": mp.nstr(Q, 30)}
    # sanity: orthogonality of symmetric 6j  sum_f d_f {a b f; c d e}{a b f; c d e'} = delta/d_e
    a, b, c, dd, e = 2, 2, 2, 2, 2
    orth = sum(d(f) * sixj(a, b, f, c, dd, e) ** 2 for f in range(0, 9)) * d(e)
    out["orthogonality_check_1_minus"] = mp.nstr(1 - orth, 5)
    # P1: Pachner 4-4 with generic admissible labels (all distinct-ish, found by search)
    import random
    random.seed(1)
    found = None
    for _ in range(4000):
        lab = {}
        for (u, v) in EDGES:
            lab[frozenset((u, v))] = random.choice([2, 3, 4])
        zs = [z_oct(lab, ax) for ax in range(3)]
        if all(abs(z) > mp.mpf(10) ** -20 for z in zs):
            found = (lab, zs); break
    if found:
        zs = found[1]
        out["P1_three_diagonals"] = [mp.nstr(z, 25) for z in zs]
        out["P1_max_rel_spread_signed"] = mp.nstr(max(abs(zs[i] / zs[0] - 1) for i in range(3)), 5)
        out["P1_max_rel_spread_modulus"] = mp.nstr(max(abs(abs(zs[i]) / abs(zs[0]) - 1) for i in range(3)), 5)
    # uniform boundary
    rows = []
    for j2 in (2, 4, 6):  # j = 1, 2, 3
        lab = {frozenset((u, v)): j2 for (u, v) in EDGES}
        zf = z_oct(lab, 0)
        zsame = d(0) * sixj(0, j2, j2, j2, j2, j2) ** 4
        wt = tet_ref(j2)
        rows.append({"j": j2 // 2, "W_tet": mp.nstr(wt, 15), "Z_full": mp.nstr(zf, 15),
                     "Z_same_k0": mp.nstr(zsame, 15), "d_j^-4": mp.nstr(d(j2) ** -4, 15),
                     "n_eff_full": mp.nstr(mp.log(abs(zf)) / mp.log(abs(wt)), 10) if wt != 0 and zf > 0 else None,
                     "n_eff_same": mp.nstr(mp.log(zsame) / mp.log(abs(wt)), 10) if wt != 0 else None})
    out["uniform"] = rows
    # P5 reference
    rho2 = qn(2) * qn(3) / qn(4)
    hinge = qn(2) ** 2 / (qn(3) ** 2 * qn(4))
    ref = {"rho2": mp.nstr(rho2, 15), "hinge": mp.nstr(hinge, 15)}
    for j2 in range(0, 9):
        ref[f"{{jjj;jjj}} 2j={j2}"] = mp.nstr(tet_ref(j2), 12)
    ref["{1/2 1/2 1; 1/2 1/2 1}"] = mp.nstr(sixj(1, 1, 2, 1, 1, 2), 12)
    ref["{1 1 1; 1/2 1/2 1/2}"] = mp.nstr(sixj(2, 2, 2, 1, 1, 1), 12)
    out["P5_reference"] = ref
    # P4 bound: T_eff/A = 0.37 + (n/4)*0.69 <= 1
    out["P4_n_eff_max_208Pb"] = 4 * (1 - 0.37) / 0.69  # float64-ok: frozen witness f64_repr_strings float field
    json.dump(_WB.stamp_staleness_metadata(q0_stamped(f64_repr_strings(out), "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), open(os.path.join(HERE, "octahedral-tv.witness.json"), "w"), indent=1, default=_mpf_json_default)
    print(json.dumps(out, indent=1, default=_mpf_json_default))
main()
