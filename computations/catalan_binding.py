#!/usr/bin/env python3
"""
Catalan-G binding probe — literal paper formula.

Tests the binding formula from prop:binding-scale-catalan +
thm:wedderburn-mass-formula (paper, verbatim):

    α = m_e · 8G                            ≈ 3.7445 MeV
    M(Z, N) = Z·m_p + N·m_n + Z·m_e + α · Σ_i ln|V̂_i^{full}|
    B(Z, N) = -α · Σ_i ln|V̂_i^{full}|    (for bound atom, Φ < 0)

where V̂_i^{full} is the Plancherel-weighted Wedderburn combination
at generator i:

    V̂_i^{full} = w_sym · V̂_i^{sym} + w_std · V̂_i^{std} + w_alt · V̂_i^{alt}

and G = Σ(-1)^k/(2k+1)² ≈ 0.91597 is Catalan's constant (geometric
invariant = Vol(𝓑_3)/8, the Borromean hyperbolic volume divided by
its two ideal octahedra).

Also tests the tower-binding variant (prop:tower-binding-energy):

    B = Σ_{λ ∈ {sym, std, alt}} w_λ · m_e · Σ_i ln|Φ_q(V̂_i^λ)|

(per-block Φ_q with log outside, summed over three Wedderburn channels).

Compares both formulas against AME on D, T, ³He, ⁴He.  No fitting; α
is fixed.  If either formula reproduces AME to <0.1%, the "density ×
hyperbolic volume" picture is validated at the atomic binding scale.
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

import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402 — raise dps before any mpmath value
set_compute_dps(85)
import sys
import json
from pathlib import Path
from mpmath import mp
from datetime import datetime, timezone

sys.path.insert(0, str(Path(__file__).parent))
from q_parameter import Q_MP as q0, Q_INV_MP as qi0
from hecke_core import atom_per_generator_volumes
from hecke_characters import dim_q, qfac
from codata_constants import (
    M_E_MEV as _M_E_MEV,
    M_P_MEV_VALIDATION as _M_P_MEV,
    M_N_MEV_VALIDATION as _M_N_MEV,
)
from codata_constants import AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION  # noqa: E402  (AME registry)

# Precision is raised BEFORE any constant below is built, so every value in
# this producer is an mpf at the repository compute precision. (It used to
# cast the CODATA inputs, q0, G and the Wedderburn weights to Python floats
# and clamp |V| at the float `q0 * 0.995`; all of that is gone.)
set_compute_dps(85)

HBAR_Q = (q0 - 1) / q0
HBAR_Q_SQ = HBAR_Q * HBAR_Q

# Catalan's constant G ≈ 0.91597 — Dirichlet L(2, χ_{-4}), exact at mp.dps.
CATALAN_G = mp.catalan
VOL_BORROMEAN = 8 * CATALAN_G    # 7.32772475...

# CODATA inputs — sourced from `codata_constants` (P31 audit: no
# hardcoded literals), carried as mpf.
M_E_MEV = mp.mpf(_M_E_MEV)
M_P_MEV = mp.mpf(_M_P_MEV)
M_N_MEV = mp.mpf(_M_N_MEV)

# Binding scale from paper
ALPHA_MEV = M_E_MEV * VOL_BORROMEAN  # = 3.74447... MeV

# q-Plancherel weights of the three H_3 blocks, w_λ = dim_q(λ)² / [3]_q!,
# at mp.dps (the hecke_core W_SYM/W_STD/W_ALT are float64).
_NF3 = qfac(3, q0)
w_sym = dim_q((3,), q0) ** 2 / _NF3
w_std = dim_q((2, 1), q0) ** 2 / _NF3
w_alt = dim_q((1, 1, 1), q0) ** 2 / _NF3
_W_TOT = w_sym + w_std + w_alt
w_sym, w_std, w_alt = w_sym / _W_TOT, w_std / _W_TOT, w_alt / _W_TOT


class PhiDivergent(ValueError):
    """Φ_q(z) has no value: z is a pole q0^k (k ≥ 1) of the product."""


def Phi_q(z_val, max_k=4000):
    """Φ_q(z) = ∏_{k≥1} (1 − q^{−k} z)^{−1} at mp.dps.

    Since q0 > 1, Σ_k q0^{−k}|z| converges for every z, so the product
    ∏_{k≥1}(1 − q0^{−k} z) converges for every z and its inverse is the
    meromorphic function on all of ℂ with simple poles at z = q0^k (k ≥ 1).
    Evaluating the product directly therefore IS the analytic continuation
    past |z| = q0 that `tower-binding-energy.md` states; only the power series
    in z stops at the first pole |z| = q0. Raises exactly at a pole. (The old
    float path clamped |z| to `q0 * 0.995`; a later version refused |z| ≥ q0.
    Both are gone.)
    """
    z_val = mp.mpf(z_val)
    qk = q0
    while qk <= abs(z_val):
        if z_val == qk:
            raise PhiDivergent(f"Phi_q: z = {mp.nstr(z_val, 12)} is a pole q0^k")
        qk *= q0
    product = mp.mpf(1)
    qi_pow = qi0
    tiny = mp.mpf(10) ** (-(mp.dps + 5))
    for _ in range(max_k):
        term = qi_pow * z_val
        product /= (1 - term)
        if abs(term) < tiny:
            return product
        qi_pow *= qi0
    raise ArithmeticError(f"Phi_q: product not converged in {max_k} factors")

def phi_atom_wedderburn(Z: int, N: int, include_inter: bool = True) -> mp.mpf:
    """Σ_i ln|V̂_i^{full}| for the atom's braid (paper: wedderburn formula).

    V̂_i^{full} = w_sym·V_i^sym + w_std·V_i^std + w_alt·V_i^alt, aggregated.
    ln|V̂| < 0 for small V̂ (bound state); ln|V̂| > 0 for large V̂.
    """
    vols = atom_per_generator_volumes(Z, N, include_inter=include_inter)
    total = mp.mpf(0)
    for v in vols:
        Vf = mp.mpf(v["full"])
        if Vf == 0:
            raise ZeroDivisionError(f"V_full = 0 for ({Z},{N}); ln|V| undefined")
        total += mp.log(abs(Vf))
    return total


def phi_atom_tower_per_block(Z: int, N: int,
                                include_inter: bool = True
                                ) -> dict:
    """Σ_λ w_λ · Σ_i ln|Φ_q(V̂_i^λ)| split per Wedderburn block."""
    vols = atom_per_generator_volumes(Z, N, include_inter=include_inter)

    def _log_phi(v):
        # ln|Φ_q|, as the formula is written: past the first pole q0 the
        # product can be negative (one negative factor per pole below |V|).
        return mp.log(abs(Phi_q(abs(mp.mpf(v)))))
    sym_sum = mp.fsum(_log_phi(v["sym"]) for v in vols)
    std_sum = mp.fsum(_log_phi(v["std"]) for v in vols)
    alt_sum = mp.fsum(_log_phi(v["alt"]) for v in vols)
    return {
        "sym": w_sym * sym_sum,
        "std": w_std * std_sum,
        "alt": w_alt * alt_sum,
        "total": w_sym * sym_sum + w_std * std_sum + w_alt * alt_sum,
    }


def _s(x, width: int, digits: int = 8) -> str:
    """Display-only rendering of an mpf (no float() round-trip)."""
    return mp.nstr(x, digits).rjust(width)


_FAILURES: list = []


def _record_failure(formula: str, atom: str) -> None:
    """Keep the full traceback of a per-atom failure and print the first one.

    The loops used to print a 60-character `ERR` line and carry on, so a
    shared upstream failure (it was an `mpf.__format__` TypeError in every
    row) emptied every table while the run still wrote a witness.
    """
    import traceback
    tb = traceback.format_exc()
    if not _FAILURES:
        print(f"\n  FIRST FAILURE ({formula}, {atom}):\n{tb}")
    _FAILURES.append({"formula": formula, "atom": atom,
                      "error": tb.strip().splitlines()[-1]})
    print(f"  {atom:>6}: ERR {tb.strip().splitlines()[-1]}")


if __name__ == "__main__":
    import time
    start_time = time.monotonic()
    print("=" * 100)
    print("CATALAN-G BINDING PROBE — paper's ρ·Vol formula, no fitting")
    print("=" * 100)
    print(f"  Catalan G      = {mp.nstr(CATALAN_G, 16)}")
    print(f"  Vol(𝓑_3) = 8G = {mp.nstr(VOL_BORROMEAN, 11)}  (geometric invariant)")
    print(f"  m_e           = {mp.nstr(M_E_MEV, 12)} MeV  (density = lepton scale)")
    print(f"  α = m_e · 8G  = {mp.nstr(ALPHA_MEV, 7)} MeV  (binding scale)")
    print(f"  q₀, ℏ_q²      = {mp.nstr(q0, 5)}, {mp.nstr(HBAR_Q_SQ, 5)}")
    print("=" * 100)

    ATOMS = [
        ("D",    1, 1, "2.22452"),
        ("T",    1, 2, fmt_datum(AME_B_TRITIUM_MEV_VALIDATION, 8)),
        ("3He",  2, 1, fmt_datum(AME_B_HE3_MEV_VALIDATION, 9)),
        ("4He",  2, 2, fmt_datum(AME_B_HE4_MEV_VALIDATION, 9)),
        ("6Li",  3, 3, "32.0"),
        ("12C",  6, 6, "92.161728"),
    ]
    # NO-FLOAT64: the AME targets enter as decimal strings and are carried as
    # mpf for arithmetic while recording the exact datum string in the witness.
    ATOMS = [(nm, z, n, mp.mpf(b), b) for (nm, z, n, b) in ATOMS]

    # ── Formula 1: Wedderburn-aggregated log form ──────────
    print("\n" + "=" * 80)
    print("FORMULA 1: B = -α · Σ_i ln|V̂_i^full(atom)|")
    print("  (wedderburn-mass-formula; V̂_i^full = aggregated via w_λ)")
    print("=" * 80)
    print(f"  {'atom':>6} {'B_AME':>10} {'Φ_atom':>14} {'Φ_free':>14} "
          f"{'ΔΦ':>12} {'B_pred':>10} {'err_%':>10}")
    results_f1 = []
    for name, Z, N, B_AME, B_AME_str in ATOMS:
        try:
            phi_atom = phi_atom_wedderburn(Z, N, include_inter=True)
            phi_free = phi_atom_wedderburn(Z, N, include_inter=False)
            delta_phi = phi_atom - phi_free
            # B = -α · (ln difference).  Sign: bound atoms have smaller |V̂|
            # → ln|V̂| more negative → Φ_atom < Φ_free → ΔΦ < 0 → -α·ΔΦ > 0.
            B_pred = -ALPHA_MEV * delta_phi
            err = ((B_pred - B_AME) / B_AME * 100
                    if B_AME else mp.nan)
            print(f"  {name:>6} {_s(B_AME, 10)} {_s(phi_atom, 14)} "
                  f"{_s(phi_free, 14)} {_s(delta_phi, 12)} "
                  f"{_s(B_pred, 10)} {_s(err, 9, 5)}%")
            results_f1.append({"atom": name, "Z": Z, "N": N,
                                 "A": Z + N, "B_AME": B_AME_str,
                                 "phi_atom": phi_atom,
                                 "phi_free": phi_free,
                                 "delta_phi": delta_phi,
                                 "B_pred_MeV": B_pred,
                                 "err_pct": err})
        except Exception:
            _record_failure("formula_1", name)

    # ── Formula 2b: per-block Φ_q log on ATOM braid only (no free subtraction)
    print("\n" + "=" * 80)
    print("FORMULA 2b: B = Σ_λ w_λ · m_e · Σ_i ln|Φ_q(V̂_i^{atom,λ})|")
    print("  (tower-binding-energy as written; atom-only, no free subtraction)")
    print("=" * 80)
    print(f"  {'atom':>6} {'B_AME':>10} {'sym':>12} {'std':>12} "
          f"{'alt':>12} {'total':>12} {'B_pred':>10} {'err_%':>10}")
    results_f2b = []
    for name, Z, N, B_AME, B_AME_str in ATOMS:
        try:
            pa = phi_atom_tower_per_block(Z, N, include_inter=True)
            B_pred = M_E_MEV * pa["total"]
            err = ((B_pred - B_AME) / B_AME * 100
                    if B_AME else mp.nan)
            print(f"  {name:>6} {_s(B_AME, 10)} "
                  f"{_s(pa['sym'], 12)} {_s(pa['std'], 12)} "
                  f"{_s(pa['alt'], 12)} {_s(pa['total'], 12)} "
                  f"{_s(B_pred, 10)} {_s(err, 9, 5)}%")
            results_f2b.append({"atom": name, "Z": Z, "N": N,
                                  "A": Z + N, "B_AME": B_AME_str,
                                  "phi_atom_total": pa["total"],
                                  "B_pred_MeV": B_pred,
                                  "err_pct": err})
        except PhiDivergent as e:
            # A mathematical outcome, not a code failure: the per-block
            # Φ_q form has no value on this atom. Recorded as such (the
            # old float clamp |V| -> 0.995·q0 printed a number here).
            print(f"  {name:>6}: undefined ({e})")
            results_f2b.append({"atom": name, "Z": Z, "N": N, "A": Z + N,
                                 "B_AME": B_AME_str, "B_pred_MeV": None,
                                 "err_pct": None, "status": "undefined",
                                 "reason": str(e)})
        except Exception:
            _record_failure("formula_2b", name)

    # ── Formula 2: per-block Φ_q log (tower-binding-energy) ─
    print("\n" + "=" * 80)
    print("FORMULA 2: B = Σ_λ w_λ · m_e · Σ_i [ln|Φ_q(V̂_i^λ)|_atom - ln|..|_free]")
    print("  (tower-binding-energy; per-Wedderburn-block Φ_q inside log)")
    print("=" * 80)
    print(f"  {'atom':>6} {'B_AME':>10} {'sym':>12} {'std':>12} "
          f"{'alt':>12} {'total':>12} {'B_pred':>10} {'err_%':>10}")
    results_f2 = []
    for name, Z, N, B_AME, B_AME_str in ATOMS:
        try:
            pa = phi_atom_tower_per_block(Z, N, include_inter=True)
            pf = phi_atom_tower_per_block(Z, N, include_inter=False)
            d = {k: pa[k] - pf[k] for k in pa}
            B_pred = M_E_MEV * d["total"]
            err = ((B_pred - B_AME) / B_AME * 100
                    if B_AME else mp.nan)
            print(f"  {name:>6} {_s(B_AME, 10)} "
                  f"{_s(d['sym'], 12)} {_s(d['std'], 12)} "
                  f"{_s(d['alt'], 12)} {_s(d['total'], 12)} "
                  f"{_s(B_pred, 10)} {_s(err, 9, 5)}%")
            results_f2.append({"atom": name, "Z": Z, "N": N,
                                 "A": Z + N, "B_AME": B_AME_str,
                                 "delta_block_sym": d["sym"],
                                 "delta_block_std": d["std"],
                                 "delta_block_alt": d["alt"],
                                 "delta_total": d["total"],
                                 "B_pred_MeV": B_pred,
                                 "err_pct": err})
        except PhiDivergent as e:
            # A mathematical outcome, not a code failure: the per-block
            # Φ_q form has no value on this atom. Recorded as such (the
            # old float clamp |V| -> 0.995·q0 printed a number here).
            print(f"  {name:>6}: undefined ({e})")
            results_f2.append({"atom": name, "Z": Z, "N": N, "A": Z + N,
                                 "B_AME": B_AME_str, "B_pred_MeV": None,
                                 "err_pct": None, "status": "undefined",
                                 "reason": str(e)})
        except Exception:
            _record_failure("formula_2", name)

    for label, res in (("formula_1", results_f1), ("formula_2b", results_f2b),
                       ("formula_2", results_f2)):
        if not res:
            raise SystemExit(
                f"catalan_binding: {label} produced no rows "
                f"({len(_FAILURES)} failures; first: "
                f"{_FAILURES[0] if _FAILURES else 'none'}). No witness written."
            )

    def _ser(obj):
        """mpf → decimal string via _precision.fmt; recurse into rows."""
        if isinstance(obj, mp.mpf):
            return fmt(obj)
        if isinstance(obj, dict):
            return {k: _ser(v) for k, v in obj.items()}
        if isinstance(obj, list):
            return [_ser(v) for v in obj]
        return obj

    witness = {
        "computation": "catalan-binding",
        "description": (
            "Paper's literal binding formula using Catalan's constant G "
            "(= Vol(𝓑_3)/8, Borromean hyperbolic volume invariant).  "
            "Two formulas tested: (1) Wedderburn-aggregated log form "
            "B = -α·ΣΔln|V̂^full| with α = m_e·8G ≈ 3.7445 MeV; (2) "
            "per-block Φ_q tower form B = m_e·Σ_λ w_λ·ΣΔln|Φ_q(V̂^λ)|.  "
            "Neither formula has any free parameters — α is fixed by "
            "Catalan's constant (no fitting).  Validates the 'density "
            "(m_e) × volume (8G)' interpretation if numerically accurate."
        ),
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "parameters": {
            "Catalan_G": fmt(CATALAN_G),
            "Vol_Borromean": fmt(VOL_BORROMEAN),
            "m_e_MeV": fmt_datum(M_E_MEV, 11),
            "m_p_MeV": fmt_datum(M_P_MEV, 11),
            "m_n_MeV": fmt_datum(M_N_MEV, 11),
            "alpha_MeV": fmt(ALPHA_MEV),
            "q0": fmt(q0), "hbar_q_sq": fmt(HBAR_Q_SQ),
            "w_sym": fmt(w_sym), "w_std": fmt(w_std), "w_alt": fmt(w_alt),
        },
        "formula_1_wedderburn_log": _ser(results_f1),
        "formula_2_tower_per_block": _ser(results_f2),
        "formula_2b_tower_atom_only": _ser(results_f2b),
        "failures": _FAILURES,
    }
    # Wrap legacy payload via WitnessBuilder.wrap_legacy for provenance
    sys.path.insert(0, str(Path(__file__).parent))
    from witness_base import WitnessBuilder  # noqa: E402
    (_save_silent_witness(WitnessBuilder
        .wrap_legacy("catalan-binding", witness,
                     script_path=__file__, engine="python",
                     start_time=start_time)))
    out = Path(__file__).parent / "catalan-binding.witness.json"
    print(f"\n  Witness: {out}")
