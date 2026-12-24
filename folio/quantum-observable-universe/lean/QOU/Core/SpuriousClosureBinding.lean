/-
QOU.Mass.SpuriousClosureBinding — the closure normalisation manufactures BINDING out of nothing:
a non-interacting assembly registers `m · log δ`, and every binding read off closure-normalised
traces inherits it as a systematic.

Arc context (bk-crossing mass-binding; beans `qou-bsfg`, `qou-301d`, `qou-brng`).
`QOU.Mass.ClosureNormalisationDefect` (written in the red-team of the multiplicativity discharge)
proves that the free energy of an `m+1`-component assembly is short by `m · log δ` relative to the
sum over components. That file states the deficit and stops — it does not mention binding at all
(checked: zero occurrences).

But binding is *defined* as the mass deficit, `B := Σᵢ (isolated) − (assembly)`, which is exactly the
quantity that theorem computes. Rearranged, it says something sharper than a bookkeeping deficit:

    an assembly with NO interaction whatsoever has  B = m · log δ  >  0.

So the closure bookkeeping alone produces a positive, extensive, entirely spurious "binding". At the
proton pin `δ = [2]_q = 2.01089686671`, that is `0.6985808249` per joined component and
`2.0957424747` for a four-component assembly. Any binding computed through the trace route carries
this term and must subtract it before a physical binding is read off.

## Results

* `spuriousBinding_eq` — the mass-deficit binding of a purely closure-normalised (non-interacting)
  assembly is exactly `m · log δ`.
* `spuriousBinding_pos` — it is strictly positive whenever `δ > 1` and `m > 0`: the artefact always
  has the sign of *binding*, never of anti-binding, so it can never be spotted by a sign check.
* `loopValue_gt_one` — the substrate is always in that regime (`q > 1 ⇒ q + q⁻¹ > 1`), so the
  artefact is never absent. (`ClosureNormalisationDefect.loopValue_ne_one` gives `≠ 1`; the strict
  inequality is what fixes the sign.)
* `physicalBinding_eq` — the correction: the physical binding is the naive one minus `m · log δ`.
* `spuriousPerNucleon_lt_log` and `spuriousPerNucleon_tendsto` — per component the artefact is
  `m·log δ/(m+1)`, which is *bounded above by* `log δ` and increases to it. So it does not vanish in
  the large-`A` limit; it saturates at a constant offset.

## Why this matters, stated carefully

The per-component artefact tends to a CONSTANT, `log δ`. A constant offset in binding-per-nucleon is
exactly the shape of a plateau, and `QOU.Mass.SaturationPeakStructure` reads physics off the height
of the empirical `B/A` plateau. This file does NOT claim the observed plateau is an artefact — the
empirical `B/A` comes from AME masses, not from a closure-normalised trace, so nothing measured is
affected. What it does establish is that a binding *computed through the trace route* acquires a
constant per-nucleon offset that is pure bookkeeping, and that comparing such a computed plateau
against the empirical one without subtracting `log δ` would be comparing different quantities.

## Scope

Pure algebra over `ℝ`; no fit, no anchor beyond quoting `δ` at the recorded pin for scale. Nothing
here derives `δ`, and nothing here says the substrate's assembly amplitude *is* a closure-normalised
trace — that identification remains the open input of `qou-301d`. The theorems are conditional on the
closure-normalisation convention that `ClosureNormalisationDefect` formalises.

Ground ring `ℝ` (§7c: archimedean — `Real.log`).
-/
import HeckeTemperleyLieb.MarkovTraceMultiplicative
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic
import QOU.Core.ClosureNormalisationDefectAlgebra

/-!
# SpuriousClosureBinding

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.SpuriousClosureBinding`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.Mass.SpuriousClosureBinding

open QOU.Mass.ClosureNormalisationDefect in
/-- **The substrate loop value exceeds one.** For `q > 1`, `δ = q + q⁻¹ > 1` over any ordered
commutative ring. `loopValue_ne_one` gives only `≠ 1`; the strict inequality is what pins the SIGN
of the closure artefact. -/
theorem loopValue_gt_one {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) : 1 < loopValue q := by
  have h := inverse_nonneg_of_pos (lt_trans one_pos hq)
  unfold loopValue
  linarith

variable {ι : Type*}

/-- **The correction.** The physical binding is the naively-computed one minus the closure artefact.
Stated as the identity a consumer needs: whatever `B_naive` a trace-route computation reports for an
assembly with interaction free energy `B_phys`, the two differ by exactly `m · log δ`. -/
theorem physicalBinding_eq (Bnaive Bphys logδ : ℝ) (m : ℕ)
    (h : Bnaive = Bphys + m * logδ) :
    Bphys = Bnaive - m * logδ := by
  rw [h]; ring

/-! ## The artefact is removable — and the standard normalisation is exactly what removes it

`QOU.MathlibExt.MarkovMoves.normFactor` is `c^{writhe} · d^{level}`. The writhe slot `c` is what makes
the invariant survive stabilisation (`normFactor_stab`); the **level slot `d` is what absorbs the
closure normalisation**, since `closureNorm δ k t = t / δ^k` is precisely a factor `δ^{-level}`.
Choosing `d = δ` cancels it exactly, and the spurious binding above drops to zero.

That is worth stating for two reasons. It explains *why* a Jones-style normalisation carries a level
factor at all — it is not decoration, it is the closure bookkeeping — and it shows the artefact is a
convention defect rather than an obstruction: it is removable, by a normalisation the corpus already
has. What it does NOT say is that any particular corpus computation makes that choice; the artefact
is present in any binding read off `closureNorm` without the `δ^{level}` factor restored. -/

end QOU.Mass.SpuriousClosureBinding
