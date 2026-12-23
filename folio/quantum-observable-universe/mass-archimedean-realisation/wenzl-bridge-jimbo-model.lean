/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.JimboGL

/-!
# The Wenzl bridge holds for the Jimbo model `V = K^d`

`prop:wenzl-bridge-jimbo-model`. For the Jimbo action of the Hecke algebra on `(K^d)^{⊗(n+1)}`
(the `U_q(gl_d)` fundamental with Jimbo's `Ř`-matrix), over any field and with `q` not a root of
unity:

1. the weighted quantum trace `x ↦ Tr(K^{⊗(n+1)} ρ(x)) / [d]_{q²}^{n+1}` is a normalised Markov
   trace family with Wenzl's level-`d` parameter `z_d = (q²)^d / (q · [d]_{q²})`;
2. every normalised Markov trace family with that parameter equals the Wenzl trace
   `wtraceW (wenzlWeight d (q²))` (uniqueness);
3. hence the Jimbo trace is the Wenzl closed form.

This packages `JimboGL.jimboMarkov`, `SeminormalRep.eq_wenzlWtrace_of_markov` and
`JimboGL.jimboTrace_eq_wenzl`. What it does not say: that the fibre-functor trace of an arbitrary
QOU aether is this Jimbo trace. That identification is `conj:wenzl-bridge-applicability-qou`.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-/

namespace QOU.MassTheory.WenzlBridgeJimboModel

open QOU.SchurWeyl QOU.SchurWeyl.JimboGL QOU.IwahoriHecke.TensorEmbedGL

variable {K : Type*} [Field K]

/-- **The Wenzl bridge for the Jimbo model.** Existence, uniqueness and identification of the
Markov trace at Wenzl's level-`d` parameter on the Hecke tower acting on `(K^d)^{⊗(n+1)}`. -/
theorem wenzl_bridge_jimbo_model (d : ℕ) [NeZero d] (q : K) (hq : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) :
    (∃ T : HeckeCoset.MarkovTraceFamily K q q⁻¹ ((q ^ 2) ^ d / (q * levelBracket d (q ^ 2))),
        T.tr = jimboTrace d q hq) ∧
      (∀ T : HeckeCoset.MarkovTraceFamily K q q⁻¹ ((q ^ 2) ^ d / (q * levelBracket d (q ^ 2))),
        ∀ n (x : Hecke K q q⁻¹ n),
          T.tr n x = SeminormalRep.wtraceW q hq hq2 (wenzlWeight d (q ^ 2)) n x) ∧
      ∀ n (x : Hecke K q q⁻¹ n),
        jimboTrace d q hq n x = SeminormalRep.wtraceW q hq hq2 (wenzlWeight d (q ^ 2)) n x :=
  ⟨⟨jimboMarkov q hq (levelBracket_ne_zero_of_gen (gen_of_notRootOfUnity hq2) (NeZero.ne d)), rfl⟩,
    fun T n x => SeminormalRep.eq_wenzlWtrace_of_markov q hq hq2
      (gen_of_notRootOfUnity hq2) (NeZero.ne d) T n x,
    fun n x => jimboTrace_eq_wenzl q hq hq2 n x⟩

end QOU.MassTheory.WenzlBridgeJimboModel
