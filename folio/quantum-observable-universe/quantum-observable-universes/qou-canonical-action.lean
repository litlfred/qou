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
end QOU.CanonicalAction
