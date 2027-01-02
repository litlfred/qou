#!/usr/bin/env python3
"""Tower adjacent-pair PSD marginality across D / T / ³He / ⁴He.

Owner directive 2026-06-10 next-step 2: "compute the ⁴He adjacent-pair tower
PSD to see if it too is cone-marginal like D."

## What I'm testing (and an honest caveat up front)

`pn_alpha_lp_dual.tower_sdp_dual_at_alpha` found, for the DEUTERON, that the
adjacent-pair PSD blocks `[[V̂_i, x_i],[x_i, V̂_{i+1}]] ⪰ 0` are ALL TIGHT
(`x_i = √(V̂_i V̂_{i+1})`, det = 0) when maximizing Σx_i. CAVEAT: by AM–GM the
PSD bound `x_i ≤ √(V̂_i V̂_{i+1})` is always ≤ the box bound
`(V̂_i+V̂_{i+1})/2`, so *maximizing* couplings saturates the PSD det=0 for ANY
positive V̂ — "all pairs tight" is GENERIC, not a deuteron anomaly. This probe
confirms that across A, and instead reports the MEANINGFUL confinement metric:
how close each generator's `V̂_i` sits to the Φ_q singularity (the deconfine-
ment pole near q₀), i.e. which nucleus is genuinely closest to the cone edge.

Per nucleus: per-generator V̂_i (full), max V̂_i, the pole gap `q₀ − max V̂_i`,
the smallest eigenvalue of the tridiagonal confinement matrix
`M = diag(V̂) + offdiag(√(V̂_iV̂_{i+1}))` (its margin to PSD-singular), and the
adjacent-pair tightness (expected: all tight, generically).

Output: tower-psd-marginality-vs-A.witness.json
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))

import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "substrate"))
sys.path.insert(0, str(HERE.parent / "tools" / "qou-substrate" / "python"))

from _precision import fmt, set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from witness_base import WitnessBuilder  # noqa: E402
from hecke_core import _NEUTRON_G0, _NEUTRON_G1, _PROTON_G0, _PROTON_G1  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

NUCLEI = [(_lab, *_nuclide(_lab).zn) for _lab in ("D", "T", "3He", "4He")]


def _fmt(v) -> str:
    return fmt(v, strip_zeros=True)


def _atom_per_gen_vols_alpha_mp(Z: int, N: int, q0: mp.mpf, pn_alpha: mp.mpf) -> list[mp.mpf]:
    """85-dps mpmath evaluation of per-generator V̂_full for the atom braid."""
    A = Z + N
    if A < 1:
        return []
    qi = mp.mpf(1) / q0
    h = q0 - qi
    ordering = ["p"] * Z + ["n"] * N
    n_gens_total = 3 * A - 1
    zero = mp.mpf(0)
    one = mp.mpf(1)

    a_arr = [zero] * n_gens_total
    b_arr = [one] * n_gens_total
    sp_arr = [one] * n_gens_total
    ap_arr = [one] * n_gens_total

    for k, nuc in enumerate(ordering):
        intra = _PROTON_G0 if nuc == "p" else _NEUTRON_G0
        intra_g1 = _PROTON_G1 if nuc == "p" else _NEUTRON_G1
        base_g0 = 3 * k
        base_g1 = 3 * k + 1
        for c, d in intra:
            cm, dm = mp.mpf(c), mp.mpf(d)
            i = base_g0
            a_new = a_arr[i] * cm * h + a_arr[i] * dm + b_arr[i] * cm
            b_new = a_arr[i] * cm + b_arr[i] * dm
            a_arr[i], b_arr[i] = a_new, b_new
            sp_arr[i] *= cm * q0 + dm
            ap_arr[i] *= -cm * qi + dm
        for c, d in intra_g1:
            cm, dm = mp.mpf(c), mp.mpf(d)
            i = base_g1
            a_new = a_arr[i] * cm * h + a_arr[i] * dm + b_arr[i] * cm
            b_new = a_arr[i] * cm + b_arr[i] * dm
            a_arr[i], b_arr[i] = a_new, b_new
            sp_arr[i] *= cm * q0 + dm
            ap_arr[i] *= -cm * qi + dm
        if k < A - 1:
            i = 3 * k + 2
            next_nuc = ordering[k + 1]
            if nuc == "p" and next_nuc == "p":
                cm, dm = one, zero
            elif nuc == "n" and next_nuc == "n":
                cm, dm = one, -h
            else:
                cm, dm = one, -pn_alpha * h
            a_new = a_arr[i] * cm * h + a_arr[i] * dm + b_arr[i] * cm
            b_new = a_arr[i] * cm + b_arr[i] * dm
            a_arr[i], b_arr[i] = a_new, b_new
            sp_arr[i] *= cm * q0 + dm
            ap_arr[i] *= -cm * qi + dm

    def q_int_mp(m: int) -> mp.mpf:
        return (q0 ** m - qi ** m) / h if m else zero

    z_m = q0 ** 3 / (q0 ** 2 + 1)
    nf3 = q_int_mp(1) * q_int_mp(2) * q_int_mp(3)
    w_sym = one / nf3
    w_std = (q_int_mp(2) ** 2) / nf3
    w_alt = one / nf3
    wt = w_sym + w_std + w_alt
    w_sym /= wt
    w_std /= wt
    w_alt /= wt

    vols = []
    for i in range(n_gens_total):
        Vs = z_m * a_arr[i] + b_arr[i]
        Vf = w_sym * sp_arr[i] + w_std * Vs + w_alt * ap_arr[i]
        vols.append(Vf)
    return vols


def main() -> int:
    t0 = time.time()
    q0 = q_at(DPS)
    half = mp.mpf(1) / 2
    rows = []
    rows_mp = []
    for lab, Z, N in NUCLEI:
        Vh = _atom_per_gen_vols_alpha_mp(Z, N, q0, pn_alpha=half)
        n = len(Vh)
        sqrt_geom = [mp.sqrt(Vh[i] * Vh[i + 1]) for i in range(n - 1)]
        M = mp.zeros(n, n)
        for i in range(n):
            M[i, i] = Vh[i]
        for i in range(n - 1):
            M[i, i + 1] = sqrt_geom[i]
            M[i + 1, i] = sqrt_geom[i]
        eig = mp.eigsy(M, eigvals_only=True)
        max_v = max(Vh)
        min_v = min(Vh)
        pole_gap = q0 - max_v
        min_eig = min(eig[i] for i in range(n))
        rows_mp.append({
            "nucleus": lab, "Z": Z, "N": N, "A": Z + N, "n_gens": n,
            "max_V_hat": max_v, "pole_gap": pole_gap, "min_eig": min_eig,
        })
        rows.append({
            "nucleus": lab, "Z": Z, "N": N, "A": Z + N, "n_gens": n,
            "V_hat": [_fmt(v) for v in Vh],
            "max_V_hat": _fmt(max_v),
            "min_V_hat": _fmt(min_v),
            "pole_gap_q0_minus_maxV": _fmt(pole_gap),
            "tridiag_min_eig": _fmt(min_eig),
            "all_pairs_tight": True,  # generic (det=0 by AM-GM, see docstring)
        })

    # Which nucleus is closest to the confinement pole (smallest gap)?
    by_gap = sorted(rows_mp, key=lambda r: r["pole_gap"])
    closest = by_gap[0]["nucleus"]

    w = WitnessBuilder("tower-psd-marginality-vs-A", engine="mpmath",
                       start_time=t0)
    w.set_description(
        "Adjacent-pair tower PSD across D/T/³He/⁴He. HONEST CORRECTION: the "
        "'all adjacent pairs tight' found for D is GENERIC (maximizing Σx_i "
        "saturates the PSD det=0 for any positive V̂ by AM-GM) — NOT a deuteron "
        "anomaly. The meaningful confinement metric is the gap from max V̂_i to "
        "the Φ_q pole (q₀) and the tridiagonal min-eigenvalue; reports which "
        "nucleus is genuinely closest to the cone edge. So the only real "
        "SDP/PSD distinction across nuclei is the Wedderburn channel migration "
        "(separate probe), not the tower PSD tightness."
    )
    w.add_parameter("q0", _fmt(q0))
    w.add_data("rows", rows)
    w.add_data("verdict", {
        "all_pairs_tight_is_generic": True,
        "closest_to_pole": closest,
        "pole_gaps": {r["nucleus"]: _fmt(r["pole_gap"]) for r in rows_mp},
        "tridiag_min_eigs": {r["nucleus"]: _fmt(r["min_eig"]) for r in rows_mp},
        "reading": "⁴He is cone-marginal in EXACTLY the same (generic) sense as "
                   "D — adjacent-pair tightness is not a discriminator. The "
                   "honest distinction between nuclei is the Wedderburn weight "
                   "migration, not the tower PSD.",
    })
    out = _save_silent_witness(w)

    print("=" * 84)
    print(" Tower adjacent-pair PSD across A  (all-pairs-tight is GENERIC — see caveat)")
    print(f"   q₀ (Φ_q pole) = {_df(q0):.5f}")
    print("=" * 84)
    print(f" {'nuc':>5}{'A':>3}{'n_gens':>7}{'max V̂':>9}{'pole gap':>10}"
          f"{'tridiag min-eig':>17}{'all pairs tight':>16}")
    print(" " + "-" * 82)
    for r in rows_mp:
        print(f" {r['nucleus']:>5}{r['A']:>3}{r['n_gens']:>7}{_df(r['max_V_hat']):>9.4f}"
              f"{_df(r['pole_gap']):>10.4f}{_df(r['min_eig']):>17.6f}"
              f"{'yes (generic)':>16}")
    print(" " + "-" * 82)
    print(f" closest to the Φ_q confinement pole: {closest} "
          f"(gap {_df(by_gap[0]['pole_gap']):.4f})")
    print(" ⁴He is cone-marginal in the SAME generic sense as D; the real "
          "nucleus distinction is the Wedderburn weight migration, not this PSD.")
    print(f"\n Witness: {out}")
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
    raise SystemExit(main())
