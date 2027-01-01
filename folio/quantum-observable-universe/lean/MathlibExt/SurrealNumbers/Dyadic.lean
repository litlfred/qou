import MathlibExt.SurrealNumbers.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

/-!
# Dyadic rationals are born on finite days

`2⁻ⁿ⁻¹` is the cut `{0 | 2⁻ⁿ}`, so `2⁻ⁿ` is born by day `n + 1`; sums and negatives of
numbers with a finite birthday have a finite birthday. The exact birthday of a dyadic rational is
in `MathlibExt.SurrealNumbers.DyadicBirthday`.

-- Ref: [conway1976] Ch. 2, Theorem 12.
-/

set_option autoImplicit false

open Ordinal

universe u

namespace MathlibExt.SurrealNumbers

theorem birthday_add_lt_omega0 {x y : Surreal.{u}} (hx : birthday x < ω) (hy : birthday y < ω) :
    birthday (x + y) < ω := by
  obtain ⟨m, hm⟩ := lt_omega0.1 hx
  obtain ⟨n, hn⟩ := lt_omega0.1 hy
  refine (birthday_add_le x y).trans_lt ?_
  rw [hm, hn, nadd_nat]
  exact_mod_cast natCast_lt_omega0 (m + n)

theorem birthday_intCast_mul_lt_omega0 {x : Surreal.{u}} (hx : birthday x < ω) (m : ℤ) :
    birthday (m * x) < ω := by
  have key : ∀ n : ℕ, birthday (n * x) < ω := fun n => by
    induction n with
    | zero => simp [omega0_pos]
    | succ n ih =>
      rw [Nat.cast_succ, add_mul, one_mul]
      exact birthday_add_lt_omega0 ih hx
  rcases m.eq_nat_or_neg with ⟨n, rfl | rfl⟩
  · exact_mod_cast key n
  · have := key n
    rw [← birthday_neg] at this
    simpa using this

/-- `(2a + 1) / 2ᵏ⁺¹ = {a / 2ᵏ | (a + 1) / 2ᵏ}`: the simplest number between two neighbours of
level `k` is their midpoint. -/
theorem isCut_midpoint (k : ℕ) (a : ℤ) : IsCut ((2 * a + 1) / 2 ^ (k + 1) : Surreal.{u})
    (fun _ : PUnit.{u + 1} => (a / 2 ^ k : Surreal.{u}))
    (fun _ : PUnit.{u + 1} => ((a + 1) / 2 ^ k : Surreal.{u})) := by
  induction k generalizing a with
  | zero =>
    simp only [pow_zero, zero_add, pow_one]
    obtain ⟨z, hz⟩ := exists_isCut (fun _ : PUnit.{u + 1} => (a : Surreal.{u}))
      (fun _ : PUnit.{u + 1} => (a + 1 : Surreal.{u})) fun _ _ => lt_add_one _
    have h₁ := hz.left_lt ⟨⟩
    have h₂ := hz.lt_right ⟨⟩
    have h : z + z = 2 * a + 1 := by
      rcases le_or_gt 0 a with ha | ha
      · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le ha
        have hc := isCut_natCast_succ.{u} (2 * n)
        push_cast at hc h₁ h₂ ⊢
        refine (hz.add hz).eq_of hc ?_ ?_ (fun _ => by linarith) fun j => j.elim
        · rintro (_ | _) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> push_cast <;> linarith
        · rintro (_ | _) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> push_cast <;> linarith
      · obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -a - 1 by omega)
        have ha' : a = -(n : ℤ) - 1 := by linarith
        subst ha'
        have hc := (isCut_natCast_succ.{u} (2 * n)).neg
        have e : -(((2 * n : ℕ) : Surreal.{u}) + 1) = 2 * ((-(n : ℤ) - 1 : ℤ) : Surreal.{u}) + 1 := by
          push_cast; ring
        rw [e] at hc
        push_cast at hc h₁ h₂ ⊢
        refine (hz.add hz).eq_of hc ?_ ?_ (fun j => j.elim) fun _ => by linarith
        · rintro (_ | _) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> push_cast <;> linarith
        · rintro (_ | _) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> push_cast <;> linarith
    have : (2 * a + 1 : Surreal.{u}) / 2 = z := by linarith
    rw [this]
    simpa using hz
  | succ k ih =>
    have hp : (0 : Surreal.{u}) < 2 ^ k := by positivity
    have e₁ : ∀ x : Surreal.{u}, x / 2 ^ k = 2 * (x / 2 ^ (k + 1)) := fun x => by
      ring
    have e₂ : ∀ x : Surreal.{u}, x / 2 ^ (k + 1) = 2 * (x / 2 ^ (k + 1 + 1)) := fun x => by
      ring
    have hlt : (a / 2 ^ (k + 1) : Surreal.{u}) < (a + 1) / 2 ^ (k + 1) := by
      gcongr; exact lt_add_one _
    obtain ⟨z, hz⟩ := exists_isCut (fun _ : PUnit.{u + 1} => (a / 2 ^ (k + 1) : Surreal.{u}))
      (fun _ : PUnit.{u + 1} => ((a + 1) / 2 ^ (k + 1) : Surreal.{u})) fun _ _ => hlt
    have h₁ := hz.left_lt ⟨⟩
    have h₂ := hz.lt_right ⟨⟩
    have hc := ih a
    have hm : (2 * a + 1 : Surreal.{u}) / 2 ^ (k + 1) =
        a / 2 ^ (k + 1) + (a + 1) / 2 ^ (k + 1) := by ring
    have h : z + z = (2 * a + 1) / 2 ^ (k + 1) := by
      refine (hz.add hz).eq_of hc ?_ ?_ (fun _ => ?_) fun _ => ?_
      · rintro (_ | _) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> linarith
      · rintro (_ | _) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> linarith
      · rw [e₁]; linarith
      · rw [e₁]; linarith
    have : (2 * a + 1 : Surreal.{u}) / 2 ^ (k + 1 + 1) = z := by
      have := e₂ (2 * a + 1); linarith
    rw [this]
    exact hz

theorem birthday_inv_two_pow_le (n : ℕ) :
    birthday ((2 : Surreal.{u}) ^ n)⁻¹ ≤ (n + 1 : ℕ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hc := isCut_midpoint.{u} n 0
    have e1 : (2 * ((0 : ℤ) : Surreal.{u}) + 1) / 2 ^ (n + 1) = ((2 : Surreal.{u}) ^ (n + 1))⁻¹ := by
      simp
    have e2 : ((0 : ℤ) : Surreal.{u}) / 2 ^ n = 0 := by simp
    have e3 : (((0 : ℤ) : Surreal.{u}) + 1) / 2 ^ n = ((2 : Surreal.{u}) ^ n)⁻¹ := by simp
    rw [e1, e2, e3] at hc
    refine hc.birthday_le_of_lt (fun _ => ?_) (fun _ => ?_)
    · rw [birthday_zero]; exact_mod_cast Nat.succ_pos _
    · exact ih.trans_lt (by exact_mod_cast Nat.lt_succ_self _)

/-- **Dyadic rationals are born on finite days.** -/
theorem birthday_dyadic_lt_omega0 (m : ℤ) (n : ℕ) :
    birthday ((m : Surreal.{u}) / 2 ^ n) < ω := by
  rw [div_eq_mul_inv]
  exact birthday_intCast_mul_lt_omega0
    ((birthday_inv_two_pow_le n).trans_lt (natCast_lt_omega0 _)) m

end MathlibExt.SurrealNumbers
