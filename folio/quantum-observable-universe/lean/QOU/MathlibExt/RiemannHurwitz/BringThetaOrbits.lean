/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.BringThetaCharacteristics

/-!
# The 256 theta characteristics of Bring's curve

`IsBring.theta_orbits` and `IsBring.theta_count`: the statements of Braden and Disney-Hogg, for the function field of Bring's curve over an
algebraically closed field of characteristic zero. The proof is in `BringThetaCharacteristics`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Corollary 5.7 and Theorem 5.9.
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

open Polynomial MulAction Equiv SymmetricFive

namespace RiemannRoch

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E] {z : Fin 5 → E}

/-- The dimension of `L(D)` for a theta characteristic: one if its class is effective, and zero if not. -/
theorem IsBring.finrank_theta (hz : IsBring k z) {K D : curvePoints k E →₀ ℤ} (hc : IsCanonicalDivisor k 4 K)
    (hK : IsCoordinateDivisor z K) (hD : (2 : ℤ) • divCl D = divCl K) :
    (IsEffective (divCl D) → Module.finrank k (riemannSpace D) = 1) ∧ (¬ IsEffective (divCl D) → Module.finrank k (riemannSpace D) = 0) := by
  have h1 := hz.finrank_le_one hc hK (two_smul_divCl.1 hD)
  have hfin : Module.Finite k (riemannSpace D) := by
    obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
    obtain ⟨x, t, c, hm, -, -⟩ := exists_model_of_isBring hz hζ
    obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ (by norm_num) (by norm_num)
    rw [riemannSpace_eq]
    exact (riemann k E _).1
  rw [isEffective_iff hK.div]
  constructor
  · rintro ⟨f, hf, hf0⟩
    have : 0 < Module.finrank k (riemannSpace D) :=
      Module.finrank_pos_iff_exists_ne_zero.2 ⟨⟨f, hf⟩, fun h => hf0 (congrArg Subtype.val h)⟩
    omega
  · intro h
    by_contra hn
    obtain ⟨⟨f, hf⟩, hf0⟩ := Module.finrank_pos_iff_exists_ne_zero.1 (Nat.pos_of_ne_zero hn)
    exact h ⟨f, hf, fun h0 => hf0 (Subtype.ext h0)⟩

/-- **The orbits of the theta characteristics of Bring's curve.** Let `K` be a canonical divisor. The classes `x` with `2 x = [K]` form
fourteen orbits of the automorphism group. Ten of them have the sizes 1, 5, 5, 5, 10, 10, 10, 30, 30, 30, and there `dim L(D) = 0`. The other
four have the sizes 20, 20, 20, 60, and there `dim L(D) = 1`.

Cited result: s40879-023-00706-0#corollary:5.7 (part; missing: the statement for the Riemann surface, which is
`RiemannSurfaceField.bring_theta_orbits`)

Cited result: s40879-023-00706-0#theorem:5.9 (part; missing: the same statement) -/
theorem IsBring.theta_orbits (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hc : IsCanonicalDivisor k 4 K) :
    ∃ r : Fin 14 → DivCl k E, (∀ x : DivCl k E, (2 : ℤ) • x = divCl K ↔ ∃ i, x ∈ orbit (E ≃ₐ[k] E) (r i)) ∧
      (∀ i j, r i ∈ orbit (E ≃ₐ[k] E) (r j) → i = j) ∧
      (∀ i, (orbit (E ≃ₐ[k] E) (r i)).ncard = (![1, 5, 5, 5, 10, 10, 10, 30, 30, 30, 20, 20, 20, 60] : Fin 14 → ℕ) i) ∧
      ∀ i (D : curvePoints k E →₀ ℤ), divCl D ∈ orbit (E ≃ₐ[k] E) (r i) →
        Module.finrank k (riemannSpace D) = if i.1 < 10 then 0 else 1 := by
  obtain ⟨φ, hφ⟩ := hz.exists_bringAut
  obtain ⟨K₁, hc₁, hd, hns, -, hdiv⟩ := exists_coordinate_divisor hz
  have hK : IsCoordinateDivisor z K₁ := ⟨hd, fun ν => (hns ν).1, fun ν => (hns ν).2, hdiv⟩
  obtain ⟨K₂, Θ, hc₂, hΘ, hinv, -⟩ := hz.unique_theta
  have hKK : divCl K = divCl K₁ := hz.canonical_unique hc₁ hc
  have hθ2 : (2 : ℤ) • divCl Θ = divCl K₁ := (two_smul_divCl.2 hΘ).trans (hz.canonical_unique hc₁ hc₂)
  have hθ : ∀ σ : E ≃ₐ[k] E, σ • divCl Θ = divCl Θ := fun σ => divCl_eq_iff.2 (hinv σ)
  obtain ⟨ψ, hψ⟩ := exists_letters_curve hφ hc₁ hK hθ hθ2
  have hs : ∀ i, ∑ j, (ψ ∘ rep i) j = 0 := fun i => by
    simp only [Function.comp_apply, ← map_sum, rep_sum, map_zero]
  -- the orbits are the orbits of words
  have horb : ∀ i x, x ∈ orbit (E ≃ₐ[k] E) (wordClass φ (divCl Θ) (ψ ∘ rep i)) ↔
      ∃ w ∈ words i, wordClass φ (divCl Θ) (ψ ∘ w) = x := by
    intro i x
    constructor
    · rintro ⟨σ, rfl⟩
      obtain ⟨π, rfl⟩ := φ.surjective σ
      exact ⟨rep i ∘ (π⁻¹ : S5), Finset.mem_image.2 ⟨π⁻¹, Finset.mem_univ _, rfl⟩, (smul_wordClass hφ hθ π (hs i)).symm⟩
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨π, -, rfl⟩ := Finset.mem_image.1 hw
      refine ⟨φ π⁻¹, ?_⟩
      change φ π⁻¹ • _ = _
      rw [smul_wordClass hφ hθ π⁻¹ (hs i), inv_inv]; rfl
  have hsw : ∀ i, ∀ w ∈ words i, ∑ j, (ψ ∘ w) j = 0 := fun i w hw => by
    obtain ⟨π, -, rfl⟩ := Finset.mem_image.1 hw
    exact sum_comp_zero (hs i) π
  have hinj : ∀ {v w : Fin 5 → Let}, ∑ j, (ψ ∘ v) j = 0 → ∑ j, (ψ ∘ w) j = 0 →
      wordClass φ (divCl Θ) (ψ ∘ v) = wordClass φ (divCl Θ) (ψ ∘ w) → v = w := fun hv hw h =>
    ψ.injective.comp_left (wordClass_injective hφ hv hw h)
  have hall : ∀ x : DivCl k E, (2 : ℤ) • x = divCl K ↔ ∃ i, x ∈ orbit (E ≃ₐ[k] E) (wordClass φ (divCl Θ) (ψ ∘ rep i)) := by
    intro x
    constructor
    · intro hx
      obtain ⟨f, hf, rfl⟩ := exists_wordClass hφ (θ := divCl Θ) (hx.trans (hKK.trans hθ2.symm))
      have h1 : ∑ j, (ψ.symm ∘ f) j = 0 := by simp only [Function.comp_apply, ← map_sum, hf, map_zero]
      obtain ⟨i, π, h⟩ := exists_rep h1
      refine ⟨i, (horb i _).2 ⟨rep i ∘ π, Finset.mem_image.2 ⟨π, Finset.mem_univ _, rfl⟩, ?_⟩⟩
      rw [← h]
      exact congrArg _ (funext fun j => ψ.apply_symm_apply (f j))
    · rintro ⟨i, hi⟩
      obtain ⟨w, hw, rfl⟩ := (horb i x).1 hi
      rw [wordClass_two hφ (hsw i w hw), hθ2, hKK]
  refine ⟨fun i => wordClass φ (divCl Θ) (ψ ∘ rep i), hall, fun i j h => ?_, fun i => ?_, fun i D hD => ?_⟩
  · obtain ⟨w, hw, h1⟩ := (horb j _).1 h
    have h2 := hinj (hsw j w hw) (hs i) h1
    obtain ⟨π, -, h3⟩ := Finset.mem_image.1 hw
    exact rep_unique i j π (h2.symm.trans h3.symm)
  · have h1 : orbit (E ≃ₐ[k] E) (wordClass φ (divCl Θ) (ψ ∘ rep i)) =
        (fun w => wordClass φ (divCl Θ) (ψ ∘ w)) '' (words i : Set (Fin 5 → Let)) := Set.ext fun x => horb i x
    have hio : Set.InjOn (fun w => wordClass φ (divCl Θ) (ψ ∘ w)) (words i : Set (Fin 5 → Let)) := fun v hv w hw h =>
      hinj (hsw i v (Finset.mem_coe.1 hv)) (hsw i w (Finset.mem_coe.1 hw)) h
    rw [h1, Set.ncard_image_of_injOn hio, Set.ncard_coe_finset, card_words]; rfl
  · have h2 : (2 : ℤ) • divCl D = divCl K₁ := ((hall _).2 ⟨i, hD⟩).trans hKK
    obtain ⟨h3, h4⟩ := hz.finrank_theta hc₁ hK h2
    obtain ⟨σ, hσ⟩ := hD
    have hσ : σ • wordClass φ (divCl Θ) (ψ ∘ rep i) = divCl D := hσ
    split_ifs with hi
    · refine h4 fun h => ?_
      obtain ⟨e1, e2⟩ := rep_invariant i hi
      refine not_effective hφ hc₁ hK hθ hθ2 (hs i) (by rw [Function.comp_assoc, e1]) (by rw [Function.comp_assoc, e2]) ?_
      have := h.smul σ⁻¹
      rwa [← hσ, inv_smul_smul] at this
    · refine h3 ?_
      rw [← hσ]
      exact (hψ i (not_lt.1 hi)).smul σ

/-- **The number of theta characteristics of Bring's curve.** There are 120 classes `x = [D]` with `2 x = [K]` and `dim L(D)` odd, and 136 with
`dim L(D)` even. These are the totals of Corollary 5.7 and Theorem 5.9 of the source. -/
theorem IsBring.theta_count (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hc : IsCanonicalDivisor k 4 K) :
    {x : DivCl k E | (2 : ℤ) • x = divCl K ∧ ∃ D, divCl D = x ∧ Odd (Module.finrank k (riemannSpace D))}.ncard = 120 ∧
      {x : DivCl k E | (2 : ℤ) • x = divCl K ∧ ∃ D, divCl D = x ∧ Even (Module.finrank k (riemannSpace D))}.ncard = 136 := by
  obtain ⟨r, h1, h2, h3, h4⟩ := hz.theta_orbits hc
  have hfin : ∀ i, (orbit (E ≃ₐ[k] E) (r i)).Finite := fun i => Set.finite_of_ncard_ne_zero (by
    rw [h3]; revert i; decide)
  -- the union of some of the orbits
  have key : ∀ s : Finset (Fin 14), {x : DivCl k E | ∃ i ∈ s, x ∈ orbit (E ≃ₐ[k] E) (r i)}.ncard =
      ∑ i ∈ s, (![1, 5, 5, 5, 10, 10, 10, 30, 30, 30, 20, 20, 20, 60] : Fin 14 → ℕ) i := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s hi ih =>
      have e : {x : DivCl k E | ∃ j ∈ insert i s, x ∈ orbit (E ≃ₐ[k] E) (r j)} =
          orbit (E ≃ₐ[k] E) (r i) ∪ {x | ∃ j ∈ s, x ∈ orbit (E ≃ₐ[k] E) (r j)} := by
        ext x; simp
      have hf : {x : DivCl k E | ∃ j ∈ s, x ∈ orbit (E ≃ₐ[k] E) (r j)}.Finite :=
        (s.finite_toSet.biUnion fun j _ => hfin j).subset fun x ⟨j, hj, hx⟩ => Set.mem_biUnion hj hx
      rw [e, Set.ncard_union_eq _ (hfin i) hf, h3, ih, Finset.sum_insert hi]
      rw [Set.disjoint_left]
      rintro x hx ⟨j, hj, hx'⟩
      have := h2 i j (orbit_eq_iff.1 ((orbit_eq_iff.2 hx).symm.trans (orbit_eq_iff.2 hx')))
      exact hi (this ▸ hj)
  have hdim : ∀ (p : ℕ → Prop) (s : Finset (Fin 14)), (∀ i, p (if i.1 < 10 then 0 else 1) ↔ i ∈ s) →
      {x : DivCl k E | (2 : ℤ) • x = divCl K ∧ ∃ D, divCl D = x ∧ p (Module.finrank k (riemannSpace D))} =
        {x | ∃ i ∈ s, x ∈ orbit (E ≃ₐ[k] E) (r i)} := by
    intro p s hs
    ext x
    constructor
    · rintro ⟨hx, D, rfl, hp⟩
      obtain ⟨i, hi⟩ := (h1 _).1 hx
      rw [h4 i D hi] at hp
      exact ⟨i, (hs i).1 hp, hi⟩
    · rintro ⟨i, hi, hx⟩
      obtain ⟨D, rfl⟩ := QuotientAddGroup.mk_surjective x
      refine ⟨(h1 _).2 ⟨i, hx⟩, D, rfl, ?_⟩
      rw [h4 i D hx]
      exact (hs i).2 hi
  constructor
  · rw [hdim (fun n => Odd n) {10, 11, 12, 13} (by decide), key]; decide
  · rw [hdim (fun n => Even n) {0, 1, 2, 3, 4, 5, 6, 7, 8, 9} (by decide), key]; decide

end RiemannRoch
