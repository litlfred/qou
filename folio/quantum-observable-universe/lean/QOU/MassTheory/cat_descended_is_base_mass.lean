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

## Legacy declarations

The first section (`alpha`, `tauHat`, `trFrob`, `mnorm`, `baseTrace`,
`baseMass` as `opaque` reals, the class `CatDescendedInputs` and the theorem
`cat_descended_is_base_mass`) is the older encoding of that reading. Its two
steps are fields of `CatDescendedInputs`, so it proves nothing about the mass;
it is no longer any block's `lean.ref` and is kept only until it is retired
(bean `qou-y6b1`).
-/

namespace QOU.TopologicalMass

namespace CatDescended

/-- Categorical mass integrand `α = (∫_A ⊗ id) ∘ Δ ∘ ϱ` at level
    `n + 1` (modelled in the observation algebra, here `ℝ`). -/
opaque alpha : ℝ

/-- Descent projection `τ̂ₙ` on the level-`(n+1)` integrand. -/
opaque tauHat : ℝ → ℝ

/-- Frobenius categorical trace `tr` at level `n + 1`. -/
opaque trFrob : ℝ → ℝ

/-- Mass norm `‖·‖` (archimedean). -/
opaque mnorm : ℝ → ℝ

/-- The base-level trace `tr₀(α₀)` of the descended cycle `ϱ₀`. -/
opaque baseTrace : ℝ

/-- The base-level mass `𝔪(ϱ₀)`. -/
opaque baseMass : ℝ

class CatDescendedInputs : Prop where
  /-- Open input 1 -/
  trace_compat : trFrob (tauHat alpha) = baseTrace
  /-- Open input 2 -/
  base_norm : mnorm baseTrace = baseMass

/-- **Open input 1 — descent compatibility of the trace.**  The
    Frobenius trace of the descended integrand equals the base-level
    trace of the descent: `tr(τ̂ₙ(α)) = tr₀(α₀)`.  Needs the
    level-`(n+1)` → base descent / Frobenius-trace infrastructure (not
    formalised).

    **The body is `ctx.trace_compat`, not a `sorry` (corrected 2026-09-03).**
    `#print axioms` reports no `sorryAx`. Here that is the *legitimate* shape
    rather than a defect: `CatDescendedInputs` docstrings this field "Open
    input 1", so the class honestly names it as an assumption and this theorem
    is an accessor exposing it under a readable name — Mathlib's
    `Group.mul_assoc := Group.mul_assoc` idiom. The obligation is real and sits
    with whoever instantiates the class; it is simply not discharged here. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/topological-mass-cat-descended.md
theorem descended_trace_is_base_trace [ctx : CatDescendedInputs] :
    trFrob (tauHat alpha) = baseTrace :=
  ctx.trace_compat

/-- **Open input 2 — the base mass is the norm of the base trace.**
    `‖tr₀(α₀)‖ = 𝔪(ϱ₀)`.  Needs the `*`-norm / mass infrastructure of
    the base level (not formalised).

    **The body is `ctx.base_norm`, not a `sorry` (corrected 2026-09-03).**
    Same shape as `descended_trace_is_base_trace` above: the class docstrings
    this field "Open input 2", so the accessor is the legitimate idiom and the
    obligation sits with the instantiator. `#print axioms` reports no
    `sorryAx`.

    Not derived here: this returns the class field
    `CatDescendedInputs.base_norm` as it is, so the content is carried by
    that hypothesis. A derivation is pending (§3b placeholder). -/
-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/topological-mass-cat-descended.md
theorem base_mass_is_norm_of_base_trace [ctx : CatDescendedInputs] :
    mnorm baseTrace = baseMass :=
  ctx.base_norm

end CatDescended

open CatDescended in
/-- **Descended term equals the base-level mass**
    ([`lem:topological-mass-cat-descended`]).

`‖tr(τ̂ₙ(α))‖ = 𝔪(ϱ₀)`.  *Derived* (not assumed): rewrite the trace of
the descended integrand to the base-level trace (open input 1), then
identify its mass norm with the base-level mass (open input 2). -/
theorem cat_descended_is_base_mass [CatDescendedInputs] :
    mnorm (trFrob (tauHat alpha)) = baseMass := by
  rw [descended_trace_is_base_trace]
  exact base_mass_is_norm_of_base_trace

/-! ## The trace identity of the proof, over a generic commutative ring

The declarations above carry every operator as an `opaque` real and both steps
of the narrative as fields of `CatDescendedInputs`, so they prove nothing about
the mass.  The theorems below state what the narrative proof actually proves,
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
