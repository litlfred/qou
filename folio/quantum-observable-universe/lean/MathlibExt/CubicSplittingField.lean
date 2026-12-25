import Mathlib.FieldTheory.PolynomialGaloisGroup
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import Mathlib.NumberTheory.NumberField.Basic

/-!
# The splitting field of an irreducible rational cubic with non-square discriminant

Let `f ∈ ℚ[X]` be irreducible of degree `3`, `L` its splitting field, and `δ ∈ L` with
`δ² = d ∈ ℚ` not a square in `ℚ` (for instance a square root of the discriminant). Then

* `[L : ℚ] = 6` (`finrank_splittingField_eq_six`);
* the Galois group acts on the three roots as the full symmetric group
  (`galActionHom_bijective`);
* `ℚ(δ)` is the only intermediate field of degree `2` (`finrank_eq_two_iff`);
* if `σ` fixes a root `y` and `σ δ = -δ`, the `-1` eigenspace of `σ` is `ℚ(y)·δ` (`odd_iff`);
* a difference `P(y₁) - P(y₂)` of values of `P ∈ ℚ[X]` at two roots is never a non-zero rational
  multiple of `δ` (`sub_eq_mul_sqrt`).

The uniqueness needs no Galois correspondence: two different quadratic subfields would have a
compositum of degree `4`, and `4 ∤ 6`.
-/

set_option autoImplicit false

open Polynomial IntermediateField Module

namespace MathlibExt.CubicSplittingField

variable {f : ℚ[X]}

theorem finrank_adjoin_sqrt {δ : f.SplittingField} {d : ℚ}
    (hδ : δ ^ 2 = algebraMap ℚ f.SplittingField d) (hd : ¬ IsSquare d) :
    finrank ℚ ℚ⟮δ⟯ = 2 := by
  have hirr : Irreducible (X ^ 2 - C d) := X_pow_sub_C_irreducible_of_prime Nat.prime_two
    fun b hb => hd ⟨b, by rw [← hb, sq]⟩
  have hroot : aeval δ (X ^ 2 - C d) = 0 := by simp [hδ]
  rw [adjoin.finrank (Algebra.IsIntegral.isIntegral δ),
    ← minpoly.eq_of_irreducible_of_monic hirr hroot (monic_X_pow_sub_C d two_ne_zero),
    natDegree_X_pow_sub_C]

theorem card_rootSet (hf : Irreducible f) (h3 : f.natDegree = 3) :
    Nat.card (f.rootSet f.SplittingField) = 3 := by
  rw [Nat.card_eq_fintype_card, card_rootSet_eq_natDegree hf.separable
    (SplittingField.splits f), h3]

theorem card_perm_rootSet (hf : Irreducible f) (h3 : f.natDegree = 3) :
    Nat.card (Equiv.Perm (f.rootSet f.SplittingField)) = 6 := by
  rw [Nat.card_congr (Equiv.permCongr (Finite.equivFinOfCardEq (card_rootSet hf h3))),
    Nat.card_eq_fintype_card]
  decide

theorem finrank_splittingField_eq_six (hf : Irreducible f) (h3 : f.natDegree = 3)
    {δ : f.SplittingField} {d : ℚ} (hδ : δ ^ 2 = algebraMap ℚ f.SplittingField d)
    (hd : ¬ IsSquare d) : finrank ℚ f.SplittingField = 6 := by
  have h2 : 2 ∣ finrank ℚ f.SplittingField := by
    rw [← finrank_adjoin_sqrt hδ hd]
    exact Dvd.intro _ (finrank_mul_finrank ℚ ℚ⟮δ⟯ f.SplittingField)
  have hcard := Gal.card_of_separable hf.separable
  have h3' : 3 ∣ finrank ℚ f.SplittingField := by
    rw [← hcard, ← h3]
    exact Gal.prime_degree_dvd_card hf (h3 ▸ Nat.prime_three)
  haveI : Fact ((f.map (algebraMap ℚ f.SplittingField)).Splits) := ⟨SplittingField.splits f⟩
  have hle : finrank ℚ f.SplittingField ≤ 6 := by
    rw [← hcard]
    refine (Nat.card_le_card_of_injective _
      (Gal.galActionHom_injective f f.SplittingField)).trans ?_
    exact (card_perm_rootSet hf h3).le
  have hpos : 0 < finrank ℚ f.SplittingField := finrank_pos
  omega

theorem galActionHom_bijective (hf : Irreducible f) (h3 : f.natDegree = 3)
    {δ : f.SplittingField} {d : ℚ} (hδ : δ ^ 2 = algebraMap ℚ f.SplittingField d)
    (hd : ¬ IsSquare d) :
    haveI : Fact ((f.map (algebraMap ℚ f.SplittingField)).Splits) := ⟨SplittingField.splits f⟩
    Function.Bijective (Gal.galActionHom f f.SplittingField) := by
  haveI : Fact ((f.map (algebraMap ℚ f.SplittingField)).Splits) := ⟨SplittingField.splits f⟩
  refine (Nat.bijective_iff_injective_and_card _).mpr
    ⟨Gal.galActionHom_injective f f.SplittingField, ?_⟩
  rw [Gal.card_of_separable hf.separable, finrank_splittingField_eq_six hf h3 hδ hd,
    card_perm_rootSet hf h3]

/-- **The one quadratic subfield.** -/
theorem finrank_eq_two_iff (hf : Irreducible f) (h3 : f.natDegree = 3)
    {δ : f.SplittingField} {d : ℚ} (hδ : δ ^ 2 = algebraMap ℚ f.SplittingField d)
    (hd : ¬ IsSquare d) (E : IntermediateField ℚ f.SplittingField) :
    finrank ℚ E = 2 ↔ E = ℚ⟮δ⟯ := by
  constructor
  swap
  · rintro rfl; exact finrank_adjoin_sqrt hδ hd
  intro hE
  have hδ2 := finrank_adjoin_sqrt hδ hd
  have h6 := finrank_splittingField_eq_six hf h3 hδ hd
  have hdvd : finrank ℚ ↥(E ⊔ ℚ⟮δ⟯) ∣ 6 := by
    rw [← h6]; exact Dvd.intro _ (finrank_mul_finrank ℚ ↥(E ⊔ ℚ⟮δ⟯) f.SplittingField)
  have hle : finrank ℚ ↥(E ⊔ ℚ⟮δ⟯) ≤ 4 := by
    have := finrank_sup_le E ℚ⟮δ⟯; rw [hE, hδ2] at this; exact this
  have h2 : 2 ∣ finrank ℚ ↥(E ⊔ ℚ⟮δ⟯) := by
    rw [← hE]; exact finrank_dvd_of_le_right le_sup_left
  have hpos : 0 < finrank ℚ ↥(E ⊔ ℚ⟮δ⟯) := finrank_pos
  have hsup : finrank ℚ ↥(E ⊔ ℚ⟮δ⟯) = 2 := by
    obtain ⟨c, hc⟩ := h2
    rcases (show c = 1 ∨ c = 2 by omega) with rfl | rfl
    · omega
    · rw [hc] at hdvd; exact absurd hdvd (by decide)
  have h1 : E = E ⊔ ℚ⟮δ⟯ := eq_of_le_of_finrank_eq le_sup_left (by rw [hE, hsup])
  have h2' : ℚ⟮δ⟯ = E ⊔ ℚ⟮δ⟯ := eq_of_le_of_finrank_eq le_sup_right (by rw [hδ2, hsup])
  exact h1.trans h2'.symm

/-- A rational `e` has a square root in the splitting field only if `e` or `d e` is a rational
square. -/
theorem isSquare_or_of_sq_eq (hf : Irreducible f) (h3 : f.natDegree = 3)
    {δ : f.SplittingField} {d : ℚ} (hδ : δ ^ 2 = algebraMap ℚ f.SplittingField d)
    (hd : ¬ IsSquare d) {x : f.SplittingField} {e : ℚ}
    (hx : x ^ 2 = algebraMap ℚ f.SplittingField e) : IsSquare e ∨ IsSquare (d * e) := by
  by_contra hcon
  push_neg at hcon
  obtain ⟨he, hde⟩ := hcon
  have hinj : Function.Injective (algebraMap ℚ f.SplittingField) :=
    (algebraMap ℚ f.SplittingField).injective
  -- `δ` and `x` are irrational
  have hirr : ∀ {y : f.SplittingField} {c : ℚ}, y ^ 2 = algebraMap ℚ f.SplittingField c →
      ¬ IsSquare c → ∀ r : ℚ, y ≠ algebraMap ℚ f.SplittingField r := fun {y c} hy hc r hr => by
    rw [hr, ← map_pow] at hy
    exact hc ⟨r, by rw [← hinj hy, sq]⟩
  have hE := (finrank_eq_two_iff hf h3 hδ hd ℚ⟮x⟯).mp (finrank_adjoin_sqrt hx he)
  have hxmem : x ∈ ℚ⟮δ⟯ := hE ▸ mem_adjoin_simple_self ℚ x
  -- `1, δ, x` are linearly dependent in the plane `ℚ(δ)`
  let v : Fin 3 → ℚ⟮δ⟯ := ![1, ⟨δ, mem_adjoin_simple_self ℚ δ⟩, ⟨x, hxmem⟩]
  have hdep : ¬ LinearIndependent ℚ v := fun h => by
    have := h.fintype_card_le_finrank
    rw [finrank_adjoin_sqrt hδ hd] at this
    simp at this
  obtain ⟨g, hg, hg0⟩ := Fintype.not_linearIndependent_iff.mp hdep
  have hrel : algebraMap ℚ f.SplittingField (g 0) + algebraMap ℚ f.SplittingField (g 1) * δ
      + algebraMap ℚ f.SplittingField (g 2) * x = 0 := by
    have := congrArg (algebraMap ℚ⟮δ⟯ f.SplittingField) hg
    simpa [Fin.sum_univ_three, v, Algebra.smul_def] using this
  set A := g 0
  set B := g 1
  set C := g 2
  set φ := algebraMap ℚ f.SplittingField
  -- squaring gives `2 A B δ ∈ ℚ`
  have hsq : φ (2 * A * B) * δ = φ (C ^ 2 * e - A ^ 2 - B ^ 2 * d) := by
    simp only [map_sub, map_mul, map_pow, map_ofNat, ← hx, ← hδ]
    linear_combination (φ A + φ B * δ - φ C * x) * hrel
  have hAB : 2 * A * B = 0 := by
    by_contra h
    refine hirr hδ hd ((C ^ 2 * e - A ^ 2 - B ^ 2 * d) / (2 * A * B)) ?_
    rw [map_div₀, eq_div_iff ((map_ne_zero φ).mpr h), mul_comm, hsq]
  have hzero : C ^ 2 * e - A ^ 2 - B ^ 2 * d = 0 := by
    apply hinj; rw [map_zero, ← hsq, hAB, map_zero, zero_mul]
  have hC : C ≠ 0 := fun hC => by
    rw [hC] at hzero hrel
    by_cases hB : B = 0
    · rw [hB] at hzero
      have hA : A = 0 := by
        have : A ^ 2 = 0 := by linear_combination -hzero
        exact pow_eq_zero_iff two_ne_zero |>.mp this
      obtain ⟨i, hi⟩ := hg0
      fin_cases i
      exacts [hi hA, hi hB, hi hC]
    · refine hirr hδ hd (-A / B) ?_
      rw [map_div₀, eq_div_iff ((map_ne_zero φ).mpr hB), map_neg]
      linear_combination hrel - (by simp : φ 0 * x = 0)
  rcases mul_eq_zero.mp hAB with h | h
  · have hA : A = 0 := (mul_eq_zero.mp h).resolve_left two_ne_zero
    refine hde ⟨B * d / C, ?_⟩
    rw [div_mul_div_comm, eq_div_iff (mul_ne_zero hC hC)]
    rw [hA] at hzero
    linear_combination d * hzero
  · refine he ⟨A / C, ?_⟩
    rw [div_mul_div_comm, eq_div_iff (mul_ne_zero hC hC)]
    rw [h] at hzero
    linear_combination hzero

/-- **The odd part of a transposition.** Let `y` be a root of `f` and let `σ` fix `y` and send
`δ` to `-δ`. The elements with `σ x = -x` are exactly the products of `δ` with elements of
`ℚ(y)`. -/
theorem odd_iff (hf : Irreducible f) (h3 : f.natDegree = 3)
    {δ : f.SplittingField} {d : ℚ} (hδ : δ ^ 2 = algebraMap ℚ f.SplittingField d)
    (hd : ¬ IsSquare d) {y : f.SplittingField} (hy : aeval y f = 0)
    (σ : f.SplittingField ≃ₐ[ℚ] f.SplittingField) (hσy : σ y = y) (hσδ : σ δ = -δ)
    (x : f.SplittingField) : σ x = -x ↔ ∃ z ∈ ℚ⟮y⟯, x = z * δ := by
  have hδ0 : δ ≠ 0 := fun h => hd ⟨0, by
    have : algebraMap ℚ f.SplittingField d = 0 := by rw [← hδ, h]; ring
    rw [(map_eq_zero _).mp this, mul_zero]⟩
  let F := fixedField (Subgroup.zpowers σ)
  have hmem : ∀ {z : f.SplittingField}, σ z = z → z ∈ F := fun {z} hz => by
    rintro ⟨τ, hτ⟩
    have hle : Subgroup.zpowers σ ≤ MulAction.stabilizer (f.SplittingField ≃ₐ[ℚ] f.SplittingField) z :=
      Subgroup.zpowers_le.mpr hz
    exact hle hτ
  have hFσ : ∀ {z : f.SplittingField}, z ∈ F → σ z = z := fun hz =>
    hz ⟨σ, Subgroup.mem_zpowers σ⟩
  have hyF : ℚ⟮y⟯ ≤ F := adjoin_simple_le_iff.mpr (hmem hσy)
  have hy3 : finrank ℚ ℚ⟮y⟯ = 3 := by
    rw [adjoin.finrank (Algebra.IsIntegral.isIntegral y),
      ← minpoly.eq_of_irreducible hf hy, natDegree_mul_C (inv_ne_zero
        (leadingCoeff_ne_zero.mpr hf.ne_zero)), h3]
  have h6 := finrank_splittingField_eq_six hf h3 hδ hd
  have hF6 : finrank ℚ F ∣ 6 := by
    rw [← h6]; exact Dvd.intro _ (finrank_mul_finrank ℚ F f.SplittingField)
  have hF3 : 3 ∣ finrank ℚ F := by rw [← hy3]; exact finrank_dvd_of_le_right hyF
  have hFne : finrank ℚ F ≠ 6 := fun h => by
    have hδF : δ ∈ F := by
      have : F = ⊤ := eq_of_le_of_finrank_eq le_top (by rw [h, finrank_top', h6])
      rw [this]; trivial
    have h2 := hFσ hδF
    rw [hσδ] at h2
    exact hδ0 ((mul_eq_zero.mp (show (2 : f.SplittingField) * δ = 0 by
      linear_combination -h2)).resolve_left two_ne_zero)
  have hFy : ℚ⟮y⟯ = F := by
    refine eq_of_le_of_finrank_eq hyF ?_
    have h6' : finrank ℚ F ≤ 6 := Nat.le_of_dvd (by norm_num) hF6
    have hpos : 0 < finrank ℚ F := finrank_pos
    rw [hy3]
    omega
  constructor
  · intro hx
    refine ⟨x / δ, ?_, (div_mul_cancel₀ x hδ0).symm⟩
    rw [hFy]
    exact hmem (by rw [map_div₀, hx, hσδ, neg_div_neg_eq])
  · rintro ⟨z, hz, rfl⟩
    rw [map_mul, hσδ, hFσ (hyF hz), mul_neg]

/-- **Differences of conjugate values never meet the line `ℚ·δ`.** For roots `y₁`, `y₂` of `f`
and `P ∈ ℚ[X]`, `P(y₁) - P(y₂) = c·δ` with `c ∈ ℚ` only for `c = 0`. -/
theorem sub_eq_mul_sqrt (hf : Irreducible f) (h3 : f.natDegree = 3)
    {δ : f.SplittingField} {d : ℚ} (hδ : δ ^ 2 = algebraMap ℚ f.SplittingField d)
    (hd : ¬ IsSquare d) {y₁ y₂ : f.SplittingField} (h₁ : aeval y₁ f = 0)
    (h₂ : aeval y₂ f = 0) (P : ℚ[X]) {c : ℚ}
    (hc : aeval y₁ P - aeval y₂ P = algebraMap ℚ f.SplittingField c * δ) : c = 0 := by
  haveI : Fact ((f.map (algebraMap ℚ f.SplittingField)).Splits) := ⟨SplittingField.splits f⟩
  let e := Finite.equivFinOfCardEq (card_rootSet hf h3)
  let r₁ : f.rootSet f.SplittingField := ⟨y₁, mem_rootSet.mpr ⟨hf.ne_zero, h₁⟩⟩
  let r₂ : f.rootSet f.SplittingField := ⟨y₂, mem_rootSet.mpr ⟨hf.ne_zero, h₂⟩⟩
  -- a cyclic permutation of the roots taking `y₁` to `y₂`
  obtain ⟨π, hπ3, hπ⟩ : ∃ π : Equiv.Perm (Fin 3), π ^ 3 = 1 ∧ π (e r₁) = e r₂ :=
    (by decide : ∀ i j : Fin 3, ∃ π : Equiv.Perm (Fin 3), π ^ 3 = 1 ∧ π i = j) _ _
  let ρ : Equiv.Perm (f.rootSet f.SplittingField) := e.symm.permCongrHom π
  have hρ3 : ρ ^ 3 = 1 := by rw [← map_pow, hπ3, map_one]
  have hρ : ρ r₁ = r₂ := by
    change e.symm (π (e.symm.symm r₁)) = r₂
    rw [Equiv.symm_symm, hπ, Equiv.symm_apply_apply]
  obtain ⟨g, hg⟩ := (galActionHom_bijective hf h3 hδ hd).2 ρ
  have hsurj := Gal.restrict_surjective f f.SplittingField
  haveI : Finite (f.SplittingField ≃ₐ[ℚ] f.SplittingField) := inferInstance
  have hinj : Function.Injective (Gal.restrict f f.SplittingField) :=
    Finite.injective_iff_surjective.mpr hsurj
  obtain ⟨τ, hτ⟩ := hsurj g
  have hτ1 : τ ^ 3 = 1 := hinj ((galActionHom_bijective hf h3 hδ hd).1 (by
    rw [map_pow, map_pow, hτ, hg, hρ3, map_one, map_one]))
  have hτ3 : ∀ z, τ (τ (τ z)) = z := fun z => by
    have : (τ ^ 3) z = z := by rw [hτ1]; rfl
    simpa [pow_succ] using this
  have hτy : τ y₁ = y₂ := by
    have h := Gal.galActionHom_restrict f f.SplittingField τ r₁
    rw [hτ, hg, hρ] at h
    exact h.symm
  have hτδ : τ δ = δ := by
    have h2 : τ δ ^ 2 = δ ^ 2 := by rw [← map_pow, hδ, AlgEquiv.commutes]
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp h2 with h | h
    · exact h
    · have := hτ3 δ
      rw [h, map_neg, h, neg_neg, h] at this
      rw [h, this]
  have hP : ∀ y : f.SplittingField, τ (aeval y P) = aeval (τ y) P := fun y =>
    (aeval_algHom_apply τ.toAlgHom y P).symm
  have e1 := congrArg τ hc
  have e2 := congrArg τ e1
  simp only [map_sub, map_mul, AlgEquiv.commutes, hτδ, hP, hτy] at e1 e2
  have hy : τ (τ y₂) = y₁ := by rw [← hτy, hτ3]
  rw [hy] at e2
  have h0 : algebraMap ℚ f.SplittingField c * (3 * δ) = 0 := by
    linear_combination -hc - e1 - e2
  have hδ0 : δ ≠ 0 := fun h => hd ⟨0, by
    have : algebraMap ℚ f.SplittingField d = 0 := by rw [← hδ, h]; ring
    rw [(map_eq_zero _).mp this, mul_zero]⟩
  exact (map_eq_zero _).mp
    ((mul_eq_zero.mp h0).resolve_right (mul_ne_zero (by norm_num) hδ0))

end MathlibExt.CubicSplittingField
