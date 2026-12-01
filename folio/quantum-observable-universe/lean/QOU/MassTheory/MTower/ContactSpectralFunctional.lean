import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Matrix.Block
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Construction B: the slot spectral functional on the nucleon contact graph

Bean `qou-mx0b`, Construction B (M_tower lead, 2026-12-01). Pre-registration
`computations/probes/mtower/mx0b/constructionB_preregistration.md`.

The production slot function is `f(x) = h Σ_m ln(1 + x ε_m)`, `ε_m = q^{−(2m+1)}`, so the
spectral functional of a symmetric matrix `L` is `F(L) = Tr f(L) = h Σ_m ln det(1 + ε_m L)`.
The grounded contact Laplacian of `N` nucleons in mutual contact (`K_N`, the max-contact graph
for `N ≤ 4`) with shunt `s` and bond conductance `c` is `(s + N c)·1 − c·J` (`J` all ones).

* **B1 (cluster additivity).** `det(1 + ε (A ⊕ D)) = det(1 + εA) · det(1 + εD)`
  (`det_level_blockDiag`): `F` is additive over unlinked pieces and extensive over copies.
* **B2 (spectrum of `K_N`).** `det((a)·1 − e·J) = aᴺ⁻¹ (a − N e)` (`det_complete`), so one slot
  level gives `det(1 + ε L_{K_N}) = (1 + ε(s + Nc))^{N−1} (1 + εs)` (`det_level_complete`). The
  binding per level, relative to isolated nucleons, is `(N − 1) ln(1 + N z)`,
  `z = εc/(1 + εs) > 0`.
* **B3 (sub-pairwise, every scale).** Per level, `2 ln(1 + 3z) < 3 ln(1 + 2z)`
  (`triangle_sub_pairwise`) and `3 ln(1 + 4z) < 6 ln(1 + 2z)` (`tetra_sub_pairwise`), and the
  same after summing over any nonempty set of levels (`sum_triangle_sub_pairwise`,
  `sum_tetra_sub_pairwise`). So `B(K₃) < 3 B(K₂)` and `B(K₄) < 6 B(K₂)` for **every** shunt and
  bond scale: the connected three-body (Ursell) part is negative. The connected four-body part
  `3 ln(1+4z) + 6 ln(1+2z) − 8 ln(1+3z)` is positive (`four_body_pos`).
* **B3, infinite sum.** With `ε_m = q^{−(2m+1)}`, `q > 1`, the level series are summable
  (`summable_log_level`) and the strict bounds hold for the full slot sum
  (`tsum_triangle_sub_pairwise`, `tsum_tetra_sub_pairwise`).

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.ContactSpectralFunctional

open Matrix

/-! ### B1 — additivity over unlinked pieces -/

theorem det_level_blockDiag {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m]
    [DecidableEq n] (ε : ℝ) (A : Matrix m m ℝ) (D : Matrix n n ℝ) :
    det (1 + ε • fromBlocks A 0 0 D) = det (1 + ε • A) * det (1 + ε • D) := by
  rw [fromBlocks_smul, ← fromBlocks_one, fromBlocks_add]
  simp only [smul_zero, add_zero]
  exact det_fromBlocks_zero₂₁ _ _ _

/-! ### B2 — the complete contact graph -/

/-- `det(a·1 − e·J) = aⁿ (a − (n+1) e)` on `n + 1` vertices. -/
theorem det_complete (n : ℕ) (a e : ℝ) (ha : a ≠ 0) :
    det (a • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) - e • of (fun _ _ => (1 : ℝ))) =
      a ^ n * (a - (n + 1) * e) := by
  have hM : a • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) - e • of (fun _ _ => (1 : ℝ)) =
      a • (1 + replicateCol Unit (fun _ => -e / a) * replicateRow Unit (fun _ => (1 : ℝ))) := by
    ext i j
    simp only [sub_apply, smul_apply, add_apply, mul_apply, replicateCol_apply,
      replicateRow_apply, of_apply, smul_eq_mul, Finset.univ_unique, Finset.sum_singleton]
    field_simp
    ring
  rw [hM, det_smul, det_one_add_replicateCol_mul_replicateRow, Fintype.card_fin]
  simp only [dotProduct, one_mul, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  push_cast
  field_simp
  ring

/-- One slot level on `K_{n+1}`: `det(1 + ε L) = (1 + ε(s + (n+1)c))ⁿ (1 + εs)`, with
`L = (s + (n+1)c)·1 − c·J`. -/
theorem det_level_complete (n : ℕ) (ε s c : ℝ) (hb : 1 + ε * (s + (n + 1) * c) ≠ 0) :
    det ((1 + ε * (s + (n + 1) * c)) • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) -
        (ε * c) • of (fun _ _ => (1 : ℝ))) =
      (1 + ε * (s + (n + 1) * c)) ^ n * (1 + ε * s) := by
  rw [det_complete n _ _ hb]
  ring

/-! ### B3 — sub-pairwise binding at every scale -/

/-- `k · ln x = ln (xᵏ)` with a numeral `k`. -/
theorem nat_mul_log (k : ℕ) (x : ℝ) : (k : ℝ) * Real.log x = Real.log (x ^ k) :=
  (Real.log_pow x k).symm

theorem triangle_sub_pairwise {z : ℝ} (hz : 0 < z) :
    2 * Real.log (1 + 3 * z) < 3 * Real.log (1 + 2 * z) := by
  have e1 := nat_mul_log 2 (1 + 3 * z)
  have e2 := nat_mul_log 3 (1 + 2 * z)
  push_cast at e1 e2
  rw [e1, e2]
  apply Real.log_lt_log (by positivity)
  have key : (1 + 2 * z) ^ 3 - (1 + 3 * z) ^ 2 = z ^ 2 * (3 + 8 * z) := by ring
  have : 0 < z ^ 2 * (3 + 8 * z) := by positivity
  linarith

theorem tetra_sub_pairwise {z : ℝ} (hz : 0 < z) :
    3 * Real.log (1 + 4 * z) < 6 * Real.log (1 + 2 * z) := by
  have h : Real.log (1 + 4 * z) < 2 * Real.log (1 + 2 * z) := by
    have e2 := nat_mul_log 2 (1 + 2 * z)
    push_cast at e2
    rw [e2]
    apply Real.log_lt_log (by positivity)
    nlinarith [pow_pos hz 2]
  linarith

theorem four_body_pos {z : ℝ} (hz : 0 < z) :
    8 * Real.log (1 + 3 * z) < 3 * Real.log (1 + 4 * z) + 6 * Real.log (1 + 2 * z) := by
  have e1 := nat_mul_log 8 (1 + 3 * z)
  have e2 := nat_mul_log 3 (1 + 4 * z)
  have e3 := nat_mul_log 6 (1 + 2 * z)
  push_cast at e1 e2 e3
  rw [e1, e2, e3, ← Real.log_mul (by positivity) (by positivity)]
  apply Real.log_lt_log (by positivity)
  have key : (1 + 4 * z) ^ 3 * (1 + 2 * z) ^ 6 - (1 + 3 * z) ^ 8 =
      z ^ 3 * (8 + 138 * z + 984 * z ^ 2 + 3716 * z ^ 3 + 7848 * z ^ 4 + 8799 * z ^ 5 +
        4096 * z ^ 6) := by ring
  have : 0 < z ^ 3 * (8 + 138 * z + 984 * z ^ 2 + 3716 * z ^ 3 + 7848 * z ^ 4 + 8799 * z ^ 5 +
      4096 * z ^ 6) := by positivity
  linarith

theorem sum_triangle_sub_pairwise {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 2 * Real.log (1 + 3 * z i) < 3 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hS (fun i hi => triangle_sub_pairwise (hz i hi))

theorem sum_tetra_sub_pairwise {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 3 * Real.log (1 + 4 * z i) < 6 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hS (fun i hi => tetra_sub_pairwise (hz i hi))

/-! ### B3 for the infinite slot sum (`tsum`)

The slot levels are `ε_m = q^{−(2m+1)}`. With `z_m = ε_m c/(1 + ε_m s)`, `q > 1`, `s ≥ 0`,
`c > 0`, every series `Σ_m ln(1 + k z_m)` (`k ≥ 0`) is summable: `0 ≤ ln(1 + k z_m) ≤ k c ε_m`, and
`ε_m = q⁻¹ (q⁻²)ᵐ` is geometric (`summable_log_level`). The strict bounds hold for the full sums
(`tsum_triangle_sub_pairwise`, `tsum_tetra_sub_pairwise`). -/

/-- The slot level `ε_m = q^{−(2m+1)}`. -/
noncomputable def slotEps (q : ℝ) (m : ℕ) : ℝ := q⁻¹ ^ (2 * m + 1)

/-- The per-level coupling `z_m = ε_m c/(1 + ε_m s)`. -/
noncomputable def slotZ (q s c : ℝ) (m : ℕ) : ℝ := slotEps q m * c / (1 + slotEps q m * s)

theorem slotEps_pos {q : ℝ} (hq : 1 < q) (m : ℕ) : 0 < slotEps q m := by
  unfold slotEps; have : 0 < q⁻¹ := inv_pos.mpr (by linarith); positivity

theorem slotZ_pos {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (m : ℕ) :
    0 < slotZ q s c m := by
  have := slotEps_pos hq m
  unfold slotZ; positivity

theorem slotZ_le {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 ≤ c) (m : ℕ) :
    slotZ q s c m ≤ c * slotEps q m := by
  have he := slotEps_pos hq m
  unfold slotZ
  rw [div_le_iff₀ (by positivity)]
  nlinarith [mul_nonneg (mul_nonneg he.le hc) (mul_nonneg he.le hs)]

theorem summable_slotEps {q : ℝ} (hq : 1 < q) : Summable (slotEps q) := by
  have hq0 : 0 < q⁻¹ := inv_pos.mpr (by linarith)
  have hq1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg : Summable (fun m : ℕ => q⁻¹ * (q⁻¹ ^ 2) ^ m) :=
    (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
  convert hg using 1
  funext m
  unfold slotEps
  rw [pow_succ, pow_mul]; ring

theorem summable_log_level {q s c k : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (hk : 0 ≤ k) :
    Summable (fun m => Real.log (1 + k * slotZ q s c m)) := by
  refine Summable.of_nonneg_of_le (fun m => ?_) (fun m => ?_)
    ((summable_slotEps hq).mul_left (k * c))
  · have := slotZ_pos hq hs hc m
    exact Real.log_nonneg (by nlinarith)
  · have hz := slotZ_pos hq hs hc m
    have hle := slotZ_le hq hs hc.le m
    have h1 := Real.log_le_sub_one_of_pos (show 0 < 1 + k * slotZ q s c m by positivity)
    nlinarith

/-- **B3, infinite sum.** `Σ'_m 2 ln(1 + 3z_m) < 3 Σ'_m ln(1 + 2z_m)`: `B(K₃) < 3 B(K₂)`. -/
theorem tsum_triangle_sub_pairwise {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) :
    ∑' m, 2 * Real.log (1 + 3 * slotZ q s c m) <
      3 * ∑' m, Real.log (1 + 2 * slotZ q s c m) := by
  rw [← tsum_mul_left]
  exact Summable.tsum_lt_tsum (i := 0)
    (fun m => (triangle_sub_pairwise (slotZ_pos hq hs hc m)).le)
    (triangle_sub_pairwise (slotZ_pos hq hs hc 0))
    ((summable_log_level hq hs hc (by norm_num)).mul_left 2)
    ((summable_log_level hq hs hc (by norm_num)).mul_left 3)

/-- **B3, infinite sum.** `Σ'_m 3 ln(1 + 4z_m) < 6 Σ'_m ln(1 + 2z_m)`: `B(K₄) < 6 B(K₂)`. -/
theorem tsum_tetra_sub_pairwise {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) :
    ∑' m, 3 * Real.log (1 + 4 * slotZ q s c m) <
      6 * ∑' m, Real.log (1 + 2 * slotZ q s c m) := by
  rw [← tsum_mul_left]
  exact Summable.tsum_lt_tsum (i := 0)
    (fun m => (tetra_sub_pairwise (slotZ_pos hq hs hc m)).le)
    (tetra_sub_pairwise (slotZ_pos hq hs hc 0))
    ((summable_log_level hq hs hc (by norm_num)).mul_left 3)
    ((summable_log_level hq hs hc (by norm_num)).mul_left 6)

end QOU.MassTheory.MTower.ContactSpectralFunctional
