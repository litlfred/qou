import CompactQuantumMetrics.OqSU2HaarBiinvariant
import HeckeTemperleyLieb.TLRectFibreFull

/-!
# Every finite free `O_p(SU(2))`-comodule is cut out of tensor powers by Temperley–Lieb (M9b)

Plan `docs/audits/2026-12-07-karoubi-tl-plan.md`, row M9. M9a
(`KaroubiTLEquivalence.lean`) identifies `Karoubi (TLCat K δ)` with the Karoubi envelope of the
category `TPComod K p` of tensor powers `(K²)^{⊗n}` and their comodule maps. M9b asks that every
finite comodule be a summand of a sum of tensor powers, so that nothing outside the (additive)
Karoubi envelope of `TLCat` is missed.

`CompactQuantumMetrics/OqSU2HaarBiinvariant.lean` proves the comodule side: with the bi-invariant
Haar functional and the antipode, every corepresentation `C` of `O_p(SU(2))` on a finite free
module is a comodule retract of `⊕_b (K²)^{⊗N_b}` (`exists_tpow_retract_haar`). This file
translates the retraction into Temperley–Lieb language.

## Why the translation is direct

The two files state the comodule property in the same words. `IsComod A M F` of M8 says
`F · M^{⊗n} = M^{⊗m} · F` entrywise on the word basis (`isComod_iff`); `IsCoMap C D T` of the Haar
file says `T · C = D · T` entrywise. With `M = oqMatrix p` and `C = D = tpow (fund p) _` they are
the same equations (`isComod_iff_isCoMap`), since `oqMatrix p` and `fund p` are the same four
generators (`oqMatrix_eq_fund`). The entries are elements of the noncommutative algebra
`O_p(SU(2))`, never reordered.

## Main statement

`exists_tl_idempotent`: let `q` be a unit, `δ = −(q + q⁻¹)`, `p = q⁻¹`, every Chebyshev number
`[k + 1]` a unit and every `p^n − 1` (`n > 0`) a unit. For every corepresentation `C` of
`O_p(SU(2))` on a finite free `K`-module there are finitely many strand counts `N_b` and comodule
maps `I_b : C → (K²)^{⊗N_b}`, `P_b : (K²)^{⊗N_b} → C` with `∑_b P_b ∘ I_b = id`, and every block
`I_b ∘ P_{b'}` of the idempotent `I ∘ P` is `ρ(f)` for a morphism `f : N_{b'} → N_b` of `TLCat K δ`
(fullness, `isComod_iff_exists`). So `C` is the image of an idempotent matrix of Temperley–Lieb
morphisms: an object of the Karoubi envelope of the additive envelope of `TLCat K δ`, mapped by
`ρ` to `C`. This is M9 essential surjectivity for finite free comodules.

## Not proved here

* The additive envelope itself and the functor `Karoubi (Mat (TLCat K δ)) ⥤ Comod` as a Mathlib
  equivalence: `TLCat` and `TPComod` have no biproducts in the corpus (see M9a), so the statement
  is given with explicit blocks.
* Finitely generated projective (non-free) comodules over a ring; uniqueness of the decomposition;
  `p_n ↦ V_n` (M10).
* Roots of unity, where no normalised invariant functional exists.

No measured value enters any proof.

-- Ref: [woronowicz1987] [klimyk-schmudgen1997] [larson-sweedler1969]
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory RTL RTL.Assoc QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov Coproduct
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {K : Type u} [CommRing K]

/-- The generating corepresentation of M8 is the fundamental corepresentation of the Haar file:
both are `((α, β), (γ, δ))`. -/
theorem oqMatrix_eq_fund (p : Kˣ) : (oqMatrix p : Fin 2 → Fin 2 → OqSU2 K p) = fund p := by
  funext i j
  fin_cases i <;> fin_cases j <;> rfl

/-- **The two comodule-map predicates agree** on tensor powers: `F` is an `IsComod` map
`(K²)^{⊗n} → (K²)^{⊗m}` exactly when its coefficient array is an `IsCoMap` from `tpow n` to
`tpow m`. Both say `F · u^{⊗n} = u^{⊗m} · F` entrywise. -/
theorem isComod_iff_isCoMap (p : Kˣ) {n m : ℕ}
    (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) :
    IsComod (OqSU2 K p) (oqMatrix p) F ↔
      IsCoMap (tpow (fund p) n) (tpow (fund p) m) (coeff F) := by
  refine (isComod_iff _).trans ?_
  rw [oqMatrix_eq_fund]
  rfl

/-- **M9b in Temperley–Lieb form.** Under the generic hypotheses (`q` a unit, `δ = −(q + q⁻¹)`,
`p = q⁻¹`, every `[k + 1]` and every `p^n − 1`, `n > 0`, a unit), every corepresentation `C` of
`O_p(SU(2))` on a finite free module is a comodule retract of a finite sum of tensor powers
`(K²)^{⊗N_b}`, and every block `I_b ∘ P_{b'}` of the split idempotent is `ρ` of a morphism of
`TLCat K δ`. The retraction comes from averaging with the Haar functional; the TL morphisms from
fullness. -/
theorem exists_tl_idempotent {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {p : Kˣ}
    (hp : (p : K) = Ring.inverse q) (hgen : ∀ n : ℕ, 0 < n → IsUnit ((p : K) ^ n - 1))
    (hg : ∀ k : ℕ, IsUnit (qint δ (k + 1))) {ι : Type u} [Fintype ι] [DecidableEq ι]
    {C : ι → ι → OqSU2 K p} (hC : IsCorep p C) :
    ∃ (β : Type u) (_ : Fintype β) (N : β → ℕ) (I : ∀ b, (Fin (N b) → Fin 2) → ι → K)
      (P : ∀ b, ι → (Fin (N b) → Fin 2) → K),
      (∀ b, IsCoMap C (tpow (fund p) (N b)) (I b)) ∧
        (∀ b, IsCoMap (tpow (fund p) (N b)) C (P b)) ∧
        (∀ a c, ∑ b, ∑ u, P b a u * I b u c = if a = c then 1 else 0) ∧
        ∀ b b', ∃ f : obj δ (N b') ⟶ obj δ (N b),
          rhoM q f = ofCoeff (fun u u' => ∑ a, I b u a * P b' a u') := by
  obtain ⟨β, _, N, I, P, hI, hP, hPI⟩ := exists_tpow_retract_haar hgen hC
  refine ⟨β, inferInstance, N, I, P, hI, hP, hPI, fun b b' => ?_⟩
  have hcomp : IsCoMap (tpow (fund p) (N b')) (tpow (fund p) (N b))
      (fun u u' => ∑ a, I b u a * P b' a u') := (hP b').comp (hI b)
  have hcomod : IsComod (OqSU2 K p) (oqMatrix p)
      (ofCoeff (fun u u' => ∑ a, I b u a * P b' a u')) := by
    rw [isComod_iff_isCoMap]
    convert hcomp using 1
    funext u u'
    exact coeff_ofCoeff _ u u'
  exact (isComod_iff_exists hq hδ hp (N b') (N b) _).1 hcomod

/-! ## Non-vacuity over `ℚ` at `q = 2` -/

/-- `p = 1/2` is not a root of unity in `ℚ`. -/
theorem half_generic (n : ℕ) (hn : 0 < n) :
    IsUnit (((Units.mk0 (Ring.inverse (2 : ℚ)) (by norm_num) : ℚˣ) : ℚ) ^ n - 1) := by
  refine isUnit_iff_ne_zero.2 (sub_ne_zero.2 (ne_of_lt ?_))
  simp only [Units.val_mk0, Ring.inverse_eq_inv']
  exact pow_lt_one₀ (by norm_num) (by norm_num) hn.ne'

/-- All hypotheses hold over `ℚ` at `q = 2`, and the theorem applies to the fundamental
corepresentation. -/
example : ∃ (β : Type) (_ : Fintype β) (N : β → ℕ) (I : ∀ b, (Fin (N b) → Fin 2) → Fin 2 → ℚ)
      (P : ∀ b, Fin 2 → (Fin (N b) → Fin 2) → ℚ),
      (∀ b, IsCoMap (fund _) (tpow (fund (Units.mk0 (Ring.inverse (2 : ℚ)) (by norm_num)))
        (N b)) (I b)) ∧
        (∀ b, IsCoMap (tpow (fund (Units.mk0 (Ring.inverse (2 : ℚ)) (by norm_num))) (N b))
          (fund _) (P b)) ∧
        (∀ a c, ∑ b, ∑ u, P b a u * I b u c = if a = c then 1 else 0) ∧
        ∀ b b', ∃ f : obj (-((2 : ℚ) + Ring.inverse 2)) (N b') ⟶ obj _ (N b),
          rhoM (2 : ℚ) f = ofCoeff (fun u u' => ∑ a, I b u a * P b' a u') :=
  exists_tl_idempotent (q := (2 : ℚ)) (by norm_num) rfl rfl half_generic isUnit_qint_two
    isCorep_fund

end QOU.HeckeTemperleyLieb.TLRectFibre
