/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# What an electron reads of a photon

The photon is `γ = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹` and the electron is `Δ = σ₀ σ₁ σ₀`, joined on the
same three strands. The reading is a linear trace `τ` with `τ (x y) = τ (y x)`. A central element `t`
stands for the full turn of the joined strands; take `t = 1` for the reading without it.

* `electron_reads`: the reading is `(1 + φ₀₁) τ(tΔ) + (φ₀ + φ₁) τ(tΔσ₀)`. So the electron reads two
  numbers of the photon, `1 + φ₀₁` and `φ₀ + φ₁`. It cannot tell the photon vertex `σ₀σ₁⁻¹` from the
  empty photon, nor `σ₀` from `σ₁`.
* `electron_same_reading`: two photons with those two numbers equal read the same.
* `electron_unread_iff`: when the photon reads like the empty one.
* `trace_delta`, `trace_delta_mul`: the two traces, for a Markov trace and the Hecke relation.

No measured value enters.
-/

namespace QOU.ElectronReading

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The photon, with `bi` the inverse of `b`. -/
def photon (a b bi : A) (φ₀ φ₁ φ₀₁ : R) : A := 1 + φ₀ • a + φ₁ • b + φ₀₁ • (a * bi)

/-- `Δ σ₀ = σ₁ Δ`. -/
theorem delta_mul {a b : A} (h : a * b * a = b * a * b) : a * b * a * a = b * (a * b * a) := by
  conv_lhs => rw [h]
  noncomm_ring

variable (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x))
include hτ

/-- Inserting the photon vertex into the electron changes nothing that is read. -/
theorem vertex_unread {a b bi t : A} (h : a * b * a = b * a * b) (hb : bi * b = 1)
    (ht : ∀ x, t * x = x * t) : τ (t * (a * b * a) * (a * bi)) = τ (t * (a * b * a)) := by
  have e : t * (a * b * a) * (a * bi) = b * (t * (a * b * a)) * bi := by
    calc t * (a * b * a) * (a * bi) = t * (a * b * a * a) * bi := by noncomm_ring
      _ = (t * b) * (a * b * a) * bi := by rw [delta_mul h]; noncomm_ring
      _ = b * (t * (a * b * a)) * bi := by rw [ht b]; noncomm_ring
  rw [e, hτ, ← mul_assoc, hb, one_mul]

/-- The two single crossings read the same. -/
theorem letters_same {a b t : A} (h : a * b * a = b * a * b) (ht : ∀ x, t * x = x * t) :
    τ (t * (a * b * a) * b) = τ (t * (a * b * a) * a) := by
  have e : b * (t * (a * b * a)) = t * (a * b * a) * a := by
    rw [← mul_assoc, ← ht b, mul_assoc, ← delta_mul h, mul_assoc t]
  rw [hτ, e]

/-- **What the electron reads.** -/
theorem electron_reads {a b bi t : A} (h : a * b * a = b * a * b) (hb : bi * b = 1)
    (ht : ∀ x, t * x = x * t) (φ₀ φ₁ φ₀₁ : R) :
    τ (t * (a * b * a) * photon a b bi φ₀ φ₁ φ₀₁)
      = (1 + φ₀₁) * τ (t * (a * b * a)) + (φ₀ + φ₁) * τ (t * (a * b * a) * a) := by
  simp only [photon, mul_add, mul_one, mul_smul_comm, map_add, map_smul, smul_eq_mul,
    vertex_unread τ hτ h hb ht, letters_same τ hτ h ht]
  ring

/-- Photons with the same `1 + φ₀₁` and the same `φ₀ + φ₁` look the same to the electron. -/
theorem electron_same_reading {a b bi t : A} (h : a * b * a = b * a * b) (hb : bi * b = 1)
    (ht : ∀ x, t * x = x * t) {φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R} (h1 : φ₀₁ = ψ₀₁) (h2 : φ₀ + φ₁ = ψ₀ + ψ₁) :
    τ (t * (a * b * a) * photon a b bi φ₀ φ₁ φ₀₁)
      = τ (t * (a * b * a) * photon a b bi ψ₀ ψ₁ ψ₀₁) := by
  rw [electron_reads τ hτ h hb ht, electron_reads τ hτ h hb ht, h1, h2]

/-- The photon is unread by the electron exactly when its two numbers cancel. -/
theorem electron_unread_iff {a b bi t : A} (h : a * b * a = b * a * b) (hb : bi * b = 1)
    (ht : ∀ x, t * x = x * t) (φ₀ φ₁ φ₀₁ : R) :
    τ (t * (a * b * a) * photon a b bi φ₀ φ₁ φ₀₁) = τ (t * (a * b * a)) ↔
      φ₀₁ * τ (t * (a * b * a)) + (φ₀ + φ₁) * τ (t * (a * b * a) * a) = 0 := by
  rw [electron_reads τ hτ h hb ht, ← sub_eq_zero]
  constructor <;> intro e <;> linear_combination e

/-- The electron's own trace: `z (h z + 1)`, from the Hecke relation `σ² = hσ + 1` and the two Markov
rules `τ σ₀ = z`, `τ (x σ₁) = z τ x` for `x` in `σ₀`. -/
theorem trace_delta {a b : A} {c z : R} (h2 : a * a = c • a + 1) (ha : τ a = z)
    (hb1 : τ b = z) (hab : τ (a * b) = z * τ a) : τ (a * b * a) = z * (c * z + 1) := by
  rw [hτ, ← mul_assoc, h2, add_mul, one_mul, smul_mul_assoc, map_add, map_smul, hab, ha, hb1,
    smul_eq_mul]
  ring

/-- The electron with one more crossing: `z ((c² + 1) z + c)`. -/
theorem trace_delta_mul {a b : A} {c z : R} (h2 : a * a = c • a + 1) (ha : τ a = z)
    (hb1 : τ b = z) (hab : τ (a * b) = z * τ a) :
    τ (a * b * a * a) = z * ((c ^ 2 + 1) * z + c) := by
  have h3 : a * (a * a) = (c ^ 2 + 1) • a + c • (1 : A) := by
    rw [h2, mul_add, mul_smul_comm, h2, mul_one, smul_add, smul_smul, add_smul, one_smul, pow_two]
    abel
  have e : τ (a * b * a * a) = τ (a * (a * a) * b) := by
    rw [show a * b * a * a = (a * b) * (a * a) by noncomm_ring, hτ]
    congr 1; noncomm_ring
  rw [e, h3, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, map_add, map_smul, map_smul, hab, ha,
    hb1, smul_eq_mul, smul_eq_mul]
  ring

omit hτ in
/-- At `c = q - q⁻¹` and `z = q³/(q² + 1)` the two traces are `q³(q⁴+1)/(q²+1)²` and
`q²(q⁶+q²-1)/(q²+1)²`. As functions of `q` they have degree 3 and 4. -/
theorem values {K : Type*} [Field K] (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    let c := q - q⁻¹
    let z := q ^ 3 / (q ^ 2 + 1)
    z * (c * z + 1) = q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 ∧
      z * ((c ^ 2 + 1) * z + c) = q ^ 2 * (q ^ 6 + q ^ 2 - 1) / (q ^ 2 + 1) ^ 2 := by
  constructor <;> field_simp <;> ring

/-- **The electron joined to a photon** (`prop:electron-photon-reading`): the reading, the two pairs
of terms that read the same, and when two photons read the same. -/
theorem electron_reading_statement {a b bi t : A} (h : a * b * a = b * a * b) (hb : bi * b = 1)
    (ht : ∀ x, t * x = x * t) :
    (∀ φ₀ φ₁ φ₀₁ : R, τ (t * (a * b * a) * photon a b bi φ₀ φ₁ φ₀₁)
      = (1 + φ₀₁) * τ (t * (a * b * a)) + (φ₀ + φ₁) * τ (t * (a * b * a) * a)) ∧
    τ (t * (a * b * a) * (a * bi)) = τ (t * (a * b * a)) ∧
    τ (t * (a * b * a) * b) = τ (t * (a * b * a) * a) ∧
    (∀ φ₀ φ₁ φ₀₁ ψ₀ ψ₁ : R, φ₀ + φ₁ = ψ₀ + ψ₁ →
      τ (t * (a * b * a) * photon a b bi φ₀ φ₁ φ₀₁)
        = τ (t * (a * b * a) * photon a b bi ψ₀ ψ₁ φ₀₁)) :=
  ⟨electron_reads τ hτ h hb ht, vertex_unread τ hτ h hb ht, letters_same τ hτ h ht,
    fun _ _ _ _ _ e => electron_same_reading τ hτ h hb ht rfl e⟩

omit hτ in
/-- **The two numbers of the electron** (`prop:electron-reading-values`), for a Markov trace on the
Hecke algebra with parameter `z = q³/(q² + 1)`. -/
theorem electron_values {K B : Type*} [Field K] [Ring B] [Algebra K B] (tr : B →ₗ[K] K)
    (htr : ∀ x y, tr (x * y) = tr (y * x)) (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) {a b : B}
    (h2 : a * a = (q - q⁻¹) • a + 1) (ha : tr a = q ^ 3 / (q ^ 2 + 1))
    (hb : tr b = q ^ 3 / (q ^ 2 + 1)) (hab : tr (a * b) = q ^ 3 / (q ^ 2 + 1) * tr a) :
    tr (a * b * a) = q ^ 3 * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 ∧
      tr (a * b * a * a) = q ^ 2 * (q ^ 6 + q ^ 2 - 1) / (q ^ 2 + 1) ^ 2 := by
  have hv := values q hq hq2
  exact ⟨(trace_delta tr htr h2 ha hb hab).trans hv.1, (trace_delta_mul tr htr h2 ha hb hab).trans hv.2⟩

end QOU.ElectronReading
