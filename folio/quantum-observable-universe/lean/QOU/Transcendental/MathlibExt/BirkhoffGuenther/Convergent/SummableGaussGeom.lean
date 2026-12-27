import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent.NormUnitZpowNegLe

/-!
# The scalar equation of the Birkhoff–Guenther reduction: `summable_gauss_geom`

A step of `Convergent`.

Archimedean step: T2 summable_gauss_geom
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

theorem summable_gauss_geom {p K : ℝ} (hp0 : 0 ≤ p) (hp : p < 1) (hK : 0 ≤ K) :
    Summable fun k : ℕ => K ^ (k + 1) * p ^ (k * (k - 1) / 2) := by
  have ht : Tendsto (fun n : ℕ => K * p ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hp0 hp).const_mul K
  obtain ⟨N, hN⟩ := (ht.eventually
      (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))).exists_forall_of_atTop
  refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
  filter_upwards [eventually_ge_atTop N] with k hk
  rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity), Nat.triangle_succ,
      pow_add p,
    pow_succ K (k + 1)]
  calc K ^ (k + 1) * K * (p ^ (k * (k - 1) / 2) * p ^ k)
      = (K * p ^ k) * (K ^ (k + 1) * p ^ (k * (k - 1) / 2)) := by ring
    _ ≤ 1 / 2 * (K ^ (k + 1) * p ^ (k * (k - 1) / 2)) := by gcongr; exact (hN k hk).le

end MathlibExt.BirkhoffGuenther
