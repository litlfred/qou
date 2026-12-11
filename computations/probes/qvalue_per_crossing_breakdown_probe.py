#!/usr/bin/env python3
"""Per-crossing breakdown of Delta ln P for the six beta^- benchmarks.

Diagnostic for bean qou-sq2r (2026-12-11). Preregistration:
/mnt/project-files/beta-decay-second-row-2026-12-11/preregistration.md, addendum 3.

Chains are exactly those of computations/spectral_decomposition_qvalue_d.py
(protons first, converting nucleon at position Z). Delta ln P is split by the
generator that carries it:
  (a) proton strands i < Z   - one crossing (with position Z) goes pn -> pp
  (b) converting strand i = Z - every crossing with a later neutron goes nn -> pn
  (c) neutron strands i > Z  - nothing changes (contribution exactly 0)
under the second-row readout V = z*M21 + M22 and, for comparison only, the
retired first-column readout V = z*M11 + M21, both at z_D. Nothing is wired.

Run:  PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/qvalue_per_crossing_breakdown_probe.py
"""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent.parent / "tools" / "qou-substrate" / "python"))

import mpmath as mp  # noqa: E402

import spectral_decomposition_qvalue_d as S  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

READOUTS = {
    "second_row": lambda M, z: z * M[1][0] + M[1][1],
    "first_column_RETIRED": lambda M, z: z * M[0][0] + M[1][0],
}


def volumes(p, n, z, ha, readout):
    types = ["p"] * p + ["n"] * n
    A = p + n
    out = []
    for i in range(A - 1):
        M = [[mp.mpf(1), mp.mpf(0)], [mp.mpf(0), mp.mpf(1)]]
        for j in range(i + 1, A):
            c, d = S.crossing_coeffs(types[i], types[j], ha)
            M = S.mat_mul(M, S.t_mat(c, d, ha))
        out.append(READOUTS[readout](M, z))
    return out


def breakdown(Z, N, readout):
    z, ha = S.Z_D, S.HA
    vp = volumes(Z, N, z, ha, readout)
    vd = volumes(Z + 1, N - 1, z, ha, readout)
    groups = {"a_proton_strands": [], "b_converting_strand": [], "c_neutron_strands": []}
    for i, (a, b) in enumerate(zip(vp, vd)):
        g = ("a_proton_strands" if i < Z else
             "b_converting_strand" if i == Z else "c_neutron_strands")
        groups[g].append((a, b))
    res = {}
    for g, pairs in groups.items():
        dl = sum((mp.log(abs(b)) - mp.log(abs(a)) for a, b in pairs), mp.mpf(0))
        flips = sum(1 for a, b in pairs if (a < 0) != (b < 0))
        negs = sum(1 for a, b in pairs if a < 0 or b < 0)
        res[g] = {"delta_ln": dl, "n_generators": len(pairs),
                  "sign_flips": flips, "generators_with_negative_V": negs}
    total = sum(r["delta_ln"] for r in res.values())
    return res, total


def main() -> int:
    z = S.Z_D
    rows = []
    print(f"z_D = {mp.nstr(z, 10)},  1/z_D^2 = {mp.nstr(1 / z**2, 8)}")
    for Z, N, name, qexp, _ in S.NUCLEI:
        row = {"nucleus": name, "Z": Z, "N": N}
        for ro in READOUTS:
            res, total = breakdown(Z, N, ro)
            row[ro] = {
                "total_delta_ln_signed": fmt(total),
                "abs_total": fmt(abs(total)),
                "groups": {g: {**{k: v for k, v in r.items() if k != "delta_ln"},
                               "delta_ln": fmt(r["delta_ln"])} for g, r in res.items()},
            }
            print(f"{name:6s} {ro:22s} total {mp.nstr(total, 7):>11s}  " + "  ".join(
                f"{g[0]}: {mp.nstr(r['delta_ln'], 6):>10s} "
                f"(n={r['n_generators']}, flips={r['sign_flips']}, negV={r['generators_with_negative_V']})"
                for g, r in res.items()))
        rows.append(row)

    w = WitnessBuilder("qvalue-per-crossing-breakdown-probe", engine="mpmath")
    w.set_description(
        "Per-generator-group split of Delta ln P for the six beta^- benchmarks of "
        "cor:spectral-decomposition-qvalue, second-row vs retired first-column readout "
        "at z_D. Diagnostic for bean qou-sq2r; nothing wired.")
    w.add_parameter("q0", fmt(S.Q0))
    w.add_parameter("q0_anchor", "proton")
    w.add_parameter("z_D", fmt(z))
    w.add_parameter("inv_z_D_squared", fmt(1 / z**2))
    t = next(r for r in rows if r["nucleus"] == "3H")["second_row"]["groups"]
    w.add_assertion("3H (a) = sigma_0 log of beta-decay-matrix.py",
                    computed=t["a_proton_strands"]["delta_ln"], expected="0.0512098044",
                    tolerance="1e-9", unit="dimensionless")
    w.add_assertion("3H (b) = sigma_1 log of beta-decay-matrix.py",
                    computed=t["b_converting_strand"]["delta_ln"], expected="0.2302991885",
                    tolerance="1e-9", unit="dimensionless")
    for r in rows:
        for ro in READOUTS:
            w.add_assertion(f"{r['nucleus']} {ro}: neutron strands contribute 0",
                            computed=r[ro]["groups"]["c_neutron_strands"]["delta_ln"],
                            expected="0", tolerance="1e-50", unit="dimensionless")
    w.add_data("breakdown", rows)
    path = w.save({"q0Anchor": "proton"})
    print(f"witness: {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
