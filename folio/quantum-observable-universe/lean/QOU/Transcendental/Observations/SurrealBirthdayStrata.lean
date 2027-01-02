import QOU.Observations.SurrealBirthdayOmega
import QOU.Transcendental.Observations.ConwaySurrealField
import Mathlib.Analysis.Real.Pi.Irrational

/-!
# The numbers that are born by day `ω`

`ε = ω⁻¹` in Conway's surreal numbers.

* `eq_ofReal`: a number born by day `ω` that lies between two integers and is not infinitely close to a dyadic rational is a real number.
* `birthday_strata_every_item`: the numbers born by day `ω` are the real numbers, `ω`, `-ω`, and `d + ε`, `d - ε` for the dyadic rationals
  `d`. This set is not closed under sums or products. The numbers born before day `ω` are a ring, the dyadic rationals. The birthday of a
  sum is at most the natural sum of the birthdays, and this is false for products. The numbers `ε / 2ⁿ`, `ε²` and `ω²` are born on the
  days `ω + n`, `ω · 2` and `ω²`.

*Proof.* Let `x` be such a number, and let `r` be the supremum of the dyadic rationals below `x`. If `x` is not
infinitely close to a dyadic
rational then `x` lies in the dyadic cut of `r`, and `r` is the simplest number there. ∎

Archimedean step: the embedding of `ℝ` (T3, `MathlibExt.SurrealNumbers.ofReal`).

-- Ref: [conway1976] Ch. 1 to 3; [gonshor1986] Ch. 2 to 5.
-/

set_option autoImplicit false

open Ordinal hiding omega

universe u

namespace QOU.AppendixSurreals

open MathlibExt.SurrealNumbers


/-- `1 / 2` is born on day `2`. -/
theorem birthday_inv_two : birthday (2⁻¹ : Surreal.{u}) = 2 := by
  have h1 : birthday (2⁻¹ : Surreal.{u}) ≤ 2 := by
    have h := birthday_inv_two_pow_le.{u} 1
    rw [pow_one] at h
    exact h.trans (by norm_num)
  refine h1.antisymm (not_lt.1 fun h => ?_)
  have h2 : birthday (2⁻¹ : Surreal.{u}) ≤ (1 : Ordinal.{u}) := Order.lt_succ_iff.1 (by rwa [Order.succ_eq_add_one, one_add_one_eq_two])
  have h3 : birthday (2⁻¹ : Surreal.{u}) ≤ birthday ((1 : ℕ) : Surreal.{u}) := by rw [birthday_natCast]; simpa using h2
  have h4 := (isCut_natCast_succ.{u} 0).eq_of_birthday_le (fun _ => by rw [Nat.cast_zero]; exact inv_pos.2 two_pos) (fun j => j.elim)
    (by rw [← Nat.cast_succ]; exact h3)
  norm_num at h4

/-- `1 + 2ε` is born after day `ω`. -/
theorem lt_birthday_one : ω < birthday (1 + 2 * omega.{u}⁻¹) := not_le.1 fun hb => by
  have p := posInf_inv_omega.{u}
  have b : birthday (1 : Surreal.{u}) < ω := by rw [birthday_one]; exact one_lt_omega0
  have h := eq_dyadic_add b (by rw [add_sub_cancel_left, two_mul]; exact p.add p) hb
  linarith [p.1]

/-- The set of the numbers born by day `ω`. -/
def ByOmega : Set Surreal.{u} := {x | birthday x ≤ ω}

/-- **The numbers born by day `ω`, every item.** -/
theorem birthday_strata_every_item :
    -- the numbers born by day `ω`
    (∀ x : Surreal.{u}, birthday x ≤ ω ↔ (∃ r : ℝ, x = ofReal r) ∨ x = omega ∨ x = -omega ∨
      ∃ (m : ℤ) (k : ℕ), x = (m : Surreal.{u}) / 2 ^ k + omega⁻¹ ∨ x = (m : Surreal.{u}) / 2 ^ k - omega⁻¹) ∧
    -- `ε = ω⁻¹` is the only positive infinitesimal among them, `ω` the only positive infinite number
    ((∀ x : Surreal.{u}, (0 < x ∧ ∀ n : ℕ, x < (2 ^ n)⁻¹) → (birthday x ≤ ω ↔ x = omega⁻¹)) ∧
      ∀ x : Surreal.{u}, (∀ n : ℕ, (n : Surreal.{u}) < x) → (birthday x ≤ ω ↔ x = omega)) ∧
    -- birthdays
    (birthday (0 : Surreal.{u}) = 0 ∧ (∀ n : ℕ, birthday (n : Surreal.{u}) = n) ∧ birthday (2⁻¹ : Surreal.{u}) = 2 ∧
      birthday (ofReal.{u} Real.pi) = ω ∧ ω < birthday (1 + 2 * omega.{u}⁻¹)) ∧
    (∀ o : Ordinal.{u}, birthday (toSurreal o) = o) ∧
    (birthday (omega.{u}⁻¹) = ω ∧ birthday omega.{u} = ω ∧ birthday (1 + omega.{u}⁻¹) = ω ∧
      birthday (2 * omega.{u}⁻¹) = ω + 1 ∧ (∀ n : ℕ, birthday (omega.{u}⁻¹ * (2 ^ n)⁻¹) = ω + n) ∧
      birthday (omega.{u}⁻¹ ^ 2) = ω * 2 ∧ birthday (omega.{u} ^ 2) = ω ^ 2) ∧
    (ω < birthday (omega.{u}⁻¹ / (1 + omega⁻¹)) ∧
      ω < birthday ((1 + 2 * omega.{u}⁻¹) ^ 2 / (1 + omega⁻¹) ^ 3) ∧ ω < birthday (4 + 2 * omega.{u}⁻¹) ∧
      -- for example the square root or the logarithm of `ω`
      ∀ x : Surreal.{u}, (∀ n : ℕ, (n : Surreal.{u}) < x) → x ^ 2 ≤ omega → ∀ n : ℕ, ω + n < birthday x) ∧
    -- the set is not closed under sums or products
    ((omega⁻¹ ∈ ByOmega.{u} ∧ omega⁻¹ + omega⁻¹ ∉ ByOmega.{u}) ∧ (2 : Surreal.{u}) ∈ ByOmega ∧ 2 * omega⁻¹ ∉ ByOmega.{u}) ∧
    -- the numbers born before day `ω` are the dyadic rationals, and they are a ring
    ((∀ x : Surreal.{u}, birthday x < ω ↔ ∃ (m : ℤ) (k : ℕ), x = (m : Surreal.{u}) / 2 ^ k) ∧
      ∃ S : Subring Surreal.{u}, ∀ x, x ∈ S ↔ birthday x < ω) ∧
    -- sums and products
    (∀ x y : Surreal.{u}, birthday (x + y) ≤ Ordinal.nadd (birthday x) (birthday y)) ∧
    (∀ ι : Type u, Monotone (birthdayStage ι) ∧ (∀ f, ∃ α, f ∈ birthdayStage ι α) ∧ (∀ α, (0 : ι → Surreal.{u}) ∈ birthdayStage ι α) ∧
      (∀ α f, f ∈ birthdayStage ι α → -f ∈ birthdayStage ι α) ∧
      ∀ α β f g, f ∈ birthdayStage ι α → g ∈ birthdayStage ι β → f + g ∈ birthdayStage ι (Ordinal.nadd α β)) ∧
    Ordinal.nadd (birthday (2 : Surreal.{u})) (birthday (3 : Surreal.{u})) < birthday (2 * 3 : Surreal.{u}) := by
  have bn : ∀ n : ℕ, birthday (n : Surreal.{u}) = n := birthday_natCast
  have dy : ∀ (m : ℤ) (k : ℕ), birthday ((m : Surreal.{u}) / 2 ^ k) < ω := birthday_dyadic_lt_omega0
  have b2 : birthday (2 * omega.{u}⁻¹) = ω + 1 := birthday_two_mul
  have key : ∀ x : Surreal.{u}, birthday x ≤ ω → (∃ r : ℝ, x = ofReal r) ∨ x = omega ∨ x = -omega ∨
      ∃ (m : ℤ) (k : ℕ), x = (m : Surreal.{u}) / 2 ^ k + omega⁻¹ ∨ x = (m : Surreal.{u}) / 2 ^ k - omega⁻¹ := by
    intro x hb
    by_cases h1 : ∀ n : ℕ, (n : Surreal.{u}) < x
    · exact Or.inr (Or.inl (eq_omega h1 hb))
    by_cases h2 : ∀ n : ℕ, (n : Surreal.{u}) < -x
    · exact Or.inr (Or.inr (Or.inl (neg_eq_iff_eq_neg.1 (eq_omega h2 ((birthday_neg x).trans_le hb)))))
    by_cases h3 : ∃ d : Surreal.{u}, birthday d < ω ∧ ∀ n : ℕ, |x - d| < (2 ^ n)⁻¹
    · obtain ⟨d, hd, h⟩ := h3
      obtain ⟨m, k, rfl⟩ := (dyadic_iff d).1 hd
      rcases eq_dyadic_or hd h hb with e | e | e
      · exact Or.inl ⟨(m : ℝ) / 2 ^ k, by rw [e]; simp [map_ofNat]⟩
      · exact Or.inr (Or.inr (Or.inr ⟨m, k, Or.inl e⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨m, k, Or.inr e⟩))
    push_neg at h1 h2 h3
    obtain ⟨N, hN⟩ := h1
    obtain ⟨M, hM⟩ := h2
    refine Or.inl ?_
    -- the dyadic rationals below `x`
    let D : Set ℝ := {t | ∃ (m : ℤ) (k : ℕ), t = m / 2 ^ k ∧ (m : Surreal.{u}) / 2 ^ k ≤ x}
    have cast : ∀ {m m' : ℤ} {k k' : ℕ}, (m : Surreal.{u}) / 2 ^ k ≤ m' / 2 ^ k' ↔ (m : ℝ) / 2 ^ k ≤ m' / 2 ^ k' := fun {m m' k k'} => by
      rw [show (m : Surreal.{u}) / 2 ^ k = ((m / 2 ^ k : ℚ) : Surreal.{u}) by push_cast; rfl,
          show (m' : Surreal.{u}) / 2 ^ k' = ((m' / 2 ^ k' : ℚ) : Surreal.{u}) by push_cast; rfl,
        show (m : ℝ) / 2 ^ k = ((m / 2 ^ k : ℚ) : ℝ) by push_cast; rfl,
            show (m' : ℝ) / 2 ^ k' = ((m' / 2 ^ k' : ℚ) : ℝ) by push_cast; rfl,
        Rat.cast_le, Rat.cast_le]
    have hne : D.Nonempty := ⟨((-(M : ℤ) : ℤ) : ℝ) / 2 ^ 0, -(M : ℤ), 0, rfl, by rw [pow_zero, _root_.div_one]; push_cast; linarith⟩
    have hbd : BddAbove D := ⟨((N : ℤ) : ℝ) / 2 ^ 0, by
      rintro _ ⟨m, k, rfl, h⟩
      exact cast.1 (h.trans (by rw [pow_zero, _root_.div_one]; push_cast; exact hN))⟩
    have low : ∀ (m : ℤ) (k : ℕ), (m : ℝ) / 2 ^ k < sSup D → (m : Surreal.{u}) / 2 ^ k < x := fun m k h => by
      obtain ⟨_, ⟨m', k', rfl, h'⟩, h2⟩ := exists_lt_of_lt_csSup hne h
      exact (lt_of_not_ge fun h3 => absurd (cast.1 h3) (not_le.2 h2)).trans_le h'
    have high : ∀ (m : ℤ) (k : ℕ), sSup D < (m : ℝ) / 2 ^ k → x < (m : Surreal.{u}) / 2 ^ k := fun m k h =>
      not_le.1 fun h' => absurd (le_csSup hbd ⟨m, k, rfl, h'⟩) (not_le.2 h)
    refine ⟨sSup D, ?_⟩
    have hr : ¬ ∃ (m : ℤ) (k : ℕ), sSup D = m / 2 ^ k := by
      rintro ⟨m, k, e⟩
      obtain ⟨n, hn⟩ := h3 _ (dy m k)
      refine absurd hn (not_le.2 (abs_lt.2 ⟨?_, ?_⟩))
      · have h := low (m * 2 ^ (n + 1) - 2 ^ k) (k + (n + 1)) ?_
        · have e2 : ((m * 2 ^ (n + 1) - 2 ^ k : ℤ) : Surreal.{u}) / 2 ^ (k + (n + 1)) = (m : Surreal.{u}) / 2 ^ k - (2 ^ (n + 1))⁻¹ := by
            push_cast; rw [pow_add _ k, sub_div, mul_div_mul_right _ _ (two_pow_pos _).ne', div_mul_cancel_left₀ (two_pow_pos k).ne']
          have h4 : ((2 : Surreal.{u}) ^ (n + 1))⁻¹ < (2 ^ n)⁻¹ := (inv_lt_inv₀ (two_pow_pos _)
              (two_pow_pos _)).2 (pow_lt_pow_right₀ one_lt_two n.lt_succ_self)
          rw [e2] at h; linarith
        · have p : ∀ j : ℕ, (0 : ℝ) < 2 ^ j := fun j => pow_pos two_pos j
          push_cast
          rw [e, pow_add _ k, sub_div, mul_div_mul_right _ _ (p _).ne', div_mul_cancel_left₀ (p k).ne']
          exact sub_lt_self _ (inv_pos.2 (p _))
      · have h := high (m * 2 ^ (n + 1) + 2 ^ k) (k + (n + 1)) ?_
        · have e2 : ((m * 2 ^ (n + 1) + 2 ^ k : ℤ) : Surreal.{u}) / 2 ^ (k + (n + 1)) = (m : Surreal.{u}) / 2 ^ k + (2 ^ (n + 1))⁻¹ := by
            push_cast; rw [pow_add _ k, add_div, mul_div_mul_right _ _ (two_pow_pos _).ne', div_mul_cancel_left₀ (two_pow_pos k).ne']
          have h4 : ((2 : Surreal.{u}) ^ (n + 1))⁻¹ < (2 ^ n)⁻¹ := (inv_lt_inv₀ (two_pow_pos _)
              (two_pow_pos _)).2 (pow_lt_pow_right₀ one_lt_two n.lt_succ_self)
          rw [e2] at h; linarith
        · have p : ∀ j : ℕ, (0 : ℝ) < 2 ^ j := fun j => pow_pos two_pos j
          push_cast
          rw [e, pow_add _ k, add_div, mul_div_mul_right _ _ (p _).ne', div_mul_cancel_left₀ (p k).ne']
          exact lt_add_of_pos_right _ (inv_pos.2 (p _))
    refine (isCut_realCut (sSup D)).eq_of_birthday_le (fun p => ?_) (fun p => ?_) (hb.trans (birthday_ofReal_eq_omega0 hr).ge)
    · have h := p.down.2
      push_cast at h ⊢
      exact low _ _ h
    · have h := p.down.2
      push_cast at h ⊢
      exact high _ _ h
  have cl : ∀ {x y : Surreal.{u}}, birthday x < ω → birthday y < ω → birthday (x * y) < ω := fun {x y} hx hy => by
    obtain ⟨m, k, rfl⟩ := (dyadic_iff x).1 hx
    obtain ⟨m', k', rfl⟩ := (dyadic_iff y).1 hy
    exact (dyadic_iff _).2 ⟨m * m', k + k', by rw [div_mul_div_comm, pow_add]; push_cast; rfl⟩
  have e1 : birthday (omega.{u}⁻¹) = ω := birthday_inv_omega
  have n2 : 2 * omega⁻¹ ∉ ByOmega.{u} := fun h => absurd (b2.symm.trans_le h) (not_le.2 (lt_add_one _))
  have hpi : birthday (ofReal.{u} Real.pi) = ω := birthday_ofReal_eq_omega0 fun ⟨m, k, h⟩ =>
    irrational_pi ⟨(m : ℚ) / 2 ^ k, by rw [h]; push_cast; rfl⟩
  refine ⟨fun x => ⟨key x, ?_⟩, ⟨fun x hx => ⟨eq_inv_omega hx, fun h => h ▸ e1.le⟩, fun x hx => ⟨eq_omega hx,
      fun h => h ▸ birthday_omega.le⟩⟩, ⟨birthday_zero, bn, birthday_inv_two, hpi, lt_birthday_one⟩, birthday_toSurreal,
    ⟨e1, birthday_omega, birthday_dyadic_add (by rw [birthday_one]; exact one_lt_omega0), b2, fun n => (birthday_epsPow n).1,
        birthday_sq, birthday_omega_sq⟩,
    ⟨lt_birthday_parameters.2.1, lt_birthday_parameters.2.2.1, lt_birthday_four, fun x hx h => lt_birthday_of_sq_le hx h⟩,
    ⟨⟨e1.le, by rwa [← two_mul]⟩, ?_, n2⟩, ⟨dyadic_iff,
      { carrier := {x | birthday x < ω}
        mul_mem' := cl
        one_mem' := by change birthday (1 : Surreal.{u}) < ω; rw [birthday_one]; exact one_lt_omega0
        add_mem' := birthday_add_lt_omega0
        zero_mem' := by change birthday (0 : Surreal.{u}) < ω; rw [birthday_zero]; exact omega0_pos
        neg_mem' := fun {x} h => (birthday_neg x).trans_lt h }, fun x => Iff.rfl⟩, birthday_add_le, birthday_stage_items, ?_⟩
  · rintro (⟨r, rfl⟩ | rfl | rfl | ⟨m, k, rfl | rfl⟩)
    · exact birthday_ofReal_le_omega0 r
    · exact birthday_omega.le
    · rw [birthday_neg]; exact birthday_omega.le
    · exact (birthday_dyadic_add (dy m k)).le
    · exact (birthday_dyadic_sub (dy m k)).le
  · have h := bn 2
    change birthday (2 : Surreal.{u}) ≤ ω
    push_cast at h
    rw [h]; exact (natCast_lt_omega0 2).le
  · have h2 := bn 2
    have h3 := bn 3
    have h6 := bn 6
    push_cast at h2 h3 h6
    rw [show (2 * 3 : Surreal.{u}) = 6 by norm_num, h2, h3, h6]
    have := nadd_nat (2 : Ordinal.{u}) 3
    push_cast at this
    rw [this]
    exact_mod_cast (by norm_num : 2 + 3 < 6)

end QOU.AppendixSurreals
