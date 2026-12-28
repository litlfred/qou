/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.Genus
import QOU.Transcendental.MathlibExt.RiemannSphere.MultPole
import QOU.Transcendental.MathlibExt.RiemannSphere.MultValue

/-!
# The genus from the multiplicities of a meromorphic function

Let `F` be a non-constant meromorphic function on a compact Riemann surface of genus `g`, seen as a map
to the sphere, with multiplicity `e_x` at `x`. Then

  `∑ (e_x - 1) - 2 ∑_{F(x) = ∞} e_x = 2 g - 2`

(`sum_mult`). The left side is the degree of the divisor of `dF`: at a point with a finite value `dF`
vanishes to order `e_x - 1`, and at a pole it has order `-e_x - 1`.

Archimedean step: T3 sum_mult
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface MathlibExt.RiemannHurwitzHolomorphic RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable {X : CompactRiemannSurface}

section field

variable [Algebra (Polynomial ℂ) (Mero X.X)] [Algebra (RatFunc ℂ) (Mero X.X)]
  [IsScalarTower (Polynomial ℂ) (RatFunc ℂ) (Mero X.X)]
  [IsScalarTower ℂ (Polynomial ℂ) (Mero X.X)]
  [IsScalarTower ℂ (RatFunc ℂ) (Mero X.X)] [FiniteDimensional (RatFunc ℂ) (Mero X.X)]
  [Algebra.IsSeparable (RatFunc ℂ) (Mero X.X)]

theorem sum_mult (hfin : (Function.support fun x : X.X => mult
      (meroMap (algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X)) x - 1).Finite)
    (hpole : (meroMap (algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X) ⁻¹' {infinity}).Finite)
    (hm : ∀ x, mult (meroMap (algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X)) x ≠ 0) :
    ((∑ᶠ x, (mult (meroMap (algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X)) x - 1) : ℕ) : ℤ) -
      2 * (∑ᶠ x ∈ meroMap (algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X) ⁻¹' {infinity},
        mult (meroMap (algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X)) x : ℕ) =
      2 * QOU.BringsSurface.ReyesCaroccaCorrected.genus X - 2 := by
  have hF := coordinate_not_const (k := ℂ) (E := Mero X.X)
  obtain ⟨δ, h0, -, h2, h3⟩ := coordinate_divisor_deg (k := ℂ) (F := Mero X.X)
  set F := algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X with hFdef
  choose pt hpt using fun p : Place (chart₁ ℂ (Mero X.X)) (chart₂ ℂ (Mero X.X)) =>
    mem_curvePoints_iff_ord.1 (pord_mem_curvePoints (k := ℂ) p)
  have hbij : Function.Bijective pt := by
    refine ⟨fun p q h => place_unique fun f _ => by rw [hpt p, hpt q, h], fun x => ?_⟩
    obtain ⟨p, hp⟩ := mem_curvePoints_iff.1 (ord_mem x)
    exact ⟨p, ord_injective ((hpt p).symm.trans hp.symm)⟩
  -- the coefficients of the divisor of `dF`
  have hc : ∀ p, dcoeff δ p = ((mult (meroMap F) (pt p) - 1 : ℕ) : ℤ) -
      2 * ((meroMap F ⁻¹' {infinity}).indicator (mult (meroMap F)) (pt p) : ℕ) := fun p => by
    have h1 := Nat.pos_of_ne_zero (hm (pt p))
    rw [Nat.cast_sub h1]
    rcases lt_or_ge (ord (pt p) F) 0 with h | h
    · rw [indicator_of_mem (show pt p ∈ meroMap F ⁻¹' {infinity} from (meroMap_eq _ _).1 h),
        h3 p (by rw [hpt p]; exact h), hpt p, mult_pole h]
      push_cast; ring
    · have hn : pt p ∉ meroMap F ⁻¹' {infinity} := fun hh =>
        OnePoint.coe_ne_infty _ (((meroMap_eq _ _).2 h).symm.trans hh)
      rw [indicator_of_notMem hn,
        h2 p (regular F (pt p)) (by rw [hpt p]; exact val_regular h), hpt p,
        mult_value h fun hz => hF ⟨_, (sub_eq_zero.1 hz).symm⟩]
      push_cast; ring
  have hdeg : deg ℂ δ = ∑ᶠ p, dcoeff δ p := by
    have h4 : δ = divEquiv ℂ (Mero X.X) ((divEquiv ℂ (Mero X.X)).symm δ) := by
      rw [AddEquiv.apply_symm_apply]
    conv_lhs => rw [h4]
    rw [deg_divEquiv, Finsupp.sum]
    have h5 : ∀ p, dcoeff δ p = (divEquiv ℂ (Mero X.X)).symm δ p := fun p => by
      conv_lhs => rw [h4]
      rw [dcoeff_divEquiv]
    rw [finsum_eq_sum_of_support_subset (s := ((divEquiv ℂ (Mero X.X)).symm δ).support)]
    · exact Finset.sum_congr rfl fun p _ => by
        rw [placeDeg_eq_one, Nat.cast_one, mul_one, h5]
    · intro p hp
      rw [Finset.mem_coe, Finsupp.mem_support_iff, ← h5]
      exact hp
  have hsum := finsum_comp_equiv (Equiv.ofBijective pt hbij) (f := fun x =>
    ((mult (meroMap F) x - 1 : ℕ) : ℤ) -
      2 * ((meroMap F ⁻¹' {infinity}).indicator (mult (meroMap F)) x : ℕ))
  rw [genus_eq, ← h0, hdeg, finsum_congr hc]
  refine Eq.trans ?_ hsum.symm
  have hs1 : (Function.support fun x => ((mult (meroMap F) x - 1 : ℕ) : ℤ)).Finite :=
    hfin.subset fun x hx hh => hx (by
      change ((_ : ℕ) : ℤ) = 0
      rw [show mult (meroMap F) x - 1 = 0 from hh, Nat.cast_zero])
  have hs2 : (Function.support ((meroMap F ⁻¹' {infinity}).indicator (mult (meroMap F)))).Finite :=
    hpole.subset fun x hx => mem_of_indicator_ne_zero hx
  have hs3 : (Function.support fun x =>
      (((meroMap F ⁻¹' {infinity}).indicator (mult (meroMap F)) x : ℕ) : ℤ)).Finite :=
    hs2.subset fun x hx hh => hx (by
      change ((_ : ℕ) : ℤ) = 0
      rw [show (meroMap F ⁻¹' {infinity}).indicator (mult (meroMap F)) x = 0 from hh,
        Nat.cast_zero])
  have hs4 : (Function.support fun x =>
      2 * (((meroMap F ⁻¹' {infinity}).indicator (mult (meroMap F)) x : ℕ) : ℤ)).Finite :=
    hs3.subset fun x hx hh => hx (by
      change (2 : ℤ) * _ = 0
      rw [show (((meroMap F ⁻¹' {infinity}).indicator (mult (meroMap F)) x : ℕ) : ℤ) = 0 from hh,
        mul_zero])
  rw [finsum_sub_distrib hs1 hs4, ← mul_finsum, finsum_mem_def]
  congr 1
  · exact (Nat.castAddMonoidHom ℤ).map_finsum hfin
  · exact congrArg _ ((Nat.castAddMonoidHom ℤ).map_finsum hs2)

end field

end MathlibExt.RiemannSphere
