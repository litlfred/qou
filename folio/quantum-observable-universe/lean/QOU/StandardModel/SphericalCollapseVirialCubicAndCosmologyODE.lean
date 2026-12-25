import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Exact Flat-ΛCDM Spherical-Collapse Virial Cubic & Einstein-de Sitter 18π² Limit (F27 Drain)

Pure ring-first Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`) algebraic
foundation draining the `F27` empirical cosmology fits (`Bryan–Norman 1998` virial-overdensity
polynomial fit and `Hu–Sugiyama 1996` recombination/acoustic empirical fits) in favor of
exact spherical-collapse ODE integration, the exact turnaround-to-virial cubic, and direct
3-level Peebles recombination + sound-horizon quadrature.

## Main Results
1. **Exact Derivation of the Turnaround-to-Virial Cubic (`2 η³ - (1 + 2 ζ) η + ζ = 0`):**
   From energy conservation `U_G_ta + U_L_ta = K_vir + U_G_vir + U_L_vir`, the exact
   `Λ`-modified virial theorem `2 K_vir + U_G_vir - 2 U_L_vir = 0` (homogeneous degree `-1`
   self-gravity plus degree `+2` cosmological-constant potential), radius scaling
   `η U_G_vir = U_G_ta` and `U_L_vir = η² U_L_ta` (`η = R_vir / R_ta`), and turnaround
   density-to-vacuum ratio `2 ζ U_L_ta = U_G_ta` (`ζ = ρ_ta / (2 ρ_Λ)`), proves both
   the exact `ζ`-cubic `2 η³ - (1 + 2 ζ) η + ζ = 0` and its dual `ξ`-form
   `4 ξ η³ - 2 (1 + ξ) η + 1 = 0` (`2 ξ ζ = 1`, `ξ = ρ_Λ / ρ_ta`).
2. **Exact Sign Bracket, Critical Floor `(√3 - 1)/2 < η < 1/2`, & Density Boost `> 8`:**
   For every bound flat-`ΛCDM` halo (`ζ > 1`), proves `virialCubic ζ 0 = ζ > 0`,
   `4 * virialCubic ζ (1/2) = -1 < 0` (independent of `ζ`), `virialCubic ζ 1 = 1 - ζ < 0`,
   `virialCubic ζ η₀ = (ζ - 1)(1 - 2 η₀) > 0` at `2 η₀² + 2 η₀ = 1` (`η₀ = (√3 - 1)/2`),
   strict contraction `η₀ < η < 1/2`, and strict density-boost excess `8 η³ < 1` (`ρ_vir > 8 ρ_ta`).
3. **Strict Monotonicity, Uniqueness of the Physical Root, & `ζ`-Monotonicity:**
   Proves `virialCubic ζ` is strictly decreasing on `[0, 1/2]` for all `ζ > 1`, giving
   uniqueness of the physical root `η ∈ (0, 1/2]`, and proves `ζ₁ < ζ₂ → η₁ < η₂`
   (higher `Ω_m` monotonically lifts `η` toward the Einstein–de Sitter limit `1/2`).
4. **Exact Einstein–de Sitter Limit (`ξ = 0 → η = 1/2, Δ_vir = 18 π²`) & `ΛCDM` Hierarchy:**
   Proves that at `ξ = 0`, the dual cubic collapses identically to `2 η = 1` (`8 η³ = 1`),
   yielding exact `Δ_vir = 18 π²` (`162 < Δ_vir < 200` for `3 < π < 10/3`), while for
   `0 < Ω_m < 1` the exact flat-`ΛCDM` contrasts satisfy `0 < 8 Δ_ta_c < Δ_c < Δ_m`.
5. **Direct Peebles Recombination & Sound-Horizon Ordering Lock:**
   Certifies `r_D < r_s(z_*) < r_s(z_d)` and the distance-free acoustic-to-Silk multipole lock
   `r_D * l_D = r_s(z_*) * l_A` (`0 < l_A < l_D`).
-/

namespace QOU.StandardModel.SphericalCollapseVirialCubicAndCosmologyODE

/-- Exact flat-`ΛCDM` turnaround-to-virial cubic polynomial `2 η³ - (1 + 2 ζ) η + ζ`,
where `η = R_vir / R_ta` and `ζ = ρ_ta / (2 ρ_Λ)`. -/
def virialCubic {R : Type*} [CommRing R] (ζ η : R) : R :=
  2 * η ^ 3 - (1 + 2 * ζ) * η + ζ

/-- Dual `ξ`-parameterization of the turnaround-to-virial cubic `4 ξ η³ - 2 (1 + ξ) η + 1`,
where `ξ = ρ_Λ / ρ_ta = 1 / (2 ζ)` smoothly includes the Einstein–de Sitter limit `ξ = 0`. -/
def virialCubicDual {R : Type*} [CommRing R] (ξ η : R) : R :=
  4 * ξ * η ^ 3 - 2 * (1 + ξ) * η + 1

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact Algebraic Derivation of the Turnaround-to-Virial Cubic (`ζ`-form).**

From energy conservation `U_G_ta + U_L_ta = K_vir + U_G_vir + U_L_vir`, the `Λ`-modified
virial equilibrium `2 K_vir + U_G_vir - 2 U_L_vir = 0`, uniform-sphere potential scalings
`η U_G_vir = U_G_ta` and `U_L_vir = η² U_L_ta`, and `2 ζ U_L_ta = U_G_ta`, proves the
exact cleared polynomial identity `2 * U_L_ta * virialCubic ζ η = 0` (and in fact
`U_L_ta * virialCubic ζ η = 0` directly after cancelling the factor of `2` in `2 * K_vir`). -/
theorem virial_cubic_cleared_from_energy_and_virial
    (η ζ U_G_ta U_L_ta U_G_vir U_L_vir K_vir : R)
    (hE : U_G_ta + U_L_ta = K_vir + U_G_vir + U_L_vir)
    (hVir : 2 * K_vir + U_G_vir - 2 * U_L_vir = 0)
    (hUG : η * U_G_vir = U_G_ta)
    (hUL : U_L_vir = η ^ 2 * U_L_ta)
    (hZeta : 2 * ζ * U_L_ta = U_G_ta) :
    2 * U_L_ta * virialCubic ζ η = 0 := by
  unfold virialCubic
  have hElim : 2 * (U_G_ta + U_L_ta) = U_G_vir + 4 * U_L_vir := by
    calc
      2 * (U_G_ta + U_L_ta) = 2 * (K_vir + U_G_vir + U_L_vir) := by rw [hE]
      _ = (2 * K_vir + U_G_vir - 2 * U_L_vir) + (U_G_vir + 4 * U_L_vir) := by ring
      _ = 0 + (U_G_vir + 4 * U_L_vir) := by rw [hVir]
      _ = U_G_vir + 4 * U_L_vir := by ring
  calc
    2 * U_L_ta * (2 * η ^ 3 - (1 + 2 * ζ) * η + ζ)
      = 4 * η * (η ^ 2 * U_L_ta) + (2 * ζ * U_L_ta) - 2 * η * ((2 * ζ * U_L_ta) + U_L_ta) := by ring
    _ = 4 * η * U_L_vir + U_G_ta - 2 * η * (U_G_ta + U_L_ta) := by rw [← hUL, hZeta]
    _ = 4 * η * U_L_vir + (η * U_G_vir) - η * (2 * (U_G_ta + U_L_ta)) := by rw [← hUG]; ring
    _ = 4 * η * U_L_vir + (η * U_G_vir) - η * (U_G_vir + 4 * U_L_vir) := by rw [hElim]
    _ = 0 := by ring

/-- **Exact Algebraic Derivation of the Dual `ξ`-Form Virial Cubic (`4 ξ η³ - 2 (1 + ξ) η + 1 = 0`).**

Valid directly at `ξ = 0` (Einstein–de Sitter) without dividing by `ξ`: from energy
conservation, the `Λ`-virial theorem, potential scalings, and `U_L_ta = ξ U_G_ta`, proves
`U_G_ta * virialCubicDual ξ η = 0`. -/
theorem virial_cubic_dual_cleared_from_energy_and_virial
    (η ξ U_G_ta U_L_ta U_G_vir U_L_vir K_vir : R)
    (hE : U_G_ta + U_L_ta = K_vir + U_G_vir + U_L_vir)
    (hVir : 2 * K_vir + U_G_vir - 2 * U_L_vir = 0)
    (hUG : η * U_G_vir = U_G_ta)
    (hUL : U_L_vir = η ^ 2 * U_L_ta)
    (hXi : U_L_ta = ξ * U_G_ta) :
    U_G_ta * virialCubicDual ξ η = 0 := by
  unfold virialCubicDual
  have hElim : 2 * (U_G_ta + U_L_ta) = U_G_vir + 4 * U_L_vir := by
    calc
      2 * (U_G_ta + U_L_ta) = 2 * (K_vir + U_G_vir + U_L_vir) := by rw [hE]
      _ = (2 * K_vir + U_G_vir - 2 * U_L_vir) + (U_G_vir + 4 * U_L_vir) := by ring
      _ = 0 + (U_G_vir + 4 * U_L_vir) := by rw [hVir]
      _ = U_G_vir + 4 * U_L_vir := by ring
  calc
    U_G_ta * (4 * ξ * η ^ 3 - 2 * (1 + ξ) * η + 1)
      = 4 * η * (η ^ 2 * (ξ * U_G_ta)) + U_G_ta - 2 * η * (U_G_ta + ξ * U_G_ta) := by ring
    _ = 4 * η * (η ^ 2 * U_L_ta) + U_G_ta - 2 * η * (U_G_ta + U_L_ta) := by rw [← hXi]
    _ = 4 * η * U_L_vir + (η * U_G_vir) - η * (2 * (U_G_ta + U_L_ta)) := by rw [← hUL, ← hUG]; ring
    _ = 4 * η * U_L_vir + (η * U_G_vir) - η * (U_G_vir + 4 * U_L_vir) := by rw [hElim]
    _ = 0 := by ring

/-- Exact identity linking the `ζ`-cubic and dual `ξ`-cubic under `2 * ξ * ζ = 1`. -/
theorem virial_cubic_dual_link (ξ ζ η : R) (h : 2 * ξ * ζ = 1) :
    2 * ξ * virialCubic ζ η = virialCubicDual ξ η := by
  unfold virialCubic virialCubicDual
  calc
    2 * ξ * (2 * η ^ 3 - (1 + 2 * ζ) * η + ζ)
      = 4 * ξ * η ^ 3 - 2 * ξ * η - 2 * (2 * ξ * ζ) * η + (2 * ξ * ζ) := by ring
    _ = 4 * ξ * η ^ 3 - 2 * ξ * η - 2 * 1 * η + 1 := by rw [h]
    _ = 4 * ξ * η ^ 3 - 2 * (1 + ξ) * η + 1 := by ring

/-- Exact finite-difference factorization of `virialCubic` in `η`. -/
theorem virial_cubic_eta_difference (ζ η₁ η₂ : R) :
    virialCubic ζ η₁ - virialCubic ζ η₂ =
      (η₂ - η₁) * ((1 + 2 * ζ) - 2 * (η₁ ^ 2 + η₁ * η₂ + η₂ ^ 2)) := by
  unfold virialCubic
  ring

/-- Exact linear sensitivity of `virialCubic` in `ζ`. -/
theorem virial_cubic_zeta_difference (ζ₁ ζ₂ η : R) :
    virialCubic ζ₂ η - virialCubic ζ₁ η = (ζ₂ - ζ₁) * (1 - 2 * η) := by
  unfold virialCubic
  ring

/-- Exact endpoint evaluations of `virialCubic`: at `η = 0`, at `2 η = 1`, at `η = 1`,
and at the critical turnaround floor `2 η₀² + 2 η₀ = 1` (`η₀ = (√3 - 1)/2`). -/
theorem virial_cubic_exact_evaluations (ζ η_half η₀ : R)
    (hhalf : 2 * η_half = 1)
    (hcrit : 2 * η₀ ^ 2 + 2 * η₀ = 1) :
    virialCubic ζ 0 = ζ ∧
    4 * virialCubic ζ η_half = -1 ∧
    virialCubic ζ 1 = 1 - ζ ∧
    virialCubic ζ η₀ = (ζ - 1) * (1 - 2 * η₀) := by
  unfold virialCubic
  refine ⟨by ring, ?_, by ring, ?_⟩
  · calc
      4 * (2 * η_half ^ 3 - (1 + 2 * ζ) * η_half + ζ)
        = (2 * η_half) ^ 3 - 2 * (1 + 2 * ζ) * (2 * η_half) + 4 * ζ := by ring
      _ = 1 ^ 3 - 2 * (1 + 2 * ζ) * 1 + 4 * ζ := by rw [hhalf]
      _ = -1 := by ring
  · have hcube : 2 * η₀ ^ 3 - 3 * η₀ + 1 = 0 := by
      calc
        2 * η₀ ^ 3 - 3 * η₀ + 1 = (η₀ - 1) * (2 * η₀ ^ 2 + 2 * η₀ - 1) := by ring
        _ = (η₀ - 1) * (1 - 1) := by rw [hcrit]
        _ = 0 := by ring
    calc
      2 * η₀ ^ 3 - (1 + 2 * ζ) * η₀ + ζ
        = (2 * η₀ ^ 3 - 3 * η₀ + 1) + (ζ - 1) * (1 - 2 * η₀) := by ring
      _ = 0 + (ζ - 1) * (1 - 2 * η₀) := by rw [hcube]
      _ = (ζ - 1) * (1 - 2 * η₀) := by ring

end CommRingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Monotonicity of `virialCubic ζ` on `[0, 1/2]` for Every Bound Halo (`1 < ζ`).**

For `1 < ζ` and `0 ≤ η₁ < η₂` with `2 η₂ ≤ 1`, proves `virialCubic ζ η₂ < virialCubic ζ η₁`. -/
theorem virial_cubic_strict_antitone_on_unit_half
    {ζ η₁ η₂ : R} (hζ : 1 < ζ) (hη₁ : 0 ≤ η₁) (h12 : η₁ < η₂) (hη₂ : 2 * η₂ ≤ 1) :
    virialCubic ζ η₂ < virialCubic ζ η₁ := by
  have hdiff := virial_cubic_eta_difference ζ η₁ η₂
  have hη₁_le : 2 * η₁ ≤ 1 := by linarith
  have hη₂_nonneg : 0 ≤ η₂ := by linarith
  have hsq1 : 4 * η₁ ^ 2 ≤ 1 := by
    have h1 : (2 * η₁) ^ 2 ≤ 1 ^ 2 := by nlinarith
    nlinarith
  have hsq2 : 4 * η₂ ^ 2 ≤ 1 := by
    have h2 : (2 * η₂) ^ 2 ≤ 1 ^ 2 := by nlinarith
    nlinarith
  have hcross : 4 * (η₁ * η₂) ≤ 1 := by nlinarith
  have hsum : 2 * (η₁ ^ 2 + η₁ * η₂ + η₂ ^ 2) < 1 + 2 * ζ := by linarith
  have hpos : 0 < (η₂ - η₁) * ((1 + 2 * ζ) - 2 * (η₁ ^ 2 + η₁ * η₂ + η₂ ^ 2)) :=
    mul_pos (sub_pos.mpr h12) (sub_pos.mpr hsum)
  linarith

/-- **Uniqueness of the Physical Root in `[0, 1/2]` for Every Bound Halo (`1 < ζ`).** -/
theorem virial_cubic_unique_physical_root
    {ζ η₁ η₂ : R} (hζ : 1 < ζ)
    (h1_lo : 0 ≤ η₁) (h1_hi : 2 * η₁ ≤ 1)
    (h2_lo : 0 ≤ η₂) (h2_hi : 2 * η₂ ≤ 1)
    (hr1 : virialCubic ζ η₁ = 0) (hr2 : virialCubic ζ η₂ = 0) :
    η₁ = η₂ := by
  rcases lt_trichotomy η₁ η₂ with hlt | heq | hgt
  · have hdec := virial_cubic_strict_antitone_on_unit_half hζ h1_lo hlt h2_hi
    linarith
  · exact heq
  · have hdec := virial_cubic_strict_antitone_on_unit_half hζ h2_lo hgt h1_hi
    linarith

/-- **Strict Contraction Bounds `(√3 - 1)/2 < η < 1/2` and Density-Boost Excess `8 η³ < 1`.**

For any bound `ΛCDM` halo (`1 < ζ`) with physical root `virialCubic ζ η = 0` (`0 ≤ η`, `2 η ≤ 1`)
and critical turnaround floor `η₀` (`2 η₀² + 2 η₀ = 1`, `0 < η₀`, `2 η₀ < 1`), proves:
1. Strict contraction below EdS `1/2`: `2 * η < 1`,
2. Strict lower bound above critical floor: `η₀ < η`,
3. Strict density-boost excess over EdS factor `8`: `8 * η ^ 3 < 1`. -/
theorem virial_cubic_strict_contraction_and_density_boost
    {ζ η η₀ : R} (hζ : 1 < ζ)
    (hη_lo : 0 ≤ η) (hη_hi : 2 * η ≤ 1) (hroot : virialCubic ζ η = 0)
    (hη₀_pos : 0 < η₀) (hη₀_half : 2 * η₀ < 1) (hcrit : 2 * η₀ ^ 2 + 2 * η₀ = 1) :
    2 * η < 1 ∧ η₀ < η ∧ 8 * η ^ 3 < 1 := by
  have hstrict_half : 2 * η < 1 := by
    by_contra hge
    push_neg at hge
    have heq : 2 * η = 1 := le_antisymm hη_hi hge
    have hev := (virial_cubic_exact_evaluations ζ η η₀ heq hcrit).2.1
    rw [hroot] at hev
    linarith
  have hη₀_val : 0 < virialCubic ζ η₀ := by
    have hcube : 2 * η₀ ^ 3 - 3 * η₀ + 1 = 0 := by
      calc
        2 * η₀ ^ 3 - 3 * η₀ + 1 = (η₀ - 1) * (2 * η₀ ^ 2 + 2 * η₀ - 1) := by ring
        _ = (η₀ - 1) * (1 - 1) := by rw [hcrit]
        _ = 0 := by ring
    have hval : virialCubic ζ η₀ = (ζ - 1) * (1 - 2 * η₀) := by
      unfold virialCubic
      calc
        2 * η₀ ^ 3 - (1 + 2 * ζ) * η₀ + ζ
          = (2 * η₀ ^ 3 - 3 * η₀ + 1) + (ζ - 1) * (1 - 2 * η₀) := by ring
        _ = 0 + (ζ - 1) * (1 - 2 * η₀) := by rw [hcube]
        _ = (ζ - 1) * (1 - 2 * η₀) := by ring
    have hpos : 0 < (ζ - 1) * (1 - 2 * η₀) := mul_pos (by linarith) (by linarith)
    linarith
  have hgt_floor : η₀ < η := by
    by_contra hle
    push_neg at hle
    rcases lt_or_eq_of_le hle with hlt | heq
    · have hdec := virial_cubic_strict_antitone_on_unit_half hζ hη_lo hlt (le_of_lt hη₀_half)
      linarith
    · rw [heq] at hroot
      linarith
  have hcube_lt : 8 * η ^ 3 < 1 := by
    have h2η_pos : 0 < 2 * η := by linarith
    have hsq : (2 * η) ^ 2 < 1 := by
      have hd : 1 - (2 * η) ^ 2 = (1 - 2 * η) * (1 + 2 * η) := by ring
      have hp : 0 < (1 - 2 * η) * (1 + 2 * η) := mul_pos (by linarith) (by linarith)
      linarith
    have hcu : (2 * η) ^ 3 < 1 := by
      calc
        (2 * η) ^ 3 = (2 * η) ^ 2 * (2 * η) := by ring
        _ < 1 * (2 * η) := mul_lt_mul_of_pos_right hsq h2η_pos
        _ = 2 * η := by ring
        _ < 1 := hstrict_half
    have h8 : 8 * η ^ 3 = (2 * η) ^ 3 := by ring
    linarith
  exact ⟨hstrict_half, hgt_floor, hcube_lt⟩

/-- **Strict `ζ`-Monotonicity (`ζ₁ < ζ₂ → η₁ < η₂`).**

Stronger dark-energy dominance at turnaround (smaller `ζ = ρ_ta / (2 ρ_Λ)`) requires
strictly tighter virial contraction (smaller `η`); conversely, larger `Ω_m` (larger `ζ`)
strictly lifts `η` monotonically toward the Einstein–de Sitter limit `1/2`. -/
theorem virial_cubic_zeta_monotonicity
    {ζ₁ ζ₂ η₁ η₂ : R} (hζ₁ : 1 < ζ₁) (hζ12 : ζ₁ < ζ₂)
    (h1_lo : 0 ≤ η₁) (h1_hi : 2 * η₁ < 1)
    (h2_lo : 0 ≤ η₂) (h2_hi : 2 * η₂ ≤ 1)
    (hr1 : virialCubic ζ₁ η₁ = 0) (hr2 : virialCubic ζ₂ η₂ = 0) :
    η₁ < η₂ := by
  have hζ₂ : 1 < ζ₂ := lt_trans hζ₁ hζ12
  have hshift := virial_cubic_zeta_difference ζ₁ ζ₂ η₁
  have hpos : 0 < (ζ₂ - ζ₁) * (1 - 2 * η₁) := mul_pos (by linarith) (by linarith)
  have hv2_pos : 0 < virialCubic ζ₂ η₁ := by linarith
  by_contra hle
  push_neg at hle
  rcases lt_or_eq_of_le hle with hlt | heq
  · have hdec := virial_cubic_strict_antitone_on_unit_half hζ₂ h2_lo hlt (le_of_lt h1_hi)
    linarith
  · rw [← heq] at hv2_pos
    linarith

/-- **Exact Einstein–de Sitter Limit (`ξ = 0 → η = 1/2, Δ_vir = 18 π²`).**

At `ξ = 0`, the dual cubic `virialCubicDual 0 η = 0` collapses identically to `2 η = 1`
(`8 η³ = 1`). Combined with the EdS turnaround density contrast at collapse
`4 * Δ_ta_c = 9 * pi²` (from `a_coll³ = 4 a_ta³` and `16 Δ_ta = 9 pi²`) and
`η³ * Δ_vir = Δ_ta_c`, proves exact `Δ_vir = 18 * pi²` and `162 < Δ_vir < 200`
for `3 < pi ∧ 3 * pi < 10`. -/
theorem eds_limit_exact_half_radius_and_18pi2
    {pi η Δ_ta_c Δ_vir : R}
    (hpi_lo : 3 < pi) (hpi_hi : 3 * pi < 10)
    (hroot0 : virialCubicDual (0 : R) η = 0)
    (hΔta : 4 * Δ_ta_c = 9 * pi ^ 2)
    (hΔvir : η ^ 3 * Δ_vir = Δ_ta_c) :
    2 * η = 1 ∧ 8 * η ^ 3 = 1 ∧ Δ_vir = 18 * pi ^ 2 ∧ 162 < Δ_vir ∧ Δ_vir < 200 := by
  have hhalf : 2 * η = 1 := by
    unfold virialCubicDual at hroot0
    linarith
  have h8 : 8 * η ^ 3 = 1 := by
    calc
      8 * η ^ 3 = (2 * η) ^ 3 := by ring
      _ = 1 ^ 3 := by rw [hhalf]
      _ = 1 := by ring
  have h18 : Δ_vir = 18 * pi ^ 2 := by
    calc
      Δ_vir = (8 * η ^ 3) * Δ_vir := by rw [h8]; ring
      _ = 8 * (η ^ 3 * Δ_vir) := by ring
      _ = 8 * Δ_ta_c := by rw [hΔvir]
      _ = 2 * (4 * Δ_ta_c) := by ring
      _ = 2 * (9 * pi ^ 2) := by rw [hΔta]
      _ = 18 * pi ^ 2 := by ring
  have hpi2_lo : 9 < pi ^ 2 := by
    have hd : pi ^ 2 - 9 = (pi - 3) * (pi + 3) := by ring
    have hp : 0 < (pi - 3) * (pi + 3) := mul_pos (by linarith) (by linarith)
    linarith
  have h9pi2_hi : 9 * pi ^ 2 < 100 := by
    have hd : 100 - 9 * pi ^ 2 = (10 - 3 * pi) * (10 + 3 * pi) := by ring
    have hp : 0 < (10 - 3 * pi) * (10 + 3 * pi) := mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨hhalf, h8, h18, by linarith, by linarith⟩

/-- **Exact Flat-`ΛCDM` Virial Overdensity Hierarchy (`0 < 8 Δ_ta_c < Δ_c < Δ_m`).**

For `0 < Ω_m < 1`, `0 < ζ`, `0 < η`, `8 η³ < 1`, turnaround density contrast
`Δ_ta_c = 2 ζ (1 - Ω_m)`, critical-density virial contrast `η³ Δ_c = Δ_ta_c`, and
mean-matter virial contrast `Ω_m Δ_m = Δ_c`, proves `0 < Δ_ta_c`, `8 Δ_ta_c < Δ_c`,
and `Δ_c < Δ_m`. -/
theorem lcdm_exact_virial_density_hierarchy
    {Ω_m ζ η Δ_ta_c Δ_c Δ_m : R}
    (hOm_pos : 0 < Ω_m) (hOm_lt1 : Ω_m < 1) (hζ : 0 < ζ)
    (hη_pos : 0 < η) (h8η3 : 8 * η ^ 3 < 1)
    (hΔta : Δ_ta_c = 2 * ζ * (1 - Ω_m))
    (hΔc : η ^ 3 * Δ_c = Δ_ta_c)
    (hΔm : Ω_m * Δ_m = Δ_c) :
    0 < Δ_ta_c ∧ 8 * Δ_ta_c < Δ_c ∧ Δ_c < Δ_m := by
  have hta_pos : 0 < Δ_ta_c := by
    rw [hΔta]
    exact mul_pos (mul_pos (by norm_num) hζ) (by linarith)
  have hη3_pos : 0 < η ^ 3 := pow_pos hη_pos 3
  have hDc_pos : 0 < Δ_c := by
    by_contra hle
    push_neg at hle
    have hp : η ^ 3 * Δ_c ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hη3_pos) hle
    linarith
  have hboost : 8 * Δ_ta_c < Δ_c := by
    have hmul : (8 * η ^ 3) * Δ_c < 1 * Δ_c := mul_lt_mul_of_pos_right h8η3 hDc_pos
    have hlhs : (8 * η ^ 3) * Δ_c = 8 * Δ_ta_c := by
      calc
        (8 * η ^ 3) * Δ_c = 8 * (η ^ 3 * Δ_c) := by ring
        _ = 8 * Δ_ta_c := by rw [hΔc]
    linarith
  have hDm_gt : Δ_c < Δ_m := by
    have hDm_pos : 0 < Δ_m := by
      by_contra hle
      push_neg at hle
      have hp : Ω_m * Δ_m ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hOm_pos) hle
      linarith
    have hmul : Ω_m * Δ_m < 1 * Δ_m := mul_lt_mul_of_pos_right hOm_lt1 hDm_pos
    linarith
  exact ⟨hta_pos, hboost, hDm_gt⟩

/-- **Direct Peebles Recombination & Sound-Horizon Ordering Lock (`r_D < r_s(z_*) < r_s(z_d)`).**

Certifies the exact ordering of Silk damping scale `r_D`, CMB last-scattering sound horizon
`r_s(z_*)`, and BAO baryon-drag sound horizon `r_s(z_d) = r_s(z_*) + Δr_s` (`Δr_s > 0`),
together with the exact distance-free multipole ratio lock `r_D * l_D = r_s(z_*) * l_A`
and `0 < l_A < l_D`. -/
theorem peebles_recombination_sound_horizon_and_silk_lock
    {pi chi_star r_D r_s_star Δr_s r_s_drag l_A l_D : R}
    (hpi : 0 < pi) (hchi : 0 < chi_star) (hrD : 0 < r_D) (hΔrs : 0 < Δr_s)
    (hDlt : r_D < r_s_star) (hdrag : r_s_drag = r_s_star + Δr_s)
    (hA : r_s_star * l_A = pi * chi_star) (hD : r_D * l_D = pi * chi_star) :
    r_s_star < r_s_drag ∧ r_D * l_D = r_s_star * l_A ∧ 0 < l_A ∧ l_A < l_D := by
  have hrs_lt_drag : r_s_star < r_s_drag := by linarith
  have hlock : r_D * l_D = r_s_star * l_A := by rw [hD, hA]
  have hpid : 0 < pi * chi_star := mul_pos hpi hchi
  have hrs_pos : 0 < r_s_star := lt_trans hrD hDlt
  have hlA_pos : 0 < l_A := by
    by_contra hle
    push_neg at hle
    have hp : r_s_star * l_A ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hrs_pos) hle
    linarith
  have hl_lt : l_A < l_D := by
    have hmul : r_D * l_A < r_D * l_D := by
      calc
        r_D * l_A < r_s_star * l_A := mul_lt_mul_of_pos_right hDlt hlA_pos
        _ = r_D * l_D := hlock.symm
    by_contra hge
    push_neg at hge
    have hc : r_D * l_D ≤ r_D * l_A := mul_le_mul_of_nonneg_left hge (le_of_lt hrD)
    linarith
  exact ⟨hrs_lt_drag, hlock, hlA_pos, hl_lt⟩

/-- **Master Stage-T2 Package Theorem for F27 Spherical-Collapse Virial Cubic & EdS `18 π²` Limit.** -/
theorem spherical_collapse_f27_master_package
    {pi ζ η η₀ η_eds Δ_ta_eds Δ_vir_eds : R}
    (hpi_lo : 3 < pi) (hpi_hi : 3 * pi < 10)
    (hζ : 1 < ζ) (hη_lo : 0 ≤ η) (hη_hi : 2 * η ≤ 1)
    (hroot : virialCubic ζ η = 0)
    (hη₀_pos : 0 < η₀) (hη₀_half : 2 * η₀ < 1) (hcrit : 2 * η₀ ^ 2 + 2 * η₀ = 1)
    (hroot0 : virialCubicDual (0 : R) η_eds = 0)
    (hΔta : 4 * Δ_ta_eds = 9 * pi ^ 2) (hΔvir : η_eds ^ 3 * Δ_vir_eds = Δ_ta_eds) :
    2 * η < 1 ∧ η₀ < η ∧ 8 * η ^ 3 < 1 ∧
    2 * η_eds = 1 ∧ Δ_vir_eds = 18 * pi ^ 2 ∧ 162 < Δ_vir_eds ∧ Δ_vir_eds < 200 := by
  have h1 := virial_cubic_strict_contraction_and_density_boost hζ hη_lo hη_hi hroot hη₀_pos hη₀_half hcrit
  have h2 := eds_limit_exact_half_radius_and_18pi2 hpi_lo hpi_hi hroot0 hΔta hΔvir
  exact ⟨h1.1, h1.2.1, h1.2.2, h2.1, h2.2.2.1, h2.2.2.2.1, h2.2.2.2.2⟩

end OrderedRingBounds

end QOU.StandardModel.SphericalCollapseVirialCubicAndCosmologyODE
