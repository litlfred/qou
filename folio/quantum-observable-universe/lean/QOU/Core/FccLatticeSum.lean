import Mathlib.Tactic
import QOU.Core.FccBallCoulombLimit

/-!
# Lattice counting for the FCC ball site sum

Combinatorial layer of step 4 of bean qou-ver3 (block `prop:fcc-site-sum-ball-limit`).

* `card_box`, `card_shell`: the box `[-k, k]³` of `ℤ³` has `(2k+1)³` points and the sup-norm shell
  `‖z‖∞ = k` has `24k² + 2`.
* `lattice_sum_le` (ordered field): over any finite set of sites, `Σ_{z ≠ 0} ‖z‖∞⁻⁴ ≤ 52`. This is
  what makes the `O(r⁻⁵)` pair errors of the cube cross sum to `O(1)` per site (`‖z‖ ≥ ‖z‖∞ ≥ 1`).
  A field is needed only for the reciprocals `1/k²`.

No measured value appears.
-/

namespace QOU.Nuclear.FccBallCoulombLimit

/-- The box `[-k, k]³` of `ℤ³`. -/
def box (k : ℕ) : Finset Site :=
  Finset.Icc (-(k : ℤ)) k ×ˢ Finset.Icc (-(k : ℤ)) k ×ˢ Finset.Icc (-(k : ℤ)) k

/-- The sup norm. -/
def supNorm (z : Site) : ℕ := max z.1.natAbs (max z.2.1.natAbs z.2.2.natAbs)

theorem card_box (k : ℕ) : (box k).card = (2 * k + 1) ^ 3 := by
  simp only [box, Finset.card_product, Int.card_Icc]
  have : (k : ℤ) + 1 - -(k : ℤ) = ((2 * k + 1 : ℕ) : ℤ) := by push_cast; ring
  rw [this, Int.toNat_natCast]; ring

theorem mem_box_iff (k : ℕ) (z : Site) : z ∈ box k ↔ supNorm z ≤ k := by
  obtain ⟨a, b, c⟩ := z
  simp only [box, Finset.mem_product, Finset.mem_Icc, supNorm, max_le_iff]
  omega

/-- The shell `‖z‖∞ = k` has `24k² + 2` points. -/
theorem card_shell (k : ℕ) (hk : 1 ≤ k) :
    ((box k).filter (fun z => supNorm z = k)).card = 24 * k ^ 2 + 2 := by
  have hsplit : (box k).filter (fun z => supNorm z = k) = box k \ box (k - 1) := by
    ext z; simp only [Finset.mem_filter, Finset.mem_sdiff, mem_box_iff]; omega
  have hsub : box (k - 1) ⊆ box k := by
    intro z; simp only [mem_box_iff]; omega
  rw [hsplit, Finset.card_sdiff, Finset.inter_eq_left.mpr hsub, card_box, card_box]
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have : (2 * (j + 1) + 1) ^ 3 = (2 * j + 1) ^ 3 + (24 * (j + 1) ^ 2 + 2) := by ring
  omega

section Field

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem sum_inv_sq_le (n : ℕ) : ∑ k ∈ Finset.Icc 1 n, (1 : K) / (k : K) ^ 2 ≤ 2 - 1 / (max n 1 : ℕ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_Icc_succ_top (by omega)]
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · norm_num
    · have hmax : (max n 1 : ℕ) = n := by omega
      have hmax' : (max (n + 1) 1 : ℕ) = n + 1 := by omega
      rw [hmax] at ih; rw [hmax']
      have hn' : (0 : K) < n := by exact_mod_cast hn
      have key : 1 / ((n + 1 : ℕ) : K) ^ 2 ≤ 1 / (n : K) - 1 / ((n + 1 : ℕ) : K) := by
        push_cast
        rw [div_sub_div _ _ hn'.ne' (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith
      linarith

/-- **The lattice sum `Σ_{z ≠ 0} ‖z‖∞⁻⁴` is at most `52`**, over any finite set of sites. -/
theorem lattice_sum_le (S : Finset Site) :
    ∑ z ∈ S.filter (· ≠ 0), (1 : K) / (supNorm z : K) ^ 4 ≤ 52 := by
  set M := S.sup supNorm
  have hsub : S.filter (· ≠ 0) ⊆ (box M).filter (· ≠ 0) := by
    intro z hz
    simp only [Finset.mem_filter] at hz ⊢
    exact ⟨(mem_box_iff M z).mpr (Finset.le_sup hz.1), hz.2⟩
  have hnn : ∀ z ∈ (box M).filter (· ≠ 0), z ∉ S.filter (· ≠ 0) →
      (0 : K) ≤ 1 / (supNorm z : K) ^ 4 := fun _ _ _ => by positivity
  refine (Finset.sum_le_sum_of_subset_of_nonneg hsub hnn).trans ?_
  have hmaps : ∀ z ∈ (box M).filter (· ≠ 0), supNorm z ∈ Finset.Icc 1 M := by
    intro z hz
    simp only [Finset.mem_filter, mem_box_iff] at hz
    simp only [Finset.mem_Icc]
    refine ⟨?_, hz.1⟩
    obtain ⟨a, b, c⟩ := z
    by_contra h
    apply hz.2
    simp only [supNorm] at h
    show (a, b, c) = ((0 : ℤ), (0 : ℤ), (0 : ℤ))
    simp only [Prod.mk.injEq]; omega
  rw [← Finset.sum_fiberwise_of_maps_to hmaps]
  have hfib : ∀ k ∈ Finset.Icc 1 M,
      ∑ z ∈ ((box M).filter (· ≠ 0)).filter (fun z => supNorm z = k), (1 : K) / (supNorm z : K) ^ 4
        ≤ 26 * (1 / (k : K) ^ 2) := by
    intro k hk
    simp only [Finset.mem_Icc] at hk
    have hfeq : ((box M).filter (· ≠ 0)).filter (fun z => supNorm z = k) =
        (box k).filter (fun z => supNorm z = k) := by
      ext z; simp only [Finset.mem_filter, mem_box_iff]
      constructor
      · rintro ⟨⟨_, _⟩, h⟩; exact ⟨h.le, h⟩
      · rintro ⟨_, h⟩
        refine ⟨⟨by omega, ?_⟩, h⟩
        rintro rfl; simp [supNorm] at h; omega
    rw [hfeq, Finset.sum_congr rfl (fun z hz => by rw [(Finset.mem_filter.mp hz).2]),
      Finset.sum_const, card_shell k hk.1, nsmul_eq_mul]
    have hk0 : (0 : K) < k := by exact_mod_cast hk.1
    push_cast
    rw [show (1 : K) / (k : K) ^ 4 = 1 / (k : K) ^ 2 * (1 / (k : K) ^ 2) by field_simp]
    have h1 : (1 : K) / (k : K) ^ 2 ≤ 1 := by
      rw [div_le_one (by positivity)]; exact_mod_cast Nat.one_le_pow _ _ hk.1
    have h0 : (0 : K) ≤ 1 / (k : K) ^ 2 := by positivity
    have : (24 * (k : K) ^ 2 + 2) * (1 / (k : K) ^ 2) = 24 + 2 * (1 / (k : K) ^ 2) := by
      field_simp
    nlinarith
  refine (Finset.sum_le_sum hfib).trans ?_
  rw [← Finset.mul_sum]
  have := sum_inv_sq_le (K := K) M
  have hpos : (0 : K) ≤ 1 / (max M 1 : ℕ) := by positivity
  nlinarith

end Field

end QOU.Nuclear.FccBallCoulombLimit
