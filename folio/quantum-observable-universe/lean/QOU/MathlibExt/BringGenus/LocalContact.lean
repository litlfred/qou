import QOU.MathlibExt.BringGenus.PlacesOfPoints
import QOU.MathlibExt.FunctionFieldGenus.Weierstrass
import MathlibExt.BringContactOrder

/-! # Contact of order 4 at a place of the function field

`local_contact`: let `Z` be a point of Bring's curve with coordinates in the function field, without
poles at a place, and let `P` be its value there. If some linear form has order exactly 1 at the
place, then some linear form other than the multiples of `Σ xₖ` has order at least 4 exactly when
two coordinates of `P` are equal.

The coordinates are expanded in powers of a uniformiser (`expand_step`); the first four coefficients
are an arc on the curve, and `BringContactOrder` decides the contact of an arc. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

section localContact

variable {F : Type*} [Field F] {ν : F → ℤ} (h : IsNormVal ν) {k : Type*} [Field k] [Algebra k F]
  (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0)
  (hval : ∀ f : F, Near ν 0 f → ∃ c : k, Near ν 1 (f - algebraMap k F c))
  {ϖ : F} (hϖ : ϖ ≠ 0) (hϖ1 : ν ϖ = 1)

include h hval hϖ hϖ1 in
/-- One step of the expansion of a function in powers of `ϖ`. -/
theorem expand_step {f : F} (hf : Near ν 0 f) :
    ∃ q : k × F, Near ν 0 q.2 ∧ f = algebraMap k F q.1 + ϖ * q.2 := by
  obtain ⟨c, hc⟩ := hval f hf
  refine ⟨(c, ϖ⁻¹ * (f - algebraMap k F c)), ?_, ?_⟩
  · have : Near ν (-1) ϖ⁻¹ := .inr (by rw [h.inv hϖ, hϖ1])
    simpa using Near.mul h this hc
  · rw [mul_inv_cancel_left₀ hϖ]; ring

include h hk hϖ hϖ1 in
theorem const_of_dvd {a : k} {b : F} (hb : Near ν 0 b) (e : algebraMap k F a = ϖ * b) :
    a = 0 := by
  refine Near.const_eq_zero h hk (?_ : Near ν 1 _)
  rw [e]
  simpa using Near.mul h (.inr hϖ1.ge : Near ν 1 ϖ) hb

include h hk hval hϖ hϖ1 in
/-- **Contact of order 4 at a place.** `Z` is a point of Bring's curve in `F` without poles at the
place, `P` its value, and some linear form has order exactly 1. Then some linear form other than the
multiples of `Σ xₖ` has order at least 4 exactly when two coordinates of `P` are equal. -/
theorem local_contact (h30 : (30 : k) ≠ 0) {Z : Fin 5 → F} (hZ : ∀ i, Near ν 0 (Z i))
    (hB : OnBring Z) {P : Fin 5 → k} (hP : ∀ i, Near ν 1 (Z i - algebraMap k F (P i)))
    (hP0 : P ≠ 0) {a : Fin 5 → k} (ha : ∑ i, algebraMap k F (a i) * Z i ≠ 0)
    (ha1 : ν (∑ i, algebraMap k F (a i) * Z i) = 1) :
    OnBring P ∧ ((∃ l : Fin 5 → k, (¬ ∃ m, ∀ i, l i = m) ∧
      Near ν 4 (∑ i, algebraMap k F (l i) * Z i)) ↔ ∃ i j, i ≠ j ∧ P i = P j) := by
  obtain ⟨q0, h0⟩ := fin_choice fun i => expand_step h hval hϖ hϖ1 (hZ i)
  obtain ⟨q1, h1⟩ := fin_choice fun i => expand_step h hval hϖ hϖ1 (h0 i).1
  obtain ⟨q2, h2⟩ := fin_choice fun i => expand_step h hval hϖ hϖ1 (h1 i).1
  obtain ⟨q3, h3⟩ := fin_choice fun i => expand_step h hval hϖ hϖ1 (h2 i).1
  have hPq : ∀ i, (q0 i).1 = P i := fun i => by
    refine Near.value_unique h hk ?_ (hP i)
    rw [(h0 i).2, add_sub_cancel_left]
    simpa using Near.mul h (.inr hϖ1.ge : Near ν 1 ϖ) (h0 i).1
  let O := h.valRing
  let κ : k →+* O := (algebraMap k F).codRestrict O fun c => Near.const h hk c
  let w : O := ⟨ϖ, .inr (by rw [hϖ1]; norm_num)⟩
  let G : Fin 5 → O := fun i => ⟨(q3 i).2, (h3 i).1⟩
  have hw : w ≠ 0 := fun e => hϖ (congrArg Subtype.val e)
  have hκ : ∀ a b, κ a = w * b → a = 0 := fun a b e =>
    const_of_dvd h hk hϖ hϖ1 b.2 (congrArg Subtype.val e)
  let Zo : Fin 5 → O := expansion κ w P (fun i => (q1 i).1) (fun i => (q2 i).1)
    (fun i => (q3 i).1) G
  have hZo : ∀ i, (Zo i : F) = Z i := fun i => by
    have e : (Zo i : F) = algebraMap k F (P i) + algebraMap k F (q1 i).1 * ϖ +
      algebraMap k F (q2 i).1 * ϖ ^ 2 + algebraMap k F (q3 i).1 * ϖ ^ 3 + ϖ ^ 4 * (q3 i).2 := rfl
    rw [e, (h0 i).2, (h1 i).2, (h2 i).2, (h3 i).2, hPq]
    ring
  have hform : ∀ l : Fin 5 → k, ((∑ i, κ (l i) * Zo i : O) : F) =
      ∑ i, algebraMap k F (l i) * Z i := fun l => by
    rw [← O.subtype_apply, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_mul, O.subtype_apply, O.subtype_apply, hZo]
    rfl
  have hpow : ∀ n : ℕ, ((∑ i, Zo i ^ n : O) : F) = ∑ i, Z i ^ n := fun n => by
    rw [← O.subtype_apply, map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [map_pow, O.subtype_apply, hZo]
  have hBo : OnBring Zo := by
    obtain ⟨s1, s2, s3⟩ := hB
    refine ⟨?_, Subtype.ext ((hpow 2).trans s2), Subtype.ext ((hpow 3).trans s3)⟩
    have := (hpow 1).trans ((Finset.sum_congr rfl fun i _ => pow_one _).trans s1)
    simp only [pow_one] at this
    exact Subtype.ext this
  have h6 : (6 : k) ≠ 0 := fun h => h30 (by linear_combination 5 * h)
  have harc := isArc_of_expansion h6 hw hκ hBo
  have hind : ∀ s t : k, (∀ i, s * P i + t * (q1 i).1 = 0) → t = 0 := by
    intro s t hst
    by_contra ht
    have e := form_expansion κ w a P (fun i => (q1 i).1) (fun i => (q2 i).1)
      (fun i => (q3 i).1) G
    have e' := congrArg Subtype.val e
    rw [show expansion κ w P (fun i => (q1 i).1) (fun i => (q2 i).1) (fun i => (q3 i).1) G = Zo
      from rfl] at e'
    have hP1 : ∑ i, a i * P i = 0 := by
      refine hκ _ ((⟨ϖ⁻¹ * ∑ i, algebraMap k F (a i) * Z i, ?_⟩ : O) - (κ (∑ i, a i * (q1 i).1) +
        κ (∑ i, a i * (q2 i).1) * w + κ (∑ i, a i * (q3 i).1) * w ^ 2 +
        w ^ 3 * ∑ i, κ (a i) * G i)) ?_
      · refine .inr ?_
        rw [h.mul _ _ (inv_ne_zero hϖ) ha, h.inv hϖ, hϖ1, ha1]; norm_num
      · have e2 : w * (⟨ϖ⁻¹ * ∑ i, algebraMap k F (a i) * Z i, by
            refine .inr ?_
            rw [h.mul _ _ (inv_ne_zero hϖ) ha, h.inv hϖ, hϖ1, ha1]; norm_num⟩ : O) =
            ∑ i, κ (a i) * Zo i := by
          apply Subtype.ext
          rw [hform]
          exact mul_inv_cancel_left₀ hϖ _
        rw [mul_sub, e2]
        linear_combination -e
    have hQ1 : ∑ i, a i * (q1 i).1 = 0 := by
      have : t * ∑ i, a i * (q1 i).1 = 0 := by
        have h4 : ∑ i, a i * (s * P i + t * (q1 i).1) = 0 :=
          Finset.sum_eq_zero fun i _ => by rw [hst i, mul_zero]
        have h5 : ∑ i, a i * (s * P i + t * (q1 i).1) =
            s * ∑ i, a i * P i + t * ∑ i, a i * (q1 i).1 := by
          rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
          exact Finset.sum_congr rfl fun i _ => by ring
        rw [h5, hP1, mul_zero, zero_add] at h4
        exact h4
      exact (mul_eq_zero.1 this).resolve_left ht
    have e3 : ∑ i, κ (a i) * Zo i = w * (w * (κ (∑ i, a i * (q2 i).1) +
        κ (∑ i, a i * (q3 i).1) * w + w ^ 2 * ∑ i, κ (a i) * G i)) := by
      rw [show Zo = expansion κ w P (fun i => (q1 i).1) (fun i => (q2 i).1) (fun i => (q3 i).1) G
        from rfl, e, hP1, hQ1, map_zero]
      ring
    have e4 := congrArg Subtype.val e3
    rw [hform] at e4
    have h5 : Near ν 2 (∑ i, algebraMap k F (a i) * Z i) := by
      rw [e4]
      have hw1 : Near ν 1 (w : F) := .inr hϖ1.ge
      have key : ∀ b : O, Near ν 2 ((w * (w * b) : O) : F) := fun b => by
        have := Near.mul h hw1 (Near.mul h hw1 b.2)
        rwa [show (1 : ℤ) + (1 + 0) = 2 by norm_num] at this
      exact key _
    have := h5.resolve_left ha
    omega
  refine ⟨harc.base, ?_⟩
  rw [← contact_iff (fun x hx => isUnit_iff_ne_zero.2 hx) h30 hP0 harc hind]
  refine exists_congr fun l => and_congr_right fun _ => ?_
  rw [← form_contact hw hκ l P _ _ _ G]
  constructor
  · intro hl
    refine ⟨⟨(ϖ ^ 4)⁻¹ * ∑ i, algebraMap k F (l i) * Z i, ?_⟩, Subtype.ext ?_⟩
    · have h4 : ν (ϖ ^ 4)⁻¹ = -4 := by
        rw [h.inv (pow_ne_zero 4 hϖ), show ϖ ^ 4 = ϖ * (ϖ * (ϖ * ϖ)) by ring,
          h.mul _ _ hϖ (by simp [hϖ]), h.mul _ _ hϖ (by simp [hϖ]), h.mul _ _ hϖ hϖ, hϖ1]
        norm_num
      have := Near.mul h (.inr h4.ge : Near ν (-4) (ϖ ^ 4)⁻¹) hl
      exact (by simpa using this : Near ν 0 _)
    · exact (hform l).trans (mul_inv_cancel_left₀ (pow_ne_zero 4 hϖ) _).symm
  · rintro ⟨b, hb⟩
    have e := (hform l).symm.trans (congrArg Subtype.val hb)
    rw [e]
    have hw1 : Near ν 1 (w : F) := .inr hϖ1.ge
    have := Near.mul h hw1 (Near.mul h hw1 (Near.mul h hw1 (Near.mul h hw1 b.2)))
    have e5 : ((w ^ 4 * b : O) : F) = w * (w * (w * (w * b))) := by push_cast; ring
    rw [e5]
    exact (by simpa using this)

end localContact

end RiemannRoch
