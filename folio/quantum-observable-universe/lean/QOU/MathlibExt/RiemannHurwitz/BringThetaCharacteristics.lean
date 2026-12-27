/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.SymmetricFiveWords
import QOU.MathlibExt.RiemannHurwitz.BringTritangentPlanes
import QOU.MathlibExt.RiemannHurwitz.BringTheta

/-!
# The theta characteristics of Bring's curve and their orbits

`K` is the canonical divisor and `Θ` the theta characteristic that all automorphisms leave invariant. A class `x` with `2 x = [K]` is
`Θ + m` with `2 m = 0`, and `m` is a word of length five with sum zero in a group of letters with at most four elements.

A class with `2 x = [K]` has at most one effective divisor. If `(0 1)` and `(2 3)` leave the class invariant, they leave this divisor
invariant, so its degree is even; but the degree is 3. So these classes have no effective divisor. The three points of a tritangent plane
are an effective divisor, and the planes of `BringTritangentPlanes` give four orbits of words. So there are four letters, 256 classes and
fourteen orbits (`SymmetricFiveWords`): ten orbits with 136 classes that have no effective divisor, and four orbits with 120 classes that have
one.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Corollary 5.7 and Theorem 5.9.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial MulAction Equiv SymmetricFive BringWeierstrassPoints

namespace RiemannRoch

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E] {z : Fin 5 → E}

/-! ## Effective classes -/

/-- The class of an effective divisor. -/
def IsEffective (x : DivCl k E) : Prop := ∃ D : curvePoints k E →₀ ℤ, (∀ ν, 0 ≤ D ν) ∧ divCl D = x

omit [IsAlgClosed k] [CharZero k] in
theorem move_effective {D : curvePoints k E →₀ ℤ} (h : ∀ ν, 0 ≤ D ν) (σ : E ≃ₐ[k] E) (ν : curvePoints k E) : 0 ≤ move σ D ν := by
  rw [move_apply]; exact h _

omit [IsAlgClosed k] [CharZero k] in
theorem IsEffective.smul {x : DivCl k E} (h : IsEffective x) (σ : E ≃ₐ[k] E) : IsEffective (σ • x) := by
  obtain ⟨D, h, rfl⟩ := h
  exact ⟨move σ D, move_effective h σ, rfl⟩

omit [IsAlgClosed k] [CharZero k] in
theorem one_mem {D : curvePoints k E →₀ ℤ} (h : ∀ ν, 0 ≤ D ν) : (1 : E) ∈ riemannSpace (k := k) D := fun ν =>
  .inr (by rw [ν.2.1.one]; have := h ν; omega)

omit [IsAlgClosed k] [CharZero k] in
/-- The class of `D` is effective exactly when there is a function `f ≠ 0` with `div f + D ≥ 0`. -/
theorem isEffective_iff {D : curvePoints k E →₀ ℤ} (hdiv : ∀ f : E, f ≠ 0 → ∃ D : curvePoints k E →₀ ℤ, (∀ ν, D ν = ν.1 f) ∧ (D.sum fun _ n => n) = 0) :
    IsEffective (divCl D) ↔ ∃ f ∈ riemannSpace (k := k) D, f ≠ 0 := by
  constructor
  · rintro ⟨D', h, h'⟩
    obtain ⟨f, hf, hD⟩ := mem_principal.1 (divCl_eq_iff.1 h')
    refine ⟨f, fun ν => .inr ?_, hf⟩
    have h1 := h ν
    have h2 := hD ν
    rw [Finsupp.sub_apply] at h2
    omega
  · rintro ⟨f, hf, hf0⟩
    obtain ⟨L, hL, -⟩ := hdiv f hf0
    refine ⟨D + L, fun ν => ?_, divCl_eq_iff.2 (mem_principal.2 ⟨f, hf0, fun ν => ?_⟩)⟩
    · have := (hf ν).resolve_left hf0
      rw [Finsupp.add_apply, hL]; omega
    · rw [add_sub_cancel_left, hL]

variable {K : curvePoints k E →₀ ℤ}

theorem two_smul_divCl {D : curvePoints k E →₀ ℤ} : (2 : ℤ) • divCl D = divCl K ↔ (2 : ℤ) • D - K ∈ principal k E :=
  divCl_eq_iff (D := (2 : ℤ) • D)

/-- A theta characteristic has at most one effective divisor. -/
theorem IsBring.effective_unique (hz : IsBring k z) (hc : IsCanonicalDivisor k 4 K) (hK : IsCoordinateDivisor z K)
    {D D' : curvePoints k E →₀ ℤ} (h : ∀ ν, 0 ≤ D ν) (h' : ∀ ν, 0 ≤ D' ν) (hD : divCl D = divCl D') (h2 : (2 : ℤ) • divCl D' = divCl K) :
    D = D' := by
  obtain ⟨f, hf0, hf⟩ := mem_principal.1 (divCl_eq_iff.1 hD)
  have hfm : f ∈ riemannSpace D' := fun ν => .inr (by
    have h1 := h ν
    have h2 := hf ν
    rw [Finsupp.sub_apply] at h2
    omega)
  have h1 := hz.finrank_le_one hc hK (two_smul_divCl.1 h2)
  have hfin : Module.Finite k (riemannSpace D') := by
    obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
    obtain ⟨x, t, c, hm, -, -⟩ := exists_model_of_isBring hz hζ
    obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ (by norm_num) (by norm_num)
    rw [riemannSpace_eq]
    exact (riemann k E _).1
  obtain ⟨v, hv⟩ := _root_.finrank_le_one_iff.1 h1
  obtain ⟨a, ha⟩ := hv ⟨f, hfm⟩
  obtain ⟨b, hb⟩ := hv ⟨1, one_mem h'⟩
  have ha' : a • v.1 = f := congrArg Subtype.val ha
  have hb' : b • v.1 = (1 : E) := congrArg Subtype.val hb
  have hb0 : b ≠ 0 := by rintro rfl; rw [zero_smul] at hb'; exact zero_ne_one hb'
  have e : f = algebraMap k E (a / b) := by
    rw [← ha', ← mul_one (algebraMap k E (a / b)), ← hb', Algebra.smul_def, Algebra.smul_def, ← mul_assoc, ← map_mul, div_mul_cancel₀ _ hb0]
  have hab : a / b ≠ 0 := fun h => hf0 (by rw [e, h, map_zero])
  refine Finsupp.ext fun ν => ?_
  have h3 := hf ν
  rw [e, ν.2.2.2 _ hab, Finsupp.sub_apply] at h3
  omega

/-- An effective divisor of degree 0 is zero. -/
theorem eq_zero_of_degree {D : curvePoints k E →₀ ℤ} (h : ∀ ν, 0 ≤ D ν) (h0 : (D.sum fun _ n => n) = 0) : D = 0 :=
  Finsupp.ext fun ν => by
    by_contra hn
    exact hn ((Finset.sum_eq_zero_iff_of_nonneg fun μ _ => h μ).1 h0 ν (Finsupp.mem_support_iff.2 hn))

/-- Two canonical divisors have the same class. -/
theorem IsBring.canonical_unique (hz : IsBring k z) {K' : curvePoints k E →₀ ℤ} (hc : IsCanonicalDivisor k 4 K)
    (hc' : IsCanonicalDivisor k 4 K') : divCl K' = divCl K := by
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, c, hm, -, -⟩ := exists_model_of_isBring hz hζ
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ (by norm_num) (by norm_num)
  have h0 := finrank_riemannSpace_zero (k := k) (E := E)
  have dim : ∀ {W : curvePoints k E →₀ ℤ}, IsCanonicalDivisor k 4 W → Module.finrank k (riemannSpace W) = 4 ∧ (W.sum fun _ n => n) = 6 := by
    intro W hW
    have h1 := hW 0
    have h2 := hW W
    rw [h0, sub_zero, Finsupp.sum_zero_index] at h1
    rw [sub_self, h0] at h2
    push_cast at h1 h2
    omega
  obtain ⟨d1, e1⟩ := dim hc
  obtain ⟨d2, e2⟩ := dim hc'
  have h1 := hc K'
  rw [d2, e2] at h1
  push_cast at h1
  have h2 : 0 < Module.finrank k (riemannSpace (K - K')) := by omega
  obtain ⟨⟨f, hf⟩, hf0⟩ : ∃ f : riemannSpace (K - K'), f ≠ 0 := by
    by_contra hn
    push_neg at hn
    haveI : Subsingleton (riemannSpace (K - K')) := ⟨fun a b => (hn a).trans (hn b).symm⟩
    rw [Module.finrank_zero_of_subsingleton] at h2
    exact absurd h2 (lt_irrefl 0)
  have hf0 : f ≠ 0 := fun h => hf0 (Subtype.ext h)
  obtain ⟨L, hL, hL0⟩ := exists_div (k := k) hf0
  have h3 : K - K' + L = 0 := eq_zero_of_degree (fun ν => by
    have := (hf ν).resolve_left hf0
    rw [Finsupp.add_apply, hL]; omega) (by
    rw [Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), Finsupp.sum_sub_index (fun _ _ _ => rfl), e1, e2, hL0]; norm_num)
  refine divCl_eq_iff.2 (mem_principal.2 ⟨f, hf0, fun ν => ?_⟩)
  have := DFunLike.congr_fun h3 ν
  rw [Finsupp.add_apply, hL, Finsupp.sub_apply, Finsupp.coe_zero, Pi.zero_apply] at this
  rw [Finsupp.sub_apply]; omega

/-! ## Classes and words -/

/-- The letters: the classes of order two that the permutations of `0, 1, 2, 3` leave invariant. -/
abbrev Letters (φ : S5 ≃* (E ≃ₐ[k] E)) : Type _ := @fixedPart (torTwo k E) _ (torAct φ)

/-- The class `θ + Σ cᵢ (fᵢ)`, where `cᵢ` is a rotation that takes `4` to `i`. -/
noncomputable def wordClass (φ : S5 ≃* (E ≃ₐ[k] E)) (θ : DivCl k E) (f : Fin 5 → Letters φ) : DivCl k E :=
  θ + ∑ i, φ (rot i) • (f i).1.1

section words

variable {φ : S5 ≃* (E ≃ₐ[k] E)} (hφ : BringAut k z φ) {θ : DivCl k E}
include hφ

theorem wordClass_eq {f : Fin 5 → Letters φ} (hf : ∑ i, f i = 0) : letI := torAct φ
    wordClass φ θ f = θ + (hφ.isEvenModule.coordEquiv.symm ⟨f, hf⟩).1 := by
  letI := torAct φ
  change _ = θ + (∑ i, rot i • (f i : torTwo k E)).1
  rw [AddSubgroup.val_finset_sum]
  rfl

theorem wordClass_two {f : Fin 5 → Letters φ} (hf : ∑ i, f i = 0) : (2 : ℤ) • wordClass φ θ f = (2 : ℤ) • θ := by
  letI := torAct φ
  rw [wordClass_eq hφ hf, zsmul_add]
  exact add_eq_left.2 (hφ.isEvenModule.coordEquiv.symm ⟨f, hf⟩).2

omit hφ in
theorem sum_comp_zero {W : Type*} [AddCommMonoid W] {f : Fin 5 → W} (hf : ∑ i, f i = 0) (π : S5) : ∑ i, f (π i) = 0 :=
  (Equiv.sum_comp π f).trans hf

theorem smul_wordClass (hθ : ∀ σ : E ≃ₐ[k] E, σ • θ = θ) (π : S5) {f : Fin 5 → Letters φ} (hf : ∑ i, f i = 0) :
    φ π • wordClass φ θ f = wordClass φ θ fun i => f (π⁻¹ i) := by
  letI := torAct φ
  rw [wordClass_eq hφ hf, wordClass_eq hφ (sum_comp_zero hf π⁻¹), smul_add, hθ]
  exact congrArg (θ + ·) (congrArg Subtype.val (hφ.isEvenModule.coordEquiv_symm_smul π hf (sum_comp_zero hf π⁻¹)))

theorem wordClass_injective {f g : Fin 5 → Letters φ} (hf : ∑ i, f i = 0) (hg : ∑ i, g i = 0) (h : wordClass φ θ f = wordClass φ θ g) : f = g := by
  letI := torAct φ
  rw [wordClass_eq hφ hf, wordClass_eq hφ hg] at h
  exact congrArg Subtype.val (hφ.isEvenModule.coordEquiv.symm.injective (Subtype.ext (add_left_cancel h)))

theorem exists_wordClass {x : DivCl k E} (hx : (2 : ℤ) • x = (2 : ℤ) • θ) : ∃ f : Fin 5 → Letters φ, ∑ i, f i = 0 ∧ wordClass φ θ f = x := by
  letI := torAct φ
  let y : torTwo k E := ⟨x - θ, by
    change (2 : ℤ) • (x - θ) = 0
    rw [zsmul_sub, hx, sub_self]⟩
  refine ⟨(hφ.isEvenModule.coordEquiv y).1, (hφ.isEvenModule.coordEquiv y).2, ?_⟩
  rw [wordClass_eq hφ (hφ.isEvenModule.coordEquiv y).2]
  change θ + (hφ.isEvenModule.coordEquiv.symm (hφ.isEvenModule.coordEquiv y)).1 = x
  rw [Equiv.symm_apply_apply]
  exact add_sub_cancel θ x

end words

/-! ## The planes and the words -/

section planes

variable {φ : S5 ≃* (E ≃ₐ[k] E)} (hφ : BringAut k z φ) (hc : IsCanonicalDivisor k 4 K) (hK : IsCoordinateDivisor z K) {θ : DivCl k E}
  (hθ : ∀ σ : E ≃ₐ[k] E, σ • θ = θ) (h2 : (2 : ℤ) • θ = divCl K)

include hK in
theorem degree_three {D : curvePoints k E →₀ ℤ} (hD : (2 : ℤ) • divCl D = divCl K) : (D.sum fun _ n => n) = 3 := by
  obtain ⟨f, hf0, hf⟩ := mem_principal.1 (two_smul_divCl.1 hD)
  obtain ⟨L, hL, hL0⟩ := hK.div f hf0
  have e : (2 : ℤ) • D = K + L := Finsupp.ext fun ν => by
    have := hf ν
    rw [Finsupp.sub_apply] at this
    rw [Finsupp.add_apply, hL]; omega
  have h3 : (((2 : ℤ) • D).sum fun _ n => n) = 6 := by
    rw [e, Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), hL0, hK.deg]; rfl
  rw [Finsupp.sum_smul_index fun _ => rfl, ← Finsupp.mul_sum] at h3
  omega

include hφ hc hK hθ h2

/-- **The classes with a Klein four-group of symmetries have no effective divisor**, because it would have even degree. -/
theorem not_effective {f : Fin 5 → Letters φ} (hf : ∑ i, f i = 0) (h01 : f ∘ swap 0 1 = f) (h23 : f ∘ swap 2 3 = f) :
    ¬ IsEffective (wordClass φ θ f) := by
  rintro ⟨D, hD, hDf⟩
  have hD2 : (2 : ℤ) • divCl D = divCl K := by rw [hDf, wordClass_two hφ hf, h2]
  have key : ∀ π : S5, π⁻¹ = π → f ∘ π = f → move (φ π) D = D := fun π hπ h => by
    refine hφ.bring.effective_unique hc hK (move_effective hD _) hD ?_ hD2
    change φ π • divCl D = divCl D
    rw [hDf, smul_wordClass hφ hθ π hf, hπ]
    exact congrArg _ h
  have h3 := hφ.even_degree (key _ (swap_inv _ _) h01) (key _ (swap_inv _ _) h23)
  rw [degree_three hK hD2] at h3
  exact absurd h3 (by decide)

omit hc hθ in
/-- The word of a tritangent plane. -/
theorem exists_word {D : curvePoints k E →₀ ℤ} {v : Fin 5 → k} (hD : IsSection z K ((2 : ℤ) • D) v) :
    ∃ f : Fin 5 → Letters φ, ∑ i, f i = 0 ∧ wordClass φ θ f = divCl D :=
  exists_wordClass hφ (by
    rw [h2]
    exact two_smul_divCl.2 (mem_principal.2 ⟨_, hD.1, fun ν => by rw [Finsupp.sub_apply, hD.2]; ring⟩))

omit h2 hc in
/-- A permutation that fixes the plane fixes the word. -/
theorem word_fixed {D : curvePoints k E →₀ ℤ} {v : Fin 5 → k} (hD : IsSection z K ((2 : ℤ) • D) v) {f : Fin 5 → Letters φ}
    (hf : ∑ i, f i = 0) (hw : wordClass φ θ f = divCl D) {π : S5} (hv : v ∘ π = v) : (fun i => f (π⁻¹ i)) = f := by
  have h1 := hφ.section_move hK (a := v) π (by rwa [hv])
  have h3 : move (φ π) D = D := Finsupp.ext fun ν => by
    have e1 := h1.2 ν
    have e2 := hD.2 ν
    rw [map_zsmul, Finsupp.smul_apply, smul_eq_mul] at e1
    rw [Finsupp.smul_apply, smul_eq_mul] at e2
    omega
  refine wordClass_injective hφ (sum_comp_zero hf π⁻¹) hf (θ := θ) ?_
  rw [← smul_wordClass hφ hθ π hf, hw]
  exact congrArg divCl h3

/-- Words that agree up to a permutation come from planes that agree up to this permutation. -/
theorem plane_eq {D D' : curvePoints k E →₀ ℤ} {v v' : Fin 5 → k} (h0 : ∀ ν, 0 ≤ D ν) (h0' : ∀ ν, 0 ≤ D' ν)
    (hD : IsSection z K ((2 : ℤ) • D) v) (hD' : IsSection z K ((2 : ℤ) • D') v') {f f' : Fin 5 → Letters φ} (hf : ∑ i, f i = 0)
    (hf' : ∑ i, f' i = 0) (hw : wordClass φ θ f = divCl D) (hw' : wordClass φ θ f' = divCl D') (π : S5) (h : ∀ i, f' i = f (π i)) :
    ∃ c d : k, ∀ i, v' i = c * v (π i) + d := by
  have h1 : φ π⁻¹ • divCl D = divCl D' := by
    rw [← hw, ← hw', smul_wordClass hφ hθ π⁻¹ hf, inv_inv]
    exact congrArg _ (funext fun i => (h i).symm)
  have h3 : move (φ π⁻¹) D = D' :=
    hφ.bring.effective_unique hc hK (move_effective h0 _) h0' h1 (by rw [← hw', wordClass_two hφ hf', h2])
  have h4 := hφ.section_move hK (a := v ∘ π) π⁻¹ (by
    rwa [Function.comp_assoc, show (π : Fin 5 → Fin 5) ∘ (π⁻¹ : S5) = id from funext fun i => Perm.apply_inv_self π i, Function.comp_id])
  rw [map_zsmul, h3] at h4
  exact hφ.bring.section_unique hD' h4

/-- **The letters.** There are four letters, and the words `rep i`, `i ≥ 10`, give effective classes. -/
theorem exists_letters_curve : ∃ ψ : Let ≃+ Letters φ, ∀ i : Fin 14, 10 ≤ i.1 → IsEffective (wordClass φ θ (ψ ∘ rep i)) := by
  letI := torAct φ
  obtain ⟨hfin, hcard⟩ := hφ.card_letters_le
  have hz := hφ.bring
  obtain ⟨α, β, γ, hR⟩ := exists_isRoots (k := k)
  obtain ⟨nab, nag, nbg, na1, nb1, ng1, na0, nb0, ng0⟩ := roots_ne hR
  have hroot : ∀ X, X = α ∨ X = β ∨ X = γ → X ^ 3 + 2 * X ^ 2 + 3 * X + 4 = 0 := by
    have h : ∀ X, X ^ 3 + 2 * X ^ 2 + 3 * X + 4 = (X - α) * (X - β) * (X - γ) := fun X => by rw [hR.eval]; ring
    rintro X (rfl | rfl | rfl) <;> rw [h] <;> ring
  have hR1 : IsRoots 1 β γ α := ⟨by linear_combination hR.e1, by linear_combination hR.e2, by linear_combination hR.e3⟩
  have hR2 : IsRoots 1 γ α β := ⟨by linear_combination hR.e1, by linear_combination hR.e2, by linear_combination hR.e3⟩
  -- the square of a root is not the product of the other two
  have hsq : ∀ X Y Z : k, X ^ 3 + 2 * X ^ 2 + 3 * X + 4 = 0 → X * Y * Z = -4 → X ≠ 0 → X ^ 2 ≠ Y * Z := by
    intro X Y Z h1 h3 hX h
    have h4 : X ^ 3 = -4 := by linear_combination X * h + h3
    have h5 : X * (2 * X + 3) = 0 := by linear_combination h1 - h4
    have h6 := (mul_eq_zero.1 h5).resolve_left hX
    have h7 : (5 : k) = 0 := by linear_combination 8 * h4 - (4 * X ^ 2 - 6 * X + 9) * h6
    norm_num at h7
  -- the three planes of the first kind
  let b' : Fin 3 → k := ![β, γ, α]
  let c' : Fin 3 → k := ![γ, α, β]
  let v : Fin 3 → Fin 5 → k := fun j => ![0, 0, 0, c' j, -b' j]
  have hpl : ∀ j, ∃ P : Fin 3 → curvePoints k E, IsSection z K ((2 : ℤ) • ∑ i, Finsupp.single (P i) (1 : ℤ)) (v j) := by
    intro j; fin_cases j
    exacts [exists_plane_twenty hR hz hK, exists_plane_twenty hR1 hz hK, exists_plane_twenty hR2 hz hK]
  choose P hP using hpl
  have pos : ∀ (Q : Fin 3 → curvePoints k E) ν, 0 ≤ (∑ i, Finsupp.single (Q i) (1 : ℤ)) ν := fun Q ν => by
    rw [Finsupp.finset_sum_apply]
    exact Finset.sum_nonneg fun i _ => Finsupp.single_nonneg.2 zero_le_one ν
  choose f hf hw using fun j => exists_word hφ hK h2 (hP j)
  have hv1 : ∀ j, v j ∘ swap 0 1 = v j := fun j => by funext i; fin_cases i <;> rfl
  have hv2 : ∀ j, v j ∘ swap 1 2 = v j := fun j => by funext i; fin_cases i <;> rfl
  have f1 : ∀ j, f j 0 = f j 1 := fun j => (congrFun (word_fixed hφ hK hθ (hP j) (hf j) (hw j) (hv1 j)) 1)
  have f2 : ∀ j, f j 1 = f j 2 := fun j => (congrFun (word_fixed hφ hK hθ (hP j) (hf j) (hw j) (hv2 j)) 2)
  have hfe : ∀ j, f j = ![f j 0, f j 0, f j 0, f j 3, f j 4] := fun j => by
    funext i; fin_cases i
    exacts [rfl, (f1 j).symm, ((f1 j).trans (f2 j)).symm, rfl, rfl]
  -- the plane of the second kind
  obtain ⟨Q, hQ⟩ := exists_plane_sixty hR hz hK
  obtain ⟨g, hg, hgw⟩ := exists_word hφ hK h2 hQ
  have g1 : g 0 = g 1 := congrFun (word_fixed hφ hK hθ hQ hg hgw (π := swap 0 1) (by funext i; fin_cases i <;> rfl)) 1
  have hge : g = ![g 0, g 0, g 2, g 3, g 4] := by
    funext i; fin_cases i
    exacts [rfl, g1.symm, rfl, rfl, rfl]
  have hcoef : ∀ X, X = α ∨ X = β ∨ X = γ → X ≠ 1 → (1 - X) * (X + 4) ≠ 0 := by
    intro X hX hX1 h
    rcases mul_eq_zero.1 h with h | h
    · exact hX1 (sub_eq_zero.1 h).symm
    · have := hroot X hX
      rw [eq_neg_of_add_eq_zero_left h] at this
      norm_num at this
  have hgx : g 0 ≠ g 2 ∧ g 0 ≠ g 3 ∧ g 0 ≠ g 4 := by
    refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
    · obtain ⟨c, d, hcd⟩ := plane_eq hφ hc hK hθ h2 (pos Q) (pos Q) hQ hQ hg hg hgw hgw (swap 0 2) fun i => by
        fin_cases i <;> first | rfl | exact h | exact h.symm
      have e1 : (0 : k) = c * 0 + d := hcd 1
      have e2 : (0 : k) = c * ((1 - α) * (α + 4)) + d := hcd 0
      have e3 : (1 - α) * (α + 4) = c * 0 + d := hcd 2
      exact hcoef α (.inl rfl) na1 (by rw [e3, ← e1])
    · obtain ⟨c, d, hcd⟩ := plane_eq hφ hc hK hθ h2 (pos Q) (pos Q) hQ hQ hg hg hgw hgw (swap 0 3) fun i => by
        fin_cases i <;> first | rfl | exact h | exact h.symm
      have e1 : (0 : k) = c * 0 + d := hcd 1
      have e3 : (1 - β) * (β + 4) = c * 0 + d := hcd 3
      exact hcoef β (.inr (.inl rfl)) nb1 (by rw [e3, ← e1])
    · obtain ⟨c, d, hcd⟩ := plane_eq hφ hc hK hθ h2 (pos Q) (pos Q) hQ hQ hg hg hgw hgw (swap 0 4) fun i => by
        fin_cases i <;> first | rfl | exact h | exact h.symm
      have e1 : (0 : k) = c * 0 + d := hcd 1
      have e3 : (1 - γ) * (γ + 4) = c * 0 + d := hcd 4
      exact hcoef γ (.inr (.inr rfl)) ng1 (by rw [e3, ← e1])
  -- the three words of the first kind differ
  have hbc : ∀ i j : Fin 3, i ≠ j → c' i * b' j ≠ c' j * b' i ∧ c' i * c' j ≠ b' i * b' j := by
    have e3 : α * β * γ = -4 := by linear_combination hR.e3
    have qa := hsq α β γ (hroot α (.inl rfl)) e3 na0
    have qb := hsq β γ α (hroot β (.inr (.inl rfl))) (by linear_combination e3) nb0
    have qc := hsq γ α β (hroot γ (.inr (.inr rfl))) (by linear_combination e3) ng0
    intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | skip
    · exact ⟨fun (h : γ * γ = α * β) => qc (by linear_combination h), fun (h : γ * α = β * γ) => nab (mul_left_cancel₀ ng0 (by linear_combination h))⟩
    · exact ⟨fun (h : γ * α = β * β) => qb (by linear_combination -h), fun (h : γ * β = β * α) => nag (mul_left_cancel₀ nb0 (by linear_combination -h))⟩
    · exact ⟨fun (h : α * β = γ * γ) => qc (by linear_combination -h), fun (h : α * γ = γ * β) => nab (mul_left_cancel₀ ng0 (by linear_combination h))⟩
    · exact ⟨fun (h : α * α = β * γ) => qa (by linear_combination h), fun (h : α * β = γ * α) => nbg (mul_left_cancel₀ na0 (by linear_combination h))⟩
    · exact ⟨fun (h : β * β = γ * α) => qb (by linear_combination h), fun (h : β * γ = α * β) => nag (mul_left_cancel₀ nb0 (by linear_combination -h))⟩
    · exact ⟨fun (h : β * γ = α * α) => qa (by linear_combination -h), fun (h : β * α = α * γ) => nbg (mul_left_cancel₀ na0 (by linear_combination h))⟩
  have hne : ∀ i j, i ≠ j → f i 0 = f j 0 → ¬ (f i 3 = f j 3 ∧ f i 4 = f j 4) ∧ ¬ (f i 3 = f j 4 ∧ f i 4 = f j 3) := by
    intro i j hij h
    have a1 : f i 1 = f j 1 := by rw [← f1, ← f1, h]
    have a2 : f i 2 = f j 2 := by rw [← f2, ← f2, a1]
    constructor
    · rintro ⟨h3, h4⟩
      obtain ⟨c, d, hcd⟩ := plane_eq hφ hc hK hθ h2 (pos (P j)) (pos (P i)) (hP j) (hP i) (hf j) (hf i) (hw j) (hw i) 1 fun l => by
        fin_cases l
        exacts [h, a1, a2, h3, h4]
      have e0 : (0 : k) = c * 0 + d := hcd 0
      have e3 : c' i = c * c' j + d := hcd 3
      have e4 : -b' i = c * -b' j + d := hcd 4
      exact (hbc i j hij).1 (by linear_combination b' j * e3 + c' j * e4 - (b' j + c' j) * e0)
    · rintro ⟨h3, h4⟩
      obtain ⟨c, d, hcd⟩ := plane_eq hφ hc hK hθ h2 (pos (P j)) (pos (P i)) (hP j) (hP i) (hf j) (hf i) (hw j) (hw i) (swap 3 4) fun l => by
        fin_cases l
        exacts [h, a1, a2, h3, h4]
      have e0 : (0 : k) = c * 0 + d := hcd 0
      have e3 : c' i = c * -b' j + d := hcd 3
      have e4 : -b' i = c * c' j + d := hcd 4
      exact (hbc i j hij).2 (by linear_combination c' j * e3 + b' j * e4 - (b' j + c' j) * e0)
  haveI : Finite (Letters φ) := hfin
  obtain ⟨ψ, hψ⟩ := exists_letters (W := Letters φ) (fun w => Subtype.ext (hφ.isEvenModule.two w.1)) hcard
    (P := fun f => ∑ i, f i = 0 ∧ IsEffective (wordClass φ θ f))
    (fun f π h => ⟨sum_comp_zero h.1 π, by
      have := h.2.smul (φ π⁻¹)
      rw [smul_wordClass hφ hθ π⁻¹ h.1, inv_inv] at this
      exact this⟩)
    (fun f h01 h23 h => not_effective hφ hc hK hθ h2 h.1 h01 h23 h.2)
    (a := fun j => f j 0) (b := fun j => f j 3) (c := fun j => f j 4)
    (fun j => by
      have h3 := hf j
      rw [Fin.sum_univ_five, ← f2, ← f1] at h3
      have h4 : f j 0 + f j 0 = 0 := Subtype.ext (hφ.isEvenModule.two (f j 0).1)
      rwa [h4, zero_add] at h3)
    (fun j => by rw [← hfe j]; exact ⟨hf j, _, pos (P j), (hw j).symm⟩) hne
    (x := g 0) (p := g 2) (q := g 3) (r := g 4)
    (by
      have h3 := hg
      rw [Fin.sum_univ_five, ← g1] at h3
      have h4 : g 0 + g 0 = 0 := Subtype.ext (hφ.isEvenModule.two (g 0).1)
      rwa [h4, zero_add] at h3)
    (by rw [← hge]; exact ⟨hg, _, pos Q, hgw.symm⟩) hgx
  exact ⟨ψ, fun i hi => (hψ i hi).2⟩

end planes

end RiemannRoch
