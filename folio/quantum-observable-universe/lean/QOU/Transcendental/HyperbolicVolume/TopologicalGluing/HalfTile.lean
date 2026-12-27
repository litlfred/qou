import MathlibExt.StraightDegree.Orientation
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Centre
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.OpenTile

/-!
# The tetrahedron of half size generates the local homology at its centre

The interior of a tetrahedron is an open subset of the glued space, and the tetrahedron of half size is a straight simplex in
it. So its class generates the local homology of the glued space at the centre, over any commutative ring.

Archimedean step: T3 span_halfTile
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.CycleClass MathlibExt.StraightDegree MathlibExt.OrderedConeCocycle MathlibExt.LocalHomology
  MathlibExt.HalfSimplex

/-- The vertices of the tetrahedron of half size, as vectors. -/
def halfVec (k : Fin 4) : Fin 4 → ℝ := fun j => 1 / 8 + if j = k then 1 / 2 else 0

/-- These vectors are a basis. -/
def halfBasis : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ) :=
  basisOfLinearIndependentOfCardEqFinrank (b := halfVec) (by
    refine Fintype.linearIndependent_iff.2 fun c hc => ?_
    have h1 : ∀ j, (∑ k, c k) / 8 + c j / 2 = 0 := fun j => by
      have h := congrFun hc j
      rw [Finset.sum_apply] at h
      have h' := (sum_mul_add_ite c (1 / 8 : ℝ) (1 / 2) j).symm.trans h
      rw [Pi.zero_apply] at h'
      linarith
    have h2 : ∑ j : Fin 4, ((∑ k, c k) / 8 + c j / 2) = 0 := Finset.sum_eq_zero fun j _ => h1 j
    rw [Finset.sum_add_distrib, Finset.sum_const, ← Finset.sum_div, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h2
    intro j
    have := h1 j
    push_cast at h2
    linarith) (by simp)

/-- The affine geometry of the interior, oriented by these vectors. -/
def tileGeom : Geom 3 (Fin 4 → ℝ) OpenTile where
  L := Subtype.val
  φ := ∑ k, LinearMap.proj k
  φ_L y := by rw [LinearMap.sum_apply]; exact y.2.2
  ind := Topology.IsInducing.subtypeVal
  rank := by simp
  ω := halfBasis.det
  ω_ne h := by
    have := halfBasis.det_self
    rw [h] at this
    exact zero_ne_one this

/-- The tetrahedron of half size, as a simplex of the interior. -/
def halfSimplex : C(Δ 3, OpenTile) where
  toFun t := ⟨fun j => ((lin half t).1 j : ℝ), fun j => by
      show (0 : ℝ) < ((lin half t).1 j : ℝ)
      rw [lin_half]; positivity, by
      have := congrArg NNReal.toReal (sum_coord (lin half t))
      rwa [NNReal.coe_sum, NNReal.coe_one] at this⟩
  continuous_toFun := Continuous.subtype_mk (continuous_pi fun k => by
    have h : Continuous fun s : Δ 3 => ((s.1 k : NNReal) : ℝ) :=
      NNReal.continuous_coe.comp ((continuous_apply k).comp continuous_subtype_val)
    exact h.comp (linC half).continuous) _

/-- **The tetrahedron of half size generates the local homology at its centre.** -/
theorem span_halfTile (R : Type) [CommRing R] {n : ℕ} (G : Gluing n) [T1Space (GluedSimplices G)] (i : Fin n)
    (h : single (halfTile G i) (1 : R) ∈ relCyc (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))) 2) :
    Submodule.span R {relCls _ 2 ⟨single (halfTile G i) (1 : R), h⟩} = ⊤ := by
  have hfull : tileGeom.Full := fun y => by
    refine ⟨⋂ k, {w | 0 < w k}, isOpen_iInter_of_finite fun k => isOpen_lt continuous_const (continuous_apply k),
      mem_iInter.2 y.2.1, fun w hw h1 => ⟨⟨w, mem_iInter.1 hw, ?_⟩, rfl⟩⟩
    have h2 : (∑ k, LinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) k) w = 1 := h1
    rwa [LinearMap.sum_apply] at h2
  have hv : tileGeom.L ∘ vts halfSimplex = halfVec := by
    funext k j
    show ((lin half (vert 3 k)).1 j : ℝ) = _
    rw [lin_vert_apply]
    show ((1 / 8 + if j = k then 1 / 2 else 0 : NNReal) : ℝ) = 1 / 8 + if j = k then 1 / 2 else 0
    split_ifs <;> push_cast <;> rfl
  have hsum : ∀ (c : Fin 4 → ℝ) (j : Fin 4), (∑ k, c k • halfVec k) j = (∑ k, c k) / 8 + c j / 2 := fun c j => by
    rw [Finset.sum_apply]
    exact (sum_mul_add_ite c (1 / 8 : ℝ) (1 / 2) j).trans (by ring)
  have hc : ∀ k, 0 < centre.1 k := fun k => by norm_num [centre]
  have hcoord : ∀ {r : ℝ} {c : Fin 4 → ℝ}, r • centre.1 = ∑ k, c k • halfVec k → ∀ j, r / 4 = (∑ k, c k) / 8 + c j / 2 :=
    fun {r c} e j => by
      have := congrFun e j
      rw [hsum] at this
      rw [← this]; show r / 4 = r * (1 / 4); ring
  have H : tileGeom.Marks (openTile G i) (Quot.mk _ (i, centre)) halfSimplex ⟨centre.1, hc, centre.2.1.2⟩ :=
    { straight := fun j t => by
        refine ⟨1, one_pos, fun a => (t.1 a : ℝ), fun a => (t.1 a).2, ?_⟩
        funext m
        show (1 : ℝ) * ((lin half (lin (fv 2 j) t)).1 m : ℝ) = _
        rw [one_mul, lin_lin, Finset.sum_apply, lin_apply, NNReal.coe_sum]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [NNReal.coe_mul]
        rfl
      map_eq := rfl
      nbhd := ⟨univ, isOpen_univ, (isOpenEmbedding_openTile G i).injective.injOn, subset_univ _, subset_univ _⟩
      off := by
        rintro j ⟨r, hr, c, -, e⟩
        rw [← Function.comp_assoc, hv] at e
        let c' : Fin 4 → ℝ := j.insertNth (0 : ℝ) c
        have e1 : ∑ k, c' k • halfVec k = ∑ a, c a • (halfVec ∘ j.succAbove) a := by
          rw [Fin.sum_univ_succAbove _ j]
          simp [c']
        have h1 := hcoord (e.trans e1.symm)
        have h2 := h1 j
        have h3 : ∑ m : Fin 4, r / 4 = ∑ m, ((∑ k, c' k) / 8 + c' m / 2) := Finset.sum_congr rfl fun m _ => h1 m
        rw [Finset.sum_add_distrib, Finset.sum_const, Finset.sum_const, ← Finset.sum_div, Finset.card_univ, Fintype.card_fin,
          nsmul_eq_mul, nsmul_eq_mul] at h3
        have h4 : c' j = 0 := by simp [c']
        rw [h4] at h2
        push_cast at h3
        linarith
      pos := by
        rw [Geom.dg, hv, deg_of_mem]
        · show ((SignType.sign (halfBasis.det halfVec) : SignType) : ℤ) = 1
          rw [show halfVec = ⇑halfBasis from (coe_basisOfLinearIndependentOfCardEqFinrank _ _).symm, halfBasis.det_self]; simp
        · refine ⟨1, one_pos, fun _ => 1 / 4, fun _ => by norm_num, ?_⟩
          funext m
          rw [hsum]
          show (1 : ℝ) * (1 / 4) = _
          norm_num }
  exact Geom.Marks.span_cls (k := R) hfull (isOpenEmbedding_openTile G i).isLocalHomeomorph H

end QOU.HyperbolicVolume.TopologicalGluing

end
