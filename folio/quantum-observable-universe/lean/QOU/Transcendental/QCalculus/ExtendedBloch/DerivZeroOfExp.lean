import QOU.Transcendental.QCalculus.ExtendedBloch.FtplusEventually

/-!
# The lifted five-term relation is the most general lift: `deriv_zero_of_exp`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The combination of logarithms that measures the failure of the lifted relation. -/
noncomputable def combo (k : Fin 5 → ℤ) (x y : ℂ) : ℂ :=
  k 0 * log x + k 1 * log y + k 2 * log (1 - x) + k 3 * log (1 - y) + k 4 * log (1 - y / x)

theorem deriv_zero_of_exp {f : ℂ → ℂ} {f' z : ℂ} (hf : HasDerivAt f f' z)
    (h : ∀ᶠ w in 𝓝 z, exp (f w) = 1) : f' = 0 := by
  have h1 : HasDerivAt (fun w => exp (f w)) 0 z :=
    (hasDerivAt_const z (1 : ℂ)).congr_of_eventuallyEq h
  have h2 := hf.cexp.unique h1
  exact (mul_eq_zero.mp h2).resolve_left (exp_ne_zero _)

end ExtendedBloch
