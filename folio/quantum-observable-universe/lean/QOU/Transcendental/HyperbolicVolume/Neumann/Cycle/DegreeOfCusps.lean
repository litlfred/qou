import MathlibExt.OrbitChainsRel
import QOU.Transcendental.HyperbolicVolume.Cusped.VolumeDegree

/-!
# Every cycle of ideal tetrahedra covers the manifold the same number of times

Archimedean step: T3 CuspSystem.exists_degree
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.Neumann

open Finsupp MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree MathlibExt.OrderedConeCocycle MathlibExt.OrbitChains QOU.HyperbolicVolume

/-- **The degree of a cycle of ideal tetrahedra at the cusps** is an integer `m`: for almost every point `y` of `ℍ³`, the signs of the tetrahedra that
contain a translate `γ y` add up to `m`. The signed volumes add up to `m` times the volume of the manifold. -/
theorem CuspSystem.exists_degree {Γ S : Type} [Group Γ] [Countable Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ}
    (h : CuspSystem φ pt κ) (hd : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite) {F : Set H3} (hF : IsFundamentalDomain Γ F H3.vol)
    {n : ℕ} {c : Fin n → Fin 4 → S} (hz : d ℤ S 3 (∑ i, single (c i) 1) ∈ rel ℤ Γ S 3) :
    ∃ m : ℤ, (∀ᵐ y ∂H3.vol, HasSum (fun γ : Γ => ∑ i, (deg Hyperbolic.volForm (liftB ∘ pt ∘ c i) (liftH (γ • y)) : ℂ)) m) ∧
      ∑ i, iVol (pt ∘ c i) = m * (H3.vol F).toReal := by
  have hz' := d_sum_mem_rel ℤ ℝ hz
  have hsum : ∀ f : (Fin 4 → S) → ℝ, ((∑ i, single (c i) (1 : ℝ)).sum fun s a => a * f s) = ∑ i, f (c i) := fun f => by
    rw [← Finsupp.sum_finset_sum_index (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _]
    exact Finset.sum_congr rfl fun i _ => by rw [Finsupp.sum_single_index (zero_mul _), one_mul]
  obtain ⟨r, h1, h2⟩ := h.ideal.exists_degree Hyperbolic.nullPlanes (fun y y' m t _ => h.finite_meets hd y y' t) hF hz'
  rw [hsum] at h2
  simp only [hsum] at h1
  -- the count is an integer
  haveI : (ae H3.vol).NeBot := ae_neBot.2 fun e => by
    have h3 := H3.vol_ball basePt one_pos
    rw [e, Measure.coe_zero, Pi.zero_apply, eq_comm, ENNReal.ofReal_eq_zero] at h3
    have h4 := Real.self_lt_sinh_iff.2 one_pos
    have h5 := Real.one_lt_cosh.2 one_ne_zero
    have h6 : 0 < Real.sinh 1 * Real.cosh 1 - 1 := by nlinarith
    exact h3.not_gt (mul_pos (mul_pos two_pos Real.pi_pos) h6)
  obtain ⟨y₀, hy₀⟩ := h1.exists
  refine ⟨∑ i, orbitDeg Γ Hyperbolic.geom.ω h.ideal.b (c i) (Hyperbolic.geom.L y₀), ?_, ?_⟩
  · filter_upwards [h1] with y hy
    have h3 : ∑ i, orbitDeg Γ Hyperbolic.geom.ω h.ideal.b (c i) (Hyperbolic.geom.L y₀) = ∑ i, orbitDeg Γ Hyperbolic.geom.ω h.ideal.b (c i) (Hyperbolic.geom.L y) := by
      have := hy₀.trans hy.symm
      exact_mod_cast this
    rw [h3, Int.cast_sum]
    refine hasSum_sum fun i _ => ?_
    have hfs : (Function.support fun γ : Γ => deg Hyperbolic.geom.ω (h.ideal.b ∘ (γ • c i)) (Hyperbolic.geom.L y)).Finite :=
      deg_support_finite Hyperbolic.geom.ω h.ideal.b (c i) fun _ =>
        (h.finite_meets hd y y (c i)).subset fun γ hγ => ⟨1, 0, by simpa using hγ⟩
    have h4 : HasSum (fun γ : Γ => (deg Hyperbolic.geom.ω (h.ideal.b ∘ (γ • c i)) (Hyperbolic.geom.L y) : ℂ))
        (orbitDeg Γ Hyperbolic.geom.ω h.ideal.b (c i) (Hyperbolic.geom.L y) : ℂ) := by
      rw [orbitDeg, finsum_eq_sum _ hfs, Int.cast_sum]
      exact hasSum_sum_of_ne_finset_zero fun γ hγ => by
        rw [Set.Finite.mem_toFinset, Function.notMem_support] at hγ
        rw [hγ, Int.cast_zero]
    convert (Equiv.inv Γ).hasSum_iff.2 h4 using 1
    funext γ
    have h5 := h.ideal.deg_smul γ⁻¹ (Sum.inr ∘ c i) (γ • y)
    rw [inv_smul_smul] at h5
    exact congrArg (Int.cast (R := ℂ)) h5.symm
  · have h3 : ∑ i, iVol (pt ∘ c i) = r * (H3.vol F).toReal := by
      rw [← h2]
      exact Finset.sum_congr rfl fun i _ => (h.vol_ideal (c i)).symm
    rw [h3, ← hy₀, Int.cast_sum]

end QOU.HyperbolicVolume.Neumann

end
