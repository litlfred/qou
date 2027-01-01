import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData.InvariantJ

/-!
# The data of an invariant nearly Kähler structure

Let a group `G` act transitively on `M` with one smooth chart at a point (`ChartedAction`), and let
`S` be a strict nearly Kähler structure on `M` for which `G` acts by automorphisms. This file proves
that `S` is the structure of invariant data (`InvariantNK.exists_data`): in the preferred charts the
metric and the almost complex structure of `S` are constant, and `∇J` at the base point satisfies
the Koszul formula in the first derivative of the invariant coframe.

This is the converse of `InvariantNK.nkStructure`. It reduces the uniqueness of an invariant
structure on a homogeneous space to algebra at one point.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §1 and §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantNK.exists_data`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}

variable {S : NKStructure C.Space} (hS : ∀ h : G, IsNKMap S S fun y : C.Space => h • y)

/-- The almost Hermitian data of an invariant structure. -/
noncomputable def InvariantHermitian.ofInvariant (D : InvariantHermitian C)
    (hS : ∀ h : G, IsNKMap S S fun y : C.Space => h • y) : InvariantHermitian C :=
  { D with
    g₀ := S.g C.base
    symm := S.g_symm C.base
    pos := S.g_pos C.base
    J₀ := S.J C.base
    sq := S.J_sq C.base
    orth := S.J_orth C.base
    g_inv := fun h hh v w => by
      have h1 := (hS (C.sec C.base * h * (C.sec C.base)⁻¹)).2.1 C.base v w
      rw [(C.mfderiv_stabiliser hh).2] at h1
      beta_reduce at h1
      rw [(C.mfderiv_stabiliser hh).1] at h1
      exact h1
    J_inv := fun h hh v => by
      have h1 := (hS (C.sec C.base * h * (C.sec C.base)⁻¹)).2.2 C.base v
      rw [(C.mfderiv_stabiliser hh).2] at h1
      beta_reduce at h1
      rw [(C.mfderiv_stabiliser hh).1] at h1
      exact h1 }

include hS in
/-- **The data of an invariant structure.** An invariant strict nearly Kähler structure is the
structure of invariant data with the given coframe. -/
theorem InvariantNK.exists_data (D : InvariantHermitian C) :
    ∃ D' : InvariantNK C, D'.Θ = D.Θ ∧ (∀ x, S.g x = D'.g₀) ∧ ∀ x, S.J x = D'.J₀ := by
  have hg : S.g = fun _ => S.g C.base := funext fun x =>
    ContinuousLinearMap.ext fun v => ContinuousLinearMap.ext fun w => invariant_g hS x v w
  have hJ : S.J = fun _ => S.J C.base := funext fun x =>
    ContinuousLinearMap.ext fun v => invariant_J hS x v
  let D₀ := D.ofInvariant hS
  have hn : ∀ (x : C.Space) (X v w : E6), D₀.g₀ (S.nablaJ x X v) w =
      D₀.g₀ (D₀.J₀ (fderiv ℝ D₀.Θ 0 X v) - fderiv ℝ D₀.Θ 0 X (D₀.J₀ v)) w +
        (metricDeriv D₀.g₀ (fderiv ℝ D₀.Θ 0) X (D₀.J₀ v) w +
          metricDeriv D₀.g₀ (fderiv ℝ D₀.Θ 0) (D₀.J₀ v) X w -
          metricDeriv D₀.g₀ (fderiv ℝ D₀.Θ 0) w X (D₀.J₀ v)) / 2 +
        (metricDeriv D₀.g₀ (fderiv ℝ D₀.Θ 0) X v (D₀.J₀ w) +
          metricDeriv D₀.g₀ (fderiv ℝ D₀.Θ 0) v X (D₀.J₀ w) -
          metricDeriv D₀.g₀ (fderiv ℝ D₀.Θ 0) (D₀.J₀ w) X v) / 2 := fun x X v w => by
    have h := S.nablaJ_eq x X v w
    rw [hJ, hg, christoffel, christoffel, C.chartAt_self] at h
    change D₀.g₀ (S.nablaJ x X v) w = D₀.g₀ (fderiv ℝ (chartEndo (fun _ => D₀.J₀) x v) 0 X) w +
      (fderiv ℝ (chartMetric (fun _ => D₀.g₀) x (D₀.J₀ v) w) 0 X +
        fderiv ℝ (chartMetric (fun _ => D₀.g₀) x X w) 0 (D₀.J₀ v) -
        fderiv ℝ (chartMetric (fun _ => D₀.g₀) x X (D₀.J₀ v)) 0 w) / 2 +
      (fderiv ℝ (chartMetric (fun _ => D₀.g₀) x v (D₀.J₀ w)) 0 X +
        fderiv ℝ (chartMetric (fun _ => D₀.g₀) x X (D₀.J₀ w)) 0 v -
        fderiv ℝ (chartMetric (fun _ => D₀.g₀) x X v) 0 (D₀.J₀ w)) / 2 at h
    simp only [D₀.fderiv_metric, D₀.fderiv_endo] at h
    exact h
  refine ⟨{ D₀ with
    nJ := S.nablaJ C.base
    hnJ := hn C.base
    nearly := S.nearlyKahler C.base
    anti := S.nablaJ_anti C.base
    strict := fun h0 => ?_ }, rfl, fun x => congrFun hg x, fun x => congrFun hJ x⟩
  obtain ⟨x, hx⟩ := S.strict
  refine hx (ContinuousLinearMap.ext fun X => ContinuousLinearMap.ext fun v => ?_)
  refine D₀.ext_g fun w => ?_
  rw [hn x, ← hn C.base, h0]

end QOU.Eightfold.ButruilleNK
