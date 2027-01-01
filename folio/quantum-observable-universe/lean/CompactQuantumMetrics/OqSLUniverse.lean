import CompactQuantumMetrics.OqSLTime
import MathlibExt.DualQuasiBialgebra.UniversalFrame

/-!
# A quantum universe with a strand of degree `k`, for every `k`

`q` and `r` are units of a commutative ring with `r ^ k * q = 1`. The comodules of `O_q(SL_k)` are a quantum universe
(`slUniverse`), in the sense of `QOU.Core.FunctorialModels.StrandUniverse`:

* **Time** is the twist `slBalanced`.
* **Frame**: the aether is `O_q(SL_k)` with the adjoint coaction and the braided product, and `X ⟶ A ⊗ X` is its
  coaction on a comodule. The frame is natural in `X` and universal, and `Δ`, `ε` and the product of `A` are the ones it
  determines.

`slUniverse_strand` places the strand in it: with this crossing and this time, the volume form of degree `k` of the standard
comodule is antisymmetric (W2) with one turn `r q^k`, and time moves across every pairing.

No condition on `q` and `r` is added to `r ^ k * q = 1`: no `q`-integer is inverted, `q = 1` and roots of unity are
included, and no integral is used.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra

namespace HopfTransmutation

universe u
variable {R H : Type u} [CommRing R] [Ring H] [HopfAlgebra R H]

/-- **The comodules of a Hopf algebra with a crossing and a balancing are a quantum universe.** The balancing is the time,
and the aether is the Hopf algebra with its adjoint coaction and the braided product. -/
noncomputable def strandUniverse (s : Crossing R H) (Θ : Balancing (quasitriangular s)) :
    QOU.Core.FunctorialModels.StrandUniverse.{u + 1, u} :=
  letI := Comod.balanced Θ
  { C := Comod (ofBialgebra R H)
    «A» := aObj s
    frame := frameU s
    frame_universal := frame_universal s
    frame_comul := frame_comul s
    frame_counit := frame_counit s
    frame_mul := frame_tensor }

end HopfTransmutation

namespace QOU.AlgebraicSubstrate.OqMat

open DualQuasiBialgebra.CharacterBalancing

universe u
variable {R : Type u} [CommRing R] (q r : Rˣ) {n : ℕ} (hr : (r : R) ^ n * q = 1)

/-- `O_q(SL_k)` with its crossing. -/
@[reducible] noncomputable def slCrossing : HopfTransmutation.Crossing R (OqSL R q n) where
  u := crossUnit q r hr
  left := crossUnit_left q r hr
  right a b c := crossForm_right q r hr a b c
  comm := (slQuasitriangular q r hr).quasi_comm
  isAntipode := isAntipode_sl q
  span := coefficientsSpan_sl q

/-- The braiding of the crossing is the braiding of the comodules. -/
theorem braidedComod_slCrossing : HopfTransmutation.braidedComod (s := slCrossing q r hr) = slBraided q r hr := rfl

/-- **The comodules of `O_q(SL_k)` are a quantum universe**, over every commutative ring and for all units `q`, `r` with
`r ^ k * q = 1`. -/
noncomputable def slUniverse : QOU.Core.FunctorialModels.StrandUniverse.{u + 1, u} :=
  HopfTransmutation.strandUniverse (slCrossing q r hr) (slBalancing q r hr)

open QOU.Core.FunctorialModels MathlibExt MathlibExt.CriticalPoint in
/-- **The strand of degree `k` lives in the universe.** With the crossing and the time of `slUniverse`, time can be moved
across every pairing, and the volume form of degree `k = i + 2` of the standard comodule is antisymmetric with one turn
`r q^k` and the crossing value `-(r q⁻¹)`. The second statement holds exactly if `k = 2` or `1 + r q⁻¹` is no zero divisor; the
universe itself needs neither. -/
theorem slUniverse_strand (i : ℕ) (hr : (r : R) ^ (i + 2) * q = 1) :
    letI : BraidedCategory (SLCat R q (i + 2)) := (slUniverse q r hr).braided
    letI : BalancedCategory (SLCat R q (i + 2)) := (slUniverse q r hr).time
    TimeMoves (SLCat R q (i + 2)) ∧
      (Antisymmetric (strandForm q i) (r * q ^ (i + 2)) (-(r * (q⁻¹ : Rˣ)) : R) ↔
        (0 < i → ∀ c : R, (1 + r * (q⁻¹ : Rˣ) : R) * c = 0 → c = 0)) :=
  ⟨sl_time_moves q r hr, strandForm_antisymmetric_iff i q r hr⟩

end QOU.AlgebraicSubstrate.OqMat
