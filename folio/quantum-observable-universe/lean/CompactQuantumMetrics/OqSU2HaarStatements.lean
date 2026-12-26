/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import CompactQuantumMetrics.OqSU2HaarPositivity

/-!
# Statement bundle for the Haar functional of `O_q(SU(2))`

`haar_functional_statement` (paper block `prop:oq-su2-haar-functional`) collects, from
`OqSU2HaarState.lean`, `HaarMomentKernel.lean` and `OqSU2HaarPositivity.lean`, the properties
of the zero-weight Haar functional over a commutative ring in which every `[k+1]_{q²}` is a
unit: normalisation, the moments `h((βγ)^k) = (−q)^k [k+1]_{q²}⁻¹`, invariance under every
torus automorphism, and the modular property `h(x y) = h(y σ(x))`.
No new mathematics: the bundle only collects proved theorems.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- The Haar functional of `O_q(SU(2))` over a commutative ring with every `[k+1]_{q²}` a
unit: `h 1 = 1`, `h((βγ)^k) = (−q)^k [k+1]_{q²}⁻¹`, torus invariance, modularity. -/
theorem haar_functional_statement (hq : ∀ k, IsUnit (qSqNum q k)) :
    haarState q 1 = 1 ∧
    (∀ k : ℕ, haarState q (zeta q ^ k) = (-(q : K)) ^ k * Ring.inverse (qSqNum q k)) ∧
    (∀ (u v : Kˣ) (x : OqSU2 K q), haarState q (torusScaleAlgHom q u v x) = haarState q x) ∧
    (∀ x y : OqSU2 K q, haarState q (x * y) = haarState q (y * modularAut q x)) :=
  ⟨haarState_one q, fun k => by rw [haarState_zeta_pow]; rfl, fun u v x => haarState_torus q u v x,
    fun x y => haarState_modular q hq x y⟩

end QOU.AlgebraicSubstrate.OqSU2
