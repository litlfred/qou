import QOU.Transcendental.BringsSurface.QuotientChart
import QOU.Transcendental.BringsSurface.RegularLocusCovering
import MathlibExt.CoveringVoltage
import MathlibExt.CyclicRotationCharacter

/-!
# The voltage of a small loop round a branch point

Let a finite group `G` act faithfully by holomorphic maps on a connected Hausdorff Riemann
surface `M`. Off the singular set the orbit map is a regular covering
(`QOU.BringsSurface.RegularLocusCovering.regularLocus_covering`,
`MathlibExt.CoveringVoltage.isRegular_regularLocus`), so every loop of the regular part of
`M / G` has a voltage in `G` (`MathlibExt.CoveringVoltage.voltage`).

At a point `p` with stabiliser of order `k`, take the chart `ψ` onto `B(0, r)` in which the
stabiliser acts by `k`-th roots of unity (`QOU.BringsSurface.QuotientChart.exists_quotient_chart`).
For `0 < ε < r` the circle `σ(t) = ψ⁻¹(ε e^{2πit/k})` misses the singular set: by the slice
property only the stabiliser can fix a point of the chart, and it multiplies the nonzero
coordinate by a root of unity that is `1` only for the identity. The image of `σ` in `M / G` is
the small loop once round the branch value, `σ` is its lift from `σ(0)`, and `σ(1) = g • σ(0)` for
the preimage `g` of `e^{2πi/k}`, which generates the stabiliser. So the voltage of the small loop
is a generator of the stabiliser (`exists_branch_voltage`).

Archimedean step: T3 exists_branch_voltage
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BringsSurface.BranchVoltage

open Set Function Complex MathlibExt.SingularSet
open scoped Manifold Real

universe u v

variable {M : Type u} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]

/-- **The voltage of a small loop round a branch point** is a generator of the stabiliser. For
every point `p` there are a chart `ψ` at `p` onto `B(0, r)` and a generator `g` of the stabiliser
of `p` such that, for `0 < ε < r`, the circle `t ↦ ψ⁻¹(ε e^{2πit/k})` is a path `σ` of the regular
locus from `x₀ = ψ⁻¹(ε)` to `g • x₀`, and the loop `π ∘ σ` of the regular part of `M / G` has
voltage `g` at `x₀`. -/
theorem exists_branch_voltage [T2Space M] [ConnectedSpace M] {G : Type v} [Group G]
    [Finite G] [MulAction G M] [FaithfulSMul G M]
    (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) (p : M) :
    letI := regularAction G M
    ∃ (ψ : OpenPartialHomeomorph M ℂ) (r : ℝ) (k : ℕ) (g : G),
      0 < r ∧ 0 < k ∧ p ∈ ψ.source ∧ ψ p = 0 ∧ ψ.target = Metric.ball 0 r ∧
      Subgroup.zpowers g = MulAction.stabilizer G p ∧ k = Nat.card (MulAction.stabilizer G p) ∧
      ∀ ε : ℝ, 0 < ε → ε < r →
        ∃ (x₀ : ↥(singularSet G M)ᶜ) (σ : Path x₀ (g • x₀)),
          x₀.1 = ψ.symm ε ∧ (∀ t, (σ t).1 = ψ.symm (ε * exp (2 * π * I * (t : ℝ) / k))) ∧
          MathlibExt.CoveringVoltage.voltage
            (RegularLocusCovering.regularLocus_covering G M hhol).2.2
            MathlibExt.CoveringVoltage.isRegular_regularLocus x₀
            (σ.map continuous_quotient_mk')
            (MathlibExt.CoveringVoltage.isRegular_regularLocus.comp_smul g x₀) = g := by
  letI := regularAction G M
  obtain ⟨χ, ψ, r, k, hr, hk0, hpψ, hψp, hψt, -, -, -, -, -, -, -, d, hdinj, hrot, hslice,
    hdsurj, hk⟩ := QuotientChart.exists_quotient_chart hhol p
  obtain ⟨h, hh, hgen⟩ := MathlibExt.CyclicRotationCharacter.exists_generator d hdinj hk
    hdsurj (Complex.isPrimitiveRoot_exp k hk0.ne')
  refine ⟨ψ, r, k, h, hr, hk0, hpψ, hψp, hψt, ?_, hk, fun ε hε hεr => ?_⟩
  · have := MonoidHom.map_zpowers (MulAction.stabilizer G p).subtype h
    rw [Subgroup.coe_subtype] at this
    rw [← this, hgen, ← MonoidHom.range_eq_map, Subgroup.range_subtype]
  set z : ℝ → ℂ := fun t => (ε : ℂ) * exp (2 * π * I * t / k) with hz
  have hmem : ∀ t : ℝ, z t ∈ ψ.target := fun t => by
    rw [hψt, Metric.mem_ball, dist_zero_right, hz, norm_mul, Complex.norm_exp]
    have : (2 * π * I * t / k).re = 0 := by simp [Complex.div_re]
    rw [this, Real.exp_zero, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hε]
    exact hεr
  have hz0 : ∀ t, z t ≠ 0 := fun t =>
    mul_ne_zero (by exact_mod_cast hε.ne') (Complex.exp_ne_zero _)
  -- the circle misses the singular set
  have hreg : ∀ t, ψ.symm (z t) ∈ (singularSet G M)ᶜ := fun t ⟨g, hg1, hgx⟩ => by
    have hs : ψ.symm (z t) ∈ ψ.source := ψ.map_target (hmem t)
    have hst := hslice g _ hs (hgx.symm ▸ hs)
    obtain ⟨-, hψg⟩ := hrot ⟨g, hst⟩ _ hs
    rw [show (⟨g, hst⟩ : MulAction.stabilizer G p).1 = g from rfl, hgx, ψ.right_inv (hmem t)] at hψg
    have hd1 : d ⟨g, hst⟩ = 1 := (mul_eq_right₀ (hz0 t)).1 hψg.symm
    exact hg1 (congrArg Subtype.val (hdinj (hd1.trans (map_one d).symm)))
  have h0 : z 0 = ε := by simp [hz]
  have h1 : ψ.symm (z 1) = (h : G) • ψ.symm (z 0) := by
    have hs : ψ.symm (z 0) ∈ ψ.source := ψ.map_target (hmem 0)
    obtain ⟨hs', hψs'⟩ := hrot h _ hs
    rw [ψ.right_inv (hmem 0), hh] at hψs'
    rw [← ψ.left_inv hs', hψs']
    congr 1
    simp only [hz, Complex.ofReal_one, Complex.ofReal_zero, mul_one, mul_zero, zero_div,
      Complex.exp_zero]
    ring
  set x₀ : ↥(singularSet G M)ᶜ := ⟨ψ.symm (z 0), hreg 0⟩ with hx₀
  have hcont : Continuous fun t : unitInterval => (⟨ψ.symm (z t), hreg t⟩ : ↥(singularSet G M)ᶜ) :=
    Continuous.subtype_mk (ψ.continuousOn_symm.comp_continuous
      (f := fun t : unitInterval => z t) (by fun_prop) fun t => hmem t) _
  let σ : Path x₀ ((h : G) • x₀) :=
    { toFun := fun t => ⟨ψ.symm (z t), hreg t⟩
      continuous_toFun := hcont
      source' := rfl
      target' := Subtype.ext (by exact h1.trans rfl) }
  refine ⟨x₀, σ, by simp [hx₀, h0], fun t => rfl, ?_⟩
  rw [MathlibExt.CoveringVoltage.voltage_eq_iff]
  have hl := ((RegularLocusCovering.regularLocus_covering G M hhol).2.2.eq_liftPath_iff'
    (γ := (σ.map continuous_quotient_mk').toContinuousMap) (e := x₀) (γ_0 := by simp; rfl)
    (Γ := σ.toContinuousMap)).2 ⟨rfl, by simp⟩
  show (h : G) • x₀ = MathlibExt.CoveringMonodromy.lift _ _ _ 1
  unfold MathlibExt.CoveringMonodromy.lift
  rw [← hl]
  simp

end QOU.BringsSurface.BranchVoltage
