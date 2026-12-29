import QOU.MassTheory.TotalSpinShellNoGo
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.CasesM
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# One deformation, whole double braidings: exactly two and three give the magic ladder

The `u_q(3)` oscillator supplies both the shell energy `[N] q^(N+1)` and the orbital term.  To first
order in the deformation `t` they are `N + t (N (N + 1) - l (l + 1))`.  Add `k` double braidings of
the orbital strand with the spin strand, in the same unit: `- k t (2 l·s)`.  With `ω` the shell
spacing this is `oneDeformation ω t k`; the only free data are the integer `k` and `t / ω`.

* `magicGaps_iff`: for `t > 0` and integer `k`, the magic ladder of `TotalSpinShellNoGo` holds
  exactly when `k = 2` and `1/36 < t/ω < 1/28`, or `k = 3` and `1/44 < t/ω < 1/36`.
* `oscShell_step`, `oscShell_closed`, `spacing_grows_iff`: the exact shell energy has spacing
  `q^(2N+2)`, so for `q > 0` the spacing grows if and only if `q > 1`.

That a level has this energy is a reading, not a theorem of this file, and nothing here fixes `t`.
-/

namespace QOU.MassTheory.OneDeformationShellLadder

open QOU.MassTheory.TotalSpinShellNoGo

section Oscillator

variable {R : Type*} [CommRing R]

/-- The shell energy `[N] q^(N+1)` of the `u_q(3)` oscillator, written without division. -/
def oscShell (q : R) (N : ℕ) : R := ∑ i ∈ Finset.range N, q ^ (2 * i + 2)

theorem oscShell_step (q : R) (N : ℕ) : oscShell q (N + 1) - oscShell q N = q ^ (2 * N + 2) := by
  simp [oscShell, Finset.sum_range_succ]

/-- `(q - q⁻¹) · oscShell q N = (q^N - q^(-N)) q^(N+1)`. -/
theorem oscShell_closed (q qi : R) (hq : q * qi = 1) (N : ℕ) :
    (q - qi) * oscShell q N = (q ^ N - qi ^ N) * q ^ (N + 1) := by
  have h : qi ^ N * q ^ N = 1 := by rw [← mul_pow, mul_comm, hq, one_pow]
  have key : (q - qi) * oscShell q N = q ^ (2 * N + 1) - q := by
    clear h
    induction N with
    | zero => simp [oscShell]
    | succ n ih =>
      have hs := oscShell_step q n
      have e : oscShell q (n + 1) = oscShell q n + q ^ (2 * n + 2) := by
        linear_combination hs
      rw [e, mul_add, ih]
      ring_nf
      linear_combination (-(q * q ^ (n * 2))) * hq
  rw [key]
  ring_nf
  linear_combination q * h

/-- For `q > 0` the spacing of consecutive shells grows exactly when `q > 1`. -/
theorem spacing_grows_iff [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq : 0 < q) (N : ℕ) :
    oscShell q (N + 1) - oscShell q N < oscShell q (N + 2) - oscShell q (N + 1) ↔ 1 < q := by
  rw [oscShell_step, oscShell_step q (N + 1)]
  constructor
  · intro h
    by_contra hn
    exact absurd h (not_lt.2 (pow_le_pow_of_le_one hq.le (not_lt.1 hn) (by omega)))
  · intro h
    exact pow_lt_pow_right₀ h (by omega)

end Oscillator

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `ω N + t (N (N + 1) - l (l + 1)) - k t (2 l·s)`. -/
def oneDeformation (ω t : R) (k : ℤ) : Level → R :=
  nilsson (fun N => ω * N + t * (N * (N + 1))) (k * t) t

/-- The coefficient of `t` in `oneDeformation`; the coefficient of `ω` is the shell number. -/
def slope (k : ℤ) (u : Level) : ℤ :=
  u.1 * (u.1 + 1) - u.2.1 * (u.2.1 + 1) - k * twoLS u.2.1 u.2.2

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem oneDeformation_eq (ω t : R) (k : ℤ) (u : Level) :
    oneDeformation ω t k u = ((u.1 : ℤ) : R) * ω + (slope k u : R) * t := by
  simp only [oneDeformation, nilsson, slope]; push_cast; ring

/-- A finite check on integers: `pos a b` and `nn a b` stand for `0 < a ω + b t` and
`0 ≤ a ω + b t`, and the gap size is `A ω + B t`. -/
def Cert (pos nn : ℤ → ℤ → Bool) (k A B : ℤ) : Prop :=
  pos A B = true ∧
  (∀ j < 7, ∀ u ∈ group j, ∀ v ∈ group (j + 1),
    nn (v.1 - u.1 - A) (slope k v - slope k u - B) = true) ∧
  (∀ j < 7, ∀ u ∈ group j,
    (∀ v ∈ group j, nn (u.1 - v.1) (slope k u - slope k v) = true) ∨
    ∃ v ∈ group j, pos (v.1 - u.1) (slope k v - slope k u) = true ∧
      pos (A - (v.1 - u.1)) (B - (slope k v - slope k u)) = true)

instance (pos nn : ℤ → ℤ → Bool) (k A B : ℤ) : Decidable (Cert pos nn k A B) := by
  unfold Cert; infer_instance

theorem Cert.magicGaps {pos nn : ℤ → ℤ → Bool} {k A B : ℤ} (h : Cert pos nn k A B) (ω t : R)
    (hp : ∀ a b, pos a b = true → 0 < (a : R) * ω + b * t)
    (hn : ∀ a b, nn a b = true → 0 ≤ (a : R) * ω + b * t) :
    MagicGaps (oneDeformation ω t k) ((A : R) * ω + B * t) := by
  obtain ⟨h0, h1, h2⟩ := h
  refine ⟨hp _ _ h0, fun j hj u hu v hv => ?_, fun j hj u hu => ?_⟩
  · have := hn _ _ (h1 j hj u hu v hv)
    push_cast at this
    rw [oneDeformation_eq, oneDeformation_eq]; push_cast; linarith
  · rcases h2 j hj u hu with h | ⟨v, hv, a, b⟩
    · refine Or.inl fun v hv => ?_
      have := hn _ _ (h v hv)
      push_cast at this
      rw [oneDeformation_eq, oneDeformation_eq]; push_cast; linarith
    · refine Or.inr ⟨v, hv, ?_, ?_⟩
      · have := hp _ _ a
        push_cast at this
        rw [oneDeformation_eq, oneDeformation_eq]; push_cast; linarith
      · have := hp _ _ b
        push_cast at this
        rw [oneDeformation_eq, oneDeformation_eq]; push_cast; linarith

/-- On `p t < ω < r t` a form is positive if it is nonnegative at both ends and not zero at both. -/
def ivPos (p r a b : ℤ) : Bool :=
  decide (0 ≤ a * p + b ∧ 0 ≤ a * r + b ∧ (0 < a * p + b ∨ 0 < a * r + b))

/-- On `p t < ω < r t` a form is nonnegative if it is so at both ends. -/
def ivNN (p r a b : ℤ) : Bool := decide (0 ≤ a * p + b ∧ 0 ≤ a * r + b)

theorem magicGaps_interval {k A B : ℤ} (p r : ℤ) (h : Cert (ivPos p r) (ivNN p r) k A B)
    (ω t : R) (ht : 0 < t) (h1 : p * t < ω) (h2 : ω < r * t) :
    MagicGaps (oneDeformation ω t k) ((A : R) * ω + B * t) := by
  have hx : 0 < ω - p * t := sub_pos.2 h1
  have hy : 0 < r * t - ω := sub_pos.2 h2
  have hrp : (0 : R) < r - p := by
    refine pos_of_mul_pos_left (b := t) ?_ ht.le
    linarith
  have e : ∀ a b : ℤ, ((r : R) - p) * ((a : R) * ω + b * t) =
      ((a * r + b : ℤ) : R) * (ω - p * t) + ((a * p + b : ℤ) : R) * (r * t - ω) := by
    intro a b; push_cast; ring
  refine h.magicGaps ω t (fun a b hab => ?_) (fun a b hab => ?_)
  · simp only [ivPos, decide_eq_true_eq] at hab
    obtain ⟨ha, hb, hc⟩ := hab
    have ha' : (0 : R) ≤ ((a * p + b : ℤ) : R) := by exact_mod_cast ha
    have hb' : (0 : R) ≤ ((a * r + b : ℤ) : R) := by exact_mod_cast hb
    refine pos_of_mul_pos_right (a := (r : R) - p) ?_ hrp.le
    rw [e]
    rcases hc with hc | hc
    · have hc' : (0 : R) < ((a * p + b : ℤ) : R) := by exact_mod_cast hc
      exact add_pos_of_nonneg_of_pos (mul_nonneg hb' hx.le) (mul_pos hc' hy)
    · have hc' : (0 : R) < ((a * r + b : ℤ) : R) := by exact_mod_cast hc
      exact add_pos_of_pos_of_nonneg (mul_pos hc' hx) (mul_nonneg ha' hy.le)
  · simp only [ivNN, decide_eq_true_eq] at hab
    have ha' : (0 : R) ≤ ((a * p + b : ℤ) : R) := by exact_mod_cast hab.1
    have hb' : (0 : R) ≤ ((a * r + b : ℤ) : R) := by exact_mod_cast hab.2
    refine nonneg_of_mul_nonneg_right (a := (r : R) - p) ?_ hrp
    rw [e]
    exact add_nonneg (mul_nonneg hb' hx.le) (mul_nonneg ha' hy.le)

/-- At the single point `ω = p t` a form is an integer multiple of `t`. -/
theorem magicGaps_point {k A B : ℤ} (p : ℤ)
    (h : Cert (fun a b => decide (0 < a * p + b)) (fun a b => decide (0 ≤ a * p + b)) k A B)
    (ω t : R) (ht : 0 < t) (h1 : ω = p * t) :
    MagicGaps (oneDeformation ω t k) ((A : R) * ω + B * t) := by
  subst h1
  have e : ∀ a b : ℤ, (a : R) * (p * t) + b * t = ((a * p + b : ℤ) : R) * t := by
    intro a b; push_cast; ring
  refine h.magicGaps _ t (fun a b hab => ?_) (fun a b hab => ?_)
  · rw [e]; exact mul_pos (by exact_mod_cast of_decide_eq_true hab) ht
  · rw [e]; exact mul_nonneg (by exact_mod_cast of_decide_eq_true hab) ht.le

/-- Two double braidings: the whole interval `1/36 < t/ω < 1/28` works. -/
theorem magicGaps_two (ω t : R) (ht : 0 < t) (h1 : 28 * t < ω) (h2 : ω < 36 * t) :
    ∃ m, MagicGaps (oneDeformation ω t 2) m := by
  rcases lt_trichotomy ω (30 * t) with a | a | a
  · exact ⟨_, magicGaps_interval (A := 1) (B := -18) 28 30 (by decide) ω t ht
      (by push_cast; exact h1) (by push_cast; exact a)⟩
  · exact ⟨_, magicGaps_point (A := 1) (B := -18) 30 (by decide) ω t ht (by push_cast; exact a)⟩
  rcases lt_trichotomy ω (32 * t) with b | b | b
  · exact ⟨_, magicGaps_interval (A := 1) (B := -18) 30 32 (by decide) ω t ht
      (by push_cast; exact a) (by push_cast; exact b)⟩
  · exact ⟨_, magicGaps_point (A := 1) (B := -18) 32 (by decide) ω t ht (by push_cast; exact b)⟩
  · exact ⟨_, magicGaps_interval (A := 0) (B := 14) 32 36 (by decide) ω t ht
      (by push_cast; exact b) (by push_cast; exact h2)⟩

/-- Three double braidings: the whole interval `1/44 < t/ω < 1/36` works. -/
theorem magicGaps_three (ω t : R) (ht : 0 < t) (h1 : 36 * t < ω) (h2 : ω < 44 * t) :
    ∃ m, MagicGaps (oneDeformation ω t 3) m := by
  rcases lt_trichotomy ω (38 * t) with a | a | a
  · exact ⟨_, magicGaps_interval (A := 1) (B := -24) 36 38 (by decide) ω t ht
      (by push_cast; exact h1) (by push_cast; exact a)⟩
  · exact ⟨_, magicGaps_point (A := 1) (B := -24) 38 (by decide) ω t ht (by push_cast; exact a)⟩
  rcases lt_trichotomy ω (40 * t) with b | b | b
  · exact ⟨_, magicGaps_interval (A := 1) (B := -24) 38 40 (by decide) ω t ht
      (by push_cast; exact a) (by push_cast; exact b)⟩
  · exact ⟨_, magicGaps_point (A := 1) (B := -24) 40 (by decide) ω t ht (by push_cast; exact b)⟩
  · exact ⟨_, magicGaps_interval (A := 0) (B := 16) 40 44 (by decide) ω t ht
      (by push_cast; exact b) (by push_cast; exact h2)⟩

/-- **The magic ladder of the one-deformation family.**  For `t > 0` it holds for exactly two
integers `k` and, for each, on one interval of `t / ω`. -/
theorem magicGaps_iff (ω t : R) (ht : 0 < t) (k : ℤ) :
    (∃ m, MagicGaps (oneDeformation ω t k) m) ↔
      (k = 2 ∧ 28 * t < ω ∧ ω < 36 * t) ∨ (k = 3 ∧ 36 * t < ω ∧ ω < 44 * t) := by
  constructor
  · rintro ⟨m, h⟩
    obtain ⟨-, w1, w2⟩ := nilsson_window _ _ _ m h
    have k4 : k < 4 := by
      have : (k : R) * t < (4 : ℤ) * t := by push_cast; exact w1
      exact_mod_cast lt_of_mul_lt_mul_right this ht.le
    have k1 : 1 < k := by
      by_contra hk
      have hk' : (k : R) ≤ 1 := by exact_mod_cast not_lt.1 hk
      have := mul_le_mul_of_nonneg_right hk' ht.le
      linarith
    obtain ⟨hm, hmag, hmin⟩ := h
    have a := hmag 3 (by decide) (3, 3, 7) (by decide) (3, 1, 3) (by decide)
    have b := hmag 6 (by decide) (5, 1, 1) (by decide) (6, 4, 9) (by decide)
    have c := hmin 4 (by decide) (3, 1, 1) (by decide)
    have d := hmin 2 (by decide) (2, 2, 5) (by decide)
    simp only [group, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq,
      exists_eq_or_imp, exists_eq_left] at c d
    have hk : k = 2 ∨ k = 3 := by omega
    rcases hk with rfl | rfl
    · norm_num [oneDeformation, nilsson, twoLS] at a b c d
      refine Or.inl ⟨rfl, ?_, ?_⟩
      · casesm* _ ∨ _, _ ∧ _ <;> linarith
      · casesm* _ ∨ _, _ ∧ _ <;> linarith
    · norm_num [oneDeformation, nilsson, twoLS] at a b c d
      refine Or.inr ⟨rfl, ?_, ?_⟩
      · casesm* _ ∨ _, _ ∧ _ <;> linarith
      · casesm* _ ∨ _, _ ∧ _ <;> linarith
  · rintro (⟨rfl, h1, h2⟩ | ⟨rfl, h1, h2⟩)
    · exact magicGaps_two ω t ht h1 h2
    · exact magicGaps_three ω t ht h1 h2

end QOU.MassTheory.OneDeformationShellLadder
