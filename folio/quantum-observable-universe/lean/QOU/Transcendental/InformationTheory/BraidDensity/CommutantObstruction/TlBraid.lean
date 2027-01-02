import QOU.Transcendental.InformationTheory.BraidDensity.CommutantObstruction.TlSq

/-!
# tl braid

One step of `CommutantObstruction.lean`.

Archimedean step: T3 `tl_braid`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

section Tensor

open QOU.HeckeTemperleyLieb.TLSpinChainMarkov QOU.MathlibExt.TemperleyLiebSpinChainTwo

variable {q : ℂ} (hq : q ≠ 0) {n : ℕ}

include hq

theorem tl_braid {i j : Fin n} (h : i.val + 1 = j.val) :
    tl q i * tl q j * tl q i = tl q i ∧ tl q j * tl q i * tl q j = tl q j :=
  ⟨ContinuousLinearMap.ext fun v => WithLp.ofLp_injective 2 (LinearMap.congr_fun (Eq_adj_up (mul_inv_cancel₀ hq) h) v.ofLp),
    ContinuousLinearMap.ext fun v => WithLp.ofLp_injective 2 (LinearMap.congr_fun (Eq_adj_down (mul_inv_cancel₀ hq) h) v.ofLp)⟩

end Tensor

end QOU.PathTower
