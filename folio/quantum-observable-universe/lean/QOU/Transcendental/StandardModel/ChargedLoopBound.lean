import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.L1Space.HasFiniteIntegral
import Mathlib.MeasureTheory.Constructions.BorelSpace.Metrizable
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.MeasureTheory.Function.L1Space.Integrable

/-!
# A charged strand in the photon field: bounds on all higher orders

A spinless charged strand hops on a finite lattice whose bare gap is open. Its vacuum weight in a photon
field `A` is `exp (W A)`, where `W A = ∑ᵢ wᵢ cos (ℓᵢ A)` runs over the closed loops `i`; the weights
`wᵢ` are nonnegative and `ℓᵢ A` is the phase picked up around the loop. The photon field is averaged over.

* `order_n_envelope`: for a sum of loop weights damped by the photon, cutting the series in the coupling
  after `n` orders makes an error with a known sign, no larger than the next term.
* `response_le_one_loop`: the cost of a background field lies between zero and its one-loop value. All
  higher orders together can only lower it, and the bound does not grow with the volume. The upper side
  (`one_loop_ceiling`) also holds for loops of either sign, with the sizes of the weights.
* `average_ceiling`: the same ceiling for a strand of any spin, once the bend of its weight is bounded in
  every field; `gap_in_every_field`: the gap that such a bound needs. `order_n_error`: the error after `n`
  orders without a sign. `ring_exceeds_one_loop`: with spin the one-loop value is no ceiling field by field.
* `formula_exceeds_ceiling`: the coefficients `2/(3π)` and `[2]_q/(8π)` do not fit that ceiling.

The algebra around it (removing sites, the shift of the inverse strength) is in
`QOU.StandardModel.ChargedLoopShift`. No measured value enters.

Archimedean step: T3 response_le_one_loop
-/

set_option autoImplicit false

namespace QOU.StandardModel.ChargedLoopBound

open MeasureTheory Finset

section Envelope

/-- `(-1)ⁿ` times the error of the first `n` terms of `exp (-x)`. -/
noncomputable def expErr (n : ℕ) (x : ℝ) : ℝ :=
  (-1) ^ n * (Real.exp (-x) - ∑ k ∈ range n, (-x) ^ k / (k.factorial : ℝ))

theorem expErr_zero_right (n : ℕ) : expErr (n + 1) 0 = 0 := by
  simp [expErr, Finset.sum_range_succ']

theorem hasDerivAt_partial (n : ℕ) (x : ℝ) :
    HasDerivAt (fun y : ℝ => ∑ k ∈ range (n + 1), (-y) ^ k / (k.factorial : ℝ))
      (-∑ k ∈ range n, (-x) ^ k / (k.factorial : ℝ)) x := by
  induction n with
  | zero => simpa using hasDerivAt_const x (1 : ℝ)
  | succ n ih =>
    have h : HasDerivAt (fun y : ℝ => (-y) ^ (n + 1) / ((n + 1).factorial : ℝ))
        (-((-x) ^ n / (n.factorial : ℝ))) x := by
      have := (((hasDerivAt_id x).neg).pow (n + 1)).div_const ((n + 1).factorial : ℝ)
      refine this.congr_deriv ?_
      have hf : (n.factorial : ℝ) ≠ 0 := by positivity
      have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
      simp only [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, id, Pi.neg_apply,
        Nat.add_sub_cancel]
      field_simp
    have h2 := ih.add h
    rw [Finset.sum_range_succ _ n, neg_add]
    refine h2.congr_of_eventuallyEq (Filter.Eventually.of_forall fun y => ?_)
    simp [Finset.sum_range_succ _ (n + 1)]

theorem hasDerivAt_expErr (n : ℕ) (x : ℝ) : HasDerivAt (expErr (n + 1)) (expErr n x) x := by
  have he : HasDerivAt (fun y : ℝ => Real.exp (-y)) (-Real.exp (-x)) x := by
    simpa using ((hasDerivAt_id x).neg).exp
  have := (he.sub (hasDerivAt_partial n x)).const_mul ((-1 : ℝ) ^ (n + 1))
  refine this.congr_deriv ?_
  simp only [expErr, pow_succ]; ring

/-- **The series of `exp (-x)` envelopes it.** After `n` terms the error has the sign of the next term and
is no larger. -/
theorem expErr_bounds (n : ℕ) : ∀ x : ℝ, 0 ≤ x →
    0 ≤ expErr n x ∧ expErr n x ≤ x ^ n / (n.factorial : ℝ) := by
  induction n with
  | zero => intro x hx; simpa [expErr] using ⟨(Real.exp_pos (-x)).le, hx⟩
  | succ n ih =>
    have hp : ∀ x : ℝ, HasDerivAt (fun y : ℝ => y ^ (n + 1) / ((n + 1).factorial : ℝ))
        (x ^ n / (n.factorial : ℝ)) x := by
      intro x
      refine (((hasDerivAt_id x).pow (n + 1)).div_const ((n + 1).factorial : ℝ)).congr_deriv ?_
      have hf : (n.factorial : ℝ) ≠ 0 := by positivity
      have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
      simp only [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, id,
        Nat.add_sub_cancel]
      field_simp
    have m1 : MonotoneOn (expErr (n + 1)) (Set.Ici 0) := by
      refine monotoneOn_of_deriv_nonneg (convex_Ici 0)
        (fun x _ => (hasDerivAt_expErr n x).continuousAt.continuousWithinAt)
        (fun x _ => (hasDerivAt_expErr n x).differentiableAt.differentiableWithinAt) ?_
      intro x hx
      rw [interior_Ici, Set.mem_Ioi] at hx
      rw [(hasDerivAt_expErr n x).deriv]
      exact (ih x hx.le).1
    have m2 : MonotoneOn (fun y : ℝ => y ^ (n + 1) / ((n + 1).factorial : ℝ) - expErr (n + 1) y)
        (Set.Ici 0) := by
      have hd := fun x : ℝ => (hp x).sub (hasDerivAt_expErr n x)
      refine monotoneOn_of_deriv_nonneg (convex_Ici 0)
        (fun x _ => (hd x).continuousAt.continuousWithinAt)
        (fun x _ => (hd x).differentiableAt.differentiableWithinAt) ?_
      intro x hx
      rw [interior_Ici, Set.mem_Ioi] at hx
      have := (hd x).deriv
      have h3 := (ih x hx.le).2
      calc (0 : ℝ) ≤ x ^ n / (n.factorial : ℝ) - expErr n x := by linarith
        _ = _ := this.symm
    intro x hx
    have a := m1 (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 hx) hx
    have b := m2 (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 hx) hx
    simp only [expErr_zero_right] at a b
    refine ⟨a, ?_⟩
    simp at b
    linarith

variable {ι : Type*}

/-- **Complete to order `n`, with the error.** A sum of nonnegative loop weights `c j`, each damped by the
photon as `exp (-(t Q j))` with `Q j ≥ 0`. If the terms up to order `n` are finite, the sum of the first
`n` orders in `t` misses the whole by at most the next term, and on a known side. -/
theorem order_n_envelope (c Q : ι → ℝ) (hc : ∀ j, 0 ≤ c j) (hQ : ∀ j, 0 ≤ Q j) (n : ℕ)
    (hs : ∀ k ≤ n, Summable fun j => c j * Q j ^ k) (t : ℝ) (ht : 0 ≤ t) :
    0 ≤ (-1) ^ n * ((∑' j, c j * Real.exp (-(t * Q j)))
          - ∑ k ∈ range n, (-t) ^ k / (k.factorial : ℝ) * ∑' j, c j * Q j ^ k) ∧
    (-1) ^ n * ((∑' j, c j * Real.exp (-(t * Q j)))
          - ∑ k ∈ range n, (-t) ^ k / (k.factorial : ℝ) * ∑' j, c j * Q j ^ k)
      ≤ t ^ n / (n.factorial : ℝ) * ∑' j, c j * Q j ^ n := by
  have hx : ∀ j, 0 ≤ t * Q j := fun j => mul_nonneg ht (hQ j)
  have h0 : Summable c := by simpa using hs 0 (Nat.zero_le _)
  have he : Summable fun j => c j * Real.exp (-(t * Q j)) :=
    Summable.of_nonneg_of_le (fun j => mul_nonneg (hc j) (Real.exp_pos _).le)
      (fun j => mul_le_of_le_one_right (hc j) (Real.exp_le_one_iff.2 (neg_nonpos.2 (hx j)))) h0
  have hk : ∀ k ∈ range n, Summable fun j => (-t) ^ k / (k.factorial : ℝ) * (c j * Q j ^ k) :=
    fun k hk => (hs k (mem_range.1 hk).le).mul_left _
  have key : (-1) ^ n * ((∑' j, c j * Real.exp (-(t * Q j)))
        - ∑ k ∈ range n, (-t) ^ k / (k.factorial : ℝ) * ∑' j, c j * Q j ^ k)
      = ∑' j, c j * expErr n (t * Q j) := by
    simp_rw [← tsum_mul_left]
    rw [← Summable.tsum_finsetSum hk, ← he.tsum_sub (summable_sum hk), ← tsum_mul_left]
    refine tsum_congr fun j => ?_
    simp only [expErr, mul_sub, Finset.mul_sum]
    congr 1
    · ring
    · refine Finset.sum_congr rfl fun k _ => ?_
      rw [← neg_mul, mul_pow]; ring
  have hb := fun j => expErr_bounds n (t * Q j) (hx j)
  have hs' : Summable fun j => t ^ n / (n.factorial : ℝ) * (c j * Q j ^ n) := (hs n le_rfl).mul_left _
  have hle : ∀ j, c j * expErr n (t * Q j) ≤ t ^ n / (n.factorial : ℝ) * (c j * Q j ^ n) := fun j =>
    calc c j * expErr n (t * Q j) ≤ c j * ((t * Q j) ^ n / (n.factorial : ℝ)) :=
          mul_le_mul_of_nonneg_left (hb j).2 (hc j)
      _ = _ := by rw [mul_pow]; ring
  have hnn : ∀ j, 0 ≤ c j * expErr n (t * Q j) := fun j => mul_nonneg (hc j) (hb j).1
  rw [key, ← tsum_mul_left]
  exact ⟨tsum_nonneg hnn, (Summable.of_nonneg_of_le hnn hle hs').tsum_le_tsum hle hs'⟩

end Envelope

section Ceiling

/-- `cos u + u²/2` is convex, written as an inequality. -/
theorem cos_semiconvex (u v a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) :
    Real.cos (a * u + b * v) ≤ a * Real.cos u + b * Real.cos v + a * b * (u - v) ^ 2 / 2 := by
  have hc : ConvexOn ℝ Set.univ fun x : ℝ => Real.cos x + x ^ 2 / 2 := by
    have hd : ∀ x : ℝ, HasDerivAt (fun x : ℝ => Real.cos x + x ^ 2 / 2) (-Real.sin x + x) x := by
      intro x
      refine ((Real.hasDerivAt_cos x).add ((hasDerivAt_pow 2 x).div_const 2)).congr_deriv ?_
      norm_num
    have hder : deriv (fun x : ℝ => Real.cos x + x ^ 2 / 2) = fun x => -Real.sin x + x :=
      funext fun x => (hd x).deriv
    refine MonotoneOn.convexOn_of_deriv convex_univ
      (fun x _ => (hd x).continuousAt.continuousWithinAt)
      (fun x _ => (hd x).differentiableAt.differentiableWithinAt) ?_
    rw [hder]
    have hd2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => -Real.sin x + x) (-Real.cos x + 1) x := fun x =>
      ((Real.hasDerivAt_sin x).neg).add (hasDerivAt_id x)
    refine (monotone_of_deriv_nonneg (fun x => (hd2 x).differentiableAt) fun x => ?_).monotoneOn _
    rw [(hd2 x).deriv]
    linarith [Real.cos_le_one x]
  have h := hc.2 (Set.mem_univ u) (Set.mem_univ v) ha hb hab
  simp only [smul_eq_mul] at h
  have hb' : b = 1 - a := by linarith
  subst hb'
  nlinarith [h]

/-- The same for a weight of either sign: its size enters. -/
theorem signed_semiconvex (w u v a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) :
    w * Real.cos (a * u + b * v)
      ≤ w * (a * Real.cos u + b * Real.cos v) + |w| * (a * b * (u - v) ^ 2 / 2) := by
  rcases le_total 0 w with h | h
  · rw [abs_of_nonneg h, ← mul_add]
    exact mul_le_mul_of_nonneg_left (cos_semiconvex u v a b ha hb hab) h
  · have k := cos_semiconvex (u + Real.pi) (v + Real.pi) a b ha hb hab
    have e : a * (u + Real.pi) + b * (v + Real.pi) = a * u + b * v + Real.pi := by
      linear_combination Real.pi * hab
    rw [e, Real.cos_add_pi, Real.cos_add_pi, Real.cos_add_pi] at k
    rw [abs_of_nonpos h]
    have := mul_le_mul_of_nonneg_left k (neg_nonneg.2 h)
    have e2 : (u + Real.pi - (v + Real.pi)) = u - v := by ring
    rw [e2] at this
    linarith

variable {ι Ω : Type*}

/-- The loop sum in the field `ω` shifted by `s` units of a background. -/
noncomputable def loopSum (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) (ω : Ω) (s : ℝ) : ℝ :=
  ∑' i, w i * Real.cos (ℓ i ω + s * β i)

theorem summable_loop (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) (h0 : Summable fun i => |w i|) (ω : Ω)
    (s : ℝ) : Summable fun i => w i * Real.cos (ℓ i ω + s * β i) :=
  Summable.of_norm_bounded h0 fun i => by
    rw [Real.norm_eq_abs, abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _)

theorem loopSum_le (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) (h0 : Summable fun i => |w i|) (ω : Ω)
    (s : ℝ) : loopSum w β ℓ ω s ≤ ∑' i, |w i| :=
  (summable_loop w β ℓ h0 ω s).tsum_le_tsum
    (fun i => (le_abs_self _).trans (by
      rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _))) h0

/-- In every field the loop sum bends down no faster than at zero field. -/
theorem loopSum_semiconvex (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) (h0 : Summable fun i => |w i|)
    (h2 : Summable fun i => |w i| * β i ^ 2) (ω : Ω) (x y a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : a + b = 1) :
    loopSum w β ℓ ω (a * x + b * y) ≤ a * loopSum w β ℓ ω x + b * loopSum w β ℓ ω y
      + a * b * (x - y) ^ 2 / 2 * ∑' i, |w i| * β i ^ 2 := by
  have hx := (summable_loop w β ℓ h0 ω x).mul_left a
  have hy := (summable_loop w β ℓ h0 ω y).mul_left b
  have hq := h2.mul_left (a * b * (x - y) ^ 2 / 2)
  unfold loopSum
  rw [← tsum_mul_left, ← tsum_mul_left, ← tsum_mul_left, ← hx.tsum_add hy, ← (hx.add hy).tsum_add hq]
  refine (summable_loop w β ℓ h0 ω _).tsum_le_tsum (fun i => ?_) ((hx.add hy).add hq)
  have h := signed_semiconvex (w i) (ℓ i ω + x * β i) (ℓ i ω + y * β i) a b ha hb hab
  have e : a * (ℓ i ω + x * β i) + b * (ℓ i ω + y * β i) = ℓ i ω + (a * x + b * y) * β i := by
    have : ℓ i ω = (a + b) * ℓ i ω := by rw [hab, one_mul]
    linear_combination -this
  rw [e] at h
  refine h.trans (le_of_eq ?_)
  ring

variable [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]

/-- The vacuum weight in a background, averaged over the photon field. -/
noncomputable def vac (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) (s : ℝ) : ℝ :=
  ∫ ω, Real.exp (loopSum w β ℓ ω s) ∂μ

theorem integrable_loop [Countable ι] (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) 
    (h0 : Summable fun i => |w i|) (hℓ : ∀ i, Measurable (ℓ i)) (s : ℝ) :
    Integrable (fun ω => Real.exp (loopSum w β ℓ ω s)) μ := by
  have hm : Measurable fun ω => loopSum w β ℓ ω s := by
    refine measurable_of_tendsto_metrizable' (Filter.atTop : Filter (Finset ι))
      (f := fun S ω => ∑ i ∈ S, w i * Real.cos (ℓ i ω + s * β i)) (fun S => ?_) ?_
    · exact Finset.measurable_sum _ fun i _ =>
        (Real.measurable_cos.comp ((hℓ i).add_const _)).const_mul _
    · rw [tendsto_pi_nhds]
      exact fun ω => (summable_loop w β ℓ h0 ω s).hasSum
  refine ⟨(Real.measurable_exp.comp hm).aestronglyMeasurable,
    HasFiniteIntegral.of_bounded (C := Real.exp (∑' i, |w i|)) (Filter.Eventually.of_forall fun ω => ?_)⟩
  rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
  exact Real.exp_le_exp.2 (loopSum_le w β ℓ h0 ω s)

/-- **The ceiling.** The loop weights may have either sign, as they do for spin 1/2; their sizes enter. If
all are nonnegative, as for a spinless strand, the ceiling is the one-loop value. If turning the photon
field around turns every loop phase around, the average weight in a background of strength `s` is at least
the weight without it, times the factor below. All
orders in the coupling are in the average. -/
theorem one_loop_ceiling [Countable ι] (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) 
    (h0 : Summable fun i => |w i|) (h2 : Summable fun i => |w i| * β i ^ 2) (hℓ : ∀ i, Measurable (ℓ i))
    (r : Ω → Ω) (hr : MeasurePreserving r μ μ) (hodd : ∀ i ω, ℓ i (r ω) = -ℓ i ω) (s : ℝ) :
    vac μ w β ℓ 0 * Real.exp (-(s ^ 2 / 2 * ∑' i, |w i| * β i ^ 2)) ≤ vac μ w β ℓ s := by
  have hi := integrable_loop μ w β ℓ h0 hℓ
  have heven : vac μ w β ℓ (-s) = vac μ w β ℓ s := by
    unfold vac
    rw [← hr.map_eq, integral_map hr.measurable.aemeasurable (by
      rw [hr.map_eq]; exact (hi (-s)).aestronglyMeasurable), hr.map_eq]
    refine integral_congr_ae (Filter.Eventually.of_forall fun ω => ?_)
    simp only [loopSum, hodd]
    congr 1
    refine tsum_congr fun i => ?_
    rw [← Real.cos_neg]; ring_nf
  have hp : ∀ ω, Real.exp (loopSum w β ℓ ω 0) * Real.exp (-(s ^ 2 / 2 * ∑' i, |w i| * β i ^ 2))
      ≤ (1 / 2) * Real.exp (loopSum w β ℓ ω s) + (1 / 2) * Real.exp (loopSum w β ℓ ω (-s)) := by
    intro ω
    have h := loopSum_semiconvex w β ℓ h0 h2 ω s (-s) (1 / 2) (1 / 2) (by norm_num) (by norm_num)
      (by norm_num)
    have e0 : (1 / 2 : ℝ) * s + 1 / 2 * -s = 0 := by ring
    rw [e0] at h
    have hc := convexOn_exp.2 (Set.mem_univ (loopSum w β ℓ ω s)) (Set.mem_univ (loopSum w β ℓ ω (-s)))
      (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
    simp only [smul_eq_mul] at hc
    rw [← Real.exp_add]
    refine (Real.exp_le_exp.2 ?_).trans hc
    linarith [h]
  have hI := integral_mono ((hi 0).mul_const _) (((hi s).const_mul (1 / 2)).add ((hi (-s)).const_mul (1 / 2)))
    hp
  simp only [Pi.add_apply] at hI
  rw [integral_mul_const, integral_add ((hi s).const_mul _) ((hi (-s)).const_mul _),
    integral_const_mul, integral_const_mul] at hI
  change vac μ w β ℓ 0 * _ ≤ 1 / 2 * vac μ w β ℓ s + 1 / 2 * vac μ w β ℓ (-s) at hI
  rw [heven] at hI
  linarith

theorem vac_pos [Countable ι] (w β : ι → ℝ) (ℓ : ι → Ω → ℝ) (h0 : Summable fun i => |w i|)
    (hℓ : ∀ i, Measurable (ℓ i)) (s : ℝ) : 0 < vac μ w β ℓ s :=
  integral_exp_pos (integrable_loop μ w β ℓ h0 hℓ s)

/-- **Between zero and one loop.** The cost `log Z(0) - log Z(s)` of a background is at most the sum
of the sizes of its loops, which is the one-loop value when no loop weight is negative. If moreover the
average weight is a sum of nonnegative currents `c j` damped by the photon, which is what a Gaussian photon field gives, the cost is at least zero. The bound has no volume in it. -/
theorem response_le_one_loop [Countable ι] {κ : Type*} (w β : ι → ℝ) (ℓ : ι → Ω → ℝ)
    (h0 : Summable fun i => |w i|) (h2 : Summable fun i => |w i| * β i ^ 2)
    (hℓ : ∀ i, Measurable (ℓ i)) (r : Ω → Ω) (hr : MeasurePreserving r μ μ)
    (hodd : ∀ i ω, ℓ i (r ω) = -ℓ i ω) (c a : κ → ℝ) (hc : ∀ j, 0 ≤ c j) (hcs : Summable c)
    (hZ : ∀ s, vac μ w β ℓ s = ∑' j, c j * Real.cos (s * a j)) (s : ℝ) :
    0 ≤ Real.log (vac μ w β ℓ 0) - Real.log (vac μ w β ℓ s) ∧
      Real.log (vac μ w β ℓ 0) - Real.log (vac μ w β ℓ s) ≤ s ^ 2 / 2 * ∑' i, |w i| * β i ^ 2 := by
  have p := vac_pos μ w β ℓ h0 hℓ
  constructor
  · rw [sub_nonneg]
    refine Real.log_le_log (p s) ?_
    rw [hZ s, hZ 0]
    simp only [zero_mul, Real.cos_zero, mul_one]
    refine Summable.tsum_le_tsum (fun j => mul_le_of_le_one_right (hc j) (Real.cos_le_one _)) ?_ hcs
    exact Summable.of_norm_bounded hcs fun j => by
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hc j)]
      exact mul_le_of_le_one_right (hc j) (Real.abs_cos_le_one _)
  · have h := Real.log_le_log (mul_pos (p 0) (Real.exp_pos _))
      (one_loop_ceiling μ w β ℓ h0 h2 hℓ r hr hodd s)
    rw [Real.log_mul (p 0).ne' (Real.exp_pos _).ne', Real.log_exp] at h
    linarith

end Ceiling

section Spin

/-! ### Loops of either sign, as for spin 1/2 -/

/-- **Complete to order `n` for weights of either sign.** The error is at most the next term taken with the
sizes of the weights. Its sign is no longer known. -/
theorem order_n_error {ι : Type*} (c Q : ι → ℝ) (S : Finset ι) (hQ : ∀ j ∈ S, 0 ≤ Q j) (n : ℕ) (t : ℝ)
    (ht : 0 ≤ t) :
    |(∑ j ∈ S, c j * Real.exp (-(t * Q j)))
        - ∑ k ∈ range n, (-t) ^ k / (k.factorial : ℝ) * ∑ j ∈ S, c j * Q j ^ k|
      ≤ t ^ n / (n.factorial : ℝ) * ∑ j ∈ S, |c j| * Q j ^ n := by
  have key : (∑ j ∈ S, c j * Real.exp (-(t * Q j)))
        - ∑ k ∈ range n, (-t) ^ k / (k.factorial : ℝ) * ∑ j ∈ S, c j * Q j ^ k
      = ∑ j ∈ S, c j * ((-1) ^ n * expErr n (t * Q j)) := by
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    have h1 : ((-1 : ℝ) ^ n * (-1) ^ n) = 1 := by rw [← mul_pow]; norm_num
    rw [expErr, ← mul_assoc ((-1 : ℝ) ^ n), h1, one_mul, mul_sub, Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← neg_mul, mul_pow]; ring
  rw [key, Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j hj => ?_)
  have hb := expErr_bounds n (t * Q j) (mul_nonneg ht (hQ j hj))
  rw [abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_nonneg hb.1]
  calc |c j| * expErr n (t * Q j) ≤ |c j| * ((t * Q j) ^ n / (n.factorial : ℝ)) :=
        mul_le_mul_of_nonneg_left hb.2 (abs_nonneg _)
    _ = _ := by rw [mul_pow]; ring

/-- **On a finite lattice the series of a spin 1/2 strand converges.** Its determinant is a finite sum of
currents, so the error after `n` orders tends to zero at every coupling. -/
theorem order_n_error_tendsto {ι : Type*} (c Q : ι → ℝ) (S : Finset ι) (t : ℝ) :
    Filter.Tendsto (fun n : ℕ => t ^ n / (n.factorial : ℝ) * ∑ j ∈ S, |c j| * Q j ^ n)
      Filter.atTop (nhds 0) := by
  have h : ∀ j ∈ S, Filter.Tendsto (fun n : ℕ => |c j| * ((t * Q j) ^ n / (n.factorial : ℝ)))
      Filter.atTop (nhds 0) := fun j _ => by
    simpa using (Real.summable_pow_div_factorial (t * Q j)).tendsto_atTop_zero.const_mul |c j|
  have h2 := tendsto_finsetSum S h
  simp only [Finset.sum_const_zero] at h2
  refine h2.congr fun n => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [mul_pow]; ring

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]

/-- One hop of a spin 1/2 strand. The two halves `a`, `b` of a state are orthogonal, one steps forward and
one back, and the results `a'`, `b'` are orthogonal again with the same lengths, whatever the photon phases
are. So the hop keeps the length. -/
theorem hop_norm {a b a' b' : V} (h : inner ℂ a b = 0) (h' : inner ℂ a' b' = 0) (ha : ‖a'‖ = ‖a‖)
    (hb : ‖b'‖ = ‖b‖) : ‖a' + b'‖ = ‖a + b‖ := by
  have e := norm_add_sq (𝕜 := ℂ) a b
  have e' := norm_add_sq (𝕜 := ℂ) a' b'
  rw [h] at e; rw [h', ha, hb] at e'
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (e'.trans e.symm)

/-- **The gap is open in every photon field.** If each of the hops `T μ` does not lengthen `v`, the operator
`m + ∑ (1 - T μ)` lengthens `v` at least by `m`. -/
theorem gap_in_every_field {κ : Type*} (s : Finset κ) (T : κ → V → V) {m : ℝ} (v : V)
    (hT : ∀ μ ∈ s, ‖T μ v‖ ≤ ‖v‖) :
    m * ‖v‖ ≤ ‖(m : ℂ) • v + ∑ μ ∈ s, (v - T μ v)‖ := by
  rcases eq_or_ne v 0 with rfl | hv
  · simp
  have hv' : 0 < ‖v‖ := norm_pos_iff.2 hv
  have h1 : ∀ μ ∈ s, 0 ≤ (inner ℂ v (v - T μ v)).re := fun μ hμ => by
    rw [inner_sub_right, Complex.sub_re]
    have a1 : (inner ℂ v v).re = ‖v‖ * ‖v‖ := by
      have := inner_self_eq_norm_mul_norm (𝕜 := ℂ) v
      simpa using this
    have a2 : (inner ℂ v (T μ v)).re ≤ ‖v‖ * ‖T μ v‖ :=
      (Complex.re_le_norm _).trans (norm_inner_le_norm _ _)
    have a3 := mul_le_mul_of_nonneg_left (hT μ hμ) hv'.le
    linarith
  have h2 : m * (‖v‖ * ‖v‖) ≤ (inner ℂ v ((m : ℂ) • v + ∑ μ ∈ s, (v - T μ v))).re := by
    rw [inner_add_right, inner_smul_right, inner_sum, Complex.add_re, Complex.re_sum]
    have a1 : ((m : ℂ) * inner ℂ v v).re = m * (‖v‖ * ‖v‖) := by
      rw [Complex.re_ofReal_mul]
      have := inner_self_eq_norm_mul_norm (𝕜 := ℂ) v
      congr 1
    rw [a1]
    linarith [Finset.sum_nonneg h1]
  have h3 := h2.trans ((Complex.re_le_norm _).trans (norm_inner_le_norm _ _))
  nlinarith [h3]

/-- **The one-loop value is not a ceiling in every single field.** A spin 1/2 strand on a ring has weight
`c + cos φ`, `c > 1`, and minus the second derivative of its logarithm is `(1 + c cos φ)/(c + cos φ)²`. For
`c < 2`, that is for a small gap, some field gives more than the field-free value `1/(1 + c)`. -/
theorem ring_exceeds_one_loop {c : ℝ} (h1 : 1 < c) (h2 : c < 2) :
    ∃ φ : ℝ, 1 / (1 + c) < (1 + c * Real.cos φ) / (c + Real.cos φ) ^ 2 := by
  have hx1 : -1 ≤ (c ^ 2 - 2) / c := by rw [le_div_iff₀ (by linarith)]; nlinarith
  have hx2 : (c ^ 2 - 2) / c ≤ 1 := by rw [div_le_iff₀ (by linarith)]; nlinarith
  refine ⟨Real.arccos ((c ^ 2 - 2) / c), ?_⟩
  rw [Real.cos_arccos hx1 hx2]
  have hc : c ≠ 0 := by linarith
  have e : (1 + c * ((c ^ 2 - 2) / c)) / (c + (c ^ 2 - 2) / c) ^ 2 = c ^ 2 / (4 * (c ^ 2 - 1)) := by
    have h3 : c ^ 2 - 1 ≠ 0 := by nlinarith
    have h4 : c + (c ^ 2 - 2) / c = 2 * (c ^ 2 - 1) / c := by field_simp; ring
    have h5 : 1 + c * ((c ^ 2 - 2) / c) = c ^ 2 - 1 := by field_simp; ring
    rw [h4, h5]
    field_simp
    ring
  rw [e, div_lt_div_iff₀ (by linarith) (by nlinarith)]
  nlinarith [mul_pos (sub_pos.2 h2) (sub_pos.2 h2), mul_pos (sub_pos.2 h1) (mul_pos (sub_pos.2 h2) (sub_pos.2 h2))]

/-- On the ring the average over the photon brings the one-loop ceiling back: with damping `e ≤ 1` the
response is `e / (c + e)`. -/
theorem ring_average_le {c e : ℝ} (hc : 0 < c) (h0 : 0 ≤ e) (h1 : e ≤ 1) :
    0 ≤ e / (c + e) ∧ e / (c + e) ≤ 1 / (c + 1) := by
  refine ⟨by positivity, ?_⟩
  rw [div_le_div_iff₀ (by linarith) (by linarith)]
  nlinarith

/-- **The ceiling for any strand.** Let the weight in the field `ω` with `s` units of background be
`exp (W ω s)`, and let its logarithm bend down by at most `X` in every field. Then so does the average. This
needs no sign of the loops and no expansion. -/
theorem average_ceiling {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (W : Ω → ℝ → ℝ) (X s : ℝ)
    (hi : ∀ u, Integrable (fun ω => Real.exp (W ω u)) μ)
    (hX : ∀ ω, W ω 0 ≤ (W ω s + W ω (-s)) / 2 + s ^ 2 / 2 * X)
    (heven : ∫ ω, Real.exp (W ω (-s)) ∂μ = ∫ ω, Real.exp (W ω s) ∂μ) :
    (∫ ω, Real.exp (W ω 0) ∂μ) * Real.exp (-(s ^ 2 / 2 * X)) ≤ ∫ ω, Real.exp (W ω s) ∂μ := by
  have hp : ∀ ω, Real.exp (W ω 0) * Real.exp (-(s ^ 2 / 2 * X))
      ≤ (1 / 2) * Real.exp (W ω s) + (1 / 2) * Real.exp (W ω (-s)) := fun ω => by
    have hc := convexOn_exp.2 (Set.mem_univ (W ω s)) (Set.mem_univ (W ω (-s)))
      (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
    simp only [smul_eq_mul] at hc
    rw [← Real.exp_add]
    exact (Real.exp_le_exp.2 (by linarith [hX ω])).trans hc
  have hI := integral_mono ((hi 0).mul_const _)
    (((hi s).const_mul (1 / 2)).add ((hi (-s)).const_mul (1 / 2))) hp
  simp only [Pi.add_apply] at hI
  rw [integral_mul_const, integral_add ((hi s).const_mul _) ((hi (-s)).const_mul _),
    integral_const_mul, integral_const_mul, heven] at hI
  linarith

end Spin

section Formula

/-- **The two coefficients of the formula do not fit the ceiling.** A shift `C + C₁ α + …` below
`C / (1 - α C) = C + C² α + …` needs `C₁ ≤ C²`. With `C = 2/(3π)` and `C₁ = [2]_q/(8π)` this fails for
every `q > 0`. -/
theorem formula_exceeds_ceiling {q : ℝ} (hq : 0 < q) :
    (2 / (3 * Real.pi)) ^ 2 < (q + q⁻¹) / (8 * Real.pi) := by
  have h2 : 2 ≤ q + q⁻¹ := by
    have : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
    nlinarith [sq_nonneg (q - 1), inv_pos.2 hq, sq_nonneg (q - q⁻¹)]
  have hpi := Real.pi_gt_three
  have hp : (0 : ℝ) < 8 * Real.pi := by positivity
  calc (2 / (3 * Real.pi)) ^ 2 < 2 / (8 * Real.pi) := by
        rw [div_pow, div_lt_div_iff₀ (by positivity) hp]
        nlinarith
    _ ≤ _ := div_le_div_of_nonneg_right h2 hp.le

end Formula

end QOU.StandardModel.ChargedLoopBound
