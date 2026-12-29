import MathlibExt.SurrealNumbers.Dyadic

/-!
# The birthday of `ω / 2`

`ω = {0, 1, 2, … | }`, `ω - n - 1 = {0, 1, 2, … | ω - n}` and
`ω / 2 = {0, 1, 2, … | ω, ω - 1, ω - 2, …}`. The first two are born on the days `ω` and
`ω + n + 1`, and `ω / 2` is born on day `ω · 2` (`birthday_omega_half`). So the birthday of a
midpoint is not bounded by the birthdays of its two ends.

-- Ref: [conway1976] Ch. 1 and 3; [gonshor1986] Ch. 2.
-/

set_option autoImplicit false

open Ordinal

universe u

namespace MathlibExt.SurrealNumbers

/-- Conway's `ω`. -/
noncomputable def omega : Surreal.{u} := toSurreal ω

theorem birthday_omega : birthday omega.{u} = ω := birthday_toSurreal ω

theorem natCast_lt_omega (n : ℕ) : (n : Surreal.{u}) < omega := by
  rw [← toSurreal_natCast]
  exact toSurreal.lt_iff_lt.2 (natCast_lt_omega0 n)

/-- The natural numbers, as left options. -/
noncomputable abbrev natOpt (i : ULift.{u} ℕ) : Surreal.{u} := (i.down : Surreal.{u})

theorem isCut_omega : IsCut omega.{u} natOpt (PEmpty.elim : PEmpty.{u + 1} → _) := by
  obtain ⟨z, hz⟩ := exists_isCut natOpt.{u} (PEmpty.elim : PEmpty.{u + 1} → _) fun _ j => j.elim
  have h : omega = z := by
    refine hz.eq_of_birthday_le (fun i => natCast_lt_omega _) (fun j => j.elim) ?_
    rw [birthday_omega]
    refine not_lt.1 fun h => ?_
    obtain ⟨n, hn⟩ := lt_omega0.1 h
    have := lt_birthday_of_natCast_lt (hz.left_lt ⟨n⟩)
    rw [hn] at this
    exact lt_irrefl _ this
  rw [h]; exact hz

theorem natCast_lt_omega_sub (m n : ℕ) : (m : Surreal.{u}) < omega - n := by
  have := natCast_lt_omega.{u} (m + n)
  push_cast at this
  linarith

/-- `ω - n - 1 = {0, 1, 2, … | ω - n}`. -/
theorem isCut_omega_sub (n : ℕ) : IsCut (omega.{u} - (n + 1 : ℕ)) natOpt
    (fun _ : PUnit.{u + 1} => omega - n) := by
  obtain ⟨t, ht⟩ := exists_isCut natOpt.{u} (fun _ : PUnit.{u + 1} => omega.{u} - n)
    fun i _ => natCast_lt_omega_sub _ n
  have hl := fun m : ℕ => ht.left_lt ⟨m⟩
  have hr := ht.lt_right ⟨⟩
  have h1 := ht.add isCut_one
  have key : t + 1 = omega - n := by
    have side : ∀ i, Sum.elim (fun i => natOpt.{u} i + 1) (fun _ : PUnit.{u + 1} => t + 0) i <
        omega - n := by
      rintro (i | _)
      · simpa using natCast_lt_omega_sub.{u} (i.down + 1) n
      · simpa using hr
    cases n with
    | zero =>
      have := isCut_omega.{u}
      rw [← sub_zero omega.{u}, ← Nat.cast_zero] at this
      refine h1.eq_of this side ?_ (fun i => (hl _).trans (lt_add_one _)) fun j => j.elim
      rintro (_ | j)
      · exact lt_add_one _
      · exact j.elim
    | succ n =>
      refine h1.eq_of (isCut_omega_sub n) side ?_ (fun i => (hl _).trans (lt_add_one _)) fun _ => ?_
      · rintro (_ | j)
        · exact lt_add_one _
        · exact j.elim
      · push_cast at hr ⊢; linarith
  have e : omega.{u} - (n + 1 : ℕ) = t := by push_cast; linarith
  rw [e]; exact ht

/-- A number above all natural numbers which is born by day `ω + n` is at least `ω - n`. -/
theorem omega_sub_le (n : ℕ) {z : Surreal.{u}} (hz : ∀ m : ℕ, (m : Surreal.{u}) < z)
    (hb : birthday z ≤ ω + n) : omega - n ≤ z := by
  induction n generalizing z with
  | zero =>
    have e : omega.{u} - (0 : ℕ) = omega := by simp
    rw [e]
    refine le_of_eq (isCut_omega.eq_of_birthday_le (fun i => hz _) (fun j => j.elim) ?_).symm
    rw [birthday_omega]; simpa using hb
  | succ n ih =>
    by_contra h
    rw [not_le] at h
    have hsucc : (ω : Ordinal.{u}) + (n + 1 : ℕ) = Order.succ (ω + n) := by
      rw [Order.succ_eq_add_one, add_assoc, Nat.cast_succ]
    have hne := (isCut_omega_sub.{u} n).birthday_lt_of_ne (fun i => hz _)
      (fun _ => h.trans ((isCut_omega_sub n).lt_right ⟨⟩)) h.ne
    have h₁ : birthday (omega.{u} - (n + 1 : ℕ)) ≤ ω + n := by
      have := hne.trans_le hb
      rwa [hsucc, Order.lt_succ_iff] at this
    have := ih (fun m => natCast_lt_omega_sub m _) h₁
    push_cast at this
    linarith

/-- `ω / 2 = {0, 1, 2, … | ω, ω - 1, ω - 2, …}`. -/
theorem isCut_omega_half : IsCut (omega.{u} / 2) natOpt
    (fun j : ULift.{u} ℕ => omega - (j.down : Surreal.{u})) := by
  obtain ⟨z, hz⟩ := exists_isCut natOpt.{u} (fun j : ULift.{u} ℕ => omega.{u} - (j.down : Surreal))
    fun i j => natCast_lt_omega_sub _ _
  have hl := fun m : ℕ => hz.left_lt ⟨m⟩
  have hr := fun m : ℕ => hz.lt_right ⟨m⟩
  have h : z + z = omega := by
    refine (hz.add hz).eq_of isCut_omega ?_ ?_ (fun i => ?_) fun j => j.elim
    · rintro (i | i) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> linarith [hr i.down]
    · rintro (i | i) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> linarith [hl i.down]
    · have := hl 0
      simp only [natOpt, Nat.cast_zero] at this
      linarith [hl i.down]
  have e : omega.{u} / 2 = z := by linarith
  rw [e]; exact hz

/-- **`ω / 2` is born on day `ω · 2`.** -/
theorem birthday_omega_half : birthday (omega.{u} / 2) = ω * 2 := by
  have two : (ω : Ordinal.{u}) * 2 = ω + ω := by rw [← one_add_one_eq_two, mul_add, mul_one]
  have lt2 : ∀ n : ℕ, (ω : Ordinal.{u}) + n < ω * 2 := fun n => by
    rw [two]; exact add_lt_add_right (natCast_lt_omega0 n) _
  refine le_antisymm (isCut_omega_half.birthday_le_of_lt (fun i => ?_) fun j => ?_) ?_
  · rw [birthday_natCast]
    exact (natCast_lt_omega0 _).trans ((le_self_add).trans_lt (lt2 0))
  · have := birthday_add_le omega.{u} (-(j.down : Surreal.{u}))
    rw [birthday_neg, birthday_natCast, birthday_omega, nadd_nat, ← sub_eq_add_neg] at this
    exact this.trans_lt (lt2 _)
  · refine not_lt.1 fun h => ?_
    rw [two] at h
    obtain ⟨γ, hγ, hle⟩ : ∃ γ < (ω : Ordinal.{u}), birthday (omega.{u} / 2) ≤ ω + γ := by
      rcases le_total (birthday (omega.{u} / 2)) ω with h' | h'
      · exact ⟨0, omega0_pos, by simpa using h'⟩
      · refine ⟨birthday (omega.{u} / 2) - ω, ?_, ?_⟩
        · exact Ordinal.sub_lt_of_lt_add h omega0_pos
        · rw [Ordinal.add_sub_cancel_of_le h']
    obtain ⟨n, rfl⟩ := lt_omega0.1 hγ
    have h₁ := omega_sub_le n (fun m => isCut_omega_half.left_lt ⟨m⟩) hle
    have h₂ := isCut_omega_half.lt_right (⟨n⟩ : ULift.{u} ℕ)
    exact absurd h₂ (not_lt.2 h₁)

end MathlibExt.SurrealNumbers
