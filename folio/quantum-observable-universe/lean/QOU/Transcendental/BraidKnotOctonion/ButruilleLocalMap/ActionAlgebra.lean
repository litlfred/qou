import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.OrbitAlgebra
import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler

/-!
# The Lie algebra of a transitive group with an invariant nearly Kähler structure

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.exists_action_algebra`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter NormedSpace MathlibExt.InvariantFrames

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- **The Lie algebra of a transitive group with an invariant nearly Kähler structure.** The group
has a representation `ρ` in an algebra, and `exp 𝔤` lies in its image. If near `1` the map `Φ` gives
the value and the differential at `0` of the action of `g` in the chart as a function of `ρ g`, then
`𝔤` maps to the algebra of infinitesimal automorphisms, by the differential of `Φ`. -/
theorem ChartedAction.exists_action_algebra {G M : Type} [Group G] [TopologicalSpace M]
    [MulAction G M] {C : ChartedAction G M} {S : NKStructure C.Space}
    (hS : ∀ g : G, IsNKMap S S fun x : C.Space => g • x)
    {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6} (geo : Geometry (chartAt E6 C.base).target
      (metricAt S C.base) (endoAt S C.base) Γ)
    {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [FiniteDimensional ℝ 𝔸]
    (𝔤 : LieSubalgebra ℝ 𝔸) (ρ : G →* 𝔸) (ex : ∀ a ∈ 𝔤, ∃ g, ρ g = exp a)
    {Φ : 𝔸 → E6 × (E6 →L[ℝ] E6)} (hΦ : DifferentiableAt ℝ Φ 1)
    (Φ1 : Φ 1 = (0, ContinuousLinearMap.id ℝ E6))
    (near : ∀ᶠ A in 𝓝 (1 : 𝔸), ∀ g, ρ g = A →
      g • C.o ∈ C.φ.source ∧ Φ A = (C.move g 0, fderiv ℝ (C.move g) 0)) :
    ∃ j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6), IsAlgebraMap S C.base Γ j ∧
      ∀ a : 𝔤, frameField Γ (chartAt E6 C.base C.base, ContinuousLinearMap.id ℝ E6) (j a) =
        fderiv ℝ Φ 1 a := by
  let h := C.sec C.base
  have hb : h • C.base = C.base := C.sec_smul C.base
  have hb' : h⁻¹ • C.base = C.base := C.sec_inv_smul C.base
  have c0 : chartAt E6 C.base C.base = 0 := C.chartAt_self C.base
  refine exists_orbit_algebra geo 𝔤 (R := fun A φ => ∃ g, ρ g = A ∧
    φ = fun x : C.Space => (h * g * h⁻¹) • x) ?_ ?_ ?_ hΦ (by rw [Φ1, c0]) ?_
  · rintro A φ ⟨g, -, rfl⟩
    exact hS _
  · rintro A B φ ψ ⟨g, rfl, rfl⟩ ⟨g', rfl, rfl⟩
    refine ⟨g * g', map_mul ρ g g', funext fun x => ?_⟩
    change (h * g * h⁻¹) • (h * g' * h⁻¹) • x = _
    rw [smul_smul]
    congr 1
    group
  · intro a ha
    obtain ⟨g, hg⟩ := ex a ha
    exact ⟨_, g, hg, rfl⟩
  · filter_upwards [near] with A hA
    rintro φ ⟨g, hg, rfl⟩
    obtain ⟨h1, h2⟩ := hA g hg
    have e1 (y : C.Space) : h⁻¹ • (h * g * h⁻¹) • y = g • h⁻¹ • y := by
      rw [smul_smul, smul_smul]
      congr 1
      group
    have e2 : h⁻¹ • (h * g * h⁻¹) • C.base = g • C.base := by rw [e1, hb']
    have e3 : inChart C.base C.base (fun x : C.Space => (h * g * h⁻¹) • x) = C.move g := by
      funext u
      change C.φ (h⁻¹ • (h * g * h⁻¹) • (h⁻¹)⁻¹ • C.φ.symm u) = C.φ (g • C.φ.symm u)
      rw [inv_inv]
      have := e1 (h • C.φ.symm u : C.Space)
      exact congrArg C.φ (this.trans
        (congrArg (fun q : C.Space => g • q) (inv_smul_smul h (C.φ.symm u : C.Space))))
    refine ⟨?_, ?_⟩
    · change h⁻¹ • (h * g * h⁻¹) • C.base ∈ C.φ.source
      rw [e2]
      exact h1
    · rw [h2]
      refine Prod.ext ?_ ?_
      · change _ = C.φ (h⁻¹ • (h * g * h⁻¹) • C.base)
        rw [e2]
        change C.φ (g • C.φ.symm 0) = C.φ (g • C.o)
        rw [← C.zero, C.φ.left_inv C.mem]
      · change _ = fderiv ℝ (inChart C.base C.base _) (chartAt E6 C.base C.base)
        rw [c0, e3]

end QOU.Eightfold.ButruilleNK
