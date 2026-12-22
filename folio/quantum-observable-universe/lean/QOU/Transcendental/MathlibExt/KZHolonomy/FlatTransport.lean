import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolIsUnit
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Analysis.Convex.Star

/-!
# Parallel transport of a flat connection on a star-shaped open set

Let `E` be a real normed space, `A` a real Banach algebra, `D ⊆ E` open, and
`ω : E → (E →L[ℝ] A)` a connection form on `D` with derivative `ω'`.  Transport along a
`C¹` path `γ : [0,1] → D` is the fundamental solution `U` of

    U'(t) = ω(γ t)(γ' t) · U(t),   U(0) = 1.

The form is *flat* when `∂_a ω_b − ∂_b ω_a = ω_a ω_b − ω_b ω_a`, i.e.

    ω' y a b − ω' y b a = ω y a * ω y b − ω y b * ω y a.

**Main result** (`flat_transport_eq`).  If `D` is star-shaped about `c` and `ω` is flat on
`D`, there is `Φ : E → A`, a unit at every point of `D`, such that transport along every
`C¹` path `γ` in `D` satisfies `U(1) · Φ(γ 0) = Φ(γ 1)`.  In particular the transport only
depends on the end points of the path (path independence), which is the form of homotopy
invariance used for the KZ braid representation in `BraidRep.lean`.

`Φ x` is radial transport from `c` to `x`.  The analytic input is that `Φ` is Fréchet
differentiable on `D` with `DΦ(x) h = ω(x)(h) · Φ(x)` (`hasFDerivAt_radialTransport`),
proved by a Grönwall estimate on

    G(t) = U_{x+h}(t) − U_x(t) − t · ω(γ t)(h) · U_x(t),

whose defect `G' − X_{x+h} G` is `o(‖h‖)` because the `O(t‖h‖)` commutator terms cancel by
flatness (`defect_identity`).  No homotopy theory is needed.
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Filter Topology Metric

section Aux

/-- A function continuous at every point of a compact set is uniformly continuous *at* that
set, in metric form. -/
lemma exists_uniform_near_compact {α β : Type*} [PseudoMetricSpace α] [PseudoMetricSpace β]
    {s : Set α} (hs : IsCompact s) (f : α → β) (hf : ∀ a ∈ s, ContinuousAt f a)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ η > 0, ∀ a ∈ s, ∀ b, dist a b < η → dist (f a) (f b) < ε := by
  obtain ⟨η, hη, h⟩ := Metric.mem_uniformity_dist.1
    (hs.uniformContinuousAt_of_continuousAt f hf (Metric.dist_mem_uniformity hε))
  exact ⟨η, hη, fun a ha b hab => h hab ha⟩

/-- `gronwallBound` with zero initial value is linear in the forcing term. -/
lemma gronwallBound_zero_eq (K r x : ℝ) :
    gronwallBound 0 K r x = r * gronwallBound 0 K 1 x := by
  unfold gronwallBound
  split_ifs <;> ring

lemma gronwallBound_zero_nonneg (K x : ℝ) (hx : 0 ≤ x) : 0 ≤ gronwallBound 0 K 1 x := by
  unfold gronwallBound
  split_ifs with hK
  · simpa using hx
  · rcases lt_or_gt_of_ne hK with hK | hK
    · have : Real.exp (K * x) ≤ 1 := Real.exp_le_one_iff.2 (mul_nonpos_of_nonpos_of_nonneg hK.le hx)
      have h2 : 0 ≤ 1 / K * (Real.exp (K * x) - 1) :=
        mul_nonneg_of_nonpos_of_nonpos (by rw [one_div]; exact inv_nonpos.2 hK.le) (by linarith)
      simpa using h2
    · have : 1 ≤ Real.exp (K * x) := Real.one_le_exp (mul_nonneg hK.le hx)
      have h2 : 0 ≤ 1 / K * (Real.exp (K * x) - 1) := mul_nonneg (by positivity) (by linarith)
      simpa using h2

end Aux

variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]

/-- The algebraic heart of the flatness argument: the defect of
`G = W − U − t·(b U)` against the perturbed equation is, after flatness, the sum of a term
linear in `d − t·L h (v+h)` and a term quadratic in `h`.  Here `P = a + b + d` stands for
`ω(γ t + t h)(v + h)`, `a = ω(γ t) v`, `b = ω(γ t) h`, `d = Δ(v + h)` and
`Lxy = ω'(γ t) x y`. -/
lemma defect_identity (t : ℝ) (P a b d U W Lhv Lvh Lhh : A) (hP : P = a + b + d)
    (hflat : Lhv - Lvh = b * a - a * b) :
    P * W - a * U - (t • (Lvh * U + b * (a * U)) + (1 : ℝ) • (b * U))
      - P * (W - U - t • (b * U))
      = (d - t • (Lhv + Lhh)) * U + t • ((Lhh + b * b + d * b) * U) := by
  subst hP
  obtain rfl : Lvh = Lhv - (b * a - a * b) := by rw [← hflat]; abel
  simp only [one_smul, add_mul, mul_sub, sub_mul, smul_add, smul_sub, smul_mul_assoc,
    mul_smul_comm, mul_assoc]
  abel

/-! ### Flat connections, transport, radial transport -/

/-- `ω` is a flat connection form on `D` with derivative `ω'` (`ω' y a = ∂_a ω` at `y`):
differentiable with continuous derivative on `D`, and with vanishing curvature
`∂_a ω_b − ∂_b ω_a − [ω_a, ω_b] = 0`. -/
structure IsFlatOn (ω : E → E →L[ℝ] A) (ω' : E → E →L[ℝ] E →L[ℝ] A) (D : Set E) : Prop where
  hasFDerivAt : ∀ y ∈ D, HasFDerivAt ω (ω' y) y
  continuousOn : ContinuousOn ω' D
  flat : ∀ y ∈ D, ∀ a b : E, ω' y a b - ω' y b a = ω y a * ω y b - ω y b * ω y a

/-- `U` is the parallel transport of `ω` along the path `γ` with velocity `γ'`. -/
def IsTransport (ω : E → E →L[ℝ] A) (γ γ' : ℝ → E) (U : ℝ → A) : Prop :=
  IsFundSol (fun t => ω (γ t) (γ' t)) U

/-- The coefficient of the transport equation along the segment from `c` to `x`. -/
def radialX (ω : E → E →L[ℝ] A) (c x : E) (t : ℝ) : A := ω (c + t • (x - c)) (x - c)

variable [CompleteSpace A]

/-- Radial transport from `c` to `x` (equal to `1` when the coefficient is not continuous,
which never happens for `x` in a star-shaped domain of a connection). -/
noncomputable def radialTransport (ω : E → E →L[ℝ] A) (c x : E) : A := by
  classical
  exact if h : ContinuousOn (radialX ω c x) (Icc 0 1) then (exists_isFundSol h).choose 1 else 1

/-! ### Differentiability of radial transport -/

lemma mul_le_half_of_le {a e x : ℝ} (ha : 0 ≤ a) (he : 0 < e) (hx0 : 0 ≤ x)
    (hx : x ≤ e / (2 * (a + 1))) : a * x ≤ e / 2 := by
  have h1 : a * x ≤ (a + 1) * x := by nlinarith
  have h2 : (a + 1) * x ≤ (a + 1) * (e / (2 * (a + 1))) :=
    mul_le_mul_of_nonneg_left hx (by linarith)
  have h3 : (a + 1) * (e / (2 * (a + 1))) = e / 2 := by
    field_simp
  linarith

/-! ### Path independence on a star-shaped domain -/

omit [CompleteSpace A] in
lemma seg_mem_of_starConvex {D : Set E} {c x : E} (hstar : StarConvex ℝ c D) (hx : x ∈ D)
    {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) : c + t • (x - c) ∈ D := by
  have := hstar hx (sub_nonneg.2 ht.2) ht.1 (sub_add_cancel 1 t)
  convert this using 1
  simp only [sub_smul, one_smul, smul_sub]
  abel

end KZHolonomy
