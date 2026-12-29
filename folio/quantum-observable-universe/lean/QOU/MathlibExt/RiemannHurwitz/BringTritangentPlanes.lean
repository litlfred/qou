/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.BringTwoTorsion
import QOU.MathlibExt.RiemannHurwitz.BringOneSection

/-!
# Two kinds of tritangent planes of Bring's curve

Let `α, β, γ` be the roots of `X³ + 2X² + 3X + 4`.

* `exists_plane_twenty`: the plane `γ z₃ = β z₄` touches the curve in three points.
* `exists_plane_sixty`: the plane `Σ (pᵢ - 1) (pᵢ + 4) zᵢ = 0`, `p = (1, 1, α, β, γ)`, touches the curve at `p`, and at the two points
  `(δ, δ', 1 + α + α², 1 + β + β², 1 + γ + γ²)`, where `δ, δ'` are the roots of `X² - X + 4`.

A plane `Σ aᵢ zᵢ = 0` contains the tangent of the curve at `v` when `aᵢ = l + m vᵢ + n vᵢ²` (`tangent_near`).

The section of a plane moves with the plane (`BringAut.section_move`), and planes with the same section are equal
(`IsBring.section_unique`). So the permutations that fix the section are those that fix the plane.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Section 5.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial MulAction Equiv SymmetricFive BringWeierstrassPoints BringCyclicFixedPoints BringOsculatingPlane

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- The linear form with coefficients `a`. -/
def form (z : Fin 5 → E) (a : Fin 5 → k) : E := ∑ i, algebraMap k E (a i) * z i

/-- `D` is the section of the curve by the plane with coefficients `a`. -/
def IsSection (z : Fin 5 → E) (K : curvePoints k E →₀ ℤ) (D : curvePoints k E →₀ ℤ) (a : Fin 5 → k) : Prop :=
  form z a ≠ 0 ∧ ∀ ν : curvePoints k E, D ν = K ν + ν.1 (form z a)

variable [IsAlgClosed k] [CharZero k] {z : Fin 5 → E} {K : curvePoints k E →₀ ℤ}

theorem place_smul (τ : E ≃ₐ[k] E) (μ : curvePoints k E) (f : E) : (τ • μ).1 (τ f) = μ.1 f := by
  change μ.1 (τ.symm (τ f)) = _
  rw [τ.symm_apply_apply]

theorem place_div (ν : curvePoints k E) {f f' : E} (hf : f ≠ 0) (hf' : f' ≠ 0) : ν.1 (f / f') = ν.1 f - ν.1 f' := by
  rw [div_eq_mul_inv, ν.2.1.mul _ _ hf (inv_ne_zero hf'), ν.2.1.inv hf', sub_eq_add_neg]

/-- **The section moves with the plane.** -/
theorem BringAut.section_move {φ : S5 ≃* (E ≃ₐ[k] E)} (hφ : BringAut k z φ) (hK : IsCoordinateDivisor z K) {D : curvePoints k E →₀ ℤ}
    {a : Fin 5 → k} (π : S5) (hD : IsSection z K D (a ∘ π)) : IsSection z K (move (φ π) D) a := by
  obtain ⟨h0, hD⟩ := hD
  have hform : ∀ j, φ π (form z (a ∘ π) / z j) = form z a / z (π j) := fun j => by
    rw [form, form, Finset.sum_div, Finset.sum_div, map_sum]
    refine Eq.trans ?_ (Equiv.sum_comp π fun i => algebraMap k E (a i) * z i / z (π j))
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [mul_div_assoc, mul_div_assoc, map_mul, AlgEquiv.commutes, hφ.apply]; rfl
  have hz : ∀ j, z j ≠ 0 → z (π j) ≠ 0 := fun j hj h => by
    have := hφ.apply π j j
    rw [div_self hj, map_one, h, div_zero] at this
    exact one_ne_zero this
  have key : ∀ ν : curvePoints k E, form z a ≠ 0 ∧ K (φ π • ν) + (φ π • ν).1 (form z a) = K ν + ν.1 (form z (a ∘ π)) := by
    intro ν
    -- a coordinate of least order
    obtain ⟨j, hj⟩ := hK.sharp ν
    have hj0 : z j ≠ 0 := fun h => hj (.inl h)
    have h1 : ν.1 (z j) = -K ν := by
      have h2 := (hK.near ν j).resolve_left hj0
      have h3 : ¬ -K ν + 1 ≤ ν.1 (z j) := fun h => hj (.inr h)
      omega
    have hpj := hz j hj0
    have h4 : (φ π • ν).1 (z (π j)) = -K (φ π • ν) := by
      obtain ⟨i, hi⟩ := hK.sharp (φ π • ν)
      have hi0 : z i ≠ 0 := fun h => hi (.inl h)
      have h2 := (hK.near (φ π • ν) (π j)).resolve_left hpj
      have h3 : ¬ -K (φ π • ν) + 1 ≤ (φ π • ν).1 (z i) := fun h => hi (.inr h)
      have hi1 : z (π⁻¹ i) ≠ 0 := fun h => by
        have := hφ.apply π (π⁻¹ i) j
        rw [h, zero_div, map_zero, show π (π⁻¹ i) = i from π.apply_symm_apply i] at this
        exact div_ne_zero hi0 hpj this.symm
      have h5 := place_smul (φ π) ν (z (π⁻¹ i) / z j)
      rw [hφ.apply, show π (π⁻¹ i) = i from π.apply_symm_apply i, place_div (φ π • ν) hi0 hpj, place_div ν hi1 hj0] at h5
      have h6 := (hK.near ν (π⁻¹ i)).resolve_left hi1
      omega
    have hf : form z a ≠ 0 := fun h => by
      have := hform j
      rw [h, zero_div, map_eq_zero_iff _ (φ π).injective] at this
      exact div_ne_zero h0 hj0 this
    refine ⟨hf, ?_⟩
    have h5 := place_smul (φ π) ν (form z (a ∘ π) / z j)
    rw [hform, place_div (φ π • ν) hf hpj, place_div ν h0 hj0] at h5
    omega
  refine ⟨?_, fun ν => ?_⟩
  · obtain ⟨v, hv, hB⟩ : ∃ v : Fin 5 → k, v ≠ 0 ∧ OnBring v := by
      obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
      have hs := cyclo_five hζ
      refine ⟨![1, ζ, ζ ^ 2, ζ ^ 3, ζ ^ 4], fun h => one_ne_zero (congrFun h 0), ?_, ?_, ?_⟩ <;>
        simp only [Fin.sum_univ_five, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      · linear_combination hs
      · linear_combination (1 - ζ + ζ ^ 2 - ζ ^ 3 + ζ ^ 4) * hs
      · linear_combination (1 - ζ + ζ ^ 3 - ζ ^ 4 + ζ ^ 5 - ζ ^ 7 + ζ ^ 8) * hs
    exact (key (exists_hasPoint hφ.bring hv hB).choose).1
  · rw [move_apply, hD, ← (key ((φ π)⁻¹ • ν)).2, smul_inv_smul]

set_option maxHeartbeats 1000000 in
/-- The only linear relation between the coordinates is `Σ zᵢ = 0`. -/
theorem IsBring.form_eq_zero (hz : IsBring k z) {u : Fin 5 → k} (hu : form z u = 0) : ∃ d : k, ∀ i, u i = d := by
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, s, hm, hs0, hzz⟩ := exists_model_of_isBring hz hζ
  have h5 : (5 : k) ≠ 0 := by norm_num
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, rfl, hgen, hcd⟩ := hm.exists_functionField hζ (by norm_num) h5
  -- the coefficients in the eigen-coordinates
  have hei := Fintype.linearIndependent_iff.1 (eig_independent hm)
  set e := eig (algebraMap k[X] E X) t with hedef
  have h1 : ∑ i, algebraMap k E (u i) * bl (algebraMap k E ζ) e i = 0 := by
    have h2 : s * ∑ i, algebraMap k E (u i) * bl (algebraMap k E ζ) e i = 0 := by
      rw [← hu, form, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [show z i = s * bl (algebraMap k E ζ) e i from congrFun hzz i]
      ring
    exact (mul_eq_zero.1 h2).resolve_left hs0
  have h2 : ∀ j, ![∑ i : Fin 5, u i * ζ ^ (i : ℕ), -∑ i : Fin 5, u i * ζ ^ (2 * (i : ℕ)), ∑ i : Fin 5, u i * ζ ^ (3 * (i : ℕ)),
      ∑ i : Fin 5, u i * ζ ^ (4 * (i : ℕ))] j = 0 := by
    refine hei _ ?_
    rw [← h1]
    simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Algebra.smul_def, map_neg, map_sum, map_mul,
      map_pow, bl, Finset.sum_mul, neg_mul]
    rw [← Finset.sum_neg_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  have e1 := h2 0
  have e2 := h2 1
  have e3 := h2 2
  have e4 := h2 3
  have hζ5 := hζ.pow_eq_one
  have hs := cyclo_five hζ
  refine ⟨5⁻¹ * ∑ i, u i, fun i => ?_⟩
  have v0 : ((0 : Fin 5) : ℕ) = 0 := rfl
  have v1 : ((1 : Fin 5) : ℕ) = 1 := rfl
  have v2 : ((2 : Fin 5) : ℕ) = 2 := rfl
  have v3 : ((3 : Fin 5) : ℕ) = 3 := rfl
  have v4 : ((4 : Fin 5) : ℕ) = 4 := rfl
  have key : 5 * u i = ∑ j, u j := by
    simp only [Fin.sum_univ_five, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, v0, v1, v2, v3, v4, Nat.mul_zero, Nat.mul_one,
      Nat.reduceMul, pow_zero, pow_one] at e1 e2 e3 e4 ⊢
    fin_cases i <;> dsimp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]
    · linear_combination ζ ^ 0 * e1 + (-1) * ζ ^ 0 * e2 + ζ ^ 0 * e3 + ζ ^ 0 * e4 +
        (u 0 * (0) + u 1 * (-1) + u 2 * (-ζ^4 + ζ^3 - ζ^2 + ζ - 1) + u 3 * (-ζ^8 + ζ^7 - ζ^5 + ζ^4 - ζ^3 + ζ - 1) + u 4 * (-ζ^12 + ζ^11 - ζ^8 + ζ^6 - ζ^4 + ζ - 1)) * hs
    · linear_combination ζ ^ 4 * e1 + (-1) * ζ ^ 8 * e2 + ζ ^ 12 * e3 + ζ ^ 16 * e4 +
        (u 0 * (-ζ^12 + ζ^11 - ζ^8 + ζ^6 - ζ^4 + ζ - 1) + u 1 * (-ζ^16 + ζ^15 - 2*ζ^11 + 2*ζ^10 - 3*ζ^6 + 3*ζ^5 - 4*ζ + 4) + u 2 * (-ζ^20 + ζ^19 - ζ^15 + ζ^13 - ζ^10 + ζ^7 - ζ^5 + ζ - 1) + u 3 * (-ζ^24 + ζ^23 - ζ^19 + ζ^18 - ζ^17 + ζ^16 - ζ^14 + ζ^13 - ζ^12 + ζ^11 - ζ^10 + ζ^8 - ζ^7 + ζ^6 - ζ^5 + ζ - 1) + u 4 * (-ζ^28 + ζ^27 - ζ^23 + ζ^22 - ζ^20 + ζ^19 - ζ^18 + ζ^17 - ζ^15 + ζ^14 - ζ^13 + ζ^11 - ζ^10 + ζ^9 - ζ^8 + ζ^6 - ζ^5 + ζ - 1)) * hs
    · linear_combination ζ ^ 3 * e1 + (-1) * ζ ^ 6 * e2 + ζ ^ 9 * e3 + ζ ^ 12 * e4 +
        (u 0 * (-ζ^8 + ζ^7 - ζ^5 + ζ^4 - ζ^3 + ζ - 1) + u 1 * (-ζ^12 + ζ^11 - ζ^8 + ζ^6 - ζ^4 + ζ - 1) + u 2 * (-ζ^16 + ζ^15 - 2*ζ^11 + 2*ζ^10 - 3*ζ^6 + 3*ζ^5 - 4*ζ + 4) + u 3 * (-ζ^20 + ζ^19 - ζ^15 + ζ^13 - ζ^10 + ζ^7 - ζ^5 + ζ - 1) + u 4 * (-ζ^24 + ζ^23 - ζ^19 + ζ^18 - ζ^17 + ζ^16 - ζ^14 + ζ^13 - ζ^12 + ζ^11 - ζ^10 + ζ^8 - ζ^7 + ζ^6 - ζ^5 + ζ - 1)) * hs
    · linear_combination ζ ^ 2 * e1 + (-1) * ζ ^ 4 * e2 + ζ ^ 6 * e3 + ζ ^ 8 * e4 +
        (u 0 * (-ζ^4 + ζ^3 - ζ^2 + ζ - 1) + u 1 * (-ζ^8 + ζ^7 - ζ^5 + ζ^4 - ζ^3 + ζ - 1) + u 2 * (-ζ^12 + ζ^11 - ζ^8 + ζ^6 - ζ^4 + ζ - 1) + u 3 * (-ζ^16 + ζ^15 - 2*ζ^11 + 2*ζ^10 - 3*ζ^6 + 3*ζ^5 - 4*ζ + 4) + u 4 * (-ζ^20 + ζ^19 - ζ^15 + ζ^13 - ζ^10 + ζ^7 - ζ^5 + ζ - 1)) * hs
    · linear_combination ζ ^ 1 * e1 + (-1) * ζ ^ 2 * e2 + ζ ^ 3 * e3 + ζ ^ 4 * e4 +
        (u 0 * (-1) + u 1 * (-ζ^4 + ζ^3 - ζ^2 + ζ - 1) + u 2 * (-ζ^8 + ζ^7 - ζ^5 + ζ^4 - ζ^3 + ζ - 1) + u 3 * (-ζ^12 + ζ^11 - ζ^8 + ζ^6 - ζ^4 + ζ - 1) + u 4 * (-ζ^16 + ζ^15 - 2*ζ^11 + 2*ζ^10 - 3*ζ^6 + 3*ζ^5 - 4*ζ + 4)) * hs
  rw [← key, inv_mul_cancel_left₀ h5]

/-- **A plane with a given section is unique**, up to the relation `Σ zᵢ = 0`. -/
theorem IsBring.section_unique (hz : IsBring k z) {D : curvePoints k E →₀ ℤ} {a b : Fin 5 → k} (ha : IsSection z K D a)
    (hb : IsSection z K D b) : ∃ c d : k, ∀ i, a i = c * b i + d := by
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, s, hm, hs0, hzz⟩ := exists_model_of_isBring hz hζ
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, rfl, hgen, hcd⟩ := hm.exists_functionField hζ (by norm_num) (by norm_num)
  obtain ⟨c, hc⟩ := exists_eq_const (k := k) (f := form z a / form z b) fun ν => by
    rw [place_div ν ha.1 hb.1]
    have h1 := ha.2 ν
    have h2 := hb.2 ν
    omega
  rw [div_eq_iff hb.1] at hc
  obtain ⟨d, hd⟩ := hz.form_eq_zero (u := fun i => a i - c * b i) (by
    rw [← sub_eq_zero.2 hc, form, form, form, Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by rw [map_sub, map_mul]; ring)
  exact ⟨c, d, fun i => by linear_combination hd i⟩

/-- **The tangent.** A plane with coefficients `l + m vᵢ + n vᵢ²` touches the curve at `v`. -/
theorem tangent_near (hz : IsBring k z) (hK : IsCoordinateDivisor z K) {v : Fin 5 → k} (hv : v ≠ 0) (hB : OnBring v) {ν : curvePoints k E}
    (hν : HasPoint ν.1 z v) {a : Fin 5 → k} {l m n : k} (ha : ∀ i, a i = l + m * v i + n * v i ^ 2) :
    Near ν.1 (-K ν + 2) (form z a) := by
  obtain ⟨y, hy0, hy⟩ := hν
  refine near_of_div ν.2.1 hy0 (ord_scale ν.2.1 ν.2.2.2 hv hy0 hy (hK.near ν) (hK.sharp ν)) ?_
  obtain ⟨b1, b2, b3⟩ := hB
  obtain ⟨c1, c2, c3⟩ := onBring_of_isBring hz
  let w : Fin 5 → E := fun i => z i / y - algebraMap k E (v i)
  have hw : ∀ i, z i / y = algebraMap k E (v i) + w i := fun i => by simp only [w]; ring
  have p : ∀ n : ℕ, ∑ i, z i ^ n = 0 → ∑ i, (algebraMap k E (v i) + w i) ^ n = 0 := fun n h => by
    simp only [← hw, div_pow, ← Finset.sum_div, h, zero_div]
  have q : ∀ n : ℕ, ∑ i, v i ^ n = 0 → ∑ i, algebraMap k E (v i) ^ n = 0 := fun n h => by
    simp only [← map_pow, ← map_sum, h, map_zero]
  have d1 := p 1 (by simpa using c1)
  have d2 := p 2 c2
  have d3 := p 3 c3
  have f1 := q 1 (by simpa using b1)
  have f2 := q 2 b2
  have f3 := q 3 b3
  have e : form z a / y = - (algebraMap k E (m / 2) * ∑ i, w i * w i) - algebraMap k E (n / 3) * ∑ i, w i * w i * w i
      - algebraMap k E n * ∑ i, algebraMap k E (v i) * (w i * w i) := by
    have h2 : algebraMap k E (m / 2) * 2 = algebraMap k E m := by rw [← map_ofNat (algebraMap k E) 2, ← map_mul]; congr 1; ring
    have h3 : algebraMap k E (n / 3) * 3 = algebraMap k E n := by rw [← map_ofNat (algebraMap k E) 3, ← map_mul]; congr 1; ring
    have h4 : form z a / y = ∑ i, algebraMap k E (a i) * (algebraMap k E (v i) + w i) := by
      rw [form, Finset.sum_div]
      exact Finset.sum_congr rfl fun i _ => by rw [mul_div_assoc, hw]
    rw [h4]
    simp only [ha, map_add, map_mul, map_pow]
    rw [← h2, ← h3]
    simp only [Fin.sum_univ_five] at *
    generalize algebraMap k E (m / 2) = m' at *
    generalize algebraMap k E (n / 3) = n' at *
    linear_combination algebraMap k E l * d1 + m' * d2 + m' * f2 + n' * d3 + 2 * n' * f3
  have ww : ∀ i, Near ν.1 2 (w i * w i) := fun i => Near.mul ν.2.1 (hy i) (hy i)
  rw [e]
  refine Near.sub ν.2.1 (Near.sub ν.2.1 (Near.neg ν.2.1 ?_) ?_) ?_
  · exact Near.const_mul ν.2.1 ν.2.2.2 _ (Near.sum ν.2.1 _ _ fun i _ => ww i)
  · exact Near.const_mul ν.2.1 ν.2.2.2 _ (Near.sum ν.2.1 _ _ fun i _ => Near.mono (Near.mul ν.2.1 (ww i) (hy i)) (by norm_num))
  · exact Near.const_mul ν.2.1 ν.2.2.2 _ (Near.sum ν.2.1 _ _ fun i _ => Near.const_mul ν.2.1 ν.2.2.2 _ (ww i))

/-- A plane that touches the curve at three points. -/
theorem section_of_three (hK : IsCoordinateDivisor z K) {a : Fin 5 → k} (ha : form z a ≠ 0) {P : Fin 3 → curvePoints k E}
    (hP : Function.Injective P) (h : ∀ i, Near (P i).1 (-K (P i) + 2) (form z a)) :
    IsSection z K ((2 : ℤ) • ∑ i, Finsupp.single (P i) (1 : ℤ)) a := by
  have hs : ∀ i, (∑ j, Finsupp.single (P j) (1 : ℤ)) (P i) = 1 := fun i => by
    rw [Finsupp.finset_sum_apply, Finset.sum_eq_single i (fun j _ hj => Finsupp.single_eq_of_ne fun h => hj (hP h.symm)) (by simp),
      Finsupp.single_eq_same]
  refine ⟨ha, section_divisor hK.deg hK.near hK.div ha ?_ fun ν hν => ?_⟩
  · rw [Finsupp.sum_smul_index fun _ => rfl, ← Finsupp.mul_sum, Fin.sum_univ_three, Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl),
      Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), Finsupp.sum_single_index rfl, Finsupp.sum_single_index rfl,
      Finsupp.sum_single_index rfl]
    norm_num
  · have : ∃ i, P i = ν := by
      by_contra hn
      push_neg at hn
      rw [Finsupp.smul_apply, Finsupp.finset_sum_apply, Finset.sum_eq_zero fun i _ => Finsupp.single_eq_of_ne (hn i).symm] at hν
      simp at hν
    obtain ⟨i, rfl⟩ := this
    rw [Finsupp.smul_apply, hs]
    exact h i

variable {α β γ : k} (hR : IsRoots 1 α β γ)
include hR

/-- **The plane `γ z₃ = β z₄` touches the curve in three points.** -/
theorem exists_plane_twenty (hz : IsBring k z) (hK : IsCoordinateDivisor z K) : ∃ P : Fin 3 → curvePoints k E,
    IsSection z K ((2 : ℤ) • ∑ i, Finsupp.single (P i) (1 : ℤ)) ![0, 0, 0, γ, -β] := by
  have hB := onBring_doublePoint hR
  have p1 : (![α, 1, 1, β, γ] : Fin 5 → k) ≠ 0 := fun h0 => one_ne_zero (α := k) (congrFun h0 1)
  have p2 : (![1, α, 1, β, γ] : Fin 5 → k) ≠ 0 := fun h0 => one_ne_zero (α := k) (congrFun h0 0)
  have p3 : (![1, 1, α, β, γ] : Fin 5 → k) ≠ 0 := fun h0 => one_ne_zero (α := k) (congrFun h0 0)
  have e1 : (![α, 1, 1, β, γ] : Fin 5 → k) = doublePoint 1 α β γ ∘ swap (0 : Fin 5) 2 := by funext i; fin_cases i <;> rfl
  have e2 : (![1, α, 1, β, γ] : Fin 5 → k) = doublePoint 1 α β γ ∘ swap (1 : Fin 5) 2 := by funext i; fin_cases i <;> rfl
  obtain ⟨W₁, h1⟩ := exists_hasPoint hz p1 (e1 ▸ hB.comp _)
  obtain ⟨W₂, h2⟩ := exists_hasPoint hz p2 (e2 ▸ hB.comp _)
  obtain ⟨W₃, h3⟩ := exists_hasPoint hz p3 hB
  obtain ⟨h4, h5⟩ := tritangent_section hR hz hK h1 h2 h3
  have e : (triForm β γ : Fin 5 → k) = ![0, 0, 0, γ, -β] := rfl
  rw [e] at h4 h5
  refine ⟨![W₁, W₂, W₃], h4, fun ν => ?_⟩
  refine Eq.trans ?_ (h5 ν)
  simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, smul_add, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- **The plane `Σ (1 - pᵢ) (pᵢ + 4) zᵢ = 0` touches the curve in three points.** -/
theorem exists_plane_sixty (hz : IsBring k z) (hK : IsCoordinateDivisor z K) : ∃ P : Fin 3 → curvePoints k E,
    IsSection z K ((2 : ℤ) • ∑ i, Finsupp.single (P i) (1 : ℤ))
      ![0, 0, (1 - α) * (α + 4), (1 - β) * (β + 4), (1 - γ) * (γ + 4)] := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (-15 : k) (n := 2) (by norm_num)
  obtain ⟨δ, δ', hd, hdd, hne⟩ : ∃ δ δ' : k, δ + δ' = 1 ∧ δ * δ' = 4 ∧ δ ≠ δ' := by
    refine ⟨(1 + s) / 2, (1 - s) / 2, by ring, by linear_combination -hs / 4, fun h => ?_⟩
    have h0 : s = 0 := by linear_combination h
    rw [h0] at hs
    norm_num at hs
  obtain ⟨e1, e2, e3⟩ := hR
  have hR : IsRoots 1 α β γ := ⟨e1, e2, e3⟩
  have hcub : ∀ X ∈ ({α, β, γ} : Set k), X ^ 3 + 2 * X ^ 2 + 3 * X + 4 = 0 := by
    have h : ∀ X, X ^ 3 + 2 * X ^ 2 + 3 * X + 4 = (X - α) * (X - β) * (X - γ) := fun X => by
      linear_combination X ^ 2 * e1 - X * e2 + e3
    rintro X (rfl | rfl | rfl) <;> rw [h] <;> ring
  have cα := hcub α (by simp)
  have cβ := hcub β (by simp)
  have cγ := hcub γ (by simp)
  obtain ⟨-, -, -, hα1, hβ1, hγ1, -⟩ := roots_ne hR
  have hB := onBring_doublePoint hR
  have hQ : ∀ δ δ' : k, δ + δ' = 1 → δ * δ' = 4 → OnBring ![δ, δ', 1 + α + α ^ 2, 1 + β + β ^ 2, 1 + γ + γ ^ 2] := by
    intro δ δ' d1 d2
    have s1 : α + β + γ = -2 := by linear_combination e1
    have s2 : α * β + α * γ + β * γ = 3 := by linear_combination e2
    have s3 : α * β * γ = -4 := by linear_combination e3
    refine ⟨?_, ?_, ?_⟩ <;> simp only [Fin.sum_univ_five, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    · have h : δ + δ' + (1 + α + α ^ 2) + (1 + β + β ^ 2) + (1 + γ + γ ^ 2) =
          (δ + δ') + 3 + (α + β + γ) + (α + β + γ) ^ 2 - 2 * (α * β + α * γ + β * γ) := by ring
      rw [h, s1, s2, d1]; norm_num
    · have h : δ ^ 2 + δ' ^ 2 + (1 + α + α ^ 2) ^ 2 + (1 + β + β ^ 2) ^ 2 + (1 + γ + γ ^ 2) ^ 2 =
          (δ + δ') ^ 2 - 2 * (δ * δ') + ((α + β + γ)^4 + 2*(α + β + γ)^3 - 4*(α + β + γ)^2*(α * β + α * γ + β * γ) + 3*(α + β + γ)^2 - 6*(α + β + γ)*(α * β + α * γ + β * γ) + 4*(α + β + γ)*(α * β * γ) + 2*(α + β + γ) + 2*(α * β + α * γ + β * γ)^2 - 6*(α * β + α * γ + β * γ) + 6*(α * β * γ) + 3) := by ring
      rw [h, s1, s2, s3, d1, d2]; norm_num
    · have h : δ ^ 3 + δ' ^ 3 + (1 + α + α ^ 2) ^ 3 + (1 + β + β ^ 2) ^ 3 + (1 + γ + γ ^ 2) ^ 3 =
          (δ + δ') ^ 3 - 3 * (δ + δ') * (δ * δ') + ((α + β + γ)^6 + 3*(α + β + γ)^5 - 6*(α + β + γ)^4*(α * β + α * γ + β * γ) + 6*(α + β + γ)^4 - 15*(α + β + γ)^3*(α * β + α * γ + β * γ) + 6*(α + β + γ)^3*(α * β * γ) + 7*(α + β + γ)^3 + 9*(α + β + γ)^2*(α * β + α * γ + β * γ)^2 - 24*(α + β + γ)^2*(α * β + α * γ + β * γ) + 15*(α + β + γ)^2*(α * β * γ) + 6*(α + β + γ)^2 + 15*(α + β + γ)*(α * β + α * γ + β * γ)^2 - 12*(α + β + γ)*(α * β + α * γ + β * γ)*(α * β * γ) - 21*(α + β + γ)*(α * β + α * γ + β * γ) + 24*(α + β + γ)*(α * β * γ) + 3*(α + β + γ) - 2*(α * β + α * γ + β * γ)^3 + 12*(α * β + α * γ + β * γ)^2 - 15*(α * β + α * γ + β * γ)*(α * β * γ) - 12*(α * β + α * γ + β * γ) + 3*(α * β * γ)^2 + 21*(α * β * γ) + 3) := by ring
      rw [h, s1, s2, s3, d1, d2]; norm_num
  have sum_ne : ∀ {c : k}, (1 + α + α ^ 2) = c * (1 + α + α ^ 2) → (1 + β + β ^ 2) = c * (1 + β + β ^ 2) →
      (1 + γ + γ ^ 2) = c * (1 + γ + γ ^ 2) → c = 1 := fun {c} h1 h2 h3 => by
    have s : (1 + α + α ^ 2) + (1 + β + β ^ 2) + (1 + γ + γ ^ 2) = -1 := by
      linear_combination (α + β + γ - 1) * e1 - 2 * e2
    linear_combination h1 + h2 + h3 - (1 - c) * s
  have q0 : ∀ {δ δ' : k}, δ * δ' = 4 → (![δ, δ', 1 + α + α ^ 2, 1 + β + β ^ 2, 1 + γ + γ ^ 2] : Fin 5 → k) ≠ 0 := fun {δ δ'} h h0 => by
    have h1 : δ = 0 := congrFun h0 0
    rw [h1, zero_mul] at h
    norm_num at h
  have p3 : doublePoint 1 α β γ ≠ 0 := fun h0 => one_ne_zero (α := k) (congrFun h0 0)
  have hdd' : δ' * δ = 4 := by rw [mul_comm, hdd]
  obtain ⟨P, hP⟩ := exists_hasPoint hz p3 hB
  obtain ⟨Q, hQ1⟩ := exists_hasPoint hz (q0 hdd) (hQ δ δ' hd hdd)
  obtain ⟨Q', hQ2⟩ := exists_hasPoint hz (q0 hdd') (hQ δ' δ (by rw [add_comm, hd]) hdd')
  have n1 : P ≠ Q := by
    rintro rfl
    obtain ⟨c, hc0, hc⟩ := hP.unique P.2.1 P.2.2.2 hQ1 p3 (q0 hdd)
    have h1 : δ = c * 1 := hc 0
    have h2 : δ' = c * 1 := hc 1
    exact hne (h1.trans h2.symm)
  have n2 : P ≠ Q' := by
    rintro rfl
    obtain ⟨c, hc0, hc⟩ := hP.unique P.2.1 P.2.2.2 hQ2 p3 (q0 hdd')
    have h1 : δ' = c * 1 := hc 0
    have h2 : δ = c * 1 := hc 1
    exact hne (h2.trans h1.symm)
  have n3 : Q ≠ Q' := by
    rintro rfl
    obtain ⟨c, hc0, hc⟩ := hQ1.unique Q.2.1 Q.2.2.2 hQ2 (q0 hdd) (q0 hdd')
    have h1 := sum_ne (hc 2) (hc 3) (hc 4)
    have h2 : δ' = c * δ := hc 0
    rw [h1, one_mul] at h2
    exact hne h2.symm
  set a : Fin 5 → k := ![0, 0, (1 - α) * (α + 4), (1 - β) * (β + 4), (1 - γ) * (γ + 4)] with ha
  have ha0 : form z a ≠ 0 := fun h => by
    obtain ⟨d, hd⟩ := hz.form_eq_zero h
    have h0 : (0 : k) = d := hd 0
    have h2 : (1 - α) * (α + 4) = d := hd 2
    rw [← h0] at h2
    rcases mul_eq_zero.1 h2 with h | h
    · exact hα1 (sub_eq_zero.1 h).symm
    · rw [eq_neg_of_add_eq_zero_left h] at cα
      norm_num at cα
  refine ⟨![P, Q, Q'], section_of_three hK ha0 (fun i j => ?_) fun i => ?_⟩
  · fin_cases i <;> fin_cases j <;> simp [n1, n2, n3, n1.symm, n2.symm, n3.symm]
  · fin_cases i
    · refine tangent_near hz hK p3 hB hP (l := 4) (m := -3) (n := -1) fun i => ?_
      fin_cases i <;> simp [ha, doublePoint] <;> ring
    · refine tangent_near hz hK (q0 hdd) (hQ δ δ' hd hdd) hQ1 (l := 4) (m := -1) (n := 1) fun i => ?_
      fin_cases i <;> simp [ha]
      · linear_combination hdd - δ * hd
      · linear_combination hdd - δ' * hd
      · linear_combination (-α) * cα
      · linear_combination (-β) * cβ
      · linear_combination (-γ) * cγ
    · refine tangent_near hz hK (q0 hdd') (hQ δ' δ (by rw [add_comm, hd]) hdd') hQ2 (l := 4) (m := -1) (n := 1) fun i => ?_
      fin_cases i <;> simp [ha]
      · linear_combination hdd - δ' * hd
      · linear_combination hdd - δ * hd
      · linear_combination (-α) * cα
      · linear_combination (-β) * cβ
      · linear_combination (-γ) * cγ

end RiemannRoch
