import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.GaugeInvariance
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.ODE.ExistUnique

/-!
# The flow of a bounded Lipschitz field

For a bounded Lipschitz field `ξ` on a real Banach space, the flow exists for all time
(`exists_flow`), and every family `g` of solutions with `g 0 x = x` has the group law
(`flow_add`), is jointly continuous (`continuous_flow`), moves two points apart at most
exponentially (`dist_flow_le`), and fixes every zero of `ξ` (`flow_eq_self`).

Archimedean step: T3 Picard–Lindelöf and Grönwall
-/

open Filter Topology Set
open scoped NNReal

namespace MathlibExt.AsymptoticLinking

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {ξ : E → E} {K : ℝ≥0} {Ξ : ℝ}

lemma solution_unique (hK : LipschitzWith K ξ) {f h : ℝ → E} (hf : ∀ t, HasDerivAt f (ξ (f t)) t)
    (hh : ∀ t, HasDerivAt h (ξ (h t)) t) {t₀ : ℝ} (h0 : f t₀ = h t₀) : f = h :=
  ODE_solution_unique_univ (v := fun _ => ξ) (s := fun _ => univ) (t₀ := t₀)
    (fun _ => hK.lipschitzOnWith) (fun t => ⟨hf t, trivial⟩) (fun t => ⟨hh t, trivial⟩) h0

/-- **The flow exists for all time.** -/
theorem exists_flow [CompleteSpace E] (hK : LipschitzWith K ξ) (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ) :
    ∃ g : ℝ → E → E, (∀ x, g 0 x = x) ∧ ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t := by
  have hΞ0 : 0 ≤ Ξ := (norm_nonneg _).trans (hΞ 0)
  have loc : ∀ (A : ℝ) (x : E), ∃ α : ℝ → E, 0 < A → α 0 = x ∧
      ∀ t ∈ Ioo (-A) A, HasDerivAt α (ξ (α t)) t := by
    intro A x
    by_cases hA : 0 < A
    · have hp : IsPicardLindelof (fun _ => ξ) (tmin := -A) (tmax := A) ⟨0, by simp [hA.le]⟩ x
          (Real.toNNReal (Ξ * A)) 0 (Real.toNNReal Ξ) K := by
        refine IsPicardLindelof.of_time_independent (fun y _ => ?_) hK.lipschitzOnWith ?_
        · rw [Real.coe_toNNReal _ hΞ0]; exact hΞ y
        · rw [Real.coe_toNNReal _ hΞ0, Real.coe_toNNReal _ (by positivity)]
          simp
      obtain ⟨α, h0, hα⟩ := hp.exists_eq_forall_mem_Icc_hasDerivWithinAt₀
      exact ⟨α, fun _ => ⟨h0, fun t ht =>
        (hα t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2)⟩⟩
    · exact ⟨fun _ => x, fun h => absurd h hA⟩
  choose α hα using loc
  have ext : ∀ (A B : ℝ), 0 < A → A ≤ B → ∀ x, EqOn (α A x) (α B x) (Ioo (-A) A) := by
    intro A B hA hAB x
    have hB := hA.trans_le hAB
    refine ODE_solution_unique_of_mem_Ioo (v := fun _ => ξ) (s := fun _ => univ) (t₀ := 0)
      (fun _ _ => hK.lipschitzOnWith) ⟨by linarith, hA⟩ (fun t ht => ⟨(hα A x hA).2 t ht, trivial⟩)
      (fun t ht => ⟨(hα B x hB).2 t ⟨by linarith [ht.1], ht.2.trans_le hAB⟩, trivial⟩) ?_
    rw [(hα A x hA).1, (hα B x hB).1]
  refine ⟨fun t x => α (|t| + 1) x t, fun x => (hα _ x (by positivity)).1, fun x t => ?_⟩
  have hA : 0 < |t| + 1 := by positivity
  have ht : t ∈ Ioo (-(|t| + 1)) (|t| + 1) := abs_lt.1 (lt_add_one _)
  refine ((hα _ x hA).2 t ht).congr_of_eventuallyEq ?_
  filter_upwards [Ioo_mem_nhds ht.1 ht.2] with s hs
  have hsA : 0 < |s| + 1 := by positivity
  have hs' : s ∈ Ioo (-(|s| + 1)) (|s| + 1) := abs_lt.1 (lt_add_one _)
  rcases le_total (|s| + 1) (|t| + 1) with h | h
  · exact ext _ _ hsA h x hs'
  · exact (ext _ _ hA h x hs).symm

variable {g : ℝ → E → E} (h0 : ∀ x, g 0 x = x)
  (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t)
include h0 hd

lemma flow_add (hK : LipschitzWith K ξ) (s t : ℝ) (x : E) : g (s + t) x = g s (g t x) := by
  have h1 : ∀ r, HasDerivAt (fun r => g (r + t) x) (ξ (g (r + t) x)) r := fun r =>
    (hd x (r + t)).comp_add_const r t
  have := solution_unique hK h1 (hd (g t x)) (t₀ := 0) (by simp [h0])
  exact congrFun this s

omit h0 in
lemma lipschitz_time (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ) (x : E) :
    LipschitzWith (Real.toNNReal Ξ) fun t => g t x := by
  refine lipschitzWith_of_nnnorm_deriv_le (fun t => (hd x t).differentiableAt) fun t => ?_
  rw [(hd x t).deriv]
  rw [← NNReal.coe_le_coe, coe_nnnorm, Real.coe_toNNReal _ ((norm_nonneg _).trans (hΞ 0))]
  exact hΞ _

lemma dist_flow_le (hK : LipschitzWith K ξ) (t : ℝ) (x y : E) :
    dist (g t x) (g t y) ≤ dist x y * Real.exp (K * |t|) := by
  rcases le_total 0 t with ht | ht
  · have := dist_le_of_trajectories_ODE (v := fun _ => ξ) (K := K) (a := 0) (b := t)
      (f := fun s => g s x) (g := fun s => g s y) (δ := dist x y) (fun _ => hK)
      (fun s _ => (hd x s).continuousAt.continuousWithinAt) (fun s _ => (hd x s).hasDerivWithinAt)
      (fun s _ => (hd y s).continuousAt.continuousWithinAt) (fun s _ => (hd y s).hasDerivWithinAt)
      (by simp [h0]) t (right_mem_Icc.2 ht)
    simpa [abs_of_nonneg ht] using this
  · have hr : ∀ z s, HasDerivAt (fun s => g (-s) z) (-ξ (g (-s) z)) s := fun z s => by
      have h := (hd z (-s)).scomp s (hasDerivAt_neg s)
      convert h using 1
      · rfl
      · simp
    have := dist_le_of_trajectories_ODE (v := fun _ z => -ξ z) (K := K) (a := 0) (b := -t)
      (f := fun s => g (-s) x) (g := fun s => g (-s) y) (δ := dist x y) (fun _ => hK.neg)
      (fun s _ => (hr x s).continuousAt.continuousWithinAt) (fun s _ => (hr x s).hasDerivWithinAt)
      (fun s _ => (hr y s).continuousAt.continuousWithinAt) (fun s _ => (hr y s).hasDerivWithinAt)
      (by simp [h0]) (-t) (right_mem_Icc.2 (by linarith))
    simpa [abs_of_nonpos ht] using this

lemma lipschitz_space (hK : LipschitzWith K ξ) (t : ℝ) :
    LipschitzWith (Real.toNNReal (Real.exp (K * |t|))) (g t) := by
  refine LipschitzWith.of_dist_le_mul fun x y => ?_
  rw [Real.coe_toNNReal _ (Real.exp_pos _).le, mul_comm]
  exact dist_flow_le h0 hd hK t x y

lemma continuous_flow (hK : LipschitzWith K ξ) (hΞ : ∀ x, ‖ξ x‖ ≤ Ξ) :
    Continuous (Function.uncurry g) := by
  have h : Continuous fun p : ℝ × E => g p.1 p.2 :=
    continuous_prod_of_continuous_lipschitzWith (fun p : ℝ × E => g p.1 p.2) (Real.toNNReal Ξ)
      (fun t => (lipschitz_space h0 hd hK t).continuous) fun x => lipschitz_time hd hΞ x
  exact h

lemma flow_eq_self (hK : LipschitzWith K ξ) {x : E} (hx : ξ x = 0) (t : ℝ) : g t x = x := by
  have h1 : ∀ s, HasDerivAt (fun _ : ℝ => x) (ξ x) s := fun s => by
    rw [hx]; exact hasDerivAt_const s x
  exact congrFun (solution_unique hK (hd x) h1 (t₀ := 0) (h0 x)) t

/-- A set that contains every point where `ξ ≠ 0` is mapped to itself. -/
lemma flow_mem (hK : LipschitzWith K ξ) {D : Set E} (hD : ∀ x, ξ x ≠ 0 → x ∈ D) (t : ℝ) {x : E}
    (hx : x ∈ D) : g t x ∈ D := by
  by_cases h : ξ (g t x) = 0
  · have h1 := flow_eq_self h0 hd hK h (-t)
    rw [← flow_add h0 hd hK, neg_add_cancel, h0] at h1
    rwa [← h1]
  · exact hD _ h

end MathlibExt.AsymptoticLinking
