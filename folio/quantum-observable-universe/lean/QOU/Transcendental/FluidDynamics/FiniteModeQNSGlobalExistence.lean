import QOU.Transcendental.FluidDynamics.FiniteRankFlow.GlobalWellposed
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Finite-mode `q`-Navier–Stokes: energy inequality, uniqueness and global existence

Archimedean step: T3 `global_wellposed` (Picard–Lindelöf and Grönwall on a
finite-dimensional real inner product space).

This file is about the **finite-mode** (Galerkin-truncated) system only. It is not the
conjecture `conj:q-ns-wellposedness`, which concerns the full categorical system and
stays open.

On a finite-dimensional real inner product space `E` consider

  `ẋ = -ν Λ x + B(x, x)`,

with `ν ≥ 0`, `Λ` positive semidefinite (`⟪Λ x, x⟫ ≥ 0`) and `B` bilinear with
`⟪B(x, x), x⟫ = 0` for every `x`: the advection term does no work, which is what the
`q`-advection term keeps after Galerkin truncation. Self-adjointness of `Λ` is not used.

Then `d/dt ‖x‖² = -2ν⟪Λ x, x⟫ ≤ 0`, and:

* `finiteMode_energy_le`: every solution on `[0, T]` satisfies `‖x t‖ ≤ ‖x 0‖`;
* `finiteMode_unique`: two solutions on `[0, T]` with the same start agree;
* `finiteMode_global_existence`: every start has exactly one solution on `[0, ∞)`, and
  its norm never exceeds the initial one.

The vector field is polynomial, hence `C¹`, and produces no energy, so everything follows
from `QOU.FluidDynamics.FiniteRankFlow.global_wellposed` (a cut-off outside a large ball,
Picard–Lindelöf on every interval, the energy estimate keeping the solution in the ball).
This file only specialises it to the hypothesis `⟪B(x, x), x⟫ = 0`, which is weaker than
the hypothesis `⟪β a x, x⟫ = 0` for all `a, x` of `global_solution`.

Non-vacuity: `finiteModeHypotheses_rotation` gives a nonzero `B` on `ℝ²`,
`B(x, y) = x₀ · (-y₁, y₀)`, and `Λ = id`, `ν = 1`.
-/

open Set
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteModeQNS

open QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The finite-mode right-hand side `x ↦ -ν Λ x + B(x, x)`. -/
def field (ν : ℝ) (Λ : E →L[ℝ] E) (B : E →L[ℝ] E →L[ℝ] E) (x : E) : E :=
  -(ν • Λ x) + B x x

/-- The hypotheses of the finite-mode system: nonnegative viscosity, positive
semidefinite dissipation, and an advection term that does no work. -/
structure Hypotheses (ν : ℝ) (Λ : E →L[ℝ] E) (B : E →L[ℝ] E →L[ℝ] E) : Prop where
  nu_nonneg : 0 ≤ ν
  lam_nonneg : ∀ x, 0 ≤ ⟪Λ x, x⟫
  energy : ∀ x, ⟪B x x, x⟫ = 0

variable {ν : ℝ} {Λ : E →L[ℝ] E} {B : E →L[ℝ] E →L[ℝ] E}

lemma contDiff_field (ν : ℝ) (Λ : E →L[ℝ] E) (B : E →L[ℝ] E →L[ℝ] E) :
    ContDiff ℝ 1 (field ν Λ B) :=
  (contDiff_const.smul Λ.contDiff).neg.add (B.contDiff.clm_apply contDiff_id)

/-- The energy identity: `⟪F x, x⟫ = -ν ⟪Λ x, x⟫`. -/
lemma inner_field (h : Hypotheses ν Λ B) (x : E) :
    ⟪field ν Λ B x, x⟫ = -(ν * ⟪Λ x, x⟫) := by
  rw [field, inner_add_left, inner_neg_left, real_inner_smul_left, h.energy, add_zero]

lemma inner_field_nonpos (h : Hypotheses ν Λ B) (x : E) : ⟪field ν Λ B x, x⟫ ≤ 0 := by
  rw [inner_field h]
  exact neg_nonpos.mpr (mul_nonneg h.nu_nonneg (h.lam_nonneg x))

/-- A pointwise derivative on `[0, T]` gives a solution in the sense of `Solves`. -/
lemma solves_of_hasDerivAt {F : E → E} {x : ℝ → E} {T : ℝ}
    (hx : ∀ t ∈ Icc 0 T, HasDerivAt x (F (x t)) t) : Solves F x (Icc 0 T) :=
  fun t ht => (hx t ht).hasDerivWithinAt

/-- **Energy inequality (finite mode).** A solution on `[0, T]` never exceeds its
initial norm. -/
theorem finiteMode_energy_le (h : Hypotheses ν Λ B) {x : ℝ → E} {T : ℝ}
    (hx : ∀ t ∈ Icc 0 T, HasDerivAt x (field ν Λ B (x t)) t) :
    ∀ t ∈ Icc 0 T, ‖x t‖ ≤ ‖x 0‖ := by
  intro t ht
  have := norm_sq_le (solves_of_hasDerivAt hx) (A := fun _ => 0) (a := fun _ => 0)
    (fun s _ => hasDerivWithinAt_const _ _ _)
    (fun s _ => by simpa using inner_field_nonpos h (x s)) ht
  exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (by simpa using this)

variable [FiniteDimensional ℝ E]

/-- **Uniqueness (finite mode).** Two solutions on `[0, T]` with the same start agree
on `[0, T]`. No hypothesis on `ν`, `Λ`, `B` is needed: the field is `C¹`. -/
theorem finiteMode_unique {x y : ℝ → E} {T : ℝ}
    (hx : ∀ t ∈ Icc 0 T, HasDerivAt x (field ν Λ B (x t)) t)
    (hy : ∀ t ∈ Icc 0 T, HasDerivAt y (field ν Λ B (y t)) t) (h0 : x 0 = y 0) :
    EqOn x y (Icc 0 T) :=
  Solves.unique (contDiff_field ν Λ B) (solves_of_hasDerivAt hx) (solves_of_hasDerivAt hy) h0

/-- **Global existence and uniqueness (finite mode).** For every start `x₀` there is a
solution on `[0, ∞)` (one-sided derivative at `0`); its norm never exceeds `‖x₀‖`, and
any other solution on `[0, ∞)` from `x₀` coincides with it. -/
theorem finiteMode_global_existence (h : Hypotheses ν Λ B) (x₀ : E) :
    ∃ x : ℝ → E, x 0 = x₀ ∧
      (∀ t, 0 ≤ t → HasDerivWithinAt x (field ν Λ B (x t)) (Ici 0) t) ∧
      (∀ t, 0 < t → HasDerivAt x (field ν Λ B (x t)) t) ∧
      (∀ t, 0 ≤ t → ‖x t‖ ≤ ‖x₀‖) ∧
      ∀ y : ℝ → E, y 0 = x₀ →
        (∀ t, 0 ≤ t → HasDerivWithinAt y (field ν Λ B (y t)) (Ici 0) t) →
        ∀ t, 0 ≤ t → y t = x t := by
  obtain ⟨x, ⟨hx0, hx⟩, hb, hu⟩ :=
    global_wellposed (contDiff_field ν Λ B) (inner_field_nonpos h) x₀
  refine ⟨x, hx0, fun t ht => hx t ht, fun t ht => ?_, hb,
    fun y hy0 hy t ht => hu y hy0 (fun s hs => hy s hs) ht⟩
  exact (hx t ht.le).hasDerivAt (Ici_mem_nhds ht)

/-! ### Non-vacuity -/

/-- The rotation `J y = (-y₁, y₀)` on `ℝ²`. -/
noncomputable def rotJ : EuclideanSpace ℝ (Fin 2) →L[ℝ] EuclideanSpace ℝ (Fin 2) :=
  ContinuousLinearMap.smulRight (EuclideanSpace.proj (0 : Fin 2)) (EuclideanSpace.single 1 (1 : ℝ)) -
    ContinuousLinearMap.smulRight (EuclideanSpace.proj (1 : Fin 2)) (EuclideanSpace.single 0 (1 : ℝ))

/-- The rotation-type advection term on `ℝ²`: `B(x, y) = x₀ · J y`. -/
noncomputable def rotB :
    EuclideanSpace ℝ (Fin 2) →L[ℝ] EuclideanSpace ℝ (Fin 2) →L[ℝ] EuclideanSpace ℝ (Fin 2) :=
  ContinuousLinearMap.smulRight (EuclideanSpace.proj (0 : Fin 2)) rotJ

/-- The hypotheses hold with a nonzero advection term (`rotB`), `Λ = id` and `ν = 1`. -/
theorem finiteModeHypotheses_rotation :
    Hypotheses (1 : ℝ) (ContinuousLinearMap.id ℝ _) rotB ∧ rotB ≠ 0 := by
  refine ⟨⟨zero_le_one, fun x => real_inner_self_nonneg, fun x => ?_⟩, fun h0 => ?_⟩
  · simp [rotB, rotJ, PiLp.inner_apply]
    ring
  · have := congrArg (fun f => f (EuclideanSpace.single 0 1) (EuclideanSpace.single 0 1) 1) h0
    simp [rotB, rotJ] at this

end QOU.FluidDynamics.FiniteModeQNS
