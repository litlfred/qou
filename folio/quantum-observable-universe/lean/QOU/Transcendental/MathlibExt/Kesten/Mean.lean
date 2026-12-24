import MathlibExt.WeightedGraph.Cayley
import Mathlib.Analysis.Normed.Group.Bounded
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
averages over sets with small boundary; the other is the Hahn–Banach theorem applied to the co-area inequality. The averages, the
outflow and the co-area inequality are in `MathlibExt.WeightedGraph.Flow`, over an ordered field.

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
    choose S hne hS using fun n : ℕ => hA (1 / ((n : ℝ) + 1)) (by positivity)
    have hbd : ∀ f, Bdd f → ∃ l, Tendsto (fun n => G.average (S n) f) (hyperfilter ℕ) (𝓝 l) := fun f ⟨C, hC⟩ => by
      obtain ⟨l, -, hl⟩ := (isCompact_Icc (a := -C) (b := C)).ultrafilter_le_nhds ((hyperfilter ℕ).map fun n => G.average (S n) f)
        (le_principal_iff.2 (Filter.mem_map.2 (Filter.univ_mem' fun n => abs_le.1 (abs_average_le (hne n) hC))))
      exact ⟨l, hl⟩
    choose! L hL using hbd
    let μ : Mean I :=
      { toFun := L
        add := fun {f g} hf hg => by
          refine tendsto_nhds_unique (hL _ (hf.add hg)) ?_
          simp only [average, mul_add, sum_add_distrib, add_div]
          exact (hL f hf).add (hL g hg)
        smul := fun r f hf => by
          refine tendsto_nhds_unique (hL _ (hf.smul r)) ?_
          simp only [average, mul_left_comm _ r, ← mul_sum, mul_div_assoc]
          exact (hL f hf).const_mul r
        nonneg := fun {f} hf h0 => ge_of_tendsto' (hL f hf) fun n =>
          div_nonneg (sum_nonneg fun a _ => mul_nonneg (sq_nonneg _) (h0 a)) (G.mass_pos (hne n)).le
        one := by
          refine tendsto_nhds_unique (hL _ ⟨1, fun _ => by simp⟩) ?_
          have h1 : ∀ n, G.average (S n) (fun _ => 1) = 1 := fun n => by
            simp only [average, mul_one]; exact div_self (G.mass_pos (hne n)).ne'
          simp only [h1]; exact tendsto_const_nhds }
    have hμ : ∀ f, Bdd f → Tendsto (fun n => G.average (S n) f) (hyperfilter ℕ) (𝓝 (μ.toFun f)) := hL
    refine ⟨μ, fun φ ⟨C, hC⟩ => ?_⟩
    have h1 := hμ (G.flow φ) ⟨_, flow_bdd hC⟩
    have h2 := hμ (G.flow fun a b => φ b a) ⟨_, flow_bdd fun a b => hC b a⟩
    refine sub_eq_zero.1 (tendsto_nhds_unique (h1.sub h2) ?_)
    refine squeeze_zero_norm (a := fun n : ℕ => 2 * C * (1 / ((n : ℝ) + 1))) (fun n => ?_) ?_
    · refine (average_flow_sub (hne n) hC).trans (mul_le_mul_of_nonneg_left ?_ ?_)
      · exact (div_le_iff₀ (G.mass_pos (hne n))).2 (hS n)
      · obtain ⟨a, -⟩ := hne n
        linarith [(abs_nonneg _).trans (hC a a)]
    · have := tendsto_one_div_add_atTop_nhds_zero_nat.const_mul (2 * C)
      rw [mul_zero] at this
      exact this.mono_left (Nat.hyperfilter_le_atTop)
  · -- otherwise the Hahn–Banach theorem gives a bounded function on pairs whose outflow is larger by `1` than that of its transpose
    rintro ⟨μ, hμ⟩
    by_contra hA
    simp only [Amenable, not_forall, not_exists, not_and, not_le] at hA
    obtain ⟨δ, hδ0, hS⟩ := hA
    have hδ : ∀ S : Finset I, δ * G.mass S ≤ G.boundary S := fun S => by
      rcases S.eq_empty_or_nonempty with rfl | hne
      · simp [mass, boundary]
      · exact (hS S hne).le
    obtain ⟨φ, ⟨C, hC⟩, hφ⟩ : ∃ φ : I → I → ℝ, (∃ C, ∀ a b, |φ a b| ≤ C) ∧
        ∀ a, G.flow φ a = 1 + G.flow (fun a b => φ b a) a := by
      have hinj := grad_injective hδ0 hδ
      let L : (I →₀ ℝ) →ₗ[ℝ] ℝ := Finsupp.linearCombination ℝ fun a => G.d a ^ 2
      have hL : ∀ f, |L f| ≤ (2 * δ)⁻¹ * absSum (G.grad f) := fun f => le_absSum_grad hδ0 hδ f
      let F : (I × I →₀ ℝ) →ₗ.[ℝ] ℝ :=
        ⟨LinearMap.range G.grad, L ∘ₗ (LinearEquiv.ofInjective G.grad hinj).symm.toLinearMap⟩
      have hF : ∀ f, F ⟨G.grad f, f, rfl⟩ = L f := fun f => by
        have e : (LinearEquiv.ofInjective G.grad hinj).symm ⟨G.grad f, f, rfl⟩ = f :=
          (LinearEquiv.symm_apply_eq _).2 rfl
        change L ((LinearEquiv.ofInjective G.grad hinj).symm ⟨G.grad f, f, rfl⟩) = L f
        rw [e]
      have hc : 0 < (2 * δ)⁻¹ := by positivity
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
        have h4 : G.d a ^ 2 * G.flow φ a - G.d a ^ 2 * G.flow (fun a b => φ b a) a = G.d a ^ 2 := by
          rw [flow_eq φ subset_rfl, flow_eq _ subset_rfl, ← sum_sub_distrib, ← h2, ← h1]
          refine Eq.trans (sum_congr rfl fun b _ => ?_) h3.symm
          ring
        have h5 : 0 < G.d a ^ 2 := pow_pos (G.d_pos a) 2
        exact mul_left_cancel₀ h5.ne' (by linarith)
    have h1 := hμ φ ⟨C, hC⟩
    rw [funext hφ, μ.add ⟨1, by simp⟩ ⟨_, flow_bdd (φ := fun a b => φ b a) fun a b => hC b a⟩,
      μ.one] at h1
    linarith

end MathlibExt.WeightedGraph
