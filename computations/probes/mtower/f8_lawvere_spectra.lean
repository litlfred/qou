import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import QOU.Core.LawvereCut
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.RingTheory.AdjoinRoot

/-!
# Tower spectra without ℝ: conditional wraps, unit-modulus braid letters, isoradial angles

Owner, 2026-11-30 (via the M_tower lead), verbatim: *"can we do redo not in \R but w/ cat R and
Lauwere/dedekind cuts like? ith no sorry, that the tower's conditional-expectation operators have
real spectra. Unit-modulus eigenvalues, the angles an isoradial layout needs"*. Redoes the claims of
PR #10488 (`EigenphaseAlgebraicNoGo.lean`, `pdix_conditional_wrap_probe.py`, bean `qou-pdix`).

Everything is over an **arbitrary field / ordered field `K`**; `ℝ`, `√`, `cos` and `π` never occur.
`q` is an element of `K` (for instance `q` itself in an ordering of `ℚ(q)`, or a rational point), and
where an order fact is needed it is decided from the probes of a `QOU.Core.LawvereCut.Cut` that
contains `q`, by rational certificates, as in `QOU.Core.TarskiSign`.

## L1. Conditional wraps have spectra in the base field
For `σ₁ ∈ H₂ ⊂ H₃ ∋ σ₂` with `σᵢ² = hσᵢ + 1`, the braid relation, the conditional expectation
`E` onto `H₂` with `E 1 = 1`, `E σ₂ = z` and the `H₂`-bimodule property:
* `wrap_plus`: `Φ₊(x) = E(σ₂ x σ₂)` has eigenvectors `1 ↦ (1 + hz)·1`, `σ₁ − z ↦ hz·(σ₁ − z)`;
* `wrap_minus`: `Φ₋(x) = E(σ₂ x σ₂⁻¹)` has eigenvectors `1 ↦ 1`, `σ₁ − z ↦ 0`.
So both spectra lie in `K` itself (rational functions of `q`), the strongest form of "real".
`wrap_signs`: for `1 < q`, `0 < hz` and `1 < 1 + hz` (convention D, `z = q³/(q²+1)`);
`wrap_signs_of_cut`: decided by one accepted lower probe `a > 1`.

## L2. Unit-modulus eigenvalues of the γγ letter `V = σ₁σ₂⁻¹`, φ⁻¹ ≤ q ≤ φ
A rational 2×2 model of the `(2,1)` block: `σ₁ ↦ [[q,1],[0,−q⁻¹]]`, `σ₂ ↦ [[−q⁻¹,0],[1,q]]`
(`hecke₁`, `hecke₂`, `braid`). `M = σ₁σ₂⁻¹` (F2c's `V(s)`) has `det M = 1`,
`tr M = −(q⁴ − q² + 1)/q²`, and `M² − (tr M) M + 1 = 0`. Its discriminant factors as
`tr² − 4 = (q²−q−1)(q²−q+1)(q²+q−1)(q²+q+1)/q⁴` (`disc_factor`), so for `q > 0`
`tr² ≤ 4 ↔ q² ≤ q + 1 ∧ 1 ≤ q² + q` (`unit_window`): the golden window `φ⁻¹ ≤ q ≤ φ`, with no `√5`.
`tr² ≤ 4` with `det = 1` is exactly "both eigenvalues on the unit circle" (they are `e^{±iθ}`
in any real closure). The figure-eight letter `M²` and the γγ bond `V³ = M³` inherit it
(`pow2_disc`, `pow3_disc`). (In the 1-dimensional blocks `(3)`, `(1³)` the letter acts by `1`.)
`unit_window_of_cut`: the window is decided by a lower probe `a` (`1/2 ≤ a`, `1 ≤ a² + a`) and an
upper probe `b` (`b² ≤ b + 1`); `q0_window` checks the rational probes `11/10`, `111/100`.

## L3. Isoradial angle as an element of `K`
`cos θ = tr/2 ∈ K` and `tan²θ = (4 − tr²)/tr² ∈ K`, `0 ≤ tan²θ ≤ …` in the window (`tan_sq_nonneg`).
Kenyon's conductance `c = tan θ` is presented as the cut `kenyonCut` of the nonnegative root of
`c² = tan²θ` (section L3b): `ev` is proved outright, and locatedness is proved by bisection with an
explicit modulus over any Archimedean `K` (`kenyonCut_located`), with no `Coev`.

No empirical value enters this file.
-/

namespace QOU.MTower.F8.LawvereSpectra

open Matrix QOU.Core.LawvereCut

/-! ## L1. Conditional wraps -/

section Wraps

variable {K A : Type*} [Field K] [Ring A] [Algebra K A]

theorem wrap_plus (E : A →ₗ[K] A) (s1 s2 : A) (h z : K)
    (hs1 : s1 * s1 = h • s1 + 1) (hs2 : s2 * s2 = h • s2 + 1)
    (hbr : s2 * s1 * s2 = s1 * s2 * s1)
    (hE1 : E 1 = 1) (hEs : E s2 = z • 1)
    (hbi : ∀ x, E (s1 * x * s1) = s1 * E x * s1) :
    E (s2 * 1 * s2) = (1 + h * z) • (1 : A) ∧
      E (s2 * (s1 - z • 1) * s2) = (h * z) • (s1 - z • 1) := by
  constructor
  · rw [mul_one, hs2, map_add, map_smul, hEs, hE1, smul_smul, add_smul, one_smul, add_comm]
  · have e1 : s2 * (s1 - z • 1) * s2 = s1 * s2 * s1 - z • (s2 * s2) := by
      rw [mul_sub, sub_mul, ← hbr, mul_smul_comm, smul_mul_assoc, mul_one]
    have e2 : E (s1 * s2 * s1) = z • (s1 * s1) := by
      rw [hbi, hEs, mul_smul_comm, smul_mul_assoc, mul_one]
    rw [e1, map_sub, e2, map_smul, hs2, map_add, map_smul, hEs, hE1, hs1]
    simp only [smul_add, smul_sub, smul_smul]
    rw [show z * (h * z) = h * z * z by ring, show z * h = h * z by ring]
    abel

theorem wrap_minus (E : A →ₗ[K] A) (s1 s1' s2 s2' : A) (z : K)
    (hi1 : s1' * s1 = 1) (hi2 : s2 * s2' = 1)
    (hbr : s2 * s1 * s2 = s1 * s2 * s1)
    (hE1 : E 1 = 1) (hEs : E s2 = z • 1)
    (hbi : ∀ x, E (s1' * x * s1) = s1' * E x * s1) :
    E (s2 * 1 * s2') = (1 : A) ∧ E (s2 * (s1 - z • 1) * s2') = 0 := by
  -- σ₂σ₁σ₂⁻¹ = σ₁⁻¹σ₂σ₁
  have hconj : s2 * s1 * s2' = s1' * s2 * s1 := by
    calc s2 * s1 * s2' = s1' * (s1 * (s2 * s1 * s2')) := by
          rw [← mul_assoc s1', hi1, one_mul]
      _ = s1' * (s1 * s2 * s1 * s2') := by simp only [mul_assoc]
      _ = s1' * (s2 * s1 * s2 * s2') := by rw [hbr]
      _ = s1' * s2 * s1 := by rw [mul_assoc (s2 * s1) s2 s2', hi2, mul_one, ← mul_assoc]
  constructor
  · rw [mul_one, hi2, hE1]
  · rw [mul_sub, sub_mul, hconj, mul_smul_comm, smul_mul_assoc, mul_one, hi2, map_sub, hbi,
      hEs, map_smul, hE1, mul_smul_comm, smul_mul_assoc, mul_one, hi1, sub_self]

end Wraps

section WrapSigns

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Convention D: `h = q − q⁻¹`, `z = q³/(q²+1)`; for `q > 1`, `0 < hz` and `1 < 1 + hz`. -/
theorem wrap_signs {q : K} (hq : 1 < q) :
    0 < (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) ∧ 1 < 1 + (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) := by
  have hq0 : 0 < q := by linarith
  have hinv : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hh : 0 < q - q⁻¹ := by linarith
  have hz : 0 < q ^ 3 / (q ^ 2 + 1) := by positivity
  exact ⟨mul_pos hh hz, by linarith [mul_pos hh hz]⟩

/-- The same signs, decided by one accepted lower probe `a > 1` of a cut containing `q`. -/
theorem wrap_signs_of_cut (c : Cut K) {q a : K} (hq : c.Contains q) (ha : c.lower a)
    (ha1 : 1 < a) :
    0 < (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) ∧ 1 < 1 + (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) :=
  wrap_signs (lt_of_lt_of_le ha1 (hq.1 a ha))

end WrapSigns

/-! ## L2. The γγ letter `σ₁σ₂⁻¹` in a rational model of the `(2,1)` block -/

section Letter

variable {K : Type*} [Field K]

/-- `σ₁` in the `(2,1)` block. -/
def S1 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 1; 0, -q⁻¹]
/-- `σ₂` in the `(2,1)` block. -/
def S2 (q : K) : Matrix (Fin 2) (Fin 2) K := !![-q⁻¹, 0; 1, q]
/-- `σ₂⁻¹ = σ₂ − h`. -/
def S2inv (q : K) : Matrix (Fin 2) (Fin 2) K := S2 q - (q - q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) K)
/-- The letter `V = σ₁σ₂⁻¹`. -/
def V (q : K) : Matrix (Fin 2) (Fin 2) K := S1 q * S2inv q

variable {q : K}

/-- `σ₂⁻¹ = [[−q, 0], [1, q⁻¹]]` and `V = [[1 − q², q⁻¹], [−q⁻¹, −q⁻²]]`. -/
theorem S2inv_eq : S2inv q = !![-q, 0; 1, q⁻¹] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [S2inv, S2] <;> ring

theorem V_eq (hq : q ≠ 0) : V q = !![1 - q ^ 2, q⁻¹; -q⁻¹, -(q⁻¹ * q⁻¹)] := by
  rw [V, S2inv_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem hecke₁ (hq : q ≠ 0) : S1 q * S1 q = (q - q⁻¹) • S1 q + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem hecke₂ (hq : q ≠ 0) : S2 q * S2 q = (q - q⁻¹) • S2 q + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S2, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem braid (hq : q ≠ 0) : S1 q * S2 q * S1 q = S2 q * S1 q * S2 q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S1, S2, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem S2_mul_inv (hq : q ≠ 0) : S2 q * S2inv q = 1 := by
  rw [S2inv_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S2, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem V_det (hq : q ≠ 0) : (V q).det = 1 := by
  rw [V_eq hq, Matrix.det_fin_two_of]; field_simp; ring

theorem V_trace (hq : q ≠ 0) : (V q).trace = -(q ^ 4 - q ^ 2 + 1) / q ^ 2 := by
  rw [V_eq hq, Matrix.trace_fin_two_of]; field_simp; ring

/-- Cayley–Hamilton for the letter: `V² − (tr V) V + 1 = 0`. -/
theorem V_cayley (hq : q ≠ 0) : V q * V q - (V q).trace • V q + 1 = 0 := by
  rw [V_eq hq, Matrix.trace_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem disc_factor (hq : q ≠ 0) :
    (V q).trace ^ 2 - 4 =
      (q ^ 2 - q - 1) * (q ^ 2 - q + 1) * (q ^ 2 + q - 1) * (q ^ 2 + q + 1) / q ^ 4 := by
  rw [V_trace hq]; field_simp; ring

/-- Figure-eight letter `V²` and γγ bond `V³` (`det = 1`): `tr(V²) = t² − 2`, `tr(V³) = t³ − 3t`,
and their discriminants are `t²(t² − 4)` and `(t² − 4)(t² − 1)²`. -/
theorem pow2_disc (t : K) : (t ^ 2 - 2) ^ 2 - 4 = t ^ 2 * (t ^ 2 - 4) := by ring
theorem pow3_disc (t : K) : (t ^ 3 - 3 * t) ^ 2 - 4 = (t ^ 2 - 4) * (t ^ 2 - 1) ^ 2 := by ring

theorem V_sq_trace (hq : q ≠ 0) : (V q * V q).trace = (V q).trace ^ 2 - 2 := by
  have h := congrArg Matrix.trace (V_cayley hq)
  rw [Matrix.trace_add, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one, Matrix.trace_zero,
    Fintype.card_fin, smul_eq_mul] at h
  push_cast at h
  linear_combination h

theorem V_cube_trace (hq : q ≠ 0) :
    (V q * V q * V q).trace = (V q).trace ^ 3 - 3 * (V q).trace := by
  have hc : V q * V q = (V q).trace • V q - 1 := by
    have := V_cayley hq
    rw [← sub_eq_zero]; rw [← this]; abel
  rw [hc, sub_mul, smul_mul_assoc, one_mul, Matrix.trace_sub, Matrix.trace_smul, hc,
    Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul,
    smul_eq_mul]
  push_cast
  ring

end Letter

section Window

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Unit-modulus window, no `√5`.** For `q > 0`: `tr(V)² ≤ 4 ↔ q² ≤ q + 1 ∧ 1 ≤ q² + q`. -/
theorem unit_window {q : K} (hq : 0 < q) :
    (V q).trace ^ 2 ≤ 4 ↔ (q ^ 2 ≤ q + 1 ∧ 1 ≤ q ^ 2 + q) := by
  have hq0 : q ≠ 0 := hq.ne'
  have hd := disc_factor hq0
  have p1 : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (q - 1 / 2)]
  have p2 : 0 < q ^ 2 + q + 1 := by positivity
  have p4 : 0 < q ^ 4 := by positivity
  have key : (V q).trace ^ 2 ≤ 4 ↔ (q ^ 2 - q - 1) * (q ^ 2 + q - 1) ≤ 0 := by
    have : (V q).trace ^ 2 - 4 =
        (q ^ 2 - q - 1) * (q ^ 2 + q - 1) * ((q ^ 2 - q + 1) * (q ^ 2 + q + 1) / q ^ 4) := by
      rw [hd]; ring
    have hpos : 0 < (q ^ 2 - q + 1) * (q ^ 2 + q + 1) / q ^ 4 := by positivity
    constructor
    · intro h
      have h' : (q ^ 2 - q - 1) * (q ^ 2 + q - 1) * ((q ^ 2 - q + 1) * (q ^ 2 + q + 1) / q ^ 4)
          ≤ 0 := by linarith
      by_contra hc
      push_neg at hc
      linarith [mul_pos hc hpos]
    · intro h
      have := mul_nonpos_of_nonpos_of_nonneg h hpos.le
      linarith
  rw [key]
  constructor
  · intro h
    constructor
    · by_contra hc
      push_neg at hc
      have hb : 0 < q ^ 2 + q - 1 := by linarith
      nlinarith [mul_pos (by linarith : (0 : K) < q ^ 2 - q - 1) hb]
    · by_contra hc
      push_neg at hc
      have ha : q ^ 2 - q - 1 < 0 := by linarith
      nlinarith [mul_pos (by linarith : (0 : K) < -(q ^ 2 - q - 1))
        (by linarith : (0 : K) < -(q ^ 2 + q - 1))]
  · rintro ⟨h1, h2⟩
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)

/-- The window decided by cut probes: a lower probe `a` with `1/2 ≤ a`, `1 ≤ a² + a`, and an
upper probe `b` with `b² ≤ b + 1`. -/
theorem unit_window_of_cut (c : Cut K) {q a b : K} (hq : c.Contains q) (ha : c.lower a)
    (hb : c.upper b) (ha2 : 1 / 2 ≤ a) (haw : 1 ≤ a ^ 2 + a) (hbw : b ^ 2 ≤ b + 1) :
    (V q).trace ^ 2 ≤ 4 := by
  have haq := hq.1 a ha
  have hqb := hq.2 b hb
  have hq0 : 0 < q := by linarith
  rw [unit_window hq0]
  constructor
  · nlinarith [mul_nonneg (by linarith : (0 : K) ≤ b - q) (by linarith : (0 : K) ≤ b + q - 1)]
  · nlinarith [mul_nonneg (by linarith : (0 : K) ≤ q - a) (by linarith : (0 : K) ≤ q + a + 1)]

/-- The rational probes `11/10 ≤ q₀ ≤ 111/100` (proton pin `q₀ ≈ 1.10998`) satisfy the window
certificates. -/
theorem q0_window :
    (1 / 2 : ℚ) ≤ 11 / 10 ∧ (1 : ℚ) ≤ (11 / 10) ^ 2 + 11 / 10 ∧
      ((111 / 100 : ℚ)) ^ 2 ≤ 111 / 100 + 1 := by norm_num

/-! ## L3. The isoradial angle as an element of `K` -/

/-- `tr V ≠ 0` (indeed `< 0`) for every `q ≠ 0`. -/
theorem V_trace_neg {q : K} (hq : q ≠ 0) : (V q).trace < 0 := by
  rw [V_trace hq]
  have : 0 < q ^ 4 - q ^ 2 + 1 := by nlinarith [sq_nonneg (q ^ 2 - 1 / 2)]
  have : 0 < q ^ 2 := by positivity
  apply div_neg_of_neg_of_pos <;> linarith

/-- In the window, `cos θ = tr/2` has `cos²θ ≤ 1`, and `tan²θ = (4 − tr²)/tr² ≥ 0`. -/
theorem tan_sq_nonneg {q : K} (hq : 0 < q) (hw : q ^ 2 ≤ q + 1 ∧ 1 ≤ q ^ 2 + q) :
    ((V q).trace / 2) ^ 2 ≤ 1 ∧ 0 ≤ (4 - (V q).trace ^ 2) / (V q).trace ^ 2 := by
  have h4 := (unit_window hq).2 hw
  constructor
  · rw [div_pow]; linarith
  · apply div_nonneg <;> nlinarith

end Window

/-! ## L3b. Kenyon's `c = tan θ` as a located cut, with no `Coev`

The square root of `s ≥ 0` is presented by the cut with lower probes `a ≤ 0 ∨ a² ≤ s` and upper
probes `0 ≤ b ∧ s ≤ b²`. `ev` is monotonicity of `x ↦ x²` on `x ≥ 0` (`sqrtCut`). Locatedness is
bisection from `[0, s + 1]` with the explicit modulus `(s + 1)/2ⁿ ≤ ε` (`sqrtCut_located`); it uses
only that `K` is Archimedean (true of `ℚ`), not `Coev`. In a non-Archimedean ordering (e.g. `ℚ(q)`
with `q − 1` infinitesimal) the squeeze can fail, so locatedness is stated for Archimedean `K`.
`kenyonCut`: the cut of `tan θ` for the γγ letter in the unit window. -/

section SqrtCut

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The cut of `√s`, `s ≥ 0`. -/
def sqrtCut (s : K) : Cut K where
  lower a := a ≤ 0 ∨ a ^ 2 ≤ s
  upper b := 0 ≤ b ∧ s ≤ b ^ 2
  lower_down a a' h ha := by
    rcases le_or_gt a' 0 with h0 | h0
    · exact Or.inl h0
    · right
      rcases ha with ha | ha
      · linarith
      · nlinarith
  upper_up b b' h hb := ⟨by linarith [hb.1], by nlinarith [hb.1, hb.2]⟩
  ev a b ha hb := by
    rcases ha with ha | ha
    · linarith [hb.1]
    · by_contra hc
      push_neg at hc
      nlinarith [hb.1, hb.2]

theorem sqrtCut_contains {s r : K} (hr : 0 ≤ r) (hrs : r ^ 2 = s) : (sqrtCut s).Contains r := by
  constructor
  · intro a ha
    rcases ha with ha | ha
    · linarith
    · by_contra hc; push_neg at hc; nlinarith
  · intro b hb
    by_contra hc; push_neg at hc; nlinarith [hb.1, hb.2]

/-- One bisection step from `[a, b]`. -/
def bisect (s : K) : ℕ → K × K
  | 0 => (0, s + 1)
  | n + 1 =>
    let p := bisect s n
    if ((p.1 + p.2) / 2) ^ 2 ≤ s then ((p.1 + p.2) / 2, p.2) else (p.1, (p.1 + p.2) / 2)

theorem bisect_spec {s : K} (hs : 0 ≤ s) (n : ℕ) :
    0 ≤ (bisect s n).1 ∧ (sqrtCut s).lower (bisect s n).1 ∧ (sqrtCut s).upper (bisect s n).2 ∧
      (bisect s n).2 - (bisect s n).1 = (s + 1) / 2 ^ n := by
  induction n with
  | zero =>
    simp only [bisect]
    refine ⟨le_refl 0, Or.inl (le_refl 0), ⟨by linarith, by nlinarith⟩, by simp⟩
  | succ n ih =>
    obtain ⟨h0, hl, hu, hw⟩ := ih
    have hab : (bisect s n).1 ≤ (bisect s n).2 := (sqrtCut s).ev _ _ hl hu
    simp only [bisect]
    split_ifs with hm
    · refine ⟨by linarith, Or.inr hm, hu, ?_⟩
      rw [pow_succ, ← div_div, ← hw]; ring
    · push_neg at hm
      refine ⟨h0, hl, ⟨by linarith [hu.1], hm.le⟩, ?_⟩
      rw [pow_succ, ← div_div, ← hw]; ring

/-- **Located with no `Coev`**: bisection with modulus `(s + 1)/2ⁿ`. -/
theorem sqrtCut_located [Archimedean K] {s : K} (hs : 0 ≤ s) : (sqrtCut s).Located := by
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_gt ((s + 1) / ε)
  obtain ⟨h0, hl, hu, hw⟩ := bisect_spec hs n
  refine ⟨_, _, hl, hu, ?_⟩
  rw [hw]
  have h2 : (n : K) < 2 ^ n := by exact_mod_cast Nat.lt_two_pow_self
  have hpos : (0 : K) < 2 ^ n := by positivity
  rw [div_le_iff₀ hpos]
  rw [div_lt_iff₀ hε] at hn
  nlinarith

/-- Kenyon's conductance `c = tan θ` of the γγ letter in the unit window, as a cut: located with
no `Coev` over any Archimedean `K`, and containing every nonnegative square root of `tan²θ`. -/
def kenyonCut (q : K) : Cut K := sqrtCut ((4 - (V q).trace ^ 2) / (V q).trace ^ 2)

theorem kenyonCut_located [Archimedean K] {q : K} (hq : 0 < q)
    (hw : q ^ 2 ≤ q + 1 ∧ 1 ≤ q ^ 2 + q) : (kenyonCut q).Located :=
  sqrtCut_located (tan_sq_nonneg hq hw).2

end SqrtCut

/-! ## F. The formal side: everything in the Hecke parameter `h = q − q⁻¹`

Owner, 2026-11-30: *"can we work in categorical R? or R[[sometihng formtal]]?"*. In the Hecke
parameter `h = q − q⁻¹` (the corpus's `σ² = hσ + 1`), the letter's trace is a **polynomial**:
`tr V = −(1 + h²)` and `tr² − 4 = (h² − 1)(h² + 3)` (`trace_h`, `disc_h`), so unit modulus is
`h² ≤ 1` (`window_iff_h`). In any ordered field where `|h| < 1`, in particular in `ℚ((h))` with
`h > 0` infinitesimal (the leading-coefficient order; that this is an ordered field is standard but
**not** in Mathlib and not formalised here), the eigenvalues are strictly unimodular
(`unit_strict_of_h`). The wraps' signs need only `h > 0` (`one_lt_of_h_pos`). At `q = 1`, `V` is
the 3-cycle `[[0,1],[−1,−1]]` with `V³ = 1` (`V_one`, `V_one_cube`); `tan²θ = (1 − h²)(3 + h²)/(1 + h²)²`
(`tan_sq_h`). Series coefficients (Hensel lift of the eigenvalues in `ℚ(ω)[[h]]`, `tan θ` in
`ℚ(√3)[[h]]`) are computed exactly in `f8_formal_spectra_probe.py`, not here. -/

section Formal

variable {K : Type*} [Field K]

theorem trace_h {q : K} (hq : q ≠ 0) : (V q).trace = -(1 + (q - q⁻¹) ^ 2) := by
  rw [V_trace hq]; field_simp; ring

theorem disc_h {q : K} (hq : q ≠ 0) :
    (V q).trace ^ 2 - 4 = ((q - q⁻¹) ^ 2 - 1) * ((q - q⁻¹) ^ 2 + 3) := by
  rw [trace_h hq]; ring

theorem tan_sq_h {q : K} (hq : q ≠ 0) :
    (4 - (V q).trace ^ 2) / (V q).trace ^ 2 =
      (1 - (q - q⁻¹) ^ 2) * (3 + (q - q⁻¹) ^ 2) / (1 + (q - q⁻¹) ^ 2) ^ 2 := by
  rw [trace_h hq]; congr 1 <;> ring

theorem V_one : V (1 : K) = !![0, 1; -1, -1] := by
  rw [V_eq one_ne_zero]; ext i j; fin_cases i <;> fin_cases j <;> simp <;> norm_num

theorem V_one_cube : V (1 : K) * V 1 * V 1 = 1 := by
  rw [V_one]; ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num

end Formal

section FormalOrder

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem window_iff_h {q : K} (hq : q ≠ 0) : (V q).trace ^ 2 ≤ 4 ↔ (q - q⁻¹) ^ 2 ≤ 1 := by
  have hd := disc_h hq
  have h3 : 0 < (q - q⁻¹) ^ 2 + 3 := by positivity
  constructor
  · intro h; by_contra hc; push_neg at hc; nlinarith [mul_pos (by linarith : (0:K) < (q - q⁻¹) ^ 2 - 1) h3]
  · intro h; nlinarith [mul_nonpos_of_nonpos_of_nonneg (by linarith : (q - q⁻¹) ^ 2 - 1 ≤ 0) h3.le]

/-- Strict unit modulus whenever `|h| < 1`, e.g. for `h` a positive infinitesimal. -/
theorem unit_strict_of_h {q : K} (hq : q ≠ 0) (h1 : q - q⁻¹ < 1) (h2 : -1 < q - q⁻¹) :
    (V q).trace ^ 2 < 4 := by
  have hd := disc_h hq
  have hsq : (q - q⁻¹) ^ 2 < 1 := by nlinarith
  have h3 : 0 < (q - q⁻¹) ^ 2 + 3 := by positivity
  nlinarith [mul_pos (by linarith : (0:K) < 1 - (q - q⁻¹) ^ 2) h3]

/-- `h = q − q⁻¹ > 0` with `q > 0` gives `q > 1`, so `wrap_signs` applies. -/
theorem one_lt_of_h_pos {q : K} (hq : 0 < q) (hh : 0 < q - q⁻¹) : 1 < q := by
  by_contra hc; push_neg at hc
  have : 1 ≤ q⁻¹ := one_le_inv₀ hq |>.mpr hc
  linarith

end FormalOrder

/-! ## D. The eigenvalue `λ` as a generator (owner: "restate like w/ q-divided powers")

As `q` is a generator with `h = q − q⁻¹` and no square root, take the eigenvalue `λ` of the letter
as a generator: `L = AdjoinRoot (X² − tX + 1)` over `K`, `t = tr V = −(1 + h²)`. With `μ = t − λ`
(`= λ⁻¹`, `lam_mul_mu`), `h_λ := λ − μ` has `h_λ² = t² − 4 ∈ K` (`hlam_sq`), the exact analogue of `h`.
The `λ`-integers `[n]_λ = U_{n−1}(t/2)` come from integer polynomials in `t` by the Chebyshev
recursion (`lamInt`, `lamInt_spec`: `h_λ·[n]_λ = λⁿ − μⁿ`), so `λ`-divided powers `xⁿ/[n]_λ!` have
coefficients in `K`. Kenyon's weight is the Cayley transform `i·tan θ = (λ² − 1)/(λ² + 1) = h_λ/t`
(`cayley`), an element of `L`; its square is `(t² − 4)/t² = −tan²θ ∈ K`. At `h = 0`, `t = −1` and
`h_λ² = −3` (`λ = ω`). Only the sign of `tan θ` needs an order: `tan²θ ≥ 0` (`tan_sq_nonneg`) and
`t < 0` (`V_trace_neg`). No root, no `Coev`. -/

section Lambda

open Polynomial

variable {K : Type*} [Field K] (t : K)

/-- The quadratic algebra `K[λ]/(λ² − tλ + 1)`. -/
abbrev LamAlg := AdjoinRoot (X ^ 2 - C t * X + 1 : K[X])

/-- The generator `λ`. -/
noncomputable def lam : LamAlg t := AdjoinRoot.root _
/-- `μ = t − λ`, the other root. -/
noncomputable def mu : LamAlg t := algebraMap K (LamAlg t) t - lam t

theorem lam_sq : lam t ^ 2 = algebraMap K (LamAlg t) t * lam t - 1 := by
  have h := AdjoinRoot.eval₂_root (X ^ 2 - C t * X + 1 : K[X])
  simp only [eval₂_add, eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C, eval₂_one] at h
  rw [lam, AdjoinRoot.algebraMap_eq]
  linear_combination h

theorem lam_mul_mu : lam t * mu t = 1 := by
  have h := lam_sq t
  simp only [mu]
  linear_combination -h

/-- `h_λ = λ − λ⁻¹` squares into `K`: `h_λ² = t² − 4`. -/
theorem hlam_sq : (lam t - mu t) ^ 2 = algebraMap K (LamAlg t) (t ^ 2 - 4) := by
  have h := lam_sq t
  simp only [mu, map_sub, map_pow, map_ofNat]
  linear_combination 4 * h

/-- The `λ`-integers as integer polynomials in `t`: `[0] = 0`, `[1] = 1`, `[n+2] = t[n+1] − [n]`. -/
noncomputable def lamIntPoly : ℕ → ℤ[X]
  | 0 => 0
  | 1 => 1
  | n + 2 => X * lamIntPoly (n + 1) - lamIntPoly n

/-- `[n]_λ` evaluated at `t`. -/
noncomputable def lamInt (n : ℕ) : K := aeval t (lamIntPoly n)

theorem lamInt_spec (n : ℕ) :
    (lam t - mu t) * algebraMap K (LamAlg t) (lamInt t n) = lam t ^ n - mu t ^ n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [lamInt, lamIntPoly]
    | 1, _ => simp [lamInt, lamIntPoly]
    | n + 2, ih =>
      have h1 := ih (n + 1) (by omega)
      have h0 := ih n (by omega)
      have hs : lam t + mu t = algebraMap K (LamAlg t) t := by rw [mu]; ring
      have hp : lam t * mu t = 1 := lam_mul_mu t
      simp only [lamInt, lamIntPoly, map_sub, map_mul, aeval_X] at h1 h0 ⊢
      rw [mul_sub, ← mul_assoc, mul_comm (lam t - mu t), mul_assoc, h1, h0, ← hs]
      linear_combination (lam t ^ n - mu t ^ n) * hp

/-- Kenyon's weight as the Cayley transform of `λ²`: `(λ² − 1) = (h_λ / t)(λ² + 1)`, i.e.
`i·tan θ = (λ² − 1)/(λ² + 1) = h_λ / t` in `L`. -/
theorem cayley (ht : t ≠ 0) :
    lam t ^ 2 - 1 = ((lam t - mu t) * algebraMap K (LamAlg t) t⁻¹) * (lam t ^ 2 + 1) := by
  have hl := lam_sq t
  have hp := lam_mul_mu t
  have hinv : algebraMap K (LamAlg t) t * algebraMap K (LamAlg t) t⁻¹ = 1 := by
    rw [← map_mul, mul_inv_cancel₀ ht, map_one]
  simp only [mu]
  set a := algebraMap K (LamAlg t) t
  set u := algebraMap K (LamAlg t) t⁻¹
  linear_combination (-(1 + (2 * lam t - a) * u)) * hl + (-((2 * lam t - a) * lam t)) * hinv

end Lambda

section GoldenH

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The clean form: for `q > 0`, `h² ≤ 1 ↔ φ⁻¹ ≤ q ≤ φ` (`q² ≤ q + 1 ∧ 1 ≤ q² + q`). -/
theorem h_sq_le_one_iff_golden {q : K} (hq : 0 < q) :
    (q - q⁻¹) ^ 2 ≤ 1 ↔ (q ^ 2 ≤ q + 1 ∧ 1 ≤ q ^ 2 + q) := by
  rw [← window_iff_h hq.ne', unit_window hq]

end GoldenH

end QOU.MTower.F8.LawvereSpectra
