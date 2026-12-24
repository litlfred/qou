import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricModular

/-!
# `GaroufalidisWheelerHypergeometricModular`, consequence: `cocycles_eq_of_connection`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.4; eq. (72).

The argument (72) with the modular law supplied by `Mexp_modular`.

Archimedean step: T3 cocycles_eq_of_connection
-/

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometric

open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

variable {n : ℕ}

/-- **The two cocycles of Theorem 1.4 agree** wherever the connection formula (18) holds at
`(z, p, τ)` and at its `γ`-image: the modular law is no longer a hypothesis. -/
theorem cocycles_eq_of_connection {γ : SL(2, ℤ)} {z : ℂ} {p : Param n} {τ : ℂ}
    (hL : BothLoci γ z p τ)
    (hmono : ∀ (z' : ℂ) (p' : Param n) (τ' : ℂ), ULocus z' p' τ' → VLocus z' p' τ' →
      (V z' p' τ')⁻¹ * U z' p' τ' = Mexp z' p' τ') :
    cocycle kappaU U γ z p τ = cocycle kappaV V γ z p τ := by
  have hτ : 0 < τ.im := hL.1.1
  refine cocycles_eq_of_monodromy (fun h => ?_) hL hmono (Mexp_modular γ z p hτ)
  have h1 := hL.2.2.1.1
  simp [img, actT, nfac, h] at h1

end QOU.QCalculus.GaroufalidisWheelerHypergeometric
