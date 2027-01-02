#!/usr/bin/env python3
"""Every version (k, n, eps) of the neutrino mixing matrix F10 (Lean QOU.StandardModel.NeutrinoFramingFree).

First step z12 = v^k h/[2] e^{-2 pi i/5}, second step z23 = eps n h/(2[2][3]), with framing k in {-1, 0, 1},
multiple n in {1, 2} and sign eps.  Each matrix is built directly as U_e^dagger U_TBM.  No measured value is
read and no version is removed.
"""

from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp

ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / "computations"), str(ROOT / "computations" / "substrate")]

import _path_bridge  # noqa: F401, E402
from _precision import fmt, set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

DPS = 60
set_compute_dps(DPS)
SM = ROOT / "computations" / "standard_model"
TBM = (((2, 6), (1, 3), (0, 1)), ((-1, 6), (1, 3), (1, 2)), ((-1, 6), (1, 3), (-1, 2)))


def mixing(z, c):
    """U_e^dagger U_TBM with U_e = (1 + K)(1 - K)^{-1}, K the two-step skew-Hermitian matrix."""
    one = mp.eye(3)
    gen = mp.matrix([[0, z, 0], [-mp.conj(z), 0, c], [0, -c, 0]])
    tbm = mp.matrix([[a / mp.sqrt(b) for a, b in row] for row in TBM])
    return ((one + gen) * (one - gen) ** -1).H * tbm


def observables(u):
    """PDG parameters of a unitary 3 x 3 matrix."""
    s13 = abs(u[0, 2]) ** 2
    s12, s23 = abs(u[0, 1]) ** 2 / (1 - s13), abs(u[1, 2]) ** 2 / (1 - s13)
    jar = mp.im(u[0, 1] * u[1, 2] * mp.conj(u[0, 2]) * mp.conj(u[1, 1]))
    root = mp.sqrt(s12 * (1 - s12) * s23 * (1 - s23) * s13)
    sin_d = jar / (root * (1 - s13))
    cos_d = (abs(u[1, 0]) ** 2 - s12 * (1 - s23) - (1 - s12) * s23 * s13) / (2 * root)
    return {"sin2_theta13": s13, "sin2_theta12": s12, "sin2_theta23": s23, "J": jar, "sin_delta": sin_d,
            "delta_deg": mp.degrees(mp.atan2(sin_d, cos_d)) % 360, "appearance": s23 * 4 * s13 * (1 - s13)}


def main() -> int:
    q = q_at(DPS)
    v, h, two = mp.sqrt(q), q - 1 / q, q + 1 / q
    half = h / (2 * two * (two**2 - 1))
    phase = mp.mpc((mp.sqrt(5) - 1) / 4, -mp.sqrt(10 + 2 * mp.sqrt(5)) / 4)
    versions, defect = {}, mp.mpf(0)
    for k in (-1, 0, 1):
        for n in (1, 2):
            for eps in (1, -1):
                u = mixing(v**k * h / two * phase, eps * n * half)
                defect = max(defect, mp.mnorm(u.H * u - mp.eye(3)))
                name = f"k{'m1' if k < 0 else k}_n{n}_{'plus' if eps > 0 else 'minus'}"
                versions[name] = {"k": k, "n": n, "eps": eps, **observables(u)}
    rows = versions.values()

    wb = WitnessBuilder("neutrino-framing-versions", engine="mpmath", output_dir=SM)
    wb.set_description("All twelve versions (framing k, multiple n, sign eps) of the F10 neutrino mixing matrix; none removed.")
    wb.add_data("versions", {a: {b: x if isinstance(x, int) else fmt(x, 30) for b, x in r.items()} for a, r in versions.items()})
    wb.add_data("ranges", {
        side: {b: {"min": fmt(min(r[b] for r in rows if r["eps"] == e), 30), "max": fmt(max(r[b] for r in rows if r["eps"] == e), 30)}
               for b in ("sin2_theta12", "sin2_theta13", "sin2_theta23", "appearance")}
        for side, e in (("plus", 1), ("minus", -1))})
    wb.add_assertion("every_version_unitary", fmt(defect, 20), "0", "1e-50", source="version_is_mixing_matrix")
    wb.add_assertion("sign_eps_decides_octant", int(all((2 * r["sin2_theta23"] > 1) == (r["eps"] > 0) for r in rows)), 1, 0,
                     source="all twelve at q0")
    wb.add_assertion("sin_delta_negative", int(all(r["sin_delta"] < 0 for r in rows)), 1, 0, source="all twelve at q0")
    f10 = wb.add_upstream(SM / "f10-octant-leptogenesis-symmetry.witness.json")["data"]["branches"]
    for name, old in (("k0_n2_plus", "branch_A_upper_octant_ke0_eps_plus1"), ("k1_n1_minus", "branch_B_lower_octant_ke1_eps_minus1")):
        ref = f10[old]["pmns_observables_85dps"]
        gap = max(abs(versions[name][a] - mp.mpf(ref[b])) for a, b in
                  (("sin2_theta12", "sin2_theta12"), ("sin2_theta23", "sin2_theta23"), ("J", "J_PMNS"), ("sin_delta", "sin_delta_CP")))
        wb.add_assertion(f"agrees_with_{old[:8]}", fmt(gap, 20), "0", "1e-40", source="f10-octant-leptogenesis-symmetry witness")
    wb.add_caveat("The framing could be any integer; the table stops at |k| = 1, the range used for the quark mixing matrix.")
    wb.save({"q0Anchor": "proton", "q0Value": fmt(q, 50)})
    for a, r in versions.items():
        print(a, *(mp.nstr(x, 6) for x in list(r.values())[3:]))
    print([(a.name, a.passed) for a in wb.assertions])
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
