import QOU.Transcendental.MathlibExt.QBorelLevel.RootSum
import QOU.Transcendental.MathlibExt.QBorelLevel.Telescope
import QOU.Transcendental.MathlibExt.QBorelLevel.Solution

/-!
# The convergence criterion for one level

The equation `z^δ σ_q F - L^δ F = U` with convergent `U` has a convergent solution exactly when the
q-Borel transform of `U` at level `δ` vanishes at `j L` for every `δ`-th root of unity `j`.

Archimedean step: T1 convergent_solution_iff
-/

namespace MathlibExt.QBorelLevel

open Finset

variable {K E : Type*} [NontriviallyNormedField K] [NormedAddCommGroup E] [NormedSpace K E]
  [CompleteSpace E]

theorem convergent_solution_iff {q : Kˣ} (hq : 1 < ‖(q : K)‖) {δ : ℕ} (hδ : 0 < δ)
    (hδK : (δ : K) ≠ 0) {t : ℤ → K} (ht : IsLevelKernel q δ t) (ht0 : ∀ n, t n ≠ 0) {ζ : Kˣ}
    (hζ : IsPrimitiveRoot ζ δ) (L : (E →L[K] E)ˣ) {U : ℤ → E} (hU : IsConvLaurent U) :
    (∃ F : ℤ → E, IsConvLaurent F ∧ ∀ n : ℤ, ((q ^ (n - δ) : Kˣ) : K) • F (n - δ)
        - ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (F n) = U n) ↔
      ∀ j ∈ range δ, ∑' n, borelTerm ζ t L U j n = 0 := by
  have hrec : ∀ F : ℤ → E, (∀ n : ℤ, ((q ^ (n - δ) : Kˣ) : K) • F (n - δ)
        - ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (F n) = U n) ↔
      ∀ n : ℤ, t (-(n - δ)) • F (n - δ)
        - ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (t (-n) • F n) = t (-n) • U n :=
    fun F => forall_congr' fun n => borel_recurrence_iff ht (fun m => (ht0 m).isUnit)
      (((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) : E →ₗ[K] E) F U n
  obtain ⟨N, hN⟩ := hU.1
  constructor
  · rintro ⟨F, hF, h⟩ i hi
    rw [hrec] at h
    obtain ⟨N', hN'⟩ := hF.1
    have h1 : ∀ n < min N N', ∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * -n) : Kˣ) : K) •
        ∑' m, borelTerm ζ t L U j m = 0 := by
      intro n hn
      have h2 := sum_borel_values hq hδ ht hζ L hU hN (lt_of_lt_of_le hn (min_le_left _ _))
      rw [(hasSum_of_convergent_solution hq hδ ht L hU hF h n).tsum_eq,
        hN' n (lt_of_lt_of_le hn (min_le_right _ _)), smul_zero, map_zero, smul_zero] at h2
      have h3 := congrArg ((L ^ n : (E →L[K] E)ˣ) : E →L[K] E) h2
      rw [map_sum, map_zero] at h3
      rw [← h3]
      refine sum_congr rfl fun j _ => ?_
      rw [map_smul, ← ContinuousLinearMap.mul_apply, ← Units.val_mul, ← zpow_add, add_neg_cancel,
        zpow_zero, Units.val_one, ContinuousLinearMap.one_apply]
    have h4 := smul_eq_zero_of_sum_root hζ (fun j => ∑' m, borelTerm ζ t L U j m)
      (min N N' - δ) (fun r hr => h1 _ (by rw [mem_range] at hr; omega)) hi
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h4).resolve_left hδK
  · intro h
    obtain ⟨F, hF, hF'⟩ := exists_convergent_solution (N := N) hq hδ ht ht0 L hU fun n hn => by
      have h2 := sum_borel_values hq hδ ht hζ L hU hN hn
      rw [sum_eq_zero fun j hj => by rw [h j hj, map_zero, smul_zero]] at h2
      exact (eq_zero_or_eq_zero_of_smul_eq_zero h2.symm).resolve_left hδK
    exact ⟨F, hF, (hrec F).2 hF'⟩

end MathlibExt.QBorelLevel
