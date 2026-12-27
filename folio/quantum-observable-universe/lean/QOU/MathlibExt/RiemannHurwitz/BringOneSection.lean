/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.BringOsculatingDivisor
import QOU.MathlibExt.RiemannHurwitz.DivisorClasses
import QOU.MathlibExt.BringGenus.Automorphisms

/-!
# A theta characteristic of Bring's curve has at most one effective divisor

Let `K` be the canonical divisor of the coordinates and `D` a divisor with `2 D ~ K`. Then the functions `f` with `div f + D ≥ 0`
form a space of dimension at most one (`IsBring.finrank_le_one`).

Let `f, g` be two independent functions of this kind, and let `div r = 2 D - K`. Then `u = r f²`, `v = r f g`, `w = r g²` are independent and
are linear forms in the coordinates of the curve, with `u w = v²`. A quadratic form that vanishes on the curve is a multiple
of `Σ zᵢ²`, and this form has no singular point. But `u w - v²` is singular where `u = v = w = 0`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Section 5.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial

namespace RiemannRoch

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]

/-- The value of the linear form with coefficients `u` at `y`. -/
def lin (u y : Fin 4 → k) : k := ∑ i, u i * y i

theorem lin_add (u y y' : Fin 4 → k) : lin u (y + y') = lin u y + lin u y' := by
  simp [lin, mul_add, Finset.sum_add_distrib]

theorem lin_smul (u : Fin 4 → k) (c : k) (y : Fin 4 → k) : lin u (c • y) = c * lin u y := by
  simp only [lin, Finset.mul_sum, Pi.smul_apply, smul_eq_mul]
  exact Finset.sum_congr rfl fun i _ => by ring

/-- `u w - v²` with independent linear forms in four variables is not a multiple of `y₀ y₃ - y₁ y₂`. -/
theorem not_square {u v w : Fin 4 → k} {m : k} (h : ∀ y : Fin 4 → k, lin u y * lin w y - lin v y ^ 2 = m * (y 0 * y 3 - y 1 * y 2))
    (hi : ∀ a b c : k, a • u + b • v + c • w = 0 → a = 0 ∧ b = 0 ∧ c = 0) : False := by
  -- a common zero of the three forms
  obtain ⟨p, pu, pv, pw, i₀, hp0⟩ : ∃ p : Fin 4 → k, lin u p = 0 ∧ lin v p = 0 ∧ lin w p = 0 ∧ ∃ i, p i ≠ 0 := by
    have hn : ¬ LinearIndependent k fun i : Fin 4 => (![u i, v i, w i] : Fin 3 → k) := fun hl => by
      have := hl.fintype_card_le_finrank
      simp at this
    obtain ⟨p, hp, hp0⟩ := Fintype.not_linearIndependent_iff.1 hn
    have h1 : ∀ j, ∑ i, p i * (![u i, v i, w i] : Fin 3 → k) j = 0 := fun j => by
      have := congrFun hp j
      rwa [Finset.sum_apply] at this
    refine ⟨p, ?_, ?_, ?_, hp0⟩
    · rw [← h1 0]; exact Finset.sum_congr rfl fun i _ => mul_comm _ _
    · rw [← h1 1]; exact Finset.sum_congr rfl fun i _ => mul_comm _ _
    · rw [← h1 2]; exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  -- the form is singular at `p`
  have hB : ∀ e : Fin 4 → k, m * (p 0 * e 3 + p 3 * e 0 - p 1 * e 2 - p 2 * e 1) = 0 := fun e => by
    have h1 := h (p + e)
    have h2 := h p
    have h3 := h e
    simp only [lin_add, pu, pv, pw, Pi.add_apply] at h1 h2
    linear_combination h2 + h3 - h1
  have hm : m = 0 := by
    by_contra hm
    refine hp0 ?_
    have h0 := (mul_eq_zero.1 (hB (Pi.single 0 1 : Fin 4 → k))).resolve_left hm
    have h1 := (mul_eq_zero.1 (hB (Pi.single 1 1 : Fin 4 → k))).resolve_left hm
    have h2 := (mul_eq_zero.1 (hB (Pi.single 2 1 : Fin 4 → k))).resolve_left hm
    have h3 := (mul_eq_zero.1 (hB (Pi.single 3 1 : Fin 4 → k))).resolve_left hm
    fin_cases i₀ <;> simp at h0 h1 h2 h3 ⊢ <;> assumption
  subst hm
  -- `v` vanishes where `u` does, so it is a multiple of `u`
  obtain ⟨j, hj⟩ : ∃ j, u j ≠ 0 := by
    by_contra hn
    push_neg at hn
    have := hi 1 0 0 (by rw [show u = 0 from funext hn]; simp)
    exact one_ne_zero this.1
  have huv : ∀ y, lin u y = 0 → lin v y = 0 := fun y hy => by
    have h1 := h y
    rw [hy, zero_mul, zero_mul, zero_sub, neg_eq_zero] at h1
    exact pow_eq_zero_iff two_ne_zero |>.1 h1
  have he : ∀ (u : Fin 4 → k) i, lin u (Pi.single i 1 : Fin 4 → k) = u i := fun u i => by simp [lin, Pi.single_apply]
  have := hi (v j) (-u j) 0 (by
    funext i
    have h1 := huv ((Pi.single i 1 : Fin 4 → k) + (-(u i / u j)) • (Pi.single j 1 : Fin 4 → k)) (by
      rw [lin_add, lin_smul, he, he]
      rw [neg_mul, div_mul_cancel₀ _ hj, add_neg_cancel])
    rw [lin_add, lin_smul, he, he] at h1
    have h2 : v i * u j = u i * v j := by
      have h3 : v i = u i / u j * v j := by linear_combination h1
      rw [h3, mul_right_comm, div_mul_cancel₀ _ hj]
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
    linear_combination -h2)
  exact hj (neg_eq_zero.1 this.2.1)

/-- An algebraic element over an algebraically closed field is a constant. -/
theorem eq_const_of_quadratic {s : E} {a b c : k} (h : algebraMap k E a * s ^ 2 + algebraMap k E b * s + algebraMap k E c = 0)
    (h0 : ¬ (a = 0 ∧ b = 0 ∧ c = 0)) : ∃ d : k, s = algebraMap k E d := by
  have h1 : IsAlgebraic k s := by
    refine ⟨C a * X ^ 2 + C b * X + C c, fun hp => h0 ?_, by simpa using h⟩
    have e0 := congrArg (fun p => coeff p 0) hp
    have e1 := congrArg (fun p => coeff p 1) hp
    have e2 := congrArg (fun p => coeff p 2) hp
    simp [coeff_X, coeff_C] at e0 e1 e2
    exact ⟨e2, e1, e0⟩
  obtain ⟨d, hd⟩ := minpoly.mem_range_of_degree_eq_one k s
    (IsAlgClosed.degree_eq_one_of_irreducible k (minpoly.irreducible h1.isIntegral))
  exact ⟨d, hd.symm⟩

/-- The functions without poles are the constants. -/
theorem finrank_riemannSpace_zero [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E] :
    Module.finrank k (riemannSpace (0 : curvePoints k E →₀ ℤ)) = 1 := by
  have : riemannSpace (0 : curvePoints k E →₀ ℤ) = Submodule.span k {(1 : E)} := by
    ext y
    rw [Submodule.mem_span_singleton]
    constructor
    · intro hy
      by_cases hy0 : y = 0
      · exact ⟨0, by rw [hy0, zero_smul]⟩
      · obtain ⟨d, rfl⟩ := exists_eq_const (k := k) fun ν => by simpa using (hy ν).resolve_left hy0
        exact ⟨d, by rw [Algebra.smul_def, mul_one]⟩
    · rintro ⟨d, rfl⟩ ν
      rw [Algebra.smul_def, mul_one, Finsupp.coe_zero, Pi.zero_apply, neg_zero]
      exact Near.const ν.2.1 ν.2.2.2 d
  rw [this, finrank_span_singleton one_ne_zero]

variable {z : Fin 5 → E}

set_option maxHeartbeats 800000 in
/-- **The curve is on no quadric cone.** There are no independent functions `f, g, h` in `L(K)` with `f h = g²`. -/
theorem IsBring.no_cone (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hc : IsCanonicalDivisor k 4 K)
    (hK : IsCoordinateDivisor z K) {f g h : E} (hf : f ∈ riemannSpace K) (hg : g ∈ riemannSpace K) (hh : h ∈ riemannSpace K)
    (he : f * h = g ^ 2) : ¬ LinearIndependent k ![f, g, h] := by
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, c, hm, hc0, rfl⟩ := exists_model_of_isBring hz hζ
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, rfl, hgen, hcd⟩ := hm.exists_functionField hζ h2 h5
  set e := eig (algebraMap k[X] E X) t with hedef
  have hei := eig_independent hm
  -- `L(K)` has dimension 4
  have h0 := finrank_riemannSpace_zero (k := k) (E := E)
  have h4 : Module.finrank k (riemannSpace K) = 4 := by
    have := hc 0
    rw [h0, sub_zero, Finsupp.sum_zero_index] at this
    push_cast at this
    omega
  haveI : Module.Finite k (riemannSpace K) := Module.finite_of_finrank_pos (by omega)
  -- it is spanned by the multiples of the eigen-coordinates
  have hspan : riemannSpace K = Submodule.span k (Set.range fun j => c * e j) := by
    refine (Submodule.eq_of_le_of_finrank_le ?_ ?_).symm
    · rw [Submodule.span_le]
      rintro _ ⟨j, rfl⟩
      have h1 : e j ∈ Submodule.span k (Set.range (bl (algebraMap k E ζ) e)) := by
        rw [show Set.range (bl (algebraMap k E ζ) e) = Set.range fun i => bl (algebraMap k E ζ) e i from rfl, ← span_bl hζ]; exact Submodule.subset_span ⟨j, rfl⟩
      obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun k).1 h1
      have h3 : c * e j = ∑ i, a i • (c * bl (algebraMap k E ζ) e i) := by
        rw [← ha, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => (mul_smul_comm _ _ _)
      change c * e j ∈ riemannSpace K
      rw [h3]
      exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ fun ν => hK.near ν i
    · have h1 : LinearIndependent k fun j => c * e j := by
        rw [Fintype.linearIndependent_iff] at hei ⊢
        intro a ha
        refine hei a ?_
        refine (mul_eq_zero.1 ?_).resolve_left hc0
        rw [Finset.mul_sum, ← ha]
        exact Finset.sum_congr rfl fun i _ => (mul_smul_comm _ _ _)
      rw [h4, finrank_span_eq_card h1, Fintype.card_fin]
  rw [hspan, Submodule.mem_span_range_iff_exists_fun] at hf hg hh
  obtain ⟨u, rfl⟩ := hf
  obtain ⟨v, rfl⟩ := hg
  obtain ⟨w, rfl⟩ := hh
  intro hli
  have hq : (∑ i, u i • e i) * (∑ i, w i • e i) = (∑ i, v i • e i) ^ 2 := by
    have h1 : ∀ a : Fin 4 → k, ∑ i, a i • (c * e i) = c * ∑ i, a i • e i := fun a => by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => (mul_smul_comm _ _ _).symm
    rw [h1, h1, h1] at he
    have : c ^ 2 * ((∑ i, u i • e i) * (∑ i, w i • e i) - (∑ i, v i • e i) ^ 2) = 0 := by linear_combination he
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left (pow_ne_zero 2 hc0))
  -- the relation is a multiple of the quadric
  let S : Fin 4 → Fin 4 → k := fun i j => u i * w j + u j * w i - 2 * (v i * v j)
  let T : Fin 4 → k := fun i => u i * w i - v i ^ 2
  obtain ⟨q1, q2, q3, q4, q5, q6, q7, q8, q9⟩ := quadric_form hm h2 (T 0) (T 3) (T 1) (T 2) (-S 0 3) (S 0 1) (S 0 2) (-S 1 3) (-S 2 3)
    (S 1 2) (by
      rintro l rfl
      simp only [S, T, fourierPt, BringLinearAutomorphisms.tens, map_sub, map_neg, map_add, map_mul, map_pow, map_ofNat]
      simp [Fin.sum_univ_four, hedef, eig, Algebra.smul_def] at hq ⊢
      linear_combination hq)
  refine not_square (u := u) (v := v) (w := w) (m := S 0 3) (fun y => ?_) fun a b d h => ?_
  · simp only [lin, Fin.sum_univ_four]
    simp only [S, T] at q1 q2 q3 q4 q5 q6 q7 q8 q9 ⊢
    linear_combination y 0 ^ 2 * q1 + y 3 ^ 2 * q2 + y 1 ^ 2 * q3 + y 2 ^ 2 * q4 + y 0 * y 1 * q5 + y 0 * y 2 * q6 -
      y 1 * y 3 * q7 - y 2 * y 3 * q8 - y 1 * y 2 * q9
  · have h1 := Fintype.linearIndependent_iff.1 hli ![a, b, d] (by
      simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Finset.smul_sum]
      rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      refine Finset.sum_eq_zero fun i _ => ?_
      have := congrFun h i
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at this
      rw [smul_smul, smul_smul, smul_smul, ← add_smul, ← add_smul, this, zero_smul])
    exact ⟨h1 0, h1 1, h1 2⟩

/-- **At most one effective divisor.** If `2 D ~ K` then `dim L(D) ≤ 1`. -/
theorem IsBring.finrank_le_one (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hc : IsCanonicalDivisor k 4 K)
    (hK : IsCoordinateDivisor z K) {D : curvePoints k E →₀ ℤ} (hD : (2 : ℤ) • D - K ∈ principal k E) :
    Module.finrank k (riemannSpace D) ≤ 1 := by
  by_contra hn
  obtain ⟨f, g, hf, hg, hfg⟩ : ∃ f g : E, f ∈ riemannSpace D ∧ g ∈ riemannSpace D ∧ ∀ a b : k, a • f + b • g = 0 → a = 0 ∧ b = 0 := by
    haveI : Module.Finite k (riemannSpace D) := Module.finite_of_finrank_pos (by omega)
    obtain ⟨b, hb⟩ := (Module.finrank_pos_iff_exists_ne_zero (R := k) (M := riemannSpace D)).1 (by omega)
    have h1 : ∃ g : riemannSpace D, g ∉ Submodule.span k {b} := by
      by_contra hc'
      push_neg at hc'
      have h2 := _root_.finrank_le_one (R := k) b fun w => Submodule.mem_span_singleton.1 (hc' w)
      omega
    obtain ⟨g, hg⟩ := h1
    refine ⟨g, b, g.2, b.2, fun c d h => ?_⟩
    have h3 : c • g + d • b = 0 := Subtype.ext h
    have hc0 : c = 0 := by
      by_contra hc0
      refine hg (Submodule.mem_span_singleton.2 ⟨-(c⁻¹ * d), ?_⟩)
      have : g = c⁻¹ • (c • g) := by rw [smul_smul, inv_mul_cancel₀ hc0, one_smul]
      rw [this, eq_neg_of_add_eq_zero_left h3, smul_neg, smul_smul, neg_smul]
    refine ⟨hc0, ?_⟩
    rw [hc0, zero_smul, zero_add] at h3
    exact (smul_eq_zero.1 h3).resolve_right hb
  obtain ⟨r, hr0, hr⟩ := mem_principal.1 hD
  have hr' : ∀ ν : curvePoints k E, ν.1 r = 2 * D ν - K ν := fun ν => by
    rw [hr, Finsupp.sub_apply, Finsupp.smul_apply, smul_eq_mul]
  have hmem : ∀ {a b : E}, a ∈ riemannSpace D → b ∈ riemannSpace D → r * (a * b) ∈ riemannSpace K := fun {a b} ha hb ν => by
    have h1 := Near.mul ν.2.1 (.inr le_rfl : Near ν.1 (ν.1 r) r) (Near.mul ν.2.1 (ha ν) (hb ν))
    rw [hr'] at h1
    exact Near.mono h1 (by omega)
  have hg0 : g ≠ 0 := fun h0 => one_ne_zero (hfg 0 1 (by rw [h0]; simp)).2
  refine hz.no_cone hc hK (hmem hf hf) (hmem hf hg) (hmem hg hg) (by ring) ?_
  rw [Fintype.linearIndependent_iff]
  intro a ha
  rw [Fin.sum_univ_three] at ha
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Algebra.smul_def] at ha
  by_contra hn
  obtain ⟨d, hd⟩ := eq_const_of_quadratic (s := f / g) (a := a 0) (b := a 1) (c := a 2) (by
    have h1 : r * g ^ 2 * (algebraMap k E (a 0) * (f / g) ^ 2 + algebraMap k E (a 1) * (f / g) + algebraMap k E (a 2)) = 0 := by
      have h2 : f = f / g * g := (div_mul_cancel₀ _ hg0).symm
      generalize f / g = s at h2 ⊢
      rw [h2] at ha
      linear_combination ha
    exact (mul_eq_zero.1 h1).resolve_left (mul_ne_zero hr0 (pow_ne_zero 2 hg0))) fun h => hn fun i => by
      fin_cases i
      exacts [h.1, h.2.1, h.2.2]
  refine one_ne_zero (hfg 1 (-d) ?_).1
  rw [Algebra.smul_def, Algebra.smul_def, map_one, map_neg, ← hd, neg_mul, div_mul_cancel₀ _ hg0, one_mul, add_neg_cancel]

end RiemannRoch
