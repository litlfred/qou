import MathlibExt.BoxIsotopy
import MathlibExt.ReversibleTapeMachine
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# The rectangles of a reversible local machine

Intervals of numbers with given first digits, the rectangles `src`, `tgt` of the rules of a machine, their
areas, and their disjointness. The map between them is realised by Hamiltonian flows in
`QOU/Transcendental/MathlibExt/ReebFlow/TapeBlocks/`.
-/

set_option autoImplicit false

open Set

noncomputable section

namespace MathlibExt.TapeBlocks

open MathlibExt.BoxIsotopy MathlibExt.ReversibleTape

/-! ### Numbers with digits in a sequence -/

section digits

variable {A : Type*} (d : A → ℕ) (m : ℕ)

variable {d m} (hd : ∀ a, d a < m)
include hd

theorem one_le (a : A) : (1 : ℝ) ≤ m := by exact_mod_cast (Nat.zero_le _).trans_lt (hd a)

theorem digit_le (a : A) : (d a : ℝ) + 1 ≤ m := by exact_mod_cast hd a

theorem term_le (a : A) (i : ℕ) :
    2 * (d a : ℝ) / (2 * m : ℝ) ^ (i + 1) ≤ (2 * m - 1 : ℝ) / (2 * m : ℝ) ^ (i + 1) := by
  have h0 := one_le hd a
  have h1 := digit_le hd a
  apply div_le_div_of_nonneg_right _ (by positivity); linarith

omit hd in
/-- The first digit and the rest are determined by the number. -/
theorem digit_sep (hm : (1 : ℝ) ≤ m) {k k' : ℕ} {t t' : ℝ} (ht : t ∈ Icc (0 : ℝ) 1)
    (ht' : t' ∈ Icc (0 : ℝ) 1) (h : (2 * k + t) / (2 * m) = (2 * k' + t') / (2 * m)) : k = k' ∧ t = t' := by
  have h1 : 2 * (k : ℝ) + t = 2 * k' + t' := by
    have : (2 * m : ℝ) ≠ 0 := by positivity
    linarith [(div_left_inj' this).1 h]
  have h2 : k = k' := by
    rcases lt_trichotomy k k' with h2 | h2 | h2
    · have : (k : ℝ) + 1 ≤ k' := by exact_mod_cast h2
      linarith [ht.2, ht'.1]
    · exact h2
    · have : (k' : ℝ) + 1 ≤ k := by exact_mod_cast h2
      linarith [ht'.2, ht.1]
  subst h2
  exact ⟨rfl, by linarith⟩

omit hd in
variable (d m) in
/-- The lower end of the interval of the numbers with the given first digits. -/
def lo : Option A × Option A → ℝ
  | (some a, none) => 2 * d a / (2 * m)
  | (some a, some b) => (2 * d a + 2 * d b / (2 * m)) / (2 * m)
  | (none, _) => 0

omit hd in
variable (m) in
/-- The length of the interval of the numbers with the given first digits. -/
def len : Option A × Option A → ℝ
  | (some _, none) => 1 / (2 * m)
  | (some _, some _) => 1 / (2 * m) / (2 * m)
  | (none, _) => 1

omit hd in
theorem len_pos (hm : (1 : ℝ) ≤ m) (u : Option A × Option A) : 0 < len m u := by
  rcases u with ⟨_ | a, _ | b⟩ <;> simp only [len] <;> positivity

/-- A number in the interval has the given digits. -/
theorem mem_interval {u : Option A × Option A} {x : ℝ} (hx : x ∈ Icc (lo d m u) (lo d m u + len m u)) :
    x ∈ Icc (0 : ℝ) 1 ∧ ∀ a, u.1 = some a → ∃ t ∈ Icc (0 : ℝ) 1, x = (2 * d a + t) / (2 * m) ∧
      ∀ b, u.2 = some b → ∃ t' ∈ Icc (0 : ℝ) 1, t = (2 * d b + t') / (2 * m) := by
  have unit : ∀ (a : A) (t : ℝ), t ∈ Icc (0 : ℝ) 1 → (2 * d a + t) / (2 * m) ∈ Icc (0 : ℝ) 1 := by
    intro a t ht
    have h0 := one_le hd a
    have h1 := digit_le hd a
    refine ⟨div_nonneg (by linarith [ht.1, (Nat.cast_nonneg (d a) : (0 : ℝ) ≤ _)]) (by positivity), ?_⟩
    rw [div_le_one (by positivity)]; linarith [ht.2]
  rcases u with ⟨_ | a, u⟩
  · refine ⟨by simpa [lo, len] using hx, by simp⟩
  · have h0 : (0 : ℝ) < 2 * m := by linarith [one_le hd a]
    rcases u with _ | b
    · simp only [lo, len, ← add_div, mem_Icc] at hx
      rw [div_le_iff₀ h0, le_div_iff₀ h0] at hx
      have ht : x * (2 * m) - 2 * d a ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hx.1], by linarith [hx.2]⟩
      have e : x = (2 * d a + (x * (2 * m) - 2 * d a)) / (2 * m) := by rw [eq_div_iff h0.ne']; ring
      refine ⟨by rw [e]; exact unit a _ ht, fun a' ha' => ?_⟩
      obtain rfl : a = a' := by simpa using ha'
      exact ⟨_, ht, e, by simp⟩
    · simp only [lo, len, ← add_div, add_assoc, mem_Icc] at hx
      rw [div_le_iff₀ h0, le_div_iff₀ h0] at hx
      set t := x * (2 * m) - 2 * d a with htd
      have h1 : 2 * d b / (2 * m) ≤ t := by linarith [hx.1]
      have h2 : t ≤ (2 * d b + 1) / (2 * m) := by linarith [hx.2]
      rw [div_le_iff₀ h0] at h1
      rw [le_div_iff₀ h0] at h2
      have ht' : t * (2 * m) - 2 * d b ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
      have e' : t = (2 * d b + (t * (2 * m) - 2 * d b)) / (2 * m) := by rw [eq_div_iff h0.ne']; ring
      have ht : t ∈ Icc (0 : ℝ) 1 := by rw [e']; exact unit b _ ht'
      have e : x = (2 * d a + t) / (2 * m) := by rw [eq_div_iff h0.ne', htd]; ring
      refine ⟨by rw [e]; exact unit a _ ht, fun a' ha' => ?_⟩
      obtain rfl : a = a' := by simpa using ha'
      refine ⟨t, ht, e, fun b' hb' => ?_⟩
      obtain rfl : b = b' := by simpa using hb'
      exact ⟨_, ht', e'⟩

/-- Clashing digits give disjoint intervals. -/
theorem not_clash (hinj : Function.Injective d) {u v : Option A × Option A} {x : ℝ}
    (hu : u.1 = none → u.2 = none) (hv : v.1 = none → v.2 = none)
    (hx : x ∈ Icc (lo d m u) (lo d m u + len m u)) (hx' : x ∈ Icc (lo d m v) (lo d m v + len m v)) :
    ¬ Clash u.1 v.1 ∧ ¬ Clash u.2 v.2 := by
  have h1 := (mem_interval hd hx).2
  have h2 := (mem_interval hd hx').2
  constructor
  · rintro ⟨a, b, ha, hb, hab⟩
    obtain ⟨t, ht, e, -⟩ := h1 a ha
    obtain ⟨t', ht', e', -⟩ := h2 b hb
    exact hab (hinj (digit_sep (one_le hd a) ht ht' (e.symm.trans e')).1)
  · rintro ⟨a, b, ha, hb, hab⟩
    obtain ⟨a₁, ha₁⟩ := Option.ne_none_iff_exists'.1 fun h => by simp [hu h] at ha
    obtain ⟨b₁, hb₁⟩ := Option.ne_none_iff_exists'.1 fun h => by simp [hv h] at hb
    obtain ⟨t, ht, e, h3⟩ := h1 a₁ ha₁
    obtain ⟨t', ht', e', h4⟩ := h2 b₁ hb₁
    obtain ⟨s, hs, e₁⟩ := h3 a ha
    obtain ⟨s', hs', e₁'⟩ := h4 b hb
    have := (digit_sep (one_le hd a) ht ht' (e.symm.trans e')).2
    exact hab (hinj (digit_sep (one_le hd a) hs hs' (e₁.symm.trans (this.trans e₁'))).1)

end digits

/-! ### The rectangles of the rules -/

section rules

variable {C A : Type*} (κ : C → ℕ) (d : A → ℕ) (m : ℕ)

/-- The rectangle of the configurations with a given control symbol and given digits next to the head:
`v.1` to the left, `v.2` to the right. -/
def box (c : C) (v : (Option A × Option A) × (Option A × Option A)) : Box :=
  ⟨3 * κ c + lo d m v.2, lo d m v.1, len m v.2, len m v.1⟩

/-- The rectangle where a rule applies. -/
def src (c : C) (l s : A) : Box := box κ d m c ((some l, none), (some s, none))

/-- The image of the rectangle where a rule applies. -/
def tgt (l : A) (y : C × A × Move) : Box := box κ d m y.1 (after l y)

variable {κ d m} (hκ : Function.Injective κ) (hdi : Function.Injective d) (hd : ∀ a, d a < m)

include hκ hdi hd in
/-- Two rectangles that meet have the same control symbol and no clashing digits. -/
theorem box_meet {c c' : C} {v v' : (Option A × Option A) × (Option A × Option A)}
    (h1 : v.1.1 = none → v.1.2 = none) (h2 : v.2.1 = none → v.2.2 = none)
    (h1' : v'.1.1 = none → v'.1.2 = none) (h2' : v'.2.1 = none → v'.2.2 = none) {p : ℝ × ℝ}
    (hp : p ∈ (box κ d m c v).set) (hp' : p ∈ (box κ d m c' v').set) :
    c = c' ∧ ¬ Clash v.1.1 v'.1.1 ∧ ¬ Clash v.1.2 v'.1.2 ∧ ¬ Clash v.2.1 v'.2.1 ∧
      ¬ Clash v.2.2 v'.2.2 := by
  simp only [box, Box.set, mem_prod] at hp hp'
  have hx : p.1 - 3 * κ c ∈ Icc (lo d m v.2) (lo d m v.2 + len m v.2) :=
    ⟨by linarith [hp.1.1], by linarith [hp.1.2]⟩
  have hx' : p.1 - 3 * κ c' ∈ Icc (lo d m v'.2) (lo d m v'.2 + len m v'.2) :=
    ⟨by linarith [hp'.1.1], by linarith [hp'.1.2]⟩
  have hc : c = c' := by
    have k1 := (mem_interval hd hx).1
    have k2 := (mem_interval hd hx').1
    apply hκ
    rcases lt_trichotomy (κ c) (κ c') with h | h | h
    · have : (κ c : ℝ) + 1 ≤ κ c' := by exact_mod_cast h
      linarith [k1.1, k1.2, k2.1, k2.2]
    · exact h
    · have : (κ c' : ℝ) + 1 ≤ κ c := by exact_mod_cast h
      linarith [k1.1, k1.2, k2.1, k2.2]
  subst hc
  exact ⟨rfl, (not_clash hd hdi h1 h1' hp.2 hp'.2).1, (not_clash hd hdi h1 h1' hp.2 hp'.2).2,
    (not_clash hd hdi h2 h2' hx hx').1, (not_clash hd hdi h2 h2' hx hx').2⟩

theorem box_pos (hm : (1 : ℝ) ≤ m) (c : C) (v : (Option A × Option A) × (Option A × Option A)) :
    0 < (box κ d m c v).w ∧ 0 < (box κ d m c v).h := ⟨len_pos hm _, len_pos hm _⟩

theorem after_none (l : A) (y : C × A × Move) :
    ((after l y).1.1 = none → (after l y).1.2 = none) ∧
      ((after l y).2.1 = none → (after l y).2.2 = none) := by
  rcases y with ⟨c, a, _ | _ | _⟩ <;> simp [after]

theorem area_eq (c : C) (l s : A) (y : C × A × Move) :
    (src κ d m c l s).w * (src κ d m c l s).h = (tgt κ d m l y).w * (tgt κ d m l y).h := by
  rcases y with ⟨c, a, _ | _ | _⟩ <;> simp only [src, tgt, box, after, len] <;> ring

end rules

end MathlibExt.TapeBlocks
