/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.MuonBlochRelation
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors

/-!
# QOU.MassTheory.MuonConeBlochMass — the cone-sum Bloch mass satisfies the restated premise

Owner card 2026-12-15 ("Cone-sum Bloch mass, as a theorem", thread "Restate the muon premise
pre-archimedean"). Companion to `QOU.MassTheory.MuonBlochRelation`.

The connector `g = μe⁻¹` has monodromy the cat map `RL`, whose invariant cone in the fibre homology
is `ℕ² ⊂ H₁ = ℤ²` (`rem:hbar-square-cone-jackson`, `QOU.MassTheory.ConeJacksonVolume`). Weight a
class `γ` of the cone by the horizontal coupling `p^{|γ|₁}`, `p = q⁻¹`. Here the sum over the cone is
taken in the `p`-adic sense, in power series, with no archimedean limit:

* `coneSeries R = (Σ pⁿ)² ∈ R⟦p⟧`, and `coeff_coneSeries`: its `n`-th coefficient is `n + 1`, the
  number of `γ ∈ ℕ²` with `|γ|₁ = n`. So `coneSeries` is the cone sum `Σ_{γ ∈ ℕ²} p^{|γ|₁}`.
* `one_sub_X_sq_mul_coneSeries`: `(1 − p)² · coneSeries = 1`. The cone sum is `ħ_q⁻²`, exactly.
* `coneBlochMass_relation`: in any ring `K` that receives `R⟦p⟧` with `p ↦ q⁻¹` (a `q⁻¹`-adic
  completion), the **cone-sum Bloch mass** `μ_cone = (cone sum) · m_e · ι(2[ζ])` satisfies
  `MuonBlochRelation`, and `ħ_q` is a unit there. The premise thus holds for `μ_cone`; what stays a
  hypothesis is the identification of the muon mass with `μ_cone`.
* `coneBlochMass_model`: such a `K` exists and is nontrivial: the localisation of `ℤ⟦p⟧` at `p`
  (formal Laurent series in `q⁻¹`), with `q = p⁻¹`.

Ring-first throughout: no `ℝ`, no limits, division only through `Ring.inverse`. No measured value.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-/

namespace QOU.MassTheory.MuonRelation

open PowerSeries QOU.Archimedean.PreArchimedeanBloch

section Cone

variable (R : Type*) [CommRing R]

/-- The geometric series `Σ pⁿ`. -/
noncomputable def geomSeries : R⟦X⟧ := invUnitsSub 1

theorem one_sub_X_mul_geomSeries : (1 - X) * geomSeries R = 1 := by
  have h := invUnitsSub_mul_sub (1 : Rˣ)
  rw [mul_comm]; simpa [geomSeries] using h

theorem coeff_geomSeries (n : ℕ) : coeff n (geomSeries R) = 1 := by
  simp [geomSeries, coeff_invUnitsSub]

/-- **The cone sum** `Σ_{(a,b) ∈ ℕ²} p^{a+b}`, as the square of the geometric series. -/
noncomputable def coneSeries : R⟦X⟧ := geomSeries R * geomSeries R

/-- The `n`-th coefficient of the cone sum is `n + 1`: the number of cone classes of length `n`. -/
theorem coeff_coneSeries (n : ℕ) : coeff n (coneSeries R) = n + 1 := by
  rw [coneSeries, coeff_mul]
  simp [coeff_geomSeries, Finset.Nat.card_antidiagonal]

/-- **The cone sum is `ħ_q⁻²`:** `(1 − p)² · Σ_{γ ∈ ℕ²} p^{|γ|₁} = 1`. -/
theorem one_sub_X_sq_mul_coneSeries : (1 - X) ^ 2 * coneSeries R = 1 := by
  have h := one_sub_X_mul_geomSeries R
  calc (1 - X) ^ 2 * coneSeries R
      = ((1 - X) * geomSeries R) * ((1 - X) * geomSeries R) := by rw [coneSeries]; ring
    _ = 1 := by rw [h, one_mul]

end Cone

section Mass

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
variable {K : Type*} [CommRing K] {E : Type*} [CommRing E] [Algebra K E]
variable {R : Type*} [CommRing R]

/-- In a ring receiving `R⟦p⟧` with `p ↦ q⁻¹`, `ħ_q` is the image of `1 − p`. -/
theorem hbarQ_eq_map (φ : R⟦X⟧ →+* K) {q : K} (hp : φ X = Ring.inverse q) :
    hbarQ q = φ (1 - X) := by
  rw [map_sub, map_one, hp]; rfl

/-- `ħ_q` is a unit there, with inverse the image of the geometric series. -/
theorem hbarQ_isUnit_of_map (φ : R⟦X⟧ →+* K) {q : K} (hp : φ X = Ring.inverse q) :
    IsUnit (hbarQ q) := by
  rw [hbarQ_eq_map φ hp]
  exact IsUnit.of_mul_eq_one (φ (geomSeries R)) (by rw [← map_mul, one_sub_X_mul_geomSeries, map_one])

/-- **The cone-sum Bloch mass satisfies the restated muon premise.** With
`μ_cone = (Σ_{γ ∈ ℕ²} q^{−|γ|₁}) · m_e · ι(2[ζ])`, the cone sum evaluated through `φ`. -/
theorem coneBlochMass_relation (φ : R⟦X⟧ →+* K) {q mE : K} (hp : φ X = Ring.inverse q)
    {ζ : F} (hζ : ζ ^ 2 - ζ + 1 = 0) (ι : PreBloch F →+ E) :
    MuonBlochRelation q mE ζ ι (algebraMap K E (φ (coneSeries R) * mE) * ι (fig8Class ζ)) where
  hbar_unit := hbarQ_isUnit_of_map φ hp
  phi6 := hζ
  relation := by
    have h1 : hbarQ q ^ 2 * φ (coneSeries R) = 1 := by
      rw [hbarQ_eq_map φ hp, ← map_pow, ← map_mul, one_sub_X_sq_mul_coneSeries, map_one]
    rw [← mul_assoc, ← map_mul, ← mul_assoc, h1, one_mul]

/-- **A model.** `K = ℤ⟦p⟧[p⁻¹]` (formal Laurent series in `q⁻¹`) with `q = p⁻¹` and `φ` the
localisation map is nontrivial and satisfies `φ p = q⁻¹`. -/
theorem coneBlochMass_model :
    ∃ (q : Localization.Away (X : ℤ⟦X⟧)),
      (algebraMap ℤ⟦X⟧ (Localization.Away (X : ℤ⟦X⟧)) X = Ring.inverse q) ∧
      Nontrivial (Localization.Away (X : ℤ⟦X⟧)) := by
  refine ⟨IsLocalization.Away.invSelf (X : ℤ⟦X⟧), ?_, ?_⟩
  · have h : IsLocalization.Away.invSelf (X : ℤ⟦X⟧) *
        algebraMap ℤ⟦X⟧ (Localization.Away (X : ℤ⟦X⟧)) X = 1 := by
      rw [mul_comm]; exact IsLocalization.Away.mul_invSelf X
    have hu : IsUnit (IsLocalization.Away.invSelf (X : ℤ⟦X⟧) :
        Localization.Away (X : ℤ⟦X⟧)) := IsUnit.of_mul_eq_one (a := _) _ h
    calc algebraMap ℤ⟦X⟧ (Localization.Away (X : ℤ⟦X⟧)) X
        = Ring.inverse (IsLocalization.Away.invSelf (X : ℤ⟦X⟧)) *
            (IsLocalization.Away.invSelf (X : ℤ⟦X⟧) *
              algebraMap ℤ⟦X⟧ (Localization.Away (X : ℤ⟦X⟧)) X) := by
          rw [← mul_assoc, Ring.inverse_mul_cancel _ hu, one_mul]
      _ = _ := by rw [h, mul_one]
  · have hinj : Function.Injective (algebraMap ℤ⟦X⟧ (Localization.Away (X : ℤ⟦X⟧))) :=
      IsLocalization.injective (Localization.Away (X : ℤ⟦X⟧))
        (powers_le_nonZeroDivisors_of_noZeroDivisors X_ne_zero)
    exact hinj.nontrivial

end Mass

section Bundled

universe u

/-- **Bundled statement of `prop:muon-cone-bloch-mass`.** Over any commutative ring `R`, with
`coneSeries R = (∑ pⁿ)² ∈ R⟦p⟧`:
1. (*Counting.*) For every `n : ℕ`, the coefficient of `pⁿ` in `coneSeries R` is `n + 1`, equal to
   the cardinality `(Finset.antidiagonal n).card` of `{γ ∈ ℕ² | |γ|₁ = n}`.
2. (*Inverse square of `ħ_q`.*) `(1 - p)² · coneSeries R = 1` in `R⟦p⟧`.
3. (*Cone-sum Bloch mass.*) For every commutative ring `K` with `φ : R⟦p⟧ →+* K` sending
   `p ↦ q⁻¹`, commutative `K`-algebra `E`, `mE : K`, sixth-cyclotomic root `ζ ∈ F`
   (`ζ² - ζ + 1 = 0`), and additive map `ι : PreBloch F →+ E`, `ħ_q = 1 - q⁻¹` is a unit of `K`
   and `μ_cone = φ(C(p)) · mE · ι(2[ζ])` satisfies `MuonBlochRelation q mE ζ ι μ_cone`
   (`ħ_q² · μ_cone = mE · ι(2[ζ])`).
4. (*Existence of such a ring.*) `K = ℤ⟦p⟧[p⁻¹]` (`Localization.Away (X : ℤ⟦X⟧)`) is a nontrivial
   ring into which `ℤ⟦p⟧` embeds injectively, with `q = p⁻¹` satisfying
   `algebraMap ℤ⟦X⟧ K X = Ring.inverse q`. -/
theorem muon_cone_bloch_mass (R : Type u) [CommRing R] :
    (∀ n : ℕ, coeff n (coneSeries R) = n + 1 ∧ (Finset.antidiagonal n).card = n + 1) ∧
    (1 - X) ^ 2 * coneSeries R = 1 ∧
    (∀ {K E F : Type u} [CommRing K] [CommRing E] [Algebra K E]
      [CommRing F] [Nontrivial F] [DecidableEq F]
      (φ : R⟦X⟧ →+* K) {q mE : K}, φ X = Ring.inverse q →
      ∀ {ζ : F}, ζ ^ 2 - ζ + 1 = 0 → ∀ (ι : PreBloch F →+ E),
      IsUnit (hbarQ q) ∧
        MuonBlochRelation q mE ζ ι
          (algebraMap K E (φ (coneSeries R) * mE) * ι (fig8Class ζ))) ∧
    (∃ (q : Localization.Away (X : ℤ⟦X⟧)),
      Function.Injective (algebraMap ℤ⟦X⟧ (Localization.Away (X : ℤ⟦X⟧))) ∧
      algebraMap ℤ⟦X⟧ (Localization.Away (X : ℤ⟦X⟧)) X = Ring.inverse q ∧
      Nontrivial (Localization.Away (X : ℤ⟦X⟧))) := by
  refine ⟨fun n => ⟨coeff_coneSeries R n, Finset.Nat.card_antidiagonal n⟩,
    one_sub_X_sq_mul_coneSeries R, ?_, ?_⟩
  · intro K E F _ _ _ _ _ _ φ q mE hp ζ hζ ι
    exact ⟨hbarQ_isUnit_of_map φ hp, coneBlochMass_relation φ hp hζ ι⟩
  obtain ⟨q, hq, hnt⟩ := coneBlochMass_model
  refine ⟨q, ?_, hq, hnt⟩
  exact IsLocalization.injective (Localization.Away (X : ℤ⟦X⟧))
    (powers_le_nonZeroDivisors_of_noZeroDivisors X_ne_zero)

end Bundled

end QOU.MassTheory.MuonRelation
