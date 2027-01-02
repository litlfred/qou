#!/usr/bin/env python3
"""borromean_h9_magnitude_lift_probe.py — the DERIVE-OR-WALL for the A=3
Borromean 3-body MAGNITUDE.

The one honest gap #4360 left
-----------------------------
#4360 (`QOU.MassTheory.BorromeanThreeBodyCluster`, sorry-free) PROVED the
parameter-free Borromean/Brunnian 3-body cluster has the RIGHT SIGN:
`c₃^Borr = E₀·(1−τ_Borr) > 0`, supplying the μ₃ = +0.4708 > 0 the #4354
pairwise route provably CANNOT. But that was computed at the **bare H₃**
level: c₃^Borr ≈ +0.006 MeV — ~78× below +0.4708 and ~264× below ρ_F's
~1.5 MeV joint-trace scale. Only the SIGN was derived; the MAGNITUDE open.

The apples-to-apples test (this probe)
--------------------------------------
#4354's ρ_F pairwise cluster ⟨T,³He⟩ = −1.587 MeV was computed at the **H₉
joint-trace level** (`three_body_joint_trace_a3.py`): the perblock trace
`g(word) = Σ_{λ⊢9} y_λ·|χ_λ(word)|` over the 3-nucleon (9-strand) braid word,
scaled by E₀, with the connected cluster `c₃ = joint − pair_sum`. The bare-H₃
Borromean is NOT the same level — it is a single 3-strand trace with no y_λ
weighting and no nucleon dressing.

So: lift the Borromean 3-body cluster to the SAME H₉ perblock level ρ_F used,
0-fit, and ask — does the DERIVED H₉ Borromean magnitude land ~+0.4708 (or the
ρ_F ~1.5 MeV scale)?  This is the honest DERIVE-OR-WALL.

The faithful lift (0 free params, level FIXED)
----------------------------------------------
The Borromean rings are the closure of the 3-strand braid (σ₁σ₂⁻¹)³
(BORROMEAN_WORD = [1,-2,1,-2,1,-2], aj_borromean_colored_jones_tower.py). The
H₉ lift treats each of the 3 nucleons as a width-3 CABLE (fat strand) and
Borromean-links the three cables:

    inter_Borr = (Δ_A · Δ_B⁻¹)³,
      Δ_A = block-transposition of cables {0,1,2}↔{3,4,5}  (gens σ0..σ4),
      Δ_B = block-transposition of cables {3,4,5}↔{6,7,8}  (gens σ3..σ7).

Δ_{a=0,w=3} = (σ2σ1σ0)(σ3σ2σ1)(σ4σ3σ2)  (descending-run cabling word).
Every crossing is a Hecke element (c·σ_g + d·I): positive σ_g → (1,0,g),
inverse σ_g⁻¹ → (1,−h,g), h = q − q⁻¹.  NO tuned enhancement / level factor.

The level is FIXED — H₉, three nucleon cables, the SAME perblock normalization
(y_λ over partitions of 9) and the SAME E₀ ρ_F used. There is NO free parameter
to tune: the derived H₉ Borromean value either lands the target (DERIVATION) or
it does not (WALL). A level or cabling chosen to hit +0.4708 would be a FIT.

Discipline (STRICT anti-fit)
----------------------------
Everything is q₀ + the canonical Borromean braid only, 0 fit. μ₃ = +0.4708
enters ONLY as the target. NO level-lift/enhancement/normalization is tuned to
hit it. "No seventh fit-based ansatz" + PROBE-4 KL-prune stand. Nothing wired.
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(str(x)), 18))


import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import sys as _sys
from pathlib import Path as _Path
_COMP = _Path(__file__).resolve().parent.parent
for _d in ("hecke", "habiro", "substrate"):
    _p = str(_COMP / _d)
    if _p not in _sys.path:
        _sys.path.insert(0, _p)
_sys.path.insert(0, str(_COMP))
import _path_bridge  # noqa: E402, F401

import json  # noqa: E402
from datetime import datetime, timezone  # noqa: E402

import mpmath as mp  # noqa: E402
import pyhecke_native  # noqa: E402

from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402
from q_parameter import Q_MP as Q0  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

set_compute_dps(30)
HERE = _Path(__file__).resolve().parent
q0 = mp.mpf(str(Q0))
q0f = float(Q0)  # float64-ok: pyhecke_native FFI float64 argument
H = q0 - 1 / q0                       # Hecke h = q − q⁻¹
E0 = mp.mpf(str(M_E_MEV)) / (q0 * (q0 - 1))   # SAME E₀ ρ_F uses
_Y9 = {tuple(k) if isinstance(k, (list, tuple)) else k: mp.mpf(str(v))
       for k, v in y_lambda_at(9, q0).items()}


def _perblock(word):
    """The EXACT ρ_F perblock trace g(word) = Σ_{λ⊢9} y_λ·|χ_λ(word)|.

    Byte-identical machinery to three_body_joint_trace_a3._perblock:
    kernel gen index is 1-based (`int(g)+1`)."""
    factors = [(float(c), float(d), int(g) + 1) for (c, d, g) in word]  # float64-ok: pyhecke_native FFI float64 argument
    cp = pyhecke_native.chi_q_atomic_all_partitions(9, factors, q0f)
    return sum(_Y9[tuple(s)] * abs(mp.mpf(repr(chi)))
               for s, chi in cp if tuple(s) in _Y9)


# ── canonical width-3 cabled Borromean inter word (0 params) ──────────────────
def _block_transposition(a: int, w: int = 3):
    """Positive block-transposition swapping cables [a..a+w-1] and [a+w..a+2w-1].
    Descending-run cabling word (0-based σ gens): (σ_{a+w-1}..σ_a)(σ_{a+w}..σ_{a+1})...
    For a=0,w=3: (σ2σ1σ0)(σ3σ2σ1)(σ4σ3σ2)."""
    gens = []
    for r in range(w):
        for g in range(a + w - 1 + r, a - 1 + r, -1):
            gens.append(g)
    return gens


def _pos(g):
    return (1.0, 0.0, g)          # σ_g


def _neg(g):
    return (1.0, float(-H), g)    # σ_g⁻¹ = σ_g − h·I  (Hecke inverse)  # float64-ok: pyhecke_native FFI float64 argument


def borromean_inter_word(h=None):
    """inter_Borr = (Δ_A · Δ_B⁻¹)³ as (c,d,gen) triples.  h override for the
    h-order diagnostic (inverse crossing (1, −h, g))."""
    hh = H if h is None else h
    dA = _block_transposition(0)   # cables 0,1 : gens 0..4
    dB = _block_transposition(3)   # cables 1,2 : gens 3..7
    dB_inv = [g for g in reversed(dB)]
    word = []
    for _ in range(3):
        word += [(1.0, 0.0, g) for g in dA]
        word += [(1.0, float(-hh), g) for g in dB_inv]  # float64-ok: pyhecke_native FFI float64 argument
    return word


def _perblock_at(word, qv):
    """perblock at an arbitrary q value (for the h-order diagnostic)."""
    yv = {tuple(k) if isinstance(k, (list, tuple)) else k: mp.mpf(str(v))
          for k, v in y_lambda_at(9, qv).items()}
    factors = [(float(c), float(d), int(g) + 1) for (c, d, g) in word]  # float64-ok: pyhecke_native FFI float64 argument
    cp = pyhecke_native.chi_q_atomic_all_partitions(9, factors, float(qv))  # float64-ok: pyhecke_native FFI float64 argument
    return sum(yv[tuple(s)] * abs(mp.mpf(repr(chi)))
               for s, chi in cp if tuple(s) in yv)


def main() -> int:
    print("=" * 84)
    print("Borromean 3-body MAGNITUDE — H₉ joint-trace lift (apples-to-apples vs ρ_F)")
    print(f"  q₀={_df(q0):.8f}  h={_df(H):.6f}  E₀={_df(E0):.6f} MeV  (SAME E₀ as ρ_F)")
    print("=" * 84)

    inter = borromean_inter_word()
    print(f"\n  block-Borromean inter word: (Δ_A·Δ_B⁻¹)³ = {len(inter)} elementary crossings")

    MU3 = mp.mpf("0.4708")
    RHOF_SCALE = mp.mpf("1.587")   # |ρ_F ⟨T,³He⟩| cluster scale (MeV)

    # ── V1: bare 9-strand cabled Borromean (no nucleon dressing) ──────────────
    g0_bare = _perblock([])                       # 9-strand identity = 3-cable unlink
    gB_bare = _perblock(inter)                    # cabled Borromean
    c3_bare = E0 * (g0_bare - gB_bare)
    print("\n(V1) BARE 9-strand cabled Borromean  c₃ = E₀·(g_unlink − g_Borr)")
    print(f"  g_unlink = {mp.nstr(g0_bare,10)}   g_Borr = {mp.nstr(gB_bare,10)}")
    print(f"  1 − g_Borr/g_unlink = {mp.nstr(1 - gB_bare/g0_bare, 8)}  (dimensionless deficit)")
    print(f"  c₃^Borr(H₉,bare) = {mp.nstr(c3_bare,8)} MeV   sign = {'+' if c3_bare > 0 else '-'}")

    # ── V2: atom-dressed (SAME intra chains as ρ_F), Borromean inter ──────────
    results = {}
    for name, (Z, N) in {"T": (1, 2), "3He": (2, 1)}.items():
        full = atom_braid_word_3A(Z, N, include_inter=True)
        intra = [x for x in full if x[2] % 3 != 2]        # SAME free/intra as ρ_F g0
        g0 = _perblock(intra)                             # nucleon-dressed 3-unlink
        gB = _perblock(intra + inter)                     # + block-Borromean linking
        c3 = E0 * (g0 - gB)
        results[name] = {
            "g0_intra": str(g0), "gB": str(gB),
            "deficit_dimensionless": str(1 - gB / g0),
            "c3_borromean_H9_MeV": str(c3), "sign": "+" if c3 > 0 else "-",
        }
        print(f"\n(V2/{name}) atom-dressed Borromean  c₃ = E₀·(g_intra − g_intra+Borr)")
        print(f"  g_intra = {mp.nstr(g0,10)}   g_intra+Borr = {mp.nstr(gB,10)}")
        print(f"  deficit = {mp.nstr(1 - gB/g0, 8)}   c₃ = {mp.nstr(c3,8)} MeV  "
              f"sign = {'+' if c3 > 0 else '-'}")

    c3_T = mp.mpf(results["T"]["c3_borromean_H9_MeV"])
    c3_He = mp.mpf(results["3He"]["c3_borromean_H9_MeV"])
    c3_mean = (c3_T + c3_He) / 2

    # ── magnitude vs target + free-parameter count ────────────────────────────
    print("\n" + "=" * 84)
    print("MAGNITUDE vs target  (0 free params — level FIXED at H₉, cabled Borromean)")
    print(f"  target μ₃                       = {mp.nstr(MU3,5)} (dimensionless, read as MeV)")
    print(f"  ρ_F pairwise scale |⟨T,³He⟩|    = {mp.nstr(RHOF_SCALE,5)} MeV")
    print(f"  DERIVED H₉ Borromean ⟨T,³He⟩ c₃ = {mp.nstr(c3_mean,5)} MeV   "
          f"sign = {'+' if c3_mean > 0 else '-'}")
    shortfall_mu3 = MU3 / c3_mean if c3_mean != 0 else mp.inf
    shortfall_rhoF = RHOF_SCALE / abs(c3_mean) if c3_mean != 0 else mp.inf
    print(f"  c₃(H₉,mean) / μ₃      = {mp.nstr(c3_mean/MU3,4)}   "
          f"(~{mp.nstr(shortfall_mu3,4)}× {'short of' if abs(shortfall_mu3)>1 else 'past'} +0.4708)")
    print(f"  c₃(H₉,mean) / ρ_F     = {mp.nstr(c3_mean/RHOF_SCALE,4)}   "
          f"(~{mp.nstr(shortfall_rhoF,4)}× below ρ_F ~1.5 MeV)")
    print(f"  bare-H₃ #4360 was     ≈ +0.006 MeV (~78× short); H₉ lift factor "
          f"= {mp.nstr(c3_mean/mp.mpf('0.006'),4)}×")

    # ── MEASURED h-order of the cabled-Borromean deficit (honest diagnostic) ──
    #   Fit deficit(q) ≈ C·hⁿ across a q-grid to read the LEADING ORDER.
    #   The bare-H₃ (σ₁σ₂⁻¹)³ is O(h⁴); the cabled 54-crossing word need NOT be —
    #   this measures it rather than assuming it.
    print("\nMEASURED h-ORDER of the H₉ cabled-Borromean deficit (no assumption)")
    grid = ["1.02", "1.04", "1.08"]
    defs = []
    for qv in grid:
        qm = mp.mpf(qv)
        hv = qm - 1 / qm
        w = borromean_inter_word(h=hv)
        d = 1 - _perblock_at(w, qm) / _perblock_at([], qm)
        defs.append((hv, d))
        print(f"    q={qv}  h={mp.nstr(hv,5):>9s}  deficit={mp.nstr(d,6):>12s}")
    # log-log slope between first and last grid point = leading exponent
    (h1, d1), (h2, d2) = defs[0], defs[-1]
    n_order = mp.log(d2 / d1) / mp.log(h2 / h1)
    is_h4 = abs(n_order - 4) < mp.mpf("0.5")
    print(f"  fitted leading exponent n (deficit∝hⁿ) = {mp.nstr(n_order,4)}")
    print(f"  bare-H₃ (σ₁σ₂⁻¹)³ order = 4 (1−τ_Borr = h⁴(3+h²)/(h²+4)).")
    if is_h4:
        print("  → n≈4: O(h⁴) CONFIRMED. Cabling PRESERVES the Brunnian order-suppression")
        print("    (every 2-sub-link trivial kills O(h),O(h²),O(h³)). The H₉ lift is a")
        print("    DERIVED COEFFICIENT enhancement (3 width-3 cables), NOT an order change")
        print("    and NOT a fit. The residual to μ₃ is a COEFFICIENT question.")
    else:
        print("  → n≉4: cabling introduced lower-order content; exact magnitude depends on")
        print("    the (non-unique) cabling convention. Reported, not tuned.")

    # ── channel deficits (transparency: A-only / B-only cable moves) ──────────
    dA = _block_transposition(0)
    dB = _block_transposition(3)
    wA3 = [_pos(g) for g in dA] * 3               # (Δ_A)³ : cables 0,1 twist
    wB3 = [_neg(g) for g in reversed(dB)] * 3      # (Δ_B⁻¹)³ : cables 1,2 twist
    defA = 1 - _perblock([] ) if False else 1 - _perblock(wA3) / g0_bare
    defB = 1 - _perblock(wB3) / g0_bare
    print(f"\n  channel deficits (bare 9-strand):  (Δ_A)³={mp.nstr(defA,6)}  "
          f"(Δ_B⁻¹)³={mp.nstr(defB,6)}  full Borr={mp.nstr(1-gB_bare/g0_bare,6)}")

    # ── verdict ───────────────────────────────────────────────────────────────
    lands_mu3 = mp.mpf("0.42") < c3_mean < mp.mpf("0.52")   # clean landing on +0.4708 (±10%)
    near_mu3 = mp.mpf("0.20") < c3_mean < mp.mpf("0.80")    # right order of magnitude
    verdict = ("DERIVED MAGNITUDE (A=3 Δ_λ closure)" if lands_mu3
               else ("NEAR-MISS LEAD (0-fit, right order; magnitude not cleanly derived)"
                     if near_mu3 else
                     "WALL (derived H₉ magnitude ≠ target; magnitude source still open)"))
    print("\n" + "=" * 84)
    print(f"VERDICT: {verdict}")
    if near_mu3 and not lands_mu3:
        print("  The DERIVED, 0-fit H₉ cabled-Borromean cluster reproduces the μ₃>0 SIGN")
        print("  (#4360) at the SAME level + normalization as ρ_F, and lifts the magnitude")
        print(f"  from bare-H₃'s +0.006 MeV to {mp.nstr(c3_mean,4)} MeV — "
              f"{mp.nstr(c3_mean/MU3,3)}× of +0.4708")
        print(f"  (~{mp.nstr(shortfall_mu3,3)}× short), RIGHT ORDER OF MAGNITUDE, 0 fit. NOT a")
        print(f"  closure. Measured h-order n={mp.nstr(n_order,4)}; the lift is a coefficient")
        print("  enhancement, not an order change or fit. The residual to μ₃ is a coefficient question")
        print("  (cable width / tower height); closing it by a tuned choice to hit +0.4708")
        print("  would be a FIT and is DECLINED. Strong scope-(a) LEAD, not a derivation.")
    elif not near_mu3:
        print(f"  The DERIVED H₉ Borromean magnitude {mp.nstr(c3_mean,4)} MeV falls outside the")
        print("  preregistered window 0.20 < c₃ < 0.80 MeV — WALL. Magnitude source remains")
        print("  OPEN. 0 fit, μ₃ never inverted.")

    # Summary prose is built from the computed values, so it cannot go stale
    # when the canonical word or the Markov convention changes (bean qou-cds5:
    # the grouped-word, convention-C figures 0.297 MeV / 0.63x / 49x / 4.098 were
    # hard-coded here and outlived the move to the borromean word, convention D).
    s_c3 = mp.nstr(c3_mean, 4)
    s_ratio = mp.nstr(c3_mean / MU3, 3)
    s_short = mp.nstr(shortfall_mu3, 3)
    s_lift = mp.nstr(c3_mean / mp.mpf("0.006"), 3)
    s_n = mp.nstr(n_order, 4)
    order_txt = (f"the MEASURED h-order of the cabled trace is {s_n} => O(h^4) (cabling "
                 "preserves the Brunnian order-suppression), so the lift is a derived "
                 "coefficient enhancement, not an order change or fit"
                 if is_h4 else
                 f"the MEASURED h-order of the cabled trace is {s_n}, not 4: cabling "
                 "introduced lower-order content")
    if lands_mu3:
        verdict_txt = "magnitude lands on +0.4708 within 10%"
    elif near_mu3:
        verdict_txt = ("scope-(a) NEAR-MISS LEAD: right order of magnitude, 0 fit, "
                       "exact closure still open")
    else:
        verdict_txt = ("scope-(a) WALL under the preregistered window "
                       "0.20 < c3 < 0.80 MeV: the derived magnitude falls below it; "
                       "the magnitude source stays open")
    witness = {
        "schema": "witness/v1",
        "scriptFile": "computations/deltalambda/borromean_h9_magnitude_lift_probe.py",
        "computation": "borromean-h9-magnitude-lift",
        "description": (
            "DERIVE-OR-WALL for the A=3 Borromean 3-body MAGNITUDE. #4360 proved the "
            "Borromean cluster c3=E0*(1-tau_Borr)>0 supplies the mu3=+0.4708>0 SIGN but at "
            "bare H3 its magnitude is about +0.006 MeV. This probe LIFTS the Borromean "
            "cluster to the SAME H9 joint-trace level rho_F used (three_body_joint_trace_a3): "
            "the perblock trace g=sum_{lambda|-9} y_lambda|chi_lambda(word)| scaled by the SAME "
            "E0, with the cabled Borromean inter-block linking (Delta_A*Delta_B^-1)^3 (each "
            "nucleon a width-3 cable). Level FIXED (H9, 3 cables), 0 free params; no mu3 "
            "inversion, no tuned enhancement. "
            f"Result: the derived <T,3He> cluster mean is c3 = +{s_c3} MeV, {s_ratio} of mu3 "
            f"(about {s_short}x short), a {s_lift}x lift over bare H3; {order_txt}. "
            f"VERDICT: {verdict_txt}. Nothing wired."
        ),
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "parameters": {
            "free_parameters": 0,
            "q0": str(q0), "h": str(H), "E0_MeV": str(E0),
            "level": "H₉ perblock Σ_{λ⊢9} y_λ|χ_λ|, three width-3 nucleon cables",
            "inter_word": "(Δ_A·Δ_B⁻¹)³ cabled Borromean; Δ_{0,3}=(σ2σ1σ0)(σ3σ2σ1)(σ4σ3σ2)",
            "note": "μ₃=+0.4708 target only; SAME E₀ + y_λ normalization as ρ_F; 0 fit.",
        },
        "results": {
            "bare_9strand": {
                "g_unlink": str(g0_bare), "g_borromean": str(gB_bare),
                "deficit_dimensionless": str(1 - gB_bare / g0_bare),
                "c3_borromean_H9_bare_MeV": str(c3_bare),
                "sign": "+" if c3_bare > 0 else "-",
            },
            "atom_dressed": results,
            "atom_dressed_mean": {
                "c3_T_MeV": str(c3_T), "c3_3He_MeV": str(c3_He),
                "c3_mean_MeV": str(c3_mean), "sign": "+" if c3_mean > 0 else "-",
            },
            "magnitude_vs_target": {
                "mu3": str(MU3), "rhoF_scale_MeV": str(RHOF_SCALE),
                "c3_mean_over_mu3": str(c3_mean / MU3),
                "shortfall_factor_vs_mu3": str(shortfall_mu3),
                "shortfall_factor_vs_rhoF": str(shortfall_rhoF),
                "h9_lift_factor_vs_bareH3": str(c3_mean / mp.mpf("0.006")),
            },
            "h_order_diagnostic": {
                "grid_q": grid,
                "deficits": [str(d) for _, d in defs],
                "fitted_leading_exponent": str(n_order),
                "bare_h3_order": "4",
                "bare_h3_deficit_h4form": str(H**4 * (3 + H**2) / (H**2 + 4)),
                "channel_deficit_A3": str(defA),
                "channel_deficit_B3": str(defB),
                "measured_order_is_h4": bool(is_h4),
                "note": (f"bare-H3 (s1 s2^-1)^3 is O(h^4); {order_txt}. Channels: "
                         f"(Delta_A)^3={mp.nstr(defA,4)}, (Delta_B^-1)^3={mp.nstr(defB,4)}, "
                         f"Borromean combination={mp.nstr(1-gB_bare/g0_bare,4)}."),
            },
            "verdict": {
                "classification": verdict,
                "sign_derived": True,
                "magnitude_cleanly_derived": bool(lands_mu3),
                "right_order_of_magnitude": bool(near_mu3),
                "is_fit": False,
                "wired": False,
                "free_param_count": 0,
                "scope": (f"scope-(a) sign derived (#4360); magnitude: the 0-fit, level-fixed "
                          f"H9 cabled-Borromean cluster is {s_c3} MeV = {s_ratio} x mu3 "
                          f"(about {s_short}x short), with the SAME E0 + y_lambda "
                          f"normalization as rho_F. {verdict_txt}. Not a fit (nothing "
                          "tuned to mu3)."),
                "delta_lambda_status": "OPEN — A=3 magnitude order recovered 0-fit, not exactly "
                                       "derived; the exact closure stays open.",
                "anti_fit": "level fixed at H₉, 3 cables; 0 free params; μ₃ never inverted; "
                            "no enhancement/multiplicity tuned to hit +0.4708; nothing wired.",
            },
        },
        "scriptCommitSha": "uncommitted",
    }
    out = HERE / "borromean-h9-magnitude-lift.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. resolve and stamp the q0 anchor.
    import os as _os  # noqa: E402 -- provenance stamp
    from qou_substrate.witness import WitnessBuilder as _WB
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=None)
    atomic_write_json(out, witness, indent=2, ensure_ascii=True)
    print(f"\nwitness -> {out.relative_to(_COMP.parent)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
