import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Algebra.Module.Submodule.Map
import QOU.BraidsAndKnots.ConfinementLevel

/-!
# Graded Markov trace from the GS filtration

The graded Markov trace at level `ℓ` is the induced trace on the
quotient `J^ℓ / J^{ℓ+1}` of the Gröbner–Shirshov filtration, and is
purely algebraic over a generic commutative ring (no Archimedean
function theory).

## Disposition (derived, sorry-free)

The proposition `prop:graded-markov-trace-from-gs-filtration` asserts
that for each level `ℓ` there is a **uniquely determined** linear trace

  tr_{M,ℓ} : J^ℓ / J^{ℓ+1} → R

characterised by quotient compatibility (`tr_{M,ℓ} ∘ π_ℓ = tr_M|_{J^ℓ}`),
*well-defined because `tr_M` is filtration-respecting*.

This is exactly the universal property of the quotient: given the
filtration data and the filtration-respecting hypothesis (`tr_M`
vanishes on `J^{ℓ+1}`) as the legitimate inputs, the induced trace
exists (`Submodule.liftQ`) and is unique (a linear map out of a
quotient is determined by its values on representatives).  We therefore
**derive** the existence-and-uniqueness statement sorry-free from those
inputs (`gradedTrace_exists_unique`), rather than projecting it from a
class field.

This replaces the previous self-assuming
`class GradedMarkovTraceFromGSFiltration` whose field
`descends_from_markov : gradedTrace 0 = markovValue` *was* the
conclusion, projected by `theorem … := s.descends_from_markov`
(forbidden by AGENTS.md §1a / §3b-cond rule 5).  The carried data here
(`filtration`, `trace`, `filtration_respecting`) are genuine *inputs*;
the descent map and its uniqueness are *produced*, not assumed.

The construction is purely algebraic over `[CommRing R]` (AGENTS.md §7c)
— no analytic continuation, complex evaluation, or roots of unity.  The
upstream fact that `tr_M` *is* filtration-respecting for the GS
filtration (Cartan–Eilenberg + Jones' Markov-trace existence) is the
hypothesis `filtration_respecting`, supplied by the GS-filtration
theorem `prop:gb-spectral-sequence`.

## References

- [leitner2026] `prop:graded-markov-trace-from-gs-filtration`
- [geckpfeiffer2000] Gröbner–Shirshov filtration on `H_n(q)` (two-sided).
- [jones1987] https://doi.org/10.2307/1971403 — Markov-trace existence.
-/

namespace QOU.BraidKnot

universe u

open Submodule

/-- **GS-filtration data for the graded Markov trace.**

    Bundles the genuine *inputs* of `prop:graded-markov-trace-from-gs-filtration`:

    * `M` — the ambient `R`-module (the Hecke algebra `H_n(R, q)`),
    * `filtration ℓ = J^ℓ` — the descending two-sided GS-filtration,
    * `filtration_mono` — `J^{ℓ+1} ⊆ J^ℓ`,
    * `trace = tr_M` — the Markov trace as an `R`-linear functional,
    * `filtration_respecting` — `tr_M` vanishes on `J^{ℓ+1}` (the
      filtration-respecting property the descent needs).

    No field encodes the descent conclusion: the induced trace and its
    uniqueness are *derived* by `gradedTrace_exists_unique` below. -/
structure GradedMarkovTraceFromGSFiltration (R : Type u) [CommRing R] where
  /-- The ambient `R`-module (the Hecke algebra). -/
  M : Type u
  [addCommGroup : AddCommGroup M]
  [module : Module R M]
  /-- The descending GS-filtration `J^ℓ`. -/
  filtration : ℕ → Submodule R M
  /-- `J^{ℓ+1} ⊆ J^ℓ`. -/
  filtration_mono : ∀ ℓ, filtration (ℓ + 1) ≤ filtration ℓ
  /-- The Markov trace `tr_M : H_n(R, q) → R` as a linear functional. -/
  trace : M →ₗ[R] R
  /-- **Filtration-respecting** (the legitimate input, not the
      conclusion): `tr_M` vanishes on `J^{ℓ+1}`. -/
  filtration_respecting : ∀ ℓ, ∀ x ∈ filtration (ℓ + 1), trace x = 0

attribute [instance] GradedMarkovTraceFromGSFiltration.addCommGroup
attribute [instance] GradedMarkovTraceFromGSFiltration.module

namespace GradedMarkovTraceFromGSFiltration

variable {R : Type u} [CommRing R] (s : GradedMarkovTraceFromGSFiltration R)

/-- The submodule `J^{ℓ+1}` viewed inside `J^ℓ` (the kernel along which
    `tr_M|_{J^ℓ}` descends to `J^ℓ / J^{ℓ+1}`). -/
def gradedKer (ℓ : ℕ) : Submodule R (s.filtration ℓ) :=
  (s.filtration (ℓ + 1)).comap (s.filtration ℓ).subtype

/-- **Graded Markov trace from the GS filtration (derived).**

    For each level `ℓ` there is a **unique** `R`-linear trace

      tr_{M,ℓ} : (J^ℓ / J^{ℓ+1}) → R

    such that `tr_{M,ℓ} ∘ π_ℓ = tr_M|_{J^ℓ}` on representatives — i.e.
    `tr_{M,ℓ}(π_ℓ x) = tr_M x` for every `x ∈ J^ℓ`.

    **Existence** is `Submodule.liftQ` of `tr_M|_{J^ℓ}` along the
    filtration-respecting vanishing (`s.filtration_respecting`).
    **Uniqueness** is the universal property of the quotient: a linear
    map out of `J^ℓ / J^{ℓ+1}` is determined by its values on
    representatives.  Both are produced here, not assumed — no `sorry`,
    no axiom, no projected field. -/
-- Ref: [leitner2026] `prop:graded-markov-trace-from-gs-filtration`
theorem gradedTrace_exists_unique (ℓ : ℕ) :
    ∃! g : ((s.filtration ℓ) ⧸ s.gradedKer ℓ) →ₗ[R] R,
        ∀ x : s.filtration ℓ,
          g (Submodule.Quotient.mk x) = s.trace (x : s.M) := by
  refine ⟨(s.gradedKer ℓ).liftQ (s.trace.comp (s.filtration ℓ).subtype) ?_,
          ?_, ?_⟩
  · -- `gradedKer ℓ ≤ ker (tr_M ∘ subtype)` from filtration-respecting.
    intro x hx
    simp only [gradedKer, Submodule.mem_comap] at hx
    exact s.filtration_respecting ℓ _ hx
  · intro x; rfl
  · intro g hg
    ext x
    exact hg x

end GradedMarkovTraceFromGSFiltration


/-! ### Both directions, and the non-degenerate case

The structure above carries the vanishing of `tr_M` on `J^{ℓ+1}` as an input. The two theorems
below take a single pair `J' ≤ J` of submodules of an `R`-algebra `A` and prove the full
statement: the trace descends to `J / J'` exactly when it vanishes on `J'`; the descended map is
unique; and when `J'` is a right ideal and the trace form `(x, y) ↦ tr(x y)` is non-degenerate,
vanishing on `J'` happens only for `J' = 0`. -/

section Descent

variable {R : Type u} [CommRing R] {A : Type u} [Ring A] [Algebra R A]

/-- `J'` viewed inside `J`. -/
def innerKer (J J' : Submodule R A) : Submodule R J := J'.comap J.subtype

/-- **Descent criterion.** For `J' ≤ J` and a linear `tr : A → R`, a linear map
    `g : J / J' → R` with `g ∘ π = tr|_J` exists if and only if `tr` vanishes on `J'`. -/
theorem trace_descends_iff (J J' : Submodule R A) (hJ : J' ≤ J) (tr : A →ₗ[R] R) :
    (∃ g : (J ⧸ innerKer J J') →ₗ[R] R,
        ∀ x : J, g (Submodule.Quotient.mk x) = tr (x : A)) ↔
      ∀ x ∈ J', tr x = 0 := by
  constructor
  · rintro ⟨g, hg⟩ x hx
    have hmem : (⟨x, hJ hx⟩ : J) ∈ innerKer J J' := by
      simpa [innerKer, Submodule.mem_comap] using hx
    have h0 : (Submodule.Quotient.mk (⟨x, hJ hx⟩ : J) : J ⧸ innerKer J J') = 0 :=
      (Submodule.Quotient.mk_eq_zero _).mpr hmem
    have := hg ⟨x, hJ hx⟩
    rw [h0, map_zero] at this
    exact this.symm
  · intro hvan
    refine ⟨(innerKer J J').liftQ (tr.comp J.subtype) ?_, fun x => rfl⟩
    intro x hx
    simp only [innerKer, Submodule.mem_comap] at hx
    exact hvan _ hx

/-- **Non-degenerate case.** If `J'` is closed under right multiplication and the trace form is
    non-degenerate, then `tr` vanishes on `J'` if and only if `J' = 0`. -/
theorem trace_vanishes_iff_eq_bot (J' : Submodule R A) (tr : A →ₗ[R] R)
    (hright : ∀ x ∈ J', ∀ y : A, x * y ∈ J')
    (hnd : ∀ x : A, (∀ y : A, tr (x * y) = 0) → x = 0) :
    (∀ x ∈ J', tr x = 0) ↔ J' = ⊥ := by
  constructor
  · intro hvan
    rw [eq_bot_iff]
    intro x hx
    rw [Submodule.mem_bot]
    exact hnd x fun y => hvan _ (hright x hx y)
  · rintro rfl x hx
    rw [Submodule.mem_bot] at hx
    rw [hx, map_zero]

/-- **The descended map is a trace.** If `tr` is a trace (`tr(xy) = tr(yx)`) and `J` is a
    two-sided ideal, a descended `g` satisfies `g(π(xy)) = g(π(yx))` for `x ∈ J`, `y ∈ A`. -/
theorem descended_is_trace (J J' : Submodule R A) (tr : A →ₗ[R] R)
    (htr : ∀ x y : A, tr (x * y) = tr (y * x))
    (hJ2 : ∀ x ∈ J, ∀ y : A, x * y ∈ J ∧ y * x ∈ J)
    (g : (J ⧸ innerKer J J') →ₗ[R] R)
    (hg : ∀ x : J, g (Submodule.Quotient.mk x) = tr (x : A)) (x : J) (y : A) :
    g (Submodule.Quotient.mk (⟨(x : A) * y, (hJ2 x x.2 y).1⟩ : J))
      = g (Submodule.Quotient.mk (⟨y * (x : A), (hJ2 x x.2 y).2⟩ : J)) := by
  rw [hg, hg]
  exact htr _ _

/-- **`prop:graded-markov-trace-from-gs-filtration`, bundled.** For `J' ≤ J` (in the paper
    `J' = J^{ℓ+1} ≤ J^ℓ = J`), a descended map `g : J / J' → R` with `g ∘ π = tr|_J` exists iff
    `tr` vanishes on `J'`; any two such maps are equal; when `tr` is a trace and `J` a two-sided
    ideal, the descended map is again a trace; and when `J'` is a right ideal and the trace form
    is non-degenerate, the condition holds iff `J' = 0`. -/
theorem graded_trace_descent (J J' : Submodule R A) (hJ : J' ≤ J) (tr : A →ₗ[R] R) :
    ((∃ g : (J ⧸ innerKer J J') →ₗ[R] R,
        ∀ x : J, g (Submodule.Quotient.mk x) = tr (x : A)) ↔ ∀ x ∈ J', tr x = 0) ∧
    (∀ g g' : (J ⧸ innerKer J J') →ₗ[R] R,
        (∀ x : J, g (Submodule.Quotient.mk x) = tr (x : A)) →
        (∀ x : J, g' (Submodule.Quotient.mk x) = tr (x : A)) → g = g') ∧
    ((∀ x y : A, tr (x * y) = tr (y * x)) → ∀
        (hJ2 : ∀ x ∈ J, ∀ y : A, x * y ∈ J ∧ y * x ∈ J)
        (g : (J ⧸ innerKer J J') →ₗ[R] R),
        (∀ x : J, g (Submodule.Quotient.mk x) = tr (x : A)) →
        ∀ (x : J) (y : A),
          g (Submodule.Quotient.mk (⟨(x : A) * y, (hJ2 x x.2 y).1⟩ : J))
            = g (Submodule.Quotient.mk (⟨y * (x : A), (hJ2 x x.2 y).2⟩ : J))) ∧
    ((∀ x ∈ J', ∀ y : A, x * y ∈ J') →
      (∀ x : A, (∀ y : A, tr (x * y) = 0) → x = 0) →
      ((∀ x ∈ J', tr x = 0) ↔ J' = ⊥)) := by
  refine ⟨trace_descends_iff J J' hJ tr, ?_,
    fun htr hJ2 g hg => descended_is_trace J J' tr htr hJ2 g hg,
    fun hr hnd => trace_vanishes_iff_eq_bot J' tr hr hnd⟩
  intro g g' hg hg'
  apply Submodule.linearMap_qext
  ext x
  simp [hg x, hg' x]

end Descent

end QOU.BraidKnot
