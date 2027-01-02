#!/usr/bin/env python3
"""
CLASS-A acknowledged-anchor banner (per Workplan-0b, applies to
hardcoded CODATA-precision literals in this file as well — see
`docs/audits/2026-05-18-workplan-0b-m-n-substrate-derivation.md`).
The numeric mass / Q-value constants used here are validation-chain
anchors pending substrate derivation; until that lands, treat them
as CAL-3-ish acknowledged inputs, NOT independent calibrations.
The compute-integration-watcher I9 audit therefore classifies this
script as `ok_acknowledged_anchor` rather than as a registry-bypass
violation.

Six-term substrate-only predictor on Model B (SDP-canonical) T1.

Per `docs/coordination/six-term-mass-pipeline.md`, migrating the
canonical mass-formula pipeline to **default Model B**.

Calibration discipline (STRICT):
  - CAL-1: m_e (input)
  - CAL-2: q_0 (input via m_μ/m_e)
  - CAL-3: Q_β(n) (input)
  - E_0:   = m_e / (q_0 · (q_0 - 1)) ≈ 4.186 MeV (Convention A,
           pure CAL-1 + CAL-2; NO proton-anchor back-fit)

T1 source: Model B SDP-canonical low-strand braid words from
  `probe-sdp-canonical-paper-formula.witness.json`.

Strand count `n_canon` for each isotope comes from Model B's canonical
braid (not Model A's `3A`).  This drives:
  - T2 = (n_canon - 1) · z²    (R-side bare, Path 1)
  - T3 = C(n_canon - 1, 2) · z⁴
  - T4 = m_e · Σ_{λ ⊢ n_canon} 1/dim_q(λ)

T5 chirality factor a_K from knot type (D, T, ⁴He explicit; p, n via
free-baryon proxy β_Bor with a_K = 1; ³He inherits T's a_K).

T6 = 0 (open R&D — Habiro residue witness not yet generated).

Output: build-six-term-substrate-model-b.witness.json
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))


import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import sys
import json
def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(1, k + 1):
        r = r * (n - k + i) // i
    return r
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))


from _precision import fmt, set_compute_dps, str_at_true_precision  # noqa: E402
import mpmath as mp

set_compute_dps(85)

from codata_constants import (  # noqa: E402
    M_D_MEV_VALIDATION,
    M_E_MEV,
    M_HE3_MEV_VALIDATION,
    M_HE4_MEV_VALIDATION,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
    M_T_MEV_VALIDATION,
)
from hecke_characters import partitions_of, young_hooks  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from witness_base import WitnessBuilder, record_upstream  # noqa: E402

_UPSTREAM_RECORDS: list = []
Q0 = q_at(85)
Z_MARK = Q0 ** 3 / (Q0 ** 2 + 1)

# Substrate E_0 (Convention A: pure CAL-1 + proton q_0; NO proton-mass back-fit)
E0_SUBSTRATE_MEV = M_E_MEV / (Q0 * (Q0 - mp.mpf(1)))


# Model B canonical-braid registry (extends the SDP witness with
# proxy free-baryon entries via β_Bor on B_3 = canonical Borromean).
# n_canon = strand count of the canonical braid (NOT 3A).
# ρ = topological prefactor from joint-tower-sdp-h6-h9.witness.json
#     (where defined) or 1 for the free-baryon proxy.
#
# Tentative: p and n share the bare β_Bor as a free-baryon proxy.
# Orientation-partition distinction (uud vs udd) is in the Skein
# corrections (T5/T6), not the topological |τ_M|.
MODEL_B_BRAID_REGISTRY = {
    # (Z, N) → (n_canon, ρ, knot_name, t1 source)
    # At A=1, Model A and Model B converge (both use B_3 with 11 typed
    # crossings); use Model A registry value via t1_atom_a.
    (1, 0): {"n_canon": 3, "rho": 1,
             "knot": "11-cross typed B_3 (uud)", "t1_atom_a": "proton"},
    (0, 1): {"n_canon": 3, "rho": 1,
             "knot": "11-cross typed B_3 (udd)", "t1_atom_a": "neutron"},
    # 🛑 RETIRED ASSIGNMENT — DO NOT BUILD A PRODUCER AGAINST THIS ROW.
    #
    # OWNER RULING 2026-08-29 (docs/audits/2026-08-29-deuteron-knot-owner-
    # decision.md, bean qou-e5jf): the deuteron knot is the CANONICAL BRAID
    # CLOSURE (trefoil / Hopf, Vol = 0). Option B — "the deuteron knot is 6_2
    # (Vol = 4.40)" — was put to the owner and REJECTED, and "the 6_2 census
    # assignment is retired as a bare lookup" is the ruling's own wording.
    #
    # The ruling is about the KNOT IDENTITY, not merely about whether the
    # binding is a volume term; Option B is phrased as a claim about which
    # knot the deuteron IS. So this row is not stale bookkeeping, it is the
    # rejected option still sitting in a live registry.
    #
    # Nothing computes from it today (the Model B T1 witness does not exist —
    # see _load_model_b_t1 above), which is the only reason it is safe to
    # leave the value in place rather than guess a replacement. Choosing the
    # replacement is a modelling decision with real consequences: at A=2 the
    # canonical braid closure is the object Model A already uses, so adopting
    # it may collapse Model B's deuteron T1 into Model A's, and whether that
    # is correct or means Model B has no distinct A=2 entry is not something
    # this comment can settle. Bean qou-imkb.
    (1, 1): {"n_canon": 3, "rho": 1,
             "knot": "canonical braid closure (Model A fallback; 6_2 retired per Owner Ruling 2026-08-29)",
             "t1_atom": "deuteron"},
    (1, 2): {"n_canon": 5, "rho": 2, "knot": "8_11", "t1_atom": "tritium"},
    (2, 1): {"n_canon": 3, "rho": 2, "knot": "L6a4", "t1_atom": "he3"},
    (2, 2): {"n_canon": None, "rho": None,
             "knot": "open (no Model B low-strand)", "t1": None},
}


def _q_int_mp(k: int, q: mp.mpf) -> mp.mpf:
    return (q ** k - q ** (-k)) / (q - mp.mpf(1) / q) if k else mp.mpf(0)


def _dim_q_85dps(shape: tuple[int, ...], q: mp.mpf) -> mp.mpf:
    n = sum(shape)
    num = mp.mpf(1)
    for k in range(1, n + 1):
        num *= _q_int_mp(k, q)
    den = mp.mpf(1)
    for hk in young_hooks(shape):
        den *= _q_int_mp(hk, q)
    return num / den


def _load_model_b_t1() -> tuple[dict[str, mp.mpf], str]:
    """Atom-name → |τ_M| at proton q_0.

    Mirrors `paper_six_term_isotope_sweep._load_canonical_t1_model_b` (bean
    `qou-imkb` / Owner Ruling 2026-08-29): `probe-sdp-canonical-paper-formula`
    is permanently retired, so when absent we fall back cleanly to the
    proton-pinned canonical bridge witness
    `atomic-tr-m-mpfr-50dps-proton.witness.json`.
    """
    path = _pb.witness_path("probe-sdp-canonical-paper-formula.witness.json", HERE)
    if path.exists():
        d = record_upstream(path, _UPSTREAM_RECORDS)
        out: dict[str, mp.mpf] = {}
        for atom_name, atom_data in d.get("data", {}).get("results", {}).items():
            out[atom_name] = abs(mp.mpf(str(atom_data["tr_M_wenzl_schur"])))
        return out, "model_b_sdp_witness"

    p_prot = _pb.witness_path("atomic-tr-m-mpfr-50dps-proton.witness.json", HERE)
    d_prot = record_upstream(p_prot, _UPSTREAM_RECORDS)
    alias = {
        "proton": "proton",
        "neutron": "neutron",
        "deuteron": "deuteron",
        "tritium": "tritium",
        "helium-3": "he3",
    }
    out = {}
    for r in d_prot.get("results", []):
        k = alias.get(r.get("atom", ""))
        if k:
            out[k] = abs(mp.mpf(str(r["tr_M_at_q0_50dps"])))
    return out, "model_a_proton_bridge_fallback (bean qou-imkb)"


_CODATA = {
    (1, 0):   M_P_MEV_VALIDATION,    # proton
    (0, 1):   M_N_MEV_VALIDATION,    # neutron
    (1, 1):   M_D_MEV_VALIDATION,    # deuteron
    (1, 2):   M_T_MEV_VALIDATION,    # tritium
    (2, 1):   M_HE3_MEV_VALIDATION,  # he3
    (2, 2):   M_HE4_MEV_VALIDATION,  # he4
}
_LABEL = {
    (1, 0): "p", (0, 1): "n",
    (1, 1): "D", (1, 2): "T",
    (2, 1): "³He", (2, 2): "⁴He",
}

# Chirality factors a_K per paper figure-eight BW coefficients.
# h = q - q^{-1} at q_0.
_H = Q0 - mp.mpf(1) / Q0
_A_K = {
    (1, 0):  mp.mpf(1),                          # free baryon (proxy)
    (0, 1):  mp.mpf(1),                          # free baryon (proxy)
    (1, 1):  mp.mpf(1) + _H,                     # D: 1 + h
    (1, 2):  mp.mpf(1) - _H ** 2,                # T: 1 - h²
    (2, 1):  mp.mpf(1) - _H ** 2,                # ³He: mirror of T
    (2, 2):  (mp.mpf(1) - _H ** 2) ** 2,         # ⁴He: (1 - h²)²
}


def six_term_model_b(Z: int, N: int, t1: mp.mpf, *,
                     n_canon: int, rho: int) -> dict:
    """Compute the six-term mass formula on Model B braids.

    All term-by-term outputs in Hecke units (multiplied by m_e for T4
    and by E_0 for T1, T2, T3 to get MeV at the final assembly).
    """
    # T1 — descended |τ_M|
    t1_val = mp.fabs(t1)

    # T2, T3 — R-side bare (Markov-invariant; uses n_canon)
    n_gens = n_canon - 1
    t2 = n_gens * Z_MARK ** 2
    t3 = comb(n_gens, 2) * Z_MARK ** 4

    # T4 — Frobenius co-Casimir per-n_canon (algebraic form, 85-dps mpmath)
    #   Σ_{λ ⊢ n_canon} 1/dim_q(λ)
    t4_raw = mp.fsum(
        mp.mpf(1) / _dim_q_85dps(tuple(lam), Q0)
        for lam in partitions_of(n_canon)
    )
    t4 = M_E_MEV * t4_raw

    # T5 — chirality multiplicative on T1
    a_K = _A_K.get((Z, N), mp.mpf(1))
    t5_hecke = (a_K - mp.mpf(1)) * t1_val

    # T6 — open R&D
    t6_MeV = mp.mpf(0)

    # Total Hecke-units (T1 + T2 + T3 + T5); ρ multiplies T1 piece
    # per paper convention.  Apply ρ to t1_val only.
    total_hecke = rho * t1_val + t2 + t3 + t5_hecke

    return {
        "t1": t1_val,
        "t2": t2,
        "t3": t3,
        "t4_MeV": t4,
        "t5_hecke": t5_hecke,
        "t6_MeV": t6_MeV,
        "rho": rho,
        "total_hecke": total_hecke,
        "a_K": a_K,
    }


def main() -> int:
    set_compute_dps(85)
    print("=" * 100)
    print("Six-term substrate predictor — Default Model B (SDP-canonical, 85-dps proton q_0)")
    print("=" * 100)
    print(f"  q_0     = {mp.nstr(Q0, 20)}")
    print(f"  m_e     = {mp.nstr(M_E_MEV, 8)} MeV (CAL-1)")
    print(f"  E_0     = m_e / (q_0 · (q_0 - 1)) = "
          f"{mp.nstr(E0_SUBSTRATE_MEV, 8)} MeV (Convention A, substrate)")
    print()

    t1_atoms, t1_source = _load_model_b_t1()

    print(f"  {'iso':>4}  {'(Z,N)':>6}  {'n_can':>5}  {'ρ':>2}  "
          f"{'knot':>14}  {'|τ_M|':>12}  "
          f"{'M_pred_B (MeV)':>16}  {'M_CODATA (MeV)':>16}  {'err':>10}")
    print("  " + "-" * 116)

    results = []
    for (Z, N), info in MODEL_B_BRAID_REGISTRY.items():
        iso = _LABEL[(Z, N)]
        codata = _CODATA[(Z, N)]
        knot = info["knot"]
        n_canon = info.get("n_canon")
        rho = info.get("rho")

        if rho is None or n_canon is None:
            # No Model B braid yet (e.g., ⁴He)
            print(f"  {iso:>4}  {f'({Z},{N})':>6}  {'—':>5}  "
                  f"{'—':>2}  {knot:>26}  "
                  f"{'—':>12}  "
                  f"{'—':>16}  {_df(codata):>16.4f}  {'(open)':>10}")
            results.append({
                "isotope": iso, "Z": Z, "N": N,
                "knot": knot, "M_codata_MeV": str_at_true_precision(codata),
                "status": "model_b_braid_open",
            })
            continue

        # T1: from proton-pinned canonical bridge witness
        if "t1_atom" in info:
            t1 = t1_atoms.get(info["t1_atom"])
        elif "t1_atom_a" in info:
            t1 = t1_atoms.get(info["t1_atom_a"])
        else:
            t1 = None
        if t1 is None:
            print(f"  {iso:>4}  {f'({Z},{N})':>6}  {'—':>5}  "
                  f"{'—':>2}  {knot:>26}  "
                  f"{'—':>12}  "
                  f"{'—':>16}  {_df(codata):>16.4f}  {'(open)':>10}")
            results.append({
                "isotope": iso, "Z": Z, "N": N,
                "knot": knot, "M_codata_MeV": str_at_true_precision(codata),
                "status": "model_b_braid_open",
            })
            continue

        six = six_term_model_b(Z, N, t1, n_canon=n_canon, rho=rho)

        # Total MeV: E_0 · (T1 + T2 + T3 + T5) + T4 + T6
        M_pred = E0_SUBSTRATE_MEV * six["total_hecke"] + six["t4_MeV"] + six["t6_MeV"]
        err = (M_pred - codata) / codata * mp.mpf(100)

        print(f"  {iso:>4}  {f'({Z},{N})':>6}  {n_canon:>5}  {rho:>2}  "
              f"{knot[:14]:>14}  {mp.nstr(t1, 8):>12}  "
              f"{_df(M_pred):>16.4f}  {_df(codata):>16.4f}  "
              f"{_df(err):>+9.3f}%")

        results.append({
            "isotope": iso, "Z": Z, "N": N,
            "n_canon": n_canon, "knot": knot, "rho": rho,
            "t1_source": t1_source,
            "t1": str_at_true_precision(t1),
            "t2_hecke": fmt(six["t2"]),
            "t3_hecke": fmt(six["t3"]),
            "t4_MeV": fmt(six["t4_MeV"]),
            "t5_hecke": fmt(six["t5_hecke"]),
            "t6_MeV": fmt(six["t6_MeV"]),
            "a_K": fmt(six["a_K"]),
            "total_hecke": fmt(six["total_hecke"]),
            "M_pred_MeV": fmt(M_pred),
            "M_codata_MeV": str_at_true_precision(codata),
            "err_pct": fmt(err),
        })

    print()
    print("  Mode: r-side-bare (Path 1; Markov-invariant T2, T3)")
    print("  E_0:  substrate Convention A (CAL-1 + CAL-2 only; no proton anchor)")
    print("  T4:   Frobenius co-Casimir per n_canon (Model B canonical braid)")
    print("  T5:   (a_K - 1) · T1, chirality multiplicative on T1")
    print("  T6:   0 (open R&D; Habiro residue witness not yet generated)")
    print()
    print("  Notes:")
    print("    - p, n use the 11-crossing typed B_3 braid (Wenzl-bridge τ_M);")
    print("      at A=1 Model A and Model B converge.")
    print("    - ⁴He Model B canonical low-strand knot is open (the existing")
    print("      12-strand atomic-braid-recipe-4he is Model A 3A-encoding).")
    print("    - NO calibration to CODATA m_p (substrate E_0 only).")
    print()

    w = (
        WitnessBuilder("build-six-term-substrate-model-b", engine="mpmath")
        .add_upstream_records(_UPSTREAM_RECORDS)
        .set_description(
            "Six-term substrate-only mass predictor on Model B (SDP-canonical "
            "low-strand; canonical proton-bridge fallback per bean qou-imkb) "
            "braids with substrate E_0 at 85-dps proton q_0 (NO proton-mass "
            "back-fit). Per-term breakdown for p, n, D, T, ³He, ⁴He using "
            "n_canon for T2, T3, T4."
        )
        .set_content_block("thm:knot-mass-formula-unified")
        .set_audit_only(
            "docs/coordination/six-term-mass-pipeline.md (migration to default "
            "Model B); docs/audits/2026-05-11-model-b-mass-table.md"
        )
        .add_parameter("q_0", fmt(Q0))
        .add_parameter("m_e_MeV", str_at_true_precision(M_E_MEV))
        .add_parameter("E_0_MeV_substrate", fmt(E0_SUBSTRATE_MEV))
        .add_parameter("tower_mode", "r-side-bare")
        .add_parameter("t1_source", t1_source)
        .add_parameter("calibration", "substrate Convention A (no CODATA back-fit)")
        .add_data("results", results)
    )
    # Lean SDP-uniqueness cross-reference (post-#1537 wiring).
    w.add_data("lean_uniqueness_ref", {
        "generic": "qou:QOU.BraidKnot.@nucleus_uniqueness_closed (3*A)",
        "framework_doc":
            "folio/quantum-observable-universe/lean/QOU/BraidKnot/NucleusEmptySDPUniqueness.lean",
        "note": "Certifies T_w uniqueness at the abstract empty-constraint SDP level (PR #1537 parameterised module). Workplan: docs/workplans/2026-05-31-witness-lean-uniqueness-ref-wiring.md.",
    })

    _save_silent_witness(w)
    return 0


def _save_silent_witness(_wb):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import _check_raw_float64, atomic_write_json
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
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
    return atomic_write_json(_out_path, _payload)


if __name__ == "__main__":
    sys.exit(main())
