import QOU.Transcendental.HyperbolicVolume.Approximation.TruncSetSubset

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `mem_truncSet_of_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `mem_truncSet_of_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

/-- An interior point (all barycentric weights positive) lies in a truncated tetrahedron. -/
theorem mem_truncSet_of_pos (hv : Function.Injective v) {p : H3} {lam : Fin 4 → ℝ}
    (hlam : ∀ i, 0 < lam i) (hp : liftH p = ∑ i, lam i • liftB (v i)) :
    ∃ n : ℕ, p ∈ geodSimplex (Sum.inl ∘ truncPt hv (Nat.one_div_pos_of_nat (n := n))) := by
  set L := ∑ i, lam i
  have hL : 0 < L := Finset.sum_pos (fun i _ => hlam i) Finset.univ_nonempty
  set m := Finset.univ.inf' Finset.univ_nonempty lam
  have hm : 0 < m := (Finset.lt_inf'_iff _).2 fun i _ => hlam i
  have hmi : ∀ i, m ≤ lam i := fun i => Finset.inf'_le _ (Finset.mem_univ i)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (div_pos hm hL)
  refine ⟨n, ?_⟩
  set ε : ℝ := 1 / ((n : ℝ) + 1)
  have hε : 0 < ε := Nat.one_div_pos_of_nat
  rw [truncSimplex_eq]
  set C := L / (1 + 4 * ε)
  have hC : C ≤ L := div_le_self hL.le (by linarith)
  have hεC : ε * C ≤ m := by
    have : ε * L < m := by rwa [lt_div_iff₀ hL] at hn
    nlinarith
  refine ⟨fun i => lam i - ε * C, fun i => by linarith [hmi i], ?_⟩
  rw [hp]
  have hsum : ∑ i, (lam i - ε * C) = C := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    simp only [C]; field_simp; ring
  simp only [inVert, bary, smul_add, Finset.sum_add_distrib, smul_smul, Finset.smul_sum]
  rw [Finset.sum_comm (f := fun i j => ((lam i - ε * C) * ε) • liftB (v j))]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_smul, ← add_smul]
  congr 1
  rw [← Finset.sum_mul, hsum]; ring

end Exhaust
end QOU.HyperbolicVolume
