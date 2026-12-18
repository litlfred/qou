# Preregistration: scale-free Hahn–Exton zero ratio vs the ρ radial ratio (option C)

Written 2026-12-13 ~17:45Z, before any code for this test exists or runs. Owner "A B C"
(2026-12-13 17:35Z), option C of the Λ/f_π options. Bean qou-jpyb. Context: CAL audit §12–12b.
The q-Bessel dilation leaves a free power of q₀ in any single scale, but a RATIO of two zeros of
one function is unchanged by any common rescaling, so it needs no free integer.

## Model (fixed now)

- Function: the Hahn–Exton q-Bessel function in the Koelink–Swarttouw normalisation,
  `J_ν(x; Q) = x^ν (Q^{ν+1}; Q)_∞/(Q; Q)_∞ · ₁φ₁(0; Q^{ν+1}; Q, Q x²)`.
  Positive zeros `0 < j₁ < j₂ < …` are real and simple for `ν > −1` (Koelink–Swarttouw 1994,
  Thm 3.4 and Lemma 3.3; library `arxiv-math-9703215v1`).
- Base: `Q = q₀⁻²`, where q₀ is the proton pin from `qou_substrate.constants.q_at`. This is the
  base of the corpus q-Hankel shells, the same choice as `qjacobi_hard_edge_sigma`.
- Order: `ν = 1/2` (an s-wave radial problem in three dimensions, `ν = ℓ + 1/2`, `ℓ = 0`).
- Reading (identification R): the radial-excitation masses of one meson family are proportional
  to the consecutive zeros, so `m₂/m₁ = j₂/j₁`. This is one identification, stated now. The
  same reading with ordinary Bessel zeros is the classical hard-wall (bag) null:
  `j_{1/2,2}/j_{1/2,1} = 2π/π = 2`.
- Family: the isovector vector ρ, the best-established radial pair: ρ(770) and ρ(1450).
  PDG 2024: m(ρ(770)) = 775.26 ± 0.23 MeV, m(ρ(1450)) = 1465 ± 25 MeV, so
  ratio `r_ρ = 1.890 ± 0.032`. Fixed now and used only to score.

## Checks

- **Z1 (primary):** `|j₂/j₁ − r_ρ| ≤ 2σ = 0.064`.
- **Z2 (beats the null):** `|j₂/j₁ − r_ρ| < |2 − r_ρ| = 0.110`.
- **Z3 (report):** `j₃/j₂` and the large-k ratio `j_{k+1}/j_k`, which tends to a power of `Q`
  (geometric zeros). The large-k ratios therefore carry no information beyond q₀. Only `j₂/j₁` is
  scored.
- **Z4 (report, not judged):** the same ratio at `ν = 3/2` and with base `Q = q₀⁻¹`. These are never
  chosen by their miss.

## Arithmetic

mpmath at 50 dps or more. Zeros are bracketed by sign changes on a fine grid in `x` and refined by
bisection to 1e-40. The series `₁φ₁` is summed until terms fall below 1e-60. No float64.

Nothing is tuned after the run. The test is scored once.

## Result (2026-12-13, scored once, appended after the run)

Producer `hahn_exton_zero_ratio_probe.py`, witness `hahn-exton-zero-ratio.witness.json`,
mpmath 120 dps (zeros stable to 2e-121 against a 180-dps rerun).

- `Q = q₀⁻² = 0.811653754…`, `ν = 1/2`: zeros 0.3190, 0.6352, 0.9455, 1.2466, 1.5346, 1.8053.
- **j₂/j₁ = 1.99104**, against r_ρ = 1.8897 ± 0.032: miss 0.1013 = 3.2σ.
- **Z1 FAILS** (allowed 0.064).
- **Z2 passes, but only just**: 0.1013 < 0.1103. The q-deformation moves the ratio from the
  Bessel value 2 to 1.991, which is 8% of the gap to ρ. This is not evidence for the reading.
- Z3: the ratios fall 1.991, 1.489, 1.318, 1.231, 1.176 toward `Q^{-1/2} = q₀ = 1.10998`,
  the geometric tail, as expected.
- Z4 (not judged): `ν = 3/2` gives 1.709. `Q = q₀⁻¹`, `ν = 1/2` gives 1.998.

Verdict: a scope-(a) negative. At this base, the Hahn–Exton zero ratio is the classical bag ratio
plus a 0.5% correction. It does not reproduce the ρ radial spacing.

Recomputed 2026-12-18 with certified exact arithmetic (owner, 2026-12-18: "Exact where possible,
hold rest"): the sign of ₁φ₁ at each rational point is proved by outward-rounded rational interval
sums with a geometric tail bound, and each zero is bisected on exact rationals to a certified
bracket of width ≤ 1e-40 (max 5.9e-41). Every printed zero, ratio, miss and check is unchanged.
The 180-dps rerun shift is replaced by the certified bracket width. The score is not re-run.
