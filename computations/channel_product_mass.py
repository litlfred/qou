#!/usr/bin/env python3
"""
Exact per-nucleon channel product mass formula.

Replaces the semi-empirical 7-term BW formula with the exact algebraic
computation based on the T_{2,3} eigendecomposition of H₃(q).

For each nucleus (Z, N), the binding energy is computed from the product
of per-nucleon Garside factors G_{n_m}(c) over all A nucleons, summed
over all 4 channel assignments (4 channels from T_{2,3} eigenstructure):

    B(Z,N) = -α · ln|Σ_{configs} Π_{m=1}^A G_{n_m}(c_m)|

The channel sum factors exactly as:

    Σ_configs Π G_{n_m}(c_m) = a^Z · b^N

where a = Σ_c G_P(c) = -h³/4 and b = Σ_c G_N(c) are the per-nucleon
channel sums (algebraic functions of q alone).

This gives the EXACT closed-form mass:

    M(Z,N) = Z·m_p + N·m_n + Z·m_e - α·(Z·ln|a| + N·ln|b|)

with α = m_e × 8G (Catalan binding scale) and:
    a = -(q - q⁻¹)³/4 = -HA³/4   (proton channel sum, regular trace)
    b = -3(q²-1)(q²+1)²/(4q³)  (neutron channel sum)

Zero fitted parameters. All quantities from q₀ alone.

Content block: `q-integer-mass-table` -- RETIRED, deleted in d47319404b;
record in docs/audits/2026-10-11-retired-label-records.md §B.

⚠ The witness field still carries the retired label verbatim
(`w.set_content_block(...)` below, with the `rem:`-prefixed label verbatim). NOT changed here:
that writes a committed witness, so correcting it is a witness regeneration,
not a docstring edit. Flagged rather than done.
Witness: channel-product-mass.witness.json

Usage:
    cd computations
    python3 channel_product_mass.py
"""

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from decimal import Decimal
import sys
from pathlib import Path
from mpmath import mp

sys.path.insert(0, str(Path(__file__).parent))
from q_parameter import Q_MP, Q_INV_MP, HA_MP, q_int, HBAR_Q, Q_ERR
from experimental_constants import M_E_MEV, M_P_MEV, M_N_MEV
from experimental_constants import m_n_derived_3input  # noqa: E402
from witness_base import WitnessBuilder
from _precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps()


def _d(x) -> Decimal:
    return Decimal(mp.nstr(x, 20))


def _serialise(obj):
    """Render the mpf working state to witness JSON at the LAST moment."""
    if isinstance(obj, dict):
        return {k: _serialise(v) for k, v in obj.items()}
    if isinstance(obj, list):
        return [_serialise(v) for v in obj]
    if isinstance(obj, mp.mpf):
        return fmt(obj)
    return obj

# ══════════════════════════════════════════════════════════════
# §1  PER-NUCLEON CHANNEL SUMS (exact algebraic)
# ══════════════════════════════════════════════════════════════

# `Q_MP` / `Q_INV_MP` / `HA_MP`, NOT the float `Q` / `Q_INV` / `HA`.
#
# The float versions were the root of this whole file: `a_proton = -HA/2` and
# `b_neutron = -3(q²-1)(q²+1)²/(4q³)` are the two channel sums the docstring
# calls "exact algebraic ... All quantities from q₀ alone", and both were being
# built from a 17-digit q. Measured: `HA` is 0.20906029879563937 against
# `HA_MP` 0.20906029879563931543084621312967494385975749526302 — they part at
# the 16th digit.
#
# `f64_into_mpmath_audit` caught this on the parameter I wrote as
# `mp.mpf(str(Q))`, which is the laundering form: it renders 17 good digits as
# a 60-digit decimal. Fixing only that line would have left the arithmetic
# above it on f64 and made the witness LOOK more precise than the computation.
q = Q_MP
qi = Q_INV_MP
HA = HA_MP
me = M_E_MEV

# Knot volumes from canonical knot_volumes module (mpmath 50dps).
# See PR #781 knot-vol propagation.
from knot_volumes import CATALAN_G, VOL_BORROMEAN  # noqa: E402
ALPHA = me * VOL_BORROMEAN  # binding scale ≈ 3.744 MeV

# Per-nucleon channel sums from the T_{2,3} eigendecomposition
# (proved in per-nucleon-channel-decomposition.md)
#
# Proton (uud): a = Σ_c G_P(c) = -HA³/4, the regular (dimension-weighted)
# trace, standard module counted twice (owner ruling 2026-12-15, #14936).
# The earlier -HA/2 was reproduced only by a mistyped proton.
a_proton = -HA**3 / 4

# Neutron (udd): b = Σ_c G_N(c) = -3(q²-1)(q²+1)²/(4q³)
# Also exact — verified algebraically.
b_neutron = -3 * (q**2 - 1) * (q**2 + 1)**2 / (4 * q**3)

print("=" * 90)
print("EXACT PER-NUCLEON CHANNEL PRODUCT MASS FORMULA")
print("=" * 90)
print()
print(f"  q₀ = {q:.15f}")
print(f"  α  = m_e × 8G = {ALPHA:.6f} MeV")
print()
print(f"  Proton channel sum:   a = -HA³/4 = {a_proton:.10f}")
print(f"  Neutron channel sum:  b = -3(q²-1)(q²+1)²/(4q³) = {b_neutron:.10f}")
print(f"  ln|a| = {_d(mp.log(abs(a_proton))):.10f}")
print(f"  ln|b| = {_d(mp.log(abs(b_neutron))):.10f}")
print(f"  Ratio b/a = {b_neutron/a_proton:.6f}")
print()


# ══════════════════════════════════════════════════════════════
# §2  EXACT MASS FORMULA
# ══════════════════════════════════════════════════════════════

def channel_product_mass(Z, N):
    """Exact atomic mass from per-nucleon channel product.

    M(Z,N) = Z·m_p + N·m_n + Z·m_e - α·(Z·ln|a| + N·ln|b|)

    where the channel product Σ_configs Π G = a^Z · b^N factors exactly.
    """
    A = Z + N
    if A < 1:
        return mp.mpf(0)

    M_free = Z * M_P_MEV + N * m_n_derived_3input + Z * me

    if A == 1:
        if Z == 1:  # hydrogen: single proton
            B = -ALPHA * mp.log(abs(a_proton))
        else:  # free neutron
            B = -ALPHA * mp.log(abs(b_neutron))
        return M_free - B

    # Exact channel product: Σ_configs Π G_{n_m}(c_m) = a^Z · b^N
    # Binding = -α · ln|a^Z · b^N| = -α · (Z·ln|a| + N·ln|b|)
    #
    # The three `float()` casts that stood on these lines took the LOGARITHM
    # down to f64 before it was multiplied by α, so the binding energy -- the
    # quantity this producer exists to predict -- was f64 from here on.
    ln_product = Z * mp.log(abs(a_proton)) + N * mp.log(abs(b_neutron))
    B = -ALPHA * ln_product

    return M_free - B


def observed_mass(Z, N, B_per_A):
    """Observed atomic mass from AME2020 B/A."""
    M_free = Z * M_P_MEV + N * m_n_derived_3input + Z * me
    return M_free - (Z + N) * B_per_A


# ══════════════════════════════════════════════════════════════
# §3  DATA
# ══════════════════════════════════════════════════════════════

ATOMS = [
    ("H",   1,   0,   1,  "0.0000"),
    ("He",  2,   2,   4,  "7.0739"),
    ("Li",  3,   4,   7,  "5.6063"),
    ("Be",  4,   5,   9,  "6.4628"),
    ("B",   5,   6,  11,  "6.9277"),
    ("C",   6,   6,  12,  "7.6801"),
    ("N",   7,   7,  14,  "7.4756"),
    ("O",   8,   8,  16,  "7.9762"),
    ("F",   9,  10,  19,  "7.7790"),
    ("Ne", 10,  10,  20,  "8.0325"),
    ("Na", 11,  12,  23,  "8.1115"),
    ("Mg", 12,  12,  24,  "8.2607"),
    ("Al", 13,  14,  27,  "8.3316"),
    ("Si", 14,  14,  28,  "8.4477"),
    ("P",  15,  16,  31,  "8.4812"),
    ("S",  16,  16,  32,  "8.4932"),
    ("Cl", 17,  18,  35,  "8.5204"),
    ("Ar", 18,  22,  40,  "8.5954"),
    ("K",  19,  20,  39,  "8.5570"),
    ("Ca", 20,  20,  40,  "8.5513"),
    ("Sc", 21,  24,  45,  "8.6190"),
    ("Ti", 22,  26,  48,  "8.7229"),
    ("V",  23,  28,  51,  "8.7420"),
    ("Cr", 24,  28,  52,  "8.7760"),
    ("Mn", 25,  30,  55,  "8.7649"),
    ("Fe", 26,  30,  56,  "8.7904"),
    ("Co", 27,  32,  59,  "8.7680"),
    ("Ni", 28,  30,  58,  "8.7322"),
    ("Cu", 29,  34,  63,  "8.7522"),
    ("Zn", 30,  34,  64,  "8.7356"),
    ("Sn", 50,  70, 120,  "8.5050"),
    ("Pb", 82, 126, 208,  "7.8675"),
    ("U",  92, 146, 238,  "7.5702"),
]


# ══════════════════════════════════════════════════════════════
# §4  COMPUTATION
# ══════════════════════════════════════════════════════════════

print(f"  {'Atom':>3} {'Z':>3} {'N':>3} {'A':>3}"
      f"  {'M_pred':>12} {'M_obs':>12} {'Error':>8}"
      f"  {'B_pred':>10} {'B_obs':>10}")
print("  " + "-" * 80)

results = []
stats_errors = []

for name, Z, N, A, BperA_str in ATOMS:
    # The AME B/A column now holds decimal STRINGS. `8.7904` as a Python literal
    # is the binary64 approximation of that decimal, not the decimal, and it is
    # the reference every `error_pct` in this table is measured against.
    BperA = mp.mpf(BperA_str)
    M_pred = channel_product_mass(Z, N)
    M_obs = observed_mass(Z, N, BperA)
    M_free = Z * M_P_MEV + N * m_n_derived_3input + Z * me
    B_pred = M_free - M_pred
    B_obs = A * BperA

    if M_obs > 0:
        pct = (M_pred - M_obs) / M_obs * 100
    else:
        pct = mp.mpf(0)

    print(f"  {name:>3} {Z:>3} {N:>3} {A:>3}"
          f"  {_d(M_pred):>12.3f} {_d(M_obs):>12.3f} {_d(pct):>+7.3f}%"
          f"  {_d(B_pred):>10.3f} {_d(B_obs):>10.3f}")

    # These were `round(x, 3)` / `round(x, 4)`, which is WORSE than the f64 the
    # rest of this drain is about: it does not merely truncate to ~16 digits, it
    # writes 3 decimal places into the record. `error_pct` at 4 decimals cannot
    # express a residual below 1e-4 %, and the whole point of the file is that
    # residual. Display rounding belongs in the `print` above, not in the
    # witness; values stay mpf and `_serialise` renders them.
    results.append({
        "atom": name, "Z": Z, "N": N, "A": A,
        "M_pred_MeV": M_pred,
        "M_obs_MeV": M_obs,
        "B_pred_MeV": B_pred,
        "B_obs_MeV": B_obs,
        "error_pct": pct,
    })
    if A > 1:
        stats_errors.append(abs(pct))

mae = (mp.fsum(stats_errors) / len(stats_errors)) if stats_errors else mp.mpf(0)
worst = max(stats_errors) if stats_errors else mp.mpf(0)

print()
print(f"  Mean absolute error: {_d(mae):.3f}% ({len(stats_errors)} atoms)")
print(f"  Worst prediction: {_d(worst):.3f}%")
print()

# ══════════════════════════════════════════════════════════════
# §5  COMPARISON: channel product vs 7-term BW
# ══════════════════════════════════════════════════════════════

print("=" * 90)
print("COMPARISON: Channel product vs 7-term BW")
print("=" * 90)
print()
print("The channel product gives B = -α·(Z·ln|a| + N·ln|b|).")
print("This is LINEAR in Z and N — no surface, Coulomb, asymmetry,")
print("pairing, exchange, or shell terms. All those effects are")
print("implicitly encoded in the two algebraic constants a, b.")
print()
print("However, the channel sum factorization a^Z · b^N assumes")
print("each nucleon contributes INDEPENDENTLY. In reality:")
print("  - Nucleon-nucleon correlations (surface, Coulomb)")
print("  - Shell closures (magic numbers)")
print("  - Pairing (even-even vs odd-odd)")
print("modify the per-nucleon factors.")
print()
print("The 7-term BW captures these corrections phenomenologically.")
print("The exact computation would use the FULL channel product")
print("(not the summed factorization) with inter-nucleon correlations.")
print()

# B/A analysis
print("Per-nucleon binding B/A from channel product:")
print(f"  B/A_proton  = -α·ln|a| = {_d(-ALPHA * mp.log(abs(a_proton))):.4f} MeV")
print(f"  B/A_neutron = -α·ln|b| = {_d(-ALPHA * mp.log(abs(b_neutron))):.4f} MeV")
print(f"  B/A(56,56)  = {_d(-ALPHA * (mp.log(abs(a_proton)) + mp.log(abs(b_neutron))) / 2):.4f} MeV")
print(f"  B/A observed (Fe-56): 8.7904 MeV")

# ══════════════════════════════════════════════════════════════
# §6  WITNESS
# ══════════════════════════════════════════════════════════════

w = WitnessBuilder("channel-product-mass", engine="python")
w.set_description(
    "Exact per-nucleon channel product mass formula. Uses the T_{2,3} "
    "eigendecomposition of H₃(q) to factor the nuclear Garside element "
    "as a product of per-nucleon channel sums: a = -HA³/4 (proton, regular trace), "
    "b = -3(q²-1)(q²+1)²/(4q³) (neutron). Mass = constituents "
    "- α·(Z·ln|a| + N·ln|b|) with α = m_e × 8G. Zero fitted parameters."
)
w.set_content_block("rem:q-integer-mass-table")

w.add_parameter("q₀", fmt(q))
w.add_parameter("α (MeV)", fmt(ALPHA))
w.add_parameter("a (proton sum)", fmt(a_proton))
w.add_parameter("b (neutron sum)", fmt(b_neutron))
w.add_parameter("ln|a|", fmt(mp.log(abs(a_proton))))
w.add_parameter("ln|b|", fmt(mp.log(abs(b_neutron))))

for r in results:
    if r["A"] < 2:
        continue
    w.add_assertion(
        f"{r['atom']}-{r['A']} mass",
        # Strings, per the convention `WitnessBuilder.add_assertion` documents
        # (qou-t0rf); `passed` coerces with `float()` either way.
        computed=fmt(r["M_pred_MeV"]),
        expected=fmt(r["M_obs_MeV"]),
        tolerance=fmt(r["M_obs_MeV"] * mp.mpf("0.02")),  # 2% — first-principles calc
        unit="MeV",
        source="AME2020 + CODATA 2022",
    )

w.add_data("results", _serialise(results))
w.add_data("statistics", {
    "MAE_pct": fmt(mae),
    "worst_pct": fmt(worst),
    "n_atoms": len(stats_errors),
})
w.add_data("channel_sums", {
    "a_proton": fmt(a_proton),
    "b_neutron": fmt(b_neutron),
    "a_proton_formula": "-HA³/4 = -(q-q⁻¹)³/4",
    "b_neutron_formula": "-3(q²-1)(q²+1)²/(4q³)",
})

w.add_caveat(
    "The channel sum factorization a^Z · b^N assumes independent nucleon "
    "contributions. This misses inter-nucleon correlations (surface, "
    "Coulomb, pairing, shell effects). The 7-term BW formula captures "
    "these corrections. A full computation would use the per-generator "
    "vertex volumes with inter-nucleon crossing matrices, not the "
    "summed factorization."
)

witness_path = w.save()
print(f"\n  Witness: {witness_path}")
