import QOU.Core.AetherParameterAlgebra
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith

/-!
# Existence of the aether deformation parameter

Content block `thm:aether-parameter-exists`. The algebra is in
`QOU.Core.AetherParameterAlgebra`; this file states the theorem. The braiding
`T = c_{V,V}` is an element of an `R`-algebra `E`, `R = End(𝟙)`, satisfying the
quadratic relation from Step 1 of the narrative proof.
-/

namespace QOU.AetherParameterAlgebra

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- **Aether deformation parameter exists.** With Hecke normalisation `λ₊λ₋ = −1` and
`q := λ₊` a unit, the braiding satisfies `(T − q)(T + q⁻¹) = 0`; if `T² ≠ 1`
then `q² ≠ 1`, so `q ≠ ±1`; and the inverse braiding has parameter `q⁻¹`. -/
theorem aether_parameter_exists (T : Eˣ) (lp lm : R) (q : Rˣ) (hq : lp = q)
    (hprod : lp * lm = -1)
    (h : ((T : E) - algebraMap R E lp) * ((T : E) - algebraMap R E lm) = 0)
    (hT : (T : E) * T ≠ 1) :
    ((T : E) - algebraMap R E q) * (T + algebraMap R E ↑q⁻¹) = 0 ∧ (q : R) ^ 2 ≠ 1 ∧
      ((↑T⁻¹ : E) - algebraMap R E ↑q⁻¹) * (↑T⁻¹ + algebraMap R E ↑q⁻¹⁻¹) = 0 := by
  have hh := hecke_of_eigenvalues (T : E) lp lm q hq hprod h
  exact ⟨hh, sq_ne_one_of_braid_sq_ne_one (T : E) q hh hT, hecke_inv T q hh⟩

/-- A positive real `q ≠ 1` is not a root of unity. -/
theorem not_root_of_unity {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 0 < q)
    (h1 : q ≠ 1) {k : ℕ} (hk : k ≠ 0) : q ^ k ≠ 1 :=
  fun h => h1 ((pow_eq_one_iff_of_nonneg hq.le hk).mp h)

/-- For positive `q ≠ 1`, exactly one of `q`, `q⁻¹` exceeds `1`. -/
theorem one_lt_or_one_lt_inv {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 0 < q)
    (h1 : q ≠ 1) : (1 < q ∧ ¬ 1 < q⁻¹) ∨ (1 < q⁻¹ ∧ ¬ 1 < q) := by
  rcases lt_or_gt_of_ne h1 with h | h
  · right; exact ⟨(one_lt_inv₀ hq).mpr h, not_lt.mpr h.le⟩
  · left; exact ⟨h, not_lt.mpr (inv_le_one_of_one_le₀ h.le)⟩

/-- **Archimedean clauses.** A positive real parameter `q ≠ 1` is not a root
of unity, and exactly one of `q`, `q⁻¹` exceeds `1`. -/
theorem aether_parameter_exists_archimedean {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {q : K} (hq : 0 < q) (h1 : q ≠ 1) :
    (∀ k : ℕ, k ≠ 0 → q ^ k ≠ 1) ∧ ((1 < q ∧ ¬ 1 < q⁻¹) ∨ (1 < q⁻¹ ∧ ¬ 1 < q)) :=
  ⟨fun _ hk => not_root_of_unity hq h1 hk, one_lt_or_one_lt_inv hq h1⟩

/-- **Bundled statement of `thm:aether-parameter-exists`.** Let the braiding `T` be a unit of an
`R`-algebra `E` with `T² ≠ 1`, satisfying the quadratic relation `(T − λ₊)(T − λ₋) = 0` with
Hecke normalisation `λ₊λ₋ = −1`, and let `q := λ₊` be a unit. Then `T` satisfies the Hecke relation
for `q`, `q² ≠ 1`, and `T⁻¹` satisfies the Hecke relation for `q⁻¹`. If `R` embeds into an ordered
field `K` by `φ` with `φ q > 0`, then `q` is not a root of unity in `R`, `φ (q⁻¹) = (φ q)⁻¹`, and
exactly one of `φ q`, `(φ q)⁻¹` exceeds `1`. -/
theorem aether_parameter_exists_statement (T : Eˣ) (lp lm : R) (q : Rˣ) (hq : lp = q)
    (hprod : lp * lm = -1)
    (h : ((T : E) - algebraMap R E lp) * ((T : E) - algebraMap R E lm) = 0)
    (hT : (T : E) * T ≠ 1) :
    (((T : E) - algebraMap R E q) * (T + algebraMap R E ↑q⁻¹) = 0 ∧ (q : R) ^ 2 ≠ 1 ∧
      ((↑T⁻¹ : E) - algebraMap R E ↑q⁻¹) * (↑T⁻¹ + algebraMap R E ↑q⁻¹⁻¹) = 0) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (φ : R →+* K),
      Function.Injective φ → 0 < φ q →
        (∀ k : ℕ, k ≠ 0 → (q : R) ^ k ≠ 1) ∧ φ ↑q⁻¹ = (φ q)⁻¹ ∧
        ((1 < φ q ∧ ¬ 1 < (φ q)⁻¹) ∨ (1 < (φ q)⁻¹ ∧ ¬ 1 < φ q))) := by
  obtain ⟨hh, hq2, hinv⟩ := aether_parameter_exists T lp lm q hq hprod h hT
  refine ⟨⟨hh, hq2, hinv⟩, ?_⟩
  intro K _ _ _ φ hφ hpos
  have hne : φ q ≠ 1 := by
    intro h1
    apply hq2
    apply hφ
    rw [map_pow, h1, one_pow, map_one]
  obtain ⟨hroot, hside⟩ := aether_parameter_exists_archimedean hpos hne
  have hinvφ : φ ↑q⁻¹ = (φ q)⁻¹ := by
    have hmul : φ q * φ ↑q⁻¹ = 1 := by rw [← map_mul, Units.mul_inv, map_one]
    exact (eq_inv_of_mul_eq_one_right hmul)
  refine ⟨fun k hk hqk => hroot k hk ?_, hinvφ, hside⟩
  rw [← map_pow, hqk, map_one]

-- Ref: [kassel1995] Hecke normalisation of the braiding
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/substrate-parameter-exists.ts
end QOU.AetherParameterAlgebra
