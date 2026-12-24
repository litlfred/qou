import QOU.Transcendental.MathlibExt.QBorelLevel.Summable

/-!
# The q-Borel values at the operators `j L`, summed over the roots of unity

Let `U` vanish below `N`, and let `Λ = L^δ`. For `n < N`, the sum over the `δ`-th roots of unity
`j` of `(j L)^{-n}` applied to the q-Borel value of `U` at `j L` is `δ` times
`∑_{k ≥ 0} Λ^{k+1} t_{-(n+(k+1)δ)} U_{n+(k+1)δ}`: only the indices that agree with `n` modulo `δ`
remain.

Archimedean step: T1 sum_borel_values
-/

namespace MathlibExt.QBorelLevel

open Finset

variable {K E : Type*} [NontriviallyNormedField K] [NormedAddCommGroup E] [NormedSpace K E]
  [CompleteSpace E]

theorem sum_borel_values {q : Kˣ} (hq : 1 < ‖(q : K)‖) {δ : ℕ} (hδ : 0 < δ) {t : ℤ → K}
    (ht : IsLevelKernel q δ t) {ζ : Kˣ} (hζ : IsPrimitiveRoot ζ δ) (L : (E →L[K] E)ˣ)
    {U : ℤ → E} (hU : IsConvLaurent U) {N : ℤ} (hN : ∀ n < N, U n = 0) {n : ℤ} (hn : n < N) :
    ∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * -n) : Kˣ) : K) •
        ((L ^ (-n) : (E →L[K] E)ˣ) : E →L[K] E) (∑' m, borelTerm ζ t L U j m)
      = (δ : K) • ∑' k : ℕ, ((L ^ (((k : ℤ) + 1) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
          (t (-(n + (k + 1) * δ)) • U (n + (k + 1) * δ)) := by
  have hS := summable_norm_borel hq hδ ht L hU
  have hζ1 : ‖(ζ : K)‖ = 1 := by
    refine (pow_eq_one_iff_of_nonneg (norm_nonneg _) hδ.ne').1 ?_
    rw [← norm_pow, ← Units.val_pow_eq_pow_val, hζ.pow_eq_one, Units.val_one, norm_one]
  have hζn : ∀ m : ℤ, ‖((ζ ^ m : Kˣ) : K)‖ = 1 := by
    intro m; rw [Units.val_zpow_eq_zpow_val, norm_zpow, hζ1, one_zpow]
  have hSj : ∀ j : ℕ, Summable (borelTerm ζ t L U j) := by
    intro j
    refine Summable.of_norm (hS.congr fun m => ?_)
    rw [borelTerm, norm_smul, hζn, one_mul]
  set g : ℤ → E := fun m => (if (δ : ℤ) ∣ m - n then (δ : K) else 0) •
    ((L ^ (m - n) : (E →L[K] E)ˣ) : E →L[K] E) (t (-m) • U m) with hg
  have h1 : HasSum g (∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * -n) : Kˣ) : K) •
        ((L ^ (-n) : (E →L[K] E)ˣ) : E →L[K] E) (∑' m, borelTerm ζ t L U j m)) := by
    have h2 := hasSum_sum (s := range δ) fun j _ =>
      ((((L ^ (-n) : (E →L[K] E)ˣ) : E →L[K] E).hasSum (hSj j).hasSum).const_smul
        ((ζ ^ ((j : ℤ) * -n) : Kˣ) : K))
    have h3 : (fun m => ∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * -n) : Kˣ) : K) •
        ((L ^ (-n) : (E →L[K] E)ˣ) : E →L[K] E) (borelTerm ζ t L U j m)) = g := by
      funext m
      have e : ∀ j : ℕ, ((ζ ^ ((j : ℤ) * -n) : Kˣ) : K) •
          ((L ^ (-n) : (E →L[K] E)ˣ) : E →L[K] E) (borelTerm ζ t L U j m)
          = ((ζ ^ ((j : ℤ) * (m - n)) : Kˣ) : K) •
            ((L ^ (m - n) : (E →L[K] E)ˣ) : E →L[K] E) (t (-m) • U m) := by
        intro j
        rw [borelTerm, map_smul, smul_smul, ← Units.val_mul, ← zpow_add,
          ← ContinuousLinearMap.mul_apply, ← Units.val_mul, ← zpow_add]
        congr 3
        · ring_nf
        · ring_nf
      simp only [e, ← sum_smul, sum_zpow_root hζ, hg]
    rwa [h3] at h2
  have hinj : Function.Injective fun k : ℕ => n + ((k : ℤ) + 1) * δ := by
    intro a b h
    have hδ' : (δ : ℤ) ≠ 0 := by exact_mod_cast hδ.ne'
    have : ((a : ℤ) + 1) = b + 1 := mul_right_cancel₀ hδ' (add_left_cancel h)
    omega
  rw [← h1.tsum_eq, ← hinj.tsum_eq, ← tsum_const_smul'']
  · refine tsum_congr fun k => ?_
    simp only [hg, add_sub_cancel_left, dvd_mul_left, if_true]
  · intro m hm
    rw [Function.mem_support] at hm
    by_cases hd : (δ : ℤ) ∣ m - n
    · obtain ⟨c, hc⟩ := hd
      have hmN : N ≤ m := by
        by_contra hcon
        apply hm
        simp only [hg]
        rw [hN m (by omega)]; simp
      have hc0 : 0 < c := by
        by_contra hcon
        have : (δ : ℤ) * c ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) (by omega)
        omega
      refine ⟨(c - 1).toNat, ?_⟩
      have : (((c - 1).toNat : ℕ) : ℤ) = c - 1 := Int.toNat_of_nonneg (by omega)
      simp only [this]
      linarith [mul_comm (δ : ℤ) c]
    · exact absurd (by simp [hg, hd]) hm

end MathlibExt.QBorelLevel
