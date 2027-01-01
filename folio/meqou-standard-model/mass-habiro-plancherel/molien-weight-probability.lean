import BraidKnotOctonion.NormalizedSumUnconditional
import HeckeTemperleyLieb.NumSYTPos

/-!
# The Molien weight is a probability measure on partitions

`prop:molien-weight-probability`. For `1 < q` the Molien (fake-degree) weight
`w_λ(q) = f^λ q^{-κ_λ} dim_q(λ) / [n]_q!` is strictly positive on every partition `λ ⊢ n`
and the weights sum to one. The normalisation is the general-`n` fake-degree identity
`QOU.MathlibExt.NormalizedSumUnconditional.molienSum_eq_qFactorial`; positivity is
`dimSYT_pos` together with positivity of the hook product `∏_x [h_x]_q`.

The file also defines the curvature-rank residue functional `Φ_k` with this weight
(`molienPhi`, the `Φ_k` of the high-tower residue identity in `prop:plancherel-term-7-rescaling`) and proves that the
strata of any grading split both the unit mass and the functional.

Base ring: `ℝ`, because the statement is an order statement (`1 < q`, `0 < w_λ`) and `Φ_k`
uses `Real.log` (§7c).

-- Ref: [steinberg1964] Steinberg, "Differential equations invariant under finite reflection groups"
-/


namespace QOU.MassTheory.MolienWeightProbability

open QOU.MathlibExt.MolienFakeDegreeGeneralN
open QOU.MathlibExt.QPartitionCombinatorics
open QOU.Mathlib.PartitionListBridge (toList)
open QOU.Mathlib (dimSYT)

/-- A left fold of products stays positive when the seed and every factor are positive. -/
theorem foldl_mul_pos {α : Type*} (f : α → ℝ) :
    ∀ (l : List α) (a : ℝ), 0 < a → (∀ x ∈ l, 0 < f x) →
      0 < l.foldl (fun acc x => acc * f x) a
  | [], a, ha, _ => by simpa using ha
  | x :: l, a, ha, hf => by
    simp only [List.foldl_cons]
    exact foldl_mul_pos f l (a * f x) (mul_pos ha (hf x (by simp)))
      (fun y hy => hf y (by simp [hy]))

/-- Every cell `(i, j)` of a list partition (row `i` present, `j` inside it) has hook length
at least one. -/
theorem one_le_hookLength (lam : Partition) {i j : ℕ} (hi : i < lam.length)
    (hj : j < (lam[i]?).getD 0) : 1 ≤ Partition.hookLength lam i j := by
  unfold Partition.hookLength
  rw [List.getElem?_eq_getElem hi] at hj ⊢
  simp only [Option.getD_some] at hj
  simp only [hj, if_true]
  omega

/-- **The hook product is positive for `1 < q`.** -/
theorem hookProd_pos {q : ℝ} (hq : 1 < q) (lam : Partition) : 0 < hookProd q lam := by
  unfold hookProd
  refine foldl_mul_pos _ _ 1 one_pos (fun i hi => ?_)
  rw [List.mem_range] at hi
  refine foldl_mul_pos _ _ 1 one_pos (fun j hj => ?_)
  rw [List.mem_range] at hj
  exact qBracket_pos hq (one_le_hookLength lam hi hj)

/-- **The Molien (fake-degree) weight** `w_λ(q) = f^λ q^{-κ_λ} dim_q(λ) / [n]_q!` on partitions
of `n`. -/
noncomputable def molienWeight (n : ℕ) (q : ℝ) (p : Nat.Partition n) : ℝ :=
  (dimSYT p : ℝ) * q ^ (-(contentSum (toList p))) * qDim q (toList p) / qFactorial q n

/-- **Positivity.** For `1 < q` every Molien weight is strictly positive. -/
theorem molienWeight_pos (n : ℕ) {q : ℝ} (hq : 1 < q) (p : Nat.Partition n) :
    0 < molienWeight n q p := by
  unfold molienWeight
  have hq0 : 0 < q := lt_trans one_pos hq
  have hf : (0 : ℝ) < dimSYT p := by exact_mod_cast QOU.Mathlib.dimSYT_pos p
  have hdim : 0 < qDim q (toList p) := by
    rw [qDim_eq_qFactorial_div]
    exact div_pos (qFactorial_pos hq _) (hookProd_pos hq _)
  exact div_pos (mul_pos (mul_pos hf (zpow_pos hq0 _)) hdim) (qFactorial_pos hq n)

/-- **Normalisation.** For `1 < q` the Molien weights on the partitions of `n` sum to one
(the fake-degree identity `Σ_λ f^λ q^{-κ_λ} dim_q(λ) = [n]_q!`). -/
theorem sum_molienWeight_eq_one (n : ℕ) {q : ℝ} (hq : 1 < q) :
    ∑ p : Nat.Partition n, molienWeight n q p = 1 := by
  unfold molienWeight
  rw [← Finset.sum_div]
  have h := QOU.MathlibExt.NormalizedSumUnconditional.molienSum_eq_qFactorial n q hq
  unfold molienSum at h
  rw [h, div_self (qFactorial_ne_zero hq n)]

/-- **The Molien weight is a probability measure on the partitions of `n`** for `1 < q`:
positive on every partition and of total mass one. -/
theorem molienWeight_isProbability (n : ℕ) {q : ℝ} (hq : 1 < q) :
    (∀ p : Nat.Partition n, 0 < molienWeight n q p) ∧
      ∑ p : Nat.Partition n, molienWeight n q p = 1 :=
  ⟨molienWeight_pos n hq, sum_molienWeight_eq_one n hq⟩

/-- **Stratum mass.** The Molien mass of the partitions of `n` in stratum `k` of a grading
`depth : Nat.Partition n → ℕ`. -/
noncomputable def stratumMass (n : ℕ) (q : ℝ) (depth : Nat.Partition n → ℕ) (k : ℕ) : ℝ :=
  ∑ p ∈ Finset.univ.filter (fun p => depth p = k), molienWeight n q p

/-- **The strata share the unit mass.** For any grading of the partitions of `n`, the stratum
masses over the occurring strata sum to one. -/
theorem sum_stratumMass_eq_one (n : ℕ) {q : ℝ} (hq : 1 < q) (depth : Nat.Partition n → ℕ) :
    ∑ k ∈ Finset.univ.image depth, stratumMass n q depth k = 1 := by
  unfold stratumMass
  rw [Finset.sum_fiberwise_of_maps_to (fun p _ => Finset.mem_image_of_mem depth
    (Finset.mem_univ p))]
  exact sum_molienWeight_eq_one n hq

/-- **The curvature-rank-`k` residue functional with the Molien weight**,
`Φ_k = Σ_{λ ⊢ n, depth λ = k} w_λ(q) · log |P_λ|`, for a grading `depth` of the partitions and
per-block pairing values `P_λ` (the block integrals `∫_{A_λ} ρ(β) · T`). -/
noncomputable def molienPhi (n : ℕ) (q : ℝ) (depth : Nat.Partition n → ℕ)
    (pairing : Nat.Partition n → ℝ) (k : ℕ) : ℝ :=
  ∑ p ∈ Finset.univ.filter (fun p => depth p = k),
    molienWeight n q p * Real.log |pairing p|

/-- **The strata recompose the whole functional.** Summing `Φ_k` over the occurring strata gives
the Molien expectation `Σ_λ w_λ(q) · log |P_λ|` over all partitions of `n`. -/
theorem sum_molienPhi (n : ℕ) (q : ℝ) (depth : Nat.Partition n → ℕ)
    (pairing : Nat.Partition n → ℝ) :
    ∑ k ∈ Finset.univ.image depth, molienPhi n q depth pairing k =
      ∑ p : Nat.Partition n, molienWeight n q p * Real.log |pairing p| := by
  unfold molienPhi
  exact Finset.sum_fiberwise_of_maps_to
    (fun p _ => Finset.mem_image_of_mem depth (Finset.mem_univ p)) _

end QOU.MassTheory.MolienWeightProbability
