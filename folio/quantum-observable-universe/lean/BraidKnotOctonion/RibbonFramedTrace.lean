import BraidKnotOctonion.FullTwistScalar
import BraidKnotOctonion.MarkovTraceInstance
import QOU.BraidsAndKnots.RibbonTwistRemainder

/-!
# Framing change of a trace on the Hecke algebra, to first order in `h = q − q⁻¹`

Let `t(x) = ∑_μ y_μ χ_μ(x)` be any weighted sum of the irreducible characters of `H_{n+1}(q)`; the
Markov trace has this form (`MarkovWeights.markov_trace_eq_sum_schur`). Inserting `w` full twists
multiplies the `μ`-term by `q^{2 w c(μ)}`, `c(μ)` the content sum (`trace_mul_fullTwist_zpow`), and

  `t(β Δ^{2w}) = t(β) + w h ∑_μ y_μ χ_μ(β) c(μ) + O(h²)`,

with the second-order term explicit (`ribbon_framed_trace_remainder`). Here `w` is any integer; the
full twist is a unit (`isUnit_heckeFullTwist`).

## Base ring (§7c)

A commutative ring in which `q` and the `1 − q^m`, `m ≠ 0`, are units.

LaTeX label: `prop:chirality-writhe-ribbon-derivation`
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.JucysMurphySpectrum

open HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter
open HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.TableauCells QOU.SchurWeyl.GenericParameter
open QOU.Mathlib QOU.BraidKnot.RibbonTwistRemainder

variable {R : Type*} [CommRing R]

theorem isUnit_heckeJM (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    ∀ k, IsUnit (heckeJM R q qi n k)
  | 0 => isUnit_one
  | k + 1 => by
      rw [heckeJM]
      split_ifs with hk
      · exact ((Hecke.isUnit_σ R q qi n hqi _).mul (isUnit_heckeJM q qi hqi n k)).mul
          (Hecke.isUnit_σ R q qi n hqi _)
      · exact isUnit_heckeJM q qi hqi n k

/-- The full twist is invertible. -/
theorem isUnit_heckeFullTwist (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    IsUnit (heckeFullTwist R q qi n) := by
  rw [← heckeJM_listProd_eq_fullTwist]
  refine List.prod_isUnit fun x hx => ?_
  obtain ⟨k, -, rfl⟩ := List.mem_map.mp hx
  exact isUnit_heckeJM q qi hqi n k

/-- `q^{2m}` in the two spellings. -/
theorem twistPow_eq_rzpow (q qi : R) (hqi : q * qi = 1) (m : ℤ) :
    twistPow q qi m = rzpow q (2 * m) := by
  have hi : Ring.inverse q = qi := inverse_eq_of_mul_eq_one hqi
  cases m with
  | ofNat k =>
    rw [show (2 * Int.ofNat k : ℤ) = ((2 * k : ℕ) : ℤ) by simp, rzpow_natCast]; rfl
  | negSucc k =>
    rw [show (2 * Int.negSucc k : ℤ) = -((2 * (k + 1) : ℕ) : ℤ) by
      rw [Int.negSucc_eq]; push_cast; ring, rzpow_neg_natCast, hi]; rfl

variable (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) (n : ℕ)

/-- Every integer power of the full twist is a scalar on each block. -/
theorem fullTwist_zpow_scalar {μ : YoungDiagram} (hN : μ.cells.card = n + 1)
    (u : (Hecke R q qi n)ˣ) (hu : (u : Hecke R q qi n) = heckeFullTwist R q qi n) (w : ℤ) :
    seminormalRepOf q qi hqi hq2 n hN ((u ^ w : (Hecke R q qi n)ˣ) : Hecke R q qi n)
      = rzpow q (2 * (w * contentSum μ)) • 1 := by
  have hq : IsUnit q := ⟨⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩, rfl⟩
  set ρ := seminormalRepOf q qi hqi hq2 n hN
  have h1 : Units.map ρ.toRingHom.toMonoidHom u
      = Units.map (algebraMap R _).toMonoidHom (hq.unit ^ (2 * contentSum μ)) := by
    ext1
    rw [Units.coe_map, Units.coe_map]
    change ρ u = algebraMap R _ _
    rw [hu, fullTwist_scalar q qi hqi hq2 n hN, rzpow_eq_units hq, Algebra.algebraMap_eq_smul_one]
  have h2 := congrArg Units.val (congrArg (· ^ w) h1)
  simp only [← map_zpow, ← zpow_mul] at h2
  rw [Units.coe_map, Units.coe_map] at h2
  change ρ _ = algebraMap R _ _ at h2
  rw [Algebra.algebraMap_eq_smul_one] at h2
  rw [h2, rzpow_eq_units hq, show 2 * contentSum μ * w = 2 * (w * contentSum μ) by ring]

/-- The weighted sum `∑_μ y_μ χ_μ` of the irreducible characters of `H_{n+1}(q)`. -/
noncomputable def weightedTrace (y : {μ : YoungDiagram // μ.cells.card = n + 1} → R)
    (x : Hecke R q qi n) : R :=
  ∑ μ, y μ * (seminormalRepOf q qi hqi hq2 n μ.2 x).trace

/-- **Inserting `w` full twists** multiplies the `μ`-term by `q^{2 w c(μ)}`. -/
theorem trace_mul_fullTwist_zpow (y : {μ : YoungDiagram // μ.cells.card = n + 1} → R)
    (β : Hecke R q qi n) (u : (Hecke R q qi n)ˣ)
    (hu : (u : Hecke R q qi n) = heckeFullTwist R q qi n) (w : ℤ) :
    weightedTrace q qi hqi hq2 n y (β * ((u ^ w : (Hecke R q qi n)ˣ) : Hecke R q qi n))
      = ∑ μ, y μ * (seminormalRepOf q qi hqi hq2 n μ.2 β).trace
          * twistPow q qi (w * contentSum μ.1) := by
  refine Finset.sum_congr rfl fun μ _ => ?_
  rw [map_mul, fullTwist_zpow_scalar q qi hqi hq2 n μ.2 u hu, mul_smul_comm, mul_one,
    (seminormalRepOf q qi hqi hq2 n μ.2 β).trace_smul, smul_eq_mul, twistPow_eq_rzpow q qi hqi]
  ring

/-- **The framed trace to first order in `h = q − q⁻¹`**, with the explicit second-order term
`rem`; `(q + 1)² (q⁻¹ + 1)²` is `16` at `q = 1`. Dividing by the trace of `β` gives the expansion
`1 + w ⟨c⟩_β h + O(h²)` of the ribbon-framed chirality factor. -/
theorem ribbon_framed_trace_remainder (y : {μ : YoungDiagram // μ.cells.card = n + 1} → R)
    (β : Hecke R q qi n) (w : ℤ) :
    ∃ u : (Hecke R q qi n)ˣ, (u : Hecke R q qi n) = heckeFullTwist R q qi n ∧
      (q + 1) ^ 2 * (qi + 1) ^ 2 *
          (weightedTrace q qi hqi hq2 n y (β * ((u ^ w : (Hecke R q qi n)ˣ) : Hecke R q qi n))
            - weightedTrace q qi hqi hq2 n y β
            - (w : R) * (q - qi) * ∑ μ, y μ * (seminormalRepOf q qi hqi hq2 n μ.2 β).trace
                * (contentSum μ.1 : R))
        = (q - qi) ^ 2 * ∑ μ, y μ * (seminormalRepOf q qi hqi hq2 n μ.2 β).trace
            * rem q qi (w * contentSum μ.1) := by
  refine ⟨(isUnit_heckeFullTwist q qi hqi n).unit, IsUnit.unit_spec _, ?_⟩
  rw [trace_mul_fullTwist_zpow q qi hqi hq2 n y β _ (IsUnit.unit_spec _) w, weightedTrace,
    Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, Finset.mul_sum,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun μ _ => ?_
  have h := twist_remainder q qi hqi (w * contentSum μ.1)
  push_cast at h
  linear_combination (y μ * (seminormalRepOf q qi hqi hq2 n μ.2 β).trace) * h

end QOU.SchurWeyl.JucysMurphySpectrum
