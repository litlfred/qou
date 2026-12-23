import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirUntwist
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpIntertwine

/-!
# Maps of modules commute with the Tits lifts

`titsEnd_intertwine`: a linear map that commutes with `E_j` and `F_j` commutes with `exp(E_j) exp(−F_j) exp(E_j)`.

Archimedean step: T3 `titsEnd_intertwine`
-/

set_option autoImplicit false

namespace KZHolonomy

variable {m : ℕ}

theorem titsEnd_intertwine {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {y : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W} {L : V →ₗ[ℂ] W} {j : Fin m}
    (hE : ∀ v, L (x j.castSucc j.succ v) = y j.castSucc j.succ (L v)) (hF : ∀ v, L (x j.succ j.castSucc v) = y j.succ j.castSucc (L v)) (v : V) :
    L (titsEnd x j v) = titsEnd y j (L v) := by
  have h1 := exp_intertwine (LinearMap.ext hE : L ∘ₗ x j.castSucc j.succ = y j.castSucc j.succ ∘ₗ L)
  have h2 := exp_intertwine (L := L) (x := -x j.succ j.castSucc) (y := -y j.succ j.castSucc) (LinearMap.ext fun v => (map_neg L _).trans (congrArg Neg.neg (hF v)))
  have a1 := fun v => LinearMap.congr_fun h1 v
  have a2 := fun v => LinearMap.congr_fun h2 v
  exact (a1 _).trans (congrArg (expEnd (y j.castSucc j.succ)) ((a2 _).trans (congrArg (expEnd (-y j.succ j.castSucc)) (a1 v))))

end KZHolonomy
