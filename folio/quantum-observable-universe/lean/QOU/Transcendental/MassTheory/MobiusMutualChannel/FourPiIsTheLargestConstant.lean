import QOU.Transcendental.MassTheory.MobiusMutualChannel.FourPiBoundHypothesesSatisfiable
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 19 of 25: `four_pi_is_the_largest_constant`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 four_pi_is_the_largest_constant
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
variable {M : Type*}

/-- **`4π` is the LARGEST constant that works** — the bound is sharp.

    The first draft of this stated equality on the witness above and left the
    sharpness claim to the docstring. That is the defect this whole subsection
    exists to catch, one level up: a narrated inference is not a proved one. So
    the claim is stated instead — any `c` for which `c·|lk| ≤ I energy` holds
    across all satisfying data satisfies `c ≤ 4π`, because the witness has
    `lk = 1` and `I energy = 4π`.

    Together with `four_pi_abs_lk_le_energy` this pins the constant exactly:
    `4π` works and nothing larger does. -/
theorem four_pi_is_the_largest_constant {c : ℝ}
    (h : ∀ (I : (Unit → ℝ) → ℝ) (gauss energy : Unit → ℝ) (lk : ℝ),
      (∀ f g : Unit → ℝ, (∀ x, f x ≤ g x) → I f ≤ I g) →
      (∀ f : Unit → ℝ, I (fun x => -f x) = - I f) →
      I gauss = 4 * Real.pi * lk →
      (∀ x, |gauss x| ≤ energy x) →
      c * |lk| ≤ I energy) :
    c ≤ 4 * Real.pi := by
  have hw := h (fun f => f ()) (fun _ => 4 * Real.pi) (fun _ => 4 * Real.pi) 1
    (fun _ _ hfg => hfg ()) (fun _ => rfl) (by ring)
    (fun _ => by rw [abs_of_pos (by positivity : (0:ℝ) < 4 * Real.pi)])
  simpa using hw

end MobiusMutualChannel


/-! ## §9f  Is §9d a RESCALING ARTEFACT?  No — and here is the proof

A reviewer's first objection to §9d should be this. The true mutual energy
`∬ ‖γ̇₁‖‖γ̇₂‖ / |γ₁ − γ₂|² ds dt` is **scale-invariant**: a similarity of ratio
`λ` multiplies the numerator's arclengths by `λ²` and the denominator by `λ²`.
So if §9d's `separatedLink` family were a family of *similarities*, driving the
energy to zero along it would be impossible in the true energy and the whole
subsection would be measuring the model rather than the mathematics.

`QOU.MobiusEnergy.mutualIntegrand_smul` names exactly this and stops there —
*"this is not scale-invariance of the energy; that also needs the `ds dt`
measure to scale by `c²`, which requires the integral this file does not
build."* §3 builds that integral, so the question is now answerable here.

**The answer: `innerPairEnergy` scales by `c⁻²`, and that is CORRECT rather
than a defect.** In the true energy the measures are *arclength*, so a
similarity rescales the parameter domain too — `[0, L]` becomes `[0, λL]` — and
the two effects cancel. `innerPairEnergy` integrates over `(0:ℝ)..1`,
**pinned**. So scaling `sep` while holding that interval fixed is not a
similarity at all: it is *"move the components apart and keep their arclength
budget"*, which is precisely the geometric move §9d needs and precisely the move
that makes a 2-component unlink's energy small.

Put the other way: the fixed unit interval **is** the fixed length. A genuine
similarity in this model would have to scale the domain as well, and nothing in
§9d does that.

**The similarity bookkeeping, NOT formalised, and stated so rather than
proved-by-docstring.** A genuine similarity rescales the parameter domain as
well, and at the level of the *full* energy the factors read
`c⁻² · c · c = c⁰` — one `c` from each of the two parameter integrations.
`innerPairEnergy` performs only the inner one, so under a domain-scaled
similarity it would carry `c⁻² · c = c⁻¹`, with the outer `s`-integration
supplying the missing `c`. That is arithmetic, not a theorem here: stating it
needs a reparametrisation `L.sep i s j (t/c)` which `LinkEmbedding` does not
supply from `hscale`, and the outer integration, which §3 does not build.

A first draft of this subsection carried a second theorem claiming to prove it.
Its statement was `c² · (c⁻² · E) = E` — a `field_simp` restatement of the
scaling law, with the domain-scaling claim living only in its docstring. That
is the narrated-inference defect §9e exists to catch, committed inside the
commit that added §9e. Deleted rather than reworded.

**Not claimed:** that `innerPairEnergy` is the true energy. It carries unit
weight rather than `‖γ̇‖`, which §6 showed is an unstated assumption and §7
showed must be the arclength Jacobian. This subsection settles which *move*
§9d's family performs; it does not settle the weight. -/

namespace LinkEmbedding


variable {M : Type*} {n : ℕ}


end LinkEmbedding

end QOU
