import QOU.Transcendental.MathlibExt.QDiffSummation.PoleBound
import QOU.Transcendental.MathlibExt.QDiffSummation.CouplingDifferentiable
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A summation gives a holomorphic solution of the triangular system

The equation holds outside the `q`-spiral first, and then on `ℂ \ {0}` by continuity.

Archimedean step: T1 IsSummation.exists_solution
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Finset Topology MathlibExt.QBorelLevel

variable {k : ℕ} {V : Fin k → Type*} [∀ i, NormedAddCommGroup (V i)] [∀ i, NormedSpace ℂ (V i)]
  [∀ i, CompleteSpace (V i)]

theorem IsSummation.exists_solution {q c : ℂ} (hq : q ≠ 0) (hc : c ≠ 0) {μ : Fin k → ℤ}
    (hμ : StrictMono μ) {A : ∀ i, (V i →L[ℂ] V i)ˣ} {U : ∀ i l, ℂ → V l →L[ℂ] V i}
    (hU : ∀ i l, i < l → DifferentiableOn ℂ (U i l) {0}ᶜ) {F : ∀ i j, ℂ → V j →L[ℂ] V i}
    (hF : IsSummation q c μ A U F) {Θ : ℂ → ℂ} (hΘ : DifferentiableOn ℂ Θ {0}ᶜ)
    (hΘq : ∀ z, z ≠ 0 → Θ (q * z) = z / c * Θ z)
    (hΘ0 : ∀ z, z ≠ 0 → OffSpiral q c z → Θ z ≠ 0)
    (hΘ1 : ∀ n : ℤ, Θ (-c * q ^ n) = 0 ∧ deriv Θ (-c * q ^ n) ≠ 0) (j : Fin k) :
    ∃ G : ∀ i, ℂ → V j →L[ℂ] V i, (∀ i, DifferentiableOn ℂ (G i) {0}ᶜ) ∧
      (∀ i z, z ≠ 0 → OffSpiral q c z → G i z = Θ z ^ (μ j - μ i) • F i j z) ∧
      (∀ i, ¬ i < j → G i = F i j) ∧
      ∀ i, i < j → ∀ z : ℂ, z ≠ 0 →
        G i (q * z) = (conjOp (scaled hc μ A i) (scaled hc μ A j) : _ →L[ℂ] _) (G i z) +
          ∑ l ∈ Ioi i, coupling c Θ μ A U j i l z (G l z) := by
  have hex : ∀ i, ∃ g : ℂ → V j →L[ℂ] V i, DifferentiableOn ℂ g {0}ᶜ ∧
      (∀ z, z ≠ 0 → OffSpiral q c z → g z = Θ z ^ (μ j - μ i) • F i j z) ∧
      (¬ i < j → g = F i j) := fun i => by
    rcases lt_trichotomy i j with h | rfl | h
    · obtain ⟨g, hg, he⟩ := (hF.pole i j h).exists_holomorphic hΘ hΘ0 hΘ1
      exact ⟨g, hg, he, fun h' => absurd h h'⟩
    · refine ⟨F i i, ?_, fun z _ _ => by rw [sub_self, zpow_zero, one_smul], fun _ => rfl⟩
      rw [show F i i = fun _ => ContinuousLinearMap.id ℂ (V i) from funext (hF.diag i)]
      exact differentiableOn_const _
    · have h0 : F i j = fun _ => 0 := funext (hF.lower i j h)
      refine ⟨F i j, ?_, fun z _ _ => by rw [h0, smul_zero], fun _ => rfl⟩
      rw [h0]; exact differentiableOn_const _
  choose G hG hGF hG0 using hex
  refine ⟨G, hG, hGF, hG0, fun i hi => ?_⟩
  have hoff : ∀ z, z ≠ 0 → OffSpiral q c z → G i (q * z) =
      (conjOp (scaled hc μ A i) (scaled hc μ A j) : _ →L[ℂ] _) (G i z) +
        ∑ l ∈ Ioi i, coupling c Θ μ A U j i l z (G l z) := fun z hz ho => by
    have hqz : OffSpiral q c (q * z) := fun n hn => ho (n - 1) (by
      rw [zpow_sub_one₀ hq]; field_simp; linear_combination hn)
    have h := (gauge_iff hc μ A U Θ i j hz (hΘ0 z hz ho) (F i j (q * z)) fun l => F l j z).2
      (hF.gauge z hz ho i j)
    rw [hGF i _ (mul_ne_zero hq hz) hqz, hΘq z hz, h, hGF i z hz ho]
    congr 1
    exact sum_congr rfl fun l _ => by rw [hGF l z hz ho]
  let H : ℂ → V j →L[ℂ] V i := fun z => G i (q * z) -
    ((conjOp (scaled hc μ A i) (scaled hc μ A j) : _ →L[ℂ] _) (G i z) +
      ∑ l ∈ Ioi i, coupling c Θ μ A U j i l z (G l z))
  have hH : DifferentiableOn ℂ H {0}ᶜ := by
    refine DifferentiableOn.sub ?_ (DifferentiableOn.add ?_ (DifferentiableOn.fun_sum fun l hl =>
      differentiableOn_coupling hΘ hμ A j (mem_Ioi.1 hl) (hU i l (mem_Ioi.1 hl)) (hG l)))
    · exact (hG i).comp (differentiable_id.const_mul q).differentiableOn
        fun z hz => mul_ne_zero hq hz
    · exact ContinuousLinearMap.differentiable _ |>.comp_differentiableOn (hG i)
  have hcount : (insert 0 (Set.range fun n : ℤ => -c * q ^ n)).Countable :=
    (Set.countable_range _).insert 0
  intro z hz
  by_contra hne
  have hz' : {(0 : ℂ)}ᶜ ∈ 𝓝 z := isOpen_compl_singleton.mem_nhds hz
  have hnhds : ∀ᶠ w in 𝓝 z, H w ≠ 0 :=
    (hH.continuousOn.continuousAt hz').eventually_ne (sub_ne_zero.2 hne)
  obtain ⟨w, hw, hw'⟩ := (hcount.dense_compl ℂ).inter_nhds_nonempty hnhds
  rw [Set.mem_compl_iff, Set.mem_insert_iff, not_or] at hw
  exact hw' (sub_eq_zero.2 (hoff w hw.1 fun n hn => hw.2 ⟨n, hn.symm⟩))

end MathlibExt.QDiffSummation
