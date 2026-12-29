import MathlibExt.WeightedGraph.Cayley
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Convex.Cone.Extension
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Topology.MetricSpace.Bounded

/-!
# Amenable weighted graphs and invariant means

A *mean* on a set is a positive, normalised, linear functional on its bounded functions. A mean on the vertices of a weighted graph is
*reversible* when it gives a function on pairs and its transpose the same outflow. For a Cayley graph this says that the mean is invariant.

`WeightedGraph.amenable_iff_mean`: a weighted graph is amenable exactly when it has a reversible mean. One direction is a limit of
averages over sets with small boundary; the other is the Hahn–Banach theorem applied to the co-area inequality. The estimates for the
outflow and the co-area inequality are in `MathlibExt.WeightedGraph.Flow`, over an ordered commutative ring.

Archimedean step: T3 amenable_iff_mean

-- Ref: Følner, On groups with full Banach mean value (1955); Day, Amenable semigroups (1957).
-/

set_option autoImplicit false

open Finset Filter Topology

namespace MathlibExt.WeightedGraph

variable {I : Type*} [DecidableEq I] {G : WeightedGraph I ℝ}

/-- **Følner's theorem for weighted graphs.** A weighted graph is amenable exactly when it has a
reversible mean. -/
theorem amenable_iff_mean : G.Amenable ↔ ∃ μ : Mean I, G.Reversible μ := by
  constructor
  · -- averages over sets with small boundary converge along an ultrafilter to a reversible mean
    intro hA
    choose S hne hS using fun n : ℕ => hA 1 ((n : ℝ) + 1) one_pos (by positivity)
    let av : ℕ → (I → ℝ) → ℝ := fun n f => (∑ a ∈ S n, G.d a ^ 2 * f a) / G.mass (S n)
    have hm : ∀ n, 0 < G.mass (S n) := fun n => G.mass_pos (hne n)
    have hbd : ∀ f, Bdd f → ∃ l, Tendsto (fun n => av n f) (hyperfilter ℕ) (𝓝 l) := fun f ⟨C, hC⟩ => by
      obtain ⟨l, -, hl⟩ := (isCompact_Icc (a := -C) (b := C)).ultrafilter_le_nhds ((hyperfilter ℕ).map fun n => av n f)
        (le_principal_iff.2 (Filter.mem_map.2 (Filter.univ_mem' fun n => abs_le.1 (by
          rw [abs_div, abs_of_pos (hm n), div_le_iff₀ (hm n)]
          exact abs_sum_sq_mul_le (S n) hC))))
      exact ⟨l, hl⟩
    choose! L hL using hbd
    let μ : Mean I :=
      { toFun := L
        add := fun {f g} hf hg => by
          refine tendsto_nhds_unique (hL _ (hf.add hg)) ?_
          simp only [av, mul_add, sum_add_distrib, add_div]
          exact (hL f hf).add (hL g hg)
        smul := fun r f hf => by
          refine tendsto_nhds_unique (hL _ (hf.smul r)) ?_
          simp only [av, mul_left_comm _ r, ← mul_sum, mul_div_assoc]
          exact (hL f hf).const_mul r
        nonneg := fun {f} hf h0 => ge_of_tendsto' (hL f hf) fun n =>
          div_nonneg (sum_nonneg fun a _ => mul_nonneg (sq_nonneg _) (h0 a)) (hm n).le
        one := by
          refine tendsto_nhds_unique (hL _ ⟨1, fun _ => by simp⟩) ?_
          have h1 : ∀ n, av n (fun _ => 1) = 1 := fun n => by
            simp only [av, mul_one]; exact div_self (hm n).ne'
          simp only [h1]; exact tendsto_const_nhds }
    refine ⟨μ, fun φ ⟨C, hC⟩ f g hf hg => ?_⟩
    have h1 : Tendsto (fun n => av n f) (hyperfilter ℕ) (𝓝 (μ.toFun f)) := hL f ⟨_, fun _ => abs_le_of_outflow hC (hf _)⟩
    have h2 : Tendsto (fun n => av n g) (hyperfilter ℕ) (𝓝 (μ.toFun g)) :=
      hL g ⟨_, fun _ => abs_le_of_outflow (fun a b => hC b a) (hg _)⟩
    refine sub_eq_zero.1 (tendsto_nhds_unique (h1.sub h2) ?_)
    refine squeeze_zero_norm (a := fun n : ℕ => 2 * C * (1 / ((n : ℝ) + 1))) (fun n => ?_) ?_
    · have hC0 : 0 ≤ C := by
        obtain ⟨a, -⟩ := hne n
        exact (abs_nonneg _).trans (hC a a)
      have e : ∀ {f : I → ℝ} {φ : I → I → ℝ}, (∀ a, G.d a * f a = G.outflow φ a) →
          ∑ a ∈ S n, G.d a ^ 2 * f a = ∑ a ∈ S n, G.d a * G.outflow φ a := fun h =>
        sum_congr rfl fun a _ => by rw [← h, sq, mul_assoc]
      have h3 : G.boundary (S n) ≤ 1 / ((n : ℝ) + 1) * G.mass (S n) := by
        rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity), mul_comm]; exact hS n
      rw [Real.norm_eq_abs, ← sub_div, abs_div, abs_of_pos (hm n), div_le_iff₀ (hm n), e hf, e hg, mul_assoc]
      exact (abs_sum_outflow_sub_le (S n) hC).trans (mul_le_mul_of_nonneg_left h3 (by positivity))
    · have := tendsto_one_div_add_atTop_nhds_zero_nat.const_mul (2 * C)
      rw [mul_zero] at this
      exact this.mono_left (Nat.hyperfilter_le_atTop)
  · -- otherwise the Hahn–Banach theorem gives a bounded function on pairs whose outflow is larger by `d` than that of its transpose
    rintro ⟨μ, hμ⟩
    by_contra hA
    simp only [Amenable, not_forall, not_exists, not_and, not_le] at hA
    obtain ⟨ε, m, hε, hm, hS⟩ := hA
    obtain ⟨δ, hδ0, hδ⟩ : ∃ δ : ℝ, 0 < δ ∧ ∀ S : Finset I, δ * G.mass S ≤ G.boundary S := ⟨ε / m, div_pos hε hm, fun S => by
      rcases S.eq_empty_or_nonempty with rfl | hne
      · simp [mass, boundary]
      · rw [div_mul_eq_mul_div, div_le_iff₀ hm, mul_comm _ m]; exact (hS S hne).le⟩
    obtain ⟨φ, ⟨C, hC⟩, hφ⟩ : ∃ φ : I → I → ℝ, (∃ C, ∀ a b, |φ a b| ≤ C) ∧
        ∀ a, G.outflow φ a = G.d a + G.outflow (fun a b => φ b a) a := by
      have hinj := grad_injective hδ0 hδ
      let L : (I →₀ ℝ) →ₗ[ℝ] ℝ := Finsupp.linearCombination ℝ fun a => G.d a ^ 2
      have hc : 0 < (2 * δ)⁻¹ := by positivity
      have hL : ∀ f, |L f| ≤ (2 * δ)⁻¹ * absSum (G.grad f) := fun f => by
        rw [inv_mul_eq_div, le_div_iff₀ (by positivity), mul_comm]; exact le_absSum_grad hδ0.le hδ f
      let F : (I × I →₀ ℝ) →ₗ.[ℝ] ℝ :=
        ⟨LinearMap.range G.grad, L ∘ₗ (LinearEquiv.ofInjective G.grad hinj).symm.toLinearMap⟩
      have hF : ∀ f, F ⟨G.grad f, f, rfl⟩ = L f := fun f => by
        have e : (LinearEquiv.ofInjective G.grad hinj).symm ⟨G.grad f, f, rfl⟩ = f :=
          (LinearEquiv.symm_apply_eq _).2 rfl
        change L ((LinearEquiv.ofInjective G.grad hinj).symm ⟨G.grad f, f, rfl⟩) = L f
        rw [e]
      obtain ⟨g, hg1, hg2⟩ := exists_extension_of_le_sublinear F (fun u => (2 * δ)⁻¹ * absSum u)
        (fun c hc' u => by
          change _ * absSum (c • u) = c * (_ * absSum u)
          rw [absSum_smul hc']; ring)
        (fun u v => by rw [← mul_add]; exact mul_le_mul_of_nonneg_left (absSum_add u v) hc.le)
        (by
          rintro ⟨_, f, rfl⟩
          rw [hF]
          exact (le_abs_self _).trans (hL f))
      let φ : I → I → ℝ := fun a b => g (Finsupp.single (a, b) 1)
      refine ⟨φ, ⟨(2 * δ)⁻¹, fun a b => abs_le.2 ⟨?_, ?_⟩⟩, fun a => ?_⟩
      · have := hg2 (-Finsupp.single (a, b) 1)
        rw [map_neg, ← Finsupp.single_neg, absSum, Finsupp.sum_single_index abs_zero] at this
        simp only [abs_neg, abs_one, mul_one] at this
        linarith
      · have := hg2 (Finsupp.single (a, b) 1)
        rw [absSum, Finsupp.sum_single_index abs_zero] at this
        simpa using this
      · have h1 := hg1 ⟨G.grad (Finsupp.single a 1), _, rfl⟩
        rw [hF] at h1
        have h2 : L (Finsupp.single a 1) = G.d a ^ 2 := by simp [L]
        have h3 : g (G.grad (Finsupp.single a 1)) =
            ∑ b ∈ (G.N a).support, G.N a b * G.d a * G.d b * (φ a b - φ b a) := by
          rw [grad, Finsupp.linearCombination_single, one_smul, gradRow, map_sum]
          exact sum_congr rfl fun b _ => by rw [map_smul, map_sub, smul_eq_mul]
        have h4 : G.d a * G.outflow φ a - G.d a * G.outflow (fun a b => φ b a) a = G.d a * G.d a := by
          rw [← sq, outflow_eq φ subset_rfl, outflow_eq _ subset_rfl, mul_sum, mul_sum, ← sum_sub_distrib, ← h2, ← h1]
          refine Eq.trans (sum_congr rfl fun b _ => ?_) h3.symm
          ring
        exact mul_left_cancel₀ (G.d_pos a).ne' (by linarith)
    let g : I → ℝ := fun a => G.outflow (fun a b => φ b a) a / G.d a
    have hg : ∀ a, G.d a * g a = G.outflow (fun a b => φ b a) a := fun a => mul_div_cancel₀ _ (G.d_pos a).ne'
    have h1 := hμ φ ⟨C, hC⟩ (fun a => 1 + g a) g (fun a => by rw [mul_add, mul_one, hg, hφ]) hg
    rw [μ.add ⟨1, by simp⟩ ⟨_, fun _ => abs_le_of_outflow (fun a b => hC b a) (hg _)⟩, μ.one] at h1
    linarith

end MathlibExt.WeightedGraph
