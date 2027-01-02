"""P2b probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P2b).

Lift the S4 residual generators by the spectral-parameter R-matrix (the affine-Hecke intertwiner)
R_i(u) = sigma_i - (q - q^-1)/(1 - u), with u the Jucys-Murphy ratio q^(-2(c_{i+1}-c_i)) read
off each standard tableau of shape (3,1). In Young's seminormal form this is sigma_i minus its
diagonal. Arm U keeps it as is; arm N divides by the off-diagonal scalar. Readout as in P2.
mpmath at 50 dps, proton-pinned q0. No measured value enters.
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
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pmns_theta13_hecke_deformation_probe import (  # noqa: E402
    TABS, content, qn, sigma, reduced_word, order3)
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

DPS = 50
set_compute_dps(DPS)


def jm_ratio(t, i, q):
    d = content(t, i + 1) - content(t, i)
    return q ** (-2 * d)


def rmat(i, q, arm):
    S = sigma(i, q)
    M = mp.zeros(3, 3)
    for a, t in enumerate(TABS):
        for b in range(3):
            M[a, b] = S[a, b]
        M[a, a] -= (q - 1 / q) / (1 - jm_ratio(t, i, q))
    if arm == "N":
        for a in range(3):
            for b in range(3):
                if a != b and M[a, b] != 0:
                    M[a, b] = M[a, b] / abs(M[a, b])
    return M


def lift(p, q, arm):
    M = mp.eye(3)
    for i in reduced_word(p):
        M = M * rmat(i, q, arm)
    return M


def table(p, q, arm):
    K = rmat(1, q, arm) + 2 * rmat(3, q, arm)
    _, ER = mp.eig(K)
    nu = [ER[:, k] / mp.norm(ER[:, k]) for k in range(3)]
    G = lift(p, q, arm)
    ev, EV = mp.eig(G)
    tab = [[abs(mp.fdot([mp.conj(EV[r, a]) for r in range(3)], [nu[b][r] for r in range(3)])) ** 2
            / mp.norm(EV[:, a]) ** 2 for b in range(3)] for a in range(3)]
    return tab, [mp.nstr(e, 8) for e in ev], K


def rank(M):
    s = mp.svd_r(M, compute_uv=False)
    return sum(1 for x in s if abs(x) > mp.mpf(10) ** -30)


def run():
    q0 = q_at(DPS)
    q1 = mp.mpf(1) + mp.mpf(10) ** -20
    out = {"preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P2b",
           "q0": mp.nstr(q0, 30), "dps": DPS, "arms": {}}
    for arm in ("U", "N"):
        rows = []
        for p in itertools.permutations((1, 2, 3, 4)):
            if not order3(p):
                continue
            t0, ev0, K0 = table(p, q0, arm)
            t1, _, _ = table(p, q1, arm)
            fixed = [x for x, y in zip((1, 2, 3, 4), p) if x == y][0]
            smallest0 = min(t0[a][b] for a in range(3) for b in range(3))
            smallest1 = min(t1[a][b] for a in range(3) for b in range(3))
            rows.append({"g": list(p), "fixed_strand": fixed, "word": reduced_word(p),
                         "lift_rank_q0": rank(lift(p, q0, arm)), "eigs_q0": ev0,
                         "klein_rank_q0": rank(K0),
                         "smallest_entry_q0": mp.nstr(smallest0, 15),
                         "smallest_entry_q_to_1": mp.nstr(smallest1, 15),
                         "table_q0": [[mp.nstr(x, 10) for x in r] for r in t0]})
        vals = sorted({r["smallest_entry_q0"] for r in rows})
        qdep = any(r["smallest_entry_q0"] != r["smallest_entry_q_to_1"] for r in rows)
        out["arms"][arm] = {"rows": rows, "distinct_smallest_q0": vals,
                            "single_value": len(vals) == 1, "q_dependent": qdep}
    tiny = mp.mpf(10) ** -40
    r1_zero = all(abs(rmat(1, q0, "U")[a, b]) < tiny for a in range(3) for b in range(3))
    nilp = all(mp.mnorm(lift(p, q0, "U") ** 3, 1) < tiny
               for p in itertools.permutations((1, 2, 3, 4)) if order3(p))  # L^3 = 0 (exact test, no eig)
    out["verdict"] = {
        "R1_is_zero_on_31": r1_zero,
        "every_order3_lift_nilpotent": nilp,
        "readout_defined": not nilp,
        "note": ("With the Jucys-Murphy spectral parameter the intertwiner R_1 vanishes on (3,1): strands 1,2 "
                 "always share the first row, so s_1 never maps a standard tableau to a standard one. Every "
                 "order-3 lift is nilpotent, so it has no eigenbasis and no mixing table. The tabulated "
                 "'smallest entries' are eigenvectors of zero matrices, i.e. rounding noise, and carry no "
                 "information. Outcome rule 1 fails structurally; N57 stays."),
    }
    out["comparison_boundary_experimental"] = {
        "role": "experimental_comparison_target_only",
        "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
        "benchmarks": {
            "NuFIT60_sin2_theta13": {
                "value": "0.02195",
                "uncertainty": "0.00058",
                "citation": "NuFIT 6.0 / Daya Bay / RENO / Double Chooz / PDG 2024",
            },
            "Daya_Bay_sin2_2theta13": {
                "value": "0.0851",
                "uncertainty": "0.0024",
                "citation": "Daya Bay (PRL 130, 2023) & PDG 2024",
            },
        },
    }
    with open(_HERE / "pmns-theta13-rmatrix-lift.witness.json", "w") as f:
        json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    print("VERDICT", json.dumps(out["verdict"], default=_mpf_strict_json_default))
    for arm, d in out["arms"].items():
        print("ARM", arm, "single", d["single_value"], "qdep", d["q_dependent"], d["distinct_smallest_q0"])
        for r in d["rows"]:
            print(" ", r["g"], "fix", r["fixed_strand"], "w", r["word"], "rank", r["lift_rank_q0"],
                  "Krank", r["klein_rank_q0"], "eig", r["eigs_q0"], "min", r["smallest_entry_q0"], "q1", r["smallest_entry_q_to_1"])


if __name__ == "__main__":
    run()
