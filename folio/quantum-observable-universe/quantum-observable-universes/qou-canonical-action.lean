import QOU.Core.DiracPowerExpansion
import QOU.Core.Basic
import QOU.Core.Glossary
import QOU.Core.CategoricalFoundations
import QOU.Core.GaugeTheory
import Mathlib.CategoryTheory.Monoidal.Category


/-!
# QOU.qou_canonical_action

Canonical action of a quantum observable universe.

A QOU (C, A, τ) with connection ∇, substrate parameter q, q-Hodge star ⋆_q,
and state ψ : 𝟙 → A determines a categorical action S_q = tr(ℒ_q)
with three terms: the curvature of ∫_A (read as
gravity, named choice N28), the curvature of ∇ (read as Yang–Mills) and the
coupling of the state ψ (read as matter).  (The
Dirac-squared decomposition is not stated here; see the note below.)

LaTeX label: `prop:qou-canonical-action`

## References

- [kock2004] https://doi.org/10.1017/CBO9780511615443
- [leitner2026] §2 Quantum Geometry
-/

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- **Canonical action of a QOU.**

    Given a QOU with connection, the categorical action
    S_q = tr(ℒ_q) decomposes into three terms:
      S_q[∇, ∫_A, ψ] = tr(q · R_∫)           (curvature of ∫_A)
                       + ∫_A ∘ tr_A(F_∇ ∧_q ⋆_q F_∇)  (curvature of ∇)
                       + ∫_A(ψ* · 𝒟_∇ ψ)      (coupling of the state ψ)

    How the action depends on the scale of ∫_A is `QOU.CanonicalAction.proportional_iff` below. -/
-- Ref: [kock2004] Kock, "Frobenius Algebras and 2D Topological Quantum Field Theories," CUP LMS Student Texts 59, 2004
structure QOUCanonicalAction (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C) where
  /-- The underlying categorical action, carrying the gravity, gauge,
      and matter term morphisms `tr(q·R_∫)`, `∫_A∘tr_A(F∧_q⋆_qF)`, and
      `∫_A(ψ*·𝒟_∇ψ)`. -/
  action : CategoricalAction C fh

/-! **The former `qou_canonical_action_dirac_sq` was vacuous** (removed
    2026-11-15). Its docstring claimed `𝒟_∇² = q · R_∫ + tr_A(F_∇ ∧_q ⋆_q F_∇)`,
    but its type was `x = x` (`gravity ≫ gauge = gravity ≫ gauge := rfl`).
    `CategoricalAction` carries no Dirac operator, so the identity cannot be
    stated yet. A real statement needs `𝒟_∇` as data. Recorded as open in bean
    `qou-n2un`. -/

end QOU

/-! ## The three scalars of the canonical action

Read through the fibre functor, `A` is a finite free `R`-algebra and the
categorical trace of an endomorphism is its linear trace. `𝒟 = aX + bY` with
`a = q⁻¹`, `b = ℏ_q`, `X = ∇`, `Y = ι_ξ∇`; the Lagrangian is `𝒟² + P_ψ`
with `P_ψ(x) = ∫_A(S(ψ)x)·𝒟ψ`, and the action adds `q · tr(R_∫)`. -/
namespace QOU.CanonicalAction

open QOU.DiracPowerExpansion

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Module.Free R A] [Module.Finite R A]

/-- The state-coupling endomorphism `P_ψ(x) = ∫_A(s · x) · v`, with `s = S(ψ)` and `v = 𝒟ψ`. -/
def coupling (f : A →ₗ[R] R) (s v : A) : Module.End R A :=
  (f ∘ₗ LinearMap.mulLeft R s).smulRight v

/-- The categorical action `𝔖_q = tr(𝒟² + P_ψ) + q · tr(R_∫)`. -/
noncomputable def action (q a b : R) (X Y Rint : Module.End R A) (f : A →ₗ[R] R) (s v : A) : R :=
  LinearMap.trace R A (twoTerm a b X Y ^ 2 + coupling f s v) + q * LinearMap.trace R A Rint

/-- **Canonical action.** The action splits into the gravity term
`q tr(R_∫)`, the traced square of the Dirac operator
`a² tr(X²) + 2ab tr(XY) + b² tr(Y²)`, and the matter term `∫_A S(ψ)·𝒟ψ`. -/
theorem qou_canonical_action (q a b : R) (X Y Rint : Module.End R A) (f : A →ₗ[R] R) (s v : A) :
    action q a b X Y Rint f s v
      = q * LinearMap.trace R A Rint
        + (a ^ 2 * LinearMap.trace R A (X ^ 2) + 2 * a * b * LinearMap.trace R A (X * Y)
            + b ^ 2 * LinearMap.trace R A (Y ^ 2))
        + f (s * v) := by
  unfold action coupling
  rw [map_add, trace_twoTerm_sq (LinearMap.trace R A) (fun x y => LinearMap.trace_mul_comm R x y),
    trace_rankOne]
  ring

/-!
## How the canonical action depends on the scale of the Frobenius form

LaTeX label: `prop:qou-canonical-action-scale`

`total` is the canonical action as a function of the state `ψ`, with `s = S(ψ)` and `v = 𝒟ψ`.
Replace the Frobenius form `f` by `lam • f` and its curvature `Rint` by any `Rint'`. The state
coupling is multiplied by `lam` and `tr(𝒟²)` does not change. If the coupling takes a
non-zero-divisor value at some state, the new action is a multiple of the old one, as functions of
the state, exactly when

  `q tr(Rint') + tr(𝒟²) = lam (q tr(Rint) + tr(𝒟²))`,

and the multiple is then `lam`. When the curvature does not change, this says
`(lam - 1) (q tr(Rint) + tr(𝒟²)) = 0`.
-/

/-- The canonical action at the state `ψ`, with antipode `S` and Dirac operator `a X + b Y`. -/
noncomputable def total (q a b : R) (X Y Rint S : Module.End R A) (f : A →ₗ[R] R) (ψ : A) : R :=
  action q a b X Y Rint f (S ψ) (twoTerm a b X Y ψ)

/-- The part of the action that does not depend on the state: `q tr(R_∫) + tr(𝒟²)`. -/
noncomputable def vacuum (q a b : R) (X Y Rint : Module.End R A) : R :=
  q * LinearMap.trace R A Rint + LinearMap.trace R A (twoTerm a b X Y ^ 2)

theorem total_eq (q a b : R) (X Y Rint S : Module.End R A) (f : A →ₗ[R] R) (ψ : A) :
    total q a b X Y Rint S f ψ = vacuum q a b X Y Rint + f (S ψ * twoTerm a b X Y ψ) := by
  rw [total, action, coupling, map_add, trace_rankOne, vacuum]
  ring

/-- **The canonical action and the scale of the Frobenius form.** -/
theorem proportional_iff (q a b : R) (X Y Rint Rint' S : Module.End R A) (f : A →ₗ[R] R)
    (lam : R) (hreg : ∃ ψ, f (S ψ * twoTerm a b X Y ψ) ∈ nonZeroDivisors R) (mu : R) :
    (∀ ψ, total q a b X Y Rint' S (lam • f) ψ = mu * total q a b X Y Rint S f ψ) ↔
      mu = lam ∧ vacuum q a b X Y Rint' = lam * vacuum q a b X Y Rint := by
  simp only [total_eq, LinearMap.smul_apply, smul_eq_mul]
  constructor
  · intro h
    have h0 : vacuum q a b X Y Rint' = mu * vacuum q a b X Y Rint := by simpa using h 0
    obtain ⟨ψ, hψ⟩ := hreg
    have hmu : mu = lam := by
      refine sub_eq_zero.mp ((mem_nonZeroDivisors_iff_right.mp hψ) _ ?_)
      linear_combination h0 - h ψ
    exact ⟨hmu, hmu ▸ h0⟩
  · rintro ⟨rfl, h⟩ ψ
    rw [h]; ring

/-- If the curvature of the form is unchanged, the rescaled action is a multiple of the old one only
when `lam - 1` kills the state-independent part. -/
theorem not_proportional (q a b : R) (X Y Rint S : Module.End R A) (f : A →ₗ[R] R)
    (lam : R) (hreg : ∃ ψ, f (S ψ * twoTerm a b X Y ψ) ∈ nonZeroDivisors R)
    (hv : (lam - 1) * vacuum q a b X Y Rint ≠ 0) :
    ¬ ∃ mu : R, ∀ ψ, total q a b X Y Rint S (lam • f) ψ = mu * total q a b X Y Rint S f ψ := by
  rintro ⟨mu, h⟩
  have := ((proportional_iff q a b X Y Rint Rint S f lam hreg mu).mp h).2
  exact hv (by linear_combination -this)

/-- The hypotheses of `not_proportional` hold for `A = R = ℤ`, `X = S = f = id`, `Y = Rint = 0`,
`a = 1` and `lam = 2`. -/
theorem not_unique_up_to_scalar :
    ¬ ∃ mu : ℤ, ∀ ψ : ℤ,
      total (1 : ℤ) 1 0 LinearMap.id 0 0 LinearMap.id ((2 : ℤ) • LinearMap.id) ψ
        = mu * total (1 : ℤ) 1 0 LinearMap.id 0 0 LinearMap.id LinearMap.id ψ := by
  refine not_proportional _ _ _ _ _ _ _ _ _ ⟨1, ?_⟩ ?_
  · simp [twoTerm]
  · have : (twoTerm (1 : ℤ) 0 (LinearMap.id : Module.End ℤ ℤ) 0) = 1 := by
      ext; simp [twoTerm]
    simp [vacuum, this]

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/qou-canonical-action.ts

/-- **Every item of the page on the scale of the Frobenius form.** The action is the state-independent
part `V = q tr(R_∫) + tr(𝒟²)` plus the coupling. If the coupling is not a zero divisor for one state,
the action for `λ ∫` and the curvature `R'` is `μ` times the action for `∫` and `R_∫` exactly when
`μ = λ` and `V(R') = λ V(R_∫)`; so with `R' = R_∫` and `(λ − 1) V ≠ 0` it is not a multiple. Over `ℤ`,
with `𝒟 = S = ∫ = id`, `R_∫ = 0` and `λ = 2`, for every `q`, the two actions are `1 + 2 ψ²` and
`1 + ψ²`, and the first is not a multiple of the second. -/
theorem action_scale_every_item :
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Module.Finite R A] [Module.Free R A]
      (q a b : R) (X Y Rint S : Module.End R A) (f : A →ₗ[R] R),
      (∀ ψ, total q a b X Y Rint S f ψ =
        q * LinearMap.trace R A Rint + LinearMap.trace R A (twoTerm a b X Y ^ 2)
          + f (S ψ * twoTerm a b X Y ψ)) ∧
      ∀ lam : R, (∃ ψ, f (S ψ * twoTerm a b X Y ψ) ∈ nonZeroDivisors R) →
        (∀ (Rint' : Module.End R A) (mu : R),
          (∀ ψ, total q a b X Y Rint' S (lam • f) ψ = mu * total q a b X Y Rint S f ψ) ↔
            mu = lam ∧ vacuum q a b X Y Rint' = lam * vacuum q a b X Y Rint) ∧
        ((lam - 1) * vacuum q a b X Y Rint ≠ 0 →
          ¬ ∃ mu : R, ∀ ψ,
            total q a b X Y Rint S (lam • f) ψ = mu * total q a b X Y Rint S f ψ)) ∧
    (∀ q ψ : ℤ,
      total q 1 0 LinearMap.id 0 0 LinearMap.id ((2 : ℤ) • LinearMap.id) ψ = 1 + 2 * ψ ^ 2 ∧
      total q 1 0 LinearMap.id 0 0 LinearMap.id LinearMap.id ψ = 1 + ψ ^ 2) ∧
    ¬ ∃ mu : ℤ, ∀ ψ : ℤ, 1 + 2 * ψ ^ 2 = mu * (1 + ψ ^ 2) := by
  refine ⟨fun q a b X Y Rint S f => ⟨fun ψ => total_eq q a b X Y Rint S f ψ, fun lam h =>
    ⟨fun Rint' mu => proportional_iff q a b X Y Rint Rint' S f lam h mu,
      fun hv => not_proportional q a b X Y Rint S f lam h hv⟩⟩, fun q ψ => ?_, ?_⟩
  · have h1 : (twoTerm (1 : ℤ) 0 (LinearMap.id : Module.End ℤ ℤ) 0) = 1 := by
      ext; simp [twoTerm]
    constructor <;> rw [total_eq, vacuum, h1] <;> simp <;> ring
  · rintro ⟨mu, h⟩
    have h0 := h 0
    have h1 := h 1
    omega

end QOU.CanonicalAction
