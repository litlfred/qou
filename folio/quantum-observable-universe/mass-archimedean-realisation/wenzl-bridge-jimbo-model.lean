/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.JimboGL

/-!
# The Wenzl bridge holds for the Jimbo model `V = K^d`

`prop:wenzl-bridge-jimbo-model`. For the Jimbo action of the Hecke algebra on `(R^d)^{⊗(n+1)}`
(the `U_q(gl_d)` fundamental with Jimbo's `Ř`-matrix), over any commutative ring `R`:

1. if `q` and `[d]_{q²}` are units, the weighted quantum trace
   `x ↦ Tr(K^{⊗(n+1)} ρ(x)) / [d]_{q²}^{n+1}` is a normalised Markov trace family with Wenzl's
   level-`d` parameter `z_d = (q²)^d (q · [d]_{q²})⁻¹`, and it is the only one;
2. if also every `1 − q^m`, `m ≠ 0`, is a unit, every normalised Markov trace family with that
   parameter equals the Wenzl trace `wtraceWOf (wenzlWeightR d (q²))`;
3. hence the Jimbo trace is the Wenzl closed form.

Over a field the condition in 2 says that `q` is not a root of unity.

This packages `JimboGL.jimboMarkovOf`, `HeckeCoset.markovTrace_unique`,
`WenzlRingTransfer.SeminormalRep.eq_wenzlWtraceOf_of_markov` and `JimboGL.jimboTraceOf_eq_wenzl`. What it does not say: that the fibre-functor trace of an arbitrary
QOU aether is this Jimbo trace. That identification is `conj:wenzl-bridge-applicability-qou`.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-/

namespace QOU.MassTheory.WenzlBridgeJimboModel

open QOU.SchurWeyl QOU.SchurWeyl.JimboGL QOU.SchurWeyl.WenzlRingTransfer

variable {R : Type*} [CommRing R]

/-- **The Wenzl bridge for the Jimbo model.** Existence, uniqueness and identification of the
Markov trace at Wenzl's level-`d` parameter on the Hecke tower acting on `(R^d)^{⊗(n+1)}`, over a
commutative ring. -/
theorem wenzl_bridge_jimbo_model (d : ℕ) [NeZero d] (q qi : R) (hqi : q * qi = 1) :
    (IsUnit (levelBracket d (q ^ 2)) →
      (∃ T : HeckeCoset.MarkovTraceFamily R q qi (wenzlZR q d), T.tr = jimboTraceOf d q qi hqi) ∧
      ∀ T : HeckeCoset.MarkovTraceFamily R q qi (wenzlZR q d),
        ∀ n (x : Hecke R q qi n), T.tr n x = jimboTraceOf d q qi hqi n x) ∧
    ∀ hq2 : GenericParameter.GenericUnits q,
      IsUnit (levelBracket d (q ^ 2)) ∧
      (∀ T : HeckeCoset.MarkovTraceFamily R q qi (wenzlZR q d), ∀ n (x : Hecke R q qi n),
          T.tr n x = SeminormalRep.wtraceWOf q qi hqi hq2 (wenzlWeightR d (q ^ 2)) n x) ∧
      ∀ n (x : Hecke R q qi n), jimboTraceOf d q qi hqi n x
        = SeminormalRep.wtraceWOf q qi hqi hq2 (wenzlWeightR d (q ^ 2)) n x :=
  ⟨fun hL => ⟨⟨jimboMarkovOf q qi hqi hL, rfl⟩, fun T n x =>
      HeckeCoset.markovTrace_unique T (jimboMarkovOf q qi hqi hL) n x⟩,
    fun hq2 => ⟨isUnit_levelBracket hq2 (NeZero.ne d),
      fun T n x => SeminormalRep.eq_wenzlWtraceOf_of_markov q qi hqi hq2 (NeZero.ne d) T n x,
      fun n x => jimboTraceOf_eq_wenzl q qi hqi hq2 n x⟩⟩

end QOU.MassTheory.WenzlBridgeJimboModel
