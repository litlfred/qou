import QOU.Nuclear.OctahedralCellTerm
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Which cell rule gives the octahedral weight `b·ρ⁴` (Conditional, no instance)

Thread "Derive the octahedral binding term"; preregistration
`computations/probes/octahedral_weight_derivation/PREREGISTRATION.md` (committed before any run);
exact check `exact_check.py` in the same folder. Follows `OctahedralCellTerm` (PR 12776).

The production complex weights a face `b·ρ` and a tetrahedron `b·ρ²`, with
`ρ² = [2][3]/[4] = 1 + 1/(q² + q⁻²)` the Kenyon ratio `cot α₂ / cot α₁`, `cot² α_k = [k]/[k+2]`.
Only `ρ` has a corpus derivation; the tetrahedron power is an ansatz. This file shows that the
octahedral weight `b·ρ⁴` is **not** forced by that pattern.

* `affine_exponent_oct`: every exponent `f = a·V + c·d + e` affine in vertex count `V` and dimension
  `d` that gives face `(3, 2) ↦ 1` and tetrahedron `(4, 3) ↦ 2` gives the octahedron `(6, 3) ↦ 2 + 2a`;
  `a = 1` (one factor per vertex) and `a = 0` (one factor per dimension) both fit (`perVertex_fits`,
  `perDimension_fits`).
* Classes `PerVertexKenyonFactor` (`b·ρ^(V−2)`) and `PerDimensionKenyonFactor` (`b·ρ^(d−1)`), no
  instance: they agree on face and tetrahedron and give `b·ρ⁴` and `b·ρ²` on the octahedron
  (`oct_weights_differ`, since `ρ² > 1`). The per-vertex class supplies the weight of
  `OctahedralCellTerm` (`octahedralCellTerm_of_perVertex`).
* Kenyon ladder continuation `cot α_{V−1}/cot α₁`: the tetrahedron would be `[3]/√[5]`, strictly below
  `ρ²`, from the identity `[2]²[5] − [4]² = [5] − [1]` (`two_sq_five_sub_four_sq`,
  `ladder_tet_lt_production`).
* Cable cut ratios `c_k = [2][k+1]/[k+2]` (from `tr_symL` at the SU(2) point): `[k+1]² − [k][k+2] = 1`
  (`cable_det`), so the ratios strictly increase and are no constant per-vertex factor.

All statements use the numerators `n_k = qᵏ − pᵏ` with `q·p = 1`, so `[k] = n_k / n_1`; no division,
no field. No measured value appears.
-/

namespace QOU.Nuclear.OctahedralWeightRules

open QOU.Nuclear.OctahedralCellTerm

section Exponents

variable {K : Type*} [CommRing K]

/-- An affine exponent through face and tetrahedron gives the octahedron `2 + 2a`. -/
theorem affine_exponent_oct (a c e : K) (hface : 3 * a + 2 * c + e = 1)
    (htet : 4 * a + 3 * c + e = 2) :
    c = 1 - a ∧ e = -1 - a ∧ 6 * a + 3 * c + e = 2 + 2 * a := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination htet - hface
  · linear_combination 3 * hface - 2 * htet
  · linear_combination htet

/-- One factor per vertex (`a = 1, c = 0, e = −2`) fits face and tetrahedron and gives `4`. -/
theorem perVertex_fits :
    (3 * 1 + 2 * 0 + (-2) : K) = 1 ∧ (4 * 1 + 3 * 0 + (-2) : K) = 2 ∧ (6 * 1 + 3 * 0 + (-2) : K) = 4 := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- One factor per dimension (`a = 0, c = 1, e = −1`) fits face and tetrahedron and gives `2`. -/
theorem perDimension_fits :
    (3 * 0 + 2 * 1 + (-1) : K) = 1 ∧ (4 * 0 + 3 * 1 + (-1) : K) = 2 ∧ (6 * 0 + 3 * 1 + (-1) : K) = 2 := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

end Exponents

section Rules

variable {K : Type*} [CommRing K]

/-- Primary conjecture (no instance): a cell with `V ≥ 2` vertices weighs `b·ρ^(V−2)`. -/
class PerVertexKenyonFactor (w : ℕ → ℕ → K) (b ρ : K) : Prop where
  eq : ∀ V d, 2 ≤ V → w V d = b * ρ ^ (V - 2)

/-- Rival conjecture (no instance): a cell of dimension `d ≥ 1` weighs `b·ρ^(d−1)`. -/
class PerDimensionKenyonFactor (w : ℕ → ℕ → K) (b ρ : K) : Prop where
  eq : ∀ V d, 1 ≤ d → w V d = b * ρ ^ (d - 1)

variable {w : ℕ → ℕ → K} {b ρ : K}

theorem perVertex_cells [h : PerVertexKenyonFactor w b ρ] :
    w 3 2 = b * ρ ∧ w 4 3 = b * ρ ^ 2 ∧ w 6 3 = b * ρ ^ 4 := by
  refine ⟨?_, h.eq 4 3 (by norm_num), h.eq 6 3 (by norm_num)⟩
  simpa using h.eq 3 2 (by norm_num)

theorem perDimension_cells [h : PerDimensionKenyonFactor w b ρ] :
    w 3 2 = b * ρ ∧ w 4 3 = b * ρ ^ 2 ∧ w 6 3 = b * ρ ^ 2 := by
  refine ⟨?_, h.eq 4 3 (by norm_num), h.eq 6 3 (by norm_num)⟩
  simpa using h.eq 3 2 (by norm_num)

/-- The per-vertex rule supplies the octahedral weight of `OctahedralCellTerm`. -/
theorem octahedralCellTerm_of_perVertex [LinearOrder K] [IsStrictOrderedRing K] {ι : Type*}
    [PerVertexKenyonFactor w b ρ] {strong base : K} {octs : Finset ι} {cap : ι → K}
    (hs : strong = base + w 6 3 * ∑ o ∈ octs, cap o) :
    OctahedralCellTerm strong base (b * ρ ^ 4) octs cap :=
  ⟨by rw [hs, (perVertex_cells (w := w) (b := b) (ρ := ρ)).2.2]⟩

/-- With `b > 0`, `ρ > 0` and `ρ² > 1` the two rules give different octahedral weights. -/
theorem oct_weights_differ [LinearOrder K] [IsStrictOrderedRing K] (hb : 0 < b) (hρ : 0 < ρ)
    (hρ2 : 1 < ρ ^ 2) : b * ρ ^ 2 < b * ρ ^ 4 := by
  have h2 : 0 < ρ ^ 2 := by positivity
  have : ρ ^ 2 < ρ ^ 4 := by nlinarith
  exact mul_lt_mul_of_pos_left this hb

end Rules

section QIntegers

variable {K : Type*} [CommRing K]

/-- Numerator of the symmetric `q`-integer: `[k] = n_k / n_1`. -/
def nq (q p : K) (k : ℕ) : K := q ^ k - p ^ k

/-- `[2][3] − [4] = [2]`, cleared: `n₂n₃ − n₁n₄ = n₁n₂`. So `ρ² = [2][3]/[4] = 1 + [2]/[4]`. -/
theorem two_three_sub_four (q p : K) (hp : q * p = 1) :
    nq q p 2 * nq q p 3 - nq q p 1 * nq q p 4 = nq q p 1 * nq q p 2 := by
  unfold nq
  linear_combination (p ^ 3 - p ^ 2 * q - p * q ^ 2 + q ^ 3) * hp

/-- `[2]²[5] − [4]² = [5] − [1]`, cleared: `n₂²n₅ − n₁n₄² = n₁²(n₅ − n₁)`. -/
theorem two_sq_five_sub_four_sq (q p : K) (hp : q * p = 1) :
    nq q p 2 ^ 2 * nq q p 5 - nq q p 1 * nq q p 4 ^ 2 = nq q p 1 ^ 2 * (nq q p 5 - nq q p 1) := by
  unfold nq
  linear_combination (-p ^ 7 + 2 * p ^ 6 * q - 3 * p ^ 4 * q ^ 3 + p ^ 4 * q + 3 * p ^ 3 * q ^ 4
    - 3 * p ^ 3 * q ^ 2 + p ^ 3 + 3 * p ^ 2 * q ^ 3 - 3 * p ^ 2 * q - 2 * p * q ^ 6 - p * q ^ 4
    + 3 * p * q ^ 2 + q ^ 7 - q ^ 3) * hp

/-- Cable determinant: `[k+1]² − [k][k+2] = 1`, cleared: `n_{k+1}² − n_k n_{k+2} = n₁²`, every `k`. -/
theorem cable_det (q p : K) (hp : q * p = 1) (k : ℕ) :
    nq q p (k + 1) ^ 2 - nq q p k * nq q p (k + 2) = nq q p 1 ^ 2 := by
  have hk : q ^ k * p ^ k = 1 := by rw [← mul_pow, hp, one_pow]
  unfold nq
  linear_combination (q ^ 2 + p ^ 2 - 2 * q * p) * hk

end QIntegers

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

lemma p_pos_lt_one {q p : K} (hp : q * p = 1) (hq : 1 < q) : 0 < p ∧ p < 1 := by
  have hq0 : 0 < q := by linarith
  have hp0 : 0 < p := by
    by_contra h; push_neg at h; nlinarith
  refine ⟨hp0, ?_⟩
  by_contra h; push_neg at h; nlinarith

/-- For `q > 1`: `n₁ > 0` and `n₂ > 0`, so `[2][3] > [4]`, i.e. `ρ² > 1`. -/
theorem rho_sq_gt_one_cleared {q p : K} (hp : q * p = 1) (hq : 1 < q) :
    nq q p 1 * nq q p 4 < nq q p 2 * nq q p 3 := by
  obtain ⟨hp0, hp1⟩ := p_pos_lt_one hp hq
  have h1 : 0 < nq q p 1 := by unfold nq; simp; linarith
  have h2 : 0 < nq q p 2 := by unfold nq; nlinarith
  have := two_three_sub_four q p hp
  nlinarith [mul_pos h1 h2]

/-- The Kenyon ladder tetrahedron `[3]/√[5]` lies strictly below the production `ρ²`:
cleared, `n₁n₄² < n₂²n₅` for `q > 1` (squares compared: `[3]²/[5] < [2]²[3]²/[4]²`). -/
theorem ladder_tet_lt_production {q p : K} (hp : q * p = 1) (hq : 1 < q) :
    nq q p 1 * nq q p 4 ^ 2 < nq q p 2 ^ 2 * nq q p 5 := by
  obtain ⟨hp0, hp1⟩ := p_pos_lt_one hp hq
  have h1 : 0 < nq q p 1 := by unfold nq; simp; linarith
  have h51 : 0 < nq q p 5 - nq q p 1 := by
    unfold nq
    have a : q < q ^ 5 := by
      have : (1 : K) < q ^ 4 := one_lt_pow₀ hq (by norm_num)
      nlinarith
    have b : p ^ 5 ≤ p := by
      have : p ^ 4 ≤ 1 := pow_le_one₀ hp0.le hp1.le
      nlinarith
    simp; linarith
  have := two_sq_five_sub_four_sq q p hp
  nlinarith [mul_pos (pow_pos h1 2) h51]

end Order

end QOU.Nuclear.OctahedralWeightRules
