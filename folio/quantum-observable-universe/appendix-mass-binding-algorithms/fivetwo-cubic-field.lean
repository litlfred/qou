import Mathlib.RingTheory.Int.Basic
import MathlibExt.FiveTwoCubicRational
import MathlibExt.SquarefreeDiscriminant
import MathlibExt.CubicSplittingField
import MathlibExt.FiveTwoCubicSignature

/-!
# `prop:fivetwo-cubic-field` — the field of the `5₂` saddle cubic

LaTeX label: `prop:fivetwo-cubic-field`

`f = X³ − 2X² + 3X − 1`, `K = ℚ[X]/(f)`, `L` the splitting field of `f` over `ℚ`.

* `K` has degree `3`, ring of integers `ℤ[ξ]` and discriminant `−23`, one real and one complex
  place, and no subfield of degree `2`.
* `[L : ℚ] = 6`, the Galois group is the full symmetric group of the three roots, and
  `ℚ(√−23)` is the only subfield of `L` of degree `2`; `−7` has no square root in `L`.
* If `σ` fixes a root `y` and negates `√−23`, its `−1` eigenspace in `L` is `ℚ(y)·√−23`.
* `P(y₁) − P(y₂)`, for `P ∈ ℚ[X]` and roots `y₁`, `y₂`, is never a non-zero rational multiple
  of `√−23`.
-/

set_option autoImplicit false

open Polynomial Module MathlibExt FiveTwoCubicRational

namespace QOU.FiveTwoCubicField

/-- `X³ − 2X² + 3X − 1` over `ℤ`. -/
noncomputable def poly : ℤ[X] := X ^ 3 + C (-2) * X ^ 2 + C 3 * X + C (-1)

theorem map_poly : poly.map (Int.castRingHom ℚ) = fiveTwoCubic := by
  simp [poly, fiveTwoCubic]; ring

instance : Fact (Irreducible (poly.map (Int.castRingHom ℚ))) :=
  ⟨map_poly ▸ irreducible_fiveTwoCubic⟩

theorem monic_poly : poly.Monic := by unfold poly; monicity!

/-- The cubic field `ℚ[X]/(X³ − 2X² + 3X − 1)`. -/
abbrev K : Type := SquarefreeDiscriminant.Fld poly

/-- Its generator. -/
noncomputable abbrev ξ : K := AdjoinRoot.root (poly.map (Int.castRingHom ℚ))

theorem discr_pb : Algebra.discr ℚ (SquarefreeDiscriminant.pb poly).basis = ((-23 : ℤ) : ℚ) := by
  rw [SquarefreeDiscriminant.discr_cubic poly (-2) 3 (-1) rfl]; norm_num

theorem squarefree_neg_23 : Squarefree (-23 : ℤ) := by
  have h : Prime (-23 : ℤ) := Int.prime_iff_natAbs_prime.mpr (by decide : Nat.Prime 23)
  exact h.squarefree

theorem finrank_K : finrank ℚ K = 3 := by
  rw [(SquarefreeDiscriminant.pb poly).finrank, AdjoinRoot.powerBasis_dim, map_poly,
    natDegree_fiveTwoCubic]

theorem not_isSquare_neg {n : ℚ} (hn : 0 < n) : ¬ IsSquare (-n) := by
  rintro ⟨r, hr⟩; nlinarith [mul_self_nonneg r]

theorem not_isSquare_161 : ¬ IsSquare ((-23 : ℚ) * -7) := by
  rw [show ((-23 : ℚ) * -7) = ((161 : ℕ) : ℚ) by norm_num, Rat.isSquare_natCast_iff]
  rintro ⟨r, hr⟩
  have h1 : r ≤ 12 := by nlinarith
  interval_cases r <;> omega

theorem exists_sqrt : ∃ δ : fiveTwoCubic.SplittingField,
    δ ^ 2 = algebraMap ℚ fiveTwoCubic.SplittingField (-23) := by
  have hc := CubicSplittingField.card_rootSet irreducible_fiveTwoCubic natDegree_fiveTwoCubic
  let e := (Finite.equivFinOfCardEq hc).symm
  have hr : ∀ i, (e i : fiveTwoCubic.SplittingField) ^ 3
      + (-2) * (e i : fiveTwoCubic.SplittingField) ^ 2
      + 3 * (e i : fiveTwoCubic.SplittingField) + (-1) = 0 := fun i => by
    have h := (mem_rootSet.mp (e i).2).2
    rw [aeval_fiveTwoCubic] at h
    linear_combination h
  have hne : ∀ {i j : Fin 3}, i ≠ j →
      (e i : fiveTwoCubic.SplittingField) ≠ e j := fun h h' => h (e.injective (Subtype.ext h'))
  refine ⟨_, (SquarefreeDiscriminant.sq_diff_prod_of_roots (hr 0) (hr 1) (hr 2)
    (hne (by decide)) (hne (by decide)) (hne (by decide))).trans ?_⟩
  rw [map_neg, map_ofNat]; norm_num

/-- **The field of the `5₂` saddle cubic.** -/
theorem fivetwo_cubic_field :
    (finrank ℚ K = 3 ∧ integralClosure ℤ K = Algebra.adjoin ℤ {ξ} ∧
      NumberField.discr K = -23 ∧
      NumberField.InfinitePlace.nrRealPlaces K = 1 ∧
      NumberField.InfinitePlace.nrComplexPlaces K = 1 ∧ ∀ E : IntermediateField ℚ K, finrank ℚ E ≠ 2) ∧
    (finrank ℚ fiveTwoCubic.SplittingField = 6 ∧
      Nonempty (fiveTwoCubic.Gal ≃*
        Equiv.Perm (fiveTwoCubic.rootSet fiveTwoCubic.SplittingField)) ∧
      (∃ δ : fiveTwoCubic.SplittingField,
        δ ^ 2 = algebraMap ℚ fiveTwoCubic.SplittingField (-23) ∧
        ∀ E : IntermediateField ℚ fiveTwoCubic.SplittingField,
          finrank ℚ E = 2 ↔ E = IntermediateField.adjoin ℚ {δ}) ∧
      (∀ δ : fiveTwoCubic.SplittingField,
        δ ^ 2 = algebraMap ℚ fiveTwoCubic.SplittingField (-23) →
        ∀ y : fiveTwoCubic.SplittingField, aeval y fiveTwoCubic = 0 →
        ∀ σ : fiveTwoCubic.SplittingField ≃ₐ[ℚ] fiveTwoCubic.SplittingField,
          σ y = y → σ δ = -δ → ∀ x, σ x = -x ↔
            ∃ z ∈ IntermediateField.adjoin ℚ {y}, x = z * δ) ∧
      (∀ δ : fiveTwoCubic.SplittingField,
        δ ^ 2 = algebraMap ℚ fiveTwoCubic.SplittingField (-23) →
        ∀ y₁ y₂ : fiveTwoCubic.SplittingField, aeval y₁ fiveTwoCubic = 0 →
          aeval y₂ fiveTwoCubic = 0 → ∀ (P : ℚ[X]) (c : ℚ),
          aeval y₁ P - aeval y₂ P = algebraMap ℚ fiveTwoCubic.SplittingField c * δ → c = 0) ∧
      ∀ x : fiveTwoCubic.SplittingField,
        x ^ 2 ≠ algebraMap ℚ fiveTwoCubic.SplittingField (-7)) := by
  have h23 : ¬ IsSquare (-23 : ℚ) := not_isSquare_neg (by norm_num)
  obtain ⟨δ, hδ⟩ := exists_sqrt
  refine ⟨⟨finrank_K,
    SquarefreeDiscriminant.integralClosure_eq_adjoin_of_squarefree poly monic_poly discr_pb
      squarefree_neg_23,
    SquarefreeDiscriminant.discr_eq_of_squarefree poly monic_poly discr_pb squarefree_neg_23,
    (FiveTwoCubicField.fiveTwo_signature poly map_poly).1, (FiveTwoCubicField.fiveTwo_signature poly map_poly).2, fun E hE => ?_⟩, ?_, ?_, ⟨δ, hδ, ?_⟩,
    fun ε hε y hy σ h1 h2 x => CubicSplittingField.odd_iff irreducible_fiveTwoCubic
      natDegree_fiveTwoCubic hε h23 hy σ h1 h2 x,
    fun ε hε y₁ y₂ h1 h2 P c hc => CubicSplittingField.sub_eq_mul_sqrt irreducible_fiveTwoCubic
      natDegree_fiveTwoCubic hε h23 h1 h2 P hc, fun x hx => ?_⟩
  · have h : finrank ℚ E ∣ 3 := by
      rw [← finrank_K]; exact Dvd.intro _ (finrank_mul_finrank ℚ E K)
    rw [hE] at h; exact absurd h (by decide)
  · exact CubicSplittingField.finrank_splittingField_eq_six irreducible_fiveTwoCubic
      natDegree_fiveTwoCubic hδ h23
  · exact ⟨MulEquiv.ofBijective _ (CubicSplittingField.galActionHom_bijective
      irreducible_fiveTwoCubic natDegree_fiveTwoCubic hδ h23)⟩
  · exact CubicSplittingField.finrank_eq_two_iff irreducible_fiveTwoCubic
      natDegree_fiveTwoCubic hδ h23
  · rcases CubicSplittingField.isSquare_or_of_sq_eq irreducible_fiveTwoCubic
      natDegree_fiveTwoCubic hδ h23 hx with h | h
    · exact not_isSquare_neg (by norm_num) h
    · exact not_isSquare_161 h

end QOU.FiveTwoCubicField
