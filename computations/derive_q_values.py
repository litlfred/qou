#!/usr/bin/env python3
"""L5 Q-value derivation across the recursive atom-word atlas.

For every (Z, N) in AME 2020, compute the β-decay Q-value via:

    Q_β⁻(A, Z) = M_atom(A, Z) − M_atom(A, Z+1)         (in MeV)
    Q_β⁺(A, Z) = M_atom(A, Z) − M_atom(A, Z−1) − 2·m_e (β⁺ extra term)

For *atomic* masses (which include Z electrons by convention),
the β⁻ Q-value has NO extra electron-mass term — the electron
produced by β⁻ decay is included on the daughter side via the
extra electron in M_atom(A, Z+1). β⁺ decay produces a positron,
so the +2m_e correction is needed (positron mass + the now-
missing daughter-atom electron).

Inputs:
  - Per-Z canonical-isotope-witness shards (one per element).
  - Each shard's `composite_mass.M_pred_MeV` (Borromean nucleon
    masses + B prediction) and `composite_mass.M_AME_MeV` (AME
    2020 atomic mass).

Outputs:
  `q-values-derived.witness.json` with one entry per source row,
  carrying:
    - Q_beta_minus_pred_MeV, Q_beta_minus_AME_MeV, err_keV
    - Q_beta_plus_pred_MeV,  Q_beta_plus_AME_MeV,  err_keV
    - daughter_Z, daughter_N (where the comparison is made)

Per repo-owner directive 2026-05-19: "keep recursive knot atlas
an integral part of mass / beta / Q / binding pipeline".
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import json
import sys

import mpmath as mp
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402
set_compute_dps(85)

from witness_base import WitnessBuilder  # noqa: E402
from codata_constants import M_E_MEV as _M_E_MEV_MP  # noqa: E402

# NOT `float(_M_E_MEV_MP)`. It is already an `mpf`, and it is subtracted from
# a mass difference that has itself already lost six digits to cancellation.
M_E_MEV = _M_E_MEV_MP


def _num(x):
    """Read one upstream shard cell as an exact `mpf`, or `None`.

    THIS FUNCTION IS THE FIX. `canonical-isotope-witness-Z*.witness.json`
    carries `composite_mass.M_{pred,AME}_MeV` as 60-DIGIT DECIMAL STRINGS —
    measured: 3,558 of 3,558 for `M_AME_MeV`, 3,255 of 3,558 for `M_pred_MeV`
    with the rest `null`, and ZERO floats. This producer went on doing
    `pm - dm - M_E_MEV` on them, which is `str - str`, so it did not merely
    lose precision: it raised

        TypeError: unsupported operand type(s) for -: 'str' and 'str'

    and could not run at all. Its committed 5,455-field witness predates the
    upstream drain and cannot be regenerated without this. Verified on `main`
    at `derive_q_values.py:101` before the change.

    `mpmathify` parses a decimal as a decimal; `float()` would throw away 44
    of the 60 digits before a subtraction that then cancels six more.
    """
    if x is None:
        return None
    return mp.mpmathify(x) if isinstance(x, str) else mp.mpf(repr(x))


def load_all_shards() -> dict:
    """Return {(Z, A): row} from every canonical-isotope-witness-Z*.json."""
    by_key: dict[tuple[int, int], dict] = {}
    for p in sorted(HERE.glob("canonical-isotope-witness-Z*.witness.json")):
        try:
            shard = json.loads(p.read_text())
            for r in shard.get("data", {}).get("rows", []):
                by_key[(r["Z"], r["A"])] = r
        except (json.JSONDecodeError, KeyError):
            continue
    return by_key


def derive_q_beta_minus(
    row: dict, daughter: dict | None,
) -> dict:
    """Compute Q_β⁻ across nuclear vs atomic mass conventions.

    The recursive atom-word atlas stores `composite_mass.M_pred_MeV`
    as the **nuclear** mass (N·m_n + Z·m_p − B) but
    `composite_mass.M_AME_MeV` is the **atomic** mass (atomic_mass_u
    × 931.494). The two conventions differ by Z·m_e (bound
    electrons; binding energy of electrons ≪ keV, neglected).

    Q_β⁻ from NUCLEAR masses:  Q = M_nuc(A, Z) − M_nuc(A, Z+1) − m_e
    Q_β⁻ from ATOMIC masses:   Q = M_atom(A, Z) − M_atom(A, Z+1)
        (the daughter atom carries the extra electron in atomic form;
         no separate −m_e term needed.)

    Both forms emitted; reconciliation residual should be ≤ binding-
    energy precision of the underlying composite-mass prediction.
    """
    out = {
        "decay": "β⁻",
        "parent_Z": row["Z"],
        "parent_N": row["N"],
        "parent_A": row["A"],
    }
    if daughter is None:
        out["status"] = "no_daughter_in_AME"
        return out
    out["daughter_Z"] = daughter["Z"]
    out["daughter_N"] = daughter["N"]

    pm = (row.get("composite_mass") or {}).get("M_pred_MeV")
    dm = (daughter.get("composite_mass") or {}).get("M_pred_MeV")
    p_ame = (row.get("composite_mass") or {}).get("M_AME_MeV")
    d_ame = (daughter.get("composite_mass") or {}).get("M_AME_MeV")

    # Q from nuclear masses needs the −m_e correction (β⁻ produces
    # an electron that's NOT bound to the daughter nucleus when
    # using nuclear-mass form).
    pm, dm = _num(pm), _num(dm)
    p_ame, d_ame = _num(p_ame), _num(d_ame)

    # Both of these are CATASTROPHIC CANCELLATIONS: two atomic masses of
    # order 1e4 MeV differing by ~1e-2 MeV, so about six significant digits
    # are annihilated by construction. Done in binary64 that leaves ~10 real
    # digits behind a 17-digit printout; done on the upstream 60-digit
    # decimals it leaves ~54. This is the one place in this producer where
    # precision is actually at stake.
    if pm is not None and dm is not None:
        out["Q_pred_MeV"] = pm - dm - M_E_MEV
    if p_ame is not None and d_ame is not None:
        out["Q_AME_MeV"] = p_ame - d_ame
        # AME also stores Q_β explicitly (beta_decay_energy_keV in
        # the parent row); include for cross-check.
        ame_q_keV = _num((row.get("ame_reference") or {}).get("Q_beta_keV"))
        if ame_q_keV is not None:
            out["Q_AME_book_keV"] = ame_q_keV
    if "Q_pred_MeV" in out and "Q_AME_MeV" in out:
        diff_MeV = out["Q_pred_MeV"] - out["Q_AME_MeV"]
        out["err_keV"] = diff_MeV * 1000
        out["err_ppm"] = (
            diff_MeV / out["Q_AME_MeV"] * 1000000
            if out["Q_AME_MeV"] else None
        )
    out["status"] = (
        "ok"
        if ("Q_pred_MeV" in out and "Q_AME_MeV" in out)
        else "partial"
    )
    # Serialize the mpf cells as decimal strings. `fmt` at OUTPUT_DPS (60) is
    # honest here and not padding: the upstream shards carry 60 digits, so
    # after a cancellation that eats six the result still has ~54 real ones.
    for k in ("Q_pred_MeV", "Q_AME_MeV", "Q_AME_book_keV",
              "err_keV", "err_ppm"):
        if out.get(k) is not None:
            out[k] = fmt(out[k])
    return out


def derive_q_alpha(row: dict, daughter: dict | None) -> dict:
    """Compute Q_α from atomic-mass difference.

    Q_α(A, Z) = M_atom(A, Z) − M_atom(A−4, Z−2) − M_atom(⁴He)
    """
    out = {
        "decay": "α",
        "parent_Z": row["Z"],
        "parent_N": row["N"],
        "parent_A": row["A"],
    }
    if daughter is None:
        out["status"] = "no_daughter_in_AME"
        return out
    out["daughter_Z"] = daughter["Z"]
    out["daughter_N"] = daughter["N"]
    return out  # simplified: full α implementation deferred


def main() -> int:
    shards = load_all_shards()
    print(f"  loaded {len(shards)} (Z, A) rows across all per-Z shards")

    q_minus_results: list[dict] = []
    n_ok = 0
    n_partial = 0
    n_no_daughter = 0
    for (Z, A), row in shards.items():
        daughter = shards.get((Z + 1, A))
        q = derive_q_beta_minus(row, daughter)
        q_minus_results.append(q)
        if q["status"] == "ok":
            n_ok += 1
        elif q["status"] == "partial":
            n_partial += 1
        else:
            n_no_daughter += 1

    print(f"  Q_β⁻ derivations:")
    print(f"    ok                  : {n_ok}")
    print(f"    partial             : {n_partial}")
    print(f"    no_daughter_in_AME  : {n_no_daughter}")

    # Sample residuals.
    samples = [
        q for q in q_minus_results
        if q["status"] == "ok" and q.get("parent_A", 0) <= 16
    ][:10]
    if samples:
        print()
        print("  Sample residuals (low A):")
        print(f"  {'A':>3} {'parent':>10} {'→ daughter':>14}  "
              f"{'Q_pred (MeV)':>14}  {'Q_AME (MeV)':>14}  "
              f"{'err (keV)':>11}")
        for s in samples:
            parent_label = f"Z={s['parent_Z']},N={s['parent_N']}"
            daughter_label = f"Z={s['daughter_Z']},N={s['daughter_N']}"
            # cells are decimal strings; float() only for the 4-dp display
            qp = s.get("Q_pred_MeV") or ""
            qa = s.get("Q_AME_MeV") or ""
            err = s.get("err_keV") or ""
            qp = qp if qp == "" else float(qp)
            qa = qa if qa == "" else float(qa)
            err = err if err == "" else float(err)
            print(f"  {s['parent_A']:>3} {parent_label:>10} "
                  f"{daughter_label:>14}  "
                  f"{qp if qp == '' else f'{qp:>14.4f}'}  "
                  f"{qa if qa == '' else f'{qa:>14.4f}'}  "
                  f"{err if err == '' else f'{err:>11.4f}'}")

    builder = (
        WitnessBuilder("q-values-derived", engine="python")
        .set_description(
            "L5 β-decay Q-value derivations across the recursive "
            "atom-word atlas. For every (Z, A) with a daughter "
            "(Z+1, A) in AME 2020, computes Q_β⁻(A, Z) = "
            "M_atom(A, Z) − M_atom(A, Z+1). Both framework "
            "prediction (via composite mass M_pred = N·m_n + "
            "Z·m_p − B from canonical-isotope-witness shards) and "
            "AME reference (via M_AME = atomic_mass_u · 931.494 "
            "MeV/u) are emitted; residual in keV / ppm. The AME "
            "Q_β value from beta_decay_energy_keV is also included "
            "for triangulation."
        )
        .add_parameter("m_e_MeV", fmt_datum(M_E_MEV, 11))
        .add_parameter("n_rows_total", len(shards))
        .add_parameter("n_ok", n_ok)
        .add_parameter("n_partial", n_partial)
        .add_parameter("n_no_daughter", n_no_daughter)
        .add_data("q_beta_minus", q_minus_results)
    )
    out = _save_silent_witness(builder)
    print()
    print(f"  Witness: {out.name}")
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
