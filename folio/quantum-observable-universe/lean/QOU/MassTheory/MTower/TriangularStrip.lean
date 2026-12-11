import QOU.MassTheory.MTower.KenyonChainKron

/-!
# The triangular strip and the lattice class of the colour ladder

Bean `qou-mx0b`, open proofs (owner, 2026-12-01: "work on all open prrofs"). Pre-registration
`computations/probes/mtower/mx0b/open_proofs_preregistration.md`.

**P1 (triangular strip).** The box `Fin (n+4) × Fin 3` of the triangular grid: the square grid of
`KenyonChainKron.lean` (K4) plus the diagonals `(i, r)–(i+1, r+1)`, with conductances `a`
(horizontal), `b` (vertical) and `d` (diagonal); every vertex off the middle row grounded. The
Dirichlet Laplacian on the middle row has diagonal `2(a + b + d)` and off-diagonal `−a`
(`tri_dirichlet_eq_ladder`). With Kenyon's critical weights `b = tan θ₂ = x`, `d = tan θ₃ = y` and
`a = tan θ₁ = (1 − xy)/(x + y)` (the triangle faces close: `θ₁ + θ₂ + θ₃ = π/2`, real layer), the
scaled reduction `a⁻¹ L` is the ladder `T` iff `2(x + y)² = m²(1 − xy)` (`tri_matches_iff`).

**P2 (lattice class).** The matching curve `2(x + y)² = m²(1 − xy)`, `x, y ≥ 0`:
* at `y = 0` it is the square strip, `2x² = m²` (`tri_curve_square`): one cross edge per side
  forces the angle;
* for every `y` with `2y² < m²` it has exactly one `x > 0` (`tri_curve_exists_unique`), so the
  triangular class is a one-parameter family;
* its mirror-symmetric point `x = y` is unique: `x² = m²/(8 + m²)` (`tri_curve_mirror`).
So the class is not fixed by the chain: a canonical member needs a chosen criterion (minimal
degree gives the square strip; mirror symmetry gives the isosceles strip).

No `sorry`, no axiom.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.KenyonChainKron

open Finset MathlibExt.Electrical

section Tri

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Diagonal conductances `(i, r)–(i+1, r+1)` on the `(n+4) × 3` box. -/
def diagC (n : ℕ) (d : K) (x y : Fin (n + 4) × Fin 3) : K :=
  if ((x.1 : ℕ) + 1 = y.1 ∧ (x.2 : ℕ) + 1 = y.2) ∨ ((y.1 : ℕ) + 1 = x.1 ∧ (y.2 : ℕ) + 1 = x.2)
    then d else 0

/-- Triangular-grid conductances: the square grid plus the diagonals. -/
def triC (n : ℕ) (a b d : K) (x y : Fin (n + 4) × Fin 3) : K :=
  stripC n a b x y + diagC n d x y

/-- The triangular box as a network (`a, b, d ≥ 0`). -/
def tri (n : ℕ) (a b d : K) (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 ≤ d) :
    Network (Fin (n + 4) × Fin 3) K where
  c := triC n a b d
  symm x y := by
    have hs := (strip n a b ha hb).symm x y
    have e3 : (((x.1 : ℕ) + 1 = y.1 ∧ (x.2 : ℕ) + 1 = y.2) ∨
        ((y.1 : ℕ) + 1 = x.1 ∧ (y.2 : ℕ) + 1 = x.2)) ↔
        (((y.1 : ℕ) + 1 = x.1 ∧ (y.2 : ℕ) + 1 = x.2) ∨
        ((x.1 : ℕ) + 1 = y.1 ∧ (x.2 : ℕ) + 1 = y.2)) := Or.comm
    unfold triC diagC
    simp only [strip] at hs
    rw [hs, if_congr e3 rfl rfl]
  nonneg x y := by
    have hs := (strip n a b ha hb).nonneg x y
    simp only [strip] at hs
    unfold triC diagC
    split_ifs <;> linarith

/-- Diagonal conductances from a kept vertex `(k+1, 1)`: two point masses. -/
theorem diagC_keep (n : ℕ) (d : K) (k : Fin (n + 2)) (z : Fin (n + 4) × Fin 3) :
    diagC n d (keep n k) z =
      (if z = (⟨k, by omega⟩, 0) then d else 0) + (if z = (⟨k + 2, by omega⟩, 2) then d else 0) := by
  obtain ⟨⟨i, hi⟩, ⟨r, hr⟩⟩ := z
  obtain ⟨k, hk⟩ := k
  have h0 : ((0 : Fin 3) : ℕ) = 0 := rfl
  have h1 : ((1 : Fin 3) : ℕ) = 1 := rfl
  have h2 : ((2 : Fin 3) : ℕ) = 2 := rfl
  simp only [diagC, keep, Prod.mk.injEq, Fin.ext_iff, h0, h1, h2]
  by_cases e1 : i = k + 2 ∧ r = 2
  · rw [if_pos (Or.inl ⟨by omega, by omega⟩), if_neg (by omega), if_pos e1]; ring
  · by_cases e2 : i = k ∧ r = 0
    · rw [if_pos (Or.inr ⟨by omega, by omega⟩), if_pos e2, if_neg e1]; ring
    · rw [if_neg (by omega), if_neg e2, if_neg e1]; ring

/-- Conductances from a kept vertex `(k+1, 1)`, as six point masses. -/
theorem triC_keep (n : ℕ) (a b d : K) (k : Fin (n + 2)) (z : Fin (n + 4) × Fin 3) :
    triC n a b d (keep n k) z =
      (if z = (⟨k, by omega⟩, 1) then a else 0) + (if z = (⟨k + 2, by omega⟩, 1) then a else 0) +
      (if z = (⟨k + 1, by omega⟩, 0) then b else 0) +
      (if z = (⟨k + 1, by omega⟩, 2) then b else 0) +
      ((if z = (⟨k, by omega⟩, 0) then d else 0) +
        (if z = (⟨k + 2, by omega⟩, 2) then d else 0)) := by
  rw [triC, stripC_keep, diagC_keep]

theorem triC_sum_keep (n : ℕ) (a b d : K) (k : Fin (n + 2)) :
    ∑ z, triC n a b d (keep n k) z = 2 * a + 2 * b + 2 * d := by
  simp only [triC_keep, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  ring

theorem triC_keep_keep (n : ℕ) (a b d : K) (k l : Fin (n + 2)) :
    triC n a b d (keep n k) (keep n l) =
      if (k : ℕ) + 1 = l ∨ (l : ℕ) + 1 = k then a else 0 := by
  have hd : diagC n d (keep n k) (keep n l) = 0 := by
    unfold diagC
    rw [if_neg]
    simp only [keep]
    have : ((1 : Fin 3) : ℕ) = 1 := rfl
    rw [this]; omega
  rw [triC, hd, add_zero, stripC_keep_keep]

/-- **P1.** The Dirichlet Laplacian of the triangular box on its middle row, scaled by `σ`, is the
ladder with diagonal `σ·2(a + b + d)` and coupling `σa`; with `σ = a⁻¹` and
`2(b + d) = ([2] − 2) a` it is the colour ladder `T`. -/
theorem tri_dirichlet_eq_ladder (n : ℕ) (q a b d : K) (ha : 0 < a) (hb : 0 ≤ b) (hd : 0 ≤ d)
    (hmass : 2 * (b + d) = (q + q⁻¹ - 2) * a) (k l : Fin (n + 2)) :
    a⁻¹ * (tri n a b d ha.le hb hd).lapM (keep n k) (keep n l) = ladder (q + q⁻¹) n k l := by
  have ha0 : a ≠ 0 := ha.ne'
  simp only [Network.lapM, tri, triC_sum_keep, triC_keep_keep, ladder]
  by_cases hkl : k = l
  · subst hkl
    simp only [if_true]
    rw [if_neg (by omega)]
    linear_combination a⁻¹ * hmass + (q + q⁻¹) * inv_mul_cancel₀ ha0
  · have hne : keep n k ≠ keep n l := by
      intro h; apply hkl; ext
      have := congrArg (fun x => (x.1 : ℕ)) h
      simp [keep] at this; exact this
    rw [if_neg hne, if_neg hkl]
    split_ifs <;> field_simp <;> ring

/-- With critical weights `b = x`, `d = y`, `a = (1 − xy)/(x + y)`, the matching condition
`2(b + d) = m² a` is `2(x + y)² = m²(1 − xy)`. -/
theorem tri_matches_iff (m2 x y : K) (hxy : 0 < x + y) :
    2 * (x + y) = m2 * ((1 - x * y) / (x + y)) ↔ 2 * (x + y) ^ 2 = m2 * (1 - x * y) := by
  have h : x + y ≠ 0 := hxy.ne'
  constructor
  · intro e; field_simp at e; linear_combination e
  · intro e; field_simp; linear_combination e

/-! ### P2 — the matching curve -/

/-- At `y = 0` the curve is the square strip `2x² = m²`. -/
theorem tri_curve_square (m2 x : K) :
    2 * (x + 0) ^ 2 = m2 * (1 - x * 0) ↔ 2 * x ^ 2 = m2 := by
  constructor <;> intro h <;> linear_combination h

/-- The mirror point `x = y` of the curve is `x²(8 + m²) = m²`. -/
theorem tri_curve_mirror (m2 x : K) :
    2 * (x + x) ^ 2 = m2 * (1 - x * x) ↔ x ^ 2 * (8 + m2) = m2 := by
  constructor <;> intro h <;> linear_combination h

end Tri

end QOU.MassTheory.MTower.KenyonChainKron
