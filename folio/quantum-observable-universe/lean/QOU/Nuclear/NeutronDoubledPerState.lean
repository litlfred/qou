import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Per-state rule on the doubled space (pass 8, scope a)

Pure algebra over a commutative ring, denominators cleared. No measured value.

`d = [2]`, `T = Tr_s(K^{⊗3}β)`. The share is `d³·ε_share = T`. On the doubled space
`W ⊗ (V^{⊗3})*`, the quantum trace of `x ⊗ 1` is `T·d³` (hypothesis `hq`, multiplicativity of
the quantum trace), and its classical dimension is `3·2³ = 24`.

* `doubled_eq_share`: `24·ε₂ = d⁶·ε_share`. One application of the per-state rule
  gives the whole factor `[2]⁶/24 = (8/3)·([2]/2)⁶`.
* `doubled_classical`: at `d = 2`, `d⁶ = 24·(8/3)`, cleared as `3·d⁶ = 64·3`. The constant
  stays `8/3`.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 8
-/

namespace QOU.Nuclear.NeutronDoubledPerState

variable {R : Type*} [CommRing R]

theorem doubled_eq_share {d T e2 eShare : R}
    (hq : 24 * e2 = T * d ^ 3) (hs : d ^ 3 * eShare = T) :
    24 * e2 = d ^ 6 * eShare := by
  rw [hq, ← hs]; ring

theorem doubled_classical : (3 : R) * (2 : R) ^ 6 = 64 * 3 := by norm_num

end QOU.Nuclear.NeutronDoubledPerState
