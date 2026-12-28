import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.FderivEndo

/-!
# Invariant nearly Kähler structures on homogeneous spaces

Let a group `G` act transitively on a space `M`, and let `φ` be one chart at a point `o` in which
each element of `G` acts smoothly (`ChartedAction`). The translates of `φ` are an atlas of `M`, with
`φ ∘ g⁻¹` for a chosen `g` with `g o = x` as the preferred chart at `x`. In these charts an
invariant tensor has the same value at every point.

`InvariantNK` is the algebraic data of an invariant strict nearly Kähler structure: a metric and an
almost complex structure at `o` that the stabiliser preserves, the invariant coframe `Θ` near `o`,
and the derivative of the almost complex structure for the Levi-Civita connection, given by the
Koszul formula in the first derivative of `Θ`. From these data `InvariantNK.nkStructure` is a strict
nearly Kähler structure on `M`, `G` acts by automorphisms (`InvariantNK.isNKMap`), and
`InvariantNK.model` is the homogeneous model of `G/H`, where `H` is the stabiliser of `o`.

The manifold has dimension 6 and the base field is `ℝ`, as in the definition of `NKStructure`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §1 and §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantNK.isNKMap`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

/-- The data of an invariant strict nearly Kähler structure: the data of an invariant almost
Hermitian structure, and the covariant derivative of the almost complex structure at the base
point. -/
structure InvariantNK {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M]
    (C : ChartedAction G M) extends InvariantHermitian C where
  nJ : E6 →L[ℝ] (E6 →L[ℝ] E6)
  /-- `nJ` is the derivative of `J₀` for the Levi-Civita connection. -/
  hnJ : ∀ X v w, g₀ (nJ X v) w =
    g₀ (J₀ (fderiv ℝ Θ 0 X v) - fderiv ℝ Θ 0 X (J₀ v)) w +
      (metricDeriv g₀ (fderiv ℝ Θ 0) X (J₀ v) w + metricDeriv g₀ (fderiv ℝ Θ 0) (J₀ v) X w -
        metricDeriv g₀ (fderiv ℝ Θ 0) w X (J₀ v)) / 2 +
      (metricDeriv g₀ (fderiv ℝ Θ 0) X v (J₀ w) + metricDeriv g₀ (fderiv ℝ Θ 0) v X (J₀ w) -
        metricDeriv g₀ (fderiv ℝ Θ 0) (J₀ w) X v) / 2
  nearly : ∀ X, nJ X X = 0
  anti : ∀ X v, nJ X (J₀ v) = -(J₀ (nJ X v))
  strict : nJ ≠ 0

namespace InvariantNK

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantNK C)

/-- **The nearly Kähler structure of invariant data.** In the preferred chart at each point the
tensors have the same value. -/
noncomputable def nkStructure : NKStructure C.Space where
  g := fun _ => D.g₀
  g_symm := fun _ => D.symm
  g_pos := fun _ => D.pos
  J := fun _ => D.J₀
  J_sq := fun _ => D.sq
  J_orth := fun _ => D.orth
  g_smooth := fun x v w => by
    rw [C.chartAt_self]
    exact (D.contDiffAt_metric v w).congr_of_eventuallyEq (D.metric_eventuallyEq x v w)
  J_smooth := fun x v => by
    rw [C.chartAt_self]
    exact (D.contDiffAt_endo v).congr_of_eventuallyEq (D.endo_eventuallyEq x v)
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
  have h0 : ∀ x : C.Space, ((C.sec (h • x))⁻¹ * h * C.sec x) • C.o = C.o := fun x => by
    change ((C.sec (h • x))⁻¹ * h * C.sec x) • C.base = C.base
    rw [mul_smul, C.sec_smul, mul_smul, C.sec_inv_smul]
  refine ⟨C.contMDiff_smul h, fun x v w => ?_, fun x v => ?_⟩
  · rw [(C.hasMFDerivAt_smul h x).mfderiv]
    exact D.g_inv _ (h0 x) v w
  · rw [(C.hasMFDerivAt_smul h x).mfderiv]
    exact D.J_inv _ (h0 x) v

/-- The strict nearly Kähler 6-manifold of invariant data on a connected Hausdorff space. -/
noncomputable def manifold [T2Space M] [ConnectedSpace M] : NKManifold6 :=
  { M := C.Space
    t2 := inferInstanceAs (T2Space M)
    connected := inferInstanceAs (ConnectedSpace M)
    nk := D.nkStructure }

/-- **The homogeneous model of invariant data.** -/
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

end InvariantNK

end QOU.Eightfold.ButruilleNK
