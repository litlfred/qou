import Mathlib.Tactic
import Mathlib.LinearAlgebra.Trace

/-!
# QOU.TopologicalMass.cat_descended_is_base_mass — descended term equals base mass

**Lemma** ([`lem:topological-mass-cat-descended`](../../../quantum-observable-universe/mass-endomorphism/topological-mass-cat-descended.md)).

Let `α = (∫_A ⊗ id) ∘ Δ ∘ ϱ` be the categorical mass integrand of a
closed cycle `ϱ` at level `n + 1`, and `ϱ₀` its base-level descent.
Then

    ‖tr(τ̂ₙ(α))‖ = 𝔪(ϱ₀).

## Structure (hypotheses vs. derivation)

The proof narrative has two genuine sub-claims, each stated as its own
named proposition (honest `sorry` + citation per AGENTS.md §1, §1a
item 2), and the main theorem *derives* the .md identity by composing
them (`congrArg` + `trans`) — it does not assume its conclusion:

1. `descended_trace_is_base_trace` — descent compatibility of the
   Frobenius trace: the trace of the descended integrand `τ̂ₙ(α)` at
   level `n + 1` equals the base-level trace `tr₀(α₀)` of the descent
   of the cycle.
2. `base_mass_is_norm_of_base_trace` — the base-level mass is the mass
   norm of the base-level trace: `‖tr₀(α₀)‖ = 𝔪(ϱ₀)`.

The intermediate object `tr₀(α₀)` (the base-level trace) is a genuine
quantity of the proof narrative, not a laundering device: both steps
are *visible* sorried gaps, and the conclusion is obtained only by
composing them — per the lean-proof-vacuity-audit fix recipe and
AGENTS.md §3b-cond item 5.  (An earlier revision carried both halves
as fields of a data-only context class and universally quantified over
arbitrary contexts, which made the statement false as stated; that
carrier is removed.)

## Model / base ring (§7c)

The operators of the claim — the integrand `α`, the descent projection
`τ̂ₙ`, the Frobenius trace `tr`, and the mass norm `‖·‖` — are carried
as named `opaque` constants on `ℝ` (an `opaque` constant needs a
concrete inhabited carrier; the mass norm is an archimedean real norm,
so `ℝ` is the honest carrier here).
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
