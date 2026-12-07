import Mathlib.Data.Real.Basic
import QOU.Core.MarkovTraceClaim
import Mathlib.Order.Filter.Basic
import Mathlib.Topology.Basic
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real

/-!
# QOU.Braiding.mobius_energy

**Canonical declaration** for content block referenced by
`qou:QOU.Braiding.mobius_energy`.

This module states the manuscript claim over a context class so the `lean.ref` URI resolves to a real, compiling declaration in the `qou` Lake package (§3b-conditional). See the declaration docstring below for what the term discharges versus what is carried as a context-class axiom.
-/

namespace QOU.Braiding


/-- Abstract context for the `mobius_energy` claim — extends
    `QOU.Shared.MarkovTraceContext` for the shared substrate / Hecke /
    Markov-trace structure, plus a block-specific Prop field. -/
class MobiusEnergyContext extends QOU.Shared.MarkovTraceContext where
  /-- Categorical Möbius energy `E_cat(ρ)`.

      These three energies stay at `ℝ` on purpose (§7c): the Möbius energy is
      a classical real-analytic functional of a curve, and this claim is the
      *archimedean* statement that the categorical energy reproduces it in the
      classical limit.  That is content on the far side of the
      substrate→archimedean wall.  What does not belong at `ℝ` is the
      substrate parameter — see below. -/
  E_cat : ℝ
  /-- Classical Möbius energy `E_class(ρ)`. -/
  E_class : ℝ
  /-- Topological normalisation constant `c_topo`. -/
  c_topo : ℝ
  /-- Manuscript identity: in the classical limit `q → 1`, the
      categorical Möbius energy recovers the classical Möbius
      energy up to a topological normalisation.

      The hypothesis is `q = 1` on the **inherited** substrate parameter
      `q : R`.  It previously read `q_real = 1` for a private `q_real : ℝ`
      that was tied to the context's own `q` by nothing at all, so the
      antecedent constrained an unrelated free real and the "classical limit"
      was not a limit of this universe's substrate. -/
  claim_mobius_energy : haveI := ringR; q = 1 → E_cat = c_topo * E_class

/-- **Content statement** (from manuscript):

Let $(\mathbf{C}, A, \tau)$ be a quantum observable universe
([Definition](#def:quantum-observable-universe)) with substrate
parameter $q$ ([Definition](#def:aether-parameter)),
categorical action $\mathfrak{S}_q$
([Definition](#def:categorical-action)), and $q$-Hodge star
$\star_q$ ([Definition](#def:q-hodge-star)).

    The Lean encoding below states the manuscript claim over a context class and discharges it from the class's fields (§3b-conditional). The declaration type-checks as a complete term; the substantive mathematical content is carried by the context-class axioms, and a full derivation from substrate primitives remains pending. -/
-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/mobius-energy.ts
def mobius_energy [ctx : MobiusEnergyContext] :
    haveI := ctx.ringR; ctx.q = 1 → ctx.E_cat = ctx.c_topo * ctx.E_class :=
  ctx.claim_mobius_energy

end QOU.Braiding

namespace QOU.BraidsAndKnots

/-- A linear integration functional on two-point integrands `(s, t) ↦ f s t`
    on `S¹ × S¹ ∖ diag`: the double integral `∬ f ds dt`, recorded only through
    its linearity. -/
structure TwoPointIntegral where
  I : (ℝ → ℝ → ℝ) → ℝ
  map_add : ∀ f g : ℝ → ℝ → ℝ, I (fun s t => f s t + g s t) = I f + I g
  map_smul : ∀ (c : ℝ) (f : ℝ → ℝ → ℝ), I (fun s t => c * f s t) = c * I f

/-- The classical Möbius energy
    `E(ϱ) = ∬ (1/|ϱ(s) − ϱ(t)|² − 1/D(s,t)²) |ϱ'(s)| |ϱ'(t)| ds dt`,
    from the chord length `chord`, arc-length distance `D` and speed `speed`. -/
noncomputable def classicalMobiusEnergy (J : TwoPointIntegral)
    (chord D : ℝ → ℝ → ℝ) (speed : ℝ → ℝ) : ℝ :=
  J.I fun s t => (1 / chord s t ^ 2 - 1 / D s t ^ 2) * (speed s * speed t)

/-- **Proposition (`prop:mobius-energy`).**

    Curves `ϱ` range over a type `C`; for each, `E_cat q ϱ` is the categorical
    Möbius energy, and at `q = 1` its two-point integrand is
    `limKernel ϱ s t · limLine ϱ s t` (kernel times line element).  Hypotheses,
    as in the statement:

    * `hlim` — the categorical energy tends, as `q → 1`, to the integral of
      the limiting integrand;
    * `hFH` — the Frobenius–Hopf kernel reductions (Hodge star, Killing form):
      the limiting kernel is `1/|ϱ(s) − ϱ(t)|²` plus the antipode
      self-pairing `selfPair`;
    * **(R)** `hR`, `hRconst` — the self-pairing is `−1/D²` plus a remainder
      whose integral against the line element is one constant `c` for every
      curve;
    * **(N)** `hN` — the line element is `¼ |ϱ'(s)| |ϱ'(t)|`.

    Conclusion: `lim_{q→1} E_cat(ϱ) = ¼ E(ϱ) + c`, with the same `c` for every
    curve. -/
-- Ref: [leitner2026] climax-volume-mass/mobius-energy
theorem mobius_energy {C : Type*} (J : TwoPointIntegral)
    (E_cat : ℝ → C → ℝ) (chord D : C → ℝ → ℝ → ℝ) (speed : C → ℝ → ℝ)
    (limKernel limLine selfPair rem : C → ℝ → ℝ → ℝ) (c : ℝ)
    (hlim : ∀ ϱ, Filter.Tendsto (fun q => E_cat q ϱ) (nhdsWithin 1 {1}ᶜ)
      (nhds (J.I fun s t => limKernel ϱ s t * limLine ϱ s t)))
    (hFH : ∀ ϱ s t, limKernel ϱ s t = 1 / chord ϱ s t ^ 2 + selfPair ϱ s t)
    (hR : ∀ ϱ s t, selfPair ϱ s t = -(1 / D ϱ s t ^ 2) + rem ϱ s t)
    (hRconst : ∀ ϱ, J.I (fun s t => rem ϱ s t * limLine ϱ s t) = c)
    (hN : ∀ ϱ s t, limLine ϱ s t = (1 / 4) * (speed ϱ s * speed ϱ t)) :
    ∀ ϱ, Filter.Tendsto (fun q => E_cat q ϱ) (nhdsWithin 1 {1}ᶜ)
      (nhds ((1 / 4) * classicalMobiusEnergy J (chord ϱ) (D ϱ) (speed ϱ) + c)) := by
  intro ϱ
  have hsplit : (fun s t => limKernel ϱ s t * limLine ϱ s t)
      = fun s t => (1 / 4) * ((1 / chord ϱ s t ^ 2 - 1 / D ϱ s t ^ 2)
          * (speed ϱ s * speed ϱ t)) + rem ϱ s t * limLine ϱ s t := by
    funext s t
    rw [hFH, hR]
    conv_lhs => rw [hN]
    conv_rhs => rw [hN]
    ring
  have hval : J.I (fun s t => limKernel ϱ s t * limLine ϱ s t)
      = (1 / 4) * classicalMobiusEnergy J (chord ϱ) (D ϱ) (speed ϱ) + c := by
    rw [hsplit, J.map_add, J.map_smul, hRconst]
    rfl
  rw [← hval]
  exact hlim ϱ

end QOU.BraidsAndKnots
