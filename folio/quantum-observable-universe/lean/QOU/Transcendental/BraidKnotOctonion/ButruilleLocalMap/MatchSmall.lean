import MathlibExt.ThreeSymmetricIdentification
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.AlgebraPair

/-!
# Isotropy of dimension at most one gives a finite quotient of `S³ × S³`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.isFiniteQuotientOf_of_finrank_le_one`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames MathlibExt.ThreeSymmetric MathlibExt.LocalAction

/-- **Isotropy of dimension at most one gives a finite quotient** of each space `Y` with a simply
transitive algebra. Both pairs contain the standard form `𝔰𝔬(3) × 𝔰𝔬(3)`. -/
theorem isFiniteQuotientOf_of_finrank_le_one {X Y : NKManifold6} [SimplyConnectedSpace Y.M]
    [CompactSpace Y.M] (hX : X.IsHomogeneous) (hY : Y.IsHomogeneous) {o : Y.M} {x : X.M}
    (ho : Y.nk.nablaJ o ≠ 0) (hx : X.nk.nablaJ x ≠ 0) {Γ' Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G' : Geometry (chartAt E6 o).target (metricAt Y.nk o) (endoAt Y.nk o) Γ')
    (G : Geometry (chartAt E6 x).target (metricAt X.nk x) (endoAt X.nk x) Γ)
    {𝔸 𝔤 L : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [FiniteDimensional ℝ 𝔸] [LieRing 𝔤]
    [LieAlgebra ℝ 𝔤] [FiniteDimensional ℝ 𝔤] [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]
    (i : 𝔤 →ₗ[ℝ] 𝔸) (hi : Function.Injective i) (br : ∀ a b, i ⁅a, b⁆ = i a * i b - i b * i a)
    {j' : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj' : IsAlgebraMap Y.nk o Γ' j')
    (inj' : Function.Injective fun a => (j' a).1) (sur' : Function.Surjective fun a => (j' a).1)
    {j : L →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj : IsAlgebraMap X.nk x Γ j) (inj : Function.Injective j)
    (sur : Function.Surjective fun a => (j a).1)
    (hd : finrank ℝ (LinearMap.ker (projTangent j)) ≤ 1) : IsFiniteQuotientOf X Y := by
  have inj₀ : Function.Injective j' := fun a b h => inj' (congrArg Prod.fst h)
  have h6 : finrank ℝ E6 = 6 := finrank_euclideanSpace_fin
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s ^ 2 = 3 := by
    obtain ⟨s, hs⟩ := exists_sq_eq_three
    exact ⟨s, (sq s).trans hs⟩
  have s0 : s ≠ 0 := fun h => by rw [h] at hs; norm_num at hs
  have k0 : finrank ℝ (LinearMap.ker (projTangent j')) = 0 := by
    have : LinearMap.ker (projTangent j') = ⊥ := LinearMap.ker_eq_bot.mpr inj'
    rw [this, finrank_bot]
  obtain ⟨ι', Λ', h'⟩ := hj'.exists_pair ho G' inj₀ sur'
  obtain ⟨ι, Λ, h⟩ := hj.exists_pair hx G inj sur
  obtain ⟨-, κ', φ', a1, a2, a3, a4, m', hm', a5⟩ :=
    (h'.classification h6 hs).resolve_right (by omega)
  obtain ⟨-, κ, φ, b1, b2, b3, b4, m, hm, b5⟩ :=
    (h.classification h6 hs).resolve_right (by omega)
  let U : E6 ≃ₗ[ℝ] E6 := φ'.trans φ.symm
  have hU (v : E6) : φ (U v) = φ' v := φ.apply_symm_apply _
  have inv' (a : 𝔤) : κ' (projTangent j' a) = a := inj' (a1 _)
  -- the scale is positive
  have scale (v w : E6) : m' * X.nk.g x (U v) (U w) = m * Y.nk.g o v w := by
    have h1 := a5 v w
    have h2 := b5 (U v) (U w)
    rw [hU, hU] at h2
    change X.nk.g x (U v) (U w) = _ at h2
    change Y.nk.g o v w = _ at h1
    rw [h1, h2]; ring
  obtain ⟨v₀, hv₀⟩ : ∃ v : E6, v ≠ 0 := by
    have : Nontrivial E6 := Module.nontrivial_of_finrank_pos (R := ℝ) (by omega)
    exact exists_ne 0
  have p1 := Y.nk.g_pos o v₀ hv₀
  have p2 := X.nk.g_pos x (U v₀) fun h => hv₀ (U.map_eq_zero_iff.mp h)
  have hc : m / m' = X.nk.g x (U v₀) (U v₀) / Y.nk.g o v₀ v₀ := by
    rw [div_eq_div_iff hm' p1.ne', ← scale]; ring
  refine isFiniteQuotientOf_of_algebra hX hY G' G i hi br hj'
    (j := j ∘ₗ κ ∘ₗ U.toLinearMap ∘ₗ projTangent j') ⟨fun a => hj.mem _, fun a b => ?_⟩ sur'
    (U := U.toLinearMap) (fun a => b1 _) (c := m / m') (by rw [hc]; exact div_pos p2 p1)
    (Or.inl rfl) (fun v w => ?_) fun v => ?_
  · change j (κ (U (projTangent j' ⁅a, b⁆))) =
      structureFn _ _ (j (κ (U (projTangent j' a)))) (j (κ (U (projTangent j' b))))
    rw [← hj.lie, b2]
    congr 2
    refine φ.injective ?_
    rw [b3, hU, hU, hU, ← a3, inv', inv']
  · change X.nk.g x (U v) (U w) = m / m' * Y.nk.g o v w
    rw [div_mul_eq_mul_div, eq_div_iff hm', mul_comm, scale]
  · refine smul_right_injective E6 s0 (φ.injective ?_)
    change φ (s • U (Y.nk.J o v)) = φ (s • (1 : ℝ) • X.nk.J x (U v))
    have h1 : φ (s • X.nk.J x (U v)) = _ := b4 (U v)
    have h2 : φ' (s • Y.nk.J o v) = _ := a4 v
    rw [one_smul, h1, ← map_smul, hU, h2, hU]

end QOU.Eightfold.ButruilleNK
