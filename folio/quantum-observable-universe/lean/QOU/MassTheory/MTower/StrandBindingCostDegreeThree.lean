import QOU.MassTheory.MTower.StrandBindingCost

/-!
# The binding cost at degrees two and three: three-strand words at colour one

Continues `StrandBindingCost`. Any commutative ring; no measured value, no infinite sum.

**Human statement.** Three strands of degree `k` split into the channels `(3)`, `(2,1)`, `(1,1,1)`,
with multiplicities `1, 2, 1`. The degree enters only through the three dimensions. The channel
traces of a word do not depend on `k`: they follow from the quadratic relation, the braid relation
and the three numbers `τ 1`, `τ a`, `τ (a b)` of a trace `τ`.

* `dim_three_strands`: `D₃ + 2 D₂₁ + D₁₁₁ = [k]³` for every degree `k ≥ 2`.
* `trace_half_twist`, `trace_core`: the trace of `a b a` and of `(a b⁻¹)³`, for any trace.
* `mixed_channel_trace`: on `(2,1)`, `τ (a b) = −1`, because the full twist is `1` there.
* `chart_half_twist_two`, `chart_half_twist_three`, `chart_core_two`, `chart_core_three`: the
  charts of the two words at degree two and at degree three, where `(1,1,1)` has dimension `1`.

**What degree three leaves open.** Three factors have two candidates each. Both are stated and
none is chosen.

* *Colours summed.* The one-row tower (`oneRow_degree_three`), or every shape with at most two
  rows. `shapeCost_eq` writes the second as the first plus the two-row colours, and
  `twoRow_first` gives dimension `[3]` to the first new colour, so the extra part is not empty.
* *Slot function.* Levels `q⁻¹, q⁻³, …` (Hecke algebra route) or the weighted levels of the Verma
  module of `sl₃` at `−ρ`. `slot_hecke_second`, `slot_verma_second` give the second normalised
  power sum, `1/[2]` and `1/([2][4])`; `slot_candidates_agree_iff`: they agree only if `[4] = 1`.
* *Averaged letters.* `averaged_letter_iff`: averaging the crossing of `F` and averaging the whole
  quark crossing give proportional letters exactly when the square of the colour scalar is `1`.

The channel dimensions are inputs (hook-content formula), as is the splitting into channels.

-- Ref: [leitner2026] docs/audits/2027-01-01-binding-cost-of-a-strand.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QStep

variable {R : Type*} [CommRing R] {q qi : R}

/-! ### Quantum integers -/

theorem qIntSym_step (n : ℕ) : qIntSym q qi (n + 1) = q * qIntSym q qi n + qi ^ n := by
  simp only [qIntSym]
  rw [sum_range_succ', mul_sum]
  congr 1
  · refine sum_congr rfl fun i hi => ?_
    rw [show n + 1 - 1 - (i + 1) = n - 1 - i by omega]
    ring
  · simp

theorem qIntSym_rec (hqq : q * qi = 1) (n : ℕ) :
    qIntSym q qi (n + 2) = (q + qi) * qIntSym q qi (n + 1) - qIntSym q qi n := by
  rw [qIntSym_step (n + 1), pow_succ]
  linear_combination (-qi) * qIntSym_step (q := q) (qi := qi) n - qIntSym q qi n * hqq

theorem qIntSym_two' : qIntSym q qi 2 = q + qi := by simp [qIntSym, sum_range_succ, add_comm]

/-- `[n+2] [n] = [n+1]² − 1`. -/
theorem qIntSym_cassini (hqq : q * qi = 1) (n : ℕ) :
    qIntSym q qi (n + 2) * qIntSym q qi n = qIntSym q qi (n + 1) ^ 2 - 1 := by
  induction n with
  | zero => simp [qIntSym]
  | succ n ih =>
    rw [show n + 1 + 2 = (n + 1) + 2 from rfl, qIntSym_rec hqq (n + 1)]
    rw [show n + 1 + 1 = n + 2 from rfl]
    linear_combination ih - qIntSym q qi (n + 2) * qIntSym_rec hqq n

/-! ### The three channels of three strands -/

variable (q qi) in
/-- `D` is the dimension of the channel `(3)` at degree `k`. -/
def IsThreeRow (k : ℕ) (D : R) : Prop :=
  qIntSym q qi 2 * qIntSym q qi 3 * D =
    qIntSym q qi k * qIntSym q qi (k + 1) * qIntSym q qi (k + 2)

variable (q qi) in
/-- `D` is the dimension of the channel `(2,1)` at degree `k`. -/
def IsMixed (k : ℕ) (D : R) : Prop :=
  qIntSym q qi 3 * D = qIntSym q qi k * qIntSym q qi (k + 1) * qIntSym q qi (k - 1)

/-- **Dimension count**, at every degree `k = m + 2`: `D₃ + 2 D₂₁ + D₁₁₁ = [k]³`. -/
theorem dim_three_strands (hqq : q * qi = 1) (h2 : IsUnit (qIntSym q qi 2))
    (h3 : IsUnit (qIntSym q qi 3)) (m : ℕ) {D M E : R} (hD : IsThreeRow q qi (m + 2) D)
    (hM : IsMixed q qi (m + 2) M) (hE : IsThreeColumn q qi (m + 2) E) :
    D + 2 * M + E = qIntSym q qi (m + 2) ^ 3 := by
  refine (h2.mul h3).mul_left_cancel ?_
  unfold IsThreeRow at hD
  unfold IsMixed at hM
  unfold IsThreeColumn at hE
  rw [show m + 2 - 1 = m + 1 by omega] at hM hE
  rw [show m + 2 - 2 = m by omega] at hE
  have r0 := qIntSym_rec hqq m
  have r1 := qIntSym_rec hqq (m + 1)
  have r2 := qIntSym_rec hqq (m + 2)
  have c1 := qIntSym_cassini hqq (m + 1)
  have t3 : qIntSym q qi 3 = (q + qi) ^ 2 - 1 := by
    rw [qIntSym_rec hqq 1, qIntSym_two']; simp [qIntSym]; ring
  rw [qIntSym_two'] at *
  simp only [show m + 1 + 2 = m + 3 from rfl, show m + 1 + 1 = m + 2 from rfl,
    show m + 2 + 2 = m + 4 from rfl, show m + 2 + 1 = m + 3 from rfl] at *
  generalize qIntSym q qi m = y0 at *
  generalize qIntSym q qi (m + 1) = y1 at *
  generalize qIntSym q qi (m + 2) = y2 at *
  generalize qIntSym q qi (m + 3) = y3 at *
  generalize qIntSym q qi (m + 4) = y4 at *
  generalize q + qi = c at *
  have e0 : y0 = c * y1 - y2 := by linear_combination r0
  have e1 : y1 = c * y2 - y3 := by linear_combination r1
  rw [t3] at hM ⊢
  rw [t3] at hD hE
  have key : y2 * y3 * y4 + 2 * c * (y2 * y3 * y1) + y2 * y1 * y0 = c * (c ^ 2 - 1) * y2 ^ 3 := by
    rw [r2, e0, e1]; ring
  linear_combination hD + 2 * c * hM + hE + key

theorem threeRow_degree_two (h2 : IsUnit (qIntSym q qi 2))
    (h3 : IsUnit (qIntSym q qi 3)) {D : R} (hD : IsThreeRow q qi 2 D) : D = qIntSym q qi 4 := by
  refine (h2.mul h3).mul_left_cancel ?_
  rw [hD]

theorem threeRow_degree_three (h3 : IsUnit (qIntSym q qi 3)) {D : R}
    (hD : IsThreeRow q qi 3 D) : qIntSym q qi 2 * D = qIntSym q qi 4 * qIntSym q qi 5 := by
  refine h3.mul_left_cancel ?_
  unfold IsThreeRow at hD
  linear_combination hD

theorem mixed_degree_two (h3 : IsUnit (qIntSym q qi 3)) {D : R} (hD : IsMixed q qi 2 D) :
    D = qIntSym q qi 2 := by
  refine h3.mul_left_cancel ?_
  rw [hD]
  simp [qIntSym, mul_comm]

theorem mixed_degree_three (h3 : IsUnit (qIntSym q qi 3)) {D : R} (hD : IsMixed q qi 3 D) :
    D = qIntSym q qi 2 * qIntSym q qi 4 := by
  refine h3.mul_left_cancel ?_
  rw [hD]
  ring

/-! ### Traces of the words, for any trace on two braid generators -/

section Trace

variable {A : Type*} [Ring A] [Algebra R A] (τ : A →+ R) {a b : A} {h d u v : R}

/-- The data of a trace on two generators with a quadratic relation and the braid relation. -/
structure IsBraidTrace (τ : A →+ R) (a b : A) (h d u v : R) : Prop where
  smul : ∀ (c : R) (x : A), τ (c • x) = c * τ x
  comm : ∀ x y : A, τ (x * y) = τ (y * x)
  sq_a : a * a = h • a + 1
  sq_b : b * b = h • b + 1
  braid : a * b * a = b * a * b
  one : τ 1 = d
  left : τ a = u
  right : τ b = u
  two : τ (a * b) = v

variable {τ} (H : IsBraidTrace τ a b h d u v)
include H

/-- The trace of the half twist `a b a`. -/
theorem trace_half_twist : τ (a * b * a) = h * v + u := by
  rw [H.comm, ← mul_assoc, H.sq_a, add_mul, one_mul, smul_mul_assoc, map_add, H.smul, H.two,
    H.right]

private theorem sq_a' (x : A) : a * (a * x) = h • (a * x) + x := by
  rw [← mul_assoc, H.sq_a, add_mul, smul_mul_assoc, one_mul]

private theorem trace_a3b : τ (a * a * a * b) = (h ^ 2 + 1) * v + h * u := by
  have e : a * a * a * b = (h * h) • (a * b) + h • b + a * b := by
    simp only [mul_assoc, H.sq_a, H.sq_b, sq_a' H, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul,
      mul_one, smul_add]
    module
  rw [e, map_add, map_add, H.smul, H.smul, H.two, H.right]
  ring

private theorem trace_a4b : τ (a * a * (b * (a * a))) = (h ^ 3 + 2 * h) * v + (h ^ 2 + 1) * u := by
  have e : a * a * (a * a) * b = h • (a * a * a * b) + a * a * b := by
    simp only [mul_assoc, H.sq_a, H.sq_b, sq_a' H, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul,
      mul_one, smul_add]
  have e2 : a * a * b = h • (a * b) + b := by rw [H.sq_a, add_mul, smul_mul_assoc, one_mul]
  rw [← mul_assoc, H.comm, ← mul_assoc, e, e2, map_add, map_add, H.smul, H.smul, trace_a3b H,
    H.two, H.right]
  ring

private theorem trace_a2b2 : τ (a * a * (b * b)) = h ^ 2 * v + 2 * h * u + d := by
  have e : a * a * (b * b) = (h * h) • (a * b) + h • a + h • b + 1 := by
    simp only [mul_assoc, H.sq_a, H.sq_b, sq_a' H, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul,
      mul_one, smul_add]
    module
  rw [e, map_add, map_add, map_add, H.smul, H.smul, H.smul, H.two, H.left, H.right, H.one]
  ring

/-- The trace of the full twist `(a b)³`. -/
theorem trace_full_twist :
    τ (a * b * (a * b) * (a * b)) = (h ^ 4 + 3 * h ^ 2) * v + (h ^ 3 + 3 * h) * u + d := by
  have e1 : a * b * (a * b) * (a * b) = a * b * (a * a) * (b * a) := by
    calc a * b * (a * b) * (a * b) = (a * b * a) * (b * a * b) := by noncomm_ring
      _ = (a * b * a) * (a * b * a) := by rw [H.braid]
      _ = _ := by noncomm_ring
  have e2 : a * b * (a * a) * (b * a) = h • (a * a * (b * (a * a))) + a * (b * b) * a := by
    have e3 : a * a * (b * (a * a)) = a * (b * a * b) * a := by
      rw [← H.braid]; simp only [mul_assoc]
    rw [e3, H.sq_a]
    simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
  rw [e1, e2, map_add, H.smul, trace_a4b H, H.comm, ← mul_assoc, trace_a2b2 H]
  ring

/-- **The core word.** With `b⁻¹ = b − h`, the trace of `(a b⁻¹)³` is
`h⁴ v − h⁵ u + (1 − h⁴) d`. -/
theorem trace_core : τ (a * (b - h • 1) * (a * (b - h • 1)) * (a * (b - h • 1))) =
    h ^ 4 * v - h ^ 5 * u + (1 - h ^ 4) * d := by
  have hx : a * (b - h • (1 : A)) = a * b - h • a := by
    rw [mul_sub, mul_smul_comm, mul_one]
  have e : (a * b - h • a) * (a * b - h • a) * (a * b - h • a) =
      a * b * (a * b) * (a * b)
        - h • (a * b * (a * b) * a + a * b * (a * (a * b)) + a * (a * b * (a * b)))
        + (h * h) • (a * b * (a * a) + a * (a * b * a) + a * (a * (a * b)))
        - (h * h * h) • (a * a * a) := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
    module
  have t1 : τ (a * b * (a * b) * a) = (h ^ 3 + 2 * h) * v + (h ^ 2 + 1) * u := by
    rw [← trace_a4b H]
    congr 1
    calc a * b * (a * b) * a = a * (b * a * b) * a := by noncomm_ring
      _ = a * (a * b * a) * a := by rw [H.braid]
      _ = _ := by noncomm_ring
  have t2 : τ (a * b * (a * (a * b))) = (h ^ 3 + 2 * h) * v + (h ^ 2 + 1) * u := by
    rw [← t1, H.comm (a * b) (a * (a * b)), H.comm (a * b * (a * b)) a]
    simp only [mul_assoc]
  have t3 : τ (a * (a * b * (a * b))) = (h ^ 3 + 2 * h) * v + (h ^ 2 + 1) * u := by
    rw [← t1, H.comm]
  have s0 : a * (a * (a * b)) = a * a * a * b := by noncomm_ring
  have s1 : τ (a * b * (a * a)) = (h ^ 2 + 1) * v + h * u := by
    rw [H.comm, ← trace_a3b H, ← mul_assoc]
  have s2 : τ (a * (a * b * a)) = (h ^ 2 + 1) * v + h * u := by
    rw [← mul_assoc, H.comm, ← trace_a3b H]
    simp only [mul_assoc]
  have c3 : τ (a * a * a) = (h ^ 2 + 1) * u + h * d := by
    have e3 : a * a * a = (h * h) • a + h • 1 + a := by
      rw [H.sq_a, add_mul, smul_mul_assoc, H.sq_a, one_mul]
      module
    rw [e3, map_add, map_add, H.smul, H.smul, H.left, H.one]
    ring
  rw [hx, e, map_sub, map_add, map_sub, H.smul, H.smul, H.smul, map_add, map_add, map_add,
    map_add, trace_full_twist H, t1, t2, t3, s1, s2, s0, trace_a3b H, c3]
  ring

/-- **The channel `(2,1)`.** It has dimension two and the crossing has each eigenvalue once, so
`τ 1 = 2`, `τ a = h`. The full twist is `1` there. Hence `τ (a b) = −1`. -/
theorem mixed_channel_trace (hd : d = 2) (hu : u = h) (hh : IsUnit (h ^ 2 * (h ^ 2 + 3)))
    (hft : a * b * (a * b) * (a * b) = 1) : v = -1 := by
  have e := trace_full_twist H
  rw [hft, H.one, hd, hu] at e
  refine hh.mul_left_cancel ?_
  linear_combination -e

/-- On `(2,1)` the half twist has trace zero. -/
theorem mixed_half_twist (hu : u = h) (hv : v = -1) : τ (a * b * a) = 0 := by
  rw [trace_half_twist H, hu, hv]; ring

/-- On `(2,1)` the core word has trace `2 − h⁴ (h² + 3)`. -/
theorem mixed_core (hd : d = 2) (hu : u = h) (hv : v = -1) :
    τ (a * (b - h • 1) * (a * (b - h • 1)) * (a * (b - h • 1))) = 2 - h ^ 4 * (h ^ 2 + 3) := by
  rw [trace_core H, hd, hu, hv]; ring

end Trace

/-- Non-vacuity, and the channel `(3)`: the crossing is the scalar `q`. -/
theorem isBraidTrace_row (hqq : q * qi = 1) :
    IsBraidTrace (AddMonoidHom.id R) q q (q - qi) 1 q (q * q) where
  smul c x := by simp
  comm x y := mul_comm x y
  sq_a := by rw [smul_eq_mul]; linear_combination hqq
  sq_b := by rw [smul_eq_mul]; linear_combination hqq
  braid := rfl
  one := rfl
  left := rfl
  right := rfl
  two := rfl

/-- The channel `(1,1,1)`: the crossing is the scalar `−q⁻¹`. -/
theorem isBraidTrace_column (hqq : q * qi = 1) :
    IsBraidTrace (AddMonoidHom.id R) (-qi) (-qi) (q - qi) 1 (-qi) (qi * qi) where
  smul c x := by simp
  comm x y := mul_comm x y
  sq_a := by rw [smul_eq_mul]; linear_combination hqq
  sq_b := by rw [smul_eq_mul]; linear_combination hqq
  braid := rfl
  one := rfl
  left := rfl
  right := rfl
  two := by simp

/-! ### The charts at colour one -/

/-- The three channels. -/
inductive Channel | row | mixed | column
  deriving DecidableEq

instance : Fintype Channel where
  elems := {Channel.row, Channel.mixed, Channel.column}
  complete c := by cases c <;> simp

/-- A value for each channel. -/
def Channel.pick (x y z : R) : Channel → R
  | .row => x
  | .mixed => y
  | .column => z

theorem sum_channel (f : Channel → R) : ∑ c, f c = f .row + f .mixed + f .column := by
  change ∑ c ∈ ({Channel.row, Channel.mixed, Channel.column} : Finset Channel), f c = _
  simp [add_assoc]

/-- The chart of a word with channel traces `t₃, t₂₁, t₁₁₁`. Here `e` is the inverse of the
multiplicity `2`. -/
def IsChartThree (D M E e t3 t21 t111 N x : R) : Prop :=
  IsChart (univ : Finset Channel) (Channel.pick D M E) (Channel.pick 1 e 1)
    (Channel.pick t3 t21 t111) N x

theorem isChartThree_iff {D M E e t3 t21 t111 N x : R} :
    IsChartThree D M E e t3 t21 t111 N x ↔
      x * (N * (D * t3 ^ 2 + M * t21 ^ 2 * e + E * t111 ^ 2)) =
        (D * t3 + M * t21 + E * t111) ^ 2 := by
  simp [IsChartThree, IsChart, sum_channel, Channel.pick]

/-- **Half twist, any degree.** Its traces are `q³, 0, −q⁻³`. -/
theorem chart_half_twist {D M E e N x : R}
    (hx : IsChartThree D M E e (q ^ 3) 0 (-qi ^ 3) N x) :
    x * (N * (q ^ 6 * D + qi ^ 6 * E)) = (q ^ 3 * D - qi ^ 3 * E) ^ 2 := by
  rw [isChartThree_iff] at hx
  linear_combination hx

/-- Half twist at degree two: `x [2]³ = [4]`. -/
theorem chart_half_twist_two (hqq : q * qi = 1) (h2 : IsUnit (qIntSym q qi 2))
    (h3 : IsUnit (qIntSym q qi 3)) (h4 : IsUnit (qIntSym q qi 4)) {D M E e x : R}
    (hD : IsThreeRow q qi 2 D) (hE : IsThreeColumn q qi 2 E)
    (hx : IsChartThree D M E e (q ^ 3) 0 (-qi ^ 3) (qIntSym q qi 2 ^ 3) x) :
    x * qIntSym q qi 2 ^ 3 = qIntSym q qi 4 := by
  have h := chart_half_twist hx
  rw [threeRow_degree_two h2 h3 hD, singlet_degree_two h2 h3 hE] at h
  have hq : IsUnit (q ^ 6) := (IsUnit.of_mul_eq_one _ hqq).pow 6
  refine (hq.mul h4).mul_left_cancel ?_
  linear_combination h

/-- Half twist at degree three: `x [3]³ (q⁶ D + q⁻⁶) = (q³ D − q⁻³)²` with `[2] D = [4][5]`.
The terms without `D` are those of the channel `(1,1,1)`. -/
theorem chart_half_twist_three (h2 : IsUnit (qIntSym q qi 2)) (h3 : IsUnit (qIntSym q qi 3))
    {D M E e x : R} (hE : IsThreeColumn q qi 3 E)
    (hx : IsChartThree D M E e (q ^ 3) 0 (-qi ^ 3) (qIntSym q qi 3 ^ 3) x) :
    x * (qIntSym q qi 3 ^ 3 * (q ^ 6 * D + qi ^ 6)) = (q ^ 3 * D - qi ^ 3) ^ 2 := by
  have h := chart_half_twist hx
  rw [singlet_degree_three h2 h3 hE] at h
  linear_combination h

/-- **Core word, any degree.** Its traces are `1, 2 − w, 1` with `w = h⁴ (h² + 3)`. With
`N = D₃ + 2 D₂₁ + D₁₁₁`, `x N (2 N − w (4 − w) D₂₁) = 2 (N − w D₂₁)²`. -/
theorem chart_core {D M E e N w x : R} (he : 2 * e = 1) (hN : D + 2 * M + E = N)
    (hx : IsChartThree D M E e 1 (2 - w) 1 N x) :
    x * (N * (2 * N - w * (4 - w) * M)) = 2 * (N - w * M) ^ 2 := by
  rw [isChartThree_iff] at hx
  subst hN
  linear_combination 2 * hx - x * (D + 2 * M + E) * M * (2 - w) ^ 2 * he

/-- Core word at degree two: `D₂₁ = [2]`. -/
theorem chart_core_two (hqq : q * qi = 1) (h2 : IsUnit (qIntSym q qi 2))
    (h3 : IsUnit (qIntSym q qi 3)) {D M E e w x : R} (he : 2 * e = 1)
    (hD : IsThreeRow q qi 2 D) (hM : IsMixed q qi 2 M) (hE : IsThreeColumn q qi 2 E)
    (hx : IsChartThree D M E e 1 (2 - w) 1 (qIntSym q qi 2 ^ 3) x) :
    x * (qIntSym q qi 2 ^ 3 * (2 * qIntSym q qi 2 ^ 3 - w * (4 - w) * qIntSym q qi 2)) =
      2 * (qIntSym q qi 2 ^ 3 - w * qIntSym q qi 2) ^ 2 := by
  have h := chart_core he (dim_three_strands hqq h2 h3 0 hD hM hE) hx
  rwa [mixed_degree_two h3 hM] at h

/-- Core word at degree three: `D₂₁ = [2][4]`. -/
theorem chart_core_three (hqq : q * qi = 1) (h2 : IsUnit (qIntSym q qi 2))
    (h3 : IsUnit (qIntSym q qi 3)) {D M E e w x : R} (he : 2 * e = 1)
    (hD : IsThreeRow q qi 3 D) (hM : IsMixed q qi 3 M) (hE : IsThreeColumn q qi 3 E)
    (hx : IsChartThree D M E e 1 (2 - w) 1 (qIntSym q qi 3 ^ 3) x) :
    x * (qIntSym q qi 3 ^ 3 *
        (2 * qIntSym q qi 3 ^ 3 - w * (4 - w) * (qIntSym q qi 2 * qIntSym q qi 4))) =
      2 * (qIntSym q qi 3 ^ 3 - w * (qIntSym q qi 2 * qIntSym q qi 4)) ^ 2 := by
  have h := chart_core he (dim_three_strands hqq h2 h3 1 hD hM hE) hx
  rwa [mixed_degree_three h3 hM] at h

/-! ### Candidates at degree three: the colours summed -/

/-- At degree three the one-row dimensions satisfy `[2] S j = [j+1][j+2]`. -/
theorem oneRow_degree_three (hu : ∀ j, IsUnit (qIntSym q qi (j + 1))) {S : ℕ → R}
    (hS : IsOneRow q qi 3 S) (j : ℕ) :
    qIntSym q qi 2 * S j = qIntSym q qi (j + 1) * qIntSym q qi (j + 2) := by
  induction j with
  | zero => rw [hS.1]; simp [qIntSym]
  | succ j ih =>
    refine (hu j).mul_left_cancel ?_
    have e := hS.2 j
    rw [show 3 + j = j + 1 + 2 by omega] at e
    rw [show j + 1 + 1 = j + 2 from rfl]
    linear_combination qIntSym q qi 2 * e + qIntSym q qi (j + 1 + 2) * ih

variable (q qi) in
/-- `D a b` is the dimension at degree three of the shape `(a + b, b)`:
`[2] D a b = [a+1][b+1][a+b+2]`. -/
def IsTwoRow (D : ℕ → ℕ → R) : Prop :=
  ∀ a b, qIntSym q qi 2 * D a b =
    qIntSym q qi (a + 1) * qIntSym q qi (b + 1) * qIntSym q qi (a + b + 2)

/-- The shapes with `b = 0` are the one-row colours. -/
theorem twoRow_zero (h2 : IsUnit (qIntSym q qi 2)) (hu : ∀ j, IsUnit (qIntSym q qi (j + 1)))
    {S : ℕ → R} (hS : IsOneRow q qi 3 S) {D : ℕ → ℕ → R} (hD : IsTwoRow q qi D) (a : ℕ) :
    D a 0 = S a := by
  refine h2.mul_left_cancel ?_
  rw [hD, oneRow_degree_three hu hS]
  simp [qIntSym]

/-- The first colour outside the one-row tower, `(1,1)`, has dimension `[3]`. -/
theorem twoRow_first (h2 : IsUnit (qIntSym q qi 2)) {D : ℕ → ℕ → R} (hD : IsTwoRow q qi D) :
    D 0 1 = qIntSym q qi 3 := by
  refine h2.mul_left_cancel ?_
  rw [hD]
  simp [qIntSym]

/-- The cost summed over the shapes `(a + b, b)` with `a ∈ J`, `b < B`. -/
def shapeCost (J : Finset ℕ) (B : ℕ) (w : ℕ → ℕ → R) (f : R → R) (x : ℕ → ℕ → R) : R :=
  ∑ b ∈ range B, strandCost J (fun a => w a b) f fun a => x a b

/-- **The two candidates for the colours** differ by the cost of the colours with two rows. -/
theorem shapeCost_eq (J : Finset ℕ) (B : ℕ) (w : ℕ → ℕ → R) (f : R → R) (x : ℕ → ℕ → R) :
    shapeCost J (B + 1) w f x = strandCost J (fun a => w a 0) f (fun a => x a 0) +
      shapeCost J B (fun a b => w a (b + 1)) f fun a b => x a (b + 1) := by
  rw [shapeCost, sum_range_succ', add_comm]
  rfl

/-! ### Candidates at degree three: the slot function -/

/-- Hecke algebra route. Levels `q⁻¹, q⁻³, …`, each once: the `n`-th power sum `P` satisfies
`P (qⁿ − q⁻ⁿ) = 1`. Any degree. -/
def IsHeckePowerSum (q qi : R) (n : ℕ) (P : R) : Prop := P * (q ^ n - qi ^ n) = 1

/-- Verma route for `sl₃` at `−ρ`, graded by `K_{2ρ}`. Levels `q^{−(4+2m)}` with the
multiplicities of `1/((1−t)²(1−t²))`, `t = q⁻²`: the `n`-th power sum. -/
def IsVermaPowerSum (qi : R) (n : ℕ) (P : R) : Prop :=
  P * ((1 - (qi ^ 2) ^ n) ^ 2 * (1 - (qi ^ 4) ^ n)) = (qi ^ 4) ^ n

/-- Hecke route: the second power sum is `1/[2]` of the first. -/
theorem slot_hecke_second (hh : IsUnit (q - qi)) {P1 P2 : R}
    (h1 : IsHeckePowerSum q qi 1 P1) (h2 : IsHeckePowerSum q qi 2 P2) :
    qIntSym q qi 2 * P2 = P1 := by
  unfold IsHeckePowerSum at h1 h2
  refine hh.mul_left_cancel ?_
  rw [qIntSym_two']
  linear_combination h2 - h1

/-- Verma route: the second power sum is `1/([2][4])` of the first. -/
theorem slot_verma_second (hqq : q * qi = 1) (hh : IsUnit (q - qi))
    (hu : IsUnit (qIntSym q qi 2)) {P1 P2 : R}
    (h1 : IsVermaPowerSum qi 1 P1) (h2 : IsVermaPowerSum qi 2 P2) :
    qIntSym q qi 2 * qIntSym q qi 4 * P2 = P1 := by
  unfold IsVermaPowerSum at h1 h2
  have i4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hqq, one_pow]
  have i2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hqq, one_pow]
  have a1 : P1 * ((q - qi) ^ 2 * (q ^ 2 - qi ^ 2)) = 1 := by
    have e : q ^ 4 * ((1 - (qi ^ 2) ^ 1) ^ 2 * (1 - (qi ^ 4) ^ 1)) =
        (q - qi) ^ 2 * (q ^ 2 - qi ^ 2) := by
      have f1 : q * (1 - qi ^ 2) = q - qi := by linear_combination -qi * hqq
      have f2 : q ^ 2 * (1 - qi ^ 4) = q ^ 2 - qi ^ 2 := by linear_combination -qi ^ 2 * i2
      rw [← f1, ← f2]; ring
    rw [← e]
    linear_combination q ^ 4 * h1 + i4
  have a2 : P2 * ((q ^ 2 - qi ^ 2) ^ 2 * (q ^ 4 - qi ^ 4)) = 1 := by
    have e : q ^ 8 * ((1 - (qi ^ 2) ^ 2) ^ 2 * (1 - (qi ^ 4) ^ 2)) =
        (q ^ 2 - qi ^ 2) ^ 2 * (q ^ 4 - qi ^ 4) := by
      have f1 : q ^ 2 * (1 - qi ^ 4) = q ^ 2 - qi ^ 2 := by linear_combination -qi ^ 2 * i2
      have f2 : q ^ 4 * (1 - qi ^ 8) = q ^ 4 - qi ^ 4 := by linear_combination -qi ^ 4 * i4
      rw [← f1, ← f2]; ring
    rw [← e]
    linear_combination q ^ 8 * h2 + (q ^ 4 * qi ^ 4 + 1) * i4
  have s2 : q ^ 2 - qi ^ 2 = (q - qi) * qIntSym q qi 2 := (sub_mul_qIntSym 2).symm
  have s4 : q ^ 4 - qi ^ 4 = (q - qi) * qIntSym q qi 4 := (sub_mul_qIntSym 4).symm
  rw [s2] at a1 a2
  rw [s4] at a2
  refine ((hh.pow 3).mul hu).mul_left_cancel ?_
  linear_combination a2 - a1

/-- **The two slot candidates.** Normalised to the same first power sum `P`, their second power
sums agree exactly when `[4] = 1`. -/
theorem slot_candidates_agree_iff (h2 : IsUnit (qIntSym q qi 2)) {P A B : R} (hB : IsUnit B)
    (hA : qIntSym q qi 2 * A = P) (hB' : qIntSym q qi 2 * qIntSym q qi 4 * B = P) :
    A = B ↔ qIntSym q qi 4 = 1 := by
  constructor
  · intro h
    subst h
    refine (h2.mul hB).mul_right_cancel ?_
    linear_combination hB' - hA
  · intro h
    refine h2.mul_left_cancel ?_
    rw [h] at hB'
    linear_combination hA - hB'

/-! ### Candidates at degree three: averaged letters on a quark strand -/

/-- An averaged letter is `B g + B⁻¹ g⁻¹` up to a factor. Averaging the whole quark crossing
replaces `B` by `c B`, where `c` is the scalar of the colour part. The coefficient pairs are
proportional by a factor `l` exactly when `c² = 1`. -/
theorem averaged_letter_iff {c ci B Bi : R} (hc : c * ci = 1) (hB : B * Bi = 1) :
    (∃ l, c * B = l * B ∧ ci * Bi = l * Bi) ↔ c ^ 2 = 1 := by
  constructor
  · rintro ⟨l, h1, h2⟩
    have e1 : c = l := by linear_combination Bi * h1 + (l - c) * hB
    have e2 : ci = l := by linear_combination B * h2 + (l - ci) * hB
    rw [pow_two]
    nth_rewrite 2 [e1]
    rw [← e2, hc]
  · intro h
    refine ⟨c, rfl, ?_⟩
    linear_combination Bi * (c * hc - ci * h)

/-- On the colour singlet `c = −q⁻⁴`, so the two readings of an averaged letter are proportional
exactly when `q⁸ = 1`. -/
theorem averaged_letter_singlet_iff (hqq : q * qi = 1) {B Bi : R} (hB : B * Bi = 1) :
    (∃ l, -qi ^ 4 * B = l * B ∧ -q ^ 4 * Bi = l * Bi) ↔ q ^ 8 = 1 := by
  have i4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hqq, one_pow]
  rw [averaged_letter_iff (by linear_combination i4) hB]
  constructor <;> intro h
  · linear_combination (-q ^ 8) * h + (q ^ 4 * qi ^ 4 + 1) * i4
  · linear_combination (-qi ^ 8) * h + (q ^ 4 * qi ^ 4 + 1) * i4

end QOU.MTower.StrandBindingCost
