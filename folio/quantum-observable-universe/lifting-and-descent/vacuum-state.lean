import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.CategoryTheory.Monoidal.Category


/-!
# QOU.Torsion.vacuum_state — Existence and uniqueness of the vacuum state

Given a QOU (𝒞, A, ω), the Frobenius trace on the direct limit algebra
𝒜_∞ = lim End_𝒞(Aₙ) is the unique normalised R-linear functional compatible with
descent, when level 0 is spanned by the identity. Invariance under G_q alone
does not single it out.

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

    This is a hypothesis. It holds when End_𝒞(A₀) is spanned by the
    identity and the trace of the identity is `1` (`schur_of_spanned_by`), which the QOU axiom Hom(𝟙, Ad(A)) = 0 does not imply: for
    A₀ = 𝒪(SU(2)) it fails (`ex:vacuum-state-su2`). -/
-- Ref: [leitner2026] §3, Proposition: Vacuum state (hypothesis at level 0)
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

/-! ## Existence from units and counits (2026-12-11)

The existence half of `prop:vacuum-state`, under the hypothesis (H) the
statement now names: the ascent maps preserve units and the retractions
preserve counits, as they do for `A = 𝒪(G)` (`lem:descent`). Level `n` of the
direct system is `End_R(M n)`, the vacuum functional is `α ↦ ε_n (α η_n)`, and
(H) makes it descent compatible. -/

/-- A tower of `R`-modules `M n` with ascent `ℓ n`, retraction `r n`, units
`η n` and counits `ε n`, satisfying hypothesis (H). -/
structure UnitCounitTower (R : Type*) [CommRing R] where
  /-- The module at level `n`. -/
  M : ℕ → Type*
  addCommGroup : ∀ n, AddCommGroup (M n)
  module : ∀ n, Module R (M n)
  /-- Ascent `ℓ_{n+1} : M n → M (n+1)`. -/
  ℓ : ∀ n, M n →ₗ[R] M (n + 1)
  /-- Retraction `r_{n+1} : M (n+1) → M n`. -/
  r : ∀ n, M (n + 1) →ₗ[R] M n
  retraction : ∀ n x, r n (ℓ n x) = x
  /-- The unit `η_n ∈ M n`. -/
  η : ∀ n, M n
  /-- The counit `ε_n : M n → R`. -/
  ε : ∀ n, M n →ₗ[R] R
  /-- (H) ascent preserves units. -/
  unit_ascent : ∀ n, ℓ n (η n) = η (n + 1)
  /-- (H) retraction preserves counits. -/
  counit_retraction : ∀ n x, ε n (r n x) = ε (n + 1) x
  /-- The counit sends the unit to `1`. -/
  counit_unit : ε 0 (η 0) = 1

attribute [instance] UnitCounitTower.addCommGroup UnitCounitTower.module

namespace UnitCounitTower

variable (U : UnitCounitTower R)

/-- The endomorphism tower `End_R(M n)`, with ascent `α ↦ ℓ ∘ α ∘ r` and
descent `α ↦ r ∘ α ∘ ℓ`. -/
abbrev endTower : AlgebraTower R where
  levelMod n := Module.End R (U.M n)
  addCommGroup _ := inferInstance
  module _ := inferInstance
  ascent n :=
    { toFun := fun α => U.ℓ n ∘ₗ α ∘ₗ U.r n
      map_add' := fun _ _ => by ext; simp
      map_smul' := fun _ _ => by ext; simp }
  descent n :=
    { toFun := fun α => U.r n ∘ₗ α ∘ₗ U.ℓ n
      map_add' := fun _ _ => by ext; simp
      map_smul' := fun _ _ => by ext; simp }
  retraction n := by
    ext α x
    simp [U.retraction]

/-- The vacuum functional `φ_n(α) = ε_n (α η_n)`, a descent-compatible family. -/
def vacuum : FrobeniusTraceSystem (R := R) U.endTower where
  trace n :=
    { toFun := fun (α : Module.End R (U.M n)) => U.ε n (α (U.η n))
      map_add' := fun _ _ => by simp
      map_smul' := fun _ _ => by simp }
  compatible n α := by
    change U.ε n (U.r n ((α : Module.End R (U.M (n + 1))) (U.ℓ n (U.η n)))) =
      U.ε (n + 1) ((α : Module.End R (U.M (n + 1))) (U.η (n + 1)))
    rw [U.unit_ascent, U.counit_retraction]

/-- **`prop:vacuum-state`, existence and uniqueness.** Under (H), and with
`End_R(M 0)` spanned by the identity, the vacuum functional is normalised and
descent compatible, and every normalised descent-compatible family equals it. -/
theorem vacuum_state_exists_unique
    (hspan : ∀ x : Module.End R (U.M 0), ∃ c : R, x = c • LinearMap.id) :
    U.vacuum.trace 0 LinearMap.id = 1 ∧
      ∀ (ψ : ∀ n, U.endTower.levelMod n →ₗ[R] R),
        (∀ n x, ψ n ((U.endTower.descent n) x) = ψ (n + 1) x) →
        ψ 0 LinearMap.id = 1 → ∀ n x, ψ n x = U.vacuum.trace n x := by
  have h1 : U.vacuum.trace 0 LinearMap.id = 1 := by
    change U.ε 0 (U.η 0) = 1
    exact U.counit_unit
  exact ⟨h1, fun ψ hc hn => vacuum_functional_unique U.endTower U.vacuum
    LinearMap.id hspan h1 ψ hc hn⟩

end UnitCounitTower

end QOU.Torsion
