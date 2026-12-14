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
and state ψ : 𝟙 → A determines a categorical action S_q = tr(ℒ_q), unique
up to a scalar λ ∈ R×, with three terms: the curvature of ∫_A (read as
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

    The action is unique up to rescaling of the Frobenius form ∫_A. -/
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

/-- **Uniqueness up to scalar** (conditional conjecture, named not asserted).

    The canonical action is conjectured to be unique up to rescaling of
    the Frobenius form: replacing `∫_A` by `λ·∫_A` sends `S_q ↦ λ·S_q`,
    so two canonical actions on the same Frobenius–Hopf data differ only
    by a single scalar `λ ∈ R×`.  Concretely, the gravity/gauge/matter
    action-term morphisms of `ca₂` are obtained from those of `ca₁` by a
    common automorphism `s : 𝟙_C ≅ 𝟙_C` of the monoidal unit (the
    categorical avatar of multiplication by `λ`), applied uniformly to
    all three terms.

    This is an irreducibly categorical claim over the opaque
    `QOUCanonicalAction` data — there is no scalar action on the abstract
    hom-spaces `𝟙_C ⟶ 𝟙_C` without further (`Preadditive` / `Linear`)
    structure, so per the playbook fallback it is *named* as a `Prop`
    rather than given a vacuous proof.  An inhabitant (an instance of
    `QOUCanonicalActionUniqueUpToScalar`) is the open conjecture; its
    absence is the honest open state.

    Full proof would require showing the evaluation/coevaluation maps are
    determined up to unique isomorphism by the duality data.

    **Composition side, 2026-09-15 (`qou-h0ou`).**  `s` was applied by
    *pre*-composition (`s.hom ≫ ca₁.action.gravity`).  That stopped
    typechecking when `CategoricalAction.gravity` was retyped to the rank-2
    pairing space `fh.obj ⊗ fh.obj ⟶ 𝟙_ C`: `s.hom` ends at `𝟙_ C`, which is
    no longer where `gravity` begins.

    It is now applied by *post*-composition, uniformly to all three terms.
    That is the side this docstring's own account of the rescaling asks for:
    the claim is that replacing `∫_A` by `λ·∫_A` sends `S_q ↦ λ·S_q`, and the
    Frobenius form is the **last** map into the unit in each term, so
    rescaling it composes on the right.  The uniformity the paragraph above
    promises ("applied uniformly to all three terms") is preserved — for the
    two terms that are already endomorphisms of `𝟙_ C` the two sides agree in
    any case, since `End(𝟙_C)` is commutative in a monoidal category, though
    nothing here needs or asserts that. -/
-- Ref: [leitner2026] §2, Proposition: Canonical action
-- Ref: [kock2004] Kock, "Frobenius Algebras and 2D Topological Quantum Field Theories," CUP LMS Student Texts 59, 2004
def qou_canonical_action_unique_up_to_scalar
    {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C)
    (ca₁ ca₂ : QOUCanonicalAction C fh) : Prop :=
  -- The two actions' term-triples are related by a common unit
  -- automorphism `s` (the categorical scalar `λ`), applied on the side the
  -- Frobenius form sits on:
  --   ca₂.gravity = ca₁.gravity ≫ s.hom, etc.
  ∃ s : (𝟙_ C) ≅ (𝟙_ C),
    ca₂.action.gravity = ca₁.action.gravity ≫ s.hom ∧
    ca₂.action.gauge   = ca₁.action.gauge ≫ s.hom ∧
    ca₂.action.matter  = ca₁.action.matter ≫ s.hom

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

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/qou-canonical-action.ts
end QOU.CanonicalAction
