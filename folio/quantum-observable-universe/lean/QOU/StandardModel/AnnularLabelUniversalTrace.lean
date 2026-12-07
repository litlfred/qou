import Mathlib.Tactic
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Span.Basic

/-!
# The annular label is the universal trace: every trace on the word algebra factors through it

Named choice N31 (a particle's label is its annular particle label, the class of its closure in
the HOMFLY skein of the annulus), milestone `qou-nt00`.
Audit: `docs/audits/2026-12-07-n-table-colour-flavour.md`.

## Literature

The degree-`n` part of the HOMFLY skein of the annulus is the cocentre `H_n / [H_n, H_n]` of the
Hecke algebra: closing a braid in the solid torus identifies `ab` with `ba` and nothing else, and
the cocentre has a basis indexed by partitions of `n` (Turaev, Zap. LOMI 167 (1988); Hoste–Kidwell,
Trans. AMS 321 (1990); Aiston–Morton 1998 `aiston-morton-1997`; Morton–Manchon 2007
`morton-manchon-2007-homfly-annulus`). That identification is cited, not formalised here.

## What is proved

For any algebra `A` over a commutative ring `R` (the Hecke algebra `H_n` is one):

* `cocentre A := A ⧸ span {ab - ba}` and `label : A →ₗ[R] cocentre A`;
* `label_mul_comm`: `label (a b) = label (b a)`, so the label is conjugation-invariant;
* `trace_factors`: every linear map `f : A → M` with `f (a b) = f (b a)` (every trace: the Markov
  trace, hence the mass; each sector trace; each colour-channel coordinate) factors **uniquely**
  through `label`.

So the label is the universal trace of the word: anything any trace can see, the label sees, and
the label sees nothing a trace could not. Reading "the particle's label" as the annular class is
therefore the canonical choice of label among trace-type invariants, not a further datum; it
introduces no number and changes no mass. What it does not decide is that particles are
identified by trace-type invariants of their chosen word (with its strand count) at all, which
rests on the fixed corpus words (N5, N26).
-/

set_option autoImplicit false

namespace QOU.StandardModel.AnnularLabelUniversalTrace

variable (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A]

/-- The span of the commutators `ab - ba`. -/
def commutators : Submodule R A := Submodule.span R {x | ∃ a b : A, x = a * b - b * a}

/-- The cocentre `A / [A, A]` (for `A = H_n`: the degree-`n` annular skein, cited). -/
abbrev cocentre := A ⧸ commutators R A

/-- The label of a word: its class in the cocentre. -/
def label : A →ₗ[R] cocentre R A := (commutators R A).mkQ

variable {R A}

theorem label_mul_comm (a b : A) : label R A (a * b) = label R A (b * a) := by
  unfold label
  rw [← sub_eq_zero, ← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  exact Submodule.subset_span ⟨a, b, rfl⟩

/-- A trace kills the commutator span. -/
theorem commutators_le_ker {M : Type*} [AddCommGroup M] [Module R M] (f : A →ₗ[R] M)
    (hf : ∀ a b, f (a * b) = f (b * a)) : commutators R A ≤ LinearMap.ker f := by
  unfold commutators
  rw [Submodule.span_le]
  rintro x ⟨a, b, rfl⟩
  simp [LinearMap.mem_ker, map_sub, hf a b]

/-- **Universal property.** Every trace factors uniquely through the label. -/
theorem trace_factors {M : Type*} [AddCommGroup M] [Module R M] (f : A →ₗ[R] M)
    (hf : ∀ a b, f (a * b) = f (b * a)) :
    ∃! g : cocentre R A →ₗ[R] M, g.comp (label R A) = f := by
  refine ⟨(commutators R A).liftQ f (commutators_le_ker f hf), ?_, ?_⟩
  · ext x; rfl
  · intro g hg
    apply Submodule.linearMap_qext
    ext x
    simp only [LinearMap.comp_apply, Submodule.mkQ_apply, Submodule.liftQ_apply]
    exact congrArg (fun h : A →ₗ[R] M => h x) hg

/-- Two words with the same label are not separated by any trace. -/
theorem trace_eq_of_label_eq {M : Type*} [AddCommGroup M] [Module R M] (f : A →ₗ[R] M)
    (hf : ∀ a b, f (a * b) = f (b * a)) (x y : A) (hxy : label R A x = label R A y) :
    f x = f y := by
  obtain ⟨g, hg, -⟩ := trace_factors f hf
  rw [← hg, LinearMap.comp_apply, LinearMap.comp_apply, hxy]

end QOU.StandardModel.AnnularLabelUniversalTrace
