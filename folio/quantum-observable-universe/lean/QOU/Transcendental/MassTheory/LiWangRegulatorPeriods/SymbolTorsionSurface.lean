import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExistsRepSurface
import QOU.Core.MilnorK.SymbolTorsion

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `symbol_torsion_surface`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 symbol_torsion_surface
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

open MvPolynomial QOU.Core.MilnorK in
open scoped TensorProduct in
/-- **Li–Wang, Proposition 3.2, on the surface**: for a component `P` of the eigenvalue variety of
commuting `λ, μ` in the knot group of a closed braid, realised on a compact connected Riemann surface
by `l, m` (meromorphic, holomorphic and nowhere zero off a finite set `S`, `p(l, m) = 0` exactly for
`p ∈ P`), some multiple `N {l, m}` is a sum of Steinberg symbols among the nowhere zero holomorphic
functions on the complement of a finite set `T ⊇ S`. -/
theorem symbol_torsion_surface {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] [T2Space M]
    [CompactSpace M] [ConnectedSpace M]
    {n : ℕ} (β : BraidClosure n) (lw mw : FreeGroup (Fin n))
    (hcomm : PresentedGroup.mk β.rels lw * PresentedGroup.mk β.rels mw =
      PresentedGroup.mk β.rels mw * PresentedGroup.mk β.rels lw)
    (P : Ideal (MvPolynomial (Fin 2) ℂ)) (hP : P ∈ (RingHom.ker (eig ℂ β lw mw)).minimalPrimes)
    (S : Finset M) (lT mT : M → ℂ)
    (hlm : ∀ y, MeromorphicAt (inChart y lT) (chartPoint y))
    (hmm : ∀ y, MeromorphicAt (inChart y mT) (chartPoint y))
    (hld : ∀ y ∉ S, DifferentiableAt ℂ (inChart y lT) (chartPoint y))
    (hmd : ∀ y ∉ S, DifferentiableAt ℂ (inChart y mT) (chartPoint y))
    (hl0 : ∀ y ∉ S, lT y ≠ 0) (hm0 : ∀ y ∉ S, mT y ≠ 0)
    (hon : ∀ p ∈ P, ∀ y ∉ S, eval ![lT y, mT y] p = 0)
    (hgen : ∀ p ∉ P, ∃ y ∉ S, eval ![lT y, mT y] p ≠ 0)
    (l0 m0 : (FractionRing (MvPolynomial (Fin 2) ℂ ⧸ P))ˣ)
    (hl : (l0 : FractionRing (MvPolynomial (Fin 2) ℂ ⧸ P)) = algebraMap _ _ (Ideal.Quotient.mk P (X 0)))
    (hm : (m0 : FractionRing (MvPolynomial (Fin 2) ℂ ⧸ P)) = algebraMap _ _ (Ideal.Quotient.mk P (X 1))) :
    0 < addOrderOf (sym2 l0 m0) ∧ ∃ (T : Finset M) (_ : S ⊆ T)
      (f g : HoloUnits (⟨(↑T : Set M)ᶜ, T.finite_toSet.isClosed.isOpen_compl⟩ : TopologicalSpace.Opens M)),
      (∀ y, (f.1 y : ℂ) = lT y) ∧ (∀ y, (g.1 y : ℂ) = mT y) ∧
      addOrderOf (sym2 l0 m0) • (Additive.ofMul f ⊗ₜ[ℤ] Additive.ofMul g) ∈ steinberg _ := by
  haveI : P.IsPrime := hP.1.1
  obtain ⟨dec⟩ : Nonempty (DecidableEq M) := inferInstance
  obtain ⟨l1, m1, hl1, hm1, N, hN, hNx⟩ := symbol_torsion_alg (𝕜 := ℂ) β lw mw hcomm P hP
  have e : sym2 l1 m1 = sym2 l0 m0 := by rw [Units.ext (hl1.trans hl.symm), Units.ext (hm1.trans hm.symm)]
  rw [e] at hNx
  have hfin : IsOfFinAddOrder (sym2 l0 m0) := isOfFinAddOrder_iff_nsmul_eq_zero.2 ⟨N, hN, hNx⟩
  refine ⟨hfin.addOrderOf_pos, ?_⟩
  set N := addOrderOf (sym2 l0 m0)
  have hNx := addOrderOf_nsmul_eq_zero (sym2 l0 m0)
  have hon' : ∀ (T : Finset M), ∀ p ∈ P, evOn lT mT (complOf (S ∪ T)) p = 0 := fun T p hp => funext fun y =>
    hon p hp y fun h => y.2 (Finset.mem_union_left _ h)
  obtain ⟨T, f, g, hf, hg, hs⟩ := symbol_realise (fun T : Finset M => HoloUnits (complOf (S ∪ T)))
    (fun T => evOn lT mT (complOf (S ∪ T))) hon'
    (fun x => exists_rep_surface hlm hmm hld hmd hgen x) l0 m0 N hNx
  -- the representatives of `l` and `m` are `l` and `m`
  have val : ∀ (x : (FractionRing (MvPolynomial (Fin 2) ℂ ⧸ P))ˣ) (i : Fin 2) (F : M → ℂ)
      (u : HoloUnits (complOf (S ∪ T))), (x : FractionRing _) = mkK P (X i) → (∀ y ∉ S, F y ≠ 0) →
      (∀ y, eval ![lT y, mT y] (X i) = F y) → RepF P (evOn lT mT (complOf (S ∪ T))) x u →
      ∀ y : complOf (S ∪ T), (u.1 y : ℂ) = F y := by
    intro x i F u hx hF hev hu y
    have notS : ∀ y : complOf (S ∪ T), (y : M) ∉ S := fun y h => y.2 (Finset.mem_union_left _ h)
    have r : RepF P (evOn lT mT (complOf (S ∪ T))) x fun y => Units.mk0 (F y) (hF y (notS y)) :=
      ⟨X i, 1, fun h => (Ideal.IsPrime.ne_top inferInstance) ((Ideal.eq_top_iff_one _).2 h),
        by rw [hx, mkK, mkK, map_one, map_one, div_one], fun y => ⟨by simp [evOn], by
          simp only [evOn, Pi.ringHom_apply, map_one, mul_one, Units.val_mk0]; exact (hev y).symm⟩⟩
    rw [RepF.unique (hon' T) hu r]; rfl
  -- the relations among the representatives become Steinberg symbols in the tensor square
  have hs' : N • (Additive.ofMul f ⊗ₜ[ℤ] Additive.ofMul g) ∈ steinberg (complOf (S ∪ T)) := by
    let φ := FreeAbelianGroup.lift fun p : HoloUnits (complOf (S ∪ T)) × HoloUnits (complOf (S ∪ T)) =>
      Additive.ofMul p.1 ⊗ₜ[ℤ] Additive.ofMul p.2
    have hle : steinbergOf (HoloUnits (complOf (S ∪ T))) ≤ (steinberg (complOf (S ∪ T))).comap φ := by
      refine (AddSubgroup.closure_le _).2 ?_
      rintro _ (⟨a, a', b, rfl⟩ | ⟨a, b, b', rfl⟩ | ⟨u, v, h, rfl⟩) <;>
        simp only [SetLike.mem_coe, AddSubgroup.mem_comap, map_sub, FreeAbelianGroup.lift_apply_of, φ]
      · rw [ofMul_mul, TensorProduct.add_tmul, sub_sub, sub_self]; exact zero_mem _
      · rw [ofMul_mul, TensorProduct.tmul_add, sub_sub, sub_self]; exact zero_mem _
      · exact AddSubgroup.subset_closure ⟨u, v, h, rfl⟩
    have := hle hs
    rwa [AddSubgroup.mem_comap, map_nsmul, FreeAbelianGroup.lift_apply_of] at this
  refine ⟨S ∪ T, Finset.subset_union_left, f, g,
    val l0 0 lT f hl hl0 (fun y => by simp) hf, val m0 1 mT g hm hm0 (fun y => by simp) hg, hs'⟩

end QOU.MassTheory.LiWangRegulatorPeriods
