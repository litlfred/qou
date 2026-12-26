import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Combinatorics.Enumerative.Partition
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Rescaling fixes the constant of the high-tower residue identity, and one-signed deep blocks break it

`prop:plancherel-term-7-rescaling`, the proved part of `conj:plancherel-term-7-formulation`
under the owner's definition B (`def:deep-block-trace-mass`):
`m^{≥4}_τ(x) = log |τ(E_{≥4} x)|`.

Write `D` for the deep blocks (`a(λ) ≥ 4`), `w_λ > 0` for their Molien weights,
`W = Σ_{λ ∈ D} w_λ` for the deep Molien mass (`stratumMass` summed over `k ≥ 4`), and
`P_λ = τ(e_λ x)` for the deep block values, so that `τ(E_{≥4} x) = Σ_{λ ∈ D} P_λ`
(`deepTrace_spec`, item 1) and `Σ_{k ≥ 4} Φ_k = Σ_{λ ∈ D} w_λ log |P_λ|` (`sum_deep_stratumPhi`).
The identity of the conjecture at one `x` is then `residueIdentity α D w P`:
`log |Σ_D P_λ| = α · Σ_D w_λ log |P_λ|`.

* `alpha_forced`: if the identity holds at `P` and at `c · P` for one `c` with `|c| ≠ 1`, then
  `α · W = 1`. Replacing `T` by `cT` multiplies every `P_λ` by `c` (`deepTrace_spec`, item 3), so a
  constant independent of `T` must be `α = 1/W`.
* `residueIdentity_iff`: with `α · W = 1` the identity says `W · log |Σ_D P_λ| = Σ_D w_λ log |P_λ|`:
  the log of the deep trace is the `w`-weighted mean of the logs of the deep block values.
* `weightedLog_lt_of_pos`: if the deep block values all have one sign and there are at least two
  deep blocks, then `Σ_D w_λ log |P_λ| < W · log |Σ_D P_λ|`, strictly: each `|P_λ|` is strictly less
  than `|Σ_D P|`. In particular block values that are equal and of one sign ("flat") violate the
  identity.
* `no_alpha_of_one_sign`: so there is no constant `α` for which the identity holds at every
  rescaling `c · P` of such a `P`.
* `two_deep_n5`: at `n = 5` with the grading `a(λ) = Σ_i C(λ_i, 2)` the partitions `(5)` and `(4,1)`
  are two distinct deep blocks, so the identity fails for every positive weight and every one-signed
  `P` (item 4 of `plancherel_term_7_rescaling`). At `x = 1` the deep block values of the
  symmetrising trace are the Molien weights themselves, `P_λ = τ(e_λ) = w_λ > 0`; that step is not
  formalised here and rests on `QOU.SchurWeyl.ocneanuWeight_zero_eq_molienWeight` and
  `molienWeight_pos` (`prop:molien-weight-probability`).

Base ring: `ℝ`, because the statement is about `Real.log` and signs (§7c); the ring-valued part
`τ(E_{≥4} x)` is `deep-block-trace-mass.lean`, over a commutative ring.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/plancherel-term-7-rescaling.md
-/

set_option autoImplicit false

namespace QOU.WedderburnMass.PlancherelTerm7

open Finset

variable {ι : Type*}

/-- The high-tower residue identity of `conj:plancherel-term-7-formulation` at one argument:
`log |Σ_D P_λ| = α · Σ_D w_λ log |P_λ|`. -/
def residueIdentity (α : ℝ) (D : Finset ι) (w P : ι → ℝ) : Prop :=
  Real.log |∑ i ∈ D, P i| = α * ∑ i ∈ D, w i * Real.log |P i|

/-- `Φ_k = Σ_{depth λ = k} w_λ log |P_λ|`, the stratum functional (`molienPhi` with the weight
left abstract). -/
noncomputable def stratumPhi [Fintype ι] (depth : ι → ℕ) (w P : ι → ℝ) (k : ℕ) : ℝ :=
  ∑ i ∈ univ.filter (fun i => depth i = k), w i * Real.log |P i|

/-- `Σ_{4 ≤ k ≤ K} Φ_k = Σ_{depth λ ≥ 4} w_λ log |P_λ|` for any bound `K` of the grading. -/
theorem sum_deep_stratumPhi [Fintype ι] (depth : ι → ℕ) (w P : ι → ℝ) (K : ℕ)
    (hK : ∀ i, depth i ≤ K) :
    ∑ k ∈ (range (K + 1)).filter (fun k => 4 ≤ k), stratumPhi depth w P k =
      ∑ i ∈ univ.filter (fun i => 4 ≤ depth i), w i * Real.log |P i| := by
  unfold stratumPhi
  rw [← Finset.sum_fiberwise_of_maps_to (s := univ.filter (fun i => 4 ≤ depth i))
    (t := (range (K + 1)).filter (fun k => 4 ≤ k)) (g := depth)
    (fun i hi => by
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
      exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hK i)), hi⟩)]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk4 : 4 ≤ k := (Finset.mem_filter.mp hk).2
  refine Finset.sum_congr ?_ fun _ _ => rfl
  ext i
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · intro h; exact ⟨h ▸ hk4, h⟩
  · rintro ⟨-, h⟩; exact h

/-- **Rescaling forces `α · W = 1`.** -/
theorem alpha_forced (α : ℝ) (D : Finset ι) (w P : ι → ℝ) (hP : ∀ i ∈ D, P i ≠ 0)
    (hS : ∑ i ∈ D, P i ≠ 0) {c : ℝ} (hc : c ≠ 0) (hc1 : |c| ≠ 1)
    (h1 : residueIdentity α D w P) (hcP : residueIdentity α D w (fun i => c * P i)) :
    α * ∑ i ∈ D, w i = 1 := by
  unfold residueIdentity at h1 hcP
  have hca : |c| ≠ 0 := abs_ne_zero.mpr hc
  rw [← Finset.mul_sum, abs_mul, Real.log_mul hca (abs_ne_zero.mpr hS)] at hcP
  have hsum : ∑ i ∈ D, w i * Real.log |c * P i| =
      (∑ i ∈ D, w i) * Real.log |c| + ∑ i ∈ D, w i * Real.log |P i| := by
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [abs_mul, Real.log_mul hca (abs_ne_zero.mpr (hP i hi))]
    ring
  rw [hsum, h1] at hcP
  have hl : Real.log |c| ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one (abs_pos.mpr hc) hc1
  have key : (α * ∑ i ∈ D, w i - 1) * Real.log |c| = 0 := by linear_combination -hcP
  rcases mul_eq_zero.mp key with h | h
  · linarith
  · exact absurd h hl

/-- **With `α · W = 1` the identity is a weighted-mean statement.** -/
theorem residueIdentity_iff (α : ℝ) (D : Finset ι) (w P : ι → ℝ) (hα : α * ∑ i ∈ D, w i = 1) :
    residueIdentity α D w P ↔
      (∑ i ∈ D, w i) * Real.log |∑ i ∈ D, P i| = ∑ i ∈ D, w i * Real.log |P i| := by
  unfold residueIdentity
  constructor
  · intro h; rw [h, ← mul_assoc, mul_comm (∑ i ∈ D, w i) α, hα, one_mul]
  · intro h; rw [← h, ← mul_assoc, hα, one_mul]

/-- **One-signed deep blocks: strict inequality.** If at least two deep blocks carry positive
weight and every deep block value is positive, then the weighted mean of the logs of the block
values is strictly below `W · log` of their sum. -/
theorem weightedLog_lt_of_pos (D : Finset ι) (w P : ι → ℝ) {a b : ι} (ha : a ∈ D) (hb : b ∈ D)
    (hab : a ≠ b) (hw : ∀ i ∈ D, 0 < w i) (hP : ∀ i ∈ D, 0 < P i) :
    ∑ i ∈ D, w i * Real.log |P i| < (∑ i ∈ D, w i) * Real.log |∑ i ∈ D, P i| := by
  rw [Finset.sum_mul]
  refine Finset.sum_lt_sum_of_nonempty ⟨a, ha⟩ fun i hi => ?_
  refine mul_lt_mul_of_pos_left ?_ (hw i hi)
  have hlt : P i < ∑ j ∈ D, P j := by
    obtain ⟨j, hj, hji⟩ : ∃ j ∈ D, j ≠ i := by
      by_cases h : a = i
      · exact ⟨b, hb, fun h' => hab (h.trans h'.symm)⟩
      · exact ⟨a, ha, h⟩
    exact Finset.single_lt_sum hji hi hj (hP j hj) fun k hk _ => (hP k hk).le
  rw [abs_of_pos (hP i hi), abs_of_pos ((hP i hi).trans hlt)]
  exact Real.log_lt_log (hP i hi) hlt

/-- The same with every deep block value negative. -/
theorem weightedLog_lt_of_neg (D : Finset ι) (w P : ι → ℝ) {a b : ι} (ha : a ∈ D) (hb : b ∈ D)
    (hab : a ≠ b) (hw : ∀ i ∈ D, 0 < w i) (hP : ∀ i ∈ D, P i < 0) :
    ∑ i ∈ D, w i * Real.log |P i| < (∑ i ∈ D, w i) * Real.log |∑ i ∈ D, P i| := by
  have h := weightedLog_lt_of_pos D w (fun i => -P i) ha hb hab hw
    (fun i hi => neg_pos.mpr (hP i hi))
  simpa only [abs_neg, Finset.sum_neg_distrib] using h

/-- **No constant works on one-signed deep blocks.** If at least two deep blocks carry positive
weight and the deep block values are nonzero and of one sign, then no `α` makes the identity hold
at every rescaling `c · P`, `c ≠ 0`. -/
theorem no_alpha_of_one_sign (D : Finset ι) (w P : ι → ℝ) {a b : ι} (ha : a ∈ D) (hb : b ∈ D)
    (hab : a ≠ b) (hw : ∀ i ∈ D, 0 < w i)
    (hP : (∀ i ∈ D, 0 < P i) ∨ (∀ i ∈ D, P i < 0)) :
    ¬ ∃ α : ℝ, ∀ c : ℝ, c ≠ 0 → residueIdentity α D w (fun i => c * P i) := by
  rintro ⟨α, hα⟩
  have hP0 : ∀ i ∈ D, P i ≠ 0 := fun i hi => by
    rcases hP with h | h
    · exact (h i hi).ne'
    · exact (h i hi).ne
  have hS : ∑ i ∈ D, P i ≠ 0 := by
    rcases hP with h | h
    · exact (Finset.sum_pos h ⟨a, ha⟩).ne'
    · exact (Finset.sum_neg h ⟨a, ha⟩).ne
  have h1 : residueIdentity α D w P := by simpa using hα 1 one_ne_zero
  have hW := alpha_forced α D w P hP0 hS (c := 2) two_ne_zero
    (by rw [abs_two]; norm_num) h1 (hα 2 two_ne_zero)
  have heq := (residueIdentity_iff α D w P hW).mp h1
  have hlt : ∑ i ∈ D, w i * Real.log |P i| < (∑ i ∈ D, w i) * Real.log |∑ i ∈ D, P i| := by
    rcases hP with h | h
    · exact weightedLog_lt_of_pos D w P ha hb hab hw h
    · exact weightedLog_lt_of_neg D w P ha hb hab hw h
  linarith

/-- The depth `a(λ) = Σ_i C(λ_i, 2)` on partitions (the same expression as
`CellDepthTruncationHecke.aFun`). -/
def aDepth {n : ℕ} (p : Nat.Partition n) : ℕ := (p.parts.map (fun k => k.choose 2)).sum

/-- The partition `(4, 1)` of `5`. -/
def part41 : Nat.Partition 5 where
  parts := {4, 1}
  parts_pos := by
    intro i hi
    simp only [Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hi
    rcases hi with rfl | rfl <;> norm_num
  parts_sum := by simp

/-- `(5)` and `(4,1)` are distinct deep blocks of `5`: `a((5)) = 10`, `a((4,1)) = 6`. -/
theorem two_deep_n5 :
    Nat.Partition.indiscrete 5 ≠ part41 ∧ 4 ≤ aDepth (Nat.Partition.indiscrete 5) ∧
      4 ≤ aDepth part41 := by
  refine ⟨fun h => ?_, ?_, ?_⟩
  · have h2 := congrArg Nat.Partition.parts h
    rw [Nat.Partition.indiscrete_parts (by norm_num)] at h2
    have : (1 : ℕ) ∈ ({5} : Multiset ℕ) := by
      rw [h2]; simp [part41]
    simp at this
  · rw [aDepth, Nat.Partition.indiscrete_parts (by norm_num)]
    decide
  · simp [aDepth, part41, Nat.choose]

/-- **`prop:plancherel-term-7-rescaling`.** For deep blocks `D` with positive weights `w` and deep
block values `P`:

1. (`α` is forced) if the identity holds at `P` and `c · P`, `|c| ≠ 1`, with nonzero values and
   nonzero sum, then `α · W = 1`;
2. (exact form) with `α · W = 1` the identity is `W · log |Σ_D P| = Σ_D w log |P|`;
3. (refutation on one-signed blocks) with two distinct deep blocks and one-signed nonzero `P`, no
   `α` makes the identity hold at every rescaling `c · P`;
4. (`n = 5`) with the grading `a(λ)` on partitions of `5` the deep set has the two distinct members
   `(5)` and `(4, 1)`, so item 3 applies to every positive weight and every one-signed `P`
   on `{λ ⊢ 5 : a(λ) ≥ 4}`. -/
theorem plancherel_term_7_rescaling :
    (∀ (α : ℝ) (D : Finset ι) (w P : ι → ℝ), (∀ i ∈ D, P i ≠ 0) → ∑ i ∈ D, P i ≠ 0 →
      ∀ c : ℝ, c ≠ 0 → |c| ≠ 1 → residueIdentity α D w P →
        residueIdentity α D w (fun i => c * P i) → α * ∑ i ∈ D, w i = 1) ∧
    (∀ (α : ℝ) (D : Finset ι) (w P : ι → ℝ), α * ∑ i ∈ D, w i = 1 →
      (residueIdentity α D w P ↔
        (∑ i ∈ D, w i) * Real.log |∑ i ∈ D, P i| = ∑ i ∈ D, w i * Real.log |P i|)) ∧
    (∀ (D : Finset ι) (w P : ι → ℝ) (a b : ι), a ∈ D → b ∈ D → a ≠ b → (∀ i ∈ D, 0 < w i) →
      ((∀ i ∈ D, 0 < P i) ∨ (∀ i ∈ D, P i < 0)) →
      ¬ ∃ α : ℝ, ∀ c : ℝ, c ≠ 0 → residueIdentity α D w (fun i => c * P i)) ∧
    (∀ w P : Nat.Partition 5 → ℝ,
      (∀ p, 4 ≤ aDepth p → 0 < w p) →
      ((∀ p, 4 ≤ aDepth p → 0 < P p) ∨ (∀ p, 4 ≤ aDepth p → P p < 0)) →
      ¬ ∃ α : ℝ, ∀ c : ℝ, c ≠ 0 →
        residueIdentity α (univ.filter (fun p => 4 ≤ aDepth p)) w (fun p => c * P p)) := by
  refine ⟨fun α D w P hP hS c hc hc1 h1 h2 => alpha_forced α D w P hP hS hc hc1 h1 h2,
    fun α D w P hα => residueIdentity_iff α D w P hα,
    fun D w P a b ha hb hab hw hP => no_alpha_of_one_sign D w P ha hb hab hw hP,
    fun w P hw hP => ?_⟩
  obtain ⟨hne, h5, h41⟩ := two_deep_n5
  have mem : ∀ p : Nat.Partition 5, p ∈ univ.filter (fun p => 4 ≤ aDepth p) ↔ 4 ≤ aDepth p :=
    fun p => by simp
  refine no_alpha_of_one_sign _ w P ((mem _).mpr h5) ((mem _).mpr h41) hne
    (fun p hp => hw p ((mem p).mp hp)) ?_
  rcases hP with h | h
  · exact Or.inl fun p hp => h p ((mem p).mp hp)
  · exact Or.inr fun p hp => h p ((mem p).mp hp)

end QOU.WedderburnMass.PlancherelTerm7
