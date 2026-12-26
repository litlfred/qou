import QOU.Transcendental.MathlibExt.QBorelLevel.Summable

/-!
# The q-Borel transform of a convergent solution

If `F` is a convergent solution of `z^δ σ_q F - Λ F = U` with `Λ = L^δ`, and `U` is convergent,
then the coefficients `Gₙ = t₋ₙ Fₙ` of its q-Borel transform are
`Λ Gₙ = ∑_{k ≥ 0} Λ^{k+1} t_{-(n+(k+1)δ)} U_{n+(k+1)δ}`. The partial sums telescope, and the rest
`Λ^K G_{n+Kδ}` tends to zero because the q-Borel transform of `F` is entire.

Archimedean step: T1 hasSum_of_convergent_solution
-/

namespace MathlibExt.QBorelLevel

open Finset Filter Topology

variable {K E : Type*} [NontriviallyNormedField K] [NormedAddCommGroup E] [NormedSpace K E]
  [CompleteSpace E]

theorem hasSum_of_convergent_solution {q : Kˣ} (hq : 1 < ‖(q : K)‖) {δ : ℕ} (hδ : 0 < δ)
    {t : ℤ → K} (ht : IsLevelKernel q δ t) (L : (E →L[K] E)ˣ) {U F : ℤ → E}
    (hU : IsConvLaurent U) (hF : IsConvLaurent F)
    (h : ∀ n : ℤ, t (-(n - δ)) • F (n - δ)
      - ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (t (-n) • F n) = t (-n) • U n) (n : ℤ) :
    HasSum (fun k : ℕ => ((L ^ (((k : ℤ) + 1) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
        (t (-(n + (k + 1) * δ)) • U (n + (k + 1) * δ)))
      (((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (t (-n) • F n)) := by
  have hδ' : (δ : ℤ) ≠ 0 := by exact_mod_cast hδ.ne'
  have hmul : ∀ (a b : ℤ) (v : E), ((L ^ a : (E →L[K] E)ˣ) : E →L[K] E)
      (((L ^ b : (E →L[K] E)ˣ) : E →L[K] E) v) = ((L ^ (a + b) : (E →L[K] E)ˣ) : E →L[K] E) v := by
    intro a b v
    rw [zpow_add, Units.val_mul, ContinuousLinearMap.mul_apply]
  have hinj : ∀ c : ℤ, Function.Injective fun k : ℕ => n + ((k : ℤ) + c) * δ := by
    intro c a b hab
    have : ((a : ℤ) + c) = b + c := mul_right_cancel₀ hδ' (add_left_cancel hab)
    omega
  have hS : Summable (fun k : ℕ => ((L ^ (((k : ℤ) + 1) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
        (t (-(n + (k + 1) * δ)) • U (n + (k + 1) * δ))) := by
    have h1 := (Summable.of_norm (summable_norm_borel hq hδ ht L hU)).comp_injective (hinj 1)
    refine (((L ^ (-n) : (E →L[K] E)ˣ) : E →L[K] E).summable h1).congr fun k => ?_
    simp only [Function.comp_apply]
    rw [hmul]
    congr 3; ring
  have hlim : Tendsto (fun k : ℕ => ((L ^ (((k : ℤ) + 1) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
      (t (-(n + k * δ)) • F (n + k * δ))) atTop (𝓝 0) := by
    have h1 := ((Summable.of_norm (summable_norm_borel hq hδ ht L hF)).comp_injective
      (hinj 0)).tendsto_atTop_zero
    have h2 := (((L ^ ((δ : ℤ) - n) : (E →L[K] E)ˣ) : E →L[K] E).continuous.tendsto 0).comp h1
    rw [map_zero] at h2
    refine h2.congr fun k => ?_
    simp only [Function.comp_apply, add_zero]
    rw [hmul]
    congr 3; ring
  have hpart : ∀ k : ℕ, ∑ i ∈ range k, ((L ^ (((i : ℤ) + 1) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
        (t (-(n + (i + 1) * δ)) • U (n + (i + 1) * δ))
      = ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E) (t (-n) • F n)
        - ((L ^ (((k : ℤ) + 1) * δ) : (E →L[K] E)ˣ) : E →L[K] E)
          (t (-(n + k * δ)) • F (n + k * δ)) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have h1 := h (n + (k + 1) * δ)
      rw [show n + ((k : ℤ) + 1) * δ - δ = n + k * δ by ring] at h1
      rw [sum_range_succ, ih, ← h1, map_sub, hmul,
        show ((k : ℤ) + 1) * δ + δ = (((k + 1 : ℕ) : ℤ) + 1) * δ by push_cast; ring]
      push_cast
      abel
  have h3 := hS.hasSum.tendsto_sum_nat
  simp only [hpart] at h3
  have h4 := (tendsto_const_nhds (x := ((L ^ (δ : ℤ) : (E →L[K] E)ˣ) : E →L[K] E)
    (t (-n) • F n))).sub hlim
  rw [sub_zero] at h4
  rw [← tendsto_nhds_unique h3 h4]
  exact hS.hasSum

end MathlibExt.QBorelLevel
