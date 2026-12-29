import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic

/-!
# Bounds on the corrections that do not see the volume

The corrections to the electric strength of a heavy charged strand are controlled by two elementary facts
about the flux of the photon field through a loop, and by bookkeeping.

* `one_sub_cos_sum_le`: a loop filled by `n` plaquettes sees at most `n` times the sum of what the
  plaquettes see.
* `quartic`: the cosine, cut after two orders, errs by at most `x ^ 4 / 24`.
* `second_order_bound`: the error of the response after two orders.
* `long_loops_le_plaquettes`: the long loops cannot outweigh the plaquettes, so the full response stays
  below its one-loop value.

The averages enter as hypotheses; that they hold for the lattice measure is proved by hand in
`docs/audits/2026-12-29-fine-structure-uniform-bound.md`.

Archimedean step: T2 quartic
-/

set_option autoImplicit false

namespace QOU.StandardModel.UniformLoopBound

open Finset

theorem abs_sin_sum_le {ι : Type*} (s : Finset ι) (x : ι → ℝ) :
    |Real.sin (∑ i ∈ s, x i)| ≤ ∑ i ∈ s, |Real.sin (x i)| := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_insert ha, sum_insert ha, Real.sin_add]
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _)
    · rw [abs_mul]; exact (mul_le_of_le_one_left (abs_nonneg _) (Real.abs_cos_le_one _)).trans ih

theorem one_sub_cos_eq (x : ℝ) : 1 - Real.cos x = 2 * |Real.sin (x / 2)| ^ 2 := by
  have h := Real.cos_two_mul (x / 2)
  have h2 := Real.sin_sq_add_cos_sq (x / 2)
  rw [show 2 * (x / 2) = x by ring] at h
  rw [sq_abs]; linarith

/-- **A loop against the plaquettes that fill it.** -/
theorem one_sub_cos_sum_le {ι : Type*} (s : Finset ι) (x : ι → ℝ) :
    1 - Real.cos (∑ i ∈ s, x i) ≤ (#s : ℝ) * ∑ i ∈ s, (1 - Real.cos (x i)) := by
  simp only [one_sub_cos_eq]
  rw [sum_div, ← mul_sum]
  have h1 := abs_sin_sum_le s fun i => x i / 2
  have h2 := sq_sum_le_card_mul_sum_sq (s := s) (f := fun i => |Real.sin (x i / 2)|)
  have h3 := pow_le_pow_left₀ (abs_nonneg _) h1 2
  linarith

/-- The cosine after two orders. -/
theorem quartic (x : ℝ) : |1 - Real.cos x - x ^ 2 / 2| ≤ x ^ 4 / 24 := by
  have key : ∀ (f f' : ℝ → ℝ), (∀ y, HasDerivAt f (f' y) y) → (∀ y, 0 ≤ y → 0 ≤ f' y) → f 0 = 0 →
      ∀ y, 0 ≤ y → 0 ≤ f y := fun f f' hf hp h0 y hy => by
    have hm : MonotoneOn f (Set.Ici 0) := monotoneOn_of_deriv_nonneg (convex_Ici 0)
      (fun z _ => (hf z).continuousAt.continuousWithinAt)
      (fun z _ => (hf z).differentiableAt.differentiableWithinAt)
      (fun z hz => by rw [(hf z).deriv]; exact hp z (interior_subset hz))
    simpa [h0] using hm Set.self_mem_Ici hy hy
  have pw : ∀ (n : ℕ) (y : ℝ), HasDerivAt (fun y : ℝ => y ^ (n + 1)) (((n + 1 : ℕ) : ℝ) * y ^ n) y :=
    fun n y => by simpa using hasDerivAt_pow (n + 1) y
  have a1 : ∀ y : ℝ, 0 ≤ y → 0 ≤ y - Real.sin y :=
    key _ (fun y => 1 - Real.cos y) (fun y => (hasDerivAt_id y).sub (Real.hasDerivAt_sin y))
      (fun y _ => by linarith [Real.cos_le_one y]) (by simp)
  have a2 : ∀ y : ℝ, 0 ≤ y → 0 ≤ y ^ 2 / 2 - 1 + Real.cos y :=
    key _ (fun y => y - Real.sin y)
      (fun y => ((((pw 1 y).div_const 2).sub_const 1).add (Real.hasDerivAt_cos y)).congr_deriv
        (by push_cast; ring)) a1 (by simp)
  have a3 : ∀ y : ℝ, 0 ≤ y → 0 ≤ y ^ 3 / 6 - y + Real.sin y :=
    key _ (fun y => y ^ 2 / 2 - 1 + Real.cos y)
      (fun y => ((((pw 2 y).div_const 6).sub (hasDerivAt_id y)).add (Real.hasDerivAt_sin y)).congr_deriv
        (by push_cast; ring)) a2 (by simp)
  have a4 : ∀ y : ℝ, 0 ≤ y → 0 ≤ y ^ 4 / 24 - y ^ 2 / 2 + 1 - Real.cos y :=
    key _ (fun y => y ^ 3 / 6 - y + Real.sin y)
      (fun y => ((((pw 3 y).div_const 24).sub ((pw 1 y).div_const 2)).add_const 1 |>.sub
        (Real.hasDerivAt_cos y)).congr_deriv (by push_cast; ring)) a3 (by simp)
  have h2 := a2 |x| (abs_nonneg x)
  have h4 := a4 |x| (abs_nonneg x)
  have e4 : |x| ^ 4 = x ^ 4 := by rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, pow_mul, sq_abs]
  rw [Real.cos_abs, sq_abs] at h2 h4
  rw [e4] at h4
  rw [abs_le]
  constructor <;> nlinarith [sq_nonneg (x ^ 2)]

/-- The lower side of a variance, from one test direction: `x` is the squared one-loop vector, `y` the loss
of the first-order overlap, `s` the convexity defect. -/
theorem test_direction (x y s : ℝ) (hx : 0 < x) (hs : 0 ≤ s) :
    x - 2 * |y| - s * x ≤ (x - y) ^ 2 / (x * (1 + s)) := by
  rw [le_div_iff₀ (by positivity)]
  have hy := le_abs_self y
  have h0 := abs_nonneg y
  nlinarith [mul_nonneg hx.le (sub_nonneg.2 hy), sq_nonneg y, mul_nonneg (mul_nonneg hx.le hs) h0,
    mul_nonneg (mul_nonneg hx.le hs) (mul_nonneg hs hx.le)]

/-- **The error of the response after two orders.** `P` is the response, `X` its one-loop value, `T` the
averaged second derivative, `V` the variance taken off it, `x` the squared one-loop vector and `B` twice
the signed two-loop sum, so that `-(B / 2 + x)` is the coefficient of `t`. With `s = t * g < 1` the error
is at most `t ^ 2` times a constant that is a sum over the loops through one place. -/
theorem second_order_bound (P X T V x B t g β δ : ℝ) (ht : 0 ≤ t) (hg : 0 ≤ g) (hβ : 0 ≤ β)
    (hs : t * g < 1) (hP : P = T - V)
    (hT : |T - X + t * B / 2| ≤ t ^ 2 * (g * β / 2 / (1 - t * g) + δ / 8 / (1 - t * g) ^ 2))
    (hVu : V ≤ t * x + t ^ 2 * (g ^ 3 / (1 - t * g) + 2 * g * β / (1 - t * g) ^ 2))
    (hVl : t * x - t ^ 2 * (g * β / (1 - t * g) + g ^ 3) ≤ V) :
    |P - X + t * (B / 2 + x)| ≤ t ^ 2 * (g ^ 3 + 5 / 2 * (g * β) + δ / 8) / (1 - t * g) ^ 2 := by
  have hr : 0 < 1 - t * g := by linarith
  have hr1 : 1 - t * g ≤ 1 := by nlinarith [mul_nonneg ht hg]
  have m1 : ∀ a : ℝ, 0 ≤ a → a / (1 - t * g) ≤ a / (1 - t * g) ^ 2 := fun a ha =>
    div_le_div_of_nonneg_left ha (by positivity) (by nlinarith)
  have m0 : ∀ a : ℝ, 0 ≤ a → a ≤ a / (1 - t * g) ^ 2 := fun a ha =>
    le_div_self ha (by positivity) (by nlinarith)
  have hgβ := mul_nonneg hg hβ
  have g3 : 0 ≤ g ^ 3 := by positivity
  have t2 : 0 ≤ t ^ 2 := by positivity
  have e : t ^ 2 * (g ^ 3 + 5 / 2 * (g * β) + δ / 8) / (1 - t * g) ^ 2
      = t ^ 2 * (g * β / 2 / (1 - t * g) ^ 2 + δ / 8 / (1 - t * g) ^ 2)
        + t ^ 2 * (g ^ 3 / (1 - t * g) ^ 2 + 2 * g * β / (1 - t * g) ^ 2) := by ring
  have b1 : t ^ 2 * (g * β / 2 / (1 - t * g) + δ / 8 / (1 - t * g) ^ 2)
      ≤ t ^ 2 * (g * β / 2 / (1 - t * g) ^ 2 + δ / 8 / (1 - t * g) ^ 2) :=
    mul_le_mul_of_nonneg_left (by linarith [m1 (g * β / 2) (by positivity)]) t2
  have b2 : t ^ 2 * (g ^ 3 / (1 - t * g) + 2 * g * β / (1 - t * g) ^ 2)
      ≤ t ^ 2 * (g ^ 3 / (1 - t * g) ^ 2 + 2 * g * β / (1 - t * g) ^ 2) :=
    mul_le_mul_of_nonneg_left (by linarith [m1 (g ^ 3) g3]) t2
  have b3 : t ^ 2 * (g * β / (1 - t * g) + g ^ 3)
      ≤ t ^ 2 * (g ^ 3 / (1 - t * g) ^ 2 + 2 * g * β / (1 - t * g) ^ 2) := by
    refine mul_le_mul_of_nonneg_left ?_ t2
    have q : 2 * g * β / (1 - t * g) ^ 2 = 2 * (g * β / (1 - t * g) ^ 2) := by ring
    have : 0 ≤ g * β / (1 - t * g) ^ 2 := by positivity
    linarith [m1 (g * β) hgβ, m0 (g ^ 3) g3]
  obtain ⟨h1, h2⟩ := abs_le.1 hT
  rw [e, abs_le]
  constructor <;> nlinarith

/-- **Long loops against plaquettes.** `b p` is the flux of the background through the plaquette `p`, `u p`
the average of `1 - cos` of the photon flux through it, `S L p` how often the filling of the loop `L` uses
`p`, `n L` the size of the filling, `v L` the average of `1 - cos` for `L`. If the weights of the long loops
are small against the weight `w₁` of a plaquette, the long loops take off less than the plaquettes give. -/
theorem long_loops_le_plaquettes {ι κ : Type*} (Pl : Finset ι) (Lo : Finset κ) (b u : ι → ℝ)
    (S : κ → ι → ℝ) (w n v : κ → ℝ) (w₁ ρ lo hi : ℝ)
    (hn : ∀ L ∈ Lo, ∑ p ∈ Pl, |S L p| ≤ n L) (hv0 : ∀ L ∈ Lo, 0 ≤ v L)
    (hv : ∀ L ∈ Lo, v L ≤ n L * ∑ p ∈ Pl, |S L p| * u p)
    (hlo : ∀ p ∈ Pl, lo ≤ u p) (hhi : ∀ p ∈ Pl, u p ≤ hi) (hhi0 : 0 ≤ hi) (hw₁ : 0 ≤ w₁)
    (hρ : ∀ q ∈ Pl, ∑ L ∈ Lo, |w L| * n L ^ 3 * |S L q| ≤ ρ) (hsmall : ρ * hi ≤ w₁ * lo) :
    |∑ L ∈ Lo, w L * (∑ q ∈ Pl, S L q * b q) ^ 2 * v L| ≤ w₁ * ∑ p ∈ Pl, b p ^ 2 * u p := by
  have hn0 : ∀ L ∈ Lo, 0 ≤ n L := fun L hL => (sum_nonneg fun p _ => abs_nonneg (S L p)).trans (hn L hL)
  have flux : ∀ L ∈ Lo, (∑ q ∈ Pl, S L q * b q) ^ 2 ≤ n L * ∑ q ∈ Pl, |S L q| * b q ^ 2 := by
    intro L hL
    have h := sum_sq_le_sum_mul_sum_of_sq_le_mul Pl (r := fun q => S L q * b q)
      (f := fun q => |S L q|) (g := fun q => |S L q| * b q ^ 2)
      (fun q _ => abs_nonneg _) (fun q _ => by positivity)
      (fun q _ => le_of_eq (by rw [mul_pow, ← sq_abs (S L q)]; ring))
    exact h.trans (mul_le_mul_of_nonneg_right (hn L hL) (sum_nonneg fun q _ => by positivity))
  have vb : ∀ L ∈ Lo, v L ≤ n L ^ 2 * hi := by
    intro L hL
    have h1 : ∑ p ∈ Pl, |S L p| * u p ≤ n L * hi := by
      calc ∑ p ∈ Pl, |S L p| * u p ≤ ∑ p ∈ Pl, |S L p| * hi :=
            sum_le_sum fun p hp => mul_le_mul_of_nonneg_left (hhi p hp) (abs_nonneg _)
        _ = (∑ p ∈ Pl, |S L p|) * hi := (sum_mul _ _ _).symm
        _ ≤ n L * hi := mul_le_mul_of_nonneg_right (hn L hL) hhi0
    calc v L ≤ n L * ∑ p ∈ Pl, |S L p| * u p := hv L hL
      _ ≤ n L * (n L * hi) := mul_le_mul_of_nonneg_left h1 (hn0 L hL)
      _ = n L ^ 2 * hi := by ring
  calc |∑ L ∈ Lo, w L * (∑ q ∈ Pl, S L q * b q) ^ 2 * v L|
      ≤ ∑ L ∈ Lo, |w L * (∑ q ∈ Pl, S L q * b q) ^ 2 * v L| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ L ∈ Lo, |w L| * (n L * ∑ q ∈ Pl, |S L q| * b q ^ 2) * (n L ^ 2 * hi) := by
        refine sum_le_sum fun L hL => ?_
        rw [abs_mul, abs_mul, abs_of_nonneg (hv0 L hL), abs_of_nonneg (sq_nonneg (∑ q ∈ Pl, S L q * b q))]
        have := hn0 L hL
        have hf : 0 ≤ ∑ q ∈ Pl, |S L q| * b q ^ 2 := sum_nonneg fun q _ => by positivity
        exact mul_le_mul (mul_le_mul_of_nonneg_left (flux L hL) (abs_nonneg _)) (vb L hL) (hv0 L hL)
          (by positivity)
    _ = hi * ∑ q ∈ Pl, b q ^ 2 * ∑ L ∈ Lo, |w L| * n L ^ 3 * |S L q| := by
        simp_rw [mul_sum, sum_mul]
        rw [sum_comm]
        exact sum_congr rfl fun q _ => sum_congr rfl fun L _ => by ring
    _ ≤ hi * ∑ q ∈ Pl, b q ^ 2 * ρ :=
        mul_le_mul_of_nonneg_left (sum_le_sum fun q hq =>
          mul_le_mul_of_nonneg_left (hρ q hq) (sq_nonneg _)) hhi0
    _ = ∑ q ∈ Pl, b q ^ 2 * (ρ * hi) := by rw [mul_sum]; exact sum_congr rfl fun q _ => by ring
    _ ≤ ∑ q ∈ Pl, b q ^ 2 * (w₁ * u q) := sum_le_sum fun q hq =>
        mul_le_mul_of_nonneg_left (hsmall.trans (mul_le_mul_of_nonneg_left (hlo q hq) hw₁)) (sq_nonneg _)
    _ = w₁ * ∑ p ∈ Pl, b p ^ 2 * u p := by rw [mul_sum]; exact sum_congr rfl fun q _ => by ring

end QOU.StandardModel.UniformLoopBound
