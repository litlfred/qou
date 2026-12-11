#!/usr/bin/env python3
"""Auto-render the canonical periodic-table atlas summary inside
`recursive-atom-knot-atlas-registry.md` from `canonical-mass-table-extended.witness.json`
and the 85-dps 3D tetrahedral α-simplex + 4x4 Hankel `Z_{3A}^{(4)}(q_0)` + two-term QED
nucleon baseline (`qou-yd54`).

The renderer locates the section bounded by the
`<!-- AUTO:canonical-tr-m-table BEGIN -->` and
`<!-- AUTO:canonical-tr-m-table END -->` markers in the atlas `.md`
and replaces its body with the freshly-rendered table.

If markers are absent the script prints the rendered table (including the 3D
tetrahedral α-simplex + 4x4 Hankel `Z_{3A}^{(4)}` + two-term QED columns) and exits
cleanly without modifying the file when `--dry-run` is set.

## CLI

    python3 atlas_render_canonical_table.py            # render in place
    python3 atlas_render_canonical_table.py --dry-run  # preview only

# Ref: [manuscript] QOU.Nuclear.TetrahedralAlphaSimplexCoordination
"""
from __future__ import annotations

import argparse
import json
import sys
from decimal import Decimal
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
for _p in (str(HERE), str(HERE / "alpha"), str(HERE / "substrate")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
import _path_bridge as _pb  # noqa: E402
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from codata_constants import U_MEV, ame_binding_mev  # noqa: E402
from tetrahedral_alpha_simplex import (  # noqa: E402
    eval_su4_z3a_plancherel,
    tetrahedral_simplex_binding,
    two_term_nucleon_baseline_mev,
)
from witness_base import WitnessBuilder  # noqa: F401, E402

WitnessPayload = dict[str, Any]

WORK_DPS: int = 95
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

ATLAS_MD = (
    HERE.parent
    / "folio"
    / "quantum-observable-universe"
    / "appendix-knot-periodic-table"
    / "recursive-atom-knot-atlas-registry.md"
)
WITNESS = _pb.witness_path("canonical-mass-table-extended.witness.json", HERE)

BEGIN_MARKER = "<!-- AUTO:canonical-tr-m-table BEGIN -->"
END_MARKER = "<!-- AUTO:canonical-tr-m-table END -->"

AME2020_DATA: dict[tuple[int, int], dict[str, Any]] = {}
try:
    with open(HERE / "data" / "ame2020.json", encoding="utf-8") as _f:
        _d = json.load(_f)["entries"]
        for _row in _d:
            AME2020_DATA[(int(_row["Z"]), int(_row["N"]))] = _row
except Exception as exc:  # noqa: BLE001
    print(f"Warning: could not load ame2020.json: {exc}")

ATOM_LABEL_BY_ZN: dict[tuple[int, int], str] = {
    (1, 0): r"$\mathfrak{p}$",
    (0, 1): r"$\mathfrak{n}$",
    (1, 1): "D",
    (1, 2): "T",
    (2, 1): r"${}^3$He",
    (2, 2): r"${}^4$He",
    (3, 2): r"${}^5$Li",
    (3, 3): r"${}^6$Li",
    (3, 4): r"${}^7$Li",
    (4, 3): r"${}^7$Be",
    (4, 4): r"${}^8$Be",
    (6, 6): r"${}^{12}$C",
    (8, 8): r"${}^{16}$O",
    (20, 20): r"${}^{40}$Ca",
    (26, 30): r"${}^{56}$Fe",
    (50, 70): r"${}^{120}$Sn",
    (82, 126): r"${}^{208}$Pb",
    (92, 146): r"${}^{238}$U",
}


def _as_mpf(v: Any) -> mp.mpf | None:
    if v is None or v == "":
        return None
    try:
        return v if isinstance(v, mp.mpf) else mp.mpf(str(v))
    except (TypeError, ValueError):
        return None


def _fmt_number(v: Any, fmt_spec: str = "{:.4f}") -> str:
    """Format an `mpf` / decimal string via exact `Decimal` (zero `float(...)` casts)."""
    mp_v = _as_mpf(v)
    if mp_v is None:
        return "—"
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        dec_v = Decimal(mp.nstr(mp_v, 40))
    return fmt_spec.format(dec_v)


def _truncate_dps(v: Any, max_digits: int = 16) -> str:
    """Format mpmath-string values to a fixed display length."""
    if v is None or v == "":
        return "—"
    s = str(v)
    return s[: max_digits + 2] if len(s) > max_digits + 2 else s


def render_table(witness_data: WitnessPayload) -> str:
    """Render the canonical atlas markdown table with 3D tetrahedral α-simplex,
    exact 4x4 Hankel `Z_{3A}^{(4)}(q_0)`, and two-term QED nucleon baseline."""
    with mp.workdps(WORK_DPS):
        thousand = mp.mpf(1000)
        million = mp.mpf(10) ** 6
        billion = mp.mpf(10) ** 9
        hundred = mp.mpf(100)
        u_mev_mp = _as_mpf(U_MEV)
        assert u_mev_mp is not None
        nuc = two_term_nucleon_baseline_mev(WORK_DPS)

        lines: list[str] = [
            "",
            "| Atom | $A$ | $N$ | $B_{3\\mathrm{D}}$ (MeV) | $B_{\\text{AME}}$ (MeV) | Binding Error | $P_4(\\lambda) = W_\\lambda / Z_{3A}^{(4)}$ | $M_{\\text{atom}}^{2\\text{-term}}$ (MeV) | $M_{\\text{atom}}$ Error |",
            "|---|---|---|---|---|---|---|---|---|",
        ]
        for row in witness_data.get("rows", []):
            Z = int(row["Z"])
            N = int(row["N"])
            A = int(row["A"])
            label = ATOM_LABEL_BY_ZN.get((Z, N), f"(Z={Z}, N={N})")
            ptype = row.get("prediction_type") or "binding_energy"

            b_pred = "—"
            b_ref = "—"
            b_err = "—"
            p4_str = "—"
            m_pred = "—"
            m_err = "—"

            exp_m_ppb_str = ""
            exp_b_pct_str = ""
            m_ame_mev: mp.mpf | None = None
            if (Z, N) in AME2020_DATA:
                ame = AME2020_DATA[(Z, N)]
                m_unc = _as_mpf(ame.get("atomic_mass_unc_micro_u"))
                m_val = _as_mpf(ame.get("atomic_mass_micro_u"))
                if m_val is not None and m_val != mp.mpf(0):
                    m_ame_mev = (m_val / million) * u_mev_mp
                    if m_unc is not None:
                        exp_m_ppb_str = (
                            f" $\\pm$ {_fmt_number((m_unc / m_val) * billion, '{:.2f}')}"
                        )
                b_unc_per_a = _as_mpf(ame.get("binding_energy_per_A_unc_keV"))
                b_total_ref = _as_mpf(ame.get("binding_energy_total_keV"))
                if (
                    b_unc_per_a is not None
                    and b_total_ref is not None
                    and b_total_ref != mp.mpf(0)
                ):
                    b_unc_total = b_unc_per_a * mp.mpf(A)
                    exp_b_pct_str = (
                        f" $\\pm$ {_fmt_number((b_unc_total / b_total_ref) * hundred, '{:.4f}')}"
                    )

            su4 = eval_su4_z3a_plancherel(Z, N, WORK_DPS)
            if su4.get("applicable"):
                p4_str = _fmt_number(su4["P4_lambda"], "{:.4e}")

            if ptype == "mass" or A == 1:
                m_val_pred = nuc["m_p_MeV"] if Z == 1 else nuc["m_n_two_term_MeV"]
                m_pred = _fmt_number(m_val_pred, "{:.6f}")
                ref_m = _as_mpf(row.get("B_AME_MeV")) or m_ame_mev
                if ref_m is not None and ref_m != mp.mpf(0):
                    err_ppb = ((m_val_pred - ref_m) / ref_m) * billion
                    m_err = f"{_fmt_number(err_ppb, '{:+.2f}')}{exp_m_ppb_str} ppb"
                else:
                    err_ppm = _as_mpf(row.get("err_ppm"))
                    if err_ppm is not None:
                        m_err = f"{_fmt_number(err_ppm * thousand, '{:+.2f}')}{exp_m_ppb_str} ppb"
            else:
                tet = tetrahedral_simplex_binding(Z, N, WORK_DPS)
                b_val_pred = tet["B_pred_MeV"]
                b_pred = _fmt_number(b_val_pred, "{:.4f}")
                try:
                    b_val_ref: mp.mpf | None = ame_binding_mev(Z, A)
                except KeyError:
                    b_val_ref = _as_mpf(row.get("B_AME_MeV"))
                if b_val_ref is not None and b_val_ref != mp.mpf(0):
                    b_ref = _fmt_number(b_val_ref, "{:.4f}")
                    err_pct = ((b_val_pred - b_val_ref) / b_val_ref) * hundred
                    b_err = f"{_fmt_number(err_pct, '{:+.2f}')}{exp_b_pct_str} %"

                m_atom_2term = tet["M_atom_2term_MeV"]
                m_pred = _fmt_number(m_atom_2term, "{:.4f}")
                if m_ame_mev is not None and m_ame_mev != mp.mpf(0):
                    cm_ppb = ((m_atom_2term - m_ame_mev) / m_ame_mev) * billion
                    m_err = f"{_fmt_number(cm_ppb, '{:+.2f}')}{exp_m_ppb_str} ppb"

            lines.append(
                f"| {label} | {A} | {N} "
                f"| {b_pred} | {b_ref} | {b_err} | {p4_str} | {m_pred} | {m_err} |"
            )

        lines.append("")
        paper_floor = int(witness_data.get("parameters", {}).get("paper_hard_floor_ppb", 780))
        lines.append(
            "_Computed from the parameter-free three-dimensional tetrahedral "
            "alpha-simplex coordination, four-row Plancherel Hankel normalization, "
            "and two-term quantum-electrodynamic nucleon baseline at the proton pin. "
            f"Paper hard floor (CAL-2 propagation): ~{paper_floor} ppb._"
        )
        lines.append("")
        return "\n".join(lines)


def main(argv: list[str] | None = None) -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Print the rendered section without writing.",
    )
    args = parser.parse_args(argv)

    if not WITNESS.exists():
        print(f"  ERROR: witness not found at {WITNESS}")
        return 2
    if not ATLAS_MD.exists():
        print(f"  ERROR: atlas .md not found at {ATLAS_MD}")
        return 2

    witness = json.loads(WITNESS.read_text(encoding="utf-8"))
    merged: dict[str, Any] = dict(witness)
    if "data" in witness and isinstance(witness["data"], dict):
        for k, v in witness["data"].items():
            merged[k] = v
    rendered = render_table(merged)

    md = ATLAS_MD.read_text(encoding="utf-8")
    if BEGIN_MARKER not in md or END_MARKER not in md:
        print("  Markers not yet present in atlas .md.")
        print("  Add this block at the desired location:")
        print()
        print(f"  {BEGIN_MARKER}")
        print(rendered)
        print(f"  {END_MARKER}")
        print()
        if args.dry_run:
            return 0
        print("  --dry-run: no write; insert the markers manually first.")
        return 1

    start = md.find(BEGIN_MARKER) + len(BEGIN_MARKER)
    end = md.find(END_MARKER)
    new_md = md[:start] + "\n" + rendered + "\n" + md[end:]

    if args.dry_run:
        print("=" * 80)
        print("DRY RUN — rendered table:")
        print("=" * 80)
        print(rendered)
        print("=" * 80)
        return 0

    ATLAS_MD.write_text(new_md, encoding="utf-8")
    print(f"  Updated: {ATLAS_MD}")
    print(f"  Rendered {len(merged.get('rows', []))} atom rows.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
