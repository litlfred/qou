import QOU.Core.CategoricalLagrangianTwoTermBridge

/-!
# The two-term Lagrangian separates the volume term from the own-sector constant

The two-term Lagrangian is `ℒ = 𝒟² + ψ*·𝒟ψ`, with `𝒟 = q⁻¹∇ + (1 − q⁻¹)Reeb`
(`QOU.CategoricalLagrangianTwoTermBridge`).

* The bosonic term `𝒟²` contains no nucleon state. When the proton and the neutron share
  `𝒟`, it cancels in `n − p` (`trace_lagrangian_diff_shared_dirac`). This is where the
  shared volume term sits.
* The matter term `ψ*·𝒟ψ` contains the nucleon's own state, so it is traced on the nucleon's
  own sector.

This file proves the consequence for the horizontal (`∇`) piece of the matter term. Suppose
that piece is the own-sector quantum trace of one common element `c`, so it carries the
Cartan weight `q` on the proton sector and `q⁻¹` on the neutron sector, as in `Kp`/`Kn` of
`NucleonWeightSpaceTwoTerm`. Then the horizontal matter contribution is `c` for the proton
and `q⁻² · c` for the neutron. That is the `K1` reading of the constant term.

**Hypothesis, not result.** `hHorizP` and `hHorizN` state that the horizontal matter trace is
the own-sector trace of a common `c`. Nothing here derives that, and nothing here derives the
value of `c`. The existing bridge puts a different object, the pairwise Coulomb charge, in the
Reeb piece. That object is untouched here.

`MatterTraceWeightVector.lean` reduces the hypothesis: in a matrix model `ψ* ≫ ψ` is rank
one, so `c` is the single matrix element `φ ∇ ψ`, and the sector weight is the `K`-eigenvalue
of the state.
-/

namespace QOU.MassTheory.TwoTermMatterOwnSector

open CategoryTheory QOU.CategoricalLagrangianTwoTermBridge

universe u v

section RingForms

variable {R : Type*} [CommRing R]
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [Preadditive C] [Linear R C] {fh : FrobeniusHopfData C}

local notation "ri" => Ring.inverse

/-- Horizontal matter piece of the proton: `q⁻¹ · (q · c) = c`. It does not depend on `q`.
Over any commutative ring, `q` a unit and `⁻¹` the ring inverse. -/
theorem horizontal_matter_proton_of_own_sectorR
    (τ : (fh.obj ⟶ fh.obj) →ₗ[R] R) (L_p : CategoricalLagrangian R C fh)
    (q c : R) (hq : IsUnit q) (hQinv : L_p.dirac.qinv = ri q)
    (hHorizP : τ (L_p.costate ≫ L_p.state ≫ L_p.dirac.nablaEndo) = q * c) :
    L_p.dirac.qinv * τ (L_p.costate ≫ L_p.state ≫ L_p.dirac.nablaEndo) = c := by
  rw [hQinv, hHorizP, ← mul_assoc, Ring.inverse_mul_cancel q hq, one_mul]

/-- Horizontal matter piece of the neutron: `q⁻¹ · (q⁻¹ · c) = q⁻² · c`. -/
theorem horizontal_matter_neutron_of_own_sectorR
    (τ : (fh.obj ⟶ fh.obj) →ₗ[R] R) (L_n : CategoricalLagrangian R C fh)
    (q c : R) (hQinv : L_n.dirac.qinv = ri q)
    (hHorizN : τ (L_n.costate ≫ L_n.state ≫ L_n.dirac.nablaEndo) = ri q * c) :
    L_n.dirac.qinv * τ (L_n.costate ≫ L_n.state ≫ L_n.dirac.nablaEndo) = ri q ^ 2 * c := by
  rw [hQinv, hHorizN]; ring

/-- **The full nucleon difference under the own-sector hypothesis.** With a shared Dirac
operator, `τ ℒ_n − τ ℒ_p` is the horizontal own-sector constant difference `(q⁻² − 1)·c` plus
`(1 − q⁻¹)` times the Reeb matter difference. The bosonic `𝒟²` term has cancelled. -/
theorem nucleon_diff_of_own_sector_horizontalR
    (τ : (fh.obj ⟶ fh.obj) →ₗ[R] R) (L_n L_p : CategoricalLagrangian R C fh)
    (q c : R) (hq : IsUnit q) (hDirac : L_n.dirac = L_p.dirac)
    (hQinv : L_p.dirac.qinv = ri q)
    (hHorizP : τ (L_p.costate ≫ L_p.state ≫ L_p.dirac.nablaEndo) = q * c)
    (hHorizN : τ (L_n.costate ≫ L_n.state ≫ L_n.dirac.nablaEndo) = ri q * c) :
    τ L_n.lagrangian - τ L_p.lagrangian =
      (ri q ^ 2 - 1) * c +
      (1 - ri q) * (τ (L_n.costate ≫ L_n.state ≫ L_n.dirac.reeb) -
        τ (L_p.costate ≫ L_p.state ≫ L_p.dirac.reeb)) := by
  have hQn : L_n.dirac.qinv = ri q := by rw [hDirac]; exact hQinv
  rw [trace_lagrangian_diff_shared_dirac τ L_n L_p hDirac,
    trace_matter_two_term_expansion τ L_n, trace_matter_two_term_expansion τ L_p,
    hQn, hQinv, hHorizP, hHorizN]
  linear_combination (-c) * Ring.inverse_mul_cancel q hq

end RingForms

/-! ### Unbundled ring aliases and sign theorem

All statements hold over any commutative ring using `Ring.inverse` and `IsUnit q`. -/

section Corollaries

variable {F : Type*} [CommRing F]
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [Preadditive C] [Linear F C] {fh : FrobeniusHopfData C}

/-- Horizontal matter piece of the proton: `q⁻¹ · (q · c) = c`. It does not depend on `q`. -/
theorem horizontal_matter_proton_of_own_sector
    (τ : (fh.obj ⟶ fh.obj) →ₗ[F] F) (L_p : CategoricalLagrangian F C fh)
    (q c : F) (hq : IsUnit q) (hQinv : L_p.dirac.qinv = Ring.inverse q)
    (hHorizP : τ (L_p.costate ≫ L_p.state ≫ L_p.dirac.nablaEndo) = q * c) :
    L_p.dirac.qinv * τ (L_p.costate ≫ L_p.state ≫ L_p.dirac.nablaEndo) = c :=
  horizontal_matter_proton_of_own_sectorR τ L_p q c hq hQinv hHorizP

/-- Horizontal matter piece of the neutron: `q⁻¹ · (q⁻¹ · c) = q⁻² · c`. -/
theorem horizontal_matter_neutron_of_own_sector
    (τ : (fh.obj ⟶ fh.obj) →ₗ[F] F) (L_n : CategoricalLagrangian F C fh)
    (q c : F) (hQinv : L_n.dirac.qinv = Ring.inverse q)
    (hHorizN : τ (L_n.costate ≫ L_n.state ≫ L_n.dirac.nablaEndo) = Ring.inverse q * c) :
    L_n.dirac.qinv * τ (L_n.costate ≫ L_n.state ≫ L_n.dirac.nablaEndo) = Ring.inverse q ^ 2 * c :=
  horizontal_matter_neutron_of_own_sectorR τ L_n q c hQinv hHorizN

/-- **The full nucleon difference under the own-sector hypothesis.** -/
theorem nucleon_diff_of_own_sector_horizontal
    (τ : (fh.obj ⟶ fh.obj) →ₗ[F] F) (L_n L_p : CategoricalLagrangian F C fh)
    (q c : F) (hq : IsUnit q) (hDirac : L_n.dirac = L_p.dirac)
    (hQinv : L_p.dirac.qinv = Ring.inverse q)
    (hHorizP : τ (L_p.costate ≫ L_p.state ≫ L_p.dirac.nablaEndo) = q * c)
    (hHorizN : τ (L_n.costate ≫ L_n.state ≫ L_n.dirac.nablaEndo) = Ring.inverse q * c) :
    τ L_n.lagrangian - τ L_p.lagrangian =
      (Ring.inverse q ^ 2 - 1) * c +
      (1 - Ring.inverse q) * (τ (L_n.costate ≫ L_n.state ≫ L_n.dirac.reeb) -
        τ (L_p.costate ≫ L_p.state ≫ L_p.dirac.reeb)) :=
  nucleon_diff_of_own_sector_horizontalR τ L_n L_p q c hq hDirac hQinv hHorizP hHorizN

/-- Sign of the constant-term difference: for `1 < q` (unit) and `0 < c` the horizontal own-sector
piece makes the neutron *lighter* by `(1 − q⁻²)·c`. In the production identity the constant
enters with a minus sign (`m = … − 12·(…)`), so a smaller subtracted constant makes the
neutron heavier. -/
theorem own_sector_constant_neutron_smaller
    [LinearOrder F] [IsStrictOrderedRing F]
    (q c : F) (hq : 1 < q) (hqu : IsUnit q) (hc : 0 < c) : Ring.inverse q ^ 2 * c < c := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hinv_pos : 0 < Ring.inverse q := by
    by_contra hle
    have h1 : q * Ring.inverse q ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le (not_lt.mp hle)
    rw [Ring.mul_inverse_cancel q hqu] at h1
    exact not_lt.mpr h1 zero_lt_one
  have h1 : Ring.inverse q < 1 := by
    by_contra hge
    have h1' : 1 < q * Ring.inverse q := by
      calc (1 : F) = 1 * 1 := (one_mul 1).symm
        _ < q * 1 := mul_lt_mul_of_pos_right hq zero_lt_one
        _ ≤ q * Ring.inverse q := mul_le_mul_of_nonneg_left (not_lt.mp hge) hq0.le
    rw [Ring.mul_inverse_cancel q hqu] at h1'
    exact lt_irrefl 1 h1'
  have h2 : Ring.inverse q ^ 2 < 1 := by
    rw [sq]
    calc Ring.inverse q * Ring.inverse q < Ring.inverse q * 1 :=
          mul_lt_mul_of_pos_left h1 hinv_pos
      _ = Ring.inverse q := mul_one _
      _ < 1 := h1
  calc Ring.inverse q ^ 2 * c < 1 * c := mul_lt_mul_of_pos_right h2 hc
    _ = c := one_mul c

end Corollaries

end QOU.MassTheory.TwoTermMatterOwnSector
