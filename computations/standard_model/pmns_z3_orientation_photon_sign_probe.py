"""P6 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P6).

Lift each generator of the P5 charged-lepton Z3 <(1 2 4)> to the Hecke image of its shortest
gamma-gamma word (products of the ruled photon vertex V_i = sigma_i sigma_{i+1}^-1, reading A).
Readout as in P4 (seminormal / Gelfand-Tsetlin neutrino basis). mpmath 50 dps, proton q0.
"""
import json, sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in ("tools/qou-substrate/python", "computations/substrate", "computations", "computations/standard_model"):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import itertools  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pmns_theta13_hecke_deformation_probe import sigma, reduced_word, order3  # noqa: E402
from pmns_trimaximal_gt_basis_probe import DPS  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

MAXV = 6  # vertices; 12 crossings


def s_apply(p, i):
    """Permutation convention matched to reduced_word: word letters act as in P2's T_w product."""
    p = list(p)
    p[i - 1], p[i] = p[i], p[i - 1]
    return tuple(p)


def perm_of_letters(letters):
    p = (1, 2, 3, 4)
    for i in letters:
        p = s_apply(p, i)
    return p


def check_convention():
    return all(perm_of_letters(reduced_word(p)) == p for p in itertools.permutations((1, 2, 3, 4)))


def gg_words(target):
    """Shortest gamma-gamma words (vertex indices 1..2, 1-based strands) with permutation target."""
    for n in range(1, MAXV + 1):
        hits = []
        for vs in itertools.product((1, 2), repeat=n):
            letters = [x for v in vs for x in (v, v + 1)]
            if perm_of_letters(letters) == target:
                hits.append(list(vs))
        if hits:
            return n, hits
    return None, []


def hecke(vs, q):
    M = mp.eye(3)
    for v in vs:
        M = M * sigma(v, q) * mp.inverse(sigma(v + 1, q))
    return M


def reactor(M, q):
    nu = [[mp.mpf(1) if r == k else mp.mpf(0) for r in range(3)] for k in range(3)]
    _, EV = mp.eig(M)
    return [[abs(mp.fdot([mp.conj(EV[r, a]) for r in range(3)], nu[b])) ** 2 / mp.norm(EV[:, a]) ** 2
             for b in range(3)] for a in range(3)]


def run():
    set_compute_dps(DPS)
    q0 = q_at(DPS)
    q1 = mp.mpf(1) + mp.mpf(10) ** -20
    conv = check_convention()
    gens = [(2, 4, 3, 1), (4, 1, 3, 2)]
    res = []
    for g in gens:
        n, hits = gg_words(g)
        mats = [hecke(vs, q0) for vs in hits]
        same = all(mp.mnorm(m - mats[0], 1) < mp.mpf(10) ** -40 for m in mats) if mats else None
        entry = None
        if mats:
            t1 = reactor(hecke(hits[0], q1), q1)
            a, b = min(((a, b) for a in range(3) for b in range(3)), key=lambda ab: t1[ab[0]][ab[1]])
            vals = sorted({mp.nstr(reactor(m, q0)[a][b], 15) for m in mats})
            entry = {"reactor_q0_values": vals, "reactor_q_to_1": mp.nstr(t1[a][b], 6),
                     "table_q_to_1": [[mp.nstr(x, 6) for x in r] for r in t1]}
        res.append({"g": list(g), "shortest_gg_vertices": n, "words": hits,
                    "all_shortest_same_hecke": same, "readout": entry})
    lens = [r["shortest_gg_vertices"] for r in res]
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P6",
           "q0": mp.nstr(q0, 30), "convention_check": conv, "generators": res,
           "orientation_fixed": lens[0] != lens[1] and None not in lens}
    with open(_HERE / "pmns-z3-orientation-photon-sign.witness.json", "w") as f:
        json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    run()
