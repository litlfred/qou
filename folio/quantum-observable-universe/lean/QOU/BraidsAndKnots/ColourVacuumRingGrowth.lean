import Mathlib.Tactic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import QOU.BraidsAndKnots.FibreRankGrowth

/-!
# Colour rank three from the colour vacuum ring

Let `W` be the colour object with `τ(W) ≅ Rⁿ` free of rank `n`, and let
`w ∈ τ(W)^{⊗3}` be the image of its degree-three volume form. The colour
vacuum ring is the derivation-quotient algebra (Dubois-Violette, *Multilinear
forms and graded algebras*; Bocklandt–Schedler–Wemyss, *Superpotentials and
higher order derivations*)

  `A_w = R⟨τ(W)⟩ / (∂₁ w, …, ∂ₙ w)`,

one quadratic relation for each generator. When `A_w` is Koszul and
Artin–Schelter regular of global dimension three (Artin–Schelter, *Graded
algebras of global dimension 3*), its Hilbert series is

  `1 / (1 − n t + n t² − t³) = 1 / ((1 − t)(1 − (n − 1) t + t²))`.

That identity is the named hypothesis `CubicHilbert` (no instance here, as
for `CupHilbert` in `VacuumRingCupHilbert`). Its first difference is the
quadratic (cup) Hilbert recurrence with `m = n − 1`, so the rank-two result
of `FibreRankGrowth` transfers.

Results, over `ℤ`, with no `q`, no field and no real numbers:

* `diff_fibreRanks` : the first differences `a k − a (k − 1)` satisfy
  `FibreRanks (n − 1)`;
* `three_le_of_generated` : non-negative ranks of an algebra generated in
  degree one (a zero graded piece stays zero) force `3 ≤ n`; for `n ≤ 2`
  the ranks reach `0` and later turn positive again;
* `two_mul_eq_of_three` : at `n = 3`, `2 a k = (k + 1)(k + 2)`, the ranks of
  the polynomial ring in three variables;
* `two_pow_le_of_four_le` : for `n ≥ 4`, `2 ^ k ≤ a k`;
* `polyBounded_iff_eq_three` and `subexp_iff_eq_three` : for non-negative
  ranks generated in degree one, polynomial growth, and already the weaker
  "some `a k < 2 ^ k`", each hold exactly when `n = 3`.

The second form is the one a Noetherian ring supplies: a locally finite
connected graded Noetherian algebra has subexponential growth (Stephenson–
Zhang, *Growth of graded Noetherian rings*, cited, not formalised), so it
cannot have `2 ^ k ≤ a k` for every `k`.
-/

namespace QOU.BraidsAndKnots.ColourVacuumRingGrowth

open QOU.BraidsAndKnots.FibreRankGrowth

/-- **Named hypothesis (Koszul AS-regular colour vacuum ring).** The graded
ranks `a k` of `R⟨τ(W)⟩/(∂w)` satisfy
`(Σ a_k t^k)(1 − n t + n t² − t³) = 1`, coefficientwise. -/
structure CubicHilbert (n : ℤ) (a : ℕ → ℤ) : Prop where
  zero : a 0 = 1
  one : a 1 = n
  two : a 2 = n ^ 2 - n
  step : ∀ k, a (k + 3) = n * a (k + 2) - n * a (k + 1) + a k

/-- Generated in degree one: `A_{k+1} = A_1 · A_k`, so a zero graded piece
forces the next one to be zero. -/
def GeneratedInDegreeOne (a : ℕ → ℤ) : Prop :=
  ∀ k, a k = 0 → a (k + 1) = 0

/-- First differences: `δ a 0 = a 0`, `δ a (k + 1) = a (k + 1) − a k`. -/
def diff (a : ℕ → ℤ) : ℕ → ℤ
  | 0 => a 0
  | k + 1 => a (k + 1) - a k

variable {n : ℤ} {a : ℕ → ℤ}

/-- **The factor `1/(1 − t)`.** The first differences of the cubic ranks are
the quadratic (cup) ranks with `m = n − 1`. -/
theorem diff_fibreRanks (h : CubicHilbert n a) : FibreRanks (n - 1) (diff a) where
  zero := by simp [diff, h.zero]
  one := by simp [diff, h.zero, h.one]
  step k := by
    cases k with
    | zero => simp [diff, h.zero, h.one, h.two]; ring
    | succ j =>
      show a (j + 3) - a (j + 2) = (n - 1) * (a (j + 2) - a (j + 1)) - (a (j + 1) - a j)
      rw [h.step j]; ring

/-- Each rank is the previous one plus a difference. -/
theorem eq_add_diff (a : ℕ → ℤ) (k : ℕ) : a (k + 1) = a k + diff a (k + 1) := by
  simp [diff]

/-- Non-negative ranks of an algebra generated in degree one force `3 ≤ n`.
For `n < 0`, `a 1 < 0`; for `n = 0`, `a 1 = 0` but `a 3 = 1`; for `n = 1`,
`a 3 = 0` but `a 4 = 1`; for `n = 2`, `a 5 = 0` but `a 6 = 1`. -/
theorem three_le_of_generated (h : CubicHilbert n a) (hd : ∀ k, 0 ≤ a k)
    (hg : GeneratedInDegreeOne a) : 3 ≤ n := by
  have h1 := h.one
  have h2 := h.two
  have h3 := h.step 0
  have h4 := h.step 1
  have h5 := h.step 2
  have h6 := h.step 3
  simp only [h.zero] at h3
  by_contra hn
  have hn0 : 0 ≤ n := by have := hd 1; omega
  have hcases : n = 0 ∨ n = 1 ∨ n = 2 := by omega
  rcases hcases with rfl | rfl | rfl
  · have ha1 : a 1 = 0 := by rw [h1]
    have ha2 := hg 1 ha1
    have ha3 := hg 2 ha2
    rw [h3] at ha3; norm_num at ha3
  · have ha2 : a 2 = 0 := by rw [h2]; norm_num
    have ha3 : a 3 = 0 := hg 2 ha2
    have ha4 := hg 3 ha3
    rw [h4, ha3, ha2, h1] at ha4; norm_num at ha4
  · have ha2 : a 2 = 2 := by rw [h2]; norm_num
    have ha3 : a 3 = 1 := by rw [h3, ha2, h1]; norm_num
    have ha4 : a 4 = 0 := by rw [h4, ha3, ha2, h1]; norm_num
    have ha5 : a 5 = 0 := by rw [h5, ha4, ha3, ha2]; norm_num
    have ha6 := hg 5 ha5
    rw [h6, ha5, ha4, ha3] at ha6; norm_num at ha6

/-- At `n = 3` the ranks are those of the polynomial ring in three variables:
`2 a k = (k + 1)(k + 2)`. -/
theorem two_mul_eq_of_three (h : CubicHilbert 3 a) (k : ℕ) :
    2 * a k = ((k : ℤ) + 1) * ((k : ℤ) + 2) := by
  have hδ := diff_fibreRanks h
  norm_num at hδ
  induction k with
  | zero => rw [h.zero]; norm_num
  | succ j ih =>
    rw [eq_add_diff a, mul_add, ih, eq_succ_of_two hδ (j + 1)]
    push_cast; ring

/-- At `n = 3` the ranks are bounded by `(k + 1)²`. -/
theorem polyBounded_of_three (h : CubicHilbert 3 a) : PolyBounded a := by
  refine ⟨1, 2, fun k => ?_⟩
  have := two_mul_eq_of_three h k
  have hk : (0 : ℤ) ≤ k := by positivity
  push_cast
  nlinarith

/-- For `n ≥ 4` and non-negative ranks, `2 ^ k ≤ a k`. -/
theorem two_pow_le_of_four_le (h : CubicHilbert n a) (hd : ∀ k, 0 ≤ a k)
    (hn : 4 ≤ n) (k : ℕ) : (2 : ℤ) ^ k ≤ a k := by
  have hδ := diff_fibreRanks h
  have hm : 3 ≤ n - 1 := by omega
  cases k with
  | zero => rw [h.zero]; norm_num
  | succ j =>
    rw [eq_add_diff a]
    have := two_pow_le_of_three_le hδ hm (j + 1)
    have := hd j
    linarith

/-- **Colour rank three from growth.** For non-negative ranks of an algebra
generated in degree one, polynomial growth holds exactly when `n = 3`. -/
theorem polyBounded_iff_eq_three (h : CubicHilbert n a) (hd : ∀ k, 0 ≤ a k)
    (hg : GeneratedInDegreeOne a) : PolyBounded a ↔ n = 3 := by
  constructor
  · rintro ⟨C, m, hb⟩
    have h3 := three_le_of_generated h hd hg
    by_contra hne
    obtain ⟨k, hk⟩ := exists_poly_lt_two_pow C m
    have hlow := two_pow_le_of_four_le h hd (by omega) k
    have hk' : ((C : ℤ) * ((k : ℤ) + 1) ^ m) < (2 : ℤ) ^ k := by exact_mod_cast hk
    linarith [hb k]
  · rintro rfl
    exact polyBounded_of_three h

/-- Subexponential in the weakest sense: the ranks are not all at least `2 ^ k`. -/
def NotTwoPowGrowth (a : ℕ → ℤ) : Prop :=
  ∃ k, a k < (2 : ℤ) ^ k

/-- **Colour rank three from subexponential growth.** The hypothesis is the
one Stephenson–Zhang derive from the Noetherian property. -/
theorem subexp_iff_eq_three (h : CubicHilbert n a) (hd : ∀ k, 0 ≤ a k)
    (hg : GeneratedInDegreeOne a) : NotTwoPowGrowth a ↔ n = 3 := by
  constructor
  · rintro ⟨k, hk⟩
    have h3 := three_le_of_generated h hd hg
    by_contra hne
    have := two_pow_le_of_four_le h hd (by omega) k
    linarith
  · rintro rfl
    refine ⟨4, ?_⟩
    have := two_mul_eq_of_three h 4
    norm_num at this ⊢
    linarith

/-! ### The same weakening for the cup (weak) vacuum ring

Stephenson–Zhang subexponential growth already fixes the weak rank: the
polynomial-growth hypothesis of `FibreRankGrowth` can be replaced by the
weaker one, so condition 3(b) gives `n = 2` through a cited theorem about
Noetherian rings, with no growth premise of its own. -/

/-- For non-negative cup ranks, "some `d k < 2 ^ k`" holds exactly at `n = 2`. -/
theorem cup_subexp_iff_eq_two {d : ℕ → ℤ} (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    NotTwoPowGrowth d ↔ n = 2 := by
  constructor
  · rintro ⟨k, hk⟩
    have h2 := two_le_of_nonneg h hd
    by_contra hne
    have := two_pow_le_of_three_le h (by omega) k
    linarith
  · rintro rfl
    refine ⟨2, ?_⟩
    rw [eq_succ_of_two h 2]; norm_num

/-! ### The Hilbert identity from the Koszul resolution

Dubois-Violette (`dubois-violette2007-multilinear`, Theorem 5 and eq. (16)): a
connected graded algebra generated in degree one, of global dimension three and
Gorenstein, is `A(w, 2)` for a 3-regular trilinear form `w`, and is Koszul with
resolution of the trivial module

  `0 → A ⊗ w → A ⊗ R → A ⊗ E → A → K → 0`,

`E = A₁` of dimension `n`, `R` the `n` relations, `w` one-dimensional. In
degree `k` this is an exact sequence of finite-dimensional spaces of
dimensions `a (k−3), n a (k−2), n a (k−1), a k` and `δ_{k0}`. Its Euler
characteristic is the Hilbert identity: `CubicHilbert` is a consequence of
"Koszul, global dimension three, Gorenstein", which is what we now prove. The
dimension count (rank–nullity at each map) is over a field `K`, as in the
source; the result it outputs is the integer recurrence. -/

section Koszul

/-- Shifted rank: `a (k − j)` for `j ≤ k`, and `0` in negative degree. -/
def shiftRank (a : ℕ → ℕ) (j k : ℕ) : ℕ := if j ≤ k then a (k - j) else 0

/-- **Euler characteristic of the Koszul resolution** (Dubois-Violette,
eq. (16): Koszul, global dimension three, Gorenstein). In degree `k` the
resolution `0 → A ⊗ w → A ⊗ R → A ⊗ E → A → R → 0` has ranks
`a (k−3), n a (k−2), n a (k−1), a k, δ_{k0}` and alternating sum zero. Over a
field the identity is rank–nullity at each map, degree by degree; only these
integers are used here. -/
def KoszulEuler3 (n : ℕ) (a : ℕ → ℕ) : Prop :=
  ∀ k, (a k : ℤ) - (n * shiftRank a 1 k : ℕ) + (n * shiftRank a 2 k : ℕ) - (shiftRank a 3 k : ℕ)
    = ((if k = 0 then 1 else 0 : ℕ) : ℤ)

/-- **The Hilbert identity is the Euler characteristic of the Koszul
resolution.** -/
theorem cubicHilbert_of_koszul {n : ℕ} {a : ℕ → ℕ} (E : KoszulEuler3 n a) :
    CubicHilbert (n : ℤ) (fun k => (a k : ℤ)) := by
  have E0 := E 0
  have E1 := E 1
  have E2 := E 2
  simp [shiftRank] at E0 E1 E2
  refine ⟨by simpa using E0, ?_, ?_, fun k => ?_⟩
  · rw [E0] at E1; push_cast at E1 ⊢; linarith
  · rw [E0] at E1 E2
    push_cast at E1 E2 ⊢
    have h1 : (a 1 : ℤ) = n := by linarith
    rw [h1] at E2; linarith
  · have Ek := E (k + 3)
    simp only [shiftRank, show 3 ≤ k + 3 by omega, show 2 ≤ k + 3 by omega,
      show 1 ≤ k + 3 by omega, if_true, show k + 3 - 3 = k by omega,
      show k + 3 - 2 = k + 1 by omega, show k + 3 - 1 = k + 2 by omega,
      show k + 3 ≠ 0 by omega, if_false] at Ek
    push_cast at Ek ⊢
    linarith

/-- **Colour rank three from the Koszul resolution and subexponential
growth**, for an algebra generated in degree one. -/
theorem eq_three_of_koszul {n : ℕ} {a : ℕ → ℕ} (E : KoszulEuler3 n a)
    (hg : GeneratedInDegreeOne (fun k => (a k : ℤ)))
    (hsub : NotTwoPowGrowth (fun k => (a k : ℤ))) : n = 3 := by
  have := (subexp_iff_eq_three (cubicHilbert_of_koszul E) (fun k => by positivity) hg).1 hsub
  exact_mod_cast this

end Koszul

/-! ### Hecke symmetries: the Koszul identity from the braided exterior algebra

For a Hecke symmetry `c` on `τ(W)` (`(c − q)(c + 1) = 0`), the braided
symmetric and exterior algebras `S_c` and `Λ_c` are Koszul dual, so
`H_S(t) · P_Λ(−t) = 1` (Gurevich; Hai, *Poincaré series of quantum spaces
associated to Hecke operators*, Acta Math. Vietnam. 24 (1999)). `c` is *even of
rank r* when `Λ_c` stops at degree `r` with `Λ_c^r` of rank one: for the colour
object that is the volume form `Λ³W ≅ 𝟙`. Dung–Hai (*On the Poincaré series of
quadratic algebras associated to Hecke symmetries*, IMRN 2003, Theorem 3.1)
prove `P_Λ` is reciprocal, so at rank three `P_Λ(t) = 1 + n t + n t² + t³` with
`n = rank τ(W)`. The Koszul identity is then `KoszulEuler3`, so `S_c` has the
colour Hilbert series and, if Noetherian, `n = 3`. By Hai (*On matrix quantum
groups of type Aₙ*, Theorem 3.2.1) the comodules of an even Hecke symmetry of
rank `r` form, as a braided category, the representations of `GL_q(r)`. At rank
two the same identity is `1/(1 − n t + t²)`, the cup algebras of condition 3(b)
(Gurevich's even rank-two Hecke symmetries exist in every dimension `n ≥ 2`). -/

section Hecke

/-- The Koszul identity `H_S(t) · P_Λ(−t) = 1` for `P_Λ = 1 + n t + m t² + t³`. -/
def HeckeKoszul3 (n m : ℤ) (a : ℕ → ℤ) : Prop :=
  a 0 = 1 ∧ a 1 - n * a 0 = 0 ∧ a 2 - n * a 1 + m * a 0 = 0 ∧
    ∀ k, a (k + 3) - n * a (k + 2) + m * a (k + 1) - a k = 0

/-- **Reciprocity gives the colour Hilbert series.** With `m = n`
(Dung–Hai reciprocity at rank three) the Koszul identity is `CubicHilbert`. -/
theorem cubicHilbert_of_heckeKoszul3 {n : ℤ} {a : ℕ → ℤ} (h : HeckeKoszul3 n n a) :
    CubicHilbert n a := by
  obtain ⟨h0, h1, h2, h3⟩ := h
  refine ⟨h0, ?_, ?_, fun k => ?_⟩
  · rw [h0] at h1; linarith
  · rw [h0] at h1 h2
    have : a 1 = n := by linarith
    rw [this] at h2; nlinarith
  · have := h3 k; linarith

/-- **Even Hecke symmetry of rank three, Noetherian, generated in degree one:
the colour rank is three.** -/
theorem eq_three_of_hecke {n : ℤ} {a : ℕ → ℤ} (h : HeckeKoszul3 n n a) (hd : ∀ k, 0 ≤ a k)
    (hg : GeneratedInDegreeOne a) (hsub : NotTwoPowGrowth a) : n = 3 :=
  (subexp_iff_eq_three (cubicHilbert_of_heckeKoszul3 h) hd hg).1 hsub

/-- The rank-two Koszul identity for `P_Λ = 1 + n t + t²`. -/
def HeckeKoszul2 (n : ℤ) (a : ℕ → ℤ) : Prop :=
  a 0 = 1 ∧ a 1 - n * a 0 = 0 ∧ ∀ k, a (k + 2) - n * a (k + 1) + a k = 0

/-- **At rank two the Hecke identity is the cup recurrence** of condition 3(b). -/
theorem fibreRanks_of_heckeKoszul2 {n : ℤ} {a : ℕ → ℤ} (h : HeckeKoszul2 n a) :
    FibreRanks n a := by
  obtain ⟨h0, h1, h2⟩ := h
  refine ⟨h0, ?_, fun k => ?_⟩
  · rw [h0] at h1; linarith
  · have := h2 k; linarith

end Hecke

/-! ### Rank `≥ 4` is excluded without Koszulity

In any quadratic algebra `A = T(E)/(R)` with `dim E = n` and `dim R = r`,
degree `k + 2` is `E ⊗ A_{k+1}` modulo the image of `R ⊗ A_k` (relations at
the left end). So `a (k+2) ≥ n a (k+1) − r a k`, the Golod–Shafarevich count.
For the colour ring `r = n`; at `n ≥ 4` this alone gives `a k ≥ 2 ^ k`, so
Noetherian (via Stephenson–Zhang) excludes every rank `≥ 4` with no Koszul
premise. -/

section GolodShafarevich

/-- **Quadratic presentation with `n` generators and `n` relations**, as the
rank count it gives: degree `k + 2` is `E ⊗ A_{k+1}` modulo the image of
`R ⊗ A_k`, so `n a (k+1) − n a k ≤ a (k+2)`. Over a field this is
rank–nullity for the quotient map in each degree. -/
def QuadraticPresentation (n : ℕ) (a : ℕ → ℕ) : Prop :=
  a 0 = 1 ∧ a 1 = n ∧ ∀ k, ((n * a (k + 1) : ℕ) : ℤ) - (n * a k : ℕ) ≤ a (k + 2)

/-- **Golod–Shafarevich count:** with `n ≥ 4` generators and `n` quadratic
relations, `2 ^ k ≤ a k`. No Koszul or Gorenstein premise. -/
theorem two_pow_le_of_presentation {n : ℕ} {a : ℕ → ℕ} (h : QuadraticPresentation n a)
    (hn : 4 ≤ n) (k : ℕ) : 2 ^ k ≤ a k := by
  obtain ⟨h0, h1, hp⟩ := h
  have key : ∀ k, 2 ^ k ≤ a k ∧ 2 * a k ≤ a (k + 1) := by
    intro k
    induction k with
    | zero => rw [h0, h1]; omega
    | succ j ih =>
      obtain ⟨hpow, hdbl⟩ := ih
      refine ⟨by rw [pow_succ]; omega, ?_⟩
      have hb := hp j
      push_cast at hb
      have hn' : (4 : ℤ) ≤ n := by exact_mod_cast hn
      have hd : (2 : ℤ) * a j ≤ a (j + 1) := by exact_mod_cast hdbl
      have ha : (0 : ℤ) ≤ a j := by positivity
      have : (2 : ℤ) * a (j + 1) ≤ a (j + 2) := by nlinarith
      exact_mod_cast this
  exact (key k).1

/-- Hence, under subexponential growth, the rank is at most three. -/
theorem le_three_of_presentation {n : ℕ} {a : ℕ → ℕ} (h : QuadraticPresentation n a)
    (hsub : NotTwoPowGrowth (fun k => (a k : ℤ))) : n ≤ 3 := by
  obtain ⟨k, hk⟩ := hsub
  by_contra hn
  have := two_pow_le_of_presentation h (by omega) k
  have : ((2 : ℕ) ^ k : ℤ) ≤ a k := by exact_mod_cast this
  push_cast at this
  linarith

/-- **Golod–Shafarevich, general form.** `d ≥ 4` generators and `r` quadratic
relations with `4 r ≤ d²` (the quadratic `1 − d t + r t²` has a real root
below `1`) force `2 ^ k ≤ a k`. The inductive step is `d a k ≤ 2 a (k+1)`. -/
theorem two_pow_le_of_gs {d r : ℕ} {a : ℕ → ℕ} (h0 : a 0 = 1) (h1 : a 1 = d)
    (hp : ∀ k, ((d * a (k + 1) : ℕ) : ℤ) - (r * a k : ℕ) ≤ a (k + 2))
    (hd : 4 ≤ d) (hr : 4 * r ≤ d ^ 2) (k : ℕ) : 2 ^ k ≤ a k := by
  have key : ∀ k, (d : ℤ) * a k ≤ 2 * a (k + 1) := by
    intro k
    induction k with
    | zero => rw [h0, h1]; push_cast; linarith
    | succ j ih =>
      have hb := hp j
      push_cast at hb
      have hr' : (4 : ℤ) * r ≤ (d : ℤ) ^ 2 := by exact_mod_cast hr
      have hd' : (4 : ℤ) ≤ d := by exact_mod_cast hd
      have ha : (0 : ℤ) ≤ a j := by positivity
      have hr0 : (0 : ℤ) ≤ r := by positivity
      have ha1 : (0 : ℤ) ≤ a (j + 1) := by positivity
      -- d · (2 a(j+2)) ≥ 2 d² a(j+1) − 2 r (d a j) ≥ 2 d² a(j+1) − 4 r a(j+1) ≥ d² a(j+1)
      have h2 : (d : ℤ) * (2 * a (j + 2)) ≥ (d : ℤ) * (d * a (j + 1)) := by
        have e1 : (d : ℤ) * (2 * a (j + 2)) ≥ 2 * d * (d * a (j + 1)) - 2 * r * (d * a j) := by
          nlinarith
        have e2 : (2 : ℤ) * r * (d * a j) ≤ 4 * r * a (j + 1) := by nlinarith
        have e3 : (4 : ℤ) * r * a (j + 1) ≤ (d : ℤ) ^ 2 * a (j + 1) := by nlinarith
        nlinarith
      have hdpos : (0 : ℤ) < d := by linarith
      have := le_of_mul_le_mul_left (by linarith [h2] : (d : ℤ) * (d * a (j + 1)) ≤ d * (2 * a (j + 2))) hdpos
      linarith
  have dbl : ∀ k, 2 * a k ≤ a (k + 1) := by
    intro k
    have := key k
    have hd' : (4 : ℤ) ≤ d := by exact_mod_cast hd
    have ha : (0 : ℤ) ≤ a k := by positivity
    have : (2 : ℤ) * a k ≤ a (k + 1) := by nlinarith
    exact_mod_cast this
  induction k with
  | zero => simp [h0]
  | succ j ih => rw [pow_succ]; have := dbl j; omega

/-- **One cup on the coloured strand is not enough.** On `U = V ⊗ W`
(`d = 6`), any quadratic algebra with at most nine relations, in particular
the single relation `η_V ⊗ η_W` or the nine relations `R_V ⊗ (W ⊗ W)` alone,
grows at least like `2 ^ k`, so it is not Noetherian. -/
theorem coloured_strand_two_pow_le {r : ℕ} {a : ℕ → ℕ} (h0 : a 0 = 1) (h1 : a 1 = 6)
    (hp : ∀ k, ((6 * a (k + 1) : ℕ) : ℤ) - (r * a k : ℕ) ≤ a (k + 2)) (hr : r ≤ 9)
    (k : ℕ) : 2 ^ k ≤ a k :=
  two_pow_le_of_gs h0 h1 hp (by norm_num) (by omega) k

/-- **The sum `V ⊕ W` needs crossing relations.** On the five generators of
`V ⊕ W` (`dim V = 2`, `dim W = 3`), at most six quadratic relations force
`2 ^ k ≤ a k` (`4 · 6 ≤ 5²`). So the total coevaluation `η_V + η_W` alone
(one relation), or `η_V` and `η_W` kept apart (two), or these with the three
`∂ᵢ w` (four), gives no Noetherian vacuum ring: at least seven relations, so
some mixing `V`–`W` crossings, are needed (quantum 5-space has ten). -/
theorem sum_strand_two_pow_le {r : ℕ} {a : ℕ → ℕ} (h0 : a 0 = 1) (h1 : a 1 = 5)
    (hp : ∀ k, ((5 * a (k + 1) : ℕ) : ℤ) - (r * a k : ℕ) ≤ a (k + 2)) (hr : r ≤ 6)
    (k : ℕ) : 2 ^ k ≤ a k :=
  two_pow_le_of_gs h0 h1 hp (by norm_num) (by omega) k

/-- With at most six relations on `V ⊕ W`, the ranks are not subexponential in
the weak sense `∃ k, a k < 2 ^ k` used for condition 3(b). -/
theorem sum_strand_not_subexp {r : ℕ} {a : ℕ → ℕ} (h0 : a 0 = 1) (h1 : a 1 = 5)
    (hp : ∀ k, ((5 * a (k + 1) : ℕ) : ℤ) - (r * a k : ℕ) ≤ a (k + 2)) (hr : r ≤ 6) :
    ¬ NotTwoPowGrowth (fun k => (a k : ℤ)) := by
  intro ⟨k, hk⟩
  have := sum_strand_two_pow_le h0 h1 hp hr k
  have : ((2 : ℤ) ^ k) ≤ (a k : ℤ) := by exact_mod_cast this
  linarith

end GolodShafarevich

/-! ### The antisymmetric form `ε` on `R³` is 3-regular

Dubois-Violette, Definitions 2–3 and §6.3: `ε` is preregular (one-site
nondegenerate, cyclic) and satisfies the two-site condition (iii). Over any
commutative ring, with no division. -/

section Epsilon

/-- The Levi-Civita symbol on `Fin 3`. -/
def eps3 (i j k : Fin 3) : ℤ :=
  match i.val, j.val, k.val with
  | 0, 1, 2 => 1 | 1, 2, 0 => 1 | 2, 0, 1 => 1
  | 0, 2, 1 => -1 | 2, 1, 0 => -1 | 1, 0, 2 => -1
  | _, _, _ => 0

/-- Cyclic (twisted cyclic with `Q = 1`). -/
theorem eps3_cyclic (i j k : Fin 3) : eps3 i j k = eps3 k i j := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> rfl

variable {R : Type*} [CommRing R]

/-- One-site nondegenerate. -/
theorem eps3_nondegenerate (X : Fin 3 → R)
    (h : ∀ j k, ∑ i, X i * (eps3 i j k : R) = 0) : X = 0 := by
  have h0 := h 1 2
  have h1 := h 2 0
  have h2 := h 0 1
  simp [Fin.sum_univ_three, eps3] at h0 h1 h2
  funext i; fin_cases i <;> simp [h0, h1, h2]

/-- **Condition (iii):** if `ε(L₀X, Y, Z) = ε(X, L₁Y, Z)` for all `X, Y, Z`, then
`L₀ = L₁` is a scalar. -/
theorem eps3_threeRegular (L₀ L₁ : Fin 3 → Fin 3 → R)
    (h : ∀ i j k, ∑ a, L₀ a i * (eps3 a j k : R) = ∑ b, L₁ b j * (eps3 i b k : R)) :
    L₀ = L₁ ∧ ∀ a b, L₀ a b = if a = b then L₀ 0 0 else 0 := by
  have q000 := h 0 0 0
  have q001 := h 0 0 1
  have q002 := h 0 0 2
  have q010 := h 0 1 0
  have q011 := h 0 1 1
  have q012 := h 0 1 2
  have q020 := h 0 2 0
  have q021 := h 0 2 1
  have q022 := h 0 2 2
  have q100 := h 1 0 0
  have q101 := h 1 0 1
  have q102 := h 1 0 2
  have q110 := h 1 1 0
  have q111 := h 1 1 1
  have q112 := h 1 1 2
  have q120 := h 1 2 0
  have q121 := h 1 2 1
  have q122 := h 1 2 2
  have q200 := h 2 0 0
  have q201 := h 2 0 1
  have q202 := h 2 0 2
  have q210 := h 2 1 0
  have q211 := h 2 1 1
  have q212 := h 2 1 2
  have q220 := h 2 2 0
  have q221 := h 2 2 1
  have q222 := h 2 2 2
  simp [Fin.sum_univ_three, eps3] at q000 q001 q002 q010 q011 q012 q020 q021 q022 q100 q101 q102 q110 q111 q112 q120 q121 q122 q200 q201 q202 q210 q211 q212 q220 q221 q222
  refine ⟨?_, ?_⟩
  · funext a b; fin_cases a <;> fin_cases b <;> simp <;> grind
  · intro a b; fin_cases a <;> fin_cases b <;> simp <;> grind

end Epsilon

/-! ### The q-antisymmetric colour form is 3-regular

The quantum volume form `w_q = Σ_σ (−q)^{ℓ(σ)} x_{σ 0} x_{σ 1} x_{σ 2}` on `R³`
(`ℓ` = number of inversions) has derivation-quotient algebra the quantum
3-space `x_j x_k = q x_k x_j` (`j < k`): its left derivatives are
`∂_i w_q = x_j x_k − q x_k x_j` up to a unit. Over any commutative ring in which `q` is a
unit it is one-site nondegenerate, twisted cyclic with
`Q_w = diag(q², 1, q⁻²)` (Dubois-Violette, Definition 2), and 3-regular
(Definition 3). Quantum 3-space is an iterated Ore extension, hence Noetherian,
and has a PBW basis, hence Koszul (cited), so clause 4 is satisfiable by the
`q`-deformed colour form, not only at `q = 1`. -/

section QEpsilon

variable {R : Type*} [CommRing R]

/-- The `q`-antisymmetric symbol: `(−q)^{ℓ(σ)}` on permutations, `0` otherwise. -/
def epsq (q : R) (i j k : Fin 3) : R :=
  match i.val, j.val, k.val with
  | 0, 1, 2 => 1 | 0, 2, 1 => -q | 1, 0, 2 => -q
  | 1, 2, 0 => q ^ 2 | 2, 0, 1 => q ^ 2 | 2, 1, 0 => -q ^ 3
  | _, _, _ => 0

/-- At `q = 1` it is the Levi-Civita symbol. -/
theorem epsq_one (i j k : Fin 3) : epsq (1 : R) i j k = (eps3 i j k : R) := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [epsq, eps3]

/-- The twist `Q_w = diag(q², 1, q⁻²)`, written with `q⁻¹ = qi`. -/
def twistq (q qi : R) : Fin 3 → R := ![q ^ 2, 1, qi ^ 2]

/-- **Twisted cyclic:** `w_q(X₀, X₁, X₂) = w_q(Q_w X₂, X₀, X₁)` on basis vectors. -/
theorem epsq_twisted_cyclic (q qi : R) (hq : q * qi = 1) (i j k : Fin 3) :
    epsq q i j k = twistq q qi k * epsq q k i j := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [epsq, twistq] <;> grind

/-- **One-site nondegenerate** for `q` a unit. -/
theorem epsq_nondegenerate (q qi : R) (hq : q * qi = 1) (X : Fin 3 → R)
    (h : ∀ j k, ∑ i, X i * epsq q i j k = 0) : X = 0 := by
  have h0 := h 1 2
  have h1 := h 2 0
  have h2 := h 0 1
  simp [Fin.sum_univ_three, epsq] at h0 h1 h2
  funext i; fin_cases i <;> simp
  · exact h0
  · have : X 1 = X 1 * q ^ 2 * qi ^ 2 := by grind
    rw [this, h1]; ring
  · have : X 2 = X 2 * q ^ 2 * qi ^ 2 := by grind
    rw [this, h2]; ring

/-- **Condition (iii)** for `w_q`, `q` a unit: `L₀ = L₁` is a scalar. -/
theorem epsq_threeRegular (q qi : R) (hq : q * qi = 1) (L₀ L₁ : Fin 3 → Fin 3 → R)
    (h : ∀ i j k, ∑ a, L₀ a i * epsq q a j k = ∑ b, L₁ b j * epsq q i b k) :
    L₀ = L₁ ∧ ∀ a b, L₀ a b = if a = b then L₀ 0 0 else 0 := by
  have q000 := h 0 0 0
  have q001 := h 0 0 1
  have q002 := h 0 0 2
  have q010 := h 0 1 0
  have q011 := h 0 1 1
  have q012 := h 0 1 2
  have q020 := h 0 2 0
  have q021 := h 0 2 1
  have q022 := h 0 2 2
  have q100 := h 1 0 0
  have q101 := h 1 0 1
  have q102 := h 1 0 2
  have q110 := h 1 1 0
  have q111 := h 1 1 1
  have q112 := h 1 1 2
  have q120 := h 1 2 0
  have q121 := h 1 2 1
  have q122 := h 1 2 2
  have q200 := h 2 0 0
  have q201 := h 2 0 1
  have q202 := h 2 0 2
  have q210 := h 2 1 0
  have q211 := h 2 1 1
  have q212 := h 2 1 2
  have q220 := h 2 2 0
  have q221 := h 2 2 1
  have q222 := h 2 2 2
  simp [Fin.sum_univ_three, epsq] at q000 q001 q002 q010 q011 q012 q020 q021 q022 q100 q101 q102 q110 q111 q112 q120 q121 q122 q200 q201 q202 q210 q211 q212 q220 q221 q222
  refine ⟨?_, ?_⟩
  · funext a b; fin_cases a <;> fin_cases b <;> simp <;> grind
  · intro a b; fin_cases a <;> fin_cases b <;> simp <;> grind

end QEpsilon

/-! ### Non-self-duality for the symmetry of the colour form at `q = 1`

Bichon–Dubois-Violette (`bichon-dubois-violette2013`, Theorem 5 and §7.1): the
universal Hopf algebra `H(ε)` preserving the volume form `ε` on `R³` has the
coordinate ring of `SL₃` as a quotient. A bilinear form `V ⊗ V → R` colinear
for `H(ε)` is therefore `SL₃`-invariant, in particular invariant under the
elementary transvections `1 + E_{ij}`. Over every commutative ring such a form
on `R³` is zero, while on `R²` the symplectic form survives. So at rank three
the fundamental comodule of the colour form's symmetry is not self-dual; at
rank two it is. This is the classical shadow of clause 3; its transfer to
`Hom(𝟙, W ⊗ W)` in the category is not proved here. -/

section NonSelfDual

variable {R : Type*} [CommRing R] {n : ℕ}

/-- Invariance of a bilinear form `B` under the transvection `x_i ↦ x_i + x_j`
(`g = 1 + E_{ij}`): the entries of `gᵀ B g − B` are
`[a = j] B i b + [b = j] B a i + [a = j][b = j] B i i`, and all vanish. -/
def TransvectionInvariant (B : Fin n → Fin n → R) : Prop :=
  ∀ i j, i ≠ j → ∀ a b, (if a = j then B i b else 0) + (if b = j then B a i else 0) +
    (if a = j ∧ b = j then B i i else 0) = 0

/-- **No invariant pairing at rank `n ≥ 3`**, over any commutative ring. -/
theorem transvectionInvariant_eq_zero (hn : 3 ≤ n) (B : Fin n → Fin n → R)
    (h : TransvectionInvariant B) : B = 0 := by
  funext i b
  obtain ⟨j, hji, hjb⟩ : ∃ j : Fin n, j ≠ i ∧ j ≠ b := by
    by_contra hne
    push_neg at hne
    have hsub : (Finset.univ : Finset (Fin n)) ⊆ {i, b} := by
      intro j _
      by_cases hj : j = i
      · simp [hj]
      · simp [hne j hj]
    have := Finset.card_le_card hsub
    simp at this
    have := Finset.card_le_two (a := i) (b := b)
    omega
  have := h i j (Ne.symm hji) j b
  simp [Ne.symm hjb] at this
  simpa using this

/-- **At rank two the symplectic pairing is invariant**, so the rank-two
fundamental is self-dual. -/
theorem symplectic_transvectionInvariant :
    TransvectionInvariant (n := 2) (fun a b : Fin 2 => (![![0, 1], ![-1, 0]] : Fin 2 → Fin 2 → R) a b) := by
  intro i j hij a b
  fin_cases i <;> fin_cases j <;> simp at hij <;> fin_cases a <;> fin_cases b <;> simp

end NonSelfDual

/-! ### Non-vacuity: the recurrence exists at every `n` -/

/-- The cubic rank sequence, the coefficients of `1/(1 − n t + n t² − t³)`. -/
def cubicRanks (n : ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => n
  | 2 => n ^ 2 - n
  | k + 3 => n * cubicRanks n (k + 2) - n * cubicRanks n (k + 1) + cubicRanks n k

theorem cubicRanks_cubicHilbert (n : ℤ) : CubicHilbert n (cubicRanks n) :=
  ⟨rfl, rfl, rfl, fun _ => rfl⟩

/-- At `n = 3` all hypotheses hold: the ranks are positive, so generation in
degree one holds vacuously, and growth is polynomial. -/
theorem cubicRanks_three_pos (k : ℕ) : 0 < cubicRanks 3 k := by
  have := two_mul_eq_of_three (cubicRanks_cubicHilbert 3) k
  have hk : (0 : ℤ) ≤ k := by positivity
  nlinarith

theorem cubicRanks_three_generated : GeneratedInDegreeOne (cubicRanks 3) :=
  fun k hk => absurd hk (ne_of_gt (cubicRanks_three_pos k))

theorem cubicRanks_three_polyBounded : PolyBounded (cubicRanks 3) :=
  polyBounded_of_three (cubicRanks_cubicHilbert 3)

/-- At `n = 4` the ranks are positive (so non-negativity and generation in
degree one hold) and the growth hypothesis is what excludes it. -/
theorem cubicRanks_four_pos (k : ℕ) : 0 < cubicRanks 4 k := by
  have hδ := diff_fibreRanks (cubicRanks_cubicHilbert 4)
  have hm : (3 : ℤ) ≤ 4 - 1 := by norm_num
  induction k with
  | zero => simp [cubicRanks]
  | succ j ih =>
    rw [eq_add_diff (cubicRanks 4)]
    have := two_pow_le_of_three_le hδ hm (j + 1)
    have : (0 : ℤ) < 2 ^ (j + 1) := by positivity
    linarith

theorem cubicRanks_four_not_polyBounded : ¬ PolyBounded (cubicRanks 4) := by
  intro hp
  have hpos := cubicRanks_four_pos
  have := (polyBounded_iff_eq_three (cubicRanks_cubicHilbert 4)
    (fun k => (hpos k).le) (fun k hk => absurd hk (ne_of_gt (hpos k)))).1 hp
  norm_num at this

/-- At `n = 2` the ranks are non-negative (`1, 2, 2, 1, 0, 0, 1, …`) but the
algebra is not generated in degree one: generation is a needed hypothesis. -/
theorem cubicRanks_two_not_generated : ¬ GeneratedInDegreeOne (cubicRanks 2) := by
  intro hg
  have := hg 5 (by decide)
  revert this; decide

/-! ### The coloured strand algebra is the Segre product

On `U = V ⊗ W` the relation space in `U ⊗ U ≅ (V ⊗ V) ⊗ (W ⊗ W)` (middle legs
swapped) of the Segre product `Vac(V) ∘ Col(W) = ⊕ₖ Vac(V)ₖ ⊗ Col(W)ₖ` is
`R_V ⊗ (W ⊗ W) + (V ⊗ V) ⊗ R_W`, of rank `9 + 12 − 3 = 18` for ranks `2, 3`.
Its graded ranks are the products `aₖ bₖ`. Both summands are needed: with
only `(V ⊗ V) ⊗ R_W` the algebra maps onto `T(V) ∘ Col(W)`, of ranks
`2ᵏ bₖ`, and with only `R_V ⊗ (W ⊗ W)` onto `Vac(V) ∘ T(W)`, of ranks
`(k+1) 3ᵏ`; both are exponential. The Segre ranks at `(2, 3)` are
`(k + 1)² (k + 2) / 2`, polynomial of degree three (GK dimension four). -/

/-- Segre ranks: the product of the two rank sequences. -/
def segreRanks (a b : ℕ → ℕ) (k : ℕ) : ℕ := a k * b k

/-- At ranks `(2, 3)`: `2 c_k = (k + 1)² (k + 2)`. -/
theorem two_mul_segre_two_three (k : ℕ) :
    2 * (segreRanks (fun k => k + 1) (fun k => (cubicRanks 3 k).toNat) k : ℤ) =
      ((k : ℤ) + 1) ^ 2 * ((k : ℤ) + 2) := by
  have h := two_mul_eq_of_three (cubicRanks_cubicHilbert 3) k
  have hpos := cubicRanks_three_pos k
  simp only [segreRanks]
  push_cast
  rw [Int.toNat_of_nonneg hpos.le]
  nlinarith

/-- A Segre product grows at least as fast as either factor's ranks times the
other's (positive) ranks; with a free factor it is exponential. -/
theorem segre_two_pow_le {a b : ℕ → ℕ} (ha : ∀ k, 2 ^ k ≤ a k) (hb : ∀ k, 1 ≤ b k) (k : ℕ) :
    2 ^ k ≤ segreRanks a b k := by
  simp only [segreRanks]
  calc 2 ^ k ≤ a k := ha k
    _ = a k * 1 := (mul_one _).symm
    _ ≤ a k * b k := Nat.mul_le_mul_left _ (hb k)

/- The Segre product is the weight-zero part of the twisted tensor product
`A ⊗_ψ B` (`deg V = 1`, `deg W = −1`); it is Noetherian when `A ⊗_ψ B` is, by
`Subring.isNoetherianRing_of_retraction` (MathlibExt). -/

/-! ### Spin one: clause 4 holds, yet `W` is self-dual

`W = Sym² V` (spin one) carries `so(3)`, the antisymmetric `3 × 3` matrices.
`ε` is invariant under `so(3)` (so `W` has a 3-regular volume form whose colour
ring is the polynomial ring, Dubois-Violette §6.3), and so is the symmetric
pairing `δ`. So clause 4 alone does not imply non-self-duality. Condition
3(b) extended to every fundamental generator does exclude spin one: a self-dual
`W` of rank three has the cup algebra `T(W)/(η_W)` with fibre ranks
`c (k+2) = 3 c (k+1) − c k`, which grow exponentially, so it is not Noetherian
(`cup_subexp_iff_eq_two`). -/

section SpinOne

variable {R : Type*} [CommRing R]

/-- `L` lies in `so(3)`: antisymmetric (hence zero diagonal when `2` is not a
zero divisor; we assume zero diagonal outright). -/
def SoThree (L : Fin 3 → Fin 3 → R) : Prop :=
  (∀ i j, L i j = -L j i) ∧ ∀ i, L i i = 0

/-- `ε` is `so(3)`-invariant. -/
theorem eps3_soThree_invariant {L : Fin 3 → Fin 3 → R} (hL : SoThree L) (i j k : Fin 3) :
    ∑ a, (L a i * eps3 a j k + L a j * eps3 i a k + L a k * eps3 i j a) = 0 := by
  obtain ⟨hA, hD⟩ := hL
  have e10 := hA 1 0; have e20 := hA 2 0; have e21 := hA 2 1
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.sum_univ_three, eps3, e10, e20, e21, hD]

/-- The symmetric pairing `δ` is `so(3)`-invariant: `W ≅ W*`. -/
theorem delta_soThree_invariant {L : Fin 3 → Fin 3 → R} (hL : SoThree L) (i j : Fin 3) :
    ∑ a, (L a i * (if a = j then 1 else 0) + L a j * (if i = a then 1 else 0)) = 0 := by
  simp [Finset.sum_add_distrib, hL.1 j i]

end SpinOne

/-! ### The colour ring as a quotient of the free algebra

`R⟨x₁,…,xₙ⟩ / (∂₁ w, …, ∂ₙ w)` with `∂ᵢ w = Σⱼₖ w i j k xⱼ xₖ`. For `w = ε` the
relations are the commutators, so the colour ring is commutative on generators
(the polynomial ring, Dubois-Violette §6.3). -/

section ColourRing

variable (R : Type*) [CommRing R] {m : ℕ}

/-- The relations `∂ᵢ w = 0`. -/
inductive ColourRel (w : Fin m → Fin m → Fin m → R) :
    FreeAlgebra R (Fin m) → FreeAlgebra R (Fin m) → Prop
  | partialRel (i : Fin m) :
      ColourRel w (∑ j, ∑ k, w i j k • (FreeAlgebra.ι R j * FreeAlgebra.ι R k)) 0

/-- The colour ring `R⟨τ(W)⟩ / (∂ᵢ w)`. -/
abbrev ColourRing (w : Fin m → Fin m → Fin m → R) := RingQuot (ColourRel R w)

variable {R}

/-- The image of the `i`-th generator. -/
def gen (w : Fin m → Fin m → Fin m → R) (i : Fin m) : ColourRing R w :=
  RingQuot.mkAlgHom R (ColourRel R w) (FreeAlgebra.ι R i)

/-- The defining relations hold in the colour ring. -/
theorem partialRel_eq_zero (w : Fin m → Fin m → Fin m → R) (i : Fin m) :
    ∑ j, ∑ k, w i j k • (gen w j * gen w k) = 0 := by
  have h := RingQuot.mkAlgHom_rel R (ColourRel.partialRel (w := w) i)
  simpa [gen, map_sum, map_smul, map_mul] using h

/-- `ε` as an `R`-valued form. -/
def epsW : Fin 3 → Fin 3 → Fin 3 → R := fun a b c => (eps3 a b c : R)

/-- **For `w = ε` the generators commute** (Dubois-Violette §6.3). -/
theorem epsW_gen_comm (j k : Fin 3) :
    gen (epsW (R := R)) j * gen epsW k = gen epsW k * gen epsW j := by
  have h0 := partialRel_eq_zero (epsW (R := R)) 0
  have h1 := partialRel_eq_zero (epsW (R := R)) 1
  have h2 := partialRel_eq_zero (epsW (R := R)) 2
  have e : ∀ a b c, epsW (R := R) a b c = (eps3 a b c : R) := fun _ _ _ => rfl
  simp only [Fin.sum_univ_three, e] at h0 h1 h2
  simp [eps3] at h0 h1 h2
  set x0 := gen (epsW (R := R)) 0
  set x1 := gen (epsW (R := R)) 1
  set x2 := gen (epsW (R := R)) 2
  have h0' : x1 * x2 = x2 * x1 := by rw [← sub_eq_zero, ← h0]; module
  have h1' : x0 * x2 = x2 * x0 := by rw [← sub_eq_zero, ← neg_eq_zero, ← h1]; module
  have h2' : x0 * x1 = x1 * x0 := by rw [← sub_eq_zero, ← h2]; module
  fin_cases j <;> fin_cases k
  all_goals first | rfl | exact h0' | exact h0'.symm | exact h1' | exact h1'.symm | exact h2' | exact h2'.symm

end ColourRing

end QOU.BraidsAndKnots.ColourVacuumRingGrowth
