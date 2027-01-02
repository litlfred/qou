import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The unbonded-contact weight is a trace weight; the N44 split is not that weight

Bean `qou-h1e0`. Preregistration
`computations/probes/contact_weight_tv_trace/PREREGISTRATION.md` (committed before this file).

## Part 1: the contact weight `1/[2]²` is the singlet Wenzl weight (rewrite, no choice)

The two-strand Hecke algebra `H₂(q)` splits into the symmetric block `(2)` (where `σ` acts by `q`)
and the singlet block `(1,1)` (where `σ` acts by `-q⁻¹`). At the convention-D Markov parameter the
Wenzl weights of the two-row shapes are `[n-2k+1]_q / [2]_q^n` (PR 15917); at `n = 2` this gives

* `y₍₂₎ = [3]_q / [2]_q²`, the Turaev–Viro ratio `d₁ / d_{1/2}²`;
* `y₍₁,₁₎ = 1 / [2]_q²`, the ratio `d₀ / d_{1/2}²`.

The Markov trace `τ(x) = y₍₂₎ χ₍₂₎(x) + y₍₁,₁₎ χ₍₁,₁₎(x)` then gives, as ring identities:

* `τ(1) = 1`, i.e. the two label weights of a pair of strands sum to one (`labels_sum`);
* `τ(σ) = q³/(q² + 1) = z₂`, the open lone-edge share `s₀` of N44 (`tau_sigma`);
* `τ(e) = 1/[2]_q`, the closed bulk share `s₄` of N44, for the cup–cap `e = q - σ` (`tau_cupcap`);
* `τ(e/[2]_q) = y₍₁,₁₎ = 1/[2]_q²`, the trace of the Jones projection (`tau_jones`);
* `τ(σ) = q² τ(e)`, the N44 ratio `s₀/s₄ = q²` (`s0_eq_q_sq_s4`).

So the weight `1/[2]²` of lead 10 (PR 15928: an unbonded contact between two saturated bonds) is the
trace of the Jones projection, the probability of the label `j = 0` for a pair of strands that carry
no bond. The label is the channel the cup–cap projects onto, `e = [2] P₀`; it is not chosen, and the
weight of the complementary label `j = 1` is `y₍₂₎ = [3]/[2]²`.

## Part 2: the N44 split cannot be that weight

N44 writes the edge share as `s₀ · T^t · O^o` over `t` tetrahedra and `o` octahedra around the edge,
with `T · O = q⁻¹` fixed by the closed share and the split `κ = T/O` chosen. Strict monotonicity
`s₍₁,₀₎, s₍₀,₁₎ < s₀` asks `T, O < 1`, and then `q⁻² < κ < q²` (`window`). The reading
"a tetrahedral wedge carries an apex contact, an octahedral one does not", `κ = 1/[2]²`, lies below
the window for every `q > 1`, because `[2]_q² > q²` (`contact_split_excluded`). That reading would
make an octahedron raise the share. This is a structural exclusion (scope (b)), proved from the
monotonicity of the shares; no measured value enters.

## What is not derived

That a binding energy is proportional to a trace weight (the energy reading). Which value of `κ`
N44 takes: equal factors `κ = 1` (link-locality, `EdgeLinkLocal`) stay a Conditional class. Nothing
is wired.

## Base ring

Part 1 is over a generic commutative ring, with `q⁻¹` and `[2]⁻¹` as named inverses `qi`, `bi`
(no division). Part 2 needs an order, so it is over a linearly ordered field.

Refs: [turaev-viro1992], [kirillov-reshetikhin1989], [jones1983], [wenzl1988].
-/

set_option autoImplicit false

namespace QOU.Nuclear.ContactWeightWenzlTrace

section Ring

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + q⁻¹`. -/
def qTwo (q qi : R) : R := q + qi

/-- `[3]_q = q² + 1 + q⁻²`. -/
def qThree (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- The z_D Wenzl weight of the singlet shape `(1,1)` at `n = 2`: `1/[2]²`. -/
def ySinglet (bi : R) : R := bi ^ 2

/-- The z_D Wenzl weight of the symmetric shape `(2)` at `n = 2`: `[3]/[2]²`. -/
def ySym (q qi bi : R) : R := qThree q qi * bi ^ 2

/-- The Markov trace on `H₂(q)`, on `a · 1 + c · σ`, through its two Wedderburn blocks:
`σ ↦ q` on `(2)` and `σ ↦ -q⁻¹` on `(1,1)`. -/
def tau (q qi bi a c : R) : R :=
  ySym q qi bi * (a + c * q) + ySinglet bi * (a - c * qi)

variable {q qi bi : R}

/-- From `q q⁻¹ = 1` and `[2][2]⁻¹ = 1`: `[2]⁻¹ (q² + 1) = q`. -/
theorem bi_mul (hq : q * qi = 1) (hb : qTwo q qi * bi = 1) : bi * (q ^ 2 + 1) = q := by
  unfold qTwo at hb
  linear_combination q * hb - bi * hq

/-- **The Turaev–Viro form of the weights**: `[2]² y₍₁,₁₎ = d₀ = 1` and `[2]² y₍₂₎ = d₁ = [3]`. -/
theorem tv_form (hb : qTwo q qi * bi = 1) :
    qTwo q qi ^ 2 * ySinglet bi = 1 ∧ qTwo q qi ^ 2 * ySym q qi bi = qThree q qi := by
  unfold ySinglet ySym
  constructor
  · linear_combination (qTwo q qi * bi + 1) * hb
  · linear_combination qThree q qi * (qTwo q qi * bi + 1) * hb

/-- **The label weights of a pair of strands sum to one**: `y₍₂₎ + y₍₁,₁₎ = 1`, i.e. `τ(1) = 1`. -/
theorem labels_sum (hq : q * qi = 1) (hb : qTwo q qi * bi = 1) :
    ySym q qi bi + ySinglet bi = 1 := by
  have h3 := bi_mul hq hb
  unfold ySym ySinglet qThree
  unfold qTwo at hb
  linear_combination (-bi ^ 2) * hq + (bi * qi + 1) * hb + bi * h3

theorem tau_one (hq : q * qi = 1) (hb : qTwo q qi * bi = 1) : tau q qi bi 1 0 = 1 := by
  unfold tau
  have := labels_sum hq hb
  linear_combination this

/-- **`τ(σ) = z₂ = q³/(q²+1)`**, the open lone-edge share `s₀`, division-free. -/
theorem tau_sigma (hq : q * qi = 1) (hb : qTwo q qi * bi = 1) :
    (q ^ 2 + 1) * tau q qi bi 0 1 = q ^ 3 := by
  have h3 := bi_mul hq hb
  unfold tau ySym ySinglet qThree
  unfold qTwo at hb
  linear_combination (bi ^ 2 * qi * (q ^ 2 + 1)) * hq + (q * (bi * q ^ 2 + bi + q)) * h3

/-- **`τ(e) = 1/[2]`** for the cup–cap `e = q - σ`, the closed bulk share `s₄`. -/
theorem tau_cupcap (hq : q * qi = 1) (hb : qTwo q qi * bi = 1) :
    qTwo q qi * tau q qi bi q (-1) = 1 := by
  have h3 := bi_mul hq hb
  unfold tau ySym ySinglet qThree qTwo
  unfold qTwo at hb
  linear_combination bi ^ 2 * hq + (bi * qi + 1) * hb + bi * h3

/-- **The Jones projection `f = e/[2]` has trace `y₍₁,₁₎ = 1/[2]²`.** This is the lead-10 weight of
an unbonded contact. -/
theorem tau_jones (hb : qTwo q qi * bi = 1) :
    tau q qi bi (bi * q) (-bi) = ySinglet bi := by
  unfold tau ySym ySinglet qThree
  unfold qTwo at hb
  linear_combination bi ^ 2 * hb

/-- **`s₀ = q² s₄`**: `τ(σ) = q² τ(e)`. -/
theorem s0_eq_q_sq_s4 (hq : q * qi = 1) :
    tau q qi bi 0 1 = q ^ 2 * tau q qi bi q (-1) := by
  unfold tau ySym ySinglet qThree
  linear_combination (-bi ^ 2 * (q - qi)) * hq

/-- The contact weight times the bond's channel factor is the bulk share: `[2] · τ(f) = τ(e)`. -/
theorem jones_times_two_eq_cupcap (hq : q * qi = 1) (hb : qTwo q qi * bi = 1) :
    qTwo q qi * tau q qi bi (bi * q) (-bi) = tau q qi bi q (-1) := by
  rw [tau_jones hb]
  have h := tau_cupcap hq hb
  have hs := (tv_form hb).1
  unfold ySinglet at hs ⊢
  -- `[2] bi² = bi` and `[2] τ(e) = 1`, so `τ(e) = bi`.
  have he : tau q qi bi q (-1) = bi := by
    linear_combination bi * h - tau q qi bi q (-1) * hb
  rw [he]
  linear_combination bi * hb

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The monotonicity window.** If the per-cell factors `T` (tetrahedron) and `O` (octahedron)
satisfy `q T O = 1` and both lower the share (`T, O < 1`), then `q⁻² < T/O < q²`. -/
theorem window {q T O : K} (hq : 1 < q) (hT : 0 < T) (hO : 0 < O) (hTO : q * T * O = 1)
    (hT1 : T < 1) (hO1 : O < 1) : O < q ^ 2 * T ∧ T < q ^ 2 * O := by
  have hq0 : 0 < q := by linarith
  have hqT : 1 < q * T := by nlinarith
  have hqO : 1 < q * O := by nlinarith
  constructor <;> nlinarith

/-- `[2]_q² > q²` for `q > 0`. -/
theorem qTwo_sq_gt {q qi : K} (hq0 : 0 < q) (hq : q * qi = 1) : q ^ 2 < qTwo q qi ^ 2 := by
  have hqi : 0 < qi := by
    by_contra h
    push_neg at h
    nlinarith
  unfold qTwo
  nlinarith

/-- **The contact reading of the split is excluded.** If the tetrahedral factor were the octahedral
factor times the contact weight, `[2]² T = O`, then with `q T O = 1` and `T < 1` the octahedral
factor would satisfy `O ≥ 1`: an octahedron would not lower the share. -/
theorem contact_split_excluded {q qi T O : K} (hq1 : 1 < q) (hq : q * qi = 1) (hT : 0 < T)
    (hO : 0 < O) (hTO : q * T * O = 1) (hT1 : T < 1) (hsplit : qTwo q qi ^ 2 * T = O) :
    1 ≤ O := by
  by_contra h
  push_neg at h
  have hw := (window hq1 hT hO hTO hT1 h).1
  have hb := qTwo_sq_gt (by linarith : (0 : K) < q) hq
  nlinarith

/-- **The trace route does not pick the split.** The trace-weight ratio
`κ₁ = τ(e)/y₍₃₎ = [2]²/[4] = q(q²+1)/(q⁴+1)` lies strictly inside the window `q⁻² < κ < q²` for
every `q > 1` (stated division-free), and it is not `1`. So equal factors `κ = 1` (link-locality) are
not the only trace weight that the monotonicity window admits. -/
theorem second_trace_ratio_in_window {q : K} (hq : 1 < q) :
    q ^ 4 + 1 < q ^ 2 * (q * (q ^ 2 + 1)) ∧ q * (q ^ 2 + 1) < q ^ 2 * (q ^ 4 + 1) ∧
      q * (q ^ 2 + 1) ≠ q ^ 4 + 1 := by
  have h0 : 0 < q - 1 := by linarith
  have h1 : 0 < q ^ 3 - 1 := by
    have h2 : 0 < q ^ 2 + q + 1 := by positivity
    have : q ^ 3 - 1 = (q - 1) * (q ^ 2 + q + 1) := by ring
    rw [this]; exact mul_pos h0 h2
  refine ⟨?_, ?_, ?_⟩
  · nlinarith [mul_pos (pow_pos (by linarith : (0 : K) < q) 4) h0]
  · nlinarith [mul_pos (pow_pos (by linarith : (0 : K) < q) 3) h1]
  · intro h
    have : (q - 1) * (q ^ 3 - 1) = 0 := by linear_combination -h
    rcases mul_eq_zero.mp this with h' | h' <;> linarith

end Order

section Grading

/-! ### The N44 cell factors are not trace weights of this class

The bar involution `q ↦ q⁻¹` fixes every Wenzl weight `[m]/[2]ⁿ` and sends `τ(σ^{±1}) = q^{±2}/[2]`
to `q^{∓4}` times itself, so every ratio of these trace weights `x` satisfies
`q^{4a} · x̄ = q^{4b} · x` for some `a b : ℕ` (checked for all 75 ratios with at most four strands
in `computations/probes/contact_weight_tv_trace/cell_factor_pairs_probe.py`). Then the N44
normalisation `q·T·O = 1` cannot hold with both factors in the class: barring it gives
`q^{4(a+c)+2} = q^{4(b+d)}`. -/

variable {R : Type*} [CommRing R]

/-- `x` is *bar-graded* for the involution `bar` if `q^{4a} · bar x = q^{4b} · x` for some
`a b : ℕ`. -/
def BarGraded (bar : R →+* R) (q x : R) : Prop :=
  ∃ a b : ℕ, q ^ (4 * a) * bar x = q ^ (4 * b) * x

/-- The involution fixes `bi`, the inverse of `[2]`. -/
theorem bar_bi (bar : R →+* R) {q qi bi : R} (hbq : bar q = qi) (hbqi : bar qi = q)
    (hb : qTwo q qi * bi = 1) : bar bi = bi := by
  have h2 : bar (qTwo q qi) = qTwo q qi := by
    unfold qTwo; rw [map_add, hbq, hbqi]; ring
  have hb' : qTwo q qi * bar bi = 1 := by
    have := congrArg bar hb
    rwa [map_mul, map_one, h2] at this
  linear_combination bi * hb' - bar bi * hb

/-- The singlet-sector trace `τ(e) = bi` (the inverse of `[2]`) is bar-graded with grade `0`. -/
theorem barGraded_tau_cupcap (bar : R →+* R) {q qi bi : R} (hbq : bar q = qi)
    (hbqi : bar qi = q) (hb : qTwo q qi * bi = 1) : BarGraded bar q bi :=
  ⟨0, 0, by rw [bar_bi bar hbq hbqi hb]⟩

/-- The lone-edge trace `τ(σ) = q² · bi` is bar-graded: `q⁴ · bar(q² bi) = q² bi`. -/
theorem barGraded_tau_sigma (bar : R →+* R) {q qi bi : R} (hq : q * qi = 1)
    (hbq : bar q = qi) (hbqi : bar qi = q) (hb : qTwo q qi * bi = 1) :
    BarGraded bar q (q ^ 2 * bi) := by
  refine ⟨1, 0, ?_⟩
  rw [map_mul, map_pow, hbq, bar_bi bar hbq hbqi hb]
  linear_combination (q ^ 2 * bi * (q * qi + 1)) * hq

/-- **Ring form of the obstruction.** If `T` and `O` are bar-graded and `q · T · O = 1`, then
`q^{4m+2} = q^{4n}` for some `m n : ℕ`. -/
theorem cell_factors_force_odd_power (bar : R →+* R) {q qi T O : R} (hq : q * qi = 1)
    (hbq : bar q = qi) (hT : BarGraded bar q T) (hO : BarGraded bar q O)
    (hTO : q * T * O = 1) : ∃ m n : ℕ, q ^ (4 * m + 2) = q ^ (4 * n) := by
  obtain ⟨a, b, hTg⟩ := hT
  obtain ⟨c, d, hOg⟩ := hO
  have hbar : qi * bar T * bar O = 1 := by
    have := congrArg bar hTO
    rwa [map_mul, map_mul, map_one, hbq] at this
  refine ⟨a + c, b + d, ?_⟩
  have e1 : q ^ (4 * (a + c) + 2) = q ^ (4 * a) * q ^ (4 * c) * q ^ 2 := by ring
  have e2 : q ^ (4 * (b + d)) = q ^ (4 * b) * q ^ (4 * d) := by ring
  rw [e1, e2]
  linear_combination
    (-(q ^ (4 * a) * q ^ (4 * c) * q ^ 2)) * hbar
    + (q ^ 2 * qi * q ^ (4 * c) * bar O) * hTg
    + (q ^ 2 * qi * q ^ (4 * b) * T) * hOg
    + (q ^ (4 * b) * q ^ (4 * d) * q * qi) * hTO
    + (q ^ (4 * b) * q ^ (4 * d)) * hq

end Grading

section GradingOrder

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The N44 cell factors are not both trace weights of the bar-graded class** (for `q > 1`). -/
theorem cell_factors_not_bar_graded (bar : K →+* K) {q qi T O : K} (hq1 : 1 < q)
    (hq : q * qi = 1) (hbq : bar q = qi) (hT : BarGraded bar q T) (hO : BarGraded bar q O)
    (hTO : q * T * O = 1) : False := by
  obtain ⟨m, n, h⟩ := cell_factors_force_odd_power bar hq hbq hT hO hTO
  have := pow_right_injective₀ (by linarith : (0 : K) < q) (ne_of_gt hq1) h
  omega

end GradingOrder

section CoefficientPair

/-! ### The one pair once trace weights may carry a power of `q`

With a coefficient `q^k` allowed (`|k| ≤ 4`, up to six strands), the exact search in
`computations/probes/contact_weight_tv_trace/coefficient_pairs_probe.py` finds exactly one
unordered pair `{T, O}` with `q·T·O = 1` and `0 < T, O < 1` for every `q > 1`:
`[2]²/[4] = q(q²+1)/(q⁴+1)` and `[4]/(q[2]²) = (q⁴+1)/(q²(q²+1))`. Which factor belongs to the
tetrahedron is not decided by the search. Stated division-free with `F = q⁴+1`, `G = q(q²+1)`. -/

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- With `F · fi = 1` and `G · gi = 1`, the pair `G · fi` and `F · qi · gi` multiplies with `q`
to `1`: `q · (F qi gi) · (G fi) = 1`. -/
theorem coefficient_pair_product {q qi fi gi : K} (hq : q * qi = 1)
    (hf : (q ^ 4 + 1) * fi = 1) (hg : q * (q ^ 2 + 1) * gi = 1) :
    q * ((q ^ 4 + 1) * qi * gi) * (q * (q ^ 2 + 1) * fi) = 1 := by
  linear_combination (q * (q ^ 2 + 1) * gi * (q ^ 4 + 1) * fi) * hq
    + (q * (q ^ 2 + 1) * gi) * hf + hg

/-- **Both factors of the pair lie strictly below `1` for `q > 1`:** `G < F` (that is
`[2]²/[4] < 1`) and `F < q · G` (that is `[4]/(q[2]²) < 1`). -/
theorem coefficient_pair_below_one {q : K} (hq : 1 < q) :
    q * (q ^ 2 + 1) < q ^ 4 + 1 ∧ q ^ 4 + 1 < q * (q * (q ^ 2 + 1)) := by
  have h0 : 0 < q - 1 := by linarith
  have h1 : 0 < q ^ 3 - 1 := by
    have h2 : 0 < q ^ 2 + q + 1 := by positivity
    have : q ^ 3 - 1 = (q - 1) * (q ^ 2 + q + 1) := by ring
    rw [this]; exact mul_pos h0 h2
  constructor
  · nlinarith [mul_pos h0 h1]
  · nlinarith [mul_pos h0 (by linarith : (0 : K) < q + 1)]

end CoefficientPair

section ClassicalLimit

/-! ### The classical limit does not orient the pair

`1 − [2]²/[4] = (q−1)²(q²+q+1)/(q⁴+1)` vanishes to second order at `q = 1`, while
`1 − [4]/(q[2]²) = (q−1)(q+1)/(q²(q²+1))` vanishes to first order. So whichever cell takes
`[2]²/[4]` does not lower the share at first order in `q − 1`, and any rule in which both cell types
lower it at first order (for example dihedral-angle weights) is incompatible with the pair in both
orientations. Stated as the two numerator identities. -/

variable {R : Type*} [CommRing R]

/-- Numerator of `1 − [2]²/[4]`: `(q⁴+1) − q(q²+1) = (q−1)²(q²+q+1)`. -/
theorem pair_first_numerator (q : R) :
    (q ^ 4 + 1) - q * (q ^ 2 + 1) = (q - 1) ^ 2 * (q ^ 2 + q + 1) := by ring

/-- Numerator of `1 − [4]/(q[2]²)`: `q · q(q²+1) − (q⁴+1) = (q−1)(q+1)`. -/
theorem pair_second_numerator (q : R) :
    q * (q * (q ^ 2 + 1)) - (q ^ 4 + 1) = (q - 1) * (q + 1) := by ring

end ClassicalLimit

section BarOrientation

/-! ### Bar invariance picks `[2]²/[4]` as the only Turaev–Viro weight in the pair

Every local weight of the Turaev–Viro state sum in its symmetric normalisation is a signed ratio of
products of quantum integers, and each quantum integer is fixed by the bar involution, which swaps
`q` and `q⁻¹` (premise from the literature, preregistered as Addendum T6). Of the pair
`{[2]²/[4], [4]/(q[2]²)}`, the first is fixed: its numerator and denominator are symmetric in
`(q, q⁻¹)`. The second is not: the bar swap sends its denominator `q[2]²` to `q⁻¹[2]²`, which is
`q⁻²` times the original, and for `q > 1` the two denominators differ. So, if the tetrahedron's
factor is a Turaev–Viro weight, it is `[2]²/[4]`. Division-free statements. -/

variable {R : Type*} [CommRing R]

/-- `[4] = q³ + q + q⁻¹ + q⁻³`, written with `qi` for `q⁻¹`. -/
def qFour (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- `[2]` is symmetric under the bar swap. -/
theorem qTwo_bar (q qi : R) : qTwo qi q = qTwo q qi := by unfold qTwo; ring

/-- `[4]` is symmetric under the bar swap. -/
theorem qFour_bar (q qi : R) : qFour qi q = qFour q qi := by unfold qFour; ring

/-- The bar swap fixes `[2]²/[4]`: numerator and denominator are both symmetric. -/
theorem tetraCandidate_bar (q qi : R) :
    qTwo qi q ^ 2 = qTwo q qi ^ 2 ∧ qFour qi q = qFour q qi :=
  ⟨by rw [qTwo_bar], qFour_bar q qi⟩

/-- The bar swap multiplies the denominator `q[2]²` of `[4]/(q[2]²)` by `q⁻²`:
`q² · (q⁻¹[2]²) = q[2]²`. -/
theorem octaCandidate_bar_denom {q qi : R} (hq : q * qi = 1) :
    q ^ 2 * (qi * qTwo qi q ^ 2) = q * qTwo q qi ^ 2 := by
  rw [qTwo_bar]
  linear_combination q * qTwo q qi ^ 2 * hq

/-- For `q > 1` the bar swap changes the denominator of `[4]/(q[2]²)`, so that member is not
bar-invariant. -/
theorem octaCandidate_not_bar_invariant {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qi : K} (hq : q * qi = 1) (h1 : 1 < q) :
    qi * qTwo qi q ^ 2 ≠ q * qTwo q qi ^ 2 := by
  intro h
  rw [qTwo_bar] at h
  have hqi : 0 < qi := by nlinarith
  have hqi1 : qi < 1 := by nlinarith
  have ht : 0 < qTwo q qi ^ 2 := by unfold qTwo; positivity
  nlinarith

end BarOrientation

end QOU.Nuclear.ContactWeightWenzlTrace
