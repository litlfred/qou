import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne
import QOU.Transcendental.MathlibExt.KhesinClosed.LegQuad

/-!
# The linking number of two closed orbits as a double sum: `abs_double_sum`

One step towards `split_two`; see `SplitTwo.lean`.

Archimedean step: T1 abs_double_sum
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The absolute value of a double sum, without its last row and column. -/
lemma abs_double_sum {N₁ N₂ : ℕ} (m : ℕ → ℕ → ℝ) (u v : ℕ → ℝ) (w n : ℝ) (Λ : ℕ → ℕ → ℝ)
    (hn : n = ∑ j ∈ Finset.range (N₂ + 1), (∑ i ∈ Finset.range (N₁ + 1), m i j + v j) +
      (∑ i ∈ Finset.range (N₁ + 1), u i + w)) (hΛ : ∀ i < N₁, ∀ j < N₂, Λ i j = m i j)
    {a : ℕ → ℕ → ℝ≥0∞} {b c : ℕ → ℝ≥0∞} {d : ℝ≥0∞}
    (ha : ∀ i ≤ N₁, ∀ j ≤ N₂, ENNReal.ofReal |m i j| ≤ a i j)
    (hb : ∀ i ≤ N₁, ENNReal.ofReal |u i| ≤ b i) (hc : ∀ j ≤ N₂, ENNReal.ofReal |v j| ≤ c j)
    (hd : ENNReal.ofReal |w| ≤ d) :
    ENNReal.ofReal |n - ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, Λ i j| ≤
      ∑ i ∈ Finset.range (N₁ + 1), a i N₂ + ∑ j ∈ Finset.range N₂, a N₁ j +
        ∑ i ∈ Finset.range (N₁ + 1), b i + ∑ j ∈ Finset.range (N₂ + 1), c j + d := by
  have key : ∀ (s : Finset ℕ) (f : ℕ → ℝ) (F : ℕ → ℝ≥0∞), (∀ i ∈ s, ENNReal.ofReal |f i| ≤ F i) →
      ENNReal.ofReal |∑ i ∈ s, f i| ≤ ∑ i ∈ s, F i := fun s f F h =>
    (ENNReal.ofReal_le_ofReal (Finset.abs_sum_le_sum_abs _ _)).trans
      ((ENNReal.ofReal_sum_of_nonneg fun _ _ => abs_nonneg _).trans_le (Finset.sum_le_sum h))
  have add : ∀ {x y : ℝ} {X Y : ℝ≥0∞}, ENNReal.ofReal |x| ≤ X → ENNReal.ofReal |y| ≤ Y →
      ENNReal.ofReal |x + y| ≤ X + Y := fun h h' =>
    (ENNReal.ofReal_le_ofReal (abs_add_le _ _)).trans
      (ENNReal.ofReal_add_le.trans (add_le_add h h'))
  have h1 : ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, Λ i j =
      ∑ j ∈ Finset.range N₂, ∑ i ∈ Finset.range N₁, m i j := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun j hj => Finset.sum_congr rfl fun i hi =>
      hΛ i (Finset.mem_range.1 hi) j (Finset.mem_range.1 hj)
  have h2 : n - ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, Λ i j =
      ∑ i ∈ Finset.range (N₁ + 1), m i N₂ + ∑ j ∈ Finset.range N₂, m N₁ j +
        ∑ i ∈ Finset.range (N₁ + 1), u i + ∑ j ∈ Finset.range (N₂ + 1), v j + w := by
    rw [hn, h1, Finset.sum_add_distrib, Finset.sum_range_succ _ N₂]
    simp only [Finset.sum_range_succ _ N₁, Finset.sum_add_distrib]
    ring
  rw [h2]
  have le : ∀ {i N : ℕ}, i ∈ Finset.range (N + 1) → i ≤ N := fun h =>
    Nat.lt_succ_iff.1 (Finset.mem_range.1 h)
  exact add (add (add (add (key _ _ _ fun i hi => ha i (le hi) _ le_rfl)
    (key _ _ _ fun j hj => ha _ le_rfl j (Finset.mem_range.1 hj).le))
      (key _ _ _ fun i hi => hb i (le hi))) (key _ _ _ fun j hj => hc j (le hj))) hd

end

end MathlibExt.KhesinClosed
