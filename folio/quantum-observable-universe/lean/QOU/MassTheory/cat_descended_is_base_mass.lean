import Mathlib.Tactic
import Mathlib.LinearAlgebra.Trace

/-!
# QOU.TopologicalMass.cat_descended_is_base_mass — the trace identity of the descended term

**Lemma** ([`lem:topological-mass-cat-descended`](../../../quantum-observable-universe/mass-endomorphism/topological-mass-cat-descended.md)).

What this module proves is the trace identity of the lemma, over a generic
commutative ring `R` (§7c), with the operators as linear maps of finite free
`R`-modules (see the section "The trace identity of the proof" below):

* `CatDescended.cat_descended_trace_eq` — if `rₙ ∘ ℓₙ = id`, then
  `tr(τ̂ₙ(α)) = trₙ(𝔡_{n+1}(α))`, by cyclicity of the trace;
* `CatDescended.cat_descended_trace_eq_of_descent` — the lemma's `lean.ref`:
  under the stated hypothesis (D) `𝔡_{n+1}(α) = α₀`, `tr(τ̂ₙ(α)) = trₙ(α₀)`.

## What is not proved here

The reading `‖tr(τ̂ₙ(α))‖ = 𝔪(ϱ₀)` ("the descended term is the base-level
mass") is **not** a result of this module. It is the remark
[`rem:topological-mass-cat-descended-mass-reading`](../../../quantum-observable-universe/mass-endomorphism/topological-mass-cat-descended-mass-reading.md),
tracked by bean `qou-y6b1`: it needs hypothesis (D) to be derived and a
comparison of `𝔪(ϱ₀) = ∫_A ∘ Ψ ∘ ϱ₀ ∈ R` (no trace, no norm) with a norm of
a trace, which `R` does not carry.
-/

namespace QOU.TopologicalMass

/-! ## The trace identity of the proof, over a generic commutative ring

The theorems below state what the narrative proof actually proves,
with the operators as linear maps of finite free modules over a generic
commutative ring `R` (§7c):

* `cat_descended_trace_eq` — the trace identity `tr(τ̂ₙ(α)) = trₙ(𝔡_{n+1}(α))`,
  where `𝔡_{n+1}(α) = rₙ ∘ α ∘ ℓₙ`, `τ̂ₙ(α) = ℓₙ ∘ 𝔡_{n+1}(α) ∘ rₙ` and
  `rₙ ∘ ℓₙ = id`.  Proved by cyclicity of the trace.
* `cat_descended_trace_eq_of_descent` — *if* the descended integrand is the
  base-level endomorphism `α₀` (the identification the narrative leaves
  unproved), then `tr(τ̂ₙ(α)) = trₙ(α₀)`.  The identification is an explicit
  hypothesis `hdesc`; it is not derived here.

Neither theorem identifies `trₙ(α₀)` with the mass `𝔪(ϱ₀)` of `def:mass-identity`,
which is `∫_A ∘ Ψ ∘ ϱ₀ ∈ R` with no trace and no norm. -/

namespace CatDescended

open LinearMap

variable {R An An1 : Type*} [CommRing R]
  [AddCommGroup An] [Module R An] [Module.Free R An] [Module.Finite R An]
  [AddCommGroup An1] [Module R An1] [Module.Free R An1] [Module.Finite R An1]

/-- The descent `𝔡_{n+1}(α) = rₙ ∘ α ∘ ℓₙ` of a level-`(n+1)` endomorphism. -/
def descend (l : An →ₗ[R] An1) (r : An1 →ₗ[R] An) (α : An1 →ₗ[R] An1) :
    An →ₗ[R] An :=
  r ∘ₗ α ∘ₗ l

/-- The descent projection `τ̂ₙ(α) = ℓₙ ∘ 𝔡_{n+1}(α) ∘ rₙ`. -/
def descentProjection (l : An →ₗ[R] An1) (r : An1 →ₗ[R] An)
    (α : An1 →ₗ[R] An1) : An1 →ₗ[R] An1 :=
  l ∘ₗ descend l r α ∘ₗ r

/-- **Trace identity of `lem:topological-mass-cat-descended`.**  If `rₙ ∘ ℓₙ = id`,
the trace of the descent projection of `α` at level `n + 1` is the level-`n`
trace of the descended endomorphism. -/
theorem cat_descended_trace_eq (l : An →ₗ[R] An1) (r : An1 →ₗ[R] An)
    (hrl : r ∘ₗ l = LinearMap.id) (α : An1 →ₗ[R] An1) :
    trace R An1 (descentProjection l r α) = trace R An (descend l r α) := by
  unfold descentProjection
  rw [show l ∘ₗ descend l r α ∘ₗ r = (l ∘ₗ descend l r α) ∘ₗ r from rfl,
    trace_comp_comm', ← LinearMap.comp_assoc, hrl, LinearMap.id_comp]

/-- **Conditional form.**  If the descended integrand equals the base-level
endomorphism `α₀` (hypothesis `hdesc`, not derived), the trace of the descent
projection is the base-level trace of `α₀`. -/
theorem cat_descended_trace_eq_of_descent (l : An →ₗ[R] An1) (r : An1 →ₗ[R] An)
    (hrl : r ∘ₗ l = LinearMap.id) (α : An1 →ₗ[R] An1) (α₀ : An →ₗ[R] An)
    (hdesc : descend l r α = α₀) :
    trace R An1 (descentProjection l r α) = trace R An α₀ := by
  rw [cat_descended_trace_eq l r hrl α, hdesc]

end CatDescended

end QOU.TopologicalMass
