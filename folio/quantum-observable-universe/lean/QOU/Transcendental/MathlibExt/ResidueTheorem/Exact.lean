/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.ResidueTheorem.PrincipalPart
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# A derivative has residue zero

Archimedean step: T3 `isResidue_deriv`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.ResidueTheorem

open Filter Topology Finset

/-- The derivative of a function that is meromorphic at `p` has residue `0` at `p`: the derivative of
`(z - p)⁻ᵏ⁻¹` is a multiple of `(z - p)⁻ᵏ⁻²`, never of `(z - p)⁻¹`. -/
theorem isResidue_deriv {g : ℂ → ℂ} {p : ℂ} (hg : MeromorphicAt g p) : IsResidue (deriv g) p 0 := by
  obtain ⟨_, N, c, h, hh, -, he⟩ := exists_isResidue hg
  refine ⟨N + 1, fun k => -(k : ℂ) * c (k - 1), deriv h, hh.deriv, by simp, ?_⟩
  have hev : ∀ᶠ z in 𝓝[≠] p, ∀ᶠ w in 𝓝 z, g w = principal p N c w + h w := by
    have := eventually_eventually_nhdsWithin.mpr he
    filter_upwards [this, self_mem_nhdsWithin] with z hz hzp
    rwa [nhdsWithin_eq_nhds.mpr (isOpen_compl_singleton.mem_nhds hzp)] at hz
  filter_upwards [hev, self_mem_nhdsWithin,
    hh.eventually_analyticAt.filter_mono nhdsWithin_le_nhds] with z hz hzp hhz
  have hz' : z - p ≠ 0 := sub_ne_zero.mpr hzp
  have hpow : ∀ k, HasDerivAt (fun w : ℂ => c k * (w - p)⁻¹ ^ (k + 1))
      (-((k + 1 : ℕ) : ℂ) * c k * (z - p)⁻¹ ^ (k + 1 + 1)) z := fun k => by
    refine ((((hasDerivAt_id z).sub_const p).inv hz').pow (k + 1) |>.const_mul (c k)).congr_deriv ?_
    simp only [Nat.add_sub_cancel, id, div_eq_mul_inv, ← inv_pow, Pi.inv_apply]
    ring
  have hd : HasDerivAt g (∑ k ∈ range (N + 1),
      -((k + 1 : ℕ) : ℂ) * c k * (z - p)⁻¹ ^ (k + 1 + 1) + deriv h z) z :=
    ((HasDerivAt.fun_sum fun k _ => hpow k).add hhz.differentiableAt.hasDerivAt).congr_of_eventuallyEq
      hz
  rw [hd.deriv, principal, sum_range_succ' _ (N + 1)]
  simp

end QOU.MathlibExt.ResidueTheorem
