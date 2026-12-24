import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.RingTheory.DividedPowers.Basic

/-!
# The leading quantum ideal gas law, derived by counting sites, in divided powers

`prop:quantum-ideal-gas-law` states `P_q V_q = N T_q`. The sibling theorems in
`quantum-ideal-gas-law.lean` take that equation of state as a hypothesis. This file
derives it, volume-free, from a sum over configurations. Following the owner rulings
(2026-11-29: divided powers first; 2026-12-03: divided powers until the archimedean layer),
the counting and the equation of state are stated over a commutative ring with a divided-power
structure, with no factorial inverted. Logarithms enter only in the archimedean section.

Setup. A finite set `S` of single-fibre knot states with weights `w s`, and `z = ∑ s, w s`.
A configuration of `N` knots on `U` sites assigns to each knot a site and a state; its weight
is the product of the state weights. The only size is the site count `U`.

Ring level (`[CommSemiring A]`, or `[CommRing A]` with `hI : DividedPowers I`):
* `partitionSum_eq` — the sum over all `(Fin U × S)^N` configurations equals `(U z)^N`.
* `dpPartition` — the partition function of indistinguishable knots, the divided power
  `γ_N(U z)` (Gibbs counting); `factorial_mul_dpPartition` — `N! · γ_N(U z)` is the
  configuration sum.
* `dpPartition_eq` — `γ_N(U z) = U^N γ_N(z)`.
* `dpPartition_scaling` — `U^N Z(U') = U'^N Z(U)`: the partition function is homogeneous of
  degree `N` in the site count. This is the ring-level content of `P V = N T`.

Archimedean level: in `QOU/Transcendental/Information/IdealGasFreeEnergy.lean`, behind the
transcendental boundary (owner ruling 2026-11-27), since `Real.log` is analytic:
* `freeEnergy_scaling` — with `F = -T log Z`, `F(U') - F(U) = -N T (log U' - log U)` exactly.
* `pV_eq_NT` — `-x F'(x) = N T` for the real extension, `x > 0`.
* `AnomalyCorrectedScaling`, `freeGas_anomaly_iff` — the corrected law `P V = N T (1 + c)`
  holds for this free gas only with `c = 0`, so the correction of `prop:quantum-ideal-gas-law`
  needs a site-count-dependent boundary term, which is not constructed here.

`T` is a free real parameter; nothing fixes `T = ℏ_q` or any numerical value. On `ℝ` the
divided-power structure on `⊤` is unique (`DividedPowers.RatAlgebra.dividedPowers_unique`),
so taking it as a parameter loses nothing.
-/

namespace QOU.Information.IdealGasSiteCounting

open Finset

variable {S : Type*} [Fintype S]

section Counting

variable {A : Type*} [CommSemiring A]

/-- Single-fibre partition function `z = ∑ s, w s`. -/
def onePart (w : S → A) : A := ∑ s, w s

/-- Partition sum of `N` labelled knots on `U` sites: every knot gets a site and a state. -/
def partitionSum (N U : ℕ) (w : S → A) : A :=
  ∑ c : Fin N → Fin U × S, ∏ i, w (c i).2

/-- **Counting.** The configuration sum factorises: `Z_lab = (U z)^N`. -/
theorem partitionSum_eq (N U : ℕ) (w : S → A) :
    partitionSum N U w = ((U : A) * onePart w) ^ N := by
  have hsite : ∑ p : Fin U × S, w p.2 = (U : A) * onePart w := by
    rw [Fintype.sum_prod_type]
    simp [onePart, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [← hsite, Finset.sum_pow', Fintype.piFinset_univ]
  rfl

end Counting

section DividedPower

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- Partition function of `N` indistinguishable knots on `U` sites: the divided power
`γ_N(U z)`. -/
def dpPartition (N U : ℕ) (z : A) : A := hI.dpow N ((U : A) * z)

/-- `N! · γ_N(U z)` is the configuration sum over labelled knots. -/
theorem factorial_mul_dpPartition (N U : ℕ) (w : S → A) (hz : onePart w ∈ I) :
    (N.factorial : A) * dpPartition hI N U (onePart w) = partitionSum N U w := by
  rw [partitionSum_eq, dpPartition, hI.factorial_mul_dpow_eq_pow (I.mul_mem_left _ hz)]

theorem dpPartition_eq (N U : ℕ) (z : A) (hz : z ∈ I) :
    dpPartition hI N U z = (U : A) ^ N * hI.dpow N z := by
  rw [dpPartition, hI.dpow_mul hz]

/-- **Ring-level equation of state.** The partition function is homogeneous of degree `N` in
the site count: `U^N Z(U') = U'^N Z(U)`. -/
theorem dpPartition_scaling (N U U' : ℕ) (z : A) (hz : z ∈ I) :
    (U : A) ^ N * dpPartition hI N U' z = (U' : A) ^ N * dpPartition hI N U z := by
  rw [dpPartition_eq hI N U' z hz, dpPartition_eq hI N U z hz]; ring

end DividedPower



end QOU.Information.IdealGasSiteCounting
