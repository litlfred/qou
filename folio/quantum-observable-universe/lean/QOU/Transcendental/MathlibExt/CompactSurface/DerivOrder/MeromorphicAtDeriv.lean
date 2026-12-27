import QOU.Transcendental.MathlibExt.CompactSurface.DerivOrder.DerivFactor

/-!
# The order of the derivative of a meromorphic function: `meromorphicAt_deriv`

One step towards `order_deriv`; see `DerivOrder.lean`.

Archimedean step: T3 meromorphicAt_deriv
-/

set_option autoImplicit false
open Filter Topology

namespace CompactSurface

/-- Derivatives of meromorphic functions are meromorphic. -/
theorem meromorphicAt_deriv {f : ℂ → ℂ} {z : ℂ} (hf : MeromorphicAt f z) :
    MeromorphicAt (deriv f) z := by
  by_cases ht : meromorphicOrderAt f z = ⊤
  · obtain ⟨-, h1⟩ := deriv_factor (f := f) (g := fun _ => 0) (z := z) (n := 0) analyticAt_const
      ((meromorphicOrderAt_eq_top_iff.1 ht).mono fun w hw => by rw [hw, smul_zero])
    refine (MeromorphicAt.const 0 z).congr (h1.mono fun w hw => ?_)
    rw [hw]; simp
  · obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 ht
    obtain ⟨g, hg, -, hfg⟩ := (meromorphicOrderAt_eq_int_iff hf).1 hn.symm
    obtain ⟨h6, h1⟩ := deriv_factor hg hfg
    refine MeromorphicAt.congr (f := fun w =>
      (w - z) ^ (n - 1) • ((n : ℂ) * g w + (w - z) * deriv g w)) ?_ (h1.mono fun w hw => hw.symm)
    exact (((MeromorphicAt.id _).sub (MeromorphicAt.const _ _)).zpow _).smul h6.meromorphicAt

end CompactSurface
