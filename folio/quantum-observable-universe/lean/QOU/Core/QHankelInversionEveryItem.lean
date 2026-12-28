import QOU.Core.QHankelInversionCut

/-!
# The q-Hankel transform: inversion and the sum of squares in one theorem

`prop:q-hankel-inversion-plancherel`. The two halves, `winSmall_inversion` and
`winSmall_plancherel`, are put together with the order of the limits written out. `E_n` is
`qExpEulerSum (p²) (p²) n`, `H_n(m, k)` is `kernel p t m k n`, and the transform `ĉ_n(k)` is the
finite sum `transform p t c k n`.
-/

namespace QOU.Core.QHankelInversionCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **`prop:q-hankel-inversion-plancherel`, every item.** Let `K` be an Archimedean ordered
commutative ring whose positive elements are units, `0 < p < 1` and `0 < t ≤ 1`, and let `c` be
finitely supported on `ℤ`. For every `m` and every `ε > 0` there is `M₀` such that for every
`M ≥ M₀` there is `n₀` such that for every `n ≥ n₀` the sum of `H_n(m, k) ĉ_n(k)` over
`-M ≤ k < M` differs from `E_n² c(m)` by at most `ε`, and the sum of `ĉ_n(k)²` over the same `k`
differs from `E_n² Σ c(s)²` by at most `ε`. -/
theorem q_hankel_inversion_plancherel_every_item [Archimedean K]
    (hU : ∀ x : K, 0 < x → IsUnit x) {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ}
    (ht0 : 0 < (t : K)) (ht1 : (t : K) ≤ 1) (c : ℤ →₀ K) (m : ℤ) (ε : K) (hε : 0 < ε) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      |∑ k ∈ Ico (-(M : ℤ)) M, kernel p t m k n * (∑ s ∈ c.support, kernel p t k s n * c s) -
          qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n ^ 2 * c m| ≤ ε ∧
      |∑ k ∈ Ico (-(M : ℤ)) M, (∑ s ∈ c.support, kernel p t k s n * c s) ^ 2 -
          qExpEulerSum ((p : K) ^ 2) ((p : K) ^ 2) n ^ 2 * ∑ s ∈ c.support, c s ^ 2| ≤ ε := by
  have win : ∀ (M : ℕ) (g : ℤ → K),
      ∑ k ∈ Ico (-(M : ℤ)) M, g k = ∑ i ∈ range (2 * M), g (-(M : ℤ) + i) := by
    intro M g
    symm
    refine sum_nbij' (fun i : ℕ => -(M : ℤ) + i) (fun k => (k + M).toNat) ?_ ?_ ?_ ?_ ?_
    · intro i hi; rw [mem_range] at hi; show -(M : ℤ) + i ∈ _; rw [mem_Ico]; omega
    · intro k hk; rw [mem_Ico] at hk; show (k + M).toNat ∈ _; rw [mem_range]; omega
    · intro i _; show (-(M : ℤ) + i + M).toNat = i; omega
    · intro k hk; rw [mem_Ico] at hk; show -(M : ℤ) + ((k + M).toNat : ℤ) = k; omega
    · intro i _; rfl
  obtain ⟨M₁, h1⟩ := winSmall_inversion hU hp0 hp1 ht0 ht1 c m ε hε
  obtain ⟨M₂, h2⟩ := winSmall_plancherel hU hp0 hp1 ht0 ht1 c ε hε
  refine ⟨max M₁ M₂, fun M hM => ?_⟩
  obtain ⟨n₁, h1⟩ := h1 M (le_trans (le_max_left _ _) hM)
  obtain ⟨n₂, h2⟩ := h2 M (le_trans (le_max_right _ _) hM)
  refine ⟨max n₁ n₂, fun n hn => ⟨?_, ?_⟩⟩
  · have h := h1 n (le_trans (le_max_left _ _) hn)
    rw [win, pow_two, mul_comm _ (c m)]
    exact h
  · have h := h2 n (le_trans (le_max_right _ _) hn)
    rw [win]
    simp only [pow_two] at h ⊢
    rw [mul_comm _ (∑ s ∈ c.support, c s * c s)]
    exact h

end QOU.Core.QHankelInversionCut
