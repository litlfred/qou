import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorTangle

/-!
# Products of disjoint tangle generators near zero coupling

For small `κ ≠ 0` the product `e_0 e_2 ⋯ e_{2k}` of tangle generators of the KZ monodromy of
`so(N)` or `sp(N)` is not zero, since its limit `K_{01} K_{23} ⋯` is not zero.

Archimedean step: T1 `eventually_cups_ne_zero`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open Filter Topology QOU.MathlibExt.Braid PairExtension HeckeTemperleyLieb.YangBaxterBraidAction
open RMatrixBraid

/-- **Disjoint tangle generators have a nonzero product near zero coupling.** -/
theorem eventually_cups_ne_zero {N : ℕ} {ε : ℤˣ} {d : ℂˣ → Fin (N + 1) → ℂˣ}
    (h : IsVectorFamily ε d) {M k : ℕ} (hk : 2 * k ≤ M) :
    ∀ᶠ κ in 𝓝[≠] (0 : ℂ), cups (fun j : Fin (M + 1) => tangle (zPar κ)
      (rPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ) (kzVec h M κ (σ j) : Op (N + 1) M)) k ≠ 0 := by
  have lim (k : ℕ) : Tendsto (fun κ => cups (fun j : Fin (M + 1) => tangle (zPar κ)
      (rPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ) (kzVec h M κ (σ j) : Op (N + 1) M)) k) (𝓝[≠] 0)
      (𝓝 (cups (fun j : Fin (M + 1) =>
        opA (N + 1) M (strand (capCup (cupT (d 1)) (capT (d 1))) M j)) k)) := by
    have one (i : ℕ) : Tendsto (fun κ => eN (fun j : Fin (M + 1) => tangle (zPar κ)
        (rPar (sgn ℂ ε : ℂ) (N + 1 : ℕ) κ) (kzVec h M κ (σ j) : Op (N + 1) M)) i) (𝓝[≠] 0)
        (𝓝 (eN (fun j : Fin (M + 1) =>
          opA (N + 1) M (strand (capCup (cupT (d 1)) (capT (d 1))) M j)) i)) := by
      unfold eN
      split_ifs with hi
      · exact tendsto_tangle_kzVec h M ⟨i, hi⟩
      · exact tendsto_const_nhds
    induction k with
    | zero => exact one 0
    | succ k ih => exact ih.mul (one _)
  refine (lim k).eventually_ne ?_
  rw [← map_cups (opA (N + 1) M)]
  exact fun h0 => cups_capCup_ne_zero (d 1) hk
    ((map_eq_zero_iff (opE (N + 1) (M + 2)) (opE (N + 1) (M + 2)).injective).1 h0)

end QOU.KohnoBCD.BMWTensor
