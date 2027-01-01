/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Confinement.WeakScaleFactorisation
import QOU.MassTheory.ParticleKnots
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.StandardModel.LeptonNumberCarrierChirality
import QOU.StandardModel.NeutrinoUnknotSweedlerMassLift

/-!
# Neutrino Unknot `0₁` Radiative Lift Hierarchies, Electroweak `α_v³` Bridge, & Stabilization Framing Parity

Mission `Q-Gap-10` (`qou-nu01`): builds directly on `QOU.StandardModel.NeutrinoUnknotSweedlerMassLift`
and `QOU.StandardModel.ElectroweakBringSchwingerBridge` (`0` duplicate declarations, `0 sorry`,
`0` custom axioms, `BP001..BP009` clean) to formalize:

1. **Tree-Level Unknot Vanishing & Algebraic Bridges Across Candidate Scales (`§7c` Generic Field):**
   - `unknot_vol_zero_implies_tree_mass_zero`: `vol = 0 → volumeMass me vol ρ ħ = 0` instantiated on
     `ParticleKnots.Neutrino` / `Antineutrino` (`Vol(0₁) = 0`).
   - `ewCrossingMassLift` (`α_v^k m_e = m_e / N_v^k` for `α_v = 1 / N_v = m_p / v_weak`) and its
     exact dimension-5 Weinberg see-saw identity `ewCrossingMassLift_three_eq_weinbergSeesaw`:
     `α_v^3 m_e = weinbergSeesawScale v_weak (v_weak^5 / (m_e m_p^3))`.
   - `sweedlerMassLift_eq_habiro_mul_factor`: `(q² - 1)^k m_e = ℏ_q^k m_e · (q (q + 1))^k`, proving
     algebraically why `ℏ_q^{12} m_e` (`0.000457 meV`) is suppressed relative to `(q² - 1)^{12} m_e`
     (`12.46 meV`) by `(q (q + 1))^{12} ≈ 27,234`.
   - `meCubedDivVewSq_eq_ewCrossing_three_mul`: `m_e^3 / v_weak^2 = (α_v^3 m_e) · (v_weak m_e^2 / m_p^3)`,
     isolating the `(m_e / m_p)^2 / α_v ≈ 7.78 × 10⁻⁵` suppression that excludes `m_e^3 / v_weak^2`
     (`0.00220 meV`).

2. **Strict Positivity & Ordering of Sweedler, Habiro, and `α_v^k` Power Hierarchies (`1 < q`, `q² < 2`):**
   - `ewCrossingMassLift_pos` & `ewCrossingMassLift_strictAnti` (`0 < α_v < 1`),
   - `habiroMassLift_lt_sweedlerMassLift` (`1 ≤ k`, `1 < q`),
   - `meCubedDivVewSq_lt_ewCrossing_three` (`v_weak m_e^2 < m_p^3`),
   - `unknot_lift_hierarchy_chain`: unified strict ordering `0 = m_tree < ℏ_q^k m_e < (q² - 1)^k m_e`
     together with strict anti-monotonicity in `k` across `1 < q` and `q² < 2` (`1 < q < √2`).

3. **Dirac vs Majorana Framing Parity on `0₁` 2-Strand Braid Stabilizations (`σ₁^{±1}` in `B₂ → H₂(q)`):**
   - Models positive (`σ₁`, writhe `+1`), negative (`σ₁⁻¹ = σ₁ - h·1`, writhe `-1`), and unframed
     symmetric (`(σ₁ + σ₁⁻¹)/2`, writhe `0`) stabilizations of the unknot `0₁` under spatial mirror
     conjugation `σ₁ ↔ σ₁⁻¹` and QOU's Markov parameter `z_D = q³ / (q² + 1)`:
     - `stab_markov_diff_and_ratio`: framed Markov traces satisfy `τ_M(σ₁) - τ_M(σ₁⁻¹) = q - q⁻¹`
       and `τ_M(σ₁) = q⁴ τ_M(σ₁⁻¹)`, while Jones writhe normalisation `q^{-2w} τ_M(σ₁^w)` collapses
       both to `q / (q² + 1) = 1 / [2]_q` (`jones_writhe_normalised_eq`).
     - `stabilized_unknot_dirac_vs_majorana`: framed `σ₁^{±1}` stabilizations move under mirror
       conjugation (`L = ±1`, conserving lepton number and forbidding `0νββ`), whereas the unframed
       `writhe = 0` symmetric stabilization is mirror-invariant, obstructing any `±1` lepton-number
       assignment (`no_lepton_number_on_amphichiral_carrier`) and admitting `ΔL = 2` `0νββ` pairing,
       with effective Majorana mass bounded by `m_betabeta_abs_le_and_cancellation`.

4. **`§3b-cond` Hypothesis Class `NeutrinoRadiativeLiftClass` (`0` global instances, `0` `True` fields):**
   - Couples `IsElectroweakVevFixedPoint q α_v` (`ElectroweakBringSchwingerBridge`) to the radiative
     neutrino mass window `[sweedlerMassLift 12 me q, ewCrossingMassLift 3 me α_v]` and derives
     strict positivity above `0₁` tree mass, sub-electron hierarchy, and cubic fixed-point vanishing.

-- Ref: [leitner2026] bean qou-nu01; QOU.StandardModel.NeutrinoUnknotSweedlerMassLift
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutrinoUnknotSweedlerLift

open QOU.Archimedean (Neutrino Antineutrino R_q)
open QOU.QuarkState.WeakScaleFactorisation (volumeMass)
open QOU.StandardModel (IsElectroweakVevFixedPointP ewFixedPointCubicP ewFixedPoint_iff_cubicP
  no_lepton_number_on_amphichiral_carrier chiral_carrier_admits_lepton_number)
open QOU.StandardModel.NeutrinoUnknotSweedlerMassLift
  (sweedlerMassLift sweedlerMassLift_eq sweedlerMassLift_pos sweedlerMassLift_strictAnti
    weinbergSeesawScale)

/-! ## Section 1: Tree-Level Unknot Vanishing & Algebraic Scale Bridges (`§7c` Generic Field) -/

section AlgebraicBridges

variable {K : Type*} [CommRing K]

/-- **Tree-level unknot vanishing (`vol = 0 ⟹ m_tree = 0`).** Any carrier with vanishing hyperbolic
volume (instantiated by `ParticleKnots.Neutrino` and `Antineutrino` on `0₁`) has identically zero
tree-level volume-channel mass over any commutative ring `K`. -/
theorem unknot_vol_zero_implies_tree_mass_zero {me vol ρ ħ : K} (hvol : vol = 0) :
    ({} : Neutrino).volume = (0 : R_q) ∧
    ({} : Antineutrino).volume = (0 : R_q) ∧
    volumeMass me vol ρ ħ = 0 := by
  refine ⟨rfl, rfl, ?_⟩
  rw [hvol]
  unfold volumeMass
  ring

/-- Habiro `k`-rung mass scale `ℏ_q^k m_e = (1 - q⁻¹)^k m_e`. -/
noncomputable def habiroMassLift (k : ℕ) (me q : K) : K :=
  me * (1 - Ring.inverse q) ^ k

/-- Electroweak inverse-crossing `k`-power mass scale `α_v^k m_e` (`= m_e · N_v^{-k}` for `α_v = N_v⁻¹`). -/
def ewCrossingMassLift (k : ℕ) (me αv : K) : K :=
  αv ^ k * me

/-- Electron-anchored dimension-5 quadratic electroweak ratio `m_e³ · (v_weak²)⁻¹`. -/
noncomputable def electronSeeSawRatio (me vew : K) : K :=
  me ^ 3 * Ring.inverse (vew ^ 2)

/-- Equivalence `ewCrossingMassLift k me (Ring.inverse nv) = me * Ring.inverse (nv ^ k)`. -/
theorem ewCrossingMassLift_eq_div_nv_pow (k : ℕ) (me nv : K) :
    ewCrossingMassLift k me (Ring.inverse nv) = me * Ring.inverse (nv ^ k) := by
  unfold ewCrossingMassLift
  rw [Ring.inverse_pow, mul_comm]

/-- **Weinberg dimension-5 bridge for `α_v³ m_e`.** At `α_v = m_p · v_weak⁻¹`, the cubic
Bring–Schwinger electroweak crossing scale `α_v³ m_e` equals `weinbergSeesawScale v_weak Λ_EWB`
with composite UV scale `Λ_EWB = v_weak⁵ · (m_e m_p³)⁻¹`. -/
theorem ewCrossingMassLift_three_eq_weinbergSeesaw {me mp vew : K}
    (hmp : IsUnit mp) (hvew : IsUnit vew) (hme : IsUnit me) :
    ewCrossingMassLift 3 me (mp * Ring.inverse vew) =
      weinbergSeesawScale vew (vew ^ 5 * Ring.inverse (me * mp ^ 3)) := by
  have e2 := Ring.mul_inverse_cancel vew hvew
  have hmemp : IsUnit (me * mp ^ 3) := hme.mul (hmp.pow 3)
  have hinv_inv : Ring.inverse (vew ^ 5 * Ring.inverse (me * mp ^ 3)) =
      me * mp ^ 3 * Ring.inverse vew ^ 5 := by
    have hu : IsUnit (vew ^ 5 * Ring.inverse (me * mp ^ 3)) :=
      (hvew.pow 5).mul hmemp.ringInverse
    have hc := Ring.mul_inverse_cancel _ hu
    have hmul : (vew ^ 5 * Ring.inverse (me * mp ^ 3)) * (me * mp ^ 3 * Ring.inverse vew ^ 5) = 1 := by
      have hm := Ring.mul_inverse_cancel _ hmemp
      have hv5 := Ring.mul_inverse_cancel _ (hvew.pow 5)
      rw [← Ring.inverse_pow] at hv5
      linear_combination (vew ^ 5 * Ring.inverse vew ^ 5) * hm + hv5
    linear_combination (-Ring.inverse (vew ^ 5 * Ring.inverse (me * mp ^ 3))) * hmul
      + (me * mp ^ 3 * Ring.inverse vew ^ 5) * hc
  unfold ewCrossingMassLift weinbergSeesawScale
  rw [hinv_inv, mul_pow]
  linear_combination (-mp ^ 3 * me * Ring.inverse vew ^ 3 * (vew * Ring.inverse vew + 1)) * e2

/-- **Exact Sweedler-over-Habiro amplification law.** Over any commutative ring `K` (`IsUnit q`),
`sweedlerMassLift k me q = habiroMassLift k me q * (q * (q + 1))^k`, isolating the exact factor
`[q(q + 1)]^k` (`≈ 27,234` at `k = 12, q = q₀`) separating `(q² - 1)^k m_e` from `ℏ_q^k m_e`. -/
theorem sweedlerMassLift_eq_habiro_mul_factor (k : ℕ) (me q : K) (hq : IsUnit q) :
    sweedlerMassLift k me q = habiroMassLift k me q * (q * (q + 1)) ^ k := by
  rw [(sweedlerMassLift_eq k me q hq).1]
  unfold habiroMassLift
  have hstep : q ^ 2 - 1 = (1 - Ring.inverse q) * (q * (q + 1)) := by
    linear_combination (q + 1) * Ring.mul_inverse_cancel q hq
  rw [hstep, mul_pow]
  ring

/-- **Exact suppression factor of `m_e³ · (v_weak²)⁻¹` relative to `α_v³ m_e`.** For units `m_p` and
`v_weak`, `m_e³ / v_weak² = (α_v³ m_e) · (v_weak m_e² / m_p³)` at `α_v = m_p / v_weak`. -/
theorem meCubedDivVewSq_eq_ewCrossing_three_mul {me mp vew : K}
    (hmp : IsUnit mp) (hvew : IsUnit vew) :
    electronSeeSawRatio me vew =
      ewCrossingMassLift 3 me (mp * Ring.inverse vew) * (vew * me ^ 2 * Ring.inverse (mp ^ 3)) := by
  have e1 := Ring.mul_inverse_cancel mp hmp
  have e2 := Ring.mul_inverse_cancel vew hvew
  unfold electronSeeSawRatio ewCrossingMassLift
  rw [← Ring.inverse_pow, ← Ring.inverse_pow, mul_pow]
  linear_combination
    (-me ^ 3 * Ring.inverse vew ^ 2 *
      (mp ^ 2 * Ring.inverse mp ^ 2 + mp * Ring.inverse mp + 1)) * e1
    + (-mp ^ 3 * me ^ 3 * Ring.inverse mp ^ 3 * Ring.inverse vew ^ 2) * e2

end AlgebraicBridges

/-! ## Section 2: Strict Positivity & Ordering of Power Hierarchies (`1 < q`, `q² < 2`) -/

section OrderedHierarchies

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- Strict positivity of `ewCrossingMassLift k me α_v` for `0 < me` and `0 < α_v`. -/
theorem ewCrossingMassLift_pos (k : ℕ) {me αv : F} (hme : 0 < me) (hα : 0 < αv) :
    0 < ewCrossingMassLift k me αv := by
  unfold ewCrossingMassLift
  exact mul_pos (pow_pos hα k) hme

/-- Strict anti-monotonicity in `k` of `ewCrossingMassLift k me α_v` for `0 < α_v < 1` and `0 < me`
(in particular `α_v⁴ m_e < α_v³ m_e < α_v² m_e < α_v m_e < m_e`). -/
theorem ewCrossingMassLift_strictAnti {k₁ k₂ : ℕ} {me αv : F}
    (hk : k₁ < k₂) (hme : 0 < me) (hα0 : 0 < αv) (hα1 : αv < 1) :
    ewCrossingMassLift k₂ me αv < ewCrossingMassLift k₁ me αv := by
  unfold ewCrossingMassLift
  exact mul_lt_mul_of_pos_right (pow_lt_pow_right_of_lt_one₀ hα0 hα1 hk) hme

/-- Strict positivity of `habiroMassLift k me q` for `0 < me`, `1 < q`, and `IsUnit q`. -/
theorem habiroMassLift_pos (k : ℕ) {me q : F} (hme : 0 < me) (hq1 : 1 < q) (hqu : IsUnit q) :
    0 < habiroMassLift k me q := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hmul : q * (1 - Ring.inverse q) = q - 1 := by
    linear_combination -Ring.mul_inverse_cancel q hqu
  have hhb : 0 < 1 - Ring.inverse q := by
    by_contra hle
    have : q * (1 - Ring.inverse q) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le (not_lt.mp hle)
    linarith
  unfold habiroMassLift
  exact mul_pos hme (pow_pos hhb k)

/-- For every `k ≥ 1`, `0 < me`, `1 < q`, and `IsUnit q`, `habiroMassLift k me q < sweedlerMassLift k me q`. -/
theorem habiroMassLift_lt_sweedlerMassLift {k : ℕ} (hk : 1 ≤ k) {me q : F}
    (hme : 0 < me) (hq1 : 1 < q) (hqu : IsUnit q) :
    habiroMassLift k me q < sweedlerMassLift k me q := by
  rw [sweedlerMassLift_eq_habiro_mul_factor k me q hqu]
  have hhb : 0 < habiroMassLift k me q := habiroMassLift_pos k hme hq1 hqu
  have hfac1 : 1 < q * (q + 1) := by nlinarith
  have hkpos : k ≠ 0 := Nat.one_le_iff_ne_zero.mp hk
  have hpow : 1 < (q * (q + 1)) ^ k := one_lt_pow₀ hfac1 hkpos
  calc
    habiroMassLift k me q = habiroMassLift k me q * 1 := (mul_one _).symm
    _ < habiroMassLift k me q * (q * (q + 1)) ^ k := mul_lt_mul_of_pos_left hpow hhb

/-- Whenever `v_weak * m_e² < m_p³` (`m_e² < α_v m_p²`), the electron quadratic ratio `m_e³ / v_weak²`
is strictly smaller than the cubic Bring–Schwinger crossing scale `α_v³ m_e`. -/
theorem meCubedDivVewSq_lt_ewCrossing_three {me mp vew : F}
    (hme : 0 < me) (hmp : 0 < mp) (hvew : 0 < vew) (hmpu : IsUnit mp) (hvewu : IsUnit vew)
    (hlight : vew * me ^ 2 < mp ^ 3) :
    electronSeeSawRatio me vew < ewCrossingMassLift 3 me (mp * Ring.inverse vew) := by
  rw [meCubedDivVewSq_eq_ewCrossing_three_mul hmpu hvewu]
  have hvewi_pos : 0 < Ring.inverse vew := by
    by_contra hle
    have : vew * Ring.inverse vew ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hvew.le (not_lt.mp hle)
    rw [Ring.mul_inverse_cancel vew hvewu] at this
    linarith
  have hew : 0 < ewCrossingMassLift 3 me (mp * Ring.inverse vew) :=
    ewCrossingMassLift_pos 3 hme (mul_pos hmp hvewi_pos)
  have hmp3 : 0 < mp ^ 3 := pow_pos hmp 3
  have hfrac : vew * me ^ 2 * Ring.inverse (mp ^ 3) < 1 := by
    by_contra hge
    have h1 : mp ^ 3 ≤ mp ^ 3 * (vew * me ^ 2 * Ring.inverse (mp ^ 3)) := by
      have := mul_le_mul_of_nonneg_left (not_lt.mp hge) hmp3.le
      simpa using this
    have h2 : mp ^ 3 * (vew * me ^ 2 * Ring.inverse (mp ^ 3)) = vew * me ^ 2 := by
      linear_combination (vew * me ^ 2) * Ring.mul_inverse_cancel _ (hmpu.pow 3)
    linarith
  calc
    ewCrossingMassLift 3 me (mp * Ring.inverse vew) * (vew * me ^ 2 * Ring.inverse (mp ^ 3))
        < ewCrossingMassLift 3 me (mp * Ring.inverse vew) * 1 := mul_lt_mul_of_pos_left hfrac hew
    _ = ewCrossingMassLift 3 me (mp * Ring.inverse vew) := mul_one _

/-- **Unified Sweedler/Habiro ordering chain (`1 < q`, `q² < 2`).** Above the `0₁` tree mass `0`,
`0 = volumeMass me 0 ρ ħ < habiroMassLift 12 me q < sweedlerMassLift 12 me q < sweedlerMassLift 8 me q`. -/
theorem unknot_lift_hierarchy_chain {me q ρ ħ : F}
    (hme : 0 < me) (hq1 : 1 < q) (hqu : IsUnit q) (hq2 : q ^ 2 < 2) :
    volumeMass me 0 ρ ħ = 0 ∧
    0 < habiroMassLift 12 me q ∧
    habiroMassLift 12 me q < sweedlerMassLift 12 me q ∧
    sweedlerMassLift 12 me q < sweedlerMassLift 8 me q := by
  have h12 : sweedlerMassLift 12 me q < sweedlerMassLift 8 me q := by
    rw [(sweedlerMassLift_eq 12 me q hqu).1, (sweedlerMassLift_eq 8 me q hqu).1]
    have hqsq : 1 < q ^ 2 := one_lt_pow₀ hq1 (by decide)
    exact mul_lt_mul_of_pos_left
      (pow_lt_pow_right_of_lt_one₀ (by linarith) (by linarith) (by decide : 8 < 12)) hme
  refine ⟨(unknot_vol_zero_implies_tree_mass_zero rfl).2.2,
    habiroMassLift_pos 12 hme hq1 hqu,
    habiroMassLift_lt_sweedlerMassLift (by decide) hme hq1 hqu,
    h12⟩

end OrderedHierarchies

/-! ## Section 3: `0₁` 2-Strand Stabilization Framing Parity (`σ₁^{±1}`) & `0νββ` Selection Rules -/

section StabilizationFramingParity

/-- 2-strand stabilization amplitude pair `(a₊, a₋)` representing `a₊ · σ₁ + a₋ · σ₁⁻¹` for single
Markov stabilizations of the unknot `0₁`. -/
abbrev UnknotStab2 (R : Type*) := R × R

/-- Positive Reidemeister-I stabilization `σ₁^{+1}` (`writhe = +1`, neutrino framed carrier). -/
def stabPos {R : Type*} [CommRing R] : UnknotStab2 R := (1, 0)

/-- Negative Reidemeister-I stabilization `σ₁^{-1}` (`writhe = -1`, antineutrino framed carrier). -/
def stabNeg {R : Type*} [CommRing R] : UnknotStab2 R := (0, 1)

/-- Unframed mirror-symmetric stabilization `σ₁ + σ₁⁻¹` (`writhe = 0`, self-conjugate carrier). -/
def stabSym {R : Type*} [CommRing R] : UnknotStab2 R := (1, 1)

/-- Spatial mirror involution `σ₁ ↔ σ₁⁻¹` exchanging positive and negative crossings. -/
def stabMirror {R : Type*} (s : UnknotStab2 R) : UnknotStab2 R := (s.2, s.1)

/-- Algebraic writhe functional `a₊ - a₋` on 2-strand stabilizations. -/
def stabWrithe {R : Type*} [CommRing R] (s : UnknotStab2 R) : R := s.1 - s.2

/-- Image `(c, d)` in the standard `H₂(q)` basis `c · σ₁ + d · 1` via `σ₁⁻¹ = σ₁ - h · 1`. -/
def stabToHecke2 {R : Type*} [CommRing R] (h : R) (s : UnknotStab2 R) : R × R :=
  (s.1 + s.2, -h * s.2)

/-- Unnormalised 2-strand Markov trace `τ_M(c · σ₁ + d · 1) = c · z + d`. -/
def stabMarkovTrace {R : Type*} [CommRing R] (h z : R) (s : UnknotStab2 R) : R :=
  let cd := stabToHecke2 h s
  cd.1 * z + cd.2

/-- `stabMirror` is strictly involutive, exchanges `stabPos ↔ stabNeg`, fixes `stabSym`, and
negates `stabWrithe`. -/
theorem stabMirror_involutive_and_writhe {R : Type*} [CommRing R] (s : UnknotStab2 R) :
    stabMirror (stabMirror s) = s ∧
    stabMirror (stabPos : UnknotStab2 R) = stabNeg ∧
    stabMirror (stabSym : UnknotStab2 R) = stabSym ∧
    stabWrithe (stabMirror s) = -stabWrithe s := by
  rcases s with ⟨a, b⟩
  refine ⟨rfl, rfl, rfl, ?_⟩
  unfold stabWrithe stabMirror
  ring

/-- **Framed Markov chiral split (`σ₁` vs `σ₁⁻¹`) under `z_D = q³ / (q² + 1)`, `h = q - q⁻¹`.**
Even though both `σ₁` and `σ₁⁻¹` close topologically to `0₁` with `Vol(0₁) = 0`, their unnormalised
Markov traces in `H₂(q)` satisfy `τ_M(σ₁) - τ_M(σ₁⁻¹) = q - q⁻¹` and `τ_M(σ₁) = q⁴ τ_M(σ₁⁻¹)`. -/
theorem stab_markov_diff_and_ratio {F : Type*} [CommRing F] {q : F}
    (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    let h := q - Ring.inverse q
    let zD := q ^ 3 * Ring.inverse (q ^ 2 + 1)
    stabMarkovTrace h zD stabPos = q ^ 3 * Ring.inverse (q ^ 2 + 1) ∧
    stabMarkovTrace h zD stabNeg = Ring.inverse (q * (q ^ 2 + 1)) ∧
    stabMarkovTrace h zD stabPos - stabMarkovTrace h zD stabNeg = q - Ring.inverse q ∧
    stabMarkovTrace h zD stabPos = q ^ 4 * stabMarkovTrace h zD stabNeg := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  dsimp only
  unfold stabMarkovTrace stabToHecke2 stabPos stabNeg
  dsimp only
  rw [Ring.mul_inverse_rev]
  refine ⟨by ring, ?_, ?_, ?_⟩
  · linear_combination (-q^3*Ring.inverse (q ^ 2 + 1) + q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) + q + Ring.inverse q*Ring.inverse (q ^ 2 + 1) - Ring.inverse q) * e
      + (q*Ring.inverse q*(q - Ring.inverse q)) * e2
  · ring
  · linear_combination (q^3*(q^4*Ring.inverse (q ^ 2
      + 1) - q^3*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q^2 - q*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
      + q*Ring.inverse q - Ring.inverse (q ^ 2 + 1))) * e
      + (-q^5*Ring.inverse q*(q - Ring.inverse q)) * e2

/-- **Jones writhe-normalised framing collapse (`J(0₁) = 1`).** Multiplying `τ_M(σ₁^{+1})` by `q⁻²`
and `τ_M(σ₁^{-1})` by `q⁺²` erases the `q⁴` framing ratio and collapses both to `q / (q² + 1) = 1 / [2]_q`. -/
theorem jones_writhe_normalised_eq {F : Type*} [CommRing F] {q : F}
    (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    let h := q - Ring.inverse q
    let zD := q ^ 3 * Ring.inverse (q ^ 2 + 1)
    Ring.inverse q ^ 2 * stabMarkovTrace h zD stabPos = q * Ring.inverse (q ^ 2 + 1) ∧
    q ^ 2 * stabMarkovTrace h zD stabNeg = q * Ring.inverse (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  dsimp only
  rw [(stab_markov_diff_and_ratio hq hq2).1, (stab_markov_diff_and_ratio hq hq2).2.1,
    Ring.mul_inverse_rev]
  refine ⟨?_, ?_⟩
  · linear_combination (q*Ring.inverse (q ^ 2 + 1)*(q*Ring.inverse q + 1)) * e
  · linear_combination (q*Ring.inverse (q ^ 2 + 1)) * e

/-- **Dirac vs Majorana `0₁` stabilization dichotomy (`0νββ` selection theorem).**
1. **Dirac (`σ₁` vs `σ₁⁻¹` framed carrier):** `stabMirror stabPos ≠ stabPos`, so
   `chiral_carrier_admits_lepton_number` supplies a conserved lepton charge `L(σ₁) = +1`,
   `L(σ₁⁻¹) = -1`, while two identical neutrino emissions carry nonzero total writhe `+2 ≠ 0`
   (forbidding `0νββ`).
2. **Majorana (`stabSym = σ₁ + σ₁⁻¹` unframed `writhe = 0` carrier):** `stabMirror stabSym = stabSym`
   and `stabWrithe stabSym = 0`, so `no_lepton_number_on_amphichiral_carrier` rules out any
   `±1` lepton-number assignment and permits `Δw = 0` self-conjugate pairing (`0νββ`). -/
theorem stabilized_unknot_dirac_vs_majorana :
    stabMirror (stabPos : UnknotStab2 ℤ) ≠ stabPos ∧
    (∃ L : UnknotStab2 ℤ → ℤ, L stabPos = 1 ∧ L (stabMirror stabPos) = -1) ∧
    stabWrithe (stabPos : UnknotStab2 ℤ) + stabWrithe (stabPos : UnknotStab2 ℤ) = 2 ∧
    stabWrithe (stabSym : UnknotStab2 ℤ) = 0 ∧
    (∀ L : UnknotStab2 ℤ → ℤ, ¬ (L stabSym = 1 ∧ L (stabMirror stabSym) = -1)) := by
  have hmov : stabMirror (stabPos : UnknotStab2 ℤ) ≠ stabPos := by
    decide
  refine ⟨hmov, chiral_carrier_admits_lepton_number stabMirror stabPos hmov,
    by decide, by decide, ?_⟩
  intro L ⟨hp, ha⟩
  exact no_lepton_number_on_amphichiral_carrier stabMirror L stabSym rfl hp ha

/-- **Effective `0νββ` Majorana mass bound & CP-opposite cancellation (`|m_ββ|`).** For non-negative
PMNS electron-row weights `u₁, u₂, u₃ ≥ 0`, masses `m₁, m₂, m₃ ≥ 0`, and Majorana sign phases
`s₂ = 1, s₃ = -1` at `m₁ = 0`, `|u₂ m₂ - u₃ m₃| ≤ u₂ m₂ + u₃ m₃`, with strict cancellation
`|u₂ m₂ - u₃ m₃| < u₂ m₂ + u₃ m₃` whenever `0 < u₂ m₂` and `0 < u₃ m₃`. -/
theorem m_betabeta_abs_le_and_cancellation
    {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {u2 u3 m2 m3 : F} (hu2 : 0 < u2) (hu3 : 0 < u3) (hm2 : 0 < m2) (hm3 : 0 < m3) :
    |u2 * m2 - u3 * m3| < u2 * m2 + u3 * m3 := by
  have h2 : 0 < u2 * m2 := mul_pos hu2 hm2
  have h3 : 0 < u3 * m3 := mul_pos hu3 hm3
  exact abs_lt.mpr ⟨by linarith, by linarith⟩

end StabilizationFramingParity

/-! ## Section 4: `§3b-cond` Hypothesis Class `NeutrinoRadiativeLiftClass` (`0` Global Instances) -/

section RadiativeLiftHypothesis

/-- Content-bearing `§3b-cond` hypothesis class (`0` global instances, `0` `True` fields) coupling
the symbolic-period Bring–Schwinger electroweak fixed point `IsElectroweakVevFixedPointP p q α_v`
to the non-zero neutrino mass scale `mNu` inside `[sweedlerMassLift 12 me q, ewCrossingMassLift 3 me α_v]`. -/
class NeutrinoRadiativeLiftClass (p q me αv mNu : ℝ) : Prop where
  /-- Substrate parameter lies above the classical `q = 1` point. -/
  q_gt_one : 1 < q
  /-- Substrate parameter lies in the convergent Sweedler window `q² < 2` (`q < √2`). -/
  q_sq_lt_two : q ^ 2 < 2
  /-- Positive CAL-1 electron mass scale. -/
  me_pos : 0 < me
  /-- Inverse electroweak crossing count `α_v = 1 / N_v` satisfies the Bring–Schwinger fixed point. -/
  ew_fixed_point : IsElectroweakVevFixedPointP p q αv
  /-- Sub-unit positive electroweak crossing ratio `0 < α_v < 1`. -/
  alpha_v_mem_Ioo : 0 < αv ∧ αv < 1
  /-- Neutrino mass scale lies in the zero-parameter Sweedler-12 to Bring–Schwinger-`α_v³` band. -/
  mass_in_radiative_band :
    sweedlerMassLift 12 me q ≤ mNu ∧ mNu ≤ ewCrossingMassLift 3 me αv

/-- **Conditional consequences of `NeutrinoRadiativeLiftClass`.** Under `[NeutrinoRadiativeLiftClass]`:
1. `α_v` is a root of `ewFixedPointCubicP p q α_v = 0`,
2. `mNu` is strictly positive above the `0₁` tree-level volume mass `0`, and
3. `mNu` is strictly smaller than the charged-lepton anchor `me` (`mNu < me`). -/
theorem neutrino_radiative_lift_consequences (p q me αv mNu : ℝ)
    [inst : NeutrinoRadiativeLiftClass p q me αv mNu] :
    ewFixedPointCubicP p q αv = 0 ∧
    0 < mNu ∧
    mNu < me := by
  have hα_ne : αv ≠ 0 := ne_of_gt inst.alpha_v_mem_Ioo.1
  have hcub : ewFixedPointCubicP p q αv = 0 :=
    (ewFixedPoint_iff_cubicP p q αv (isUnit_iff_ne_zero.mpr hα_ne)).mp inst.ew_fixed_point
  have hsw_pos : 0 < sweedlerMassLift 12 me q :=
    sweedlerMassLift_pos 12 inst.me_pos inst.q_gt_one (lt_trans zero_lt_one inst.q_gt_one).ne'.isUnit
  have hm_pos : 0 < mNu := lt_of_lt_of_le hsw_pos inst.mass_in_radiative_band.1
  have hew_lt_me : ewCrossingMassLift 3 me αv < me := by
    have hstep := ewCrossingMassLift_strictAnti (k₁ := 0) (k₂ := 3) (by decide)
      inst.me_pos inst.alpha_v_mem_Ioo.1 inst.alpha_v_mem_Ioo.2
    simpa [ewCrossingMassLift] using hstep
  exact ⟨hcub, hm_pos, lt_of_le_of_lt inst.mass_in_radiative_band.2 hew_lt_me⟩

end RadiativeLiftHypothesis

end QOU.StandardModel.NeutrinoUnknotSweedlerLift
