#!/usr/bin/env python3
"""Per-Z shard producer for the recursive atom-word atlas (`Z = 0..118`).

Extends `canonical_mass_table_extended.py` with full AME 2020 coverage across
`Z = 0..118` (`3558` nuclides). Emits `canonical-isotope-witness-Z<NN>.witness.json`
and `canonical-isotope-witness-index.witness.json` at 85 decimal digits (`WORK_DPS = 95`,
`OUT_DPS = 85`, proton pin `q_at(95)`, zero `float64`).

Wires (`qou-yd54` / `qou-n0so` / `qou-pg2f`):
  - `A = 1` (`p`, `n`): two-term QED nucleon baseline (`nucleon_mass_mev("p")`,
    `neutron_mass_two_term_mev("derived", "all_pairs")`) + exact 4x4 Hankel `Z_3^{(4)}(q_0)`.
  - `A >= 2` (`Z = 0..118`): closed-form parameter-free 3D tetrahedral α-simplex
    coordination + Young content-sum Pauli symmetry + FCC Coulomb (`tetrahedral_simplex_binding`)
    + exact 4x4 Cauchy–Binet Hankel `Z_{3A}^{(4)}(q_0)` & `P_λ^{(4)}(q_0)` + two-term QED
    composite neutral-atom mass `M_atom = N·m_n^{2term} + Z·m_p + Z·m_e − B_{3D}(Z, N)`.
  - Legacy `L1` / `L3` / `L4-qclt` entries are preserved under `legacy_layers` for
    audit continuity without masking the 3D simplex prediction.

CLI:
    python3 canonical_isotope_witness.py             # Z=0..20 default
    python3 canonical_isotope_witness.py --max-z 118 # Full Z=0..118 AME 2020
    python3 canonical_isotope_witness.py --z 1,2     # Explicit Z list

# Ref: [manuscript] QOU.Nuclear.TetrahedralAlphaSimplexCoordination
"""
from __future__ import annotations


def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)

import argparse
import json
import os
import sys
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
for _p in (str(HERE), str(HERE / "alpha"), str(HERE / "substrate")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
import _path_bridge as _pb  # noqa: E402
import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV, U_MEV  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from tetrahedral_alpha_simplex import (  # noqa: E402
    ALPHA_CLUSTER_SYMBOLS,
    alpha_simplex_cluster_binding,
    eval_su4_z3a_plancherel,
    tetrahedral_simplex_binding,
    two_term_nucleon_baseline_mev,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS: int = 95
OUT_DPS: int = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

_KILO = mp.mpf(10) ** 3
_MEGA = mp.mpf(10) ** 6
_HUNDRED = mp.mpf(100)


def _as_mpf(x: Any) -> mp.mpf | None:
    """Exact `mpf` from a JSON number, string, or `mpf` (`mp.mpf(str(x))`, never `mpf(<float>)`)."""
    if x is None:
        return None
    try:
        return x if isinstance(x, mp.mpf) else mp.mpf(str(x))
    except (TypeError, ValueError):
        return None


def _e(x: Any) -> str | None:
    """Serialize a numeric field at `OUT_DPS` digits, or `None`."""
    return None if x is None else fmt(x)


def load_ame2020() -> dict[str, Any]:
    """Load the parsed AME 2020 reference data (`data/ame2020.json`)."""
    path = HERE / "data" / "ame2020.json"
    if not path.exists():
        raise FileNotFoundError(f"{path} not found — run vendor_ame2020.py first.")
    return json.loads(path.read_text())


def load_layer1() -> dict[str, Any]:
    """Load the L1 canonical |tr_M| witness for p..6Li audit reference."""
    path = _pb.witness_path("canonical-mass-table-extended.witness.json", HERE)
    return json.loads(path.read_text()) if path.exists() else {}


def load_layer2() -> dict[str, Any]:
    """Build the L2 3D tetrahedral α-simplex alpha-conjugate summary rows."""
    rows: list[dict[str, Any]] = []
    for z_val, n_val in ALPHA_CLUSTER_SYMBOLS:
        res = alpha_simplex_cluster_binding(z_val, n_val, WORK_DPS)
        if res.get("applicable"):
            rows.append(
                {
                    "Z": z_val,
                    "N": n_val,
                    "A": z_val + n_val,
                    "B_pred_MeV": fmt(res["B_pred_MeV"]),
                    "method": res["method"],
                    "lean_module": res["lean_module"],
                }
            )
    return {"data": {"rows": rows}}


def load_layer3() -> dict[str, Any]:
    """Load the L3 low-isotope binding sweep (retained for legacy diagnostics only)."""
    path = _pb.witness_path("low-isotope-binding-sweep.witness.json", HERE / "sweeps")
    return json.loads(path.read_text()) if path.exists() else {}


def load_borromean() -> dict[str, Any]:
    """Load Borromean nucleon mass verification witness."""
    path = _pb.witness_path("m-p-borromean-verification-50dps.witness.json", HERE)
    return json.loads(path.read_text()) if path.exists() else {}


def borromean_m_p_m_n(_borromean: dict[str, Any]) -> tuple[mp.mpf, mp.mpf]:
    """Return `(m_p_MeV, m_n_two_term_MeV)` from the two-term QED nucleon baseline."""
    nuc = two_term_nucleon_baseline_mev(WORK_DPS)
    return nuc["m_p_MeV"], nuc["m_n_two_term_MeV"]


def l1_lookup(Z: int, N: int, layer1: dict[str, Any]) -> dict[str, Any] | None:
    rows = layer1.get("data", {}).get("rows", [])
    for r in rows:
        if int(r.get("Z", -1)) == Z and int(r.get("N", -1)) == N:
            return r
    return None


def l2_lookup(Z: int, N: int, layer2: dict[str, Any]) -> dict[str, Any] | None:
    rows = layer2.get("data", {}).get("rows") or layer2.get("rows") or []
    for r in rows:
        if int(r.get("Z", -1)) == Z and int(r.get("N", -1)) == N:
            return r
    return None


def l3_lookup(Z: int, N: int, layer3: dict[str, Any]) -> dict[str, Any] | None:
    rows = layer3.get("data", {}).get("rows") or layer3.get("rows") or []
    for r in rows:
        if int(r.get("Z", -1)) == Z and int(r.get("N", -1)) == N:
            return r
    return None


def assemble_row(
    ame_entry: dict[str, Any],
    layer1: dict[str, Any],
    layer2: dict[str, Any],
    layer3: dict[str, Any],
    m_p_borr: mp.mpf,
    m_n_borr: mp.mpf,
) -> dict[str, Any]:
    """Compose a per-nuclide row at 85 dps with 3D tetrahedral α-simplex + 4x4 Hankel
    Z_{3A}^{(4)}(q_0) + two-term QED nucleon baseline."""
    with mp.workdps(WORK_DPS):
        Z = int(ame_entry["Z"])
        N = int(ame_entry["N"])
        A = int(ame_entry["A"])
        element = str(ame_entry["element"])

        b_ame_keV = _as_mpf(ame_entry.get("binding_energy_total_keV"))
        b_ame_mev = b_ame_keV / _KILO if b_ame_keV is not None else None
        me_keV = _as_mpf(ame_entry.get("mass_excess_keV"))
        qbeta_keV = _as_mpf(ame_entry.get("beta_decay_energy_keV"))
        atomic_mass_u = _as_mpf(ame_entry.get("atomic_mass_micro_u"))
        if atomic_mass_u is not None:
            atomic_mass_u = atomic_mass_u / _MEGA

        u_mev_mp = _as_mpf(U_MEV)
        m_e_mp = _as_mpf(M_E_MEV)
        assert u_mev_mp is not None and m_e_mp is not None

        # Free nucleons (A = 1): two-term QED nucleon mass track + Z_3^{(4)}(q_0).
        is_nucleon = (Z, N) in ((1, 0), (0, 1))
        if is_nucleon:
            l1 = l1_lookup(Z, N, layer1)
            su4_1 = eval_su4_z3a_plancherel(Z, N, WORK_DPS)
            m_pred = m_p_borr if Z == 1 else m_n_borr
            m_ref = _as_mpf(l1.get("B_AME_MeV")) if (l1 and l1.get("B_AME_MeV") is not None) else None
            m_err = (m_pred - m_ref) if m_ref is not None else None
            m_err_ppm = (m_err / m_ref * _MEGA) if (m_err is not None and m_ref) else None

            m_composite_MeV = mp.mpf(N) * m_n_borr + mp.mpf(Z) * m_p_borr + mp.mpf(Z) * m_e_mp
            m_composite_ref_MeV = atomic_mass_u * u_mev_mp if atomic_mass_u is not None else None
            m_composite_err_MeV = (
                m_composite_MeV - m_composite_ref_MeV
                if m_composite_ref_MeV is not None
                else None
            )
            m_composite_err_ppm = (
                m_composite_err_MeV / m_composite_ref_MeV * _MEGA
                if (m_composite_err_MeV is not None and m_composite_ref_MeV)
                else None
            )

            return {
                "Z": Z,
                "N": N,
                "A": A,
                "element": element,
                "prediction_type": "mass",
                "layer": "L1-two-term-qed-borromean-nucleon",
                "canonical_status": "canonical-two-term-qed",
                "prediction_MeV_50dps": _e(m_pred),
                "prediction_MeV_85dps": _e(m_pred),
                "reference_MeV_50dps": _e(m_ref),
                "err_MeV": _e(m_err),
                "err_ppm": _e(m_err_ppm),
                "su4_hankel_4x4": {
                    "partition": list(su4_1["partition"]),
                    "W_lambda": _e(su4_1["W_lambda"]),
                    "Z4_3A": _e(su4_1["Z4_3A"]),
                    "P4_lambda": _e(su4_1["P4_lambda"]),
                    "E_hankel4_surprisal_MeV": _e(su4_1["E_hankel4_surprisal_MeV"]),
                },
                "composite_mass": {
                    "M_pred_MeV": _e(m_composite_MeV),
                    "M_AME_MeV": _e(m_composite_ref_MeV),
                    "err_MeV": _e(m_composite_err_MeV),
                    "err_ppm": _e(m_composite_err_ppm),
                    "canonical_status": "canonical-two-term-qed",
                    "formula": "N·m_n^{2term} + Z·m_p + Z·m_e",
                    "m_p_source": "two_term_nucleon_baseline_mev (NucleonWeightSpaceTwoTerm)",
                    "B_source": "A=1 free nucleon",
                },
                "ame_reference": {
                    "B_AME_keV": _e(b_ame_keV),
                    "mass_excess_keV": _e(me_keV),
                    "atomic_mass_u": _e(atomic_mass_u),
                    "Q_beta_keV": _e(qbeta_keV),
                },
            }

        # Composite nuclei (A >= 2): closed-form 3D tetrahedral α-simplex + 4x4 Hankel Z_{3A}^{(4)}
        tet = tetrahedral_simplex_binding(Z, N, WORK_DPS)
        b_pred = tet["B_pred_MeV"]
        layer_used = "L2-3d-tetrahedral-alpha-simplex-su4-hankel"
        canonical_status = "canonical-3d-simplex"

        l1 = l1_lookup(Z, N, layer1)
        l2 = l2_lookup(Z, N, layer2)
        l3 = l3_lookup(Z, N, layer3)
        legacy_layers: dict[str, Any] = {}
        if l1 and l1.get("prediction_MeV_50dps") is not None:
            legacy_layers["L1_markov_peel_MeV"] = str(l1["prediction_MeV_50dps"])
        if l2 and l2.get("B_pred_MeV") is not None:
            legacy_layers["L2_alpha_conjugate_MeV"] = str(l2["B_pred_MeV"])
        if l3 and l3.get("B_pred_MeV") is not None:
            legacy_layers["L3_sweep_MeV"] = _e(_as_mpf(l3["B_pred_MeV"]))

        err_MeV = (b_pred - b_ame_mev) if b_ame_mev is not None else None
        err_pct = (
            err_MeV / b_ame_mev * _HUNDRED if (err_MeV is not None and b_ame_mev) else None
        )
        err_ppm = (
            err_MeV / b_ame_mev * _MEGA if (err_MeV is not None and b_ame_mev) else None
        )

        m_composite_MeV = (
            mp.mpf(N) * m_n_borr + mp.mpf(Z) * m_p_borr + mp.mpf(Z) * m_e_mp - b_pred
        )
        m_composite_ref_MeV = (
            atomic_mass_u * u_mev_mp if atomic_mass_u is not None else None
        )
        m_composite_err_MeV = (
            m_composite_MeV - m_composite_ref_MeV
            if m_composite_ref_MeV is not None
            else None
        )
        m_composite_err_ppm = (
            m_composite_err_MeV / m_composite_ref_MeV * _MEGA
            if (m_composite_err_MeV is not None and m_composite_ref_MeV)
            else None
        )

        return {
            "Z": Z,
            "N": N,
            "A": A,
            "element": element,
            "prediction_type": "binding_energy",
            "layer": layer_used,
            "canonical_status": canonical_status,
            "prediction_MeV_50dps": _e(b_pred),
            "prediction_MeV_85dps": _e(b_pred),
            "reference_MeV_50dps": _e(b_ame_mev),
            "err_MeV": _e(err_MeV),
            "err_pct": _e(err_pct),
            "err_ppm": _e(err_ppm),
            "excised": None,
            "simplex_3d_decomposition": {
                "n_bonds_3d_eff": _e(tet["n_bonds_3d_eff"]),
                "B_strong_3d_MeV": _e(tet["B_strong_3d_MeV"]),
                "E_pauli_sym_MeV": _e(tet["E_pauli_sym_MeV"]),
                "E_C_fcc_MeV": _e(tet["E_C_MeV"]),
                "lean_module": tet["lean_module"],
            },
            "su4_hankel_4x4": {
                "partition": list(tet["su4_partition"]),
                "W_lambda": _e(tet["W_su4_gs"]),
                "Z4_3A": _e(tet["Z4_su4_3A"]),
                "P4_lambda": _e(tet["P4_su4_gs"]),
                "E_hankel4_surprisal_MeV": _e(tet["E_hankel4_surprisal_MeV"]),
            },
            "legacy_layers": legacy_layers if legacy_layers else None,
            "composite_mass": {
                "M_pred_MeV": _e(m_composite_MeV),
                "M_AME_MeV": _e(m_composite_ref_MeV),
                "err_MeV": _e(m_composite_err_MeV),
                "err_ppm": _e(m_composite_err_ppm),
                "canonical_status": canonical_status,
                "formula": "N·m_n^{2term} + Z·m_p + Z·m_e − B_{3D}(A,Z)",
                "m_p_source": "two_term_nucleon_baseline_mev (NucleonWeightSpaceTwoTerm)",
                "B_source": layer_used,
            },
            "ame_reference": {
                "B_AME_keV": _e(b_ame_keV),
                "mass_excess_keV": _e(me_keV),
                "atomic_mass_u": _e(atomic_mass_u),
                "Q_beta_keV": _e(qbeta_keV),
                "estimated": (
                    ame_entry.get("binding_energy_per_A_estimated")
                    or ame_entry.get("mass_excess_estimated")
                ),
            },
        }


def emit_z_shard(
    Z: int,
    rows: list[dict[str, Any]],
    builder_upstreams: list[Path],
    q0_str: str,
) -> Path:
    """Emit `canonical-isotope-witness-Z<NN>.witness.json` for element `Z`."""
    n_with_pred = sum(1 for r in rows if r.get("prediction_MeV_50dps") is not None)
    n_with_composite = sum(
        1 for r in rows if r.get("composite_mass", {}).get("M_pred_MeV") is not None
    )
    el = rows[0]["element"] if rows else "?"
    builder = (
        WitnessBuilder(
            f"canonical-isotope-witness-Z{Z:02d}",
            engine="python+mpmath",
        )
        .set_description(
            f"Per-Z={Z} shard of the recursive atom-word atlas (element {el}, 85 dps, "
            "proton pin). Wires the closed-form 3D tetrahedral α-simplex coordination "
            "(`TetrahedralAlphaSimplexCoordination`), exact 4x4 Cauchy–Binet Hankel "
            "SU(4) Plancherel normalization `Z_{3A}^{(4)}(q_0)`, and two-term QED "
            "nucleon baseline (`NucleonWeightSpaceTwoTerm`) across every AME 2020 "
            f"nuclide with Z={Z}."
        )
        .add_parameter("Z", Z)
        .add_parameter("element", el)
        .add_parameter("q_0", q0_str)
        .add_parameter("work_dps", WORK_DPS)
        .add_parameter("out_dps", OUT_DPS)
        .add_parameter("rows_total", len(rows))
        .add_parameter("rows_with_prediction", n_with_pred)
        .add_parameter("rows_with_composite_mass", n_with_composite)
        .add_data("rows", rows)
    )
    for u in builder_upstreams:
        if u.exists():
            builder.add_upstream(u)
    return _save_silent_witness(
        builder,
        {
            "q0Anchor": "proton",
            "q0AnchorReason": "proton-ratio substrate pin q_at(95) for Z=0..118 isotope witnesses",
            "q0Value": q0_str,
        },
    )


def emit_index(
    shards_written: list[tuple[int, Path]],
    ame_data: dict[str, Any],
    q0_str: str,
) -> Path:
    """Emit `canonical-isotope-witness-index.witness.json` (cross-shard summary)."""
    by_z: dict[int, dict[str, Any]] = {}
    for Z, path in shards_written:
        try:
            shard = json.loads(path.read_text())
            by_z[Z] = {
                "shard_filename": path.name,
                "element": shard.get("parameters", {}).get("element"),
                "rows_total": shard.get("parameters", {}).get("rows_total"),
                "rows_with_prediction": shard.get("parameters", {}).get(
                    "rows_with_prediction"
                ),
                "rows_with_composite_mass": shard.get("parameters", {}).get(
                    "rows_with_composite_mass"
                ),
            }
        except (json.JSONDecodeError, OSError):
            pass

    builder = (
        WitnessBuilder("canonical-isotope-witness-index", engine="python+mpmath")
        .set_description(
            "Cross-shard index for the Z=0..118 canonical-isotope witness family "
            "(85 dps, proton pin, 3D tetrahedral α-simplex + 4x4 Hankel Z_{3A}^{(4)} "
            "+ two-term QED nucleon baseline)."
        )
        .add_parameter("n_shards", len(shards_written))
        .add_parameter(
            "z_min", min(z for z, _ in shards_written) if shards_written else None
        )
        .add_parameter(
            "z_max", max(z for z, _ in shards_written) if shards_written else None
        )
        .add_parameter("q_0", q0_str)
        .add_parameter("ame_source", ame_data.get("_metadata", {}).get("source"))
        .add_parameter("ame_entries", ame_data.get("_metadata", {}).get("n_entries"))
        .add_data("by_Z", by_z)
    )
    return _save_silent_witness(
        builder,
        {
            "q0Anchor": "proton",
            "q0AnchorReason": "proton-ratio substrate pin q_at(95) for Z=0..118 isotope witness index",
            "q0Value": q0_str,
        },
    )


def main(argv: list[str] | None = None) -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--max-z",
        type=int,
        default=20,
        help="Maximum Z to emit (default 20). Use 118 for full AME 2020.",
    )
    parser.add_argument(
        "--z",
        default=None,
        help="Comma-separated explicit Z list (overrides --max-z).",
    )
    args = parser.parse_args(argv)

    with mp.workdps(WORK_DPS):
        q0_str = fmt(q_at(WORK_DPS))
        ame = load_ame2020()
        layer1 = load_layer1()
        layer2 = load_layer2()
        layer3 = load_layer3()
        borromean = load_borromean()
        m_p_borr, m_n_borr = borromean_m_p_m_n(borromean)

        if args.z:
            z_list = [int(s.strip()) for s in args.z.split(",") if s.strip()]
        else:
            z_list = list(range(0, args.max_z + 1))

        by_z: dict[int, list[dict[str, Any]]] = {z: [] for z in z_list}
        for entry in ame.get("entries", []):
            Z = int(entry["Z"])
            if Z in by_z:
                by_z[Z].append(entry)

        for Z in by_z:
            by_z[Z].sort(key=lambda e: int(e["N"]))

        print(f"  canonical_isotope_witness — Z = {z_list[0]}..{z_list[-1]} (85 dps)")
        print(
            f"  Two-term QED nucleon baseline: m_p = {mp.nstr(m_p_borr, 10)}, "
            f"m_n^2term = {mp.nstr(m_n_borr, 10)} MeV"
        )
        print()
        print(
            f"  {'Z':>3}  {'element':<8}  {'rows':>5}  {'with_pred':>10}  "
            f"{'with_composite_M':>17}  {'shard':>52}"
        )
        print("  " + "-" * 100)

        shards_written: list[tuple[int, Path]] = []
        upstreams = [
            _pb.witness_path("canonical-mass-table-extended.witness.json", HERE),
            _pb.witness_path(
                "tetrahedral-alpha-simplex-coordination-probe.witness.json",
                HERE / "probes",
            ),
            _pb.witness_path("borromean-binding-recompute.witness.json", HERE),
            _pb.witness_path("m-p-borromean-verification-50dps.witness.json", HERE),
            HERE / "data" / "ame2020.json",
        ]
        for Z, entries in by_z.items():
            if not entries:
                continue
            rows = [
                assemble_row(e, layer1, layer2, layer3, m_p_borr, m_n_borr)
                for e in entries
            ]
            path = emit_z_shard(Z, rows, upstreams, q0_str)
            shards_written.append((Z, path))
            n_pred = sum(
                1 for r in rows if r.get("prediction_MeV_50dps") is not None
            )
            n_comp = sum(
                1
                for r in rows
                if r.get("composite_mass", {}).get("M_pred_MeV") is not None
            )
            el = rows[0]["element"]
            print(
                f"  {Z:>3}  {el:<8}  {len(rows):>5}  {n_pred:>10}  "
                f"{n_comp:>17}  {path.name:>52}"
            )

        index_path = emit_index(shards_written, ame, q0_str)
        print()
        print(f"  Index: {index_path.name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
