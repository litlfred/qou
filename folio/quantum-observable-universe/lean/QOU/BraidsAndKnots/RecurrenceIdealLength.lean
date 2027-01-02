import QOU.BraidsAndKnots.StrongAJFigureEight

/-!
# Division with remainder for the length of an operator

The length of an element of a quantum torus is the difference of its highest and its lowest exponent
of `L`. If the highest coefficient of `g` is a unit, then every element is a multiple of `g` plus a
remainder that is shorter than `g`. Over a domain such a division needs one of the two outer
coefficients of `g` to be a unit.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.Machinery.StrongAJFigureEight

open _root_.QuantumTorus SkewMonoidAlgebra

variable {A : Type*} [CommRing A] [MulSemiringAction Ldeg A]

/-- Two elements with the same coefficients are equal. -/
theorem ext_coeffAt {f g : QuantumTorus A} (h : ∀ n, coeffAt f n = coeffAt g n) : f = g :=
  SkewMonoidAlgebra.ext fun y => h (Multiplicative.toAdd y)

/-- The outer exponents of a nonzero element. -/
theorem exists_bounds {f : QuantumTorus A} (hf : f ≠ 0) : ∃ a b : ℤ, a ≤ b ∧ coeffAt f a ≠ 0 ∧
    coeffAt f b ≠ 0 ∧ (∀ n, coeffAt f n ≠ 0 → a ≤ n ∧ n ≤ b) ∧ lLength f = (b - a).toNat := by
  have hne : (expSupport f).Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    refine hf (ext_coeffAt fun n => ?_)
    by_contra hn
    have := (mem_expSupport_iff f n).2 hn
    rw [h] at this
    exact absurd this (Finset.notMem_empty n)
  refine ⟨_, _, Finset.min'_le_max' _ hne, (mem_expSupport_iff f _).1 (Finset.min'_mem _ hne),
    (mem_expSupport_iff f _).1 (Finset.max'_mem _ hne), fun n hn => ?_, ?_⟩
  · have := (mem_expSupport_iff f n).2 hn
    exact ⟨Finset.min'_le _ _ this, Finset.le_max' _ _ this⟩
  · rw [lLength, dif_pos hne]

/-- The length from the outer exponents. -/
theorem lLength_eq {f : QuantumTorus A} {a b : ℤ} (ha : coeffAt f a ≠ 0) (hb : coeffAt f b ≠ 0)
    (h : ∀ n, coeffAt f n ≠ 0 → a ≤ n ∧ n ≤ b) : lLength f = (b - a).toNat := by
  have hf : f ≠ 0 := by rintro rfl; exact ha rfl
  obtain ⟨a', b', -, ha', hb', h', e⟩ := exists_bounds hf
  have h1 := h _ ha'
  have h2 := h _ hb'
  have h3 := h' _ ha
  have h4 := h' _ hb
  rw [e]; congr 1; omega

/-- Two nonzero coefficients bound the length from below. -/
theorem le_lLength {f : QuantumTorus A} {a b : ℤ} (ha : coeffAt f a ≠ 0) (hb : coeffAt f b ≠ 0) :
    (b - a).toNat ≤ lLength f := by
  have hf : f ≠ 0 := by rintro rfl; exact ha rfl
  obtain ⟨a', b', -, -, -, h', e⟩ := exists_bounds hf
  have h3 := h' _ ha
  have h4 := h' _ hb
  rw [e]; omega

/-- The coefficients of a monomial times an element. -/
theorem coeffAt_monomial_mul (m : ℤ) (a : A) (g : QuantumTorus A) (n : ℤ) :
    coeffAt (monomial m a * g) n = a * Multiplicative.ofAdd m • coeffAt g (n - m) := by
  rw [monomial, coeffAt, coeff_single_mul]
  have : (Multiplicative.ofAdd m)⁻¹ * Multiplicative.ofAdd n = Multiplicative.ofAdd (n - m) := by
    rw [← ofAdd_neg, ← ofAdd_add]; congr 1; ring
  rw [this]; rfl

/-- **Division with remainder for the length.** Only the highest coefficient of the divisor has to
be a unit. -/
theorem exists_length_division (g : QuantumTorus A) {d : ℤ}
    (hd : topDeg g = (d : WithBot ℤ)) (hu : IsUnit (coeffAt g d)) (P : QuantumTorus A) :
    ∃ q r, P = q * g + r ∧ (r = 0 ∨ lLength r < lLength g) := by
  have hg : g ≠ 0 := by rintro rfl; rw [topDeg_zero] at hd; exact WithBot.bot_ne_coe hd
  obtain ⟨c, d', hcd, -, hd', hg', hl⟩ := exists_bounds hg
  have e : d' = d := by
    have h1 : (d' : WithBot ℤ) ≤ d := by
      rw [← hd]; exact Finset.le_max ((mem_expSupport_iff g _).2 hd')
    have h2 : coeffAt g d ≠ 0 := (mem_expSupport_iff g d).1 (Finset.mem_of_max hd)
    exact le_antisymm (by exact_mod_cast h1) (hg' _ h2).2
  subst e
  induction hN : lLength P using Nat.strong_induction_on generalizing P with
  | _ N ih =>
    subst hN
    by_cases h0 : P = 0
    · exact ⟨0, 0, by rw [h0, zero_mul, zero_add], Or.inl rfl⟩
    by_cases hlt : lLength P < lLength g
    · exact ⟨0, P, by rw [zero_mul, zero_add], Or.inr hlt⟩
    obtain ⟨a, b, hab, -, -, hP, hl'⟩ := exists_bounds h0
    set q₀ := reductionQuotient P d' b (coeffAt g d') with hq
    have hb0 : coeffAt (P - q₀ * g) b = 0 := reduction_top_coeff_cancel P g d' b hu
    have hP' : ∀ n, coeffAt (P - q₀ * g) n ≠ 0 → a ≤ n ∧ n < b := by
      intro n hn
      have hnb : n ≠ b := by rintro rfl; exact hn hb0
      by_cases h1 : coeffAt P n = 0
      · rw [coeffAt_sub, h1, zero_sub, neg_ne_zero, hq, reductionQuotient,
          coeffAt_monomial_mul] at hn
        have h2 : coeffAt g (n - (b - d')) ≠ 0 := fun h => hn (by rw [h, smul_zero, mul_zero])
        have h3 := hg' _ h2
        omega
      · have h3 := hP _ h1
        omega
    by_cases h1 : P - q₀ * g = 0
    · exact ⟨q₀, 0, by rw [add_zero]; exact sub_eq_zero.1 h1, Or.inl rfl⟩
    obtain ⟨a', b', hab', ha', hb', -, hl''⟩ := exists_bounds h1
    have h2 := hP' _ ha'
    have h3 := hP' _ hb'
    obtain ⟨q, r, h4, h5⟩ := ih _ (by omega) (P - q₀ * g) rfl
    exact ⟨q₀ + q, r, by rw [add_mul, add_assoc, ← h4]; abel, h5⟩

/-- An extreme coefficient of a product is the product of the extreme coefficients. -/
theorem coeffAt_mul_extreme (q g : QuantumTorus A) {x c : ℤ}
    (h : ∀ m, coeffAt q m ≠ 0 → coeffAt g (x + c - m) ≠ 0 → m = x) :
    coeffAt (q * g) (x + c) = coeffAt q x * Multiplicative.ofAdd x • coeffAt g c := by
  have h1 : coeffAt (q * g) (x + c) = ∑ y ∈ q.support, q.coeff y * y • coeffAt g
      (x + c - Multiplicative.toAdd y) := by
    have hs : q = ∑ y ∈ q.support, single y (q.coeff y) := (sum_single q.coeff).symm
    let φ : QuantumTorus A →+ A :=
      AddMonoidHom.mk' (fun f => coeffAt f (x + c)) fun f f' =>
        DFunLike.congr_fun (coeff_add f f') _
    conv_lhs => rw [hs, Finset.sum_mul]
    refine (map_sum φ _ _).trans ?_
    refine Finset.sum_congr rfl fun y _ => ?_
    exact coeffAt_monomial_mul (Multiplicative.toAdd y) (q.coeff y) g (x + c)
  rw [h1, Finset.sum_eq_single (Multiplicative.ofAdd x)]
  · rw [toAdd_ofAdd, add_sub_cancel_left]; rfl
  · intro y hy hyx
    by_contra h2
    refine hyx (Multiplicative.toAdd.injective (h _ ((mem_support_iff).1 hy) fun h3 => h2 ?_))
    rw [h3, smul_zero, mul_zero]
  · intro hx
    rw [notMem_support_iff.1 hx, zero_mul]

/-- **Division with remainder needs a unit.** If every element can be divided by `g` with a shorter
remainder, and the coefficients form a domain, then an outer coefficient of `g` is a unit. -/
theorem isUnit_of_length_division [IsDomain A] {g : QuantumTorus A} {c d : ℤ} (hcd : c < d)
    (hc : coeffAt g c ≠ 0) (hd : coeffAt g d ≠ 0) (hg : ∀ n, coeffAt g n ≠ 0 → c ≤ n ∧ n ≤ d)
    (hdiv : ∀ P : QuantumTorus A, ∃ q r, P = q * g + r ∧ (r = 0 ∨ lLength r < lLength g)) :
    IsUnit (coeffAt g c) ∨ IsUnit (coeffAt g d) := by
  have hl := lLength_eq hc hd hg
  obtain ⟨q, r, h1, h2⟩ := hdiv (monomial 0 1 + monomial (d - c) 1)
  have hP : ∀ n, coeffAt (monomial 0 1 + monomial (d - c) 1 : QuantumTorus A) n =
      (if n = 0 then 1 else 0) + if n = d - c then 1 else 0 := by
    intro n
    have : ∀ f f' : QuantumTorus A, coeffAt (f + f') n = coeffAt f n + coeffAt f' n :=
      fun f f' => DFunLike.congr_fun (coeff_add f f') _
    rw [this, coeffAt_monomial, coeffAt_monomial]
  have hr : ∀ a b : ℤ, d - c ≤ b - a → coeffAt r a = 0 ∨ coeffAt r b = 0 := by
    intro a b hab
    by_contra! h3
    have h4 := le_lLength h3.1 h3.2
    rcases h2 with h2 | h2
    · rw [h2] at h3; exact h3.1 rfl
    · omega
  have hq : q ≠ 0 := by
    rintro rfl
    rw [zero_mul, zero_add] at h1
    rw [← h1] at hr
    have := hr 0 (d - c) (by omega)
    rw [hP, hP] at this
    simp [show ¬ (0 = d - c) by omega, show ¬ (d - c = 0) by omega] at this
  obtain ⟨x, y, hxy, hx, hy, hq', -⟩ := exists_bounds hq
  have hadd : ∀ n, coeffAt (monomial 0 1 + monomial (d - c) 1 : QuantumTorus A) n =
      coeffAt (q * g) n + coeffAt r n := fun n => by rw [h1]; exact DFunLike.congr_fun (coeff_add _ _) _
  have unit : ∀ {z e : ℤ}, coeffAt q z ≠ 0 → coeffAt g e ≠ 0 →
      (∀ m, coeffAt q m ≠ 0 → coeffAt g (z + e - m) ≠ 0 → m = z) → coeffAt r (z + e) = 0 →
      IsUnit (coeffAt g e) := by
    intro z e hz he h3 h4
    have h5 := hadd (z + e)
    rw [coeffAt_mul_extreme q g h3, h4, add_zero, hP] at h5
    have h6 : Multiplicative.ofAdd z • coeffAt g e ≠ 0 := by
      intro h; exact he ((smul_eq_zero_iff_eq _).1 h)
    have h7 : coeffAt q z * Multiplicative.ofAdd z • coeffAt g e = 1 := by
      have h8 := mul_ne_zero hz h6
      rw [← h5] at h8 ⊢
      split_ifs at h8 ⊢ with i1 i2 i2
      · omega
      · exact add_zero 1
      · exact zero_add 1
      · exact absurd (add_zero 0) h8
    have h9 := (isUnit_iff_exists_inv'.2 ⟨_, h7⟩).map
      (MulSemiringAction.toRingHom Ldeg A (Multiplicative.ofAdd z)⁻¹)
    rwa [MulSemiringAction.toRingHom_apply, inv_smul_smul] at h9
  rcases hr (x + c) (y + d) (by omega) with h3 | h3
  · left
    refine unit hx hc (fun m hm hm' => ?_) h3
    have := hq' _ hm; have := hg _ hm'; omega
  · right
    refine unit hy hd (fun m hm hm' => ?_) h3
    have := hq' _ hm; have := hg _ hm'; omega

end QOU.Machinery.StrongAJFigureEight
