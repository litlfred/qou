"""P5 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P5).

Which Z3 subgroups of S4 (strands 1,2,3 colour, 4 weak) are invariant under the residual symmetry
{e,(12)} left by G_nu = <(12)>? Exact permutation arithmetic; then the P4 readout for each generator
of the surviving colour-weak-mixing subgroup (mpmath, proton q0, via the P4 probe).
"""
import itertools, json, sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in ("tools/qou-substrate/python", "computations/substrate", "computations", "computations/standard_model"):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from pmns_theta13_hecke_deformation_probe import order3, reduced_word  # noqa: E402
from pmns_trimaximal_gt_basis_probe import table, DPS  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

PTS = (1, 2, 3, 4)


def comp(a, b):  # (a*b)(x) = a(b(x)), permutations as tuples p[x-1]
    return tuple(a[b[x - 1] - 1] for x in PTS)


def inv(a):
    r = [0] * 4
    for x in PTS:
        r[a[x - 1] - 1] = x
    return tuple(r)


def run():
    t12 = (2, 1, 3, 4)
    subs = {}
    for p in itertools.permutations(PTS):
        if order3(p):
            subs.setdefault(frozenset({p, inv(p)}), None)
    rows = []
    for S in subs:
        conj = frozenset(comp(comp(t12, g), inv(t12)) for g in S)
        g = sorted(S)[0]
        fixed = [x for x in PTS if g[x - 1] == x][0]
        rows.append({"generators": sorted(list(x) for x in S), "fixed_strand": fixed,
                     "mixes_colour_and_weak": fixed != 4, "invariant_under_12": conj == S})
    surv = [r for r in rows if r["invariant_under_12"] and r["mixes_colour_and_weak"]]
    q0 = q_at(DPS)
    readout = []
    if len(surv) == 1:
        for g in surv[0]["generators"]:
            t0, _ = table(tuple(g), q0)
            t1, _ = table(tuple(g), mp.mpf(1) + mp.mpf(10) ** -20)
            a, b = min(((a, b) for a in range(3) for b in range(3)), key=lambda ab: t1[ab[0]][ab[1]])
            readout.append({"g": g, "word": reduced_word(tuple(g)), "reactor_q0": mp.nstr(t0[a][b], 15),
                            "reactor_q_to_1": mp.nstr(t1[a][b], 6)})
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P5",
           "q0": mp.nstr(q0, 30), "subgroups": sorted(rows, key=lambda r: r["fixed_strand"]),
           "unique_mixing_invariant_subgroup": len(surv) == 1, "readout": readout,
           "generator_independent": len({r["reactor_q0"] for r in readout}) == 1 if readout else None}
    with open(_HERE / "pmns-charged-lepton-z3-equivariance.witness.json", "w") as f:
        json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    print(json.dumps({k: out[k] for k in ("subgroups", "unique_mixing_invariant_subgroup", "readout", "generator_independent")}, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    run()
