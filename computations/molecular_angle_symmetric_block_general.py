#!/usr/bin/env python3
# polynomial_q_not_applicable: Wedderburn-block eigenvalue ratio + VSEPR
# geometry, not a Jones-polynomial evaluation.
"""
GENERAL symmetric-Wedderburn-block bond angles (AX_n E_m hydrides).

Generalises the H₂O result (`h2o_angle_q2_symmetric_block.py`): on the
symmetric (trivial) representation of the local H₃(q) that a molecule's
assembly projector selects, every generator acts as the scalar q, so a domain
represented by a braid word of length ℓ has VSEPR weight q^ℓ. The canonical
lone pair is e⁻ = σ₀σ₁σ₀ (ℓ=3) and the σ-bond is ℓ=1, so

    w_lone / w_bond  =  q³ / q  =  q²       (one DERIVED ratio, no central-atom
                                             input, no fit).

The molecule-to-molecule variation is then carried ENTIRELY by the domain
counts (n bonds + m lone pairs), through the weighted points-on-a-sphere VSEPR
minimiser. We predict the X–A–X bond angle for the four second/third-row
hydrides and compare to observed — NO per-molecule tuning.

    CH₄  AX₄E₀ : 0 lone  → symmetric reference (must give 109.47°)
    NH₃  AX₃E₁ : 1 lone
    H₂O  AX₂E₂ : 2 lone
    H₂S  AX₂E₂ : 2 lone (third row — expected to deviate; flagged)

Refs: rem:h2o-c2v-from-projector; h2o_angle_q2_symmetric_block.py.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import sys
from pathlib import Path


_HERE = Path(__file__).resolve().parent
_QOU_ROOT = next((_a for _a in Path(__file__).resolve().parents
                      if (_a / "tools" / "qou-substrate" / "python").is_dir()), _HERE.parents[1])
for _p in (str(_HERE),
           str(_QOU_ROOT / "tools" / "pyhecke" / "python"),
           str(_QOU_ROOT / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import _path_bridge  # noqa: F401
from witness_base import WitnessBuilder
import mpmath as mp  # noqa: E402
from _precision import fmt  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from molecular_angle_master_table import hydride_angle_deg  # noqa: E402

WORK_DPS = 100       # working precision (as molecular_angle_master_table)
SERIAL_DIGITS = 80   # significant digits written to the witness

# observed X–A–X angles (deg) — comparison only, never inputs
OBSERVED = {"CH4": _NI.TETRAHEDRAL_ANGLE_DEG_2DP, "NH3": 107.0, "H2O": _NI.ANGLE_H2O_HOH_DEG_TEXTBOOK, "H2S": 92.1}
SPEC = {  # (n_bond, n_lone)
    "CH4": (4, 0), "NH3": (3, 1), "H2O": (2, 2), "H2S": (2, 2),
}


def bond_angle(q, n_bond, n_lone):
    """Bond–bond angle (degrees) at lone/bond weight ratio q², Coulomb n = 1.

    Closed form, no search (owner 2026-12-11, "why search, not exact?";
    bean qou-7k0l): `molecular_angle_master_table.hydride_angle_deg`. It
    replaces a 24-restart Nelder–Mead in float64 whose minimum the master
    table's Hessian and coarse-search check confirm is the symmetric one.
    """
    return hydride_angle_deg(q, n_bond, n_lone)


def _s(x):
    return fmt(x, dps=SERIAL_DIGITS)


def main() -> None:
    with mp.workdps(WORK_DPS):
        _main()


def _main() -> None:
    w = WitnessBuilder("molecular-angle-symmetric-block-general", engine="python")
    q = q_at(WORK_DPS)   # proton pin, as before (q0_anchor_manifest: physical_proton)
    w_lone = q ** 2   # DERIVED ratio (trivial-rep q³/q); same for every molecule

    print("=" * 72)
    print("General symmetric-block bond angles — one derived ratio q², "
          "geometry varies")
    print("=" * 72)
    print(f"  q={q:.6f}  w_lone/w_bond = q² = {w_lone:.6f} (derived, no fit)")
    print(f"  {'molecule':>9}{'AX_nE_m':>10}{'predicted':>12}{'observed':>11}"
          f"{'miss':>9}")
    rows = {}
    vals = {}
    for mol, (nb, nl) in SPEC.items():
        pred = bond_angle(q, nb, nl)
        obs = mp.mpf(str(OBSERVED[mol]))
        vals[mol] = {"predicted_deg": pred, "miss_deg": pred - obs}
        rows[mol] = {"n_bond": nb, "n_lone": nl, "predicted_deg": _s(pred),
                     "observed_deg": _s(obs), "miss_deg": _s(pred - obs)}
        print(f"  {mol:>9}{f'AX{nb}E{nl}':>10}{pred:>11.2f}°{obs:>10.1f}°"
              f"{pred-obs:>+8.2f}°")

    # second-row trend (CH4, NH3, H2O) is the clean test; H2S is third-row
    second_row = ["CH4", "NH3", "H2O"]
    max_miss_2row = max(abs(vals[m]["miss_deg"]) for m in second_row)
    print()
    print(f"  second-row hydrides (CH₄,NH₃,H₂O): max |miss| = "
          f"{max_miss_2row:.2f}° with ONE derived ratio + domain counts.")
    print(f"  H₂S (third row): miss {vals['H2S']['miss_deg']:+.1f}° — the q² "
          f"second-row electron structure under-narrows; heavier-atom (less "
          f"hybridised) lone effect is a separate correction.")

    w.set_description(
        "General symmetric-Wedderburn-block bond angles for AX_nE_m hydrides. "
        "One DERIVED lone/bond weight ratio q² (trivial-rep q³/q, no central-"
        "atom input, no fit) plugged into a weighted points-on-a-sphere VSEPR; "
        "molecule variation carried entirely by domain counts (n bonds + m "
        "lone pairs). Predicts CH₄/NH₃/H₂O second-row angles; H₂S (third row) "
        "deviates as expected. Generalises h2o_angle_q2_symmetric_block.py."
    )
    w.set_content_block("prop:h2o-bond-angle-shift")
    w.add_parameter("q", _s(q))
    w.add_parameter("q_pin", "proton: qou_substrate.constants.q_at(dps)")
    w.add_parameter("work_dps", WORK_DPS)
    w.add_parameter("w_lone_over_w_bond_q2", _s(w_lone))
    w.add_data("angle_method", "closed form: molecular_angle_master_table.hydride_angle_deg (arccos(-1/3), NH3 and H2O cubics at Q = q^4; no search)")
    w.add_data("molecules", rows)
    w.add_data("second_row_max_abs_miss_deg", _s(max_miss_2row))
    w.add_assertion(
        "CH₄ (no lone pairs) reproduces the tetrahedral reference",
        computed=bool(abs(vals["CH4"]["predicted_deg"] - mp.mpf(str(_NI.TETRAHEDRAL_ANGLE_DEG_2DP))) < mp.mpf("0.5")),
        expected=True,
        source="AX₄E₀: equal weights ⇒ regular tetrahedron 109.47°",
    )
    w.add_assertion(
        "second-row hydrides predicted within ~3° from one derived q² ratio",
        computed=bool(max_miss_2row < mp.mpf("3.5")), expected=True,
        source="CH₄/NH₃/H₂O angles from domain counts + the single derived "
               "lone/bond = q² ratio; no per-molecule tuning",
    )
    w.add_data(
        "finding",
        f"The q² lone/bond ratio derived for H₂O generalises: with ONE derived "
        f"ratio (q²={w_lone:.4f}) and only the domain counts, the weighted "
        f"VSEPR predicts the second-row hydride angles CH₄/NH₃/H₂O within "
        f"{max_miss_2row:.1f}° (CH₄ exact by symmetry). H₂S (third row) misses "
        f"by {vals['H2S']['miss_deg']:+.1f}° — the q² second-row electron "
        "structure does not capture the heavier-atom, less-hybridised lone-pair "
        "effect, which is a separate (honest) correction, not a fit knob.",
    )
    w.save()
    print("\nDone. Witness saved (molecular-angle-symmetric-block-general).")


if __name__ == "__main__":
    main()
