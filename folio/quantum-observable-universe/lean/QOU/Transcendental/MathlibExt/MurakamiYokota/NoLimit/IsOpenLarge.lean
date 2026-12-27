import QOU.Transcendental.MathlibExt.MurakamiYokota.NoLimit.IsOpenClose

/-!
# A parameter for which the limit does not exist: `isOpen_large`

A step of `NoLimit`.

Archimedean step: T3 isOpen_large
-/

set_option autoImplicit false

open Filter Topology
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

theorem isOpen_large (N : ℕ) : IsOpen {t | Large t N} := by
  refine isOpen_lt continuous_const (Continuous.abs ?_)
  unfold realJones fac
  exact continuous_finset_sum _ fun k _ => continuous_finset_prod _ fun j _ => by fun_prop

end MathlibExt.MurakamiYokota
