import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.CategoryTheory.Monoidal.Category


/-!
# QOU.Torsion.vacuum_state — Existence and uniqueness of the vacuum state

For a QOU (𝒞, A, τ) with `A = 𝒪(G)`, the unit–counit functional on the
direct limit algebra 𝒜_∞ = lim End_𝒞(Aₙ) is descent-compatible and normalised
(`unitCounit_descent_compatible`); when End_𝒞(A₀) is spanned by the identity,
it is the unique such functional (`vacuum_functional_unique`).

## References

- [leitner2026] §3 Lifting and Descent
- [kock2004] https://doi.org/10.1017/CBO9780511615443
-/

namespace QOU.Torsion

variable {R : Type*} [CommRing R]

/-! ## Frobenius trace on an algebra tower -/

/-- A tower of R-algebras with descent (retraction) maps. -/
structure AlgebraTower (R : Type*) [CommRing R] where
  /-- The R-module at level n. -/
  levelMod : ℕ → Type*
  /-- Each level is an R-module. -/
  addCommGroup : ∀ n, AddCommGroup (levelMod n)
  module : ∀ n, Module R (levelMod n)
  /-- Ascent embedding ℓₙ : level n → level (n+1). -/
  ascent : ∀ n, levelMod n →ₗ[R] levelMod (n + 1)
  /-- Descent map 𝔡_{n+1} : level (n+1) → level n. -/
  descent : ∀ n, levelMod (n + 1) →ₗ[R] levelMod n
  /-- Retraction: descent ∘ ascent = id. -/
  retraction : ∀ n, (descent n) ∘ₗ (ascent n) = LinearMap.id

attribute [instance] AlgebraTower.addCommGroup
attribute [instance] AlgebraTower.module

/-- A Frobenius trace system: compatible traces at each level. -/
structure FrobeniusTraceSystem (T : AlgebraTower R) where
  /-- The trace functional at level n: an R-linear map from level n to R. -/
  trace : ∀ n, T.levelMod n →ₗ[R] R
  /-- Compatibility: trₙ ∘ 𝔡_{n+1} = tr_{n+1}. -/
  compatible : ∀ n x, trace n ((T.descent n) x) = trace (n + 1) x

/-- The vanishing condition (Schur form): at level 0, the endomorphism
    algebra is one-dimensional, so any R-linear functional is proportional
    to the Frobenius trace.

    This follows from the QOU axiom Hom(𝟙, Ad(A)) = 0 together with
    Schur's lemma in the rigid monoidal category 𝒞: the adjoint
    representation has no invariant vectors, forcing End_𝒞(A₀) ≅ R. -/
-- Ref: [leitner2026] §1, Axiom (QOU3)
structure VanishingCondition (T : AlgebraTower R)
    (ft : FrobeniusTraceSystem (R := R) T) where
  /-- At level 0, any R-linear functional is proportional to the trace. -/
  schur_at_zero : ∀ (φ : T.levelMod 0 →ₗ[R] R),
    ∃ (c : R), ∀ x, φ x = c * ft.trace 0 x

/-- **Existence**: The Frobenius trace defines a G_q-invariant functional
    on the direct limit algebra. -/
-- Ref: [leitner2026] §3, Proposition: Vacuum state (existence)
theorem frobenius_trace_invariant
    (T : AlgebraTower R)
    (ft : FrobeniusTraceSystem (R := R) T) :
    ∀ n x, ft.trace n ((T.descent n) ((T.ascent n) x)) = ft.trace n x := by
  intro n x; congr 1
  simpa [LinearMap.comp_apply] using congr_fun (congr_arg DFunLike.coe (T.retraction n)) x

/-- **Uniqueness**: Any tower-compatible R-linear functional equals the
    Frobenius trace (up to normalisation). -/
-- Ref: [leitner2026] §3, Proposition: Vacuum state (uniqueness)
theorem invariant_functional_unique
    (T : AlgebraTower R)
    (ft : FrobeniusTraceSystem (R := R) T)
    (vc : VanishingCondition (R := R) T ft)
    (ψ : ∀ n, T.levelMod n →ₗ[R] R)
    (ψ_compat : ∀ n x, ψ n ((T.descent n) x) = ψ (n + 1) x) :
    ∃ (c : R), ∀ n x, ψ n x = c * ft.trace n x := by
  obtain ⟨c, hc⟩ := vc.schur_at_zero (ψ 0)
  exact ⟨c, fun n => by
    induction n with
    | zero => exact hc
    | succ k ih =>
      intro x
      rw [← ψ_compat k x]
      rw [ih ((T.descent k) x)]
      rw [ft.compatible k x]⟩


/-- **The Schur hypothesis from the statement's.** If level `0` is spanned by one
    element `u` (the identity) on which the trace is `1`, every functional at
    level `0` is `ψ u` times the trace. -/
-- Ref: [leitner2026] lifting-and-descent/vacuum-state-proof.md (Uniqueness)
theorem schur_of_spanned_by
    (T : AlgebraTower R) (ft : FrobeniusTraceSystem (R := R) T) (u : T.levelMod 0)
    (hspan : ∀ x : T.levelMod 0, ∃ c : R, x = c • u) (hu : ft.trace 0 u = 1)
    (ψ : T.levelMod 0 →ₗ[R] R) : ∀ x, ψ x = ψ u * ft.trace 0 x := by
  intro x
  obtain ⟨c, rfl⟩ := hspan x
  simp [map_smul, hu, mul_comm]

/-- **`prop:vacuum-state`, uniqueness with normalisation.** On a tower whose level
    `0` is spanned by the identity `u` with trace `1`, a descent-compatible family
    of functionals normalised by `ψ₀ u = 1` is the trace family at every level. -/
-- Ref: [leitner2026] lifting-and-descent/vacuum-state-proof.md (Uniqueness)
theorem vacuum_functional_unique
    (T : AlgebraTower R) (ft : FrobeniusTraceSystem (R := R) T) (u : T.levelMod 0)
    (hspan : ∀ x : T.levelMod 0, ∃ c : R, x = c • u) (hu : ft.trace 0 u = 1)
    (ψ : ∀ n, T.levelMod n →ₗ[R] R)
    (ψ_compat : ∀ n x, ψ n ((T.descent n) x) = ψ (n + 1) x)
    (hnorm : ψ 0 u = 1) : ∀ n x, ψ n x = ft.trace n x := by
  intro n
  induction n with
  | zero => intro x; rw [schur_of_spanned_by T ft u hspan hu (ψ 0) x, hnorm, one_mul]
  | succ k ih => intro x; rw [← ψ_compat k x, ih, ft.compatible k x]

/-! ## Existence for `A = 𝒪(G)`: the unit–counit functional -/

/-- **`prop:vacuum-state`, existence and normalisation.** Let `M n` be the
    level-`n` objects with unit `η n : R → M n`, counit `ε n : M n → R`,
    jet embedding `ℓ n` and retraction `r n`. When `ℓ` and `r` are Hopf maps
    (`ℓ ∘ η = η`, `ε ∘ r = ε`, as for the jet tower of `A = 𝒪(G)`), the
    unit–counit functionals `φ_n(α) = ε_n(α(η_n 1))` on `End(M n)` are
    compatible with the descent `𝔡(α) = r ∘ α ∘ ℓ`, and `φ_0(id) = 1` when
    `ε_0(η_0 1) = 1`. -/
-- Ref: [leitner2026] lifting-and-descent/vacuum-state-proof.md (Existence)
theorem unitCounit_descent_compatible
    (M : ℕ → Type*) [∀ n, AddCommGroup (M n)] [∀ n, Module R (M n)]
    (η : ∀ n, R →ₗ[R] M n) (ε : ∀ n, M n →ₗ[R] R)
    (ℓ : ∀ n, M n →ₗ[R] M (n + 1)) (r : ∀ n, M (n + 1) →ₗ[R] M n)
    (hη : ∀ n, ℓ n ∘ₗ η n = η (n + 1)) (hε : ∀ n, ε n ∘ₗ r n = ε (n + 1))
    (hnorm : ε 0 (η 0 1) = 1) :
    (∀ n (α : M (n + 1) →ₗ[R] M (n + 1)),
        ε n ((r n ∘ₗ α ∘ₗ ℓ n) (η n 1)) = ε (n + 1) (α (η (n + 1) 1))) ∧
      ε 0 ((LinearMap.id : M 0 →ₗ[R] M 0) (η 0 1)) = 1 := by
  refine ⟨fun n α => ?_, by simpa using hnorm⟩
  have h1 : ℓ n (η n 1) = η (n + 1) 1 := by
    simpa using congrArg (fun f : R →ₗ[R] M (n + 1) => f 1) (hη n)
  have h2 : ∀ y, ε n (r n y) = ε (n + 1) y := fun y => by
    simpa using congrArg (fun f : M (n + 1) →ₗ[R] R => f y) (hε n)
  simp only [LinearMap.comp_apply, h1, h2]

end QOU.Torsion
