import QOU.Core.HyperbolicVolume.BorromeanIndex

/-!
# The three cusps of the Borromean group are distinct

Let `v` and `v'` be translates of the vectors of two strands under the Borromean group. If they are
proportional, then the strands are the same, and the two parabolic elements `par v` and `par v'` are
equal or inverse to each other (`borromean_cusps`).

**Why.** Each `v` is `1` or `1 + i` times the first column of a matrix of determinant `1`. Two such
columns that are proportional differ by a unit `u`, and `u² = ±1`. The elements of the group are upper
triangular modulo `2`, with diagonal entries `1` modulo `1 + i` (`borGroup_mod`). So the norm of the
second entry of the column is `0`, odd or `2` modulo `4` for the three strands, and a unit does not
change it.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo Subgroup

/-- The elements of the Borromean group modulo `2` and modulo `1 + i`. -/
theorem borGroup_mod {g : SLtwo GaussianInt} (hg : g ∈ borGroup) : ∃ p q r : GaussianInt,
    e10 (ent g) = 2 * p ∧ e00 (ent g) = 1 + ⟨1, 1⟩ * q ∧ e11 (ent g) = 1 + ⟨1, 1⟩ * r := by
  have h2 : (2 : GaussianInt) = ⟨1, 1⟩ * ⟨1, -1⟩ := by decide
  induction hg using closure_induction with
  | mem g hg =>
    obtain ⟨k, rfl⟩ := hg
    simp only [par, ent_mkSL, e10_ofE, e00_ofE, e11_ofE, borVec]
    split_ifs
    · exact ⟨0, 0, 0, by decide⟩
    · exact ⟨⟨0, -1⟩, 0, 0, by decide⟩
    · exact ⟨⟨0, -1⟩, ⟨0, 1⟩, ⟨0, -1⟩, by decide⟩
  | one => exact ⟨0, 0, 0, by simp [ent_one]⟩
  | mul g h _ _ hg hh =>
    obtain ⟨p, q, r, h1, h2', h3⟩ := hg
    obtain ⟨p', q', r', h4, h5, h6⟩ := hh
    refine ⟨p * e00 (ent h) + e11 (ent g) * p', q + q' + ⟨1, 1⟩ * q * q'
      + ⟨1, -1⟩ * e01 (ent g) * p', r + r' + ⟨1, 1⟩ * r * r' + ⟨1, -1⟩ * p * e01 (ent h), ?_, ?_, ?_⟩
    · rw [ent_mul, e10_mul, h1, h4]; ring
    · rw [ent_mul, e00_mul, h2', h4, h5]; linear_combination (e01 (ent g) * p') * h2
    · rw [ent_mul, e11_mul, h1, h3, h6]; linear_combination (p * e01 (ent h)) * h2
  | inv g _ hg =>
    obtain ⟨p, q, r, h1, h2', h3⟩ := hg
    refine ⟨-p, r, q, ?_, ?_, ?_⟩ <;> rw [ent_inv] <;> simp only [adj]
    · rw [h1]; ring
    · exact h3
    · exact h2'

/-- A matrix whose first column is the vector of a strand, up to the factor `1 + i` of the second. -/
def strandMat (k : ℕ) : SLtwo GaussianInt :=
  if k = 0 then 1 else if k = 1 then Jm else mkSL ⟨0, -1⟩ 0 ⟨1, 1⟩ ⟨0, 1⟩ (by decide)

/-- The factor of the vector of a strand. -/
def strandFac (k : ℕ) : GaussianInt := if k = 1 then ⟨1, 1⟩ else 1

theorem smul_borVec (g : SLtwo GaussianInt) (k : ℕ) : g • borVec k =
    ⟨strandFac k * e00 (ent (g * strandMat k)), strandFac k * e10 (ent (g * strandMat k))⟩ := by
  have h : borVec k = ⟨strandFac k * e00 (ent (strandMat k)), strandFac k * e10 (ent (strandMat k))⟩ := by
    rw [borVec, strandFac, strandMat]
    by_cases h0 : k = 0
    · subst h0; decide
    · by_cases h1 : k = 1
      · subst h1; decide
      · rw [if_neg h0, if_neg h1, if_neg h1, if_neg h0, if_neg h1]; decide
  rw [h]
  ext1
  · rw [smul_a, ent_mul, e00_mul]; ring
  · rw [smul_b, ent_mul, e10_mul]; ring

/-- The norm of the second entry of the first column tells the strand. -/
theorem norm_strand {g : SLtwo GaussianInt} (hg : g ∈ borGroup) {k : ℕ} (hk : k ≤ 2) :
    (k = 0 → (e10 (ent (g * strandMat k))).norm % 4 = 0) ∧
    (k = 1 → (e10 (ent (g * strandMat k))).norm % 2 = 1) ∧
    (k = 2 → (e10 (ent (g * strandMat k))).norm % 4 = 2) := by
  obtain ⟨p, q, r, h1, -, h3⟩ := borGroup_mod hg
  rw [ent_mul, e10_mul, h1, h3]
  obtain ⟨p1, p2⟩ := p
  obtain ⟨r1, r2⟩ := r
  obtain rfl | rfl | rfl : k = 0 ∨ k = 1 ∨ k = 2 := by omega
  · refine ⟨fun _ => ?_, by simp, by simp⟩
    have : (2 * (⟨p1, p2⟩ : GaussianInt) * e00 (ent (strandMat 0)) + (1 + ⟨1, 1⟩ * ⟨r1, r2⟩)
        * e10 (ent (strandMat 0))) = ⟨2 * p1, 2 * p2⟩ := by
      rw [show e00 (ent (strandMat 0)) = 1 by decide, show e10 (ent (strandMat 0)) = 0 by decide]
      ext <;> simp
    rw [this, Zsqrtd.norm_def]
    simp only
    have : 2 * p1 * (2 * p1) - -1 * (2 * p2) * (2 * p2) = 4 * (p1 * p1 + p2 * p2) := by ring
    omega
  · refine ⟨by simp, fun _ => ?_, by simp⟩
    have : (2 * (⟨p1, p2⟩ : GaussianInt) * e00 (ent (strandMat 1)) + (1 + ⟨1, 1⟩ * ⟨r1, r2⟩)
        * e10 (ent (strandMat 1))) = ⟨1 + r1 - r2, r1 + r2⟩ := by
      rw [show e00 (ent (strandMat 1)) = 0 by decide, show e10 (ent (strandMat 1)) = 1 by decide]
      ext <;> simp <;> ring
    rw [this, Zsqrtd.norm_def]
    simp only
    have : (1 + r1 - r2) * (1 + r1 - r2) - -1 * (r1 + r2) * (r1 + r2)
        = 2 * (r1 * r1 + r2 * r2 + r1 - r2) + 1 := by ring
    omega
  · refine ⟨by simp, by simp, fun _ => ?_⟩
    have : (2 * (⟨p1, p2⟩ : GaussianInt) * e00 (ent (strandMat 2)) + (1 + ⟨1, 1⟩ * ⟨r1, r2⟩)
        * e10 (ent (strandMat 2))) = ⟨2 * p2 + 1 - 2 * r2, -2 * p1 + 1 + 2 * r1⟩ := by
      rw [show e00 (ent (strandMat 2)) = ⟨0, -1⟩ by decide,
        show e10 (ent (strandMat 2)) = ⟨1, 1⟩ by decide]
      ext <;> simp <;> ring
    rw [this, Zsqrtd.norm_def]
    simp only
    have : (2 * p2 + 1 - 2 * r2) * (2 * p2 + 1 - 2 * r2) - -1 * (-2 * p1 + 1 + 2 * r1)
        * (-2 * p1 + 1 + 2 * r1) = 4 * ((p2 - r2) * (p2 - r2) + (p2 - r2)
          + (r1 - p1) * (r1 - p1) + (r1 - p1)) + 2 := by ring
    omega

/-- The units of `ℤ[i]` have square `1` or `-1`. -/
theorem sq_unit {u d : GaussianInt} (h : u * d = 1) : u * u = 1 ∨ u * u = -1 := by
  have h1 : u.norm * d.norm = 1 := by rw [← Zsqrtd.norm_mul, h, Zsqrtd.norm_one]
  have h2 : u.norm = 1 := by
    have := GaussianInt.norm_nonneg u
    have := Int.eq_one_or_neg_one_of_mul_eq_one h1
    omega
  obtain ⟨p, q⟩ := u
  have h3 : p * p + q * q = 1 := by rw [Zsqrtd.norm_def] at h2; simp only at h2; linarith
  have hp : -1 ≤ p ∧ p ≤ 1 := by constructor <;> nlinarith
  have hq : -1 ≤ q ∧ q ≤ 1 := by constructor <;> nlinarith
  have hp : p = -1 ∨ p = 0 ∨ p = 1 := by omega
  have hq : q = -1 ∨ q = 0 ∨ q = 1 := by omega
  rcases hp with rfl | rfl | rfl <;> rcases hq with rfl | rfl | rfl <;>
    first
      | exact absurd h3 (by decide)
      | exact Or.inl (by decide)
      | exact Or.inr (by decide)

/-- **The three cusps are distinct, and a cusp determines its parabolic element up to inversion.** -/
theorem borromean_cusps {g g' : SLtwo GaussianInt} (hg : g ∈ borGroup) (hg' : g' ∈ borGroup)
    {k k' : ℕ} (hk : k ≤ 2) (hk' : k' ≤ 2) (h : dt (g • borVec k) (g' • borVec k') = 0) :
    k = k' ∧ (par (g • borVec k) = par (g' • borVec k') ∨
      par (g • borVec k) = (par (g' • borVec k'))⁻¹) := by
  have hf : ∀ k, strandFac k ≠ 0 := fun k => by rw [strandFac]; split_ifs <;> decide
  rw [smul_borVec, smul_borVec] at h ⊢
  have n1 := norm_strand hg hk
  have n2 := norm_strand hg' hk'
  have d1 := det_SL (g * strandMat k)
  have d2 := det_SL (g' * strandMat k')
  set m := ent (g * strandMat k)
  set m' := ent (g' * strandMat k')
  have h0 : e00 m * e10 m' - e10 m * e00 m' = 0 := by
    have : strandFac k * strandFac k' * (e00 m * e10 m' - e10 m * e00 m') = 0 := by
      rw [← h, dt]; ring
    exact (mul_eq_zero.1 this).resolve_left (mul_ne_zero (hf _) (hf _))
  -- the unit
  let u := e11 m * e00 m' - e01 m * e10 m'
  have hu : u * (e00 m * e11 m' - e10 m * e01 m') = 1 := by
    linear_combination (e00 m' * e11 m' - e01 m' * e10 m') * d1 + d2 + (e11 m * e01 m' - e01 m * e11 m') * h0
  have ha : e00 m' = u * e00 m := by linear_combination (-e00 m') * d1 + e01 m * h0
  have hb : e10 m' = u * e10 m := by linear_combination (-e10 m') * d1 + e11 m * h0
  have hn : u.norm = 1 := by
    have h1 : u.norm * (e00 m * e11 m' - e10 m * e01 m').norm = 1 := by
      rw [← Zsqrtd.norm_mul, hu, Zsqrtd.norm_one]
    have := GaussianInt.norm_nonneg u
    have := Int.eq_one_or_neg_one_of_mul_eq_one h1
    omega
  have hkk : k = k' := by
    rw [hb, Zsqrtd.norm_mul, hn, one_mul] at n2
    omega
  subst hkk
  refine ⟨rfl, ?_⟩
  rw [ha, hb]
  rcases sq_unit hu with h1 | h1
  · left
    refine SL_ext ?_ ?_ ?_ ?_ <;> simp only [par, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE]
    · linear_combination (strandFac k ^ 2 * e00 m * e10 m) * h1
    · linear_combination (-(strandFac k ^ 2 * e00 m ^ 2)) * h1
    · linear_combination (strandFac k ^ 2 * e10 m ^ 2) * h1
    · linear_combination (-(strandFac k ^ 2 * e00 m * e10 m)) * h1
  · right
    refine SL_ext ?_ ?_ ?_ ?_ <;> rw [ent_inv] <;>
      simp only [par, ent_mkSL, adj, e00_ofE, e01_ofE, e10_ofE, e11_ofE]
    · linear_combination (-(strandFac k ^ 2 * e00 m * e10 m)) * h1
    · linear_combination (strandFac k ^ 2 * e00 m ^ 2) * h1
    · linear_combination (-(strandFac k ^ 2 * e10 m ^ 2)) * h1
    · linear_combination (strandFac k ^ 2 * e00 m * e10 m) * h1

end QOU.HyperbolicVolume
