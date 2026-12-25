import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Analysis.Normed.Ring.Basic

/-!
# QOU.Torsion.mass_upper_bound_localised — the proved half of the topological mass decomposition

Content block `prop:topological-mass-upper-bound`. It is the proved half of
`conj:topological-mass`.

The trace of a cycle splits additively through the descent idempotent, and the
transient part splits further over the blow-up centres. The trace is linear, and
the kernels at distinct centres form a direct sum. So the total trace value is
`t = d + Σ_i τ_i`. The mass is the norm of the trace value, and the triangle
inequality then gives

  `‖t‖ ≤ ‖d‖ + Σ_i ‖τ_i‖`.

Equality is the content of `conj:topological-mass`, and it is open. It is not
forced by an orthogonal splitting. Orthogonality gives additivity of squared
norms, `‖a + b‖² = ‖a‖² + ‖b‖²`, not of norms.

**Base ring (§7c).** Only the norm and addition are used, so the statement is
over an arbitrary seminormed additive commutative group `M`. No `ℝ`-valued
trace and no ordering are assumed.

**When equality holds (2026-11-20).** The equality of `conj:topological-mass`
is equivalent to the pieces lying on a common ray:
`QOU.Torsion.TopologicalMassEquality.mass_decomposition_eq_iff` (PR #8581). The
scope-(a) counterexample is `QOU.LiftingDescent.norm_additivity_not_forced`.

`transient_trace_eq_zero_of_global_compat`, below, adds a dichotomy. If the
trace is compatible with descent on the whole algebra, every transient trace is
zero, so the equality holds trivially with no transient contribution. A nonzero
transient term therefore needs compatibility on the descended subalgebra only.

-- Ref: [leitner2026] §3 Lifting and Descent, topological decomposition of mass
-/

namespace QOU.Torsion

variable {M : Type*} [SeminormedAddCommGroup M]

/-- **Localised mass upper bound.** If a trace value splits as a descended part
plus transient parts indexed by a finite set of blow-up centres, its norm is at
most the norm of the descended part plus the sum of the transient norms. -/
theorem mass_upper_bound_localised {ι : Type*} (s : Finset ι)
    (total descended : M) (transient : ι → M)
    (hsplit : total = descended + ∑ i ∈ s, transient i) :
    ‖total‖ ≤ ‖descended‖ + ∑ i ∈ s, ‖transient i‖ := by
  rw [hsplit]
  calc ‖descended + ∑ i ∈ s, transient i‖
      ≤ ‖descended‖ + ‖∑ i ∈ s, transient i‖ := norm_add_le _ _
    _ ≤ ‖descended‖ + ∑ i ∈ s, ‖transient i‖ := by
        gcongr
        exact norm_sum_le _ _

section Transcribed

/-! ### The bound with its hypotheses stated (2026-12-11)

The mass `𝔪(ϱ)` lies in the ground ring `R`, which carries no order and no
norm, so `𝔪(ϱ) ≤ …` has no meaning in `R` itself. The proposition is read after
an archimedean transcription: a ring homomorphism `φ : R →+* K` into a
seminormed ring `K` (for example evaluation of `ℚ(q)` at a point followed by an
embedding into a normed field). `TopologicalMassBoundData` bundles the three
hypotheses of `prop:topological-mass-upper-bound`:

* (N) the transcription `φ`;
* (T) the mass is the trace value of its integrand, `mass = tr α`;
* (K) the transient component splits over the blow-up centres,
  `α - τ̂ α = ∑ i ∈ centres, x i`.

The split of the trace value is then proved, by linearity of `tr`, not assumed,
and the bound follows from `mass_upper_bound_localised`. -/

/-- The hypotheses of `prop:topological-mass-upper-bound`. `E` stands for
`End(A_{n+1})` as an `R`-module, `tr` for the categorical trace, `descent` for
the descent projection `τ̂_n`, `α` for the mass integrand and `x i` for the
component of the transient part localised at the `i`-th blow-up centre. -/
structure TopologicalMassBoundData (R E K ι : Type*) [CommRing R] [AddCommGroup E]
    [Module R E] [SeminormedRing K] where
  /-- (N) the archimedean transcription of the ground ring. -/
  transcription : R →+* K
  /-- The categorical trace on `End(A_{n+1})`. -/
  tr : E →ₗ[R] R
  /-- The descent projection `τ̂_n`. -/
  descent : E →ₗ[R] E
  /-- The mass integrand `α`. -/
  α : E
  /-- The mass `𝔪(ϱ)`, an element of the ground ring. -/
  mass : R
  /-- The blow-up centres. -/
  centres : Finset ι
  /-- The transient component localised at each centre. -/
  x : ι → E
  /-- (T) the mass is the trace value of its integrand. -/
  mass_eq_trace : mass = tr α
  /-- (K) the transient component is the sum of its localised components. -/
  transient_split : α - descent α = ∑ i ∈ centres, x i

namespace TopologicalMassBoundData

variable {R E K ι : Type*} [CommRing R] [AddCommGroup E] [Module R E] [SeminormedRing K]

/-- The descended trace value `tr_desc(ϱ) = tr(τ̂_n α)`. -/
def trDesc (D : TopologicalMassBoundData R E K ι) : R := D.tr (D.descent D.α)

/-- The transient trace value at the `i`-th centre, `tr_trans(ϱ, p_i) = tr(x_i)`. -/
def trTrans (D : TopologicalMassBoundData R E K ι) (i : ι) : R := D.tr (D.x i)

/-- The trace split, in the ground ring: `𝔪(ϱ) = tr_desc(ϱ) + ∑ᵢ tr_trans(ϱ, p_i)`.
It is an identity in `R`, before any norm. -/
theorem mass_split (D : TopologicalMassBoundData R E K ι) :
    D.mass = D.trDesc + ∑ i ∈ D.centres, D.trTrans i := by
  have h : D.α = D.descent D.α + ∑ i ∈ D.centres, D.x i := by
    rw [← D.transient_split, add_sub_cancel]
  rw [D.mass_eq_trace, trDesc, h, map_add, map_sum]
  simp only [trTrans]
  congr 1
  rw [← h]

/-- **`prop:topological-mass-upper-bound`.** After the transcription `φ`,
`‖φ 𝔪(ϱ)‖ ≤ ‖φ tr_desc(ϱ)‖ + ∑ᵢ ‖φ tr_trans(ϱ, p_i)‖`. -/
theorem mass_le (D : TopologicalMassBoundData R E K ι) :
    ‖D.transcription D.mass‖ ≤
      ‖D.transcription D.trDesc‖ +
        ∑ i ∈ D.centres, ‖D.transcription (D.trTrans i)‖ := by
  apply mass_upper_bound_localised D.centres
  rw [D.mass_split, map_add, map_sum]

end TopologicalMassBoundData

end Transcribed

section GlobalCompatibility

/-- **A globally trace-compatible descent kills every transient trace.**

Let `ℓ : N → M` be the ascent embedding and `𝔡 : M → N` the descent map, with
`𝔡 ∘ ℓ = id`. Suppose the traces are compatible on ALL of `M`:
`trN (𝔡 x) = trM x`. This is the form of the hypothesis that
`QOU.Torsion.descended_trace_is_base_level` assumes. Then the transient part
`x - ℓ (𝔡 x)` of every `x` has trace zero.

So under that global form, the equality of `conj:topological-mass` holds
trivially: every transient term is zero, and no quantum-dilogarithm contribution
can come from the trace of the transient component. A nonzero transient trace
needs compatibility on the descended subalgebra only, which is the form the
narrative proof of `lem:topological-mass-cat-descended` actually uses. -/
theorem transient_trace_eq_zero_of_global_compat {R : Type*} [CommRing R]
    {N M : Type*} [AddCommGroup N] [Module R N] [AddCommGroup M] [Module R M]
    (ℓ : N →ₗ[R] M) (𝔡 : M →ₗ[R] N) (retraction : ∀ y, 𝔡 (ℓ y) = y)
    (trN : N →ₗ[R] R) (trM : M →ₗ[R] R)
    (compat : ∀ x, trN (𝔡 x) = trM x) (x : M) :
    trM (x - ℓ (𝔡 x)) = 0 := by
  rw [map_sub, ← compat (ℓ (𝔡 x)), retraction, compat, sub_self]

end GlobalCompatibility

end QOU.Torsion
