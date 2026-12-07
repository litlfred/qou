import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The Kashaev invariant of `4₁` as an L'Hôpital value at a zero of the quantum dimension

Owner, 2026-12-07: "Murakami–Murakami show that the Kashaev invariant is exactly that limit,
which is L'Hôpital in q. --> lean prove".

Write `q = s²`. The unknot's unnormalised `N`-coloured invariant is, up to the unit `s^{N−1}`,
`D(s) = Σ_{j<N} s^{2j} = s^{N−1}[N]_q`. At `s^N = −1` (so `q^N = 1`, `q ≠ 1`, e.g.
`s = e^{πi/N}`, `q = e^{2πi/N}`) it vanishes, so the unnormalised invariant `P = D·J` of any knot
vanishes there too, and the normalised value `J` is a `0/0` quotient.

1. **L'Hôpital at the zero** (`lhopital_at_quantum_dimension_zero`, over `ℂ`): for every `J`
   differentiable at such an `s`, `P(s) = 0`, `D'(s) ≠ 0` (a simple zero:
   `D'(s)(s² − 1) = 2N s^{2N−1}`), and `J(s) = P'(s)/D'(s)`. This is the algebraic content of the
   Murakami–Murakami normalisation (Acta Math. 186 (2001)): the Kashaev invariant is the
   normalised coloured Jones value at the root of unity, i.e. the L'Hôpital ratio of the
   unnormalised invariants of the knot and of the unknot.
2. **The `4₁` value** (`figureEight_cyclotomic_eq_kashaev`, any commutative ring, `q⁻¹` a
   witness): on the cyclotomic form of the coloured Jones polynomial of `4₁`,
   `J_N(4₁) = Σ_{k<N} Π_{j=1}^{k} {N+j}{N−j}`, `{m} = s^m − s^{−m}` (Habiro; Masbaum,
   Algebr. Geom. Topol. 3 (2003); **cited, not proved here**), the condition `s^N = −1` turns each
   factor into `(1 − q^j)(1 − q^{−j})`, which is Kashaev's state sum
   `⟨4₁⟩_N = Σ_{k<N} Π_{j=1}^{k} |1 − ω^j|²` (`one_sub_mul_one_sub_inv_eq_normSq` on the unit
   circle).

Not proved: that the cyclotomic sum is the coloured Jones polynomial of `4₁` (the cited input),
and the Murakami–Murakami theorem for general knots. No measured value appears.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.KashaevLHopitalFigureEight

open Finset

/-! ## 1. L'Hôpital at a zero of the quantum dimension -/

/-- `D(s) = Σ_{j<N} s^{2j} = s^{N−1}[N]_{s²}`, the unknot's unnormalised invariant up to a unit. -/
noncomputable def qdim (N : ℕ) (x : ℂ) : ℂ := ∑ j ∈ range N, x ^ (2 * j)

theorem qdim_mul (N : ℕ) (x : ℂ) : qdim N x * (x ^ 2 - 1) = x ^ (2 * N) - 1 := by
  unfold qdim
  have := geom_sum_mul (x ^ 2) N
  simp only [← pow_mul] at this
  exact this

theorem qdim_differentiable (N : ℕ) : Differentiable ℂ (qdim N) := by
  unfold qdim
  fun_prop

theorem qdim_eq_zero {N : ℕ} {s : ℂ} (hsN : s ^ N = -1) (hs1 : s ^ 2 ≠ 1) : qdim N s = 0 := by
  have h := qdim_mul N s
  rw [pow_mul', hsN] at h
  norm_num at h
  rcases h with h | h
  · exact h
  · exact absurd (sub_eq_zero.mp h) hs1

/-- **Simple zero:** `D'(s)(s² − 1) = 2N s^{2N−1}` at `s^N = −1`. -/
theorem deriv_qdim_mul {N : ℕ} {s : ℂ} (hsN : s ^ N = -1) (hs1 : s ^ 2 ≠ 1) :
    deriv (qdim N) s * (s ^ 2 - 1) = (2 * N : ℂ) * s ^ (2 * N - 1) := by
  have hfun : (fun x => qdim N x * (x ^ 2 - 1)) = fun x => x ^ (2 * N) - 1 :=
    funext (qdim_mul N)
  have hL : HasDerivAt (fun x => qdim N x * (x ^ 2 - 1))
      (deriv (qdim N) s * (s ^ 2 - 1) + qdim N s * (2 * s)) s := by
    have h1 := ((qdim_differentiable N) s).hasDerivAt
    have h2 : HasDerivAt (fun x : ℂ => x ^ 2 - 1) (2 * s) s := by
      have h := (hasDerivAt_pow 2 s).sub_const (1 : ℂ)
      rw [show ((2 : ℕ) : ℂ) * s ^ (2 - 1) = 2 * s by norm_num] at h
      exact h
    exact h1.mul h2
  have hR : HasDerivAt (fun x : ℂ => x ^ (2 * N) - 1) ((2 * N : ℕ) * s ^ (2 * N - 1)) s :=
    (hasDerivAt_pow (2 * N) s).sub_const 1
  rw [hfun] at hL
  have := hL.unique hR
  rw [qdim_eq_zero hsN hs1] at this
  push_cast at this
  linear_combination this

theorem deriv_qdim_ne_zero {N : ℕ} (hN : 0 < N) {s : ℂ} (hsN : s ^ N = -1) (hs1 : s ^ 2 ≠ 1) :
    deriv (qdim N) s ≠ 0 := by
  intro h0
  have h := deriv_qdim_mul hsN hs1
  rw [h0, zero_mul] at h
  have hs0 : s ≠ 0 := by
    rintro rfl
    rw [zero_pow hN.ne'] at hsN
    norm_num at hsN
  have : (2 * N : ℂ) * s ^ (2 * N - 1) ≠ 0 :=
    mul_ne_zero (by exact_mod_cast (by omega : 2 * N ≠ 0)) (pow_ne_zero _ hs0)
  exact this h.symm

/-- **L'Hôpital at the zero of the quantum dimension.** For any `J` differentiable at a point
`s` with `s^N = −1`, `s² ≠ 1`: the unnormalised invariant `P = D·J` vanishes at `s`, `D'(s) ≠ 0`,
and the normalised value is the derivative ratio, `J(s) = P'(s)/D'(s)`. -/
theorem lhopital_at_quantum_dimension_zero {N : ℕ} (hN : 0 < N) {s : ℂ} (hsN : s ^ N = -1)
    (hs1 : s ^ 2 ≠ 1) (J : ℂ → ℂ) (hJ : DifferentiableAt ℂ J s) :
    qdim N s * J s = 0 ∧ deriv (qdim N) s ≠ 0 ∧
      J s = deriv (fun x => qdim N x * J x) s / deriv (qdim N) s := by
  have hD0 := qdim_eq_zero hsN hs1
  have hD' := deriv_qdim_ne_zero hN hsN hs1
  refine ⟨by rw [hD0, zero_mul], hD', ?_⟩
  have hP : deriv (fun x => qdim N x * J x) s = deriv (qdim N) s * J s + qdim N s * deriv J s :=
    deriv_mul ((qdim_differentiable N) s) hJ
  rw [hP, hD0, zero_mul, add_zero]
  field_simp

/-! ## 2. The `4₁` value: the cyclotomic form at `s^N = −1` is Kashaev's state sum -/

section Ring

variable {R : Type*} [CommRing R]

/-- `{m} = s^m − s^{−m}`, with `s⁻¹` carried as `si`. -/
def br (s si : R) (m : ℕ) : R := s ^ m - si ^ m

/-- The cyclotomic form of the `N`-coloured Jones polynomial of `4₁` (Habiro; Masbaum 2003;
cited): `Σ_{k<N} Π_{j=1}^{k} {N + j}{N − j}`. -/
def figureEightCyclotomic (s si : R) (N : ℕ) : R :=
  ∑ k ∈ range N, ∏ j ∈ range k, br s si (N + (j + 1)) * br s si (N - (j + 1))

/-- Kashaev's state sum in `q`, `q⁻¹`: `Σ_{k<N} Π_{j=1}^{k} (1 − q^j)(1 − q^{−j})`. -/
def kashaevFigureEight (q qi : R) (N : ℕ) : R :=
  ∑ k ∈ range N, ∏ j ∈ range k, (1 - q ^ (j + 1)) * (1 - qi ^ (j + 1))

/-- One factor: at `s^N = −1`, `{N + m}{N − m} = (1 − q^m)(1 − q^{−m})` for `m ≤ N`. -/
theorem factor_eq {s si : R} (hs : s * si = 1) {N m : ℕ} (hm : m ≤ N) (hsN : s ^ N = -1) :
    br s si (N + m) * br s si (N - m) = (1 - (s ^ 2) ^ m) * (1 - (si ^ 2) ^ m) := by
  have hsiN : si ^ N = -1 := by
    have h : s ^ N * si ^ N = 1 := by rw [← mul_pow, hs, one_pow]
    rw [hsN] at h; linear_combination -h
  have hm1 : s ^ m * si ^ m = 1 := by rw [← mul_pow, hs, one_pow]
  have ha : s ^ (N - m) * s ^ m = -1 := by rw [← pow_add, Nat.sub_add_cancel hm, hsN]
  have hb : si ^ (N - m) * si ^ m = -1 := by rw [← pow_add, Nat.sub_add_cancel hm, hsiN]
  have ha' : s ^ (N - m) = -si ^ m := by linear_combination si ^ m * ha - s ^ (N - m) * hm1
  have hb' : si ^ (N - m) = -s ^ m := by linear_combination s ^ m * hb - si ^ (N - m) * hm1
  unfold br
  rw [pow_add, pow_add, hsN, hsiN, ha', hb', ← pow_mul, ← pow_mul, mul_comm 2 m, pow_mul, pow_mul]
  linear_combination (1 - s ^ m * si ^ m) * hm1

/-- **The `4₁` value.** At `s^N = −1` the cyclotomic form equals Kashaev's state sum in `q = s²`. -/
theorem figureEight_cyclotomic_eq_kashaev {s si : R} (hs : s * si = 1) (N : ℕ) (hsN : s ^ N = -1) :
    figureEightCyclotomic s si N = kashaevFigureEight (s ^ 2) (si ^ 2) N := by
  unfold figureEightCyclotomic kashaevFigureEight
  refine sum_congr rfl fun k hk => prod_congr rfl fun j hj => ?_
  have hjN : j + 1 ≤ N := by
    have := mem_range.mp hk; have := mem_range.mp hj; omega
  exact factor_eq hs hjN hsN

end Ring

/-- On the unit circle, `(1 − ω^j)(1 − ω^{−j}) = |1 − ω^j|²`. -/
theorem one_sub_mul_one_sub_inv_eq_normSq {ω : ℂ} (hω : ‖ω‖ = 1) (j : ℕ) :
    (1 - ω ^ j) * (1 - ω⁻¹ ^ j) = (Complex.normSq (1 - ω ^ j) : ℂ) := by
  have hω0 : ω ≠ 0 := by rintro rfl; simp at hω
  have hconj : (starRingEnd ℂ) ω = ω⁻¹ := by
    rw [Complex.inv_def, Complex.normSq_eq_norm_sq, hω]; simp
  have h : (1 : ℂ) - ω⁻¹ ^ j = (starRingEnd ℂ) (1 - ω ^ j) := by
    rw [← hconj, map_sub, map_one, map_pow]
  rw [h, Complex.mul_conj]

end QOU.BraidsAndKnots.KashaevLHopitalFigureEight
