import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.IntervalCases

/-!
# Left doublet and right singlet on `n` strands

Bean `qou-wkcd`. The left line and the right line are the eigenlines of one crossing. There are two ways to have an
`su(2)` that sees a doublet on the left line and a singlet on the right line.

**1. The `su(2)` acts on every strand.** Then a state of `n` strands has weight `±1 ± 1 … ± 1`, on both lines.
A doublet needs an odd number of strands and a singlet an even number (`doublet_strands_odd`,
`singlet_strands_even`). So a left doublet and a right singlet never have the same number of strands, and the step
between them adds an odd number (`doublet_singlet_differ`).

**2. The `su(2)` acts on the multiplicity of a line,** and commutes with the first one. On two-row shapes the
multiplicity spaces are counted by walks on `0, 1, 2, …`: the first two steps are up, up on the left line and
up, down on the right line.

* `one_sided_iff`: the left line has a multiplicity of at least two and the right line has none, exactly for `n = 4`.
* `right_corner_comm`: the reason on the right. In every ring with the four-strand Temperley–Lieb relations the
  operators of the right line commute with each other, so no `su(2)` acts there.

**3. The long-braid limit removes the doublet.** The full twist acts on a shape by `q` to twice its content sum. The
one-row shape has the largest content (`content_lt`), so it survives alone in the limit, and there both
multiplicities are at most one (`left_top`).
-/

set_option autoImplicit false

namespace QOU.Confinement.ChiralityStrandParity

open Finset

/-! ## 1. An `su(2)` on every strand -/

/-- The weight `2 T³` of a state with the strands `s i = true` (up) or `false` (down). -/
def weight {n : ℕ} (s : Fin n → Bool) : ℤ := ∑ i, if s i then 1 else -1

theorem weight_parity {n : ℕ} (s : Fin n → Bool) : Even (weight s - n) := by
  have e : weight s - n = ∑ i, (if s i then (0 : ℤ) else -2) := by
    have : (n : ℤ) = ∑ _i : Fin n, 1 := by simp
    rw [weight, this, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => by split_ifs <;> norm_num
  rw [e]
  refine even_iff_two_dvd.mpr (dvd_sum fun i _ => ?_)
  split_ifs <;> decide

/-- A doublet contains the weight `1`. -/
theorem doublet_strands_odd {n : ℕ} (s : Fin n → Bool) (h : weight s = 1) : Odd n := by
  have := weight_parity s
  rw [h, Int.even_sub] at this
  rw [← Nat.not_even_iff_odd]
  intro hn
  exact absurd (this.mpr (by exact_mod_cast hn)) (by decide)

/-- A singlet has the weight `0`. -/
theorem singlet_strands_even {n : ℕ} (s : Fin n → Bool) (h : weight s = 0) : Even n := by
  have := weight_parity s
  rw [h, zero_sub, even_neg] at this
  exact_mod_cast this

/-- **A left doublet and a right singlet differ by an odd number of strands.** -/
theorem doublet_singlet_differ {n m : ℕ} (s : Fin n → Bool) (t : Fin m → Bool) (hs : weight s = 1)
    (ht : weight t = 0) : Odd (n + m) :=
  (doublet_strands_odd s hs).add_even (singlet_strands_even t ht)

/-! ## 2. An `su(2)` on the multiplicities -/

/-- The number of walks with `j` steps `±1` on `0, 1, 2, …`, from `s` to `m`. -/
def walks (s : ℕ) : ℕ → ℕ → ℕ
  | 0, m => if m = s then 1 else 0
  | j + 1, 0 => walks s j 1
  | j + 1, m + 1 => walks s j m + walks s j (m + 2)

/-- The multiplicity of the left line of the first crossing, on `n` strands, in the two-row shape with row difference `m`. -/
def leftMult (n m : ℕ) : ℕ := walks 2 (n - 2) m

/-- The multiplicity of the right line. -/
def rightMult (n m : ℕ) : ℕ := walks 0 (n - 2) m

/-- The two lines make up the whole shape. -/
theorem left_add_right (j m : ℕ) : leftMult (j + 2) m + rightMult (j + 2) m = walks 0 (j + 2) m := by
  simp only [leftMult, rightMult, Nat.add_sub_cancel]
  induction j generalizing m with
  | zero =>
    rcases m with _ | _ | _ | m <;> simp [walks]
  | succ j ih =>
    cases m with
    | zero => exact ih 1
    | succ m =>
      have a := ih m
      have b := ih (m + 2)
      change _ = walks 0 (j + 2) m + walks 0 (j + 2) (m + 2)
      simp only [walks] at *
      omega

theorem two_le_step (s j m : ℕ) (h : 2 ≤ walks s j m) : 2 ≤ walks s (j + 1) (m + 1) := by
  rw [walks]
  omega

theorem two_le_from (s i m : ℕ) (h : 2 ≤ walks s i m) (k : ℕ) : 2 ≤ walks s (i + k) (m + k) := by
  induction k with
  | zero => exact h
  | succ k ih => exact two_le_step s _ _ ih

theorem walks_zero_of_lt (s j m : ℕ) (h : s + j < m) : walks s j m = 0 := by
  induction j generalizing m with
  | zero => rw [walks, if_neg (by omega)]
  | succ j ih =>
    cases m with
    | zero => omega
    | succ m => rw [walks, ih m (by omega), ih (m + 2) (by omega)]

/-- **The one-row shape:** the left line has multiplicity one. -/
theorem walks_top (s j : ℕ) : walks s j (s + j) = 1 := by
  induction j with
  | zero => simp [walks]
  | succ j ih => rw [← Nat.add_assoc, walks, ih, walks_zero_of_lt s j _ (by omega)]

theorem left_top (n : ℕ) (h : 2 ≤ n) : leftMult n n = 1 ∧ rightMult n n = 0 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h
  constructor
  · rw [leftMult, Nat.add_sub_cancel_left]
    exact walks_top 2 j
  · exact walks_zero_of_lt _ _ _ (by omega)

/-- **A doublet on the left line only: exactly on four strands.** -/
theorem one_sided_iff (n : ℕ) (h : 2 ≤ n) :
    ((∃ m, 2 ≤ leftMult n m) ∧ ∀ m, rightMult n m ≤ 1) ↔ n = 4 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h
  simp only [leftMult, rightMult, Nat.add_sub_cancel_left]
  constructor
  · rintro ⟨⟨m, hm⟩, hr⟩
    have h3 : j < 3 := by
      by_contra hj
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_lt hj)
      have := two_le_from 0 3 1 (by decide) k
      exact absurd (hr (1 + k)) (by omega)
    interval_cases j
    · simp only [walks] at hm
      split_ifs at hm <;> omega
    · rcases m with _ | m
      · simp [walks] at hm
      · simp only [walks] at hm
        split_ifs at hm <;> omega
    · rfl
  · intro e
    obtain rfl : j = 2 := by omega
    refine ⟨⟨2, by decide⟩, fun m => ?_⟩
    rcases m with _ | _ | _ | m <;> simp [walks]

/-- The two multiplicity spaces on four strands: the left line has `1, 2, 1` in the shapes `(4), (3,1), (2,2)`, the
right line `0, 1, 1`. -/
theorem four_strands : (leftMult 4 4, leftMult 4 2, leftMult 4 0) = (1, 2, 1) ∧
    (rightMult 4 4, rightMult 4 2, rightMult 4 0) = (0, 1, 1) := by decide

/-! ## The right line of four strands has commuting operators -/

section TemperleyLieb

variable {T : Type*} [Ring T] {δ e f g : T}

/-- The words that start with `e`: five of them span. -/
def span (e f g : T) (x : T) : Prop :=
  ∃ a ∈ Subring.center T, ∃ b ∈ Subring.center T, ∃ c ∈ Subring.center T, ∃ d ∈ Subring.center T,
    ∃ k ∈ Subring.center T, x = a * e + b * (e * f) + c * (e * g) + d * (e * f * g) + k * (e * g * f)

theorem span_mul (hδ : δ ∈ Subring.center T) (ee : e * e = δ * e) (ff : f * f = δ * f) (gg : g * g = δ * g)
    (efe : e * f * e = e) (fgf : f * g * f = f) (gfg : g * f * g = g) (eg : e * g = g * e) {x : T}
    (hx : x ∈ Subring.closure ({e, f, g} ∪ Subring.center T : Set T)) :
    ∀ v, span e f g v → span e f g (v * x) := by
  have fef' : ∀ y : T, y * f * f = δ * (y * f) := fun y => by
    rw [mul_assoc, ff, ← mul_assoc, Subring.mem_center_iff.mp hδ y, mul_assoc]
  have zgg : ∀ y : T, y * g * g = δ * (y * g) := fun y => by
    rw [mul_assoc, gg, ← mul_assoc, Subring.mem_center_iff.mp hδ y, mul_assoc]
  induction hx using Subring.closure_induction with
  | mem x hx =>
    rintro v ⟨a, ha, b, hb, c, hc, d, hd, k, hk, rfl⟩
    rcases hx with hx | hx
    · have z := (Subring.center T).zero_mem
      rcases hx with rfl | rfl | rfl
      · refine ⟨a * δ + b, add_mem (mul_mem ha hδ) hb, 0, z, c * δ + d + k,
          add_mem (add_mem (mul_mem hc hδ) hd) hk, 0, z, 0, z, ?_⟩
        have h1 : x * g * x = δ * (x * g) := by rw [mul_assoc, ← eg, ← mul_assoc, ee, mul_assoc]
        have h2 : x * f * g * x = x * g := by rw [mul_assoc (x * f), ← eg, ← mul_assoc, efe]
        have h3 : x * g * f * x = x * g := by rw [eg, mul_assoc g, mul_assoc g, efe]
        simp only [add_mul, mul_assoc a, mul_assoc b, mul_assoc c, mul_assoc d, mul_assoc k, ee, efe, h1, h2, h3,
          zero_mul]
        abel
      · refine ⟨0, z, a + b * δ + d, add_mem (add_mem ha (mul_mem hb hδ)) hd, 0, z, 0, z, c + k * δ,
          add_mem hc (mul_mem hk hδ), ?_⟩
        have h2 : e * x * g * x = e * x := by rw [mul_assoc e, mul_assoc e, fgf]
        simp only [add_mul, mul_assoc a, mul_assoc b, mul_assoc c, mul_assoc d, mul_assoc k, fef', h2, zero_mul]
        abel
      · refine ⟨0, z, 0, z, a + c * δ + k, add_mem (add_mem ha (mul_mem hc hδ)) hk, b + d * δ,
          add_mem hb (mul_mem hd hδ), 0, z, ?_⟩
        have h2 : e * x * f * x = e * x := by rw [mul_assoc e, mul_assoc e, gfg]
        simp only [add_mul, mul_assoc a, mul_assoc b, mul_assoc c, mul_assoc d, mul_assoc k, zgg, h2, zero_mul]
        abel
    · refine ⟨x * a, mul_mem hx ha, x * b, mul_mem hx hb, x * c, mul_mem hx hc, x * d, mul_mem hx hd, x * k,
        mul_mem hx hk, ?_⟩
      rw [Subring.mem_center_iff.mp hx]
      simp only [mul_add, mul_assoc]
  | zero =>
    intro v _
    have z := (Subring.center T).zero_mem
    exact ⟨0, z, 0, z, 0, z, 0, z, 0, z, by simp⟩
  | one => intro v hv; rwa [mul_one]
  | add x y _ _ hx hy =>
    intro v hv
    obtain ⟨a, ha, b, hb, c, hc, d, hd, k, hk, h⟩ := hx v hv
    obtain ⟨a', ha', b', hb', c', hc', d', hd', k', hk', h'⟩ := hy v hv
    refine ⟨a + a', add_mem ha ha', b + b', add_mem hb hb', c + c', add_mem hc hc', d + d', add_mem hd hd',
      k + k', add_mem hk hk', ?_⟩
    rw [mul_add, h, h']
    noncomm_ring
  | neg x _ hx =>
    intro v hv
    obtain ⟨a, ha, b, hb, c, hc, d, hd, k, hk, h⟩ := hx v hv
    refine ⟨-a, neg_mem ha, -b, neg_mem hb, -c, neg_mem hc, -d, neg_mem hd, -k, neg_mem hk, ?_⟩
    rw [mul_neg, h]
    noncomm_ring
  | mul x y _ _ hx hy => intro v hv; rw [← mul_assoc]; exact hy _ (hx v hv)

/-- An operator of the right line is `(a + b g) e`. -/
theorem corner_form (hδ : δ ∈ Subring.center T) (ee : e * e = δ * e) (ff : f * f = δ * f) (gg : g * g = δ * g)
    (efe : e * f * e = e) (fgf : f * g * f = f) (gfg : g * f * g = g) (eg : e * g = g * e) {x : T}
    (hx : x ∈ Subring.closure ({e, f, g} ∪ Subring.center T : Set T)) :
    ∃ a ∈ Subring.center T, ∃ b ∈ Subring.center T, e * x * e = a * e + b * (e * g) := by
  have z := (Subring.center T).zero_mem
  obtain ⟨a, ha, b, hb, c, hc, d, hd, k, hk, h⟩ := span_mul hδ ee ff gg efe fgf gfg eg hx e
    ⟨1, one_mem _, 0, z, 0, z, 0, z, 0, z, by simp⟩
  refine ⟨a * δ + b, add_mem (mul_mem ha hδ) hb, c * δ + d + k, add_mem (add_mem (mul_mem hc hδ) hd) hk, ?_⟩
  have h1 : e * g * e = δ * (e * g) := by rw [mul_assoc, ← eg, ← mul_assoc, ee, mul_assoc]
  have h2 : e * f * g * e = e * g := by rw [mul_assoc (e * f), ← eg, ← mul_assoc, efe]
  have h3 : e * g * f * e = e * g := by rw [eg, mul_assoc g, mul_assoc g, efe]
  rw [h]
  simp only [add_mul, mul_assoc a, mul_assoc b, mul_assoc c, mul_assoc d, mul_assoc k, ee, efe, h1, h2, h3]
  abel

/-- **On four strands the operators of the right line commute.** Here `e` is the cup–cap on the first two strands,
which is a multiple of the projection on the right line. -/
theorem right_corner_comm (hδ : δ ∈ Subring.center T) (ee : e * e = δ * e) (ff : f * f = δ * f)
    (gg : g * g = δ * g) (efe : e * f * e = e) (fgf : f * g * f = f) (gfg : g * f * g = g) (eg : e * g = g * e)
    {x y : T} (hx : x ∈ Subring.closure ({e, f, g} ∪ Subring.center T : Set T))
    (hy : y ∈ Subring.closure ({e, f, g} ∪ Subring.center T : Set T)) :
    (e * x * e) * (e * y * e) = (e * y * e) * (e * x * e) := by
  obtain ⟨a, ha, b, hb, h⟩ := corner_form hδ ee ff gg efe fgf gfg eg hx
  obtain ⟨c, hc, d, hd, h'⟩ := corner_form hδ ee ff gg efe fgf gfg eg hy
  have cen : ∀ z ∈ Subring.center T, ∀ y, Commute z y := fun z hz y => (Subring.mem_center_iff.mp hz y).symm
  have m : Commute e (e * g) := by
    change e * (e * g) = e * g * e
    rw [mul_assoc e g e, ← eg]
  rw [h, h']
  exact (Commute.add_left
    (Commute.add_right ((cen a ha _).mul_left ((cen c hc _).symm.mul_right (Commute.refl e)))
      ((cen a ha _).mul_left ((cen d hd _).symm.mul_right m)))
    (Commute.add_right ((cen b hb _).mul_left ((cen c hc _).symm.mul_right m.symm))
      ((cen b hb _).mul_left ((cen d hd _).symm.mul_right (Commute.refl _)))))

end TemperleyLieb

/-! ## 3. The long-braid limit -/

/-- Twice the content sum of the shape with rows `a ≥ b`. The full twist acts by `q` to this power. -/
def content (a b : ℤ) : ℤ := a * (a - 1) + b * (b - 3)

/-- **The one-row shape wins.** -/
theorem content_lt (a b : ℤ) (hb : 1 ≤ b) (ha : b ≤ a) : content a b < content (a + b) 0 := by
  unfold content
  nlinarith [mul_pos (show 0 < b by omega) (show 0 < a + 1 by omega)]

#print axioms doublet_singlet_differ
#print axioms one_sided_iff
#print axioms right_corner_comm
#print axioms content_lt
end QOU.Confinement.ChiralityStrandParity
