"""Edge label of a bonded octahedron (bean qou-h1e0). Predictions E1-E5 in PREREGISTRATION.md,
committed before this ran. 6j code copied from ../octahedral_tv_weight (PR #11853). No AME value."""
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


def tet_ref(j):
    return sixj(j, j, j, j, j, j)

def main():
    out = {"q0": mp.nstr(Q, 30)}
    two = qn(2)
    # E1: Hecke sigma on V(x)V has eigenvalue q on the 3-dim symmetric part and -1/q on the singlet.
    sig = mp.diag([Q, Q, Q, -1 / Q])  # channel basis: (j=1 triplet, j=0 singlet)
    e = Q * mp.eye(4) - sig
    P0 = e / two
    P1 = mp.eye(4) - P0
    out["E1_P0_idempotent"] = mp.nstr(mp.mnorm(P0 * P0 - P0, 1), 5)
    out["E1_P1_idempotent"] = mp.nstr(mp.mnorm(P1 * P1 - P1, 1), 5)
    out["E1_orthogonal"] = mp.nstr(mp.mnorm(P0 * P1, 1), 5)
    out["E1_e_sq_minus_2e"] = mp.nstr(mp.mnorm(e * e - two * e, 1), 5)
    out["E1_bond_channel_weights_j0_j1"] = [mp.nstr(e[3, 3], 20), mp.nstr(e[0, 0], 20)]
    EDGEL = lambda j2: {frozenset(uv): j2 for uv in EDGES}
    out["E2_Z_oct_all_j0"] = mp.nstr(z_oct(EDGEL(0), 0), 20)
    out["E3_Z_tet_all_j0"] = mp.nstr(tet_ref(0), 20)
    z1 = z_oct(EDGEL(2), 0)
    out["E4_n_eff_all_j1"] = mp.nstr(mp.log(abs(z1)) / mp.log(abs(tet_ref(2))), 10)
    # E5: each edge carries the bond, expanded over channels with weights (w0, w1) = ([2], 0)
    import itertools
    w = {0: two, 2: mp.mpf(0)}
    tot = mp.mpf(0)
    for labs in itertools.product((0, 2), repeat=len(EDGES)):
        amp = mp.mpf(1)
        for l in labs:
            amp *= w[l]
        if amp == 0:
            continue
        tot += amp * z_oct({frozenset(uv): l for uv, l in zip(EDGES, labs)}, 0)
    out["E5_bonded_octahedron"] = mp.nstr(tot, 25)
    out["E5_two_pow_12"] = mp.nstr(two ** 12, 25)
    out["E5_rel_diff"] = mp.nstr(tot / two ** 12 - 1, 5)
    json.dump(_WB.stamp_staleness_metadata(q0_stamped(f64_repr_strings(out), "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), open(os.path.join(HERE, "edge-label.witness.json"), "w"), indent=1, default=_mpf_json_default)
    print(json.dumps(out, indent=1, default=_mpf_json_default))
main()
