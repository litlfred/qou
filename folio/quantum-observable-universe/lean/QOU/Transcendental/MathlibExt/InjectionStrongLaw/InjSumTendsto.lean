import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import MathlibExt.TruncatedEdgeProduct
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.AeExistsLevel
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.BoundedTendsto
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableEdgeProd
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableTruncError
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.TendstoCardInjections

/-!
# Sums over injections: the strong law

Archimedean step: T3 `injSum_tendsto`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {f : Edge I → Bool → ℝ → ℝ}
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

/-- **Strong law for sums over injections.** Let `(y_s)` be i.i.d. variables indexed by the unordered
pairs of natural numbers, `I` a finite linear order, and for each pair `a < b` in `I` let `f e true`,
`f e false` be integrable functions with the same mean `m e`. Then almost surely
`N^{-|I|} ∑_g ∏_{a<b} f (g a < g b) (y_{g a, g b}) → ∏_{a<b} m`, the sum running over the injections
`g : I → {0, …, N-1}`. Only first moments of `f` are assumed. -/
theorem injSum_tendsto (hf : ∀ e b, Measurable (f e b)) (hi : ∀ e b, Integrable (f e b) ν)
    (m : Edge I → ℝ) (hm : ∀ e b, ∫ x, f e b x ∂ν = m e) :
    ∀ᵐ y ∂(arrayLaw ν), Tendsto (fun N : ℕ =>
      (∑ g ∈ injections I N, edgeProd f g fun e => y (edgeLabel g e)) / (N : ℝ) ^ Fintype.card I) atTop
        (𝓝 (∏ e, m e)) := by
  set n := Fintype.card I
  set μp := Measure.pi fun _ : Edge I => ν
  let c : ℕ → (I ↪ ℕ) → ℝ := fun K g => ∫ z, edgeProd (truncate f K) g z ∂μp
  have hiK (K : ℕ) (g : I ↪ ℕ) : Integrable (edgeProd (truncate f K) g) μp :=
    Integrable.of_bound (measurable_edgeProd (measurable_truncate hf K) g).aestronglyMeasurable _
      (Eventually.of_forall (abs_edgeProd_truncate_le K g))
  have hmean (g : I ↪ ℕ) : ∫ z, edgeProd f g z ∂μp = ∏ e, m e := by
    unfold edgeProd
    rw [integral_fintype_prod_eq_prod (fun e => f e (decide (g e.1.1 < g e.1.2)))]
    exact Finset.prod_congr rfl fun e _ => hm e _
  have hc (K : ℕ) (g : I ↪ ℕ) : |c K g - ∏ e, m e| ≤ ∫ z, truncError f K z ∂μp := by
    rw [← hmean g, abs_sub_comm, ← integral_sub (integrable_edgeProd hi g) (hiK K g)]
    refine (abs_integral_le_integral_abs).trans ?_
    exact integral_mono ((integrable_edgeProd hi g).sub (hiK K g)).abs (integrable_truncError hf hi K)
      fun z => abs_edgeProd_sub_le K g z
  have H1 : ∀ᵐ y ∂(arrayLaw ν), ∀ K : ℕ, Tendsto (fun N : ℕ =>
      (∑ g ∈ injections I N, (edgeProd (truncate f K) g (fun e => y (edgeLabel g e)) - c K g)) / (N : ℝ) ^ n) atTop (𝓝 0) := by
    refine ae_all_iff.2 fun K => ?_
    refine bounded_tendsto (F := fun g z => edgeProd (truncate f K) g z - c K g)
      (B := (K : ℝ) ^ Fintype.card (Edge I) + (K : ℝ) ^ Fintype.card (Edge I))
      (fun g => (measurable_edgeProd (measurable_truncate hf K) g).sub_const _) (fun g z => ?_) fun g => ?_
    · refine (abs_sub _ _).trans (add_le_add (abs_edgeProd_truncate_le K g z) ?_)
      have := norm_integral_le_of_norm_le_const (μ := μp) (f := edgeProd (truncate f K) g)
        (Eventually.of_forall fun z => (Real.norm_eq_abs _).le.trans (abs_edgeProd_truncate_le K g z))
      simpa using this
    · rw [integral_sub (hiK K g) (integrable_const _), integral_const]
      simp [c, μp]
  have H2 : ∀ᵐ y ∂(arrayLaw ν), ∀ r : ℕ, ∃ K : ℕ, ∫ z, truncError f K z ∂μp ≤ 1 / ((r : ℝ) + 1) ∧
      ∀ N, (injections I N).card ≠ 0 →
        ∑ g ∈ injections I N, truncError f K (fun e => y (edgeLabel g e)) < 1 / ((r : ℝ) + 1) * (injections I N).card :=
    ae_all_iff.2 fun r => ae_exists_level hf hi Nat.one_div_pos_of_nat
  filter_upwards [H1, H2] with y h1 h2
  have hZ : Tendsto (fun N : ℕ =>
      (∑ g ∈ injections I N, (edgeProd f g (fun e => y (edgeLabel g e)) - ∏ e, m e)) / (N : ℝ) ^ n) atTop (𝓝 0) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨r, hr⟩ := exists_nat_one_div_lt (show (0 : ℝ) < ε / 3 by positivity)
    obtain ⟨K, hK1, hK2⟩ := h2 r
    obtain ⟨N0, hN0⟩ := Metric.tendsto_atTop.1 (h1 K) (ε / 3) (by positivity)
    refine ⟨max N0 1, fun N hN => ?_⟩
    have h3 := hN0 N ((le_max_left _ _).trans hN)
    have hN1 : 1 ≤ N := (le_max_right _ _).trans hN
    have hp : (0 : ℝ) < (N : ℝ) ^ n := pow_pos (Nat.cast_pos.2 hN1) _
    rw [Real.dist_eq, sub_zero] at h3 ⊢
    have hcard : ((injections I N).card : ℝ) ≤ (N : ℝ) ^ n := by exact_mod_cast card_injections_le (I := I) N
    have hD : ∑ g ∈ injections I N, truncError f K (fun e => y (edgeLabel g e)) ≤ 1 / ((r : ℝ) + 1) * (injections I N).card := by
      by_cases h0 : (injections I N).card = 0
      · rw [Finset.card_eq_zero.1 h0]; simp
      · exact (hK2 N h0).le
    have hsplit : ∑ g ∈ injections I N, (edgeProd f g (fun e => y (edgeLabel g e)) - ∏ e, m e)
        = ∑ g ∈ injections I N, (edgeProd (truncate f K) g (fun e => y (edgeLabel g e)) - c K g)
          + ∑ g ∈ injections I N, ((edgeProd f g (fun e => y (edgeLabel g e)) - edgeProd (truncate f K) g fun e => y (edgeLabel g e))
            + (c K g - ∏ e, m e)) := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun g _ => by ring
    have hE : |∑ g ∈ injections I N, ((edgeProd f g (fun e => y (edgeLabel g e)) - edgeProd (truncate f K) g fun e => y (edgeLabel g e))
            + (c K g - ∏ e, m e))| ≤ 2 * (1 / ((r : ℝ) + 1)) * (injections I N).card := by
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      refine (Finset.sum_le_sum fun g _ => (abs_add_le _ _).trans
        (add_le_add (abs_edgeProd_sub_le K g _) ((hc K g).trans hK1))).trans ?_
      rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
      linarith
    have hr0 : (0 : ℝ) ≤ 1 / ((r : ℝ) + 1) := by positivity
    rw [hsplit, add_div]
    refine (abs_add_le _ _).trans_lt ?_
    have h5 : |(∑ g ∈ injections I N, ((edgeProd f g (fun e => y (edgeLabel g e)) - edgeProd (truncate f K) g fun e => y (edgeLabel g e))
            + (c K g - ∏ e, m e))) / (N : ℝ) ^ n| ≤ 2 * (1 / ((r : ℝ) + 1)) := by
      rw [abs_div, abs_of_pos hp, div_le_iff₀ hp]
      exact hE.trans (mul_le_mul_of_nonneg_left hcard (by positivity))
    linarith
  have h6 := hZ.add ((tendsto_card_injections I).const_mul (∏ e, m e))
  rw [zero_add, mul_one] at h6
  refine h6.congr fun N => ?_
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul]
  ring

end InjectionStrongLaw
