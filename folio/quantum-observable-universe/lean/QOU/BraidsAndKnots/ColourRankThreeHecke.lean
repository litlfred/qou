import Mathlib.Tactic

/-!
# Colour rank three: the Hecke rank and the fibre dimension of `W`

The named choice N34 gives the colour fundamental `W` a volume form in degree
three, `Λ³W ≅ 𝟙`. For a Hecke symmetry `R` on `W` there are two different
numbers that the word "rank" can mean:

* the **Hecke rank** `m`: the degree of `P₋(t) = Σ dim Λᵏ tᵏ`, i.e. the even
  Hecke symmetry has `Y_{m+1} = 0` and `Y_m ≠ 0` (Phùng Hồ Hải, math/0305115,
  §1; Gurevich–Saponov, arXiv:1211.5506, §2, Def. 4);
* the **fibre dimension** `d = dim W = dim Λ¹`.

Classically (`R` the flip) they agree. For Hecke symmetries they do not:
every space of dimension `≥ 2` carries an even Hecke symmetry of Hecke rank 2
(Gurevich, recorded in Hải §1).

This file proves, with no `q`, no `½` and no real numbers:

* `Factored.mountain` : a series that is a product of factors `1 + t` and
  `1 + c t + t²` with `2 ≤ c` has constant and top coefficient 1 and every
  interior coefficient `≥ 2` (the weak form of Gurevich–Saponov Prop. 3);
* `hecke_rank_eq_three_of_volume` : for such a series, `dim Λ³ = 1` holds only
  when the Hecke rank is three. This is the Hecke version of the classical
  count `C(k,3) = 1 ⇔ k = 3`; it is a statement about the Hecke rank, not
  about `dim W`;
* `Factored.degree_le_one` : `dim Λ¹ ≥ m`, so the fibre dimension is at least
  the Hecke rank;
* `lambda_rank_three_iff` : the series `1 + d t + d t² + t³` factors as
  `(1 + t)(1 + (d - 1) t + t²)`, which needs `d ≥ 3` for the quadratic factor;
* for the symmetric ranks `h k = dim Sym^k W`, determined by the Koszul identity
  `P₊(t) P₋(−t) = 1` (Gurevich–Saponov eq. after (2.2)):
  `sym_three` (`2 h k = (k+1)(k+2)` at `d = 3`),
  `two_pow_le_sym_of_four_le` (`2^k ≤ h k` for `d ≥ 4`) and
  `eq_three_of_polyBounded` (polynomial growth gives `d = 3`).

Inputs, all stated as hypotheses, none as axioms: the factorised form of `P₋`
(Gurevich–Saponov (2.9)–(2.10), for skew-invertible `R`, using Edrei's theorem)
and the Koszul identity. Polynomial growth is the hypothesis of named choice
N46, here applied to `W`; it is not derived. Nothing here selects the Hecke
rank three itself: the Hecke-symmetry axioms admit every rank.
-/

namespace QOU.BraidsAndKnots.ColourRankThreeHecke

section Series

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Shift a coefficient sequence by one degree (multiplication by `t`). -/
def shift (a : ℕ → R) : ℕ → R
  | 0 => 0
  | k + 1 => a k

/-- Coefficients of `(1 + t) · Σ aₖ tᵏ`. -/
def mulLin (a : ℕ → R) (k : ℕ) : R := a k + shift a k

/-- Coefficients of `(1 + c t + t²) · Σ aₖ tᵏ`. -/
def mulQuad (c : R) (a : ℕ → R) (k : ℕ) : R :=
  a k + c * shift a k + shift (shift a) k

/-- The constant series `1`. -/
def unitSeries (k : ℕ) : R := if k = 0 then 1 else 0

/-- `Factored m a`: `Σ aₖ tᵏ` is a product of factors `1 + t` and
`1 + c t + t²` with `2 ≤ c`, of total degree `m`. This is the shape
Gurevich–Saponov (2.9)–(2.10) give for `P₋(t)` of a skew-invertible even
Hecke symmetry of Hecke rank `m`. -/
inductive Factored : ℕ → (ℕ → R) → Prop
  | unit : Factored 0 unitSeries
  | lin {m : ℕ} {a : ℕ → R} : Factored m a → Factored (m + 1) (mulLin a)
  | quad {m : ℕ} {a : ℕ → R} {c : R} :
      2 ≤ c → Factored m a → Factored (m + 2) (mulQuad c a)

/-- The mountain shape (weak form): constant and top coefficient 1, zero above
the top, every interior coefficient at least 2. -/
structure Mountain (m : ℕ) (a : ℕ → R) : Prop where
  zero : a 0 = 1
  top : a m = 1
  vanish : ∀ k, m < k → a k = 0
  interior : ∀ k, 0 < k → k < m → 2 ≤ a k

theorem Mountain.one_le {m : ℕ} {a : ℕ → R} (h : Mountain m a) {k : ℕ}
    (hk : k ≤ m) : 1 ≤ a k := by
  rcases Nat.eq_zero_or_pos k with rfl | hk0
  · rw [h.zero]
  rcases hk.lt_or_eq with hlt | rfl
  · have := h.interior k hk0 hlt; linarith
  · rw [h.top]

theorem Mountain.nonneg {m : ℕ} {a : ℕ → R} (h : Mountain m a) (k : ℕ) :
    0 ≤ a k := by
  rcases le_or_gt k m with hk | hk
  · have := h.one_le hk; linarith
  · rw [h.vanish k hk]

theorem Mountain.shift_nonneg {m : ℕ} {a : ℕ → R} (h : Mountain m a) (k : ℕ) :
    0 ≤ shift a k := by
  cases k with
  | zero => simp [shift]
  | succ j => exact h.nonneg j

omit [IsStrictOrderedRing R] in
theorem mountain_unit : Mountain 0 (unitSeries (R := R)) where
  zero := by simp [unitSeries]
  top := by simp [unitSeries]
  vanish k hk := by simp [unitSeries, Nat.pos_iff_ne_zero.mp hk]
  interior k hk0 hk := absurd hk (Nat.not_lt_zero k)

theorem Mountain.mulLin {m : ℕ} {a : ℕ → R} (h : Mountain m a) :
    Mountain (m + 1) (mulLin a) where
  zero := by simp [QOU.BraidsAndKnots.ColourRankThreeHecke.mulLin, shift, h.zero]
  top := by
    simp [QOU.BraidsAndKnots.ColourRankThreeHecke.mulLin, shift,
      h.vanish (m + 1) (by omega), h.top]
  vanish k hk := by
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    simp [QOU.BraidsAndKnots.ColourRankThreeHecke.mulLin, shift,
      h.vanish (j + 1) (by omega), h.vanish j (by omega)]
  interior k hk0 hk := by
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    have h1 := h.one_le (k := j + 1) (by omega)
    have h2 := h.one_le (k := j) (by omega)
    simp only [QOU.BraidsAndKnots.ColourRankThreeHecke.mulLin, shift]
    linarith

theorem Mountain.mulQuad {m : ℕ} {a : ℕ → R} {c : R} (hc : 2 ≤ c)
    (h : Mountain m a) : Mountain (m + 2) (mulQuad c a) where
  zero := by simp [QOU.BraidsAndKnots.ColourRankThreeHecke.mulQuad, shift, h.zero]
  top := by
    simp [QOU.BraidsAndKnots.ColourRankThreeHecke.mulQuad, shift,
      h.vanish (m + 2) (by omega), h.vanish (m + 1) (by omega), h.top]
  vanish k hk := by
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
    simp [QOU.BraidsAndKnots.ColourRankThreeHecke.mulQuad, shift,
      h.vanish (j + 2) (by omega), h.vanish (j + 1) (by omega), h.vanish j (by omega)]
  interior k hk0 hk := by
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    have h1 := h.one_le (k := j) (by omega)
    have h2 := h.nonneg (j + 1)
    have h3 := h.shift_nonneg j
    show 2 ≤ a (j + 1) + c * a j + shift a j
    nlinarith

/-- Weak form of Gurevich–Saponov Prop. 3: a factored series is a mountain. -/
theorem Factored.mountain {m : ℕ} {a : ℕ → R} (h : Factored m a) : Mountain m a := by
  induction h with
  | unit => exact mountain_unit
  | lin _ ih => exact ih.mulLin
  | quad hc _ ih => exact ih.mulQuad hc

/-- **Hecke version of `C(k,3) = 1 ⇔ k = 3`.** If the exterior series of an
even skew-invertible Hecke symmetry has Hecke rank `m` and `dim Λ³ = 1`, then
`m = 3`. The conclusion concerns the Hecke rank, not `dim W`. -/
theorem hecke_rank_eq_three_of_volume {m : ℕ} {a : ℕ → R} (h : Factored m a)
    (h3 : a 3 = 1) : m = 3 := by
  have hm := h.mountain
  rcases lt_trichotomy m 3 with hlt | heq | hgt
  · rw [hm.vanish 3 hlt] at h3; exact absurd h3 zero_ne_one
  · exact heq
  · have := hm.interior 3 (by norm_num) hgt; rw [h3] at this; norm_num at this

/-- Conversely, Hecke rank three gives `dim Λ³ = 1` and `Λ⁴ = 0`. -/
theorem volume_of_hecke_rank_three {a : ℕ → R} (h : Factored 3 a) :
    a 3 = 1 ∧ a 4 = 0 :=
  ⟨h.mountain.top, h.mountain.vanish 4 (by norm_num)⟩

/-- The fibre dimension is at least the Hecke rank: `(m : R) ≤ dim Λ¹`. -/
theorem Factored.degree_le_one {m : ℕ} {a : ℕ → R} (h : Factored m a) :
    (m : R) ≤ a 1 := by
  induction h with
  | unit => simp [unitSeries]
  | @lin m a h ih =>
    have := h.mountain.zero
    simp only [mulLin, shift]; push_cast; linarith
  | @quad m a c hc h ih =>
    have := h.mountain.zero
    simp only [mulQuad, shift]; push_cast; nlinarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Pascal's rule as a series identity: multiplying the binomial row `m` by `1 + t` gives row `m + 1`. -/
theorem mulLin_choose (m k : ℕ) :
    mulLin (fun j => ((m.choose j : ℕ) : R)) k = (((m + 1).choose k : ℕ) : R) := by
  cases k with
  | zero => simp [mulLin, shift]
  | succ j =>
    simp only [mulLin, shift]
    rw [Nat.choose_succ_succ']; push_cast; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- At `c = 2` the quadratic factor is `(1 + t)²`. -/
theorem mulQuad_two (a : ℕ → R) (k : ℕ) : mulQuad 2 a k = mulLin (mulLin a) k := by
  rcases k with _ | _ | j
  · simp [mulQuad, mulLin, shift]
  · simp [mulQuad, mulLin, shift]; ring
  · simp only [mulQuad, mulLin, shift]; ring

/-- **Fibre dimension equal to the Hecke rank makes the exterior series
classical.** If `dim Λ¹ = m`, every quadratic factor has `c = 2`, so
`P₋(t) = (1 + t)^m` and `dim Λᵏ = C(m, k)`. Only then does the classical count
`C(k, 3) = 1 ⇔ k = 3` (Bourbaki, `ColourVolumeFormStrandCount`) apply to the
Hecke exterior powers. -/
theorem Factored.choose_of_one_eq {m : ℕ} {a : ℕ → R} (h : Factored m a)
    (h1 : a 1 = m) (k : ℕ) : a k = ((m.choose k : ℕ) : R) := by
  induction h generalizing k with
  | unit => simp [unitSeries] at h1 ⊢; rcases k with _ | k <;> simp
  | @lin m a h ih =>
    have h0 := h.mountain.zero
    have ha1 : a 1 = m := by
      simp only [mulLin, shift] at h1; push_cast at h1; linarith
    rw [← mulLin_choose m k]
    simp only [mulLin]
    cases k with
    | zero => simp [shift, ih ha1 0]
    | succ j => simp only [shift]; rw [ih ha1 (j + 1), ih ha1 j]
  | @quad m a c hc h ih =>
    have h0 := h.mountain.zero
    have hle := h.degree_le_one
    simp only [mulQuad, shift] at h1; push_cast at h1
    have ha1 : a 1 = m := by nlinarith
    have hc2 : c = 2 := by nlinarith
    subst hc2
    have e : ∀ j, a j = ((m.choose j : ℕ) : R) := fun j => ih ha1 j
    have hfun : a = fun j => ((m.choose j : ℕ) : R) := funext e
    rw [mulQuad_two, hfun, show m + 2 = m + 1 + 1 from rfl]
    have : mulLin (fun j => ((m.choose j : ℕ) : R)) = fun j => (((m + 1).choose j : ℕ) : R) :=
      funext (mulLin_choose m)
    rw [this, mulLin_choose]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The Hecke-rank-three exterior series `1 + d t + d t² + t³` is
`(1 + t)(1 + (d - 1) t + t²)`. -/
theorem lambda_series_factor (d t : R) :
    1 + d * t + d * t ^ 2 + t ^ 3 = (1 + t) * (1 + (d - 1) * t + t ^ 2) := by
  ring

/-- With Hecke rank three, the fibre dimension of `W` is at least three. -/
theorem three_le_dim_of_hecke_rank_three {a : ℕ → R} (h : Factored 3 a) :
    3 ≤ a 1 := by
  have := h.degree_le_one; push_cast at this; exact this

end Series

section Growth

/-- The symmetric ranks `h k = dim Sym^k W` of a Hecke symmetry with exterior
series `1 + d t + d t² + t³`, as fixed by the Koszul identity
`P₊(t) P₋(−t) = 1`. -/
structure ColourSymRanks (d : ℤ) (h : ℕ → ℤ) : Prop where
  zero : h 0 = 1
  one : h 1 = d
  two : h 2 = d * d - d
  step : ∀ k, h (k + 3) = d * h (k + 2) - d * h (k + 1) + h k

/-- Polynomial growth: some `C` and `m` bound every rank by `C (k + 1)^m`. -/
def PolyBounded (h : ℕ → ℤ) : Prop :=
  ∃ C m : ℕ, ∀ k, h k ≤ (C : ℤ) * ((k : ℤ) + 1) ^ m

variable {d : ℤ} {h : ℕ → ℤ}

/-- At `d = 3` the symmetric ranks are the classical ones,
`2 · dim Sym^k W = (k + 1)(k + 2)`. -/
theorem sym_three (hs : ColourSymRanks 3 h) (k : ℕ) :
    2 * h k = ((k : ℤ) + 1) * ((k : ℤ) + 2) := by
  have key : ∀ k : ℕ, 2 * h k = ((k : ℤ) + 1) * ((k : ℤ) + 2) ∧
      2 * h (k + 1) = ((k : ℤ) + 2) * ((k : ℤ) + 3) ∧
      2 * h (k + 2) = ((k : ℤ) + 3) * ((k : ℤ) + 4) := by
    intro k
    induction k with
    | zero => refine ⟨?_, ?_, ?_⟩ <;> simp [hs.zero, hs.one, hs.two]
    | succ j ih =>
      obtain ⟨a, b, c⟩ := ih
      refine ⟨by push_cast; linarith, by push_cast; linarith, ?_⟩
      rw [hs.step j]; push_cast; nlinarith
  exact (key k).1

/-- The first differences `g k = h (k+1) - h k` satisfy
`g (k+2) = (d - 1) g (k+1) - g k`, and for `d ≥ 4` each at least doubles. -/
theorem diff_double_of_four_le (hs : ColourSymRanks d h) (hd : 4 ≤ d) (k : ℕ) :
    0 < h (k + 1) - h k ∧ 2 * (h (k + 1) - h k) ≤ h (k + 2) - h (k + 1) := by
  induction k with
  | zero =>
    rw [hs.zero, hs.one, hs.two]; constructor <;> nlinarith
  | succ j ih =>
    obtain ⟨hpos, hdbl⟩ := ih
    refine ⟨by linarith, ?_⟩
    have hst := hs.step j
    have e : j + 1 + 2 = j + 3 := rfl
    rw [e, hst]
    nlinarith

/-- For `d ≥ 4` the symmetric ranks grow at least like `2 ^ k`. -/
theorem two_pow_le_sym_of_four_le (hs : ColourSymRanks d h) (hd : 4 ≤ d) (k : ℕ) :
    (2 : ℤ) ^ k ≤ h k ∧ (2 : ℤ) ^ k ≤ h (k + 1) - h k := by
  induction k with
  | zero => rw [hs.zero, hs.one]; exact ⟨by norm_num, by norm_num; linarith⟩
  | succ j ih =>
    obtain ⟨a, b⟩ := ih
    have := (diff_double_of_four_le hs hd j).2
    rw [pow_succ]; constructor <;> linarith

/-- An affine function of `t` is eventually below `2 ^ t`
(same as `FibreRankGrowth.exists_affine_lt_two_pow`). -/
theorem exists_affine_lt_two_pow (a b : ℕ) : ∃ t : ℕ, a + b * t < 2 ^ t := by
  set s := a + 2 * b + 1 with hs
  refine ⟨2 * s, ?_⟩
  have h1 : s < 2 ^ s := Nat.lt_two_pow_self
  have h2 : 2 ^ (2 * s) = 2 ^ s * 2 ^ s := by rw [two_mul, pow_add]
  rw [h2]
  have h3 : (s + 1) * (s + 1) ≤ 2 ^ s * 2 ^ s := Nat.mul_le_mul h1 h1
  nlinarith

/-- Every polynomial bound `C (k + 1)^m` is beaten by `2 ^ k` at some `k`
(same as `FibreRankGrowth.exists_poly_lt_two_pow`). -/
theorem exists_poly_lt_two_pow (C m : ℕ) : ∃ k : ℕ, C * (k + 1) ^ m < 2 ^ k := by
  obtain ⟨t, ht⟩ := exists_affine_lt_two_pow (C + 1) m
  have hpos : 0 < 2 ^ t := Nat.pos_of_ne_zero (by positivity)
  refine ⟨2 ^ t - 1, ?_⟩
  have hk : 2 ^ t - 1 + 1 = 2 ^ t := Nat.sub_add_cancel hpos
  rw [hk, ← pow_mul]
  have hC : C < 2 ^ C := Nat.lt_two_pow_self
  have hle : C + t * m ≤ 2 ^ t - 1 := by
    have : C + t * m < 2 ^ t := by nlinarith
    omega
  calc C * 2 ^ (t * m) < 2 ^ C * 2 ^ (t * m) :=
        Nat.mul_lt_mul_of_pos_right hC (by positivity)
    _ = 2 ^ (C + t * m) := by rw [pow_add]
    _ ≤ 2 ^ (2 ^ t - 1) := Nat.pow_le_pow_right (by norm_num) hle

/-- At `d = 3` the symmetric ranks are polynomially bounded (by `(k+1)^2`). -/
theorem polyBounded_of_three (hs : ColourSymRanks 3 h) : PolyBounded h :=
  ⟨1, 2, fun k => by
    have := sym_three hs k
    have hk : (0 : ℤ) ≤ k := by positivity
    push_cast; nlinarith⟩

/-- **Fibre dimension three from polynomial growth.** If the Hecke rank is
three, so that `d ≥ 3` (`three_le_dim_of_hecke_rank_three`), and the symmetric
ranks of `W` grow polynomially, then `dim W = 3`. -/
theorem eq_three_of_polyBounded (hs : ColourSymRanks d h) (hd : 3 ≤ d)
    (hpoly : PolyBounded h) : d = 3 := by
  by_contra hne
  have h4 : 4 ≤ d := by omega
  obtain ⟨C, m, hb⟩ := hpoly
  obtain ⟨k, hk⟩ := exists_poly_lt_two_pow C m
  have hlow := (two_pow_le_sym_of_four_le hs h4 k).1
  have hup := hb k
  have hk' : ((C : ℤ) * ((k : ℤ) + 1) ^ m) < (2 : ℤ) ^ k := by exact_mod_cast hk
  linarith

/-- For `d ≥ 3`, polynomial growth of `dim Sym^k W` holds exactly at `d = 3`. -/
theorem polyBounded_iff_eq_three (hs : ColourSymRanks d h) (hd : 3 ≤ d) :
    PolyBounded h ↔ d = 3 := by
  refine ⟨eq_three_of_polyBounded hs hd, ?_⟩
  rintro rfl
  exact polyBounded_of_three hs

/-- The symmetric-rank sequence for any `d`: the Koszul data alone do not
select `d`. -/
def symRanks (d : ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => d
  | 2 => d * d - d
  | k + 3 => d * symRanks d (k + 2) - d * symRanks d (k + 1) + symRanks d k

theorem symRanks_spec (d : ℤ) : ColourSymRanks d (symRanks d) where
  zero := rfl
  one := rfl
  two := rfl
  step _ := rfl

/-- At `d = 4` the Koszul data are consistent and the growth hypothesis fails:
the categorical data allow it, only growth excludes it. -/
theorem symRanks_four_not_polyBounded : ¬ PolyBounded (symRanks 4) := by
  intro hp
  have := eq_three_of_polyBounded (symRanks_spec 4) (by norm_num) hp
  norm_num at this

end Growth

end QOU.BraidsAndKnots.ColourRankThreeHecke
