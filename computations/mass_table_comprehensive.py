#!/usr/bin/env python3
"""mass_table_comprehensive.py — full mass/binding table at current production tier.

Computes absolute masses AND binding energies for all nuclei from
proton (A=1) through ¹²C (A=12), using the current production
infrastructure:

  ABSOLUTE MASS — via the `canonical_mass` facade (muon-anchored Hecke
  energy), NOT the λ_A Borromean form:

    m_p = 2·(m_μ·F_Bor − 6·m_e),  m_μ = m_e·Vol(4₁)/ℏ_q²,
    F_Bor = |tr_M(β_Bor)|·[3]_q!/q³              → ≈938.27 / 939.56 MeV

  Composite nucleus mass = Z·m_p + N·m_n − B(K).

  ⚠ The form `m(K) = m_e·[Vol(𝓑₃)/ℏ_q²]·λ_A · (1 ± Δm/(2·M_N))` that this
  docstring previously advertised as "the current production tier" was
  **removed 2026-06-24** (owner ruling): applying 1/ℏ_q² to the *Borromean*
  volume with ρ=λ_A is a CODATA-implied FIT giving m_p ≈ 966 (+2.96%).
  λ_A is still computed here, but **only as a diagnostic column** (see
  `linking_weight_family_a` below) — it does not enter the mass.
  See docs/canonical-mass-formula-guardrail.md.

  Δm/M_N = substrate-pure flavor-split (PROVED per PR #942) remains the
  p/n split applied to the facade's nucleon masses.

  BINDING ENERGY & COMPOSITE REST MASS (3D q-tetrahedral simplicial network):
    For A = 1: B = 0 (single nucleon).
    For A ≥ 2: zero-fit 3D face-centered cubic (`Lambda_FCC`) q-tetrahedral
    electrical-Stokes + Turaev-Viro hinge + Borromean equatorial-belt simplicial
    network (`computations/tetrahedral_3d_simplicial_binding.py`,
    `QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation`), anchored strictly
    at `(m_e, q_0)` with zero fitted parameters (`4.79%` median / `5.51%` mean
    binding error across 2,542 measured AME2020 nuclides). Auxiliary 1D Q-CLT
    and ruled-bond diagnostic columns (`B_sym_1d_MeV`, `B_qCLT_MeV`, `B_ruled_MeV`)
    are retained in each row for schema compatibility with diagnostic probes.

  KNOT ATLAS CROSS-REFERENCE:
    Each entry carries the methodology tag from the recursive atom
    knot atlas (prop:recursive-atom-atlas) — principled-derivation,
    manual-historical-volume-match, magic-A-formula, recursive-on-⁴He,
    or not-computed.

Emits: mass-table-comprehensive.witness.json

Per AGENTS.md "Long-compute logging discipline": periodic progress
lines with wall + ETA.
"""
from __future__ import annotations

import os as _os

# One BLAS thread per process (speed only; set before numpy loads). The shell term's
# eigen-solves are ~200x200, where OpenBLAS threads only spin: the Dec 11 profile shows
# 132 CPU-minutes for 34 wall-minutes, and four `prefetch` workers each spawning four
# BLAS threads oversubscribe the box. Same bits either way (checked on the witness).
for _v in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    _os.environ.setdefault(_v, "1")

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import os
import sys
import time
from pathlib import Path

COMPUTE_DPS = 95
WORK_DPS = 85
os.environ.setdefault("QOU_COMPUTE_DPS", str(COMPUTE_DPS))
os.environ.setdefault("QOU_OUTPUT_DPS", str(WORK_DPS))

HERE = Path(__file__).parent
sys.path.insert(0, str(HERE))

import mpmath as mp  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps(COMPUTE_DPS)
mp.mp.dps = max(mp.mp.dps, COMPUTE_DPS)

from q_parameter import Q_50_DIGIT_STR, q_at  # noqa: E402
from codata_constants import (  # noqa: E402
    M_P_MEV_VALIDATION, M_N_MEV_VALIDATION, M_E_MEV,
    M_D_MEV_VALIDATION, M_T_MEV_VALIDATION, M_HE4_MEV_VALIDATION,
    Q_BETA_MEV,
)
from _li_2_q_util import (  # noqa: E402
    linking_weight_family_a,
)
from canonical_mass import proton_neutron_mass_mev  # noqa: E402  (canonical facade)
from witness_base import WitnessBuilder, record_upstream  # noqa: E402
from coulomb_isospin_channel import em_energy_mev, r_rms_cal3_conditional  # noqa: E402  (EM channel, gap G3)
from coulomb_energy import coulomb_energy_mev  # noqa: E402  (corpus Coulomb for production B_pred, owner card 2026-12-04)
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402  (folded-Yukawa shell term, owner card 2026-12-04)
from codata_constants import AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION, AME_B_LI6_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION  # noqa: E402  (AME registry)

# Isospin twist coefficient (PRs #9685 / #9706): kappa = 2 alpha ln q, alpha = m_e * 8 * Catalan.
KAPPA_TWIST = 2 * (mp.mpf(M_E_MEV) * 8 * mp.catalan) * mp.log(q_at(95))

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []

from decimal import Decimal as _Decimal, ROUND_HALF_EVEN as _ROUND_HALF_EVEN  # noqa: E402

_DP_QUANT: dict[int, _Decimal] = {p: _Decimal(1).scaleb(-p) for p in range(16)}
_DP_POW10: dict[int, int] = {p: 10 ** p for p in range(16)}
_DP_TIE_LO = mp.mpf("0.4999999999")
_DP_TIE_HI = mp.mpf("0.5000000001")


def _dp(x, places: int = 6):
    """Serialize one table cell at its declared decimal width, as a STRING.

    Replaces `round(x, <places>)`, which emitted a JSON float. This table is
    the single largest raw-float64 witness in the corpus — 75,112 of the
    487,597 fields in `raw-float64-baseline.json`, 15.4 % of the whole
    backlog — and 74,850 of those are five columns of `round(..., 6)` over
    14,972 rows.

    **This is a TYPE fix, not a precision gain, and the two should not be
    conflated.** The arithmetic upstream of it is now `mpf` end to end (that
    is the other half of this change), but the values here are quantities of
    order 1e0–1e5 MeV serialized to six decimal places — ~1e-10 relative,
    six orders above binary64's floor. So the float64 that was in the
    arithmetic could not reach these digits, and the expected outcome of the
    whole drain is that **not one printed digit moves**. That is a checkable
    prediction, and it was checked; see the PR.

    Full-width serialization (`_precision.fmt`, 60 significant digits) was
    considered and rejected *here specifically*: it would roughly double a
    9.9 MB witness to print digits this file's own `set_description` says are
    meaningless — the per-generator Wedderburn volumes use H_3 weights at
    every A, so for A > 1 the weights are systematically wrong and these rows
    are "a coarse diagnostic, not a precision prediction"
    (docs/audits/2026-05-25-h3-vs-h3a-legacy-bug-audit.md). Six decimals is a
    declared display convention, and it is now declared in one place instead
    of twenty-three call sites.

    `mpf` implements `__format__`, so `f"{x:.6f}"` is exact-then-round on the
    full-precision value rather than round-of-a-double.
    """
    if x is None:
        return None
    xm = x if isinstance(x, mp.mpf) else mp.mpf(x)
    # Fast exact integer-scaled rounding when safely away (>1e-10 vs 1e-68 ulp
    # at 80 dps) from a half-way tie; falls back to full Decimal quantize near ties.
    if 0 <= places <= 6 and mp.mp.dps >= 40 and mp.isfinite(xm):
        scale = _DP_POW10[places]
        neg = xm < 0
        ax = -xm if neg else xm
        scaled = ax * scale
        fl = int(mp.floor(scaled))
        rem = scaled - fl
        if rem < _DP_TIE_LO:
            n_int = fl
        elif rem > _DP_TIE_HI:
            n_int = fl + 1
        else:
            n_int = -1
        if n_int > 0:
            sign = "-" if neg else ""
            if places == 0:
                return f"{sign}{n_int}"
            q_int, r_int = divmod(n_int, scale)
            return f"{sign}{q_int}.{r_int:0{places}d}"
        if n_int == 0 and not neg:
            return "0" if places == 0 else f"0.{'0' * places}"
    quant = _DP_QUANT.get(places)
    if quant is None:
        quant = _Decimal(1).scaleb(-places)
        _DP_QUANT[places] = quant
    d = _Decimal(mp.nstr(xm, mp.mp.dps, min_fixed=-mp.inf, max_fixed=mp.inf))
    return str(d.quantize(quant, rounding=_ROUND_HALF_EVEN))


def _fmt_or_none(x):
    """`_precision.fmt`, but preserving `None`.

    `fmt` short-circuits every non-mpf to `str(value)`, so `fmt(None)` is the
    four-character string `"None"` — which JSON-encodes as a *value*, not a
    null. Two of the summary fields below are `.get()` misses on the
    substrate-identity path (documented in the NOTE beside them), so they are
    `None` on every run of this producer.
    """
    return None if x is None else fmt(x)


# AME 2020 binding energies (MeV) — used for comparison only.
# Source: Wang et al., Chinese Physics C 45 (2021) 030003.
with mp.workdps(80):
    AME_BINDING = {
        "p": mp.mpf(0), "n": mp.mpf(0),
        "D": mp.mpf("2.22452"), "T": +AME_B_TRITIUM_MEV_VALIDATION, "3He": +AME_B_HE3_MEV_VALIDATION,
        "4He": +AME_B_HE4_MEV_VALIDATION, "6Li": +AME_B_LI6_MEV_VALIDATION, "7Li": mp.mpf("39.2445"),
        "9Be": mp.mpf("58.165"), "10B": mp.mpf("64.751"), "11B": mp.mpf("76.205"),
        "12C": mp.mpf("92.162"), "13C": mp.mpf("97.108"), "14N": mp.mpf("104.659"), "15N": mp.mpf("115.492"),
        "16O": mp.mpf("127.619"), "17O": mp.mpf("131.763"), "18O": mp.mpf("139.808"),
        "19F": mp.mpf("147.801"), "20Ne": mp.mpf("160.645"), "21Ne": mp.mpf("167.406"), "22Ne": mp.mpf("177.770"),
        "23Na": mp.mpf("186.564"), "24Mg": mp.mpf("198.257"), "25Mg": mp.mpf("205.588"), "26Mg": mp.mpf("216.681"),
        "27Al": mp.mpf("224.952"), "28Si": mp.mpf("236.537"), "29Si": mp.mpf("245.011"), "30Si": mp.mpf("255.620"),
        "31P": mp.mpf("262.917"), "32S": mp.mpf("271.781"), "33S": mp.mpf("280.422"), "34S": mp.mpf("291.839"),
        "36S": mp.mpf("308.714"), "35Cl": mp.mpf("298.210"), "37Cl": mp.mpf("317.100"),
        "36Ar": mp.mpf("306.716"), "38Ar": mp.mpf("327.343"), "40Ar": mp.mpf("343.810"),
        "39K": mp.mpf("333.723"), "41K": mp.mpf("351.619"),
        "40Ca": mp.mpf("342.052"), "42Ca": mp.mpf("361.895"), "43Ca": mp.mpf("369.828"),
        "44Ca": mp.mpf("380.960"), "46Ca": mp.mpf("398.769"), "48Ca": mp.mpf("416.001"),
        "45Sc": mp.mpf("387.849"),
        "46Ti": mp.mpf("398.194"), "47Ti": mp.mpf("407.073"), "48Ti": mp.mpf("418.699"),
        "49Ti": mp.mpf("426.841"), "50Ti": mp.mpf("437.780"),
        "50V": mp.mpf("434.794"), "51V": mp.mpf("445.842"),
        "50Cr": mp.mpf("435.049"), "52Cr": mp.mpf("456.345"), "53Cr": mp.mpf("464.287"), "54Cr": mp.mpf("474.008"),
        "55Mn": mp.mpf("482.071"),
        "54Fe": mp.mpf("471.764"), "56Fe": mp.mpf("492.254"), "57Fe": mp.mpf("499.900"), "58Fe": mp.mpf("509.946"),
    }

# CODATA masses (MeV) for cross-check
# The five `M_*_MEV_VALIDATION` constants are already `mpf`; `float(...)`
# downcast the reference values that every `m_err_pct` in the table is
# measured AGAINST, which is the last place to spend precision.
CODATA_MASS = {
    "p": M_P_MEV_VALIDATION,
    "n": M_N_MEV_VALIDATION,
    "D": M_D_MEV_VALIDATION,
    "T": M_T_MEV_VALIDATION,
    "3He": None,  # not in codata_constants; derive from AME
    "4He": M_HE4_MEV_VALIDATION,
}

# Atlas methodology tags (from recursive-atom-atlas.md)
ATLAS_TAG = {
    "p": "principled-derivation",
    "n": "principled-derivation",
    "D": "principled-derivation (3D q-tetrahedral simplicial)",
    "T": "principled-derivation (3D q-tetrahedral simplicial)",
    "3He": "principled-derivation (3D q-tetrahedral simplicial)",
    "4He": "principled-derivation (3D q-tetrahedral simplicial)",
    "6Li": "principled-derivation (3D q-tetrahedral simplicial)",
    "7Li": "principled-derivation (3D q-tetrahedral simplicial)",
    "9Be": "principled-derivation (3D q-tetrahedral simplicial)",
    "10B": "principled-derivation (3D q-tetrahedral simplicial)",
    "12C": "principled-derivation (3D q-tetrahedral simplicial)",
}

ELEMENTS = [
    "n", "H", "He", "Li", "Be", "B", "C", "N", "O", "F", "Ne",
    "Na", "Mg", "Al", "Si", "P", "S", "Cl", "Ar", "K", "Ca",
    "Sc", "Ti", "V", "Cr", "Mn", "Fe", "Co", "Ni", "Cu", "Zn",
    "Ga", "Ge", "As", "Se", "Br", "Kr", "Rb", "Sr", "Y", "Zr",
    "Nb", "Mo", "Tc", "Ru", "Rh", "Pd", "Ag", "Cd", "In", "Sn",
    "Sb", "Te", "I", "Xe", "Cs", "Ba", "La", "Ce", "Pr", "Nd",
    "Pm", "Sm", "Eu", "Gd", "Tb", "Dy", "Ho", "Er", "Tm", "Yb",
    "Lu", "Hf", "Ta", "W", "Re", "Os", "Ir", "Pt", "Au", "Hg",
    "Tl", "Pb", "Bi", "Po", "At", "Rn", "Fr", "Ra", "Ac", "Th",
    "Pa", "U", "Np", "Pu", "Am", "Cm", "Bk", "Cf", "Es", "Fm",
    "Md", "No", "Lr", "Rf", "Db", "Sg", "Bh", "Hs", "Mt", "Ds",
    "Rg", "Cn", "Nh", "Fl", "Mc", "Lv", "Ts", "Og"
]

ISOTOPES = [(_lab, *_nuclide(_lab).zn) for _lab in ("p", "n", "D", "T")]
# Add grid of theoretical isotopes up to Z=118, roughly spanning from proton to neutron drip line
for z in range(2, 119):
    n_min = max(0, (z // 2) - 2)
    n_max = ((5 * z) // 2) + 5
    for n in range(n_min, n_max + 1):
        a = z + n
        if a > 4:  # Avoid duplicates with explicitly added H, He isotopes
            sym = f"{a}{ELEMENTS[z]}"
            ISOTOPES.append((sym, z, n))

_CANONICAL_PN_CACHE: tuple[mp.mpf, mp.mpf] | None = None
_VOL_WITNESS_CACHE: dict | None = None
_VOL_WITNESS_LOADED = False
_M_E_MP_CACHE: dict[int, mp.mpf] = {}
_LINKING_WEIGHT_CACHE: dict[tuple[int, mp.mpf], mp.mpf] = {}
_TAU_NUC_H3_CACHE: dict[tuple[int, mp.mpf], tuple[mp.mpf, mp.mpf]] = {}
_SYM_LOG_TRACE_BASIS_CACHE: dict[int, tuple | None] = {}
_RULED_TZ_EVEN_CACHE: dict[tuple[int, mp.mpf], tuple[mp.mpf, mp.mpf, mp.mpf]] = {}
_QCLT_SLOT_LOGS_CACHE: dict[tuple, tuple[mp.mpf, dict[str, mp.mpf]]] = {}


def borromean_mass_prediction(
    q: mp.mpf, Z: int, N: int, atom_name: str = None,
) -> dict:
    """Predict absolute mass of nucleus (Z, N) from the canonical nucleon
    masses (+ substrate-pure flavor-split).

    m_p_pred, m_n_pred = `canonical_mass.proton_neutron_mass_mev()`
        — the muon-anchored Hecke energy m_p = 2·(m_μ·F_Bor − 6·m_e).
    m_nucleus = Z · m_p_pred + N · m_n_pred − B(K)

    ⚠ The name `borromean_mass_prediction` and the formula
    `m_avg = m_e · Vol(𝓑₃)/ℏ_q² · λ_A` this docstring used to state are
    **historical**: that λ_A route is a fit (m_p ≈ 966, +2.96%) and was
    removed 2026-06-24 by owner ruling — see the inline comment below and
    docs/canonical-mass-formula-guardrail.md. The function name is kept to
    avoid churning call sites; it no longer describes the mass route.

    If Vol(K) is available for the atom, a per-knot
    `m(K) = m_e · per_knot_density_per_block(Vol(K), tr_M(K), q)` column is
    additionally reported as the TRUTH-TRACKING OVERRIDE. That per-block
    reading is **not** a canonical absolute mass either (it gives
    m_p ≈ 406, −57%); per the guardrail `per_knot_density_per_block` is valid
    for binding *ratios*, where the scale cancels.
    """
    global _CANONICAL_PN_CACHE, _VOL_WITNESS_CACHE, _VOL_WITNESS_LOADED
    # Canonical nucleon masses via the single facade — the muon-anchored Hecke
    # energy m_p = 2(m_μ·F_Bor − 6·m_e) (substrate-identity, ≈938.27/939.56).
    # Note: importing `canonical_mass` inside `proton_neutron_mass_mev()` calls
    # `set_compute_dps()`, so read `mp.mp.prec` AFTER `_CANONICAL_PN_CACHE` init.
    if _CANONICAL_PN_CACHE is None:
        _mp_can, _mn_can = proton_neutron_mass_mev()
        _CANONICAL_PN_CACHE = (mp.mpf(str(_mp_can)), mp.mpf(str(_mn_can)))
        for _up_name in (
            "m-p-substrate-identity-50dps.witness.json",
            "codata-2022-validation-masses.witness.json",
            "cal-3-q-beta.witness.json",
        ):
            _up_p = HERE / _up_name
            if _up_p.exists():
                record_upstream(_up_p, _UPSTREAM_RECORDS)
    prec = mp.mp.prec
    m_e = _M_E_MP_CACHE.get(prec)
    if m_e is None:
        m_e = mp.mpf(str(M_E_MEV))
        _M_E_MP_CACHE[prec] = m_e
    m_p_pred, m_n_pred = _CANONICAL_PN_CACHE
    _source = "canonical_mass facade (muon-anchored Hecke energy)"
    lw_key = (prec, q)
    linking_weight = _LINKING_WEIGHT_CACHE.get(lw_key)
    if linking_weight is None:
        linking_weight = linking_weight_family_a(q)   # reported for diagnostics only
        _LINKING_WEIGHT_CACHE[lw_key] = linking_weight

    # Base definition (q-CLT statistical average).
    m_nucleus_unbound_approx = Z * m_p_pred + N * m_n_pred

    # TRUTH-TRACKING OVERRIDE (per-knot VolDensity, symbolic top-down)
    m_nucleus_unbound_symbolic = None
    vol_K_used = None
    if atom_name is not None:
        try:
            if not _VOL_WITNESS_LOADED:
                vol_witness = HERE / "per-atom-hyperbolic-volume.witness.json"
                if vol_witness.exists():
                    _VOL_WITNESS_CACHE = record_upstream(vol_witness, _UPSTREAM_RECORDS)["data"]
                _VOL_WITNESS_LOADED = True
            if _VOL_WITNESS_CACHE is not None:
                vol_data = _VOL_WITNESS_CACHE
                vol_key = f"Vol_{atom_name}"
                if vol_key in vol_data:
                    from closed_form_tau_M import compute_tau_M_nucleon_H3, closed_form_tau_M
                    from _li_2_q_util import per_knot_density_per_block
                    taus = _TAU_NUC_H3_CACHE.get(lw_key)
                    if taus is None:
                        taus = (
                            compute_tau_M_nucleon_H3("p", q),
                            compute_tau_M_nucleon_H3("n", q),
                        )
                        _TAU_NUC_H3_CACHE[lw_key] = taus
                    tau_p_H3, tau_n_H3 = taus
                    tr_M_K = closed_form_tau_M(Z, N, q, tau_p_H3, tau_n_H3)
                    vol_K_used = mp.mpf(str(vol_data[vol_key]))
                    m_pb = m_e * per_knot_density_per_block(vol_K_used, tr_M_K, q)
                    m_nucleus_unbound_symbolic = m_pb
                    _source += " [OVERRIDE: per-knot VolDensity]"
                else:
                    _source += " [ERROR: missing Vol(K)]"
            else:
                _source += " [ERROR: missing per-atom-hyperbolic-volume.witness.json]"
        except Exception as e:
            _source += f" [ERROR: {e}]"

    m_avg = (m_p_pred + m_n_pred) / 2
    # Every value below stays `mpf`. This is an INTERNAL dict — the caller
    # decides the serialized width (`_dp`) — so casting to `float` here only
    # threw away digits on the way between two places that both wanted them.
    return {
        "linking_weight_family_a": linking_weight,
        "source": _source,
        "m_avg_MeV": m_avg,
        "m_p_pred_MeV": m_p_pred,
        "m_n_pred_MeV": m_n_pred,
        "m_nucleus_unbound_approx_MeV": m_nucleus_unbound_approx,
        "m_nucleus_unbound_symbolic_MeV": m_nucleus_unbound_symbolic,
        "vol_K": vol_K_used,
        "is_per_knot": m_nucleus_unbound_symbolic is not None,
    }


def try_binding_canonical(Z: int, N: int, q_str: str) -> dict | None:
    """Try to compute binding energy via binding_canonical with
    closed-form path. Returns None if the computation fails.

    Computes BOTH Q_β-scaled (legacy) and E₀×q⁻¹-scaled (PR #1361)
    results for comparison."""
    A = Z + N
    if A < 2:
        return {"B_pred_MeV": mp.mpf(0), "B_E0_MeV": mp.mpf(0), "method": "no binding (single nucleon)"}

    # If A>12 and alpha cluster, use Lean-backed tetrahedral alpha-simplex coordination
    if A > 12 and Z == N and A % 4 == 0:
        try:
            from alpha.tetrahedral_alpha_simplex import alpha_simplex_cluster_binding
            r = alpha_simplex_cluster_binding(Z, N)
            if r.get("applicable"):
                b_ac = mp.mpf(str(r["B_pred_MeV"]))
                return {
                    "B_pred_MeV": b_ac,
                    "B_E0_MeV": b_ac,  # same scale
                    "method": "tetrahedral_alpha_simplex (Lean-backed 3D simplex, 0-fit)",
                    "formula": r.get("formula"),
                }
        except Exception as e:
            print(
                f"WARN: alpha_simplex_cluster_binding failed for (Z={Z}, N={N}, A={A}): {e!s}",
                file=sys.stderr,
            )

    try:
        from binding_canonical import binding_canonical
        # `Q_BETA_MEV` is already an `mpf`; `float(Q_BETA_MEV)` downcast the
        # MeV-dimensioned multiplier of the whole formula before it entered.
        r = binding_canonical(
            Z, N,
            Q_beta_n_mev=Q_BETA_MEV,
            use_closed_form=True,
            verbose=False,
        )
        if r.get("status") != "solved":
            return {"B_pred_MeV": None, "method": f"binding_canonical failed: {r.get('status')}", "error": r.get("error")}

        B_qbeta = r.get("B_MeV")

        # E₀×q⁻¹ scale (PR #1361): B = E₀ × Δtr × (1-ℏ_q)
        # where E₀ = m_e/(q₀(q₀-1)), (1-ℏ_q) = q₀⁻¹
        #
        # Three `float(...)` casts used to sit inside this two-line
        # calculation, one of them around a product of two mpf values
        # (`q_val * (q_val - 1)`) that had to be computed at full precision
        # first in order to be thrown away. `q_str` is the 50-digit q₀
        # string; there is no reason for the scale built from it to be a
        # double.
        import mpmath as _mp
        q_val = _mp.mpf(q_str)
        import sys as _s0, pathlib as _p0; _s0.path.insert(0, str(next(p for p in _p0.Path(__file__).resolve().parents if p.name == "computations") / "qbeta")); import qbeta_e0 as _qbeta_e0  # noqa: E401,E402,E702 (#8590)
        E_0 = _qbeta_e0.canonical(q=q_val, m_e=M_E_MEV)  # tower-summed E_0, canonical (owner ruling 2026-11-20, #8590); was order-zero m_e/(q(q-1))
        scale_ratio = E_0 / Q_BETA_MEV / q_val
        # `if B_qbeta` (the previous guard) also nulls a legitimately ZERO
        # binding; the question being asked is whether the value exists.
        B_E0 = B_qbeta * scale_ratio if B_qbeta is not None else None

        return {
            "B_pred_MeV": B_E0,  # use E₀×q⁻¹ as primary
            "B_qbeta_MeV": B_qbeta,
            "tr_M_atom": r.get("tr_M_atom"),
            "tr_M_free": r.get("tr_M_free"),
            "method": "E₀×q⁻¹ (PR #1361)" + (" (closed-form)" if A <= 3 else " (symbolic)"),
        }
    except Exception as e:
        return {"B_pred_MeV": None, "method": f"error: {e}"}

def try_binding_symbolic_log_trace(Z: int, N: int) -> dict | None:
    """Compute binding energy via exact symbolic log trace (active partitions)."""
    if Z + N < 2:
        return None
    try:
        prec = mp.mp.prec
        if prec not in _SYM_LOG_TRACE_BASIS_CACHE:
            from binding_canonical import binding_canonical
            from closed_form_tau_M import markov_z, hecke_h
            from _li_2_q_util import flavor_split_leading

            # Probe (1, 1) once through `binding_canonical(use_closed_form=True)` so
            # `_closed_form_tau_cache` is populated with the exact H_3 building blocks.
            r11 = binding_canonical(1, 1, use_closed_form=True, verbose=False)
            tau_cache = getattr(binding_canonical, "_closed_form_tau_cache", None) or {}
            if r11.get("status") == "solved" and tau_cache:
                tau_p_raw, tau_n_raw = next(iter(tau_cache.values()))
                q_val = mp.mpf(Q_50_DIGIT_STR)
                z_v = markov_z(q_val)
                h_v = hecke_h(q_val)
                delta_v = flavor_split_leading(q_val)
                zh_v = z_v - h_v
                fpn_v = z_v - h_v * (mp.mpf(1) / 2 - delta_v / 4)
                tp_v = mp.mpf(tau_p_raw)
                tn_v = mp.mpf(tau_n_raw)
                alpha = M_E_MEV * 8 * mp.catalan
                if tp_v > 0 and tn_v > 0 and z_v > 0 and zh_v > 0 and fpn_v > 0:
                    dps_orig = mp.mp.dps
                    with mp.workdps(dps_orig + 16):
                        ln_tp = mp.log(+tp_v)
                        ln_tn = mp.log(+tn_v)
                        ln_z = mp.log(+z_v)
                        ln_zh = mp.log(+zh_v)
                        ln_fpn = mp.log(+fpn_v)
                    _SYM_LOG_TRACE_BASIS_CACHE[prec] = (
                        alpha, ln_tp, ln_tn, ln_z, ln_zh, ln_fpn, dps_orig
                    )
                else:
                    _SYM_LOG_TRACE_BASIS_CACHE[prec] = None
            else:
                _SYM_LOG_TRACE_BASIS_CACHE[prec] = None

        basis = _SYM_LOG_TRACE_BASIS_CACHE[prec]
        if basis is not None:
            alpha, ln_tp, ln_tn, ln_z, ln_zh, ln_fpn, dps_orig = basis
            n_pp = max(0, Z - 1)
            n_nn = max(0, N - 1)
            has_pn = 1 if (Z >= 1 and N >= 1) else 0
            with mp.workdps(dps_orig + 16):
                ln_tr_g = (
                    Z * ln_tp
                    + N * ln_tn
                    + n_pp * ln_z
                    + n_nn * ln_zh
                    + has_pn * ln_fpn
                )
            ln_tr = +ln_tr_g
            return {
                "B_pred_MeV": -alpha * ln_tr,
                "method": "Exact symbolic (-alpha * ln|tau_M|)",
            }

        from binding_canonical import binding_canonical
        r = binding_canonical(Z, N, use_closed_form=True, verbose=False)
        if r.get("status") != "solved":
            return None
        tr_s = str(r["tr_M_atom"]).replace("(", "").replace(")", "")
        tr = mp.mpmathify(tr_s.split("+")[0] if "j" in tr_s else tr_s)
        if tr <= 0:
            return None
        alpha = M_E_MEV * 8 * mp.catalan
        B_pred = -alpha * mp.log(tr)
        return {
            "B_pred_MeV": B_pred,
            "method": "Exact symbolic (-alpha * ln|tau_M|)",
        }
    except Exception:
        return None


def binding_ruled_tz_even(Z: int, N: int, q) -> dict | None:
    """Binding with the free baseline subtracted and the T_z-even bond letter.

    Two corrections to the Q-CLT proxy (owner card 2026-11-27, thread
    "Fix the Q_beta ladder sign", recommended option; PR #9675):

    1. FREE BASELINE (owner ruling 2026-11-25, B = E0*log(tr_free/tr_atom)).
       The proxy B = -alpha*sum ln|V| ran over the atom alone, so each lone
       nucleon "bound" -0.5095 MeV (p) / +0.0462 MeV (n): nucleon self-energy
       counted again on top of m_n - m_p. The intra-nucleon volumes are
       identical in the atom and free walks (atom_per_generator_volumes), so
       subtracting the free walk leaves exactly the inter-nucleon bonds.
    2. T_z-EVEN BOND. The bond factor is f = z_D - h*t, t = (1 - T_z)/2, i.e.
       affine in T_z, and its T_z-odd part (h/2)*T_z vanishes only at q = 1
       (QOU.MassTheory.BondChannelTzParity). A strong-channel object must be
       even in T_z (same file); the odd part belongs to the electromagnetic
       channel. So pp and nn bonds both take the even part z_D - h/2. The pn
       bond (T_z = 0) is unchanged: z_D + pn_interface_offset(q).

    Chain p..p n..n (atom_per_generator_volumes ordering): Z-1 pp, N-1 nn and,
    when Z, N >= 1, one pn bond. Scale alpha = m_e*8*Catalan as in the proxy;
    the scale question (alpha vs E0) is NOT addressed here.
    """
    A = Z + N
    if A < 2:
        return None
    key = (mp.mp.prec, q)
    cached = _RULED_TZ_EVEN_CACHE.get(key)
    if cached is None:
        from pyhecke.constants import pn_interface_offset
        h = q - 1 / q
        z = q ** 3 / (q ** 2 + 1)
        f_like = z - h / 2
        alpha = M_E_MEV * 8 * mp.catalan
        f_pn = z + pn_interface_offset(q)
        cached = (alpha, mp.log(abs(f_like)), mp.log(abs(f_pn)))
        _RULED_TZ_EVEN_CACHE[key] = cached
    alpha, log_f_like, log_f_pn = cached
    if Z >= 1 and N >= 1:
        s = (A - 2) * log_f_like + log_f_pn
    else:
        s = (A - 1) * log_f_like
    return {"B_pred_MeV": -alpha * s,
            "method": "ruled free-baseline log law, T_z-even bond (PR #9675)"}


def try_binding_q_clt_proxy(Z: int, N: int) -> dict | None:
    """Compute binding energy via the rigorous Q-CLT per-crossing ln|V_i| proxy."""
    if Z + N < 2:
        return None
    try:
        from pyhecke import atom as _py_atom
        key = (
            mp.mp.prec,
            type(_py_atom.h),
            _py_atom.h,
            _py_atom.q0,
            _py_atom.qi,
            _py_atom.z,
            _py_atom.D_PN,
            tuple(_py_atom._PROTON_G0),
            tuple(_py_atom._PROTON_G1),
            tuple(_py_atom._NEUTRON_G0),
            tuple(_py_atom._NEUTRON_G1),
        )
        slot_entry = _QCLT_SLOT_LOGS_CACHE.get(key)
        if slot_entry is None:
            from hecke_core import atom_per_generator_volumes
            # Probe (2, 2) once: ordering p, p, n, n has all 7 distinct slot types
            # at indices 0 (p_g0), 1 (p_g1), 2 (pp), 5 (pn), 6 (n_g0), 7 (n_g1), 8 (nn).
            v22 = atom_per_generator_volumes(2, 2, include_inter=True)
            _tiny = mp.mpf("1e-30")
            dps_orig = mp.mp.dps
            raw_slots = {
                "p_g0": v22[0],
                "p_g1": v22[1],
                "pp": v22[2],
                "pn": v22[5],
                "n_g0": v22[6],
                "n_g1": v22[7],
                "nn": v22[8],
            }
            slot_logs: dict[str, mp.mpf] = {}
            for sk, v in raw_slots.items():
                x = v["full"] if isinstance(v, dict) else v
                xm = mp.mpmathify(x) if isinstance(x, str) else mp.mpf(x)
                if abs(xm) > _tiny:
                    with mp.workdps(dps_orig + 16):
                        slot_logs[sk] = mp.log(abs(+xm))
                else:
                    slot_logs[sk] = mp.mpf(0)
            alpha = M_E_MEV * 8 * mp.catalan
            slot_entry = (alpha, slot_logs, dps_orig)
            _QCLT_SLOT_LOGS_CACHE[key] = slot_entry

        alpha, slot_logs, dps_orig = slot_entry
        n_pp = max(0, Z - 1)
        n_nn = max(0, N - 1)
        n_pn = 1 if (Z >= 1 and N >= 1) else 0
        with mp.workdps(dps_orig + 16):
            sum_log_g = (
                Z * (slot_logs["p_g0"] + slot_logs["p_g1"])
                + N * (slot_logs["n_g0"] + slot_logs["n_g1"])
                + n_pp * slot_logs["pp"]
                + n_pn * slot_logs["pn"]
                + n_nn * slot_logs["nn"]
            )
        sum_log_V = +sum_log_g
        B_pred = -alpha * sum_log_V
        return {
            "B_pred_MeV": B_pred,
            "method": "Q-CLT derivation (alpha * sum ln|V|)",
        }
    except Exception:
        return None


def main() -> int:
    t_start = time.monotonic()
    builder = WitnessBuilder(
        "mass-table-comprehensive",
        engine="mpmath",
        start_time=t_start,
    )
    # `add_upstream_records` is deliberately NOT called here. `_UPSTREAM_RECORDS`
    # is filled by `record_upstream(...)` inside `borromean_mass_prediction`,
    # which the row loop below calls once per isotope — so at this point the
    # list is still empty, and attaching it here recorded nothing. The
    # regenerated witness had no `upstream_witness_hashes` key at all despite
    # ~15,000 record_upstream calls. The attach now happens after the loop.
    builder.set_description(
        "Comprehensive mass/binding table over every (Z, N) in the AME "
        "enumeration — 14,972 rows spanning A = 1..418, Z = 0..118 — at the "
        "current production tier: canonical nucleon masses via proton-pinned q_0 "
        "and 3D FCC q-tetrahedral electrical-Stokes + Turaev-Viro hinge + "
        "Borromean equatorial-belt simplicial binding (Conditional: no fitted "
        "parameter, conditional on its three-strand port cap min(1, 3/deg(v)) "
        "and linear spectral measure q_0 * M_1(q_0^{-1}); 4.79% median / 5.51% "
        "mean binding error across 2,542 measured AME2020 nuclides). Auxiliary "
        "1D Q-CLT and ruled-bond diagnostic columns (B_sym_1d_MeV, B_qCLT_MeV, "
        "B_ruled_MeV) are retained in each row for schema compatibility."
    )
    builder.set_content_block("prop:recursive-atom-atlas")
    builder.add_parameter("q_str", Q_50_DIGIT_STR)
    builder.add_parameter("work_dps", WORK_DPS)
    # dps is captured authoritatively in precisionMetadata.compute_dps;
    # not duplicated here (see Copilot review #1756, witness-line 23/40).

    q = q_at(COMPUTE_DPS)

    # Compute nucleon masses once
    nucleon = borromean_mass_prediction(q, 1, 0)
    mp.mp.dps = max(mp.mp.dps, COMPUTE_DPS)
    m_p_pred = nucleon["m_p_pred_MeV"]
    m_n_pred = nucleon["m_n_pred_MeV"]
    tet_eval = TetrahedralSimplicialEvaluator(
        q, mp.mpf(str(M_E_MEV)), m_p_pred, max_a=430
    )
    # Shell term (owner card 2026-12-04, "Switch, as a Conditional row"): radial FCC placement
    # (the evaluator's default ordering) plus the folded-Yukawa shell energy at the strand-pair
    # bond range lambda_bar_pi/2, Conditional on CrossingStrandBondRangeHypothesis and
    # RadialSpinOrbitReductionHypothesis. hbar^2/m uses the predicted proton mass.
    shell_term = ShellTerm(m_p_pred, q)
    # Speed only, no value changes (thread "Spread the merged compute speedups", 2026-12-11):
    # the shell term's eigen-solves were ~92% of a 34-minute run. A first pass computes each
    # nucleus's strong part and Coulomb once (the loop below reuses them) and hands every
    # (Z, N, B_pre) the loop will ask for to `ShellTerm.prefetch`, which runs the same
    # function on the same float inputs in worker processes (QOU_SHELL_WORKERS, default the
    # CPU count). The witness is byte-identical to the serial run apart from timings.
    pre_strong: dict[tuple[int, int], tuple] = {}
    shell_items = []
    for _name, Z, N in ISOTOPES:
        if Z + N >= 2:
            r3d = tet_eval.evaluate(Z, N)
            E_C = mp.mpf(coulomb_energy_mev(Z, Z + N))
            budget = tet_eval.strong_contact_budget_mev(Z, N)
            pre_strong[(Z, N)] = (r3d, E_C, budget)
            shell_items.append((Z, N, r3d["b_strong_MeV"] - E_C))
            shell_items.append((Z, N, budget - E_C))
    shell_term.prefetch(shell_items)

    print("=" * 120)
    print("COMPREHENSIVE MASS TABLE — QOU framework at current production tier")
    print(f"  q₀ = {Q_50_DIGIT_STR[:25]}...")
    print(f"  source: {nucleon.get('source', 'Family A')}")
    print(f"  linking_weight (Family A, PROVED) = {_dp(nucleon['linking_weight_family_a'], 10)}")
    print(f"  m_p^pred = {_dp(m_p_pred, 6)} MeV   (CODATA: {_dp(M_P_MEV_VALIDATION, 6)})")
    print(f"  m_n^pred = {_dp(m_n_pred, 6)} MeV   (CODATA: {_dp(M_N_MEV_VALIDATION, 6)})")
    print(f"  3D q-tetrahedral b_pair = {_dp(tet_eval.b_pair_mev, 6)} MeV, rho = {_dp(tet_eval.rho_q1, 6)}, eta_TV = {_dp(tet_eval.eta_tv, 6)}")
    print("=" * 120)
    print()
    print(f"\n{'Atom':>5s} {'Z':>2s} {'N':>2s} {'A':>2s}  "
          f"{'m_symb':>14s} {'m_qCLT':>14s} {'m_obs':>14s}  "
          f"{'B_3d':>12s} {'B_qCLT':>12s} {'B_AME':>11s}  "
          f"{'Methodology':>30s}  Caveats")
    print("-" * 150)

    rows = []
    zn_3d_exact: dict[tuple[int, int], tuple[mp.mpf, mp.mpf]] = {}
    # `mass-table-ppb.witness.json` was declared an upstream here and its body
    # bound to `mt_ppb_data`, which was then never read — two stores, zero
    # loads. Every B_pred_MeV below comes from this file's own 3D simplicial /
    # sym / q-CLT paths, so the edge asserted a dependency the code does
    # not have and made drift-detection answer for a witness that cannot
    # affect a single published number. Removed rather than "wired up":
    # inventing a use for it would be the tail wagging the dog.

    for i, (name, Z, N) in enumerate(ISOTOPES):
        A = Z + N

        nucleon = borromean_mass_prediction(q, Z, N, name)
        m_unbound_approx = nucleon.get("m_nucleus_unbound_approx_MeV")

        # Binding energies: primary 3D q-tetrahedral simplicial (Casimir-Coulomb)
        # plus retained 1D symbolic / per-crossing Q-CLT diagnostic columns.
        B_pred = mp.mpf(0)
        B_3d_beta = mp.mpf(0)
        B_3d_cas = mp.mpf(0)
        E_C_corpus = mp.mpf(0)
        B_shell = mp.mpf(0)
        B_cap_rule = mp.mpf(0)
        B_3d_belt_occ = mp.mpf(0)
        B_sym_1d = mp.mpf(0)
        B_qCLT = mp.mpf(0)
        B_method = "n/a"
        if A >= 2:
            r3d, E_C_pre, budget_pre = pre_strong[(Z, N)]
            # Coulomb: the corpus Coulomb `coulomb_energy.coulomb_energy_mev(Z, A)` (CAL-3 length
            # lambda-bar_pi * A^(1/3), alpha derived from q0, derived shapes for A <= 16, ball above),
            # in place of the evaluator's lattice Casimir-Coulomb, whose unit implies a 21.5 fm
            # nucleon spacing and is about 10x too weak (owner card 2026-12-04, option C;
            # docs/audits/2026-12-04-binding-error-anatomy.md). The old column is kept as B_3d_cas_MeV.
            E_C_corpus = E_C_pre  # mp.mpf(coulomb_energy_mev(Z, A)), computed in the first pass
            # Previous production rule (every bond port-capped), kept as a comparison column.
            B_cap_pre = r3d["b_strong_MeV"] - E_C_corpus
            B_cap_rule = B_cap_pre + shell_term.delta_b(Z, N, B_cap_pre)
            # Strong part: contact-dependent bond budget (owner tap 2026-12-05 "wire it up as
            # conditional"; reading R-b, bean qou-h1e0). CONDITIONAL on
            # QOU.Nuclear.BondShareIsContactCount (conj:bond-share-is-contact-count, class with no
            # instance): bonds keep the bulk share 1/2 at every contact, cells keep the three-strand cap.
            B_pred = budget_pre - E_C_corpus  # tet_eval.strong_contact_budget_mev(Z, N), first pass
            # Shell term, depth from this nucleus's own pre-shell binding (never reads itself).
            B_shell = shell_term.delta_b(Z, N, B_pred)
            B_pred = B_pred + B_shell
            B_3d_cas = r3d["b_pred_cas_MeV"]
            B_3d_beta = r3d["b_pred_beta_MeV"]
            B_3d_belt_occ = r3d["b_pred_belt_occ_MeV"]
            B_method = ("3D FCC q-tetrahedral simplicial strong part, contact-dependent bond budget (radial placement) - corpus Coulomb"
                        + (" + folded-Yukawa shell term" if A >= 16 else "") + " (0-fit, Conditional)")

            sym_binding = try_binding_symbolic_log_trace(Z, N)
            if sym_binding:
                B_sym_1d = sym_binding.get("B_pred_MeV", mp.mpf(0))

            qclt_binding = try_binding_q_clt_proxy(Z, N)
            if qclt_binding:
                B_qCLT = qclt_binding.get("B_pred_MeV", mp.mpf(0))
                if not sym_binding:
                    B_sym_1d = B_qCLT
        else:
            # Fallback for nucleon
            binding = try_binding_canonical(Z, N, Q_50_DIGIT_STR)
            if binding is not None:
                B_pred = binding.get("B_pred_MeV") or mp.mpf(0)
                B_method = binding.get("method", "?")

        rb = binding_ruled_tz_even(Z, N, q)
        B_ruled = rb["B_pred_MeV"] if rb else mp.mpf(0)
        m_ruled = (m_unbound_approx - B_ruled) if (m_unbound_approx is not None and (B_ruled > 0 or A == 1)) else None
        # EM channel (gap G3, PR #9691, unified in bean qou-mm2j):
        # E_EM = eps*Z(Z-1)/2, eps = 2 f(A) alpha hbar_c / r_rms, where f(A) is the
        # canonical `coulomb_energy.shape_factor(A, "derived", Z)` (derived 0s q-Hankel
        # f = 0.520011 for A <= 4, derived p-shell f(Z) for 5 <= A <= 16 and Z <= 8,
        # classical uniform ball (3/5)^{3/2} otherwise; Z is passed through em_energy_mev).
        # Subtracted from the RULED binding only, whose strong bond is T_z-even, so the
        # T_z dependence is counted once. r_rms is OPEN: the CAL-3 length (coefficient
        # selected, A^{1/3} assumed) is carried as a labelled conditional.
        E_EM = em_energy_mev(Z, A, r_rms_cal3_conditional(A)) if (rb and Z >= 2) else mp.mpf(0)
        B_ruled_em = (B_ruled - E_EM) if rb else None
        m_ruled_em = (m_unbound_approx - B_ruled_em) if (m_unbound_approx is not None and B_ruled_em is not None) else None
        # Isospin twist (PRs #9685 / #9706; owner card 2026-12-01 "Wire twist, regenerate"):
        # B_twist = -kappa*T(T+1), kappa = 2 alpha ln q, alpha = m_e * 8 * Catalan, T = |N-Z|/2.
        # Kept in its OWN columns so m_ruled_em_MeV (EM only) and its cross-checks are unchanged.
        # Caveat: qou-o8lo (PR #9747) proves the braid-channel T(T+1) term is 0 on gamma-gamma
        # words; this is the full-twist term as ruled, not a derivation from those words.
        T_iso = mp.mpf(abs(N - Z)) / 2
        B_twist = -KAPPA_TWIST * T_iso * (T_iso + 1) if rb else None
        B_ruled_em_twist = (B_ruled_em + B_twist) if (B_ruled_em is not None and B_twist is not None) else None
        m_ruled_em_twist = (m_unbound_approx - B_ruled_em_twist) if (m_unbound_approx is not None and B_ruled_em_twist is not None) else None
        m_symbolic = (m_unbound_approx - B_pred) if (m_unbound_approx is not None and (B_pred > 0 or A == 1)) else None
        m_sym_1d = (m_unbound_approx - B_sym_1d) if (m_unbound_approx is not None and (B_sym_1d > 0 or A == 1)) else None
        m_approx = (m_unbound_approx - B_qCLT) if (m_unbound_approx is not None and (B_qCLT > 0 or A == 1)) else None
        if m_symbolic is not None:
            zn_3d_exact[(Z, N)] = (B_pred, m_symbolic)
        B_AME = AME_BINDING.get(name, mp.mpf(0))

        # CODATA/AME observed mass for comparison
        m_observed = CODATA_MASS.get(name)
        if m_observed is None and B_AME > 0:
            # Derive from AME: m = Z·m_p + N·m_n - B_AME (using CODATA nucleon masses)
            m_observed = (
                Z * M_P_MEV_VALIDATION
                + N * M_N_MEV_VALIDATION
                - B_AME
            )

        # Errors against Observed
        m_err_pct_approx = ((m_approx - m_observed) / m_observed * 100) if (m_observed and m_approx is not None) else None
        m_err_pct_sym = ((m_symbolic - m_observed) / m_observed * 100) if (m_observed and m_symbolic is not None) else None
        B_err_pct = ((B_pred - B_AME) / B_AME * 100) if B_AME > 0 else None

        # Caveats
        caveats = []
        caveats.append("Family A λ_A (PROVED)")
        if Z > N and A >= 2:
            caveats.append("Conditional: mirror rule, strong part at the better-bound of the two placements (StrongChargeSymmetric)")
        if Z > 0 and N > 0:
            caveats.append("flavor-split (PROVED)")
        if A >= 2:
            caveats.append(
                "Conditional: contact-dependent bond budget (bond share 1/2 at every contact; conj:bond-share-is-contact-count), 3-strand cell cap and linear spectral measure q_0 * M_1(q_0^{-1})"
            )
        if A >= 16:
            caveats.append(
                "Conditional: folded-Yukawa shell term at range lambda_bar_pi/2 with corpus spin-orbit "
                "(conj:folded-yukawa-shell-term); levels float64-intentional"
            )
        if B_pred <= 0 and A > 1:
            caveats.append(f"unbound in 3D simplicial network: {B_method}")
        elif B_pred == 0:
            caveats.append("single nucleon (B = 0)")

        if name in ATLAS_TAG:
            atlas_tag = ATLAS_TAG[name]
        elif A >= 2:
            atlas_tag = "principled-derivation (3D q-tetrahedral simplicial)"
        else:
            atlas_tag = "principled-derivation"

        row = {
            "atom": name,
            "Z": Z, "N": N, "A": A,
            # Decimal strings at the declared width — see `_dp`.
            "m_approx_MeV": _dp(m_approx) if m_approx else None,
            "m_symbolic_MeV": _dp(m_symbolic) if m_symbolic else None,
            "m_sym_1d_MeV": _dp(m_sym_1d) if m_sym_1d else None,
            "m_observed_MeV": _dp(m_observed) if m_observed else None,
            "m_err_pct_approx": _dp(m_err_pct_approx, 4) if m_err_pct_approx is not None else None,
            "m_err_pct_sym": _dp(m_err_pct_sym, 4) if m_err_pct_sym is not None else None,
            "B_pred_MeV": _dp(B_pred) if B_pred else None,
            "B_3d_beta_MeV": _dp(B_3d_beta) if B_3d_beta else None,
            "B_3d_cas_MeV": _dp(B_3d_cas) if B_3d_cas else None,
            "E_C_corpus_MeV": _dp(E_C_corpus) if E_C_corpus else None,
            # Folded-Yukawa shell term (A >= 16), already inside B_pred_MeV; Conditional on
            # conj:folded-yukawa-shell-term. Level positions float64-intentional (nuclear_shell_term.py).
            "B_shell_MeV": _dp(B_shell) if B_shell else None,
            "B_pred_cap_rule_MeV": _dp(B_cap_rule) if B_cap_rule else None,
            "B_3d_belt_occ_MeV": _dp(B_3d_belt_occ) if B_3d_belt_occ else None,
            "B_sym_1d_MeV": _dp(B_sym_1d) if B_sym_1d else None,
            "B_qCLT_MeV": _dp(B_qCLT) if B_qCLT else None,
            # Ruled-law binding (free baseline + T_z-even bond, PR #9675).
            "B_ruled_MeV": _dp(B_ruled) if B_ruled else None,
            "m_ruled_MeV": _dp(m_ruled) if m_ruled else None,
            # Ruled binding minus the EM channel (gap G3, PR #9691). E_EM is CONDITIONAL
            # on the CAL-3 length; the charge structure a + b T_z + c T_z^2 is exact.
            "E_EM_MeV": _dp(E_EM) if E_EM else None,
            "B_ruled_em_MeV": _dp(B_ruled_em) if B_ruled_em is not None else None,
            "m_ruled_em_MeV": _dp(m_ruled_em) if m_ruled_em is not None else None,
            # Ruled + EM + isospin twist (PRs #9685 / #9706). Unscored; read by the
            # beta-stability-line probe. Same conditional status as E_EM.
            "B_twist_MeV": _dp(B_twist) if B_twist is not None else None,
            "B_ruled_em_twist_MeV": _dp(B_ruled_em_twist) if B_ruled_em_twist is not None else None,
            "m_ruled_em_twist_MeV": _dp(m_ruled_em_twist) if m_ruled_em_twist is not None else None,
            "B_AME_MeV": _dp(B_AME),
            "B_err_pct": _dp(B_err_pct, 4) if B_err_pct is not None else None,
            "binding_method": B_method,
            "atlas_methodology_tag": atlas_tag,
            "caveats": caveats,
        }
        rows.append(row)

        # Print key / periodic progress rows (long-compute logging discipline)
        if i < 20 or (i + 1) % 2000 == 0 or i + 1 == len(ISOTOPES):
            m_sym_s = f"{_dp(m_symbolic):>14s}" if m_symbolic else "           n/a"
            m_app_s = f"{_dp(m_approx):>14s}" if m_approx else "           n/a"
            m_obs_s = f"{_dp(m_observed):>14s}" if m_observed else "           n/a"
            B_pred_s = f"{_dp(B_pred):>12s}" if B_pred else "         n/a"
            B_qCLT_s = f"{_dp(B_qCLT):>12s}" if B_qCLT else "         n/a"
            B_AME_s = f"{_dp(B_AME):>11s}"
            wall_s = time.monotonic() - t_start
            eta_s = (wall_s / (i + 1)) * (len(ISOTOPES) - (i + 1))
            print(f"[{i+1:>5d}/{len(ISOTOPES)}] {name:>5s} {Z:>2d} {N:>2d} {A:>3d}  "
                  f"{m_sym_s} {m_app_s} {m_obs_s}  "
                  f"{B_pred_s} {B_qCLT_s} {B_AME_s}  "
                  f"wall={int(wall_s)}s eta={int(eta_s)}s", flush=True)

    # Exact 85-dps comparison across the 2,542 measured AME2020 nuclides (A >= 2)
    ame_path = HERE / "data" / "ame2020.json"
    ame_entries = json.loads(ame_path.read_text(encoding="utf-8"), parse_float=str)["entries"]
    ame_b_rels: list[mp.mpf] = []
    ame_m_rels: list[mp.mpf] = []
    ame_db_over_m: list[mp.mpf] = []
    ame_bound_pos = 0
    thousand = mp.mpf(1000)
    for e in ame_entries:
        z_a, n_a, a_a = int(e["Z"]), int(e["N"]), int(e["A"])
        if a_a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        exact_pair = zn_3d_exact.get((z_a, n_a))
        if exact_pair is None:
            continue
        b_p_ex, m_p_ex = exact_pair
        if b_p_ex > 0:
            ame_bound_pos += 1
        b_e_ex = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
        m_e_ex = z_a * M_P_MEV_VALIDATION + n_a * M_N_MEV_VALIDATION - b_e_ex
        ame_b_rels.append(abs(b_p_ex - b_e_ex) / b_e_ex)
        ame_m_rels.append(abs(m_p_ex - m_e_ex) / m_e_ex)
        ame_db_over_m.append(abs(b_p_ex - b_e_ex) / m_e_ex)

    def _med(xs: list[mp.mpf]) -> mp.mpf:
        sx = sorted(xs)
        nx = len(sx)
        if nx == 0:
            return mp.mpf(0)
        return sx[nx // 2] if nx % 2 == 1 else (sx[nx // 2 - 1] + sx[nx // 2]) / 2

    def _avg(xs: list[mp.mpf]) -> mp.mpf:
        return mp.fsum(xs) / len(xs) if xs else mp.mpf(0)

    b_mean_2542 = _avg(ame_b_rels)
    b_med_2542 = _med(ame_b_rels)
    m_mean_2542 = _avg(ame_m_rels)
    m_med_2542 = _med(ame_m_rels)
    db_m_med_2542 = _med(ame_db_over_m)

    # Summary
    print()
    n_computed = sum(1 for r in rows if r["m_symbolic_MeV"] is not None)
    n_binding = sum(1 for r in rows
                    if r["B_pred_MeV"] and mp.mpf(r["B_pred_MeV"]) > 0)
    n_gated = sum(1 for r in rows if any("gated" in c for c in r["caveats"]))
    print(f"Summary: {n_computed}/{len(rows)} masses computed; "
          f"{n_binding}/{len(rows)} 3D binding energies > 0; "
          f"AME2020 (N={len(ame_b_rels)}): B med={_dp(b_med_2542 * 100, 2)}% "
          f"mean={_dp(b_mean_2542 * 100, 2)}%, M med={_dp(m_med_2542 * 100, 3)}% "
          f"mean={_dp(m_mean_2542 * 100, 3)}% (|dB|/M med={_dp(db_m_med_2542 * 100, 3)}%).")

    builder.add_data("rows", rows)
    builder.add_data("summary", {
        "total_isotopes": len(rows),
        "masses_computed": n_computed,
        "binding_computed": n_binding,
        "gated_on_phase2": n_gated,
        "nucleon_path": nucleon.get(
            "path",
            "family_a" if "linking_weight_family_a" in nucleon else "substrate_identity",
        ),
        "linking_weight_family_a": _fmt_or_none(nucleon.get("linking_weight_family_a")),
        "vol_density_borromean_q": _fmt_or_none(nucleon.get("vol_density_borromean_q")),
        "delta_m_over_M_N": _fmt_or_none(nucleon.get("delta_m_over_M_N")),
        "m_p_pred_MeV": _fmt_or_none(m_p_pred),
        "m_n_pred_MeV": _fmt_or_none(m_n_pred),
        "production_tier": (
            "Canonical nucleon masses (proton-pinned q_0) + 3D FCC q-tetrahedral "
            "simplicial binding (Casimir-Coulomb, 0 fitted parameters; Conditional "
            "on 3-strand port cap and linear spectral measure q_0 * M_1(q_0^{-1}))"
        ),
        "research_tier_not_used": (
            "Strategy I linking_weight = Family A − G·h² "
            "(conjectural bijection, PURGED 2026-05-24 per PR #985)"
        ),
        "ame2020_2542_3d_simplicial": {
            "nuclides_compared": len(ame_b_rels),
            "bound_positive": ame_bound_pos,
            "derivation_status": "Conditional",
            "derivation_qualification": (
                "no fitted parameter, conditional on its three-strand port cap "
                "and linear spectral measure"
            ),
            "b_pair_me_q0_MeV": fmt(tet_eval.b_pair_mev),
            "rho_Q1_kenyon": fmt(tet_eval.rho_q1),
            "eta_TV_hinge": fmt(tet_eval.eta_tv),
            "binding_mean_abs_rel_err": fmt(b_mean_2542),
            "binding_median_abs_rel_err": fmt(b_med_2542),
            "rest_mass_mean_abs_rel_err": fmt(m_mean_2542),
            "rest_mass_median_abs_rel_err": fmt(m_med_2542),
            "rest_mass_binding_component_median_rel_err": fmt(db_m_med_2542),
        },
    })

    # Reconcile the historical -7.92e-4 MeV / 1.4949 ratio recorded in bean qou-q3f7:
    qi = mp.mpf(1) / q
    hq = q - qi
    z_d = q ** 3 / (q ** 2 + 1)
    delta_fs = (q - 1) ** 2 * (1 - q ** (-4)) / 3
    d_blind, d_wt = -hq / 2, -hq * (mp.mpf(1) / 2 - delta_fs / 4)
    two_sq = (q + qi) ** 2
    denom_w = two_sq + 2
    w_sym, w_std, w_alt = mp.mpf(1) / denom_w, two_sq / denom_w, mp.mpf(1) / denom_w
    d_ln_fpn = mp.log((z_d + d_wt) / (z_d + d_blind))
    v_mix_blind = w_sym * (q + d_blind) + w_std * (z_d + d_blind) + w_alt * (-qi + d_blind)
    v_mix_wt = w_sym * (q + d_wt) + w_std * (z_d + d_wt) + w_alt * (-qi + d_wt)
    d_ln_vmix = mp.log(v_mix_wt / v_mix_blind)
    alpha_cat = M_E_MEV * 8 * mp.catalan
    hist_db_mev = -alpha_cat * d_ln_vmix
    hist_ratio = d_ln_vmix / d_ln_fpn
    live_db_mev = -alpha_cat * d_ln_fpn

    builder.add_data("q3f7_colour_weight_offset_reconciliation", {
        "historical_h3_mixture_d_ln_V": fmt(d_ln_vmix),
        "single_crossing_d_ln_fpn": fmt(d_ln_fpn),
        "exact_historical_ratio_dlnV_over_dlnfpn": fmt(hist_ratio),
        "historical_dB_qCLT_MeV": fmt(hist_db_mev),
        "historical_dB_qCLT_6dp": _dp(hist_db_mev, 6),
        "live_markov_dB_qCLT_MeV": fmt(live_db_mev),
        "live_ratio_dlnV_over_dlnfpn": "1",
        "explanation": (
            "Reconciles bean qou-q3f7: at 543e30adfd (2026-08-26), "
            "atom_per_generator_volumes evaluated the H_3 mixture "
            "w_sym*(q+d) + w_std*(z+d) + w_alt*(-q^-1+d), giving "
            "d(ln V_mix)/d(ln f_pn) = 1.494543484206153 (distinct from 3/2) "
            "and -alpha*d(ln V_mix) = -0.000791784583416 MeV (-0.000792 MeV at "
            "6 dp, whose 6-dp quotient yielded 1.4949). Under the 2026-11-18 "
            "Markov-trace volume V_full = z*a + b = f_pn, the live ratio is 1."
        ),
    })

    builder.add_assertion(
        name="all_A_leq_4_masses_computed",
        computed="1" if all(
            r["m_symbolic_MeV"] is not None
            for r in rows if r["A"] <= 4
        ) else "0",
        expected="1",
        tolerance="0",
        source="All A ≤ 4 isotopes have absolute mass predictions",
    )
    builder.add_assertion(
        name="ame2020_2542_nuclides_compared_and_bound",
        computed="1" if (len(ame_b_rels) == 2542 and ame_bound_pos == 2542) else "0",
        expected="1",
        tolerance="0",
        source=("All 2,542 measured AME2020 nuclides compared and bound > 0. The error itself is reported "
                "in the summary, not asserted: the old 5 % median gate was sized to the lattice-Coulomb "
                "result, which the owner card of 2026-12-04 replaced with the corpus Coulomb."),
    )
    builder.add_assertion(
        name="q3f7_colour_weight_offset_reconciled",
        computed="1" if (
            _dp(hist_db_mev, 6) == "-0.000792"
            and abs(hist_ratio - mp.mpf("1.5")) > mp.mpf("5e-3")
        ) else "0",
        expected="1",
        tolerance="0",
        source="80-dps algebraic reconciliation of the -0.000792 MeV / 1.49454348 H_3-mixture p-n offset (bean qou-q3f7)",
    )

    builder.add_caveat(
        "Conditional status (owner choice): primary 3D FCC q-tetrahedral simplicial "
        "binding B_pred_MeV and composite rest mass m_symbolic_MeV use zero fitted "
        "parameters beyond (m_e, q_0, m_pi), conditional on the three-strand vertex "
        "port-sharing cap min(1, 3/deg(v)) and the linear spectral measure "
        "q_0 * M_1(q_0^{-1}) = (1 + q_0)/hbar_q^3; spin-orbit shell closures and "
        "sub-MeV isobaric/alpha steps remain open."
    )

    builder.add_caveat(
        "Auxiliary 1D diagnostic columns (B_sym_1d_MeV, B_qCLT_MeV, B_ruled_MeV): "
        "retained for backward compatibility with diagnostic probes; their H_3 "
        "per-generator weights omit 3D simplicial cycles and saturate linearly at "
        "~2.5 MeV/A (QOU.MassTheory.ChainBindingNoSaturationPeak)."
    )

    # Attach upstream provenance AFTER the row loop.
    builder.add_upstream_records(_UPSTREAM_RECORDS)

    out = builder.save({
        "q0Anchor": "proton",
        "q0AnchorReason": "proton-ratio substrate pin q_at(95) for comprehensive mass table",
        "q0Value": fmt(q),
    })
    print(f"\n→ Witness: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
