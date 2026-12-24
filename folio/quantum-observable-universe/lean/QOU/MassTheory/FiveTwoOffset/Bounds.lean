import QOU.MassTheory.FiveTwoOffset.Defs

/-!
# Bounds on the 5₂ offset summands, and ball arithmetic (bean qou-sdx1)

Over any ordered field, for `0 ≤ q ≤ 1/10`:

* `(q;q)ₙ ≥ 8/9` (`eight_ninths_le_poch`);
* `0 ≤ eTerm l n s q ≤ (10/9)(1/5)^{s+1}` for `l ≤ 2` (`eTerm_nonneg`, `eTerm_le`);
* each tower summand is at most `(729/512)((2n+4)² + 3)(1/10)^{C(n,2)}` in absolute value
  once the `E`-values lie in `[−1/3, 1/3]` and `Ê₂ ∈ [0, 1/3]` (`abs_termP_le`, `abs_termM_le`);
* that majorant is at most `112·(1/2)ⁿ` (`towerMaj_le`), and from `n = 6` on at most
  `(729/512)·259·(1/10)^{15}·(1/2)^{n−6}` (`towerMaj_tail_le`).

`Ball x c r` (`|x − c| ≤ r`) and its closure lemmas carry the numerical enclosures of
`FiveTwoOffset.Signs`. Nothing here takes a limit.
-/

namespace QOU.Mass.FiveTwoOffset

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-! ### Ball arithmetic -/

/-- `x` lies within `r` of `c`. -/
def Ball (x c r : F) : Prop := |x - c| ≤ r

theorem ball_of_eq {x c : F} (h : x = c) : Ball x c 0 := by
  simp [Ball, h]

theorem ball_add {x y a b r s : F} (hx : Ball x a r) (hy : Ball y b s) :
    Ball (x + y) (a + b) (r + s) := by
  unfold Ball at *
  calc |x + y - (a + b)| = |(x - a) + (y - b)| := by ring_nf
    _ ≤ |x - a| + |y - b| := abs_add_le _ _
    _ ≤ r + s := add_le_add hx hy

theorem ball_sub {x y a b r s : F} (hx : Ball x a r) (hy : Ball y b s) :
    Ball (x - y) (a - b) (r + s) := by
  unfold Ball at *
  calc |x - y - (a - b)| = |(x - a) - (y - b)| := by ring_nf
    _ ≤ |x - a| + |y - b| := abs_sub _ _
    _ ≤ r + s := add_le_add hx hy

theorem ball_cmul {x a r : F} (k K : F) (hk : |k| ≤ K) (hx : Ball x a r) :
    Ball (k * x) (k * a) (K * r) := by
  unfold Ball at *
  have hr : 0 ≤ r := le_trans (abs_nonneg _) hx
  calc |k * x - k * a| = |k| * |x - a| := by rw [← abs_mul]; ring_nf
    _ ≤ K * r := mul_le_mul hk hx (abs_nonneg _) (le_trans (abs_nonneg _) hk)

theorem ball_mul {x y a b r s : F} (A B : F) (hA : |a| ≤ A) (hB : |b| ≤ B)
    (hx : Ball x a r) (hy : Ball y b s) :
    Ball (x * y) (a * b) (A * s + B * r + r * s) := by
  unfold Ball at *
  have hr : 0 ≤ r := le_trans (abs_nonneg _) hx
  have hs : 0 ≤ s := le_trans (abs_nonneg _) hy
  have e : x * y - a * b = a * (y - b) + b * (x - a) + (x - a) * (y - b) := by ring
  rw [e]
  calc |a * (y - b) + b * (x - a) + (x - a) * (y - b)|
      ≤ |a * (y - b)| + |b * (x - a)| + |(x - a) * (y - b)| :=
        le_trans (abs_add_le _ _) (add_le_add_right (abs_add_le _ _) _)
    _ = |a| * |y - b| + |b| * |x - a| + |x - a| * |y - b| := by simp only [abs_mul]
    _ ≤ A * s + B * r + r * s := by
        have h1 : |a| * |y - b| ≤ A * s :=
          mul_le_mul hA hy (abs_nonneg _) (le_trans (abs_nonneg _) hA)
        have h2 : |b| * |x - a| ≤ B * r :=
          mul_le_mul hB hx (abs_nonneg _) (le_trans (abs_nonneg _) hB)
        have h3 : |x - a| * |y - b| ≤ r * s := mul_le_mul hx hy (abs_nonneg _) hr
        linarith

theorem ball_widen {x c r c' d r' : F} (h : Ball x c r) (hd : |c - c'| ≤ d) (hr : r + d ≤ r') :
    Ball x c' r' := by
  unfold Ball at *
  calc |x - c'| = |(x - c) + (c - c')| := by ring_nf
    _ ≤ |x - c| + |c - c'| := abs_add_le _ _
    _ ≤ r' := by linarith

theorem ball_congr {x y c r : F} (h : Ball x c r) (e : x = y) : Ball y c r := e ▸ h

theorem ball_trans {x y c r s : F} (h1 : Ball x y r) (h2 : Ball y c s) : Ball x c (r + s) := by
  unfold Ball at *
  calc |x - c| = |(x - y) + (y - c)| := by ring_nf
    _ ≤ |x - y| + |y - c| := abs_add_le _ _
    _ ≤ r + s := add_le_add h1 h2

theorem ball_sq {x a r : F} (A : F) (hA : |a| ≤ A) (h : Ball x a r) :
    Ball (x ^ 2) (a ^ 2) (A * r + A * r + r * r) := by
  have := ball_mul A A hA hA h h
  rw [pow_two, pow_two]; exact this

theorem ball_div_two {x a r : F} (h : Ball x a r) : Ball (x / 2) (a / 2) (r / 2) := by
  unfold Ball at *
  rw [show x / 2 - a / 2 = (x - a) / 2 by ring, abs_div, abs_two]
  linarith

theorem pos_of_ball {x c r : F} (h : Ball x c r) (hc : r < c) : 0 < x := by
  unfold Ball at h; have := (abs_le.mp h).1; linarith

theorem neg_of_ball {x c r : F} (h : Ball x c r) (hc : c + r < 0) : x < 0 := by
  unfold Ball at h; have := (abs_le.mp h).2; linarith

/-! ### The `q`-Pochhammer symbol on `[0, 1/10]` -/

theorem geom_tenth_sum (n : ℕ) :
    ∑ i ∈ Finset.range n, (1 / 10 : F) ^ (i + 1) = (1 - (1 / 10 : F) ^ n) / 9 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; ring

theorem one_sub_sum_le_poch {q : F} (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10) (n : ℕ) :
    1 - ∑ i ∈ Finset.range n, (1 / 10 : F) ^ (i + 1) ≤ poch q n := by
  induction n with
  | zero => simp [poch]
  | succ n ih =>
    unfold poch at *
    rw [Finset.prod_range_succ, Finset.sum_range_succ]
    have hqi : q ^ (n + 1) ≤ (1 / 10 : F) ^ (n + 1) := pow_le_pow_left₀ h0 h1 _
    have hqi0 : 0 ≤ q ^ (n + 1) := pow_nonneg h0 _
    have ha : (1 : F) - q ^ (n + 1) ≥ 0 := by
      have : (1 / 10 : F) ^ (n + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
      linarith
    have hS : 0 ≤ ∑ i ∈ Finset.range n, (1 / 10 : F) ^ (i + 1) :=
      Finset.sum_nonneg (fun i _ => pow_nonneg (by norm_num) _)
    have hT : (1 / 10 : F) ^ (n + 1) ≥ 0 := pow_nonneg (by norm_num) _
    nlinarith [mul_le_mul_of_nonneg_right ih ha]

theorem eight_ninths_le_poch {q : F} (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10) (n : ℕ) :
    8 / 9 ≤ poch q n := by
  have h := one_sub_sum_le_poch h0 h1 n
  rw [geom_tenth_sum] at h
  have : 0 ≤ (1 / 10 : F) ^ n := pow_nonneg (by norm_num) _
  linarith

/-! ### The `E`-summands -/

theorem succ_le_two_pow (s : ℕ) : ((s : F) + 1) ≤ 2 ^ (s + 1) := by
  have : s + 1 ≤ 2 ^ (s + 1) := Nat.lt_two_pow_self.le
  exact_mod_cast this

theorem eTerm_nonneg {q : F} (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10) (l n s : ℕ) :
    0 ≤ eTerm l n s q := by
  unfold eTerm
  have : q ^ (s + 1) ≤ 1 := pow_le_one₀ h0 (by linarith)
  have hd : 0 < 1 - q ^ (s + 1) := by
    have : q ^ (s + 1) ≤ q := pow_le_of_le_one h0 (by linarith) (by omega)
    linarith
  positivity

theorem eTerm_le {q : F} (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10) {l : ℕ} (hl : l ≤ 2) (n s : ℕ) :
    eTerm l n s q ≤ (10 / 9) * (1 / 5 : F) ^ (s + 1) := by
  unfold eTerm
  have hq1 : q ^ (s + 1) ≤ q := pow_le_of_le_one h0 (by linarith) (by omega)
  have hd : (9 / 10 : F) ≤ 1 - q ^ (s + 1) := by linarith
  have hd0 : (0 : F) < 1 - q ^ (s + 1) := by linarith
  have hnum1 : ((s : F) + 1) ^ (l - 1) ≤ (s : F) + 1 := by
    have h1s : (1 : F) ≤ (s : F) + 1 := by have : (0 : F) ≤ s := Nat.cast_nonneg s; linarith
    rcases Nat.lt_or_ge l 2 with h | h
    · have : l - 1 = 0 := by omega
      rw [this, pow_zero]; exact h1s
    · have : l - 1 = 1 := by omega
      rw [this, pow_one]
  have hnum2 : q ^ ((s + 1) * (n + 1)) ≤ (1 / 10 : F) ^ (s + 1) := by
    calc q ^ ((s + 1) * (n + 1)) ≤ q ^ (s + 1) :=
          pow_le_pow_of_le_one h0 (by linarith) (by nlinarith)
      _ ≤ (1 / 10 : F) ^ (s + 1) := pow_le_pow_left₀ h0 h1 _
  have hp0 : 0 ≤ q ^ ((s + 1) * (n + 1)) := pow_nonneg h0 _
  have hs0 : (0 : F) ≤ ((s : F) + 1) ^ (l - 1) := by positivity
  have h2 := succ_le_two_pow (F := F) s
  have key : ((s : F) + 1) ^ (l - 1) * q ^ ((s + 1) * (n + 1)) ≤ (1 / 5 : F) ^ (s + 1) := by
    calc ((s : F) + 1) ^ (l - 1) * q ^ ((s + 1) * (n + 1))
        ≤ 2 ^ (s + 1) * (1 / 10 : F) ^ (s + 1) :=
          mul_le_mul (le_trans hnum1 h2) hnum2 hp0 (by positivity)
      _ = (1 / 5 : F) ^ (s + 1) := by rw [← mul_pow]; norm_num
  rw [div_le_iff₀ hd0]
  have : (0 : F) ≤ (1 / 5 : F) ^ (s + 1) := by positivity
  nlinarith

/-! ### The tower summands -/

/-- The majorant `(729/512)((2n+4)² + 3)(1/10)^{C(n,2)}` of every tower summand. -/
def towerMaj (n : ℕ) : F := 729 / 512 * ((2 * (n : F) + 4) ^ 2 + 3) * (1 / 10 : F) ^ n.choose 2

theorem towerMaj_nonneg (n : ℕ) : (0 : F) ≤ towerMaj n := by unfold towerMaj; positivity

theorem abs_pk_le {k : ℕ} (hk : k ≤ 2) {b e1 e2 c B : F} (hb : |b| ≤ B) (h1 : |e1| ≤ 1 / 3)
    (h2 : |e2| ≤ 1 / 3) (hc : |c| ≤ 3 / 2) : |pk k b e1 e2 c| ≤ (B + 1) ^ 2 + 3 := by
  have hB : 0 ≤ B := le_trans (abs_nonneg _) hb
  have hp1 : |b - 3 * e1| ≤ B + 1 := by
    calc |b - 3 * e1| ≤ |b| + |3 * e1| := abs_sub _ _
      _ = |b| + 3 * |e1| := by rw [abs_mul]; norm_num
      _ ≤ B + 1 := by linarith
  interval_cases k
  · simp [pk]; nlinarith
  · simp only [pk]; nlinarith [abs_nonneg (b - 3 * e1)]
  · simp only [pk]
    have hsq : |(b - 3 * e1) ^ 2| ≤ (B + 1) ^ 2 := by
      rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hp1 2
    calc |(b - 3 * e1) ^ 2 - 3 * e2 - c| ≤ |(b - 3 * e1) ^ 2| + |3 * e2| + |c| :=
          le_trans (abs_sub _ _) (add_le_add_right (abs_sub _ _) _)
      _ = |(b - 3 * e1) ^ 2| + 3 * |e2| + |c| := by rw [abs_mul]; norm_num
      _ ≤ (B + 1) ^ 2 + 3 := by linarith

theorem abs_cPlus_le {e : F} (h0 : 0 ≤ e) (h1 : e ≤ 1 / 3) : |cPlus e| ≤ 3 / 2 := by
  unfold cPlus; rw [abs_le]; constructor <;> linarith

theorem abs_cMinus_le {e : F} (h0 : 0 ≤ e) (h1 : e ≤ 1 / 3) : |cMinus e| ≤ 3 / 2 := by
  unfold cMinus; rw [abs_le]; constructor <;> linarith

theorem inv_poch_cube_le {q : F} (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10) (n : ℕ) :
    1 / poch q n ^ 3 ≤ 729 / 512 := by
  have h := eight_ninths_le_poch h0 h1 n
  have hp : 0 < poch q n := by linarith
  rw [div_le_iff₀ (by positivity)]
  have : (8 / 9 : F) ^ 3 ≤ poch q n ^ 3 := pow_le_pow_left₀ (by norm_num) h 3
  nlinarith

theorem choose_two_ge (n : ℕ) : n - 1 ≤ n.choose 2 := by
  cases n with
  | zero => simp
  | succ m => rw [Nat.choose_succ_succ, Nat.choose_one_right]; omega

theorem abs_term_le_aux {q w b e1 e2 c : F} {k e : ℕ} (hk : k ≤ 2) (n : ℕ)
    (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10) (he : n.choose 2 ≤ e) (hw : |w| = q ^ e / poch q n ^ 3)
    (hb : |b| ≤ 2 * n + 3) (he1 : |e1| ≤ 1 / 3) (he2 : |e2| ≤ 1 / 3) (hc : |c| ≤ 3 / 2) :
    |w * pk k b e1 e2 c| ≤ towerMaj n := by
  rw [abs_mul, hw]
  have hP := abs_pk_le hk hb he1 he2 hc
  have hq : q ^ e ≤ (1 / 10 : F) ^ n.choose 2 :=
    le_trans (pow_le_pow_of_le_one h0 (by linarith) he) (pow_le_pow_left₀ h0 h1 _)
  have hi := inv_poch_cube_le h0 h1 n
  have hpos : 0 < poch q n := by have := eight_ninths_le_poch h0 h1 n; linarith
  have hw' : q ^ e / poch q n ^ 3 ≤ 729 / 512 * (1 / 10 : F) ^ n.choose 2 := by
    rw [div_eq_mul_one_div]
    calc q ^ e * (1 / poch q n ^ 3) ≤ (1 / 10 : F) ^ n.choose 2 * (729 / 512) :=
          mul_le_mul hq hi (by positivity) (by positivity)
      _ = _ := by ring
  unfold towerMaj
  have : ((2 * (n : F) + 3) + 1) ^ 2 + 3 = (2 * (n : F) + 4) ^ 2 + 3 := by ring
  rw [this] at hP
  calc q ^ e / poch q n ^ 3 * |pk k b e1 e2 c|
      ≤ (729 / 512 * (1 / 10 : F) ^ n.choose 2) * ((2 * (n : F) + 4) ^ 2 + 3) :=
        mul_le_mul hw' hP (abs_nonneg _) (by positivity)
    _ = _ := by ring

/-- Hypotheses on the `E`-values used by the tower bounds. -/
structure EBounds (E : ℕ → ℕ → F) : Prop where
  e1 : ∀ n, |E 1 n| ≤ 1 / 3
  e2 : ∀ n, |E 2 n| ≤ 1 / 3
  hat0 : 0 ≤ E 2 0

theorem EBounds.hat1 {E : ℕ → ℕ → F} (h : EBounds E) : E 2 0 ≤ 1 / 3 :=
  le_trans (le_abs_self _) (h.e2 0)

theorem abs_termP_le {E : ℕ → ℕ → F} (hE : EBounds E) {q : F} (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10)
    {k j : ℕ} (hk : k ≤ 2) (hj : j ≤ 2) (n : ℕ) : |termP E q k j n| ≤ towerMaj n := by
  unfold termP
  refine abs_term_le_aux hk n h0 h1 (e := expP j n) ?_ ?_ ?_ (hE.e1 n) (hE.e2 n)
    (abs_cPlus_le hE.hat0 hE.hat1)
  · unfold expP
    have h : n.choose 2 ≤ n * n := by
      rw [Nat.choose_two_right]
      exact le_trans (Nat.div_le_self _ _) (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
    exact le_trans h (Nat.mul_le_mul_left n (Nat.le_add_right n j))
  · rw [abs_div, abs_pow, abs_of_nonneg h0, abs_pow, abs_of_nonneg (by
      have := eight_ninths_le_poch h0 h1 n; linarith)]
  · have hj' : (j : F) ≤ 2 := by exact_mod_cast hj
    have : (0 : F) ≤ j := Nat.cast_nonneg j
    have : (0 : F) ≤ n := Nat.cast_nonneg n
    rw [abs_le]; constructor <;> linarith

theorem abs_termM_le {E : ℕ → ℕ → F} (hE : EBounds E) {q : F} (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10)
    {k j : ℕ} (hk : k ≤ 2) (hj : j ≤ 2) (n : ℕ) : |termM E q k j n| ≤ towerMaj n := by
  unfold termM
  refine abs_term_le_aux hk n h0 h1 (e := expM j n) ?_ ?_ ?_ (hE.e1 n) (hE.e2 n)
    (abs_cMinus_le hE.hat0 hE.hat1)
  · unfold expM; omega
  · rw [abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_pow,
      abs_of_nonneg h0, abs_pow, abs_of_nonneg (by
      have := eight_ninths_le_poch h0 h1 n; linarith)]
  · have hj' : (j : F) ≤ 2 := by exact_mod_cast hj
    have : (0 : F) ≤ j := Nat.cast_nonneg j
    have : (0 : F) ≤ n := Nat.cast_nonneg n
    rw [abs_le]; constructor <;> linarith

/-! ### Majorants -/

theorem poly_le_five_pow (m : ℕ) : (2 * ((m + 1 : ℕ) : F) + 4) ^ 2 + 3 ≤ 39 * 5 ^ m := by
  induction m with
  | zero => norm_num
  | succ m ih =>
    push_cast at *
    have : (0 : F) ≤ m := Nat.cast_nonneg m
    rw [pow_succ (5 : F) m]; nlinarith [ih, sq_nonneg (m : F), this]

theorem poly_le_five_pow_six (m : ℕ) : (2 * ((m + 6 : ℕ) : F) + 4) ^ 2 + 3 ≤ 259 * 5 ^ m := by
  induction m with
  | zero => norm_num
  | succ m ih =>
    have e : m + 1 + 6 = (m + 6) + 1 := by omega
    rw [e]; push_cast at *
    have : (0 : F) ≤ m := Nat.cast_nonneg m
    rw [pow_succ (5 : F) m]; nlinarith [ih, sq_nonneg (m : F), this]

theorem towerMaj_le (n : ℕ) : towerMaj n ≤ (112 : F) * (1 / 2) ^ n := by
  unfold towerMaj
  cases n with
  | zero => norm_num
  | succ m =>
    have hp := poly_le_five_pow (F := F) m
    have hc : m ≤ (m + 1).choose 2 := by
      have h : (m + 1).choose 2 = m.choose 1 + m.choose 2 := Nat.choose_succ_succ' m 1
      rw [Nat.choose_one_right] at h; omega
    have hq : (1 / 10 : F) ^ (m + 1).choose 2 ≤ (1 / 10) ^ m :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) hc
    have h5 : (5 : F) ^ m * (1 / 10) ^ m = (1 / 2) ^ m := by rw [← mul_pow]; norm_num
    have hh : (0 : F) ≤ (1 / 2) ^ m := by positivity
    calc 729 / 512 * ((2 * ((m + 1 : ℕ) : F) + 4) ^ 2 + 3) * (1 / 10) ^ (m + 1).choose 2
        ≤ 729 / 512 * (39 * 5 ^ m) * (1 / 10) ^ m := by gcongr
      _ = 729 / 512 * 39 * ((5 : F) ^ m * (1 / 10) ^ m) := by ring
      _ = 729 / 512 * 39 * (1 / 2) ^ m := by rw [h5]
      _ ≤ 112 * (1 / 2) ^ (m + 1) := by rw [pow_succ]; nlinarith

theorem choose_two_six (m : ℕ) : 15 + m ≤ (m + 6).choose 2 := by
  induction m with
  | zero => decide
  | succ m ih =>
    have h : (m + 6 + 1).choose 2 = (m + 6).choose 1 + (m + 6).choose 2 :=
      Nat.choose_succ_succ' (m + 6) 1
    rw [Nat.choose_one_right] at h
    have e : m + 1 + 6 = (m + 6) + 1 := by omega
    rw [e]; omega

theorem towerMaj_tail_le (m : ℕ) :
    towerMaj (m + 6) ≤ (729 / 512 * 259 / 10 ^ 15 : F) * (1 / 2) ^ m := by
  unfold towerMaj
  have hp := poly_le_five_pow_six (F := F) m
  have hq : (1 / 10 : F) ^ (m + 6).choose 2 ≤ (1 / 10) ^ (15 + m) :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (choose_two_six m)
  calc 729 / 512 * ((2 * ((m + 6 : ℕ) : F) + 4) ^ 2 + 3) * (1 / 10) ^ (m + 6).choose 2
      ≤ 729 / 512 * (259 * 5 ^ m) * (1 / 10) ^ (15 + m) := by gcongr
    _ = (729 / 512 * 259 / 10 ^ 15 : F) * ((5 : F) ^ m * (1 / 10) ^ m) := by rw [pow_add]; ring
    _ = (729 / 512 * 259 / 10 ^ 15 : F) * (1 / 2) ^ m := by rw [← mul_pow]; norm_num

end QOU.Mass.FiveTwoOffset
