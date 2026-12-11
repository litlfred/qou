#!/usr/bin/env python3
"""B/A v5 — unified evaluator dispatching by formula family (85-dps proton pin).

Wires the four formula families into a single zero-parameter, `0 float64`
dispatcher:

    Family 1 — Principled (knot-explicit):  B = rho_F * m_e * Vol_hyp(K)
        atoms: D, T, 3He
        module: family_1_kashaev.family_1_binding

    Family 2 — Magic-A shell-closure:  B = rho_F * m_e * A * 8G
        atoms: 4He
        module: magic_A_formula.magic_A_binding(Z, N)

    Family 3 — Lean-backed 3D tetrahedral alpha-simplex coordination (`qou-n0so` / `qou-pg2f`):
        atoms: 8Be, 12C, 16O, 20Ne, 24Mg, 40Ca
        module: tetrahedral_alpha_simplex.alpha_simplex_cluster_binding(Z, N)
        (replaces retired `alpha_cluster_recursion.py`; eliminates unscreened
        all-pairs `C(n_alpha, 2) * m_e * Vol(7^2_1)` quadratic blowup and
        captures `8Be -> 2 4He` Coulomb instability `Q_2alpha > 0` + `12C` closure).

    Family 4 — Open (non-cluster):  T_w not yet derived (GAP 4, 5)
        atoms: 6Li, 7Li, 9Be, 11B, 14N, 19F

Strict invariants:
  - Working precision `WORK_DPS = 95`, output precision `OUT_DPS = 85`.
  - Proton-pinned `q_0 = q_at(95)` (`q0Anchor = "proton"`).
  - Zero bare float literals, zero `float(...)` casts, and all AME2020
    comparison values sourced via `codata_constants.ame_binding_mev`.

# Ref: [manuscript] QOU.Nuclear.TetrahedralAlphaSimplexCoordination
"""
from __future__ import annotations

import os
import sys
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
for _p in (str(HERE), str(HERE / "substrate"), str(HERE / "alpha"), str(HERE / "qbeta")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
import _path_bridge as _pb  # noqa: E402
import json  # noqa: E402
import mpmath as mp  # noqa: E402
import qou_substrate.precision as _qsp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402

WORK_DPS: int = 95
OUT_DPS: int = 85
_qsp.OUTPUT_DPS = OUT_DPS
_qsp.COMPUTE_DPS = WORK_DPS
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

from codata_constants import ame_binding_mev  # noqa: E402
from family_1_kashaev import (  # noqa: E402
    AME_BA_MEV as _FAMILY_1_AME,
    FAMILY_1_REGISTRY,
    family_1_binding as _family_1_kashaev_binding,
)
from magic_A_formula import (  # noqa: E402
    AME_BA_MEV as _FAMILY_2_AME,
    ATOM_SYMBOL as _FAMILY_2_SYMBOL,
    M_E_MEV,
    VOL_BORROMEAN,
    is_magic_A_atom,
    magic_A_binding,
)
from tetrahedral_alpha_simplex import (  # noqa: E402
    ALPHA_CLUSTER_SYMBOLS,
    alpha_simplex_cluster_binding,
    get_tetrahedral_simplex_scales,
    is_alpha_simplex_cluster_atom,
)
from witness_base import WitnessBuilder  # noqa: E402

_FAMILY_1_SYMBOL: dict[tuple[int, int], str] = {
    k: v["symbol"] for k, v in FAMILY_1_REGISTRY.items()
}

_FAMILY_3_ATOMS: tuple[tuple[int, int], ...] = (
    (4, 4),
    (6, 6),
    (8, 8),
    (10, 10),
    (12, 12),
    (20, 20),
)
_FAMILY_3_AME: dict[tuple[int, int], mp.mpf] = {
    (z_val, n_val): ame_binding_mev(z_val, z_val + n_val)
    for (z_val, n_val) in _FAMILY_3_ATOMS
}
_FAMILY_3_SYMBOL: dict[tuple[int, int], str] = {
    pair: ALPHA_CLUSTER_SYMBOLS[pair] for pair in _FAMILY_3_ATOMS
}

_FAMILY_4_SYMBOL: dict[tuple[int, int], str] = {
    (3, 3): "⁶Li",
    (3, 4): "⁷Li",
    (4, 5): "⁹Be",
    (5, 6): "¹¹B",
    (7, 7): "¹⁴N",
    (9, 10): "¹⁹F",
}
_FAMILY_4_AME: dict[tuple[int, int], mp.mpf] = {
    (z_val, n_val): ame_binding_mev(z_val, z_val + n_val)
    for (z_val, n_val) in _FAMILY_4_SYMBOL
}

AME_BA_MEV: dict[tuple[int, int], mp.mpf] = {
    **_FAMILY_1_AME,
    **_FAMILY_2_AME,
    **_FAMILY_3_AME,
    **_FAMILY_4_AME,
}
ATOM_SYMBOL: dict[tuple[int, int], str] = {
    **_FAMILY_1_SYMBOL,
    **_FAMILY_2_SYMBOL,
    **_FAMILY_3_SYMBOL,
    **_FAMILY_4_SYMBOL,
}


def _mpf_default(obj: Any) -> str:
    """Serialize mpmath values at full output precision (`OUT_DPS = 85`)."""
    if isinstance(obj, mp.mpf):
        return fmt(obj, OUT_DPS)
    raise TypeError(f"Object of type {type(obj).__name__} is not JSON serializable")


def _witness_results(witness: dict[str, Any]) -> list[dict[str, Any]]:
    """Yield result rows from either legacy `rows` or `data.results` schema."""
    rows = witness.get("rows")
    if isinstance(rows, list):
        return rows
    nested = witness.get("data", {})
    if isinstance(nested, dict):
        res = nested.get("results", [])
        return res if isinstance(res, list) else []
    return []


_PLAN_H_DELTA_RHO: dict[tuple[int, int], dict[str, Any]] = {}
_ph_path = _pb.witness_path("rho-census-wedderburn-experiment.witness.json", HERE)
if _ph_path.exists():
    try:
        _ph_data = json.loads(_ph_path.read_text(), parse_float=str)
    except (json.JSONDecodeError, OSError):
        _ph_data = {}
    for _r in _witness_results(_ph_data):
        if "Z" not in _r or "N" not in _r:
            continue
        _PLAN_H_DELTA_RHO[(int(_r["Z"]), int(_r["N"]))] = {
            "true_rho": _r.get("true_rho"),
            "delta_rho": _r.get("delta_rho"),
            "rho_handpick": _r.get("rho_handpick"),
            "M_err_ppm_predicted": _r.get("M_err_ppm_predicted"),
        }

_MARKOV_PEEL_TR_M: dict[tuple[int, int], str] = {}
_peel_path = _pb.witness_path("markov-peel-atomic-tr-m.witness.json", HERE)
if _peel_path.exists():
    try:
        _peel_data = json.loads(_peel_path.read_text(), parse_float=str)
    except (json.JSONDecodeError, OSError):
        _peel_data = {}
    for _r in _witness_results(_peel_data):
        if "Z" not in _r or "N" not in _r or "tr_M_at_q0" not in _r:
            continue
        _MARKOV_PEEL_TR_M[(int(_r["Z"]), int(_r["N"]))] = str(_r["tr_M_at_q0"])


def classify_family(z_prot: int, n_neut: int) -> int:
    """Return formula family (1, 2, 3, or 4) for (Z, N)."""
    if (z_prot, n_neut) in FAMILY_1_REGISTRY:
        return 1
    if is_magic_A_atom(z_prot, n_neut):
        return 2
    if is_alpha_simplex_cluster_atom(z_prot, n_neut) and (z_prot, n_neut) in _FAMILY_3_AME:
        return 3
    return 4


def evaluate(z_prot: int, n_neut: int) -> dict[str, Any]:
    """Unified binding-energy prediction for atom (Z, N) at 95/85 dps."""
    with mp.workdps(WORK_DPS):
        sym = ATOM_SYMBOL.get((z_prot, n_neut), f"(Z={z_prot},N={n_neut})")
        family = classify_family(z_prot, n_neut)
        base: dict[str, Any] = {
            "Z": z_prot,
            "N": n_neut,
            "A": z_prot + n_neut,
            "symbol": sym,
            "family": family,
        }

        if family == 1:
            f1 = _family_1_kashaev_binding(z_prot, n_neut)
            rec: dict[str, Any] = {
                "applicable": f1.get("applicable", False),
                "reason": f1.get("reason"),
                "B_pred_MeV": f1.get("B_pred_MeV"),
                "knot": f1.get("knot"),
                "rho_F": f1.get("rho_F"),
                "Vol_hyp": f1.get("Vol_hyp"),
                "formula": f1.get("formula"),
                "module": "family_1_kashaev.family_1_binding",
                "method": "principled-derivation (Kashaev law via historical knot ID)",
            }
        elif family == 2:
            m_res = magic_A_binding(z_prot, n_neut)
            rec = {
                "applicable": m_res.get("applicable", False),
                "reason": m_res.get("reason"),
                "B_pred_MeV": m_res.get("B_pred_MeV"),
                "rho_F": m_res.get("rho_F"),
                "formula": m_res.get("formula"),
                "module": "magic_A_formula.magic_A_binding",
                "method": "magic-A-formula (shell-closure)",
            }
        elif family == 3:
            a_res = alpha_simplex_cluster_binding(z_prot, n_neut, WORK_DPS)
            rec = {
                "applicable": a_res.get("applicable", False),
                "reason": a_res.get("reason"),
                "B_pred_MeV": a_res.get("B_pred_MeV"),
                "n_alpha": a_res.get("n_alpha"),
                "n_bonds_polyhedral": a_res.get("n_bonds_polyhedral"),
                "n_bonds_3d_eff": a_res.get("n_bonds_3d_eff"),
                "B_4He_MeV_anchor": a_res.get("B_4He_MeV"),
                "phi2_inter_face_MeV": a_res.get("phi2_inter_face_MeV"),
                "E_C_MeV": a_res.get("E_C_MeV"),
                "Q_n_alpha_threshold_MeV": a_res.get("Q_n_alpha_threshold_MeV"),
                "bound_against_n_alpha": a_res.get("bound_against_n_alpha"),
                "lean_module": a_res.get("lean_module"),
                "formula": a_res.get("formula"),
                "module": "tetrahedral_alpha_simplex.alpha_simplex_cluster_binding",
                "method": "tetrahedral-alpha-simplex-su4-h12 (Lean-backed, 0-fit)",
            }
        else:
            rec = {
                "applicable": False,
                "reason": (
                    "Family 4 (open): T_w not yet derived (GAP 4, 5).  "
                    "Plausible alpha + (light cluster) ansatz pending H_18/H_21 "
                    "SDP via the joint-tower Rust kernel."
                ),
                "module": None,
                "method": "open (deprecated-volume-match quarantined)",
            }

        base.update(rec)
        b_ame = AME_BA_MEV.get((z_prot, n_neut))
        if b_ame is not None:
            base["B_AME_MeV"] = b_ame
            if base.get("B_pred_MeV") is not None:
                base["err_MeV"] = base["B_pred_MeV"] - b_ame
                base["err_pct"] = mp.mpf(100) * base["err_MeV"] / b_ame

        if (z_prot, n_neut) in _MARKOV_PEEL_TR_M:
            base["tr_M_at_q0_markov_peel"] = _MARKOV_PEEL_TR_M[(z_prot, n_neut)]
            if b_ame is not None:
                try:
                    tr_m_mp = mp.mpf(str(_MARKOV_PEEL_TR_M[(z_prot, n_neut)]))
                    if tr_m_mp > mp.mpf(0):
                        base["rho_t_implied"] = b_ame / (M_E_MEV * tr_m_mp)
                except (TypeError, ValueError):
                    pass

        if (z_prot, n_neut) in _PLAN_H_DELTA_RHO:
            base["plan_h_diagnostic"] = _PLAN_H_DELTA_RHO[(z_prot, n_neut)]
        return base


def main() -> int:
    """Evaluate every atom in AME_BA_MEV at 95/85 dps and emit stamped witness."""
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS

    with mp.workdps(WORK_DPS):
        sc = get_tetrahedral_simplex_scales(WORK_DPS)
        q0_val = sc["q0"]

        print("B/A v5 UNIFIED EVALUATOR (85-dps proton pin; Family 3 = 3D tetrahedral alpha-simplex)")
        print(f"  q_0(proton)     = {mp.nstr(q0_val, 24)}...")
        print(f"  m_e             = {mp.nstr(M_E_MEV, 12)} MeV")
        print(f"  Vol(8G)         = {mp.nstr(VOL_BORROMEAN, 12)}  (Borromean rings)")
        print(f"  B_4(SU4 H_12)   = {mp.nstr(sc['b4_hankel_net_MeV'], 10)} MeV")
        print(f"  phi_2(H_4)      = {mp.nstr(sc['phi2_wenzl_MeV'], 10)} MeV")
        print()
        print(
            f"  {'atom':>5} {'fam':>3} {'A':>3}  "
            f"{'B_pred (MeV)':>14}  {'B_AME (MeV)':>13}  "
            f"{'err_MeV':>10}  {'err %':>8}  method"
        )
        print("  " + "-" * 104)

        rows: list[dict[str, Any]] = []
        family_counts: dict[int, int] = {1: 0, 2: 0, 3: 0, 4: 0}
        family_residuals: dict[int, list[mp.mpf]] = {1: [], 2: [], 3: [], 4: []}

        for z_prot, n_neut in AME_BA_MEV:
            r = evaluate(z_prot, n_neut)
            rows.append(r)
            fam = r["family"]
            family_counts[fam] += 1
            if r.get("applicable") and r.get("err_pct") is not None:
                family_residuals[fam].append(r["err_pct"])
            sym = r["symbol"]
            if r.get("B_pred_MeV") is not None:
                b_pred_str = f"{mp.nstr(r['B_pred_MeV'], 7):>14s}"
            else:
                b_pred_str = f"{'—':>14s}"
            if r.get("err_pct") is not None:
                err_str = (
                    f"{mp.nstr(r['err_MeV'], 5):>10s}  "
                    f"{mp.nstr(r['err_pct'], 4):>7s}%"
                )
            else:
                err_str = f"{'—':>10s}  {'—':>8s}"
            print(
                f"  {sym:>5} {fam:>3} {r['A']:>3}  {b_pred_str}  "
                f"{mp.nstr(r['B_AME_MeV'], 7):>13s}  {err_str}  {r['method']}"
            )

        print()
        print("Per-family residual summary:")
        print(f"  {'family':>6} {'count':>5}  {'mean abs err %':>14}  notes")
        print("  " + "-" * 78)
        for fam in (1, 2, 3, 4):
            residuals = family_residuals[fam]
            if residuals:
                mean_abs = sum((abs(x) for x in residuals), mp.mpf(0)) / mp.mpf(len(residuals))
                mae_str = f"{mp.nstr(mean_abs, 5):>14s}"
            else:
                mae_str = f"{'—':>14s}"
            notes = {
                1: "Kashaev law B = rho_F * m_e * Vol_hyp(K); historical knot IDs (6_2, 8_11, L6a4)",
                2: "magic-A shell closure (4He)",
                3: "Lean-backed 3D tetrahedral alpha-simplex SU(4) H_12 + H_4 coordination (0-fit)",
                4: "OPEN — GAPS 4, 5 (T_w + rho for 6Li, 7Li, etc.)",
            }[fam]
            print(f"  {fam:>6} {family_counts[fam]:>5}  {mae_str}  {notes}")
        print()

        rho_t_rows = [r for r in rows if r.get("rho_t_implied") is not None]
        if rho_t_rows:
            print("Categorical-mass-identity diagnostic (rho_t = B / (m_e * tr_M(T_w))):")
            print(f"  {'atom':>5} {'A':>2} {'tr_M(q_0)':>14} {'rho_t (implied)':>16}  notes")
            print("  " + "-" * 70)
            for r in rho_t_rows:
                sym = r["symbol"]
                a_mass = r["A"]
                try:
                    tr_mp = mp.mpf(str(r["tr_M_at_q0_markov_peel"]))
                    tr_str = f"{mp.nstr(tr_mp, 7):>14s}"
                except (KeyError, TypeError, ValueError):
                    tr_str = f"{'?':>14s}"
                note = "" if r["family"] == 4 else "(family 1/2/3 anchor)"
                rho_str = f"{mp.nstr(r['rho_t_implied'], 8):>16s}"
                print(f"  {sym:>5} {a_mass:>2} {tr_str} {rho_str}  {note}")
            print()

        out_path = HERE / "b-over-a-v5-unified.witness.json"
        payload: dict[str, Any] = {
            "computation": "b-over-a-v5-unified",
            "computedAt": datetime.now(timezone.utc).isoformat(),
            "description": (
                "B/A v5 unified evaluator (85-dps proton pin) — dispatches by formula "
                "family: 1 (D, T, 3He Kashaev), 2 (4He magic-A), 3 (8Be..40Ca Lean-backed "
                "3D tetrahedral alpha-simplex SU(4) H_12 + H_4 coordination replacing "
                "retired alpha_cluster_recursion.py, Beans qou-n0so & qou-pg2f), and "
                "4 (6Li, 7Li, ... OPEN)."
            ),
            "q0Anchor": "proton",
            "q0AnchorReason": "physical_proton substrate pin q_at(95) for Family-3 3D tetrahedral simplex",
            "q0Value": fmt(q0_val, OUT_DPS),
            "constants": {
                "work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "q_0_proton": q0_val,
                "m_e_MeV": M_E_MEV,
                "Vol_8G_borromean": VOL_BORROMEAN,
                "B_4He_SU4_H12_net_MeV": sc["b4_hankel_net_MeV"],
                "B_4He_SU4_H12_strong_MeV": sc["b4_hankel_strong_MeV"],
                "phi2_H4_inter_face_MeV": sc["phi2_wenzl_MeV"],
            },
            "family_counts": family_counts,
            "family_residuals_pct": {
                str(fam): {
                    "count": len(rs),
                    "mean_abs_err_pct": (
                        sum((abs(x) for x in rs), mp.mpf(0)) / mp.mpf(len(rs)) if rs else None
                    ),
                    "values": rs,
                }
                for fam, rs in family_residuals.items()
            },
            "rows": rows,
            "scriptFile": os.path.basename(__file__),
        }
        WitnessBuilder.stamp_staleness_metadata(
            payload, script_path=__file__, engine="python+mpmath", q0_anchor="proton"
        )
        out_path.write_text(
            json.dumps(payload, indent=2, ensure_ascii=False, default=_mpf_default) + "\n"
        )
        print(f"Wrote: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
