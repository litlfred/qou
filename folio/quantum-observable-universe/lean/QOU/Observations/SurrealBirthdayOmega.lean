import MathlibExt.SurrealNumbers.Omega
import QOU.Observations.GonshorSurreal

/-!
# The numbers that are born by day `ω`, near a dyadic rational

`ε = ω⁻¹` in Conway's surreal numbers.

* `isCut_inv_omega`: `ε = {0 | 1, 1/2, 1/4, …}`, and `birthday_inv_omega`: it is born on day `ω`.
* `eq_inv_omega`: it is the only positive infinitesimal that is born by day `ω`.
* `eq_omega`: `ω` is the only number above all natural numbers that is born by day `ω`.
* `eq_dyadic_or`: a number born by day `ω` that is infinitely close to a dyadic rational `d` is `d`, `d + ε` or `d - ε`, and
  `birthday_dyadic_add`: these are born by day `ω`.
* `birthday_two_mul`, `birthday_epsPow`, `birthday_sq`, `birthday_omega_sq`: `2 ε`, `ε / 2ⁿ`, `ε²` and `ω²` are born on the days `ω + 1`,
  `ω + n`, `ω · 2` and `ω²`.
* `birthday_stage_items`: the vectors with coefficients born by day `α`; the stages increase and add up along natural sums.
* `lt_birthday_parameters`: the birthdays of `ε²`, `ε / (1 + ε)`, `(1 + 2ε)² / (1 + ε)³` and `ω²` are larger than `ω`.

*Proof.* A number is the simplest one in its cut. The positive infinitesimals are the numbers between `0` and all
`1/2ⁿ`, so exactly one of
them is born first, and it is born after all dyadic rationals. That number `z` is `ω⁻¹`: the options of the product `ω z` are the numbers
`n z < 1` and the numbers `n z + (ω - n)/2ᵐ > 1`, so `ω z = {0 | } = 1`. ∎

-- Ref: [conway1976] Ch. 1 to 3; [gonshor1986] Ch. 2 to 5.
-/

set_option autoImplicit false

open Ordinal hiding omega

universe u

namespace QOU.AppendixSurreals

open MathlibExt.SurrealNumbers


/-- `x` is a positive infinitesimal. -/
def PosInf (x : Surreal.{u}) : Prop := 0 < x ∧ ∀ n : ℕ, x < ((2 : Surreal.{u}) ^ n)⁻¹

theorem two_pow_pos (n : ℕ) : (0 : Surreal.{u}) < 2 ^ n := pow_pos two_pos n

/-- The dyadic rationals are the numbers born on finite days. -/
theorem dyadic_iff (x : Surreal.{u}) : birthday x < ω ↔ ∃ (m : ℤ) (k : ℕ), x = (m : Surreal.{u}) / 2 ^ k := by
  refine ⟨fun h => ?_, ?_⟩
  · obtain ⟨w, rfl⟩ := exists_gonshor_eq h
    obtain ⟨m, k, e⟩ := gonshor_dyadic w
    exact ⟨m, k, by rw [e]; push_cast; rfl⟩
  · rintro ⟨m, k, rfl⟩; exact birthday_dyadic_lt_omega0 m k

/-- A positive infinitesimal is below every positive dyadic rational. -/
theorem PosInf.lt_dyadic {x : Surreal.{u}} (hx : PosInf x) {d : Surreal.{u}} (hd : birthday d < ω) (h : 0 < d) : x < d := by
  obtain ⟨m, k, rfl⟩ := (dyadic_iff d).1 hd
  have hm : (0 : Surreal.{u}) < m := (div_pos_iff_of_pos_right (two_pow_pos k)).1 h
  have h1 : (1 : Surreal.{u}) ≤ m := by exact_mod_cast Int.add_one_le_iff.2 (Int.cast_pos.1 hm)
  refine (hx.2 k).trans_le ?_
  rw [div_eq_mul_inv]
  exact le_mul_of_one_le_left (inv_pos.2 (two_pow_pos k)).le h1

theorem PosInf.omega_le {x : Surreal.{u}} (hx : PosInf x) : ω ≤ birthday x :=
  not_lt.1 fun h => lt_irrefl x (hx.lt_dyadic h hx.1)

theorem PosInf.add {x y : Surreal.{u}} (hx : PosInf x) (hy : PosInf y) : PosInf (x + y) := by
  refine ⟨add_pos hx.1 hy.1, fun n => ?_⟩
  have h1 := hx.2 (n + 1)
  have h2 := hy.2 (n + 1)
  have e : ((2 : Surreal.{u}) ^ n)⁻¹ = (2 ^ (n + 1))⁻¹ + (2 ^ (n + 1))⁻¹ := by
    rw [pow_succ, mul_inv, ← mul_add, ← two_mul, mul_inv_cancel₀ two_ne_zero, mul_one]
  rw [e]; exact add_lt_add h1 h2

theorem PosInf.mono {x y : Surreal.{u}} (hx : PosInf x) (hy : 0 < y) (h : y ≤ x) : PosInf y := ⟨hy, fun n => h.trans_lt (hx.2 n)⟩

/-- The right options of `ε`. -/
noncomputable abbrev powOpt (i : ULift.{u} ℕ) : Surreal.{u} := ((2 : Surreal.{u}) ^ i.down)⁻¹

/-- `ω⁻¹ = {0 | 1, 1/2, 1/4, …}`. -/
theorem isCut_inv_omega : IsCut (omega.{u}⁻¹) (fun _ : PUnit.{u + 1} => 0) powOpt := by
  obtain ⟨z, hz⟩ := exists_isCut (fun _ : PUnit.{u + 1} => (0 : Surreal.{u})) powOpt.{u} fun _ i => inv_pos.2 (two_pow_pos _)
  have z0 : 0 < z := hz.left_lt ⟨⟩
  have w0 : (0 : Surreal.{u}) < omega := by simpa using natCast_lt_omega.{u} 0
  have hn : ∀ n : ℕ, (n : Surreal.{u}) * z < 1 := fun n => by
    have h1 : z < (2 ^ n)⁻¹ := hz.lt_right ⟨n⟩
    have h2 : (n : Surreal.{u}) < 2 ^ n := by exact_mod_cast Nat.lt_two_pow_self
    calc (n : Surreal.{u}) * z ≤ 2 ^ n * z := mul_le_mul_of_nonneg_right h2.le z0.le
      _ < 2 ^ n * (2 ^ n)⁻¹ := mul_lt_mul_of_pos_left h1 (two_pow_pos n)
      _ = 1 := mul_inv_cancel₀ (two_pow_pos n).ne'
  have e : omega * z = 1 := by
    refine (isCut_omega.mul hz).eq_of isCut_one ?_ ?_ (fun _ => mul_pos w0 z0) fun i => i.elim
    · rintro (⟨n, _⟩ | ⟨i, _⟩)
      · simpa using hn n.down
      · exact i.elim
    · rintro (⟨n, m⟩ | ⟨i, _⟩)
      · change 1 < (n.down : Surreal.{u}) * z + omega * (2 ^ m.down)⁻¹ - n.down * (2 ^ m.down)⁻¹
        have h1 : (((2 ^ m.down + n.down : ℕ)) : Surreal.{u}) < omega := natCast_lt_omega _
        push_cast at h1
        have h2 : (2 ^ m.down : Surreal.{u}) * (2 ^ m.down)⁻¹ < (omega - n.down) * (2 ^ m.down)⁻¹ :=
          mul_lt_mul_of_pos_right (by linarith) (inv_pos.2 (two_pow_pos _))
        rw [mul_inv_cancel₀ (two_pow_pos _).ne', sub_mul] at h2
        have h3 : (0 : Surreal.{u}) ≤ n.down * z := mul_nonneg (Nat.cast_nonneg _) z0.le
        linarith
      · exact i.elim
  rwa [inv_eq_of_mul_eq_one_right e]

theorem posInf_inv_omega : PosInf (omega.{u}⁻¹) := ⟨isCut_inv_omega.left_lt ⟨⟩, fun n => isCut_inv_omega.lt_right ⟨n⟩⟩

theorem birthday_two_pow_inv (n : ℕ) : birthday ((2 : Surreal.{u}) ^ n)⁻¹ < ω := (birthday_inv_two_pow_le n).trans_lt (natCast_lt_omega0 _)

theorem birthday_inv_omega : birthday (omega.{u}⁻¹) = ω :=
  (isCut_inv_omega.birthday_le_of_lt (fun _ => by rw [birthday_zero]; exact omega0_pos) fun i => birthday_two_pow_inv _).antisymm
    posInf_inv_omega.omega_le

/-- **`ε = ω⁻¹` is the only positive infinitesimal that is born by day `ω`.** -/
theorem eq_inv_omega {x : Surreal.{u}} (hx : PosInf x) (hb : birthday x ≤ ω) : x = omega⁻¹ :=
  isCut_inv_omega.eq_of_birthday_le (fun _ => hx.1) (fun _ => hx.2 _) (hb.trans birthday_inv_omega.ge)

theorem PosInf.lt_birthday {x : Surreal.{u}} (hx : PosInf x) (h : x ≠ omega⁻¹) : ω < birthday x :=
  not_le.1 fun hb => h (eq_inv_omega hx hb)

/-- **`ω` is the only number above all natural numbers that is born by day `ω`.** -/
theorem eq_omega {x : Surreal.{u}} (hx : ∀ n : ℕ, (n : Surreal.{u}) < x) (hb : birthday x ≤ ω) : x = omega :=
  isCut_omega.eq_of_birthday_le (fun i => hx i.down) (fun i => i.elim) (hb.trans birthday_omega.ge)

/-- `d + ε = {d | d + 1, d + 1/2, …}` for a dyadic rational `d`. -/
theorem isCut_dyadic_add {d : Surreal.{u}} (hd : birthday d < ω) :
    IsCut (d + omega⁻¹) (fun _ : PUnit.{u + 1} => d) fun i => d + powOpt i := by
  obtain ⟨z, hz⟩ := exists_isCut (fun _ : PUnit.{u + 1} => d) (fun i => d + powOpt.{u} i)
    fun _ i => lt_add_of_pos_right d (inv_pos.2 (two_pow_pos _))
  obtain ⟨_, _, L, R, hc, hL, hR⟩ := exists_isCut_older d
  have hs : ∀ {a b : Surreal.{u}}, birthday a < ω → birthday b < ω → birthday (a - b) < ω := fun ha hb => by
    rw [sub_eq_add_neg]; exact birthday_add_lt_omega0 ha ((birthday_neg _).trans_lt hb)
  have p := posInf_inv_omega.{u}
  have e : d + omega⁻¹ = z := by
    refine (hc.add isCut_inv_omega).eq_of hz ?_ ?_ (fun _ => lt_add_of_pos_right d p.1) fun i => add_lt_add_right (p.2 _) d
    · rintro (i | _)
      · have h := p.lt_dyadic (hs hd ((hL i).trans hd)) (sub_pos.2 (hc.left_lt i))
        exact (lt_sub_iff_add_lt'.1 h).trans (hz.left_lt ⟨⟩)
      · change d + 0 < z; rw [add_zero]; exact hz.left_lt ⟨⟩
    · rintro (j | i)
      · obtain ⟨m, k, h⟩ := (dyadic_iff _).1 (hs ((hR j).trans hd) hd)
        have h0 : 0 < R j - d := sub_pos.2 (hc.lt_right j)
        have h1 : ((2 : Surreal.{u}) ^ k)⁻¹ ≤ R j - d := by
          rw [h] at h0 ⊢
          have hm : (0 : Surreal.{u}) < m := (div_pos_iff_of_pos_right (two_pow_pos k)).1 h0
          have h1 : (1 : Surreal.{u}) ≤ m := by exact_mod_cast Int.add_one_le_iff.2 (Int.cast_pos.1 hm)
          rw [div_eq_mul_inv]
          exact le_mul_of_one_le_left (inv_pos.2 (two_pow_pos k)).le h1
        have h2 : z < d + (2 ^ k)⁻¹ := hz.lt_right ⟨k⟩
        change z < R j + omega⁻¹
        linarith [p.1]
      · exact hz.lt_right i
  rwa [e]

theorem birthday_dyadic_add {d : Surreal.{u}} (hd : birthday d < ω) : birthday (d + omega⁻¹) = ω := by
  refine ((isCut_dyadic_add hd).birthday_le_of_lt (fun _ => hd) fun i => birthday_add_lt_omega0 hd (birthday_two_pow_inv _)).antisymm
    (not_lt.1 fun h => ?_)
  refine absurd ?_ (not_lt.2 posInf_inv_omega.{u}.omega_le)
  have := birthday_add_lt_omega0 h ((birthday_neg d).trans_lt hd)
  rwa [add_neg_cancel_comm] at this

theorem birthday_dyadic_sub {d : Surreal.{u}} (hd : birthday d < ω) : birthday (d - omega⁻¹) = ω := by
  rw [← birthday_neg, neg_sub, sub_eq_add_neg, add_comm]
  exact birthday_dyadic_add ((birthday_neg d).trans_lt hd)

theorem eq_dyadic_add {d x : Surreal.{u}} (hd : birthday d < ω) (hx : PosInf (x - d)) (hb : birthday x ≤ ω) : x = d + omega⁻¹ :=
  (isCut_dyadic_add hd).eq_of_birthday_le (fun _ => sub_pos.1 hx.1) (fun _ => sub_lt_iff_lt_add'.1 (hx.2 _))
    (hb.trans (birthday_dyadic_add hd).ge)

/-- **A number born by day `ω` that is infinitely close to a dyadic rational `d`** is `d`, `d + ε` or `d - ε`. -/
theorem eq_dyadic_or {d x : Surreal.{u}} (hd : birthday d < ω) (hx : ∀ n : ℕ, |x - d| < ((2 : Surreal.{u}) ^ n)⁻¹) (hb : birthday x ≤ ω) :
    x = d ∨ x = d + omega⁻¹ ∨ x = d - omega⁻¹ := by
  rcases lt_trichotomy x d with h | h | h
  · refine Or.inr (Or.inr ?_)
    have k := eq_dyadic_add (d := -d) (x := -x) ((birthday_neg d).trans_lt hd) ⟨by linarith, fun n => ?_⟩ ((birthday_neg x).trans_le hb)
    · linear_combination -k
    · rw [show -x - -d = -(x - d) by ring]; exact (neg_le_abs _).trans_lt (hx n)
  · exact Or.inl h
  · exact Or.inr (Or.inl (eq_dyadic_add hd ⟨sub_pos.2 h, fun n => (le_abs_self _).trans_lt (hx n)⟩ hb))

/-- `2 ε = {ε | 1, 1/2, 1/4, …}` is born on day `ω + 1`. -/
theorem birthday_two_mul : birthday (2 * omega.{u}⁻¹) = ω + 1 := by
  have p := posInf_inv_omega.{u}
  have p2 := p.add p
  obtain ⟨z, hz⟩ := exists_isCut (fun _ : PUnit.{u + 1} => omega.{u}⁻¹) powOpt fun _ i => p.2 _
  have e : omega.{u}⁻¹ + omega⁻¹ = z := by
    refine (isCut_inv_omega.add isCut_inv_omega).eq_of hz ?_ ?_ (fun _ => lt_add_of_pos_right _ p.1) fun i => p2.2 _
    · rintro (_ | _)
      · change 0 + omega⁻¹ < z; rw [zero_add]; exact hz.left_lt ⟨⟩
      · change omega⁻¹ + 0 < z; rw [add_zero]; exact hz.left_lt ⟨⟩
    · rintro (i | i)
      · exact (hz.lt_right i).trans (lt_add_of_pos_right _ p.1)
      · exact (hz.lt_right i).trans (lt_add_of_pos_left _ p.1)
  rw [two_mul]
  refine le_antisymm ?_ (Order.add_one_le_of_lt (p2.lt_birthday (by simpa using p.1.ne')))
  rw [e]
  refine hz.birthday_le_of_lt (fun _ => ?_) fun i => (birthday_two_pow_inv _).trans (lt_add_one _)
  rw [birthday_inv_omega]; exact lt_add_one _

theorem add_le_iff_of_isLimit' (o : Ordinal.{u}) : ω + ω ≤ o ↔ ∀ n : ℕ, ω + n ≤ o := by
  refine ⟨fun h n => (add_le_add_right (natCast_lt_omega0 n).le _).trans h, fun h => ?_⟩
  refine not_lt.1 fun k => ?_
  rcases lt_or_ge o ω with h1 | h1
  · exact absurd ((le_self_add (a := ω)).trans (h 0)) (not_le.2 h1)
  · obtain ⟨c, rfl⟩ := exists_add_of_le h1
    obtain ⟨n, rfl⟩ := lt_omega0.1 ((add_lt_add_iff_left _).1 k)
    have := h (n + 1)
    rw [add_le_add_iff_left] at this
    exact absurd (by exact_mod_cast this : n + 1 ≤ n) (Nat.not_succ_le_self n)

/-- `x / 2 = {0 | x}` when `x = {0 | R}` and `2 x` is below or equal to all numbers in `R`. -/
theorem half_cut {κ : Type u} {x : Surreal.{u}} (h0 : 0 < x) {R : κ → Surreal.{u}} (hx : IsCut x (fun _ : PUnit.{u + 1} => 0) R)
    (hR : ∀ i, x + x ≤ R i) : IsCut (x / 2) (fun _ : PUnit.{u + 1} => 0) (fun _ : PUnit.{u + 1} => x) := by
  obtain ⟨z, hz⟩ := exists_isCut (fun _ : PUnit.{u + 1} => (0 : Surreal.{u})) (fun _ : PUnit.{u + 1} => x) fun _ _ => h0
  have z0 : 0 < z := hz.left_lt ⟨⟩
  have z1 : z < x := hz.lt_right ⟨⟩
  have e : z + z = x := by
    refine (hz.add hz).eq_of hx ?_ ?_ (fun _ => add_pos z0 z0) fun i => (add_lt_add z1 z1).trans_le (hR i)
    · rintro (_ | _)
      · change 0 + z < x; rwa [zero_add]
      · change z + 0 < x; rwa [add_zero]
    · rintro (_ | _)
      · exact lt_add_of_pos_right _ z0
      · exact lt_add_of_pos_left _ z0
  have e2 : x / 2 = z := by rw [← e, ← two_mul, mul_div_cancel_left₀ _ two_ne_zero]
  rwa [e2]

/-- The numbers `ε / 2ⁿ`. -/
noncomputable def epsPow (n : ℕ) : Surreal.{u} := omega⁻¹ * (2 ^ n)⁻¹

theorem epsPow_pos (n : ℕ) : 0 < epsPow.{u} n := mul_pos posInf_inv_omega.1 (inv_pos.2 (two_pow_pos n))

theorem epsPow_succ (n : ℕ) : epsPow.{u} (n + 1) = epsPow n / 2 := by
  rw [epsPow, epsPow, pow_succ, mul_inv, ← mul_assoc]; rfl

/-- `ε / 2ⁿ⁺¹ = {0 | ε / 2ⁿ}`. -/
theorem isCut_epsPow (n : ℕ) : IsCut (epsPow.{u} (n + 1)) (fun _ : PUnit.{u + 1} => 0) (fun _ : PUnit.{u + 1} => epsPow n) := by
  induction n with
  | zero =>
    have p := posInf_inv_omega.{u}
    have e : epsPow.{u} 0 = omega⁻¹ := by rw [epsPow, pow_zero, inv_one, mul_one]
    rw [epsPow_succ, e]
    exact half_cut p.1 isCut_inv_omega fun i => ((p.add p).2 _).le
  | succ n ih =>
    rw [epsPow_succ (n + 1)]
    refine half_cut (epsPow_pos _) ih fun _ => ?_
    rw [epsPow_succ, add_halves]

/-- A positive number below `ε / 2ⁿ` is born after day `ω + n`, and `ε / 2ⁿ` is born on that day. -/
theorem birthday_epsPow (n : ℕ) : birthday (epsPow.{u} n) = ω + n ∧ ∀ y, 0 < y → y < epsPow.{u} n → ω + n < birthday y := by
  have p := posInf_inv_omega.{u}
  induction n with
  | zero =>
    have e : epsPow.{u} 0 = omega⁻¹ := by rw [epsPow, pow_zero, inv_one, mul_one]
    rw [e, Nat.cast_zero, add_zero]
    exact ⟨birthday_inv_omega, fun y h0 h => (p.mono h0 h.le).lt_birthday h.ne⟩
  | succ n ih =>
    have l : epsPow.{u} (n + 1) < epsPow n := by rw [epsPow_succ]; exact half_lt_self (epsPow_pos n)
    have b : birthday (epsPow.{u} (n + 1)) = ω + (n + 1 : ℕ) := by
      rw [Nat.cast_succ, ← add_assoc]
      refine le_antisymm ((isCut_epsPow n).birthday_le_of_lt (fun _ => ?_) fun _ => ?_)
        (Order.add_one_le_of_lt (ih.2 _ (epsPow_pos _) l))
      · rw [birthday_zero]; exact (omega0_pos.trans_le le_self_add).trans (lt_add_one _)
      · rw [ih.1]; exact lt_add_one _
    refine ⟨b, fun y h0 h => ?_⟩
    rw [← b]
    exact (isCut_epsPow n).birthday_lt_of_ne (fun _ => h0) (fun _ => h.trans l) h.ne

theorem birthday_half : birthday (omega.{u}⁻¹ / 2) = ω + 1 := by
  have h := (birthday_epsPow.{u} 1).1
  rwa [epsPow, pow_one, Nat.cast_one, ← div_eq_mul_inv] at h

theorem omega_mul_two : (ω : Ordinal.{u}) * 2 = ω + ω := by rw [← one_add_one_eq_two, mul_add, mul_one]

/-- **`ε² = {0 | ε, ε/2, ε/4, …}` is born on day `ω · 2`.** -/
theorem birthday_sq : birthday (omega.{u}⁻¹ ^ 2) = ω * 2 := by
  have p := posInf_inv_omega.{u}
  obtain ⟨z, hz⟩ := exists_isCut (fun _ : PUnit.{u + 1} => (0 : Surreal.{u})) (fun i : ULift.{u} ℕ => epsPow.{u} i.down)
    fun _ i => epsPow_pos _
  have l : ∀ n : ℕ, omega.{u}⁻¹ * omega⁻¹ < epsPow n := fun n => mul_lt_mul_of_pos_left (p.2 n) p.1
  have z0 : 0 < z := hz.left_lt ⟨⟩
  have e : omega.{u}⁻¹ * omega⁻¹ = z := by
    refine (isCut_inv_omega.mul isCut_inv_omega).eq_of hz ?_ ?_ (fun _ => mul_pos p.1 p.1) fun i => l _
    · rintro (⟨_, _⟩ | ⟨i, j⟩)
      · change 0 * omega⁻¹ + omega⁻¹ * 0 - 0 * 0 < z; simpa using z0
      · refine lt_trans ?_ z0
        change (2 ^ i.down)⁻¹ * omega⁻¹ + omega⁻¹ * (2 ^ j.down)⁻¹ - (2 ^ i.down)⁻¹ * (2 ^ j.down)⁻¹ < 0
        have hi : (0 : Surreal.{u}) < (2 ^ i.down)⁻¹ := inv_pos.2 (two_pow_pos _)
        have hj : (0 : Surreal.{u}) < (2 ^ j.down)⁻¹ := inv_pos.2 (two_pow_pos _)
        have t1 : omega.{u}⁻¹ < (2 ^ i.down)⁻¹ * (1 / 2) := by
          have h := p.2 (i.down + 1); rwa [pow_succ, mul_inv, ← one_div (2 : Surreal.{u})] at h
        have t2 : omega.{u}⁻¹ < (2 ^ j.down)⁻¹ * (1 / 2) := by
          have h := p.2 (j.down + 1); rwa [pow_succ, mul_inv, ← one_div (2 : Surreal.{u})] at h
        have k1 := mul_lt_mul_of_pos_left t2 hi
        have k2 := mul_lt_mul_of_pos_right t1 hj
        linarith
    · rintro (⟨_, j⟩ | ⟨i, _⟩)
      · change z < 0 * omega⁻¹ + omega⁻¹ * (2 ^ j.down)⁻¹ - 0 * (2 ^ j.down)⁻¹
        have h := hz.lt_right j
        simpa [epsPow] using h
      · change z < (2 ^ i.down)⁻¹ * omega⁻¹ + omega⁻¹ * 0 - (2 ^ i.down)⁻¹ * 0
        have h := hz.lt_right i
        simpa [epsPow, mul_comm] using h
  rw [pow_two, omega_mul_two]
  refine le_antisymm ?_ ((add_le_iff_of_isLimit' (birthday (omega.{u}⁻¹ * omega⁻¹))).2 fun n =>
    ((birthday_epsPow n).2 _ (mul_pos p.1 p.1) (l n)).le)
  rw [e]
  refine hz.birthday_le_of_lt (fun _ => ?_) fun i => ?_
  · rw [birthday_zero]; exact omega0_pos.trans_le le_self_add
  · rw [(birthday_epsPow _).1]; exact add_lt_add_right (natCast_lt_omega0 _) _

/-- **The birthdays of some rational expressions in `ε` and `ω`** are larger than `ω`. -/
theorem lt_birthday_parameters : ω < birthday (omega.{u}⁻¹ ^ 2) ∧ ω < birthday (omega.{u}⁻¹ / (1 + omega⁻¹)) ∧
    ω < birthday ((1 + 2 * omega.{u}⁻¹) ^ 2 / (1 + omega⁻¹) ^ 3) ∧ ω < birthday (omega.{u} ^ 2) := by
  have p := posInf_inv_omega.{u}
  have w := fun n => natCast_lt_omega.{u} n
  have w2 : (2 : Surreal.{u}) < omega := by simpa using w 2
  have w0 : (0 : Surreal.{u}) < omega := two_pos.trans w2
  have wi : omega.{u} * omega⁻¹ = 1 := mul_inv_cancel₀ w0.ne'
  set ε : Surreal.{u} := omega⁻¹ with hε
  have ε0 : 0 < ε := p.1
  have ε1 : ε < 1 := by simpa using p.2 0
  have ε3 : ε < 1 / 2 := by simpa using p.2 1
  have d0 : 0 < 1 + ε := by linarith
  refine ⟨(p.mono (pow_pos ε0 2) (by nlinarith)).lt_birthday (by nlinarith), (p.mono (div_pos ε0 d0) ?_).lt_birthday ?_, ?_, ?_⟩
  · exact div_le_self ε0.le (by linarith)
  · exact (div_lt_self ε0 (by linarith)).ne
  · have d3 : 0 < (1 + ε) ^ 3 := pow_pos d0 3
    set y : Surreal.{u} := (1 + 2 * ε) ^ 2 / (1 + ε) ^ 3 with hy
    have e : y * (1 + ε) ^ 3 = (1 + 2 * ε) ^ 2 := div_mul_cancel₀ _ d3.ne'
    have h1 : 1 < y := by rw [hy, one_lt_div d3]; nlinarith [pow_pos ε0 2, pow_pos ε0 3]
    have h2 : y < 1 + ε := by rw [hy, div_lt_iff₀ d3]; nlinarith [pow_pos ε0 2, pow_pos ε0 3, pow_pos ε0 4]
    have b1 : birthday (1 : Surreal.{u}) < ω := by rw [birthday_one]; exact one_lt_omega0
    exact not_le.1 fun hb => h2.ne (eq_dyadic_add b1 (p.mono (by linarith) (by linarith)) hb)
  · refine not_le.1 fun hb => ?_
    have h : omega < omega ^ 2 := by nlinarith
    exact h.ne' (eq_omega (fun n => (w n).trans h) hb)

/-- `ω m ♯ ω = ω (m + 1)`, as an upper bound. -/
theorem nadd_omega_le (m : ℕ) : Ordinal.nadd ((ω : Ordinal.{u}) * m) ω ≤ ω * (m + 1 : ℕ) := by
  have step : ∀ (i j : ℕ), (ω : Ordinal.{u}) * i + j < ω * (i + 1 : ℕ) := fun i j => by
    rw [Nat.cast_succ, mul_add, mul_one]; exact add_lt_add_right (natCast_lt_omega0 j) _
  induction m using Nat.strong_induction_on with
  | h m ih =>
    refine nadd_le_iff.2 ⟨fun a ha => ?_, fun b hb => ?_⟩
    · obtain ⟨i, hi⟩ := lt_omega0.1 ((lt_mul_iff_div_lt omega0_ne_zero).1 (ha.trans (mul_lt_mul_of_pos_left (natCast_lt_omega0 m) omega0_pos)))
      obtain ⟨j, hj⟩ := lt_omega0.1 (mod_lt a omega0_ne_zero)
      have e : a = ω * i + j := by rw [← hi, ← hj]; exact (div_add_mod a ω).symm
      have him : i < m := by
        have h := (lt_mul_iff_div_lt omega0_ne_zero).1 ha
        rw [hi] at h; exact_mod_cast h
      calc Ordinal.nadd a ω ≤ Ordinal.nadd (Ordinal.nadd (ω * i) j) ω := by rw [e]; exact nadd_le_nadd_right (nadd_nat _ _).ge _
        _ = Ordinal.nadd (Ordinal.nadd (ω * i) ω) j := by rw [nadd_assoc, nadd_comm (j : Ordinal.{u}), ← nadd_assoc]
        _ ≤ Ordinal.nadd (ω * (i + 1 : ℕ)) j := nadd_le_nadd_right (ih i him) _
        _ = ω * (i + 1 : ℕ) + j := nadd_nat _ _
        _ < ω * (i + 1 + 1 : ℕ) := step _ _
        _ ≤ ω * (m + 1 : ℕ) := mul_le_mul_right (by exact_mod_cast Nat.succ_le_succ him) _
    · obtain ⟨n, rfl⟩ := lt_omega0.1 hb
      rw [nadd_nat]; exact step _ _

/-- Natural (Hessenberg) multiplication of ordinals. Mathlib moved the natural operations to
CombinatorialGames, where natural multiplication is the multiplication of `NatOrdinal`. -/
noncomputable def _root_.Ordinal.nmul (a b : Ordinal.{u}) : Ordinal.{u} :=
  NatOrdinal.val (NatOrdinal.of a * NatOrdinal.of b)

/-- Natural addition is the addition of `NatOrdinal`. -/
theorem nadd_eq_val_add (a b : Ordinal.{u}) :
    Ordinal.nadd a b = NatOrdinal.val (NatOrdinal.of a + NatOrdinal.of b) := by
  refine le_antisymm (nadd_le_iff.2 ⟨fun a' ha => ?_, fun b' hb => ?_⟩)
    (NatOrdinal.add_le_iff.2 ⟨fun a' ha => ?_, fun b' hb => ?_⟩)
  · rw [nadd_eq_val_add a' b]
    exact add_lt_add_left (show NatOrdinal.of a' < NatOrdinal.of a from ha) _
  · rw [nadd_eq_val_add a b']
    exact add_lt_add_right (show NatOrdinal.of b' < NatOrdinal.of b from hb) _
  · have e := nadd_eq_val_add (NatOrdinal.val a') b
    change a' + NatOrdinal.of b < NatOrdinal.of (Ordinal.nadd a b)
    rw [show a' + NatOrdinal.of b = NatOrdinal.of (Ordinal.nadd (NatOrdinal.val a') b) from e.symm]
    exact nadd_lt_nadd_right (show NatOrdinal.val a' < a from ha) b
  · have e := nadd_eq_val_add a (NatOrdinal.val b')
    change NatOrdinal.of a + b' < NatOrdinal.of (Ordinal.nadd a b)
    rw [show NatOrdinal.of a + b' = NatOrdinal.of (Ordinal.nadd a (NatOrdinal.val b')) from e.symm]
    exact nadd_lt_nadd_left (show NatOrdinal.val b' < b from hb) a
termination_by (a, b)

theorem nat_nmul_omega_le (m : ℕ) : Ordinal.nmul (m : Ordinal.{u}) ω ≤ ω * m := by
  induction m with
  | zero => simp [Ordinal.nmul]
  | succ m ih =>
    have e : Ordinal.nmul ((m + 1 : ℕ) : Ordinal.{u}) ω = Ordinal.nadd (Ordinal.nmul m ω) ω := by
      rw [nadd_eq_val_add]
      change NatOrdinal.val (((m + 1 : ℕ) : NatOrdinal.{u}) * NatOrdinal.of ω) =
        NatOrdinal.val ((m : NatOrdinal.{u}) * NatOrdinal.of ω + NatOrdinal.of ω)
      push_cast; rw [add_mul, one_mul]
    calc Ordinal.nmul ((m + 1 : ℕ) : Ordinal.{u}) ω = Ordinal.nadd (Ordinal.nmul m ω) ω := e
      _ ≤ _ := (nadd_le_nadd_right ih _).trans (nadd_omega_le m)

theorem nmul_omega : Ordinal.nmul (ω : Ordinal.{u}) ω = ω ^ 2 := by
  rw [pow_two]
  refine le_antisymm ?_ (NatOrdinal.omul_le_mul' _ _)
  change NatOrdinal.of ω * NatOrdinal.of ω ≤ NatOrdinal.of (ω * ω)
  refine NatOrdinal.mul_le_iff.2 fun a ha b hb => ?_
  obtain ⟨m, rfl⟩ := NatOrdinal.lt_omega0.1 ha
  obtain ⟨n, rfl⟩ := NatOrdinal.lt_omega0.1 hb
  have e : (m : NatOrdinal.{u}) * NatOrdinal.of ω + NatOrdinal.of ω * n =
      NatOrdinal.of (Ordinal.nmul ((m + n : ℕ) : Ordinal.{u}) ω) := by
    change _ = ((m + n : ℕ) : NatOrdinal.{u}) * NatOrdinal.of ω
    push_cast; ring
  rw [e]
  refine lt_of_lt_of_le ?_ NatOrdinal.le_add_right
  change Ordinal.nmul ((m + n : ℕ) : Ordinal.{u}) ω < ω * ω
  exact (nat_nmul_omega_le _).trans_lt (mul_lt_mul_of_pos_left (natCast_lt_omega0 _) omega0_pos)

/-- **`ω²` is born on day `ω²`.** -/
theorem birthday_omega_sq : birthday (omega.{u} ^ 2) = ω ^ 2 := by
  have e : toSurreal (Ordinal.nmul (ω : Ordinal.{u}) ω) = omega * omega :=
    NatOrdinal.toSurreal_mul _ _
  rw [pow_two, ← e, birthday_toSurreal, nmul_omega]

/-- **An infinite number `x` with `x² ≤ ω`**, for example the square root or the logarithm of `ω`, is born after all days `ω + n`. -/
theorem lt_birthday_of_sq_le {x : Surreal.{u}} (hx : ∀ n : ℕ, (n : Surreal.{u}) < x) (h : x ^ 2 ≤ omega)
    (n : ℕ) : ω + n < birthday x := by
  refine not_le.1 fun hb => ?_
  have h1 := omega_sub_le n hx hb
  have h2 := natCast_lt_omega.{u} (2 * n + 4)
  push_cast at h2
  have h3 : (0 : Surreal.{u}) ≤ n := Nat.cast_nonneg n
  nlinarith

/-- `4 + 2ε` is born after day `ω`. -/
theorem lt_birthday_four : ω < birthday (4 + 2 * omega.{u}⁻¹) := not_le.1 fun hb => by
  have p := posInf_inv_omega.{u}
  have b : birthday (4 : Surreal.{u}) < ω := by
    have h := birthday_natCast.{u} 4
    push_cast at h
    rw [h]; exact_mod_cast natCast_lt_omega0 4
  have h := eq_dyadic_add b (by rw [add_sub_cancel_left, two_mul]; exact p.add p) hb
  linarith [p.1]

/-- **The birthday stages of a space with a basis** indexed by `ι`: the vectors all of whose coefficients are born by day `α`. -/
def birthdayStage (ι : Type u) (α : Ordinal.{u}) : Set (ι → Surreal.{u}) := {f | ∀ i, birthday (f i) ≤ α}

/-- The stages increase, they exhaust the space, and the sum of two vectors lies in the stage of the natural sum. -/
theorem birthday_stage_items (ι : Type u) :
    Monotone (birthdayStage ι) ∧ (∀ f, ∃ α, f ∈ birthdayStage ι α) ∧ (∀ α, (0 : ι → Surreal.{u}) ∈ birthdayStage ι α) ∧
      (∀ α f, f ∈ birthdayStage ι α → -f ∈ birthdayStage ι α) ∧
      ∀ α β f g, f ∈ birthdayStage ι α → g ∈ birthdayStage ι β → f + g ∈ birthdayStage ι (Ordinal.nadd α β) := by
  refine ⟨fun α β h f hf i => (hf i).trans h, fun f => ⟨⨆ i, birthday (f i), fun i => Ordinal.le_iSup (fun i => birthday (f i)) i⟩,
    fun α i => ?_, fun α f hf i => (birthday_neg _).trans_le (hf i), fun α β f g hf hg i =>
      (birthday_add_le _ _).trans ((nadd_le_nadd_left (hg i) _).trans (nadd_le_nadd_right (hf i) _))⟩
  change birthday (0 : Surreal.{u}) ≤ α
  rw [birthday_zero]; exact zero_le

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

end QOU.AppendixSurreals
