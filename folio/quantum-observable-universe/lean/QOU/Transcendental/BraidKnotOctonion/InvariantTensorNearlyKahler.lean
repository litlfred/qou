import QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler.FderivEndo

/-!
# Invariant nearly Kähler structures from tensor fields in one chart

Let a group `G` act transitively on `M`, with one chart `φ` at a base point (`ChartedAction`).
`InvariantTensors` is a metric and an almost complex structure in the chart `φ` that each `g` in `G`
preserves, where `g` is defined in the chart. In contrast to `InvariantHermitian`, no section of
`G → M` and no coframe are necessary: the tensors are smooth, and a section need not be.

`NearlyKahlerTensors` adds the covariant derivative of the almost complex structure at the base
point, given by the Koszul formula. From these data `NearlyKahlerTensors.nkStructure` is a strict
nearly Kähler structure on `M`, and `NearlyKahlerTensors.model` is the homogeneous model of `G/H`,
where `H` is the stabiliser of the base point.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §1.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.NearlyKahlerTensors.isNKMap`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology

open Filter

namespace NearlyKahlerTensors

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : NearlyKahlerTensors C)

/-- **The nearly Kähler structure of invariant tensors.** -/
noncomputable def nkStructure : NKStructure C.Space where
  g := fun _ => D.g 0
  g_symm := fun _ => D.symm
  g_pos := fun _ => D.pos
  J := fun _ => D.J 0
  J_sq := fun _ => D.sq
  J_orth := fun _ => D.orth
  g_smooth := fun x v w => by
    rw [C.chartAt_self]
    exact ((D.g_smooth.clm_apply contDiffAt_const).clm_apply
      contDiffAt_const).congr_of_eventuallyEq (D.metric_eventuallyEq x v w)
  J_smooth := fun x v => by
    rw [C.chartAt_self]
    exact (D.J_smooth.clm_apply contDiffAt_const).congr_of_eventuallyEq (D.endo_eventuallyEq x v)
  nablaJ := fun _ => D.nJ
  nablaJ_eq := fun x X v w => by
    rw [christoffel, christoffel, C.chartAt_self]
    simp only [D.fderiv_metric, D.fderiv_endo]
    exact D.hnJ X v w
  nearlyKahler := fun _ => D.nearly
  nablaJ_anti := fun _ => D.anti
  strict := ⟨C.base, D.strict⟩

/-- **The group acts by automorphisms.** -/
theorem isNKMap (h : G) : IsNKMap D.nkStructure D.nkStructure fun x : C.Space => h • x := by
  have h0 (x : C.Space) : ((C.sec (h • x))⁻¹ * h * C.sec x) • C.φ.symm 0 = C.o := by
    rw [C.symm_zero]
    change ((C.sec (h • x))⁻¹ * h * C.sec x) • C.base = C.base
    rw [mul_smul, C.sec_smul, mul_smul, C.sec_inv_smul]
  have h1 (x : C.Space) : C.move ((C.sec (h • x))⁻¹ * h * C.sec x) 0 = 0 := by
    rw [ChartedAction.move, h0, C.zero]
  refine ⟨C.contMDiff_smul h, fun x v w => ?_, fun x v => ?_⟩
  · rw [(C.hasMFDerivAt_smul h x).mfderiv]
    have h2 := D.g_move _ 0 C.zero_mem ((h0 x).symm ▸ C.mem) v w
    rw [h1] at h2
    exact h2
  · rw [(C.hasMFDerivAt_smul h x).mfderiv]
    have h2 := D.J_move _ 0 C.zero_mem ((h0 x).symm ▸ C.mem) v
    rw [h1] at h2
    exact h2.symm

/-- The strict nearly Kähler 6-manifold of invariant tensors on a connected Hausdorff space. -/
noncomputable def manifold [T2Space M] [ConnectedSpace M] : NKManifold6 :=
  { M := C.Space
    t2 := inferInstanceAs (T2Space M)
    connected := inferInstanceAs (ConnectedSpace M)
    nk := D.nkStructure }

/-- **The homogeneous model of invariant tensors.** -/
noncomputable def model [T2Space M] [ConnectedSpace M] (H : Subgroup G)
    (hH : ∀ g : G, g • C.o = C.o ↔ g ∈ H) : HomogeneousModel G H where
  X := D.manifold
  act := C.homeo
  act_one := one_smul G (α := C.Space)
  act_mul := mul_smul (α := G) (β := C.Space)
  act_aut := fun g => ⟨D.isNKMap g, D.isNKMap g⁻¹⟩
  o := C.base
  transitive := fun x => ⟨C.sec x, C.sec_smul x⟩
  stabiliser := hH

end NearlyKahlerTensors

end QOU.Eightfold.ButruilleNK
