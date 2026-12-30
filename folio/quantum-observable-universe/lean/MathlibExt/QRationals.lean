import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Order.Ring.Cast
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Push

/-! # The Stern–Brocot words and the deformed rational numbers

A finite word in `R : x ↦ x + 1` (`true`) and `L : x ↦ x / (x + 1)` (`false`), applied to `1 / 1`,
gives a pair of natural numbers `(a, b)`. Every positive rational number is reached by exactly one
word (Stern 1858, Brocot 1861). With `R_q : x ↦ q x + 1` and `L_q : x ↦ q x / (q x + 1)` the same
word gives a pair of polynomials whose quotient is a power series, the deformed rational number of
Morier-Genoud and Ovsienko. For an irrational number the power series of the rational numbers near
it agree to higher and higher order. The proofs are by induction on the word, and nothing is
divided except by power series with constant term `1`. -/

set_option autoImplicit false

namespace MathlibExt.QRationals

open PowerSeries

/-- The pair (numerator, denominator) of a word at the parameter `q`, starting from `(1, 1)`. -/
def qpair {S : Type*} [CommSemiring S] (q : S) : List Bool → S × S
  | [] => (1, 1)
  | true :: w => (q * (qpair q w).1 + (qpair q w).2, (qpair q w).2)
  | false :: w => (q * (qpair q w).1, q * (qpair q w).1 + (qpair q w).2)

/-- The pair of natural numbers of a word. -/
def pair (w : List Bool) : ℕ × ℕ := qpair (1 : ℕ) w

@[simp] theorem pair_nil : pair [] = (1, 1) := rfl

@[simp] theorem pair_true (w : List Bool) :
    pair (true :: w) = ((pair w).1 + (pair w).2, (pair w).2) := by simp [pair, qpair]

@[simp] theorem pair_false (w : List Bool) :
    pair (false :: w) = ((pair w).1, (pair w).1 + (pair w).2) := by simp [pair, qpair]

theorem pair_pos : ∀ w, 0 < (pair w).1 ∧ 0 < (pair w).2
  | [] => by simp
  | true :: w => by have := pair_pos w; simp only [pair_true]; omega
  | false :: w => by have := pair_pos w; simp only [pair_false]; omega

theorem pair_coprime : ∀ w, Nat.Coprime (pair w).1 (pair w).2
  | [] => by simp
  | true :: w => by simpa using pair_coprime w
  | false :: w => by simpa using pair_coprime w

/-- Two words with the same quotient are equal. -/
theorem word_unique : ∀ v w : List Bool,
    (pair v).1 * (pair w).2 = (pair w).1 * (pair v).2 → v = w
  | [], [], _ => rfl
  | [], true :: w, h => by have := pair_pos w; simp at h; omega
  | [], false :: w, h => by have := pair_pos w; simp at h; omega
  | true :: v, [], h => by have := pair_pos v; simp at h; omega
  | false :: v, [], h => by have := pair_pos v; simp at h; omega
  | true :: v, true :: w, h => by
    simp only [pair_true] at h
    rw [word_unique v w (by nlinarith)]
  | false :: v, false :: w, h => by
    simp only [pair_false] at h
    rw [word_unique v w (by nlinarith)]
  | true :: v, false :: w, h => by
    have := pair_pos w
    have := pair_pos v
    simp only [pair_true, pair_false] at h
    exfalso
    nlinarith [Nat.mul_pos (pair_pos v).2 (pair_pos w).2, Nat.zero_le ((pair v).1 * (pair w).1),
      Nat.zero_le ((pair v).1 * (pair w).2)]
  | false :: v, true :: w, h => by
    have := pair_pos w
    have := pair_pos v
    simp only [pair_true, pair_false] at h
    exfalso
    nlinarith [Nat.mul_pos (pair_pos v).2 (pair_pos w).2, Nat.zero_le ((pair v).1 * (pair w).1),
      Nat.zero_le ((pair v).2 * (pair w).1)]

theorem word_exists : ∀ s m n : ℕ, m + n ≤ s → 0 < m → 0 < n →
    ∃ w, (pair w).1 * n = m * (pair w).2
  | 0, _, _, h, hm, _ => by omega
  | s + 1, m, n, h, hm, hn => by
    rcases Nat.lt_trichotomy m n with hlt | rfl | hlt
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      obtain ⟨w, hw⟩ := word_exists s m (k + 1) (by omega) hm (by omega)
      exact ⟨false :: w, by simp only [pair_false]; nlinarith⟩
    · exact ⟨[], by simp⟩
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      obtain ⟨w, hw⟩ := word_exists s (k + 1) n (by omega) (by omega) hn
      exact ⟨true :: w, by simp only [pair_true]; nlinarith⟩

/-- **Every positive rational number `m / n` is reached by exactly one word.** -/
theorem existsUnique_word {m n : ℕ} (hm : 0 < m) (hn : 0 < n) :
    ∃! w, (pair w).1 * n = m * (pair w).2 := by
  obtain ⟨w, hw⟩ := word_exists _ m n le_rfl hm hn
  refine ⟨w, hw, fun v hv => word_unique v w ?_⟩
  have : n * ((pair v).1 * (pair w).2) = n * ((pair w).1 * (pair v).2) := by
    calc _ = ((pair v).1 * n) * (pair w).2 := by ring
      _ = (m * (pair w).2) * (pair v).2 := by rw [hv]; ring
      _ = _ := by rw [← hw]; ring
  exact Nat.eq_of_mul_eq_mul_left hn this

/-! ## The deformation -/

section Series

variable {R : Type*} [CommRing R]

theorem constCoeff_qpair_snd : ∀ w, constantCoeff (qpair (X : R⟦X⟧) w).2 = 1
  | [] => by simp [qpair]
  | true :: w => by simpa [qpair] using constCoeff_qpair_snd w
  | false :: w => by simpa [qpair] using constCoeff_qpair_snd w

/-- The deformed rational number of a word, as a power series. -/
noncomputable def series (R : Type*) [CommRing R] (w : List Bool) : R⟦X⟧ :=
  (qpair (X : R⟦X⟧) w).1 * invOfUnit (qpair (X : R⟦X⟧) w).2 1

theorem series_mul (w : List Bool) : series R w * (qpair (X : R⟦X⟧) w).2 = (qpair X w).1 := by
  rw [series, mul_assoc, mul_comm (invOfUnit _ _),
    mul_invOfUnit _ _ (by simpa using constCoeff_qpair_snd w), mul_one]

/-- A common beginning of length `N` multiplies the determinant of two pairs by `q ^ N`. -/
theorem qpair_append_det {S : Type*} [CommRing S] (q : S) : ∀ u v w : List Bool,
    (qpair q (u ++ v)).1 * (qpair q (u ++ w)).2 - (qpair q (u ++ w)).1 * (qpair q (u ++ v)).2
      = q ^ u.length * ((qpair q v).1 * (qpair q w).2 - (qpair q w).1 * (qpair q v).2)
  | [], v, w => by simp
  | true :: u, v, w => by
    simp only [List.cons_append, qpair, List.length_cons, pow_succ]
    linear_combination q * qpair_append_det q u v w
  | false :: u, v, w => by
    simp only [List.cons_append, qpair, List.length_cons, pow_succ]
    linear_combination q * qpair_append_det q u v w

/-- Two words with the same first `N` letters have power series that agree below order `N`. -/
theorem dvd_series_sub {u v w : List Bool} (hv : u <+: v) (hw : u <+: w) :
    (X : R⟦X⟧) ^ u.length ∣ series R v - series R w := by
  obtain ⟨v, rfl⟩ := hv
  obtain ⟨w, rfl⟩ := hw
  have hd := qpair_append_det (X : R⟦X⟧) u v w
  set a := qpair (X : R⟦X⟧) (u ++ v)
  set b := qpair (X : R⟦X⟧) (u ++ w)
  have ha : a.2 * invOfUnit a.2 1 = 1 := mul_invOfUnit _ _ (by simpa using constCoeff_qpair_snd _)
  have hb : b.2 * invOfUnit b.2 1 = 1 := mul_invOfUnit _ _ (by simpa using constCoeff_qpair_snd _)
  refine ⟨((qpair X v).1 * (qpair X w).2 - (qpair X w).1 * (qpair X v).2)
    * (invOfUnit a.2 1 * invOfUnit b.2 1), ?_⟩
  rw [← mul_assoc, ← hd]
  change a.1 * invOfUnit a.2 1 - b.1 * invOfUnit b.2 1 = _
  linear_combination (-(a.1 * invOfUnit a.2 1)) * hb + (b.1 * invOfUnit b.2 1) * ha

end Series

/-! ## Irrational numbers -/

section Irrational

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The first `N` letters of the path to the ratio `x : y`. -/
def path : ℕ → K → K → List Bool
  | 0, _, _ => []
  | N + 1, x, y => if y < x then true :: path N (x - y) y else false :: path N x (y - x)

omit [IsStrictOrderedRing K] in
theorem length_path : ∀ (N : ℕ) (x y : K), (path N x y).length = N
  | 0, _, _ => rfl
  | N + 1, x, y => by
    rw [path]; split_ifs <;> simp [length_path N]

omit [IsStrictOrderedRing K] in
theorem path_prefix_succ : ∀ (N : ℕ) (x y : K), path N x y <+: path (N + 1) x y
  | 0, _, _ => by simp [path]
  | N + 1, x, y => by
    rw [path, path]
    split_ifs
    · exact (List.prefix_cons_inj _).2 (path_prefix_succ N _ _)
    · exact (List.prefix_cons_inj _).2 (path_prefix_succ N _ _)

omit [IsStrictOrderedRing K] in
theorem path_prefix (x y : K) {M N : ℕ} (h : M ≤ N) : path M x y <+: path N x y := by
  induction N, h using Nat.le_induction with
  | base => exact List.prefix_rfl
  | succ N _ ih => exact ih.trans (path_prefix_succ N x y)

/-- The ratio `x : y` is irrational: no two natural numbers, not both zero, satisfy `n x = m y`. -/
def Incomm (x y : K) : Prop := ∀ m n : ℕ, (n : K) * x = m * y → m = 0 ∧ n = 0

/-- The word `w` lies strictly between the quotients `p.1 / p.2` and `r.1 / r.2`. -/
def Between (p r : ℕ × ℕ) (w : List Bool) : Prop :=
  p.1 * (pair w).2 < (pair w).1 * p.2 ∧ (pair w).1 * r.2 < r.1 * (pair w).2

/-- `p.1 / p.2 < x / y < r.1 / r.2`, multiplied out. -/
def Around (p r : ℕ × ℕ) (x y : K) : Prop :=
  (p.1 : K) * y < p.2 * x ∧ (r.2 : K) * x < r.1 * y

/-- Every rational number close enough to the irrational ratio `x : y` has a word that begins with
the first `N` letters of the path to `x : y`. -/
theorem exists_interval : ∀ (N : ℕ) {x y : K}, 0 < x → 0 < y → Incomm x y →
    ∃ p r : ℕ × ℕ, Around p r x y ∧ ∀ w, Between p r w → path N x y <+: w
  | 0, x, y, hx, hy, _ => ⟨(0, 1), (1, 0), by simp [Around, hx, hy], fun w _ => by simp [path]⟩
  | N + 1, x, y, hx, hy, h => by
    have hne : x ≠ y := fun e => by
      have := h 1 1 (by simp [e]); omega
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · obtain ⟨p, r, ⟨h1, h2⟩, h3⟩ := exists_interval N hx (sub_pos.2 hlt) (fun m n e => by
        have := h m (n + m) (by push_cast; linear_combination e); omega)
      refine ⟨(p.1, p.1 + p.2), (r.1, r.1 + r.2), ⟨?_, ?_⟩, fun w ⟨hw1, hw2⟩ => ?_⟩
      · push_cast; linarith
      · push_cast; linarith
      · rw [path, if_neg (not_lt.2 hlt.le)]
        have hab : (pair w).1 < (pair w).2 := by
          by_contra hc
          have := Nat.mul_le_mul_left r.1 (not_lt.1 hc)
          simp only at hw2
          nlinarith [Nat.zero_le ((pair w).1 * r.2)]
        match w, hw1, hw2, hab with
        | [], _, _, hab => simp at hab
        | true :: w, _, _, hab => simp at hab
        | false :: w, hw1, hw2, _ =>
          simp only [pair_false] at hw1 hw2
          exact (List.prefix_cons_inj _).2 (h3 w ⟨by nlinarith, by nlinarith⟩)
    · obtain ⟨p, r, ⟨h1, h2⟩, h3⟩ := exists_interval N (sub_pos.2 hlt) hy (fun m n e => by
        have := h (m + n) n (by push_cast; linear_combination e); omega)
      refine ⟨(p.1 + p.2, p.2), (r.1 + r.2, r.2), ⟨?_, ?_⟩, fun w ⟨hw1, hw2⟩ => ?_⟩
      · push_cast; linarith
      · push_cast; linarith
      · rw [path, if_pos hlt]
        have hab : (pair w).2 < (pair w).1 := by
          by_contra hc
          have := Nat.mul_le_mul_right p.2 (not_lt.1 hc)
          simp only at hw1
          nlinarith [Nat.zero_le (p.1 * (pair w).2)]
        match w, hw1, hw2, hab with
        | [], _, _, hab => simp at hab
        | false :: w, _, _, hab => simp at hab
        | true :: w, hw1, hw2, _ =>
          simp only [pair_true] at hw1 hw2
          exact (List.prefix_cons_inj _).2 (h3 w ⟨by nlinarith, by nlinarith⟩)

/-- Between two quotients around `x : y` there is a rational number. -/
theorem exists_between {p r : ℕ × ℕ} {x y : K} (hx : 0 < x) (hy : 0 < y) (h : Around p r x y) :
    ∃ w, Between p r w := by
  obtain ⟨h1, h2⟩ := h
  have hp : 0 < p.2 := by
    rcases Nat.eq_zero_or_pos p.2 with e | e
    · rw [e] at h1
      have : (0 : K) ≤ p.1 * y := mul_nonneg (Nat.cast_nonneg _) hy.le
      simp at h1; linarith
    · exact e
  have hr : 0 < r.1 := by
    rcases Nat.eq_zero_or_pos r.1 with e | e
    · rw [e] at h2
      have : (0 : K) ≤ r.2 * x := mul_nonneg (Nat.cast_nonneg _) hx.le
      simp at h2; linarith
    · exact e
  have hlt : p.1 * r.2 < r.1 * p.2 := by
    have a1 : (p.1 : K) * y * r.2 ≤ p.2 * x * r.2 :=
      mul_le_mul_of_nonneg_right h1.le (Nat.cast_nonneg _)
    have a2 : (r.2 : K) * x * p.2 < r.1 * y * p.2 :=
      mul_lt_mul_of_pos_right h2 (Nat.cast_pos.2 hp)
    have : ((p.1 * r.2 : ℕ) : K) * y < ((r.1 * p.2 : ℕ) : K) * y := by push_cast; linarith
    exact_mod_cast lt_of_mul_lt_mul_right this hy.le
  obtain ⟨w, hw⟩ := word_exists _ (p.1 + r.1) (p.2 + r.2) le_rfl (by omega) (by omega)
  have hb := (pair_pos w).2
  refine ⟨w, ?_, ?_⟩
  · have : (p.2 + r.2) * (p.1 * (pair w).2) < (p.2 + r.2) * ((pair w).1 * p.2) := by
      calc _ = p.1 * (p.2 + r.2) * (pair w).2 := by ring
        _ < (p.1 + r.1) * p.2 * (pair w).2 := Nat.mul_lt_mul_of_pos_right (by nlinarith) hb
        _ = ((pair w).1 * (p.2 + r.2)) * p.2 := by rw [hw]; ring
        _ = _ := by ring
    exact lt_of_mul_lt_mul_left this (Nat.zero_le _)
  · have : (p.2 + r.2) * ((pair w).1 * r.2) < (p.2 + r.2) * (r.1 * (pair w).2) := by
      calc _ = ((pair w).1 * (p.2 + r.2)) * r.2 := by ring
        _ = (p.1 + r.1) * r.2 * (pair w).2 := by rw [hw]; ring
        _ < r.1 * (p.2 + r.2) * (pair w).2 := Nat.mul_lt_mul_of_pos_right (by nlinarith) hb
        _ = _ := by ring
    exact lt_of_mul_lt_mul_left this (Nat.zero_le _)

/-- Two intervals around `x : y` contain a common one. -/
theorem exists_inter {p r p' r' : ℕ × ℕ} {x y : K} (hx : 0 < x) (hy : 0 < y)
    (h : Around p r x y) (h' : Around p' r' x y) :
    ∃ w, Between p r w ∧ Between p' r' w := by
  have key : ∀ {s t : ℕ × ℕ} {w : List Bool}, (pair w).1 * s.2 < s.1 * (pair w).2 →
      s.1 * t.2 ≤ t.1 * s.2 → 0 < t.1 → (pair w).1 * t.2 < t.1 * (pair w).2 := by
    intro s t w h1 h2 h3
    rcases Nat.eq_zero_or_pos s.2 with e | e
    · rw [e] at h2
      have hs : 0 < s.1 := by
        by_contra hc
        rw [Nat.le_zero.1 (not_lt.1 hc)] at h1; omega
      have ht : t.2 = 0 := by
        rcases Nat.eq_zero_or_pos t.2 with e' | e'
        · exact e'
        · have := Nat.mul_pos hs e'; omega
      rw [ht, mul_zero]; exact Nat.mul_pos h3 (pair_pos w).2
    · have hb := (pair_pos w).2
      refine lt_of_mul_lt_mul_left (a := s.2) ?_ (Nat.zero_le _)
      rcases Nat.eq_zero_or_pos t.2 with e' | e'
      · rw [e', mul_zero, mul_zero]; exact Nat.mul_pos e (Nat.mul_pos h3 hb)
      · calc s.2 * ((pair w).1 * t.2) = ((pair w).1 * s.2) * t.2 := by ring
          _ < (s.1 * (pair w).2) * t.2 := Nat.mul_lt_mul_of_pos_right h1 e'
          _ = (s.1 * t.2) * (pair w).2 := by ring
          _ ≤ (t.1 * s.2) * (pair w).2 := Nat.mul_le_mul_right _ h2
          _ = _ := by ring
  have key' : ∀ {s t : ℕ × ℕ} {w : List Bool}, s.1 * (pair w).2 < (pair w).1 * s.2 →
      t.1 * s.2 ≤ s.1 * t.2 → 0 < t.2 → t.1 * (pair w).2 < (pair w).1 * t.2 := by
    intro s t w h1 h2 h3
    have hs : 0 < s.2 := by
      by_contra hc
      rw [Nat.le_zero.1 (not_lt.1 hc)] at h1; omega
    refine lt_of_mul_lt_mul_left (a := s.2) ?_ (Nat.zero_le _)
    calc s.2 * (t.1 * (pair w).2) = (t.1 * s.2) * (pair w).2 := by ring
      _ ≤ (s.1 * t.2) * (pair w).2 := Nat.mul_le_mul_right _ h2
      _ = (s.1 * (pair w).2) * t.2 := by ring
      _ < ((pair w).1 * s.2) * t.2 := Nat.mul_lt_mul_of_pos_right h1 h3
      _ = _ := by ring
  have hp2 : ∀ {p r : ℕ × ℕ}, Around p r x y → 0 < p.2 ∧ 0 < r.1 := fun {p r} ⟨h1, h2⟩ => by
    constructor
    · by_contra hc
      rw [Nat.le_zero.1 (not_lt.1 hc)] at h1
      have : (0 : K) ≤ p.1 * y := mul_nonneg (Nat.cast_nonneg _) hy.le
      simp at h1; linarith
    · by_contra hc
      rw [Nat.le_zero.1 (not_lt.1 hc)] at h2
      have : (0 : K) ≤ r.2 * x := mul_nonneg (Nat.cast_nonneg _) hx.le
      simp at h2; linarith
  obtain ⟨a1, a2⟩ := hp2 h
  obtain ⟨b1, b2⟩ := hp2 h'
  rcases le_total (p.1 * p'.2) (p'.1 * p.2) with c | c <;>
    rcases le_total (r.1 * r'.2) (r'.1 * r.2) with d | d
  · obtain ⟨w, hw⟩ := exists_between hx hy (p := p') (r := r) ⟨h'.1, h.2⟩
    exact ⟨w, ⟨key' hw.1 c a1, hw.2⟩, hw.1, key hw.2 d b2⟩
  · obtain ⟨w, hw⟩ := exists_between hx hy (p := p') (r := r') ⟨h'.1, h'.2⟩
    exact ⟨w, ⟨key' hw.1 c a1, key hw.2 d a2⟩, hw⟩
  · obtain ⟨w, hw⟩ := exists_between hx hy (p := p) (r := r) ⟨h.1, h.2⟩
    exact ⟨w, hw, key' hw.1 c b1, key hw.2 d b2⟩
  · obtain ⟨w, hw⟩ := exists_between hx hy (p := p) (r := r') ⟨h.1, h'.2⟩
    exact ⟨w, ⟨hw.1, key hw.2 d a2⟩, key' hw.1 c b1, hw.2⟩

/-- **Stabilisation (Morier-Genoud and Ovsienko).** For an irrational ratio `x : y` there is exactly
one power series that agrees to order `N` with the deformations of all rational numbers in some
interval around `x : y`, for every `N`. -/
theorem existsUnique_series (R : Type*) [CommRing R] {x y : K} (hx : 0 < x) (hy : 0 < y)
    (h : Incomm x y) :
    ∃! f : R⟦X⟧, ∀ N : ℕ, ∃ p r : ℕ × ℕ, Around p r x y ∧
      ∀ w, Between p r w → (X : R⟦X⟧) ^ N ∣ series R w - f := by
  refine ⟨PowerSeries.mk fun k => coeff k (series R (path (k + 1) x y)), fun N => ?_,
    fun g hg => ?_⟩
  · obtain ⟨p, r, h1, h2⟩ := exists_interval N hx hy h
    refine ⟨p, r, h1, fun w hw => X_pow_dvd_iff.2 fun k hk => ?_⟩
    have h3 := X_pow_dvd_iff.1 (dvd_series_sub (R := R)
      ((path_prefix x y (Nat.succ_le_of_lt hk)).trans (h2 w hw)) List.prefix_rfl) k
      (by rw [length_path]; exact Nat.lt_succ_self k)
    simpa using h3
  · have key : ∀ f : R⟦X⟧, (∀ N : ℕ, ∃ p r : ℕ × ℕ, Around p r x y ∧
        ∀ w, Between p r w → (X : R⟦X⟧) ^ N ∣ series R w - f) →
        ∀ k, coeff k f = coeff k (series R (path (k + 1) x y)) := fun f hf k => by
      obtain ⟨p, r, h1, h2⟩ := hf (k + 1)
      obtain ⟨p', r', h3, h4⟩ := exists_interval (k + 1) hx hy h
      obtain ⟨w, hw, hw'⟩ := exists_inter hx hy h1 h3
      have e1 := X_pow_dvd_iff.1 (h2 w hw) k (Nat.lt_succ_self k)
      have e2 := X_pow_dvd_iff.1 (dvd_series_sub (R := R) (h4 w hw') List.prefix_rfl) k
        (by rw [length_path]; exact Nat.lt_succ_self k)
      rw [map_sub, sub_eq_zero] at e1 e2
      rw [← e1, e2]
    ext k
    rw [key g hg k, coeff_mk]

end Irrational

end MathlibExt.QRationals
