/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import TwistedFrobeniusHopf.SweedlerFrobenius

/-!
# Sweedler's antipode is built from its Frobenius form and integral

Collins–Duncan, *Hopf–Frobenius algebras and a simpler Drinfeld double* (QPL 2019,
arXiv:1905.00797), building on Larson–Sweedler and Radford: in a finite-dimensional Hopf algebra
the integral `Λ` and the Frobenius form `λ` with `λ(Λ) = 1` determine the antipode,

  `S(a) = ∑ Λ₍₁₎ λ(a Λ₍₂₎)`,

so the Hopf antipode is the composite of the two Frobenius dualities.  This file checks it on
Sweedler's `H₄` (where `S² ≠ id`, so the formula is not the group-algebra triviality), over any
commutative ring:

* `isLeftIntegral_Λ`: `Λ = X + G X` satisfies `h Λ = ε(h) Λ` on the generators;
* `frob_Λ`: `λ(Λ) = 1`, with `λ = frob` the coefficient of `G X` (`SweedlerFrobenius`);
* `comul_Λ`: `Δ Λ = X ⊗ 1 + G ⊗ X + G X ⊗ G + 1 ⊗ G X`;
* `antipode_eq_frobenius`: `S(a) = λ(a) X + λ(a X) G + λ(a G) G X + λ(a G X) 1` for every `a`,
  which is `∑ Λ₍₁₎ λ(a Λ₍₂₎)` read off `comul_Λ`.

No `sorry`; no empirical input.
-/

namespace QOU.LiftingDescent.Sweedler

variable (k : Type*) [CommRing k]

/-- The integral `Λ = X + G X`. -/
noncomputable def Λ : Sweedler k := X k + G k * X k

theorem isLeftIntegral_Λ :
    G k * Λ k = counit (G k) • Λ k ∧ X k * Λ k = counit (X k) • Λ k := by
  refine ⟨?_, ?_⟩
  · simp only [Λ, counit_G, one_smul, mul_add, G_mul_GX]; abel
  · simp only [Λ, counit_X, zero_smul, mul_add, X_mul_X, X_mul_GX, add_zero]

theorem frob_Λ : frob k (Λ k) = 1 := by
  simp [Λ, frob_X, frob_GX]

theorem comul_Λ : comul (Λ k) =
    X k ⊗ₜ[k] 1 + G k ⊗ₜ[k] X k + (G k * X k) ⊗ₜ[k] G k + 1 ⊗ₜ[k] (G k * X k) := by
  simp only [Λ, map_add, map_mul, comul_G, comul_X, mul_add, Algebra.TensorProduct.tmul_mul_tmul,
    mul_one, G_mul_G]
  abel

/-- The right-hand side `a ↦ ∑ Λ₍₁₎ λ(a Λ₍₂₎)` as a linear map. -/
noncomputable def frobAntipode : Sweedler k →ₗ[k] Sweedler k :=
  (frob k).smulRight (X k) + (frob k ∘ₗ LinearMap.mulRight k (X k)).smulRight (G k) +
    (frob k ∘ₗ LinearMap.mulRight k (G k)).smulRight (G k * X k) +
    (frob k ∘ₗ LinearMap.mulRight k (G k * X k)).smulRight 1

/-- **Collins–Duncan on `H₄`: the antipode is the Frobenius composite.** -/
theorem antipode_eq_frobenius : antipode k = frobAntipode k := by
  apply LinearMap.ext_on (span_basisSet k)
  intro a ha
  simp only [basisSet, Set.mem_insert_iff, Set.mem_singleton_iff] at ha
  rcases ha with rfl | rfl | rfl | rfl <;>
    simp [frobAntipode, frob_one, frob_G, frob_X, frob_GX, G_mul_G, X_mul_X, X_mul_G,
      G_mul_GX, antipode_mul, mul_assoc]

/-- **`S² = Ad(G)`, not the identity.**  `S²(a) = G a G` for every `a`; in particular
`S²(X) = −X`.  So `H₄` violates antipode axiom 5 of `def:frobenius-hopf-aether` (`S ∘ S = id`),
as every q-deformed finite Hopf algebra does (Radford: `S⁴` is conjugation by the modular
elements). -/
theorem antipode_sq_eq_conj (a : Sweedler k) :
    antipode k (antipode k a) = G k * a * G k := by
  have h : (antipode k ∘ₗ antipode k) =
      (LinearMap.mulLeft k (G k) ∘ₗ LinearMap.mulRight k (G k)) := by
    apply LinearMap.ext_on (span_basisSet k)
    intro a ha
    simp only [basisSet, Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    rcases ha with rfl | rfl | rfl | rfl <;>
      simp [G_mul_G, X_mul_G, G_mul_GX, GX_mul_G, antipode_mul, mul_assoc]
  have := LinearMap.congr_fun h a
  simpa [mul_assoc] using this

theorem antipode_sq_X : antipode k (antipode k (X k)) = -X k := by
  rw [antipode_sq_eq_conj, GX_mul_G]

end QOU.LiftingDescent.Sweedler
