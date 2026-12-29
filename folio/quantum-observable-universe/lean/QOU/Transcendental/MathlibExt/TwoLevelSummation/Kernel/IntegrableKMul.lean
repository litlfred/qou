import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.Liouville
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `integrable_K_mul`

A step of `Kernel`.

Archimedean step: T2 integrable_K_mul
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

/-- `K` in the variable `log`; `ω` is the path. -/
structure LaplaceKernel (S : Type*) [MeasurableSpace S] (μ : Measure S) where
  ℓ : ℂ
  K : ℂ → ℂ
  ω : S → ℂ
  D : Set ℂ
  τ : S ≃ᵐ S
  τ_mp : MeasurePreserving τ μ μ
  ω_meas : Measurable ω
  ω_τ : ∀ s, ω (τ s) = ω s + ℓ
  K_meas : Measurable K
  K_add : ∀ u, K (u + ℓ) = K u * Complex.exp (-(u + ℓ))
  D_open : IsOpen D
  D_add : ∀ w ∈ D, ∀ n : ℕ, w + n * ℓ ∈ D
  ω_mem : ∀ s, ω s ∈ D
  K_diff : ∀ w ∈ D, ∀ s, DifferentiableAt ℂ K (ω s - w)
  integral_K : ∀ w ∈ D, ∫ s, K (ω s - w) ∂μ = 1
  dom : ∀ w ∈ D, ∃ ε > 0, ∃ b : S → ℝ, Integrable b μ ∧
    ∀ s, ∀ v ∈ Metric.ball w ε, ‖K (ω s - v)‖ ≤ b s
  bdd : ∃ C, ∀ t, ∫ s, ‖K (ω s - ω t)‖ ∂μ ≤ C

end MathlibExt.TwoLevel

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

/-- The Laplace transform. -/
noncomputable def laplace (h : ℂ → ℂ) (w : ℂ) : ℂ := ∫ s, L.K (L.ω s - w) * h (L.ω s) ∂μ

/-- Bounded and measurable on the path. -/
def Bdd (h : ℂ → ℂ) : Prop :=
  AEStronglyMeasurable (fun s => h (L.ω s)) μ ∧ ∃ C, ∀ s, ‖h (L.ω s)‖ ≤ C

/-- The norm of the kernel. -/
noncomputable def kernelNorm (w : ℂ) : ℝ := ∫ s, ‖L.K (L.ω s - w)‖ ∂μ

end LaplaceKernel

end MathlibExt.TwoLevel

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

theorem integrable_K_mul {w : ℂ} (hw : w ∈ L.D) {h : ℂ → ℂ} (hh : L.Bdd h) :
    Integrable (fun s => L.K (L.ω s - w) * h (L.ω s)) μ := by
  obtain ⟨hm, C, hC⟩ := hh
  obtain ⟨ε, hε, b, hb, hd⟩ := L.dom w hw
  have hi : Integrable (fun s => L.K (L.ω s - w)) μ :=
    hb.mono' (L.K_meas.comp (L.ω_meas.sub_const w)).aestronglyMeasurable
      (.of_forall fun s => hd s w (Metric.mem_ball_self hε))
  refine (Integrable.bdd_mul hi hm (.of_forall hC)).congr (.of_forall fun s => mul_comm _ _)

end LaplaceKernel

end MathlibExt.TwoLevel
