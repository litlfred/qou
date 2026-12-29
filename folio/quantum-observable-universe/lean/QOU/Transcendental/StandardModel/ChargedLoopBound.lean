import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.L1Space.HasFiniteIntegral
import Mathlib.MeasureTheory.Constructions.BorelSpace.Metrizable
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.MeasureTheory.Function.L1Space.Integrable

/-!
# A charged strand in the photon field: bounds on all higher orders

A spinless charged strand hops on a finite lattice whose bare gap is open. Its vacuum weight in a photon
field `A` is `exp (W A)`, where `W A = ∑ᵢ wᵢ cos (ℓᵢ A)` runs over the closed loops `i`; the weights
`wᵢ` are nonnegative and `ℓᵢ A` is the phase picked up around the loop. The photon field is averaged over.

* `site_elimination`: removing sites that do not touch each other leaves the factor `δ ^ m`, which does not
  see the photon field. Everything the field does passes to the links between the sites that stay.
* `order_n_envelope`: for a sum of loop weights damped by the photon, cutting the series in the coupling
  after `n` orders makes an error with a known sign, no larger than the next term.
* `response_le_one_loop`: the cost of a background field lies between zero and its one-loop value. All
  higher orders together can only lower it, and the bound does not grow with the volume. The upper side
  (`one_loop_ceiling`) also holds for loops of either sign, with the sizes of the weights.
* `shift_le`: the shift of the inverse strength that follows.
* `formula_exceeds_ceiling`: the coefficients `2/(3π)` and `[2]_q/(8π)` do not fit that ceiling.

No measured value enters.

Archimedean step: the comparison of `cos` with its second order at zero, and one average over the field.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ChargedLoopBound

open MeasureTheory Finset

section Elimination

variable {R m n : Type*} [CommRing R] [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- **Removing sites that do not touch each other.** The removed block is `δ` times the identity whatever
the phases on the links are, so it leaves `δ ^ m`. The phases sit in `B` and `C` and pass to the new links
`δ⁻¹ C B` between the sites that stay. -/
theorem site_elimination (δ : Rˣ) (B : Matrix m n R) (C : Matrix n m R) (D : Matrix n n R) :
    (Matrix.fromBlocks ((δ : R) • (1 : Matrix m m R)) B C D).det
      = (δ : R) ^ Fintype.card m * (D - ((δ⁻¹ : Rˣ) : R) • (C * B)).det := by
  have h1 : ((δ : R) • (1 : Matrix m m R)) * (((δ⁻¹ : Rˣ) : R) • 1) = 1 := by
    simp [smul_smul]
  have h2 : (((δ⁻¹ : Rˣ) : R) • (1 : Matrix m m R)) * ((δ : R) • 1) = 1 := by
    simp [smul_smul]
  let _ : Invertible ((δ : R) • (1 : Matrix m m R)) := ⟨((δ⁻¹ : Rˣ) : R) • 1, h2, h1⟩
  rw [Matrix.det_fromBlocks₁₁]
  have h3 : ⅟((δ : R) • (1 : Matrix m m R)) = ((δ⁻¹ : Rˣ) : R) • 1 := rfl
  rw [h3]
  simp

end Elimination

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

section Shift

/-- **The shift of the inverse strength.** With bare strength `t` and response `P` per unit of field
energy, the strength seen from far away is `t (1 - t P)`, so its inverse is `1/t` plus `P / (1 - t P)`. -/
theorem inverse_strength {t P : ℝ} (ht : t ≠ 0) (h : 1 - t * P ≠ 0) :
    1 / (t * (1 - t * P)) = 1 / t + P / (1 - t * P) := by
  field_simp
  ring

/-- If the response lies between zero and the one-loop value `X`, so does the shift, up to the factor
`1 / (1 - t X)`. -/
theorem shift_le {t P X : ℝ} (ht : 0 ≤ t) (hP : 0 ≤ P) (hPX : P ≤ X) (h : t * X < 1) :
    0 ≤ P / (1 - t * P) ∧ P / (1 - t * P) ≤ X / (1 - t * X) := by
  have h1 : t * P ≤ t * X := mul_le_mul_of_nonneg_left hPX ht
  exact ⟨div_nonneg hP (by linarith), div_le_div₀ (hP.trans hPX) hPX (by linarith) (by linarith)⟩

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

end Shift

end QOU.StandardModel.ChargedLoopBound
