import QOU.Transcendental.BringsSurface.QuotientChart
import MathlibExt.CyclicRotationCharacter

/-!
# Local monodromy at a branch point

Let a finite group `G` act faithfully by holomorphic maps on a connected Hausdorff Riemann
surface `M`, and let `p ∈ M` have stabiliser of order `k`. In the quotient chart
`χ(π x) = ψ(x)ᵏ` at `π p` (`QOU.BringsSurface.QuotientChart.exists_quotient_chart`), take the
small loop `t ↦ χ⁻¹(εᵏ e^{2πit})` once around the branch value `0`. It lifts to the path
`σ(t) = ψ⁻¹(ε e^{2πit/k})` of `M`, and the lift ends at `g • σ(0)`, where `g` generates the
stabiliser of `p` (`exists_local_monodromy`).

The rotation character `d` of the stabiliser is injective and takes every `k`-th root of unity,
so the preimage `g` of the primitive root `e^{2πi/k}` generates the stabiliser
(`MathlibExt.CyclicRotationCharacter.exists_generator`). In the chart `ψ`, `g` multiplies by
`e^{2πi/k}`, which carries `σ(0) = ψ⁻¹(ε)` to `σ(1) = ψ⁻¹(ε e^{2πi/k})`.

Archimedean step: T3 exists_local_monodromy
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BringsSurface.LocalMonodromy

open Set Function Complex
open scoped Manifold Real

universe u v

variable {M : Type u} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]

/-- **Local monodromy.** At every point `p`, there are a quotient chart `χ` at `π p`, a chart
`ψ` at `p` onto `B(0, r)` and a generator `g` of the stabiliser of `p` such that, for every
`0 < ε < r`, the path `σ(t) = ψ⁻¹(ε e^{2πit/k})` is a continuous lift of the loop
`t ↦ χ⁻¹(εᵏ e^{2πit})` that starts at `ψ⁻¹(ε)` and ends at `g • ψ⁻¹(ε)`. -/
theorem exists_local_monodromy [T2Space M] [ConnectedSpace M] {G : Type v} [Group G]
    [Finite G] [MulAction G M] [FaithfulSMul G M]
    (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) (p : M) :
    ∃ (χ : OpenPartialHomeomorph (MulAction.orbitRel.Quotient G M) ℂ)
      (ψ : OpenPartialHomeomorph M ℂ) (r : ℝ) (k : ℕ) (g : G),
      0 < r ∧ 0 < k ∧ p ∈ ψ.source ∧ ψ p = 0 ∧ ψ.target = Metric.ball 0 r ∧
      Subgroup.zpowers g = MulAction.stabilizer G p ∧ k = Nat.card (MulAction.stabilizer G p) ∧
      ∀ ε : ℝ, 0 < ε → ε < r →
        let σ : ℝ → M := fun t => ψ.symm (ε * exp (2 * π * I * t / k))
        Continuous σ ∧ σ 0 = ψ.symm ε ∧ σ 1 = g • σ 0 ∧
        ∀ t : ℝ, Quotient.mk (MulAction.orbitRel G M) (σ t) =
          χ.symm ((ε : ℂ) ^ k * exp (2 * π * I * t)) := by
  obtain ⟨χ, ψ, r, k, hr, hk0, hpψ, hψp, hψt, -, -, -, -, hχ, -, -, d, hdinj, hrot, -, hdsurj,
    hk⟩ := QuotientChart.exists_quotient_chart hhol p
  have hk' : (k : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hk0.ne'
  obtain ⟨h, hh, hgen⟩ := MathlibExt.CyclicRotationCharacter.exists_generator d hdinj hk
    hdsurj (Complex.isPrimitiveRoot_exp k hk0.ne')
  refine ⟨χ, ψ, r, k, h, hr, hk0, hpψ, hψp, hψt, ?_, hk, fun ε hε hεr => ?_⟩
  · have := MonoidHom.map_zpowers (MulAction.stabilizer G p).subtype h
    rw [Subgroup.coe_subtype] at this
    rw [← this, hgen, ← MonoidHom.range_eq_map, Subgroup.range_subtype]
  have hmem : ∀ t : ℝ, (ε : ℂ) * exp (2 * π * I * t / k) ∈ ψ.target := fun t => by
    rw [hψt, Metric.mem_ball, dist_zero_right, norm_mul, Complex.norm_exp]
    have : (2 * π * I * t / k).re = 0 := by simp [Complex.div_re]
    rw [this, Real.exp_zero, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hε]
    exact hεr
  have h0 : (ε : ℂ) * exp (2 * π * I * ((0 : ℝ) : ℂ) / k) = ε := by simp
  refine ⟨?_, by simp only; rw [h0], ?_, fun t => ?_⟩
  · exact ψ.continuousOn_symm.comp_continuous (by fun_prop) hmem
  · simp only
    rw [h0]
    have hs : ψ.symm ε ∈ ψ.source := ψ.map_target (h0 ▸ hmem 0)
    obtain ⟨hs', hψs'⟩ := hrot h _ hs
    rw [ψ.right_inv (h0 ▸ hmem 0), hh] at hψs'
    rw [← ψ.left_inv hs', hψs']
    congr 1
    push_cast
    ring_nf
  · simp only
    rw [← hχ _ (hmem t), mul_pow, ← Complex.exp_nat_mul]
    congr 2
    field_simp

end QOU.BringsSurface.LocalMonodromy
