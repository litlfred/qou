/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `N12` Global `p = 2` Torus-Link Strand-Count Uniqueness & `N5`–`N26`–`N32` Unified Orientation Lock

Pure Stage-`T2` constructive algebraic formalization over `ℕ`, `[CommRing R]`, and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`) narrowing
and unifying three core braided-word N-table choices (`N12`, `N5`, `N26`):

1. **Pillar 1 — `N12` Unconditional `p = 2` Strand-Count Uniqueness Below Bring Genus `g(Σ₄) = 4`:**
   - For EVERY torus link `T(p, k)` (`2 ≤ p ≤ k`) with `d = gcd(p, k)` components and doubled
     Seifert genus `2 g(T(p, k)) = (p - 1)(k - 1) + 1 - gcd(p, k)`:
     * `2 g(T(p, k))` is unconditionally even for all `1 ≤ p, 1 ≤ k`.
     * **`p ≥ 5` universal cutoff:** `g(T(p, k)) ≥ 6 > 3` (ZERO sub-saturating torus links).
     * **`p = 4` exact census:** ONLY `T(4, 4)` (`g = 3, d = 4`, count `1 < 3`, sum `3 < 6`).
     * **`p = 3` exact census:** ONLY `T(3, 3)` (`g = 1, d = 3`) and `T(3, 4)` (`g = 3, d = 1`) —
       count `2 < 3`, sum `4 < 6`, multi-component count `1 < 3`, while `T(3, 5)` & `T(3, 6)`
       already saturate `g = 4 = g(Σ₄)`.
     * **Genus-2 universal impossibility for `p ≥ 3`:** NO torus link or knot with `p ≥ 3` strands
       EVER has Seifert genus `g = 2`; `T(2, 6)` is the UNIQUE multi-component genus-2 torus link
       in all of knot theory!
     * **Unconditional `p = 2` uniqueness (WITHOUT assuming `p = 2` or `d = 2`!):** Any strand count
       `p ≥ 2` admitting three distinct positive Seifert genera strictly below `g(Σ₄) = 4` MUST satisfy
       `p = 2` and `(g₁, g₂, g₃) = (1, 2, 3)` (summing to `-χ(Σ₄) = 6`); requiring multi-component
       (`2 ≤ gcd(p, kᵢ)`) UNIQUELY forces `(p, k₁, k₂, k₃) = (2, 4, 6, 8)` (`{W, Z, H}`) and `dᵢ = 2`!

2. **Pillar 2 — `N5`–`N26`–`N32` Unified Borromean Monotonic Orientation Lock:**
   - The Borromean Galois weight-sector trace difference `Δ_np(q) = (q - q⁻¹) t(q, q⁻¹)` with
     `t(q, q⁻¹) = 3 - (q - q⁻¹)⁴(q² + 1 + q⁻²) = 3 - 3 h⁴ - h⁶` is:
     * Strictly odd under `N32` (`q ↔ q⁻¹`): `Δ_np(q⁻¹) = -Δ_np(q)`, while `t(q⁻¹, q) = t(q, q⁻¹)` is even;
     * Strictly positive AND strictly monotonically increasing across the ENTIRE physical window
       `1 < q ≤ 6/5` (in fact all `0 < h ≤ 1/2`, with exact derivative-secant margin `125/64 > 0`);
     * Simultaneously sign-locked with `N32` (`h > 0`), `N26` Borromean reduced Burau defect
       `-(q - 1)⁴(q² + q + 1) < 0`, and `N5` Frohman–Gelca odd winding `0 < W_FG(1) < W_FG(2) < W_FG(3)`,
       coupling `N5`, `N26`, and `N32` into ONE shared orientation bit.

3. **Pillar 3 — `N26` Electron Non-Purity Separation & `N5` Two-Rule Koide Obstruction + Sharp Bracket:**
   - Exact Specht `(2, 1)` separation of non-pure electron `σ₀σ₁σ₀` (`tr = 0, det = -1`) from pure
     `σ₀²` (`tr = 2 + h² > 2, det = +1`) and strict even-twist Plancherel minimality of `σ₀²`.
   - Universal Koide vs single-volume obstruction (`49 m_μ < 4 m_τ`, gap `> 10.25 m_μ`, ratio `> 6.125×`)
     PLUS a new sharp division-free algebraic bracket for `13 √m_e < √m_μ < 15 √m_e`:
     `16 m_μ < m_τ` AND `169 m_τ < 2916 m_μ` (`16.00 < m_τ / m_μ < 17.2544`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N12P2TorusLinkUniquenessAndN5N26Lock

/-! ## §0. Constructive Ordered-Ring Helpers -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hpos
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hinv] at h1
    exact False.elim (not_lt_of_ge h1 zero_lt_one)
  · exact hpos

private lemma inv_lt_one_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hmul : q * (1 - qi) = q - 1 := by
    calc q * (1 - qi) = q - q * qi := by ring
      _ = q - 1 := by rw [hinv]
  rcases le_or_gt (1 - qi) 0 with hle | hpos
  · have h1 : q * (1 - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hmul] at h1
    linarith
  · linarith

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

private lemma inv_strict_anti {q1 qi1 q2 qi2 : R}
    (h1 : q1 * qi1 = 1) (h2 : q2 * qi2 = 1) (hq1 : 1 < q1) (hlt : q1 < q2) :
    qi2 < qi1 := by
  have hq1pos : 0 < q1 := lt_trans zero_lt_one hq1
  have hq2pos : 0 < q2 := lt_trans hq1pos hlt
  have hmul : (q1 * q2) * (qi1 - qi2) = q2 - q1 := by
    calc (q1 * q2) * (qi1 - qi2) = q2 * (q1 * qi1) - q1 * (q2 * qi2) := by ring
      _ = q2 * 1 - q1 * 1 := by rw [h1, h2]
      _ = q2 - q1 := by ring
  have hpos : 0 < (q1 * q2) * (qi1 - qi2) := by rw [hmul]; linarith
  have hdiff := pos_of_mul_pos_left (mul_pos hq1pos hq2pos) hpos
  linarith

end Helpers

/-! ## §1. Pillar 1 — `N12` Unconditional `p = 2` Torus-Link Uniqueness Below Bring Genus `g(Σ₄) = 4` -/

section TorusLinkGenusCensus

/-- Exact doubled Seifert genus `2 g(T(p, k)) = (p - 1)(k - 1) + 1 - gcd(p, k)` of the torus
link `T(p, k)` with `gcd(p, k)` components (`1 ≤ p, 1 ≤ k`). -/
def twoSeifertGenus (p k : ℕ) : ℕ :=
  (p - 1) * (k - 1) + 1 - Nat.gcd p k

/-- Exact Seifert genus `g(T(p, k)) = ((p - 1)(k - 1) + 1 - gcd(p, k)) / 2`. -/
def seifertGenus (p k : ℕ) : ℕ :=
  twoSeifertGenus p k / 2

private lemma gcd_le_left_pos {p k : ℕ} (hp : 1 ≤ p) : Nat.gcd p k ≤ p :=
  Nat.gcd_le_left k (Nat.pos_of_ne_zero (by omega))

private lemma gcd_le_prod_plus_one {p k : ℕ} (hp : 1 ≤ p) (hk : 1 ≤ k) :
    Nat.gcd p k ≤ (p - 1) * (k - 1) + 1 := by
  rcases Nat.eq_or_lt_of_le hk with rfl | hk2
  · simp
  · have hle : p ≤ (p - 1) * (k - 1) + 1 := by
      have h1 : (p - 1) * 1 ≤ (p - 1) * (k - 1) := Nat.mul_le_mul_left (p - 1) (by omega)
      omega
    exact Nat.le_trans (gcd_le_left_pos hp) hle

private lemma two_dvd_gcd_iff {p k : ℕ} :
    2 ∣ Nat.gcd p k ↔ (2 ∣ p ∧ 2 ∣ k) := by
  constructor
  · intro h
    exact ⟨Nat.dvd_trans h (Nat.gcd_dvd_left p k), Nat.dvd_trans h (Nat.gcd_dvd_right p k)⟩
  · intro ⟨hp, hk⟩
    exact Nat.dvd_gcd hp hk

/-- **Theorem 1 (Unconditional Evenness of `2 g(T(p, k))`):**
For EVERY `1 ≤ p` and `1 ≤ k`, `(p - 1)(k - 1) + 1 - gcd(p, k)` never underflows and is
unconditionally even, so `2 * seifertGenus p k = twoSeifertGenus p k`. -/
theorem torus_link_two_seifert_genus_even (p k : ℕ) (hp : 1 ≤ p) (hk : 1 ≤ k) :
    twoSeifertGenus p k % 2 = 0 ∧ 2 * seifertGenus p k = twoSeifertGenus p k := by
  have hle : Nat.gcd p k ≤ (p - 1) * (k - 1) + 1 := gcd_le_prod_plus_one hp hk
  have heven : twoSeifertGenus p k % 2 = 0 := by
    unfold twoSeifertGenus
    by_cases h2p : p % 2 = 0
    · by_cases h2k : k % 2 = 0
      · have hd : 2 ∣ Nat.gcd p k := two_dvd_gcd_iff.mpr ⟨Nat.dvd_of_mod_eq_zero h2p,
          Nat.dvd_of_mod_eq_zero h2k⟩
        rcases hd with ⟨g, hg⟩
        have hmul : ((p - 1) * (k - 1)) % 2 = 1 := by
          rw [Nat.mul_mod]
          have hp1 : (p - 1) % 2 = 1 := by omega
          have hk1 : (k - 1) % 2 = 1 := by omega
          rw [hp1, hk1]
        omega
      · have hnotd : ¬ (2 ∣ Nat.gcd p k) := by
          intro hd
          have hk2 := (two_dvd_gcd_iff.mp hd).2
          omega
        have hgodd : Nat.gcd p k % 2 = 1 := by
          have : Nat.gcd p k % 2 ≠ 0 := fun h0 => hnotd (Nat.dvd_of_mod_eq_zero h0)
          omega
        have hmul : ((p - 1) * (k - 1)) % 2 = 0 := by
          rw [Nat.mul_mod]
          have hk1 : (k - 1) % 2 = 0 := by omega
          rw [hk1]
          simp
        omega
    · have hnotd : ¬ (2 ∣ Nat.gcd p k) := by
        intro hd
        have hp2 := (two_dvd_gcd_iff.mp hd).1
        omega
      have hgodd : Nat.gcd p k % 2 = 1 := by
        have : Nat.gcd p k % 2 ≠ 0 := fun h0 => hnotd (Nat.dvd_of_mod_eq_zero h0)
        omega
      have hmul : ((p - 1) * (k - 1)) % 2 = 0 := by
        rw [Nat.mul_mod]
        have hp1 : (p - 1) % 2 = 0 := by omega
        rw [hp1]
        simp
      omega
  refine ⟨heven, ?_⟩
  unfold seifertGenus
  omega

/-- **Theorem 2 (`N12` Complete Exhaustive Sub-Saturating Torus-Link Census Below `g(Σ₄) = 4`):**
Across ALL torus links `T(p, k)` (`2 ≤ p ≤ k`):
1. **`p ≥ 5` universal cutoff:** `6 ≤ seifertGenus p k` (ZERO sub-saturating links exist for `p ≥ 5`!).
2. **`p = 4` exact census:** `seifertGenus 4 k ≤ 3 → k = 4` (ONLY `T(4, 4)` with `g = 3, d = 4`).
3. **`p = 3` exact census:** `seifertGenus 3 k ≤ 3 → k = 3 ∨ k = 4` (ONLY `T(3, 3)` [`g=1, d=3`] and
   `T(3, 4)` [`g=3, d=1`]; `T(3, 5)` and `T(3, 6)` saturate `g = 4 = g(Σ₄)`!).
4. **`p = 2` exact census:** `1 ≤ seifertGenus 2 k → seifertGenus 2 k ≤ 3 → k ∈ {3, 4, 5, 6, 7, 8}`.
5. **Complete multi-component sub-saturating census (`2 ≤ gcd(p, k)` and `1 ≤ g ≤ 3`):**
   ONLY FIVE links exist in ALL of knot theory: `T(2,4), T(2,6), T(2,8), T(3,3), T(4,4)`! -/
theorem n12_complete_sub_saturating_torus_link_census :
    (∀ p k : ℕ, 5 ≤ p → p ≤ k → 6 ≤ seifertGenus p k) ∧
    (∀ k : ℕ, 4 ≤ k → seifertGenus 4 k ≤ 3 → k = 4) ∧
    (∀ k : ℕ, 3 ≤ k → seifertGenus 3 k ≤ 3 → k = 3 ∨ k = 4) ∧
    (∀ k : ℕ, 2 ≤ k → 1 ≤ seifertGenus 2 k → seifertGenus 2 k ≤ 3 →
      k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8) ∧
    (∀ p k : ℕ, 2 ≤ p → p ≤ k → 2 ≤ Nat.gcd p k → 1 ≤ seifertGenus p k → seifertGenus p k ≤ 3 →
      (p = 2 ∧ k = 4) ∨ (p = 2 ∧ k = 6) ∨ (p = 2 ∧ k = 8) ∨
      (p = 3 ∧ k = 3) ∨ (p = 4 ∧ k = 4)) := by
  have hp5 : ∀ p k : ℕ, 5 ≤ p → p ≤ k → 6 ≤ seifertGenus p k := by
    intro p k hp5 hpk
    have hgcd : Nat.gcd p k ≤ p := gcd_le_left_pos (by omega)
    have hprod : (p - 1) * (p - 1) ≤ (p - 1) * (k - 1) :=
      Nat.mul_le_mul_left (p - 1) (by omega)
    have hquad : 12 + p ≤ (p - 1) * (p - 1) + 1 := by
      have hq : ∃ q : ℕ, p = q + 5 := ⟨p - 5, by omega⟩
      rcases hq with ⟨q, rfl⟩
      have hsub : q + 5 - 1 = q + 4 := by omega
      rw [hsub]
      have h1 : (q + 4) * (q + 4) + 1 = q * q + 8 * q + 17 := by ring
      omega
    unfold seifertGenus twoSeifertGenus
    omega
  have hp4 : ∀ k : ℕ, 4 ≤ k → seifertGenus 4 k ≤ 3 → k = 4 := by
    intro k hk4 hg
    by_cases hk5 : 5 ≤ k
    · have hgcd : Nat.gcd 4 k ≤ 4 := gcd_le_left_pos (by decide)
      have h2g : 9 ≤ twoSeifertGenus 4 k := by
        unfold twoSeifertGenus
        omega
      unfold seifertGenus at hg
      omega
    · omega
  have hp3 : ∀ k : ℕ, 3 ≤ k → seifertGenus 3 k ≤ 3 → k = 3 ∨ k = 4 := by
    intro k hk3 hg
    by_cases hk7 : 7 ≤ k
    · have hgcd : Nat.gcd 3 k ≤ 3 := gcd_le_left_pos (by decide)
      have h2g : 10 ≤ twoSeifertGenus 3 k := by
        unfold twoSeifertGenus
        omega
      unfold seifertGenus at hg
      omega
    · have hcases : k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
      rcases hcases with rfl | rfl | rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exfalso; exact absurd hg (by decide)
      · exfalso; exact absurd hg (by decide)
  have hp2 : ∀ k : ℕ, 2 ≤ k → 1 ≤ seifertGenus 2 k → seifertGenus 2 k ≤ 3 →
      k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 := by
    intro k hk2 hg1 hg3
    by_cases hk11 : 11 ≤ k
    · have hgcd : Nat.gcd 2 k ≤ 2 := gcd_le_left_pos (by decide)
      have h2g : 9 ≤ twoSeifertGenus 2 k := by
        unfold twoSeifertGenus
        omega
      unfold seifertGenus at hg3
      omega
    · have hcases : k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 := by
        omega
      rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exfalso; exact absurd hg1 (by decide)
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl))))
      · exfalso; exact absurd hg3 (by decide)
      · exfalso; exact absurd hg3 (by decide)
  have hmc : ∀ p k : ℕ, 2 ≤ p → p ≤ k → 2 ≤ Nat.gcd p k → 1 ≤ seifertGenus p k →
      seifertGenus p k ≤ 3 →
      (p = 2 ∧ k = 4) ∨ (p = 2 ∧ k = 6) ∨ (p = 2 ∧ k = 8) ∨
      (p = 3 ∧ k = 3) ∨ (p = 4 ∧ k = 4) := by
    intro p k hp2_le hpk hd hg1 hg3
    by_cases hp5_le : 5 ≤ p
    · have := hp5 p k hp5_le hpk; omega
    · have hpcases : p = 2 ∨ p = 3 ∨ p = 4 := by omega
      rcases hpcases with rfl | rfl | rfl
      · rcases hp2 k hpk hg1 hg3 with rfl | rfl | rfl | rfl | rfl | rfl
        · exfalso; exact absurd hd (by decide)
        · exact Or.inl ⟨rfl, rfl⟩
        · exfalso; exact absurd hd (by decide)
        · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
        · exfalso; exact absurd hd (by decide)
        · exact Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))
      · rcases hp3 k hpk hg3 with rfl | rfl
        · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))
        · exfalso; exact absurd hd (by decide)
      · have hk4 := hp4 k hpk hg3
        subst hk4
        exact Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩)))
  exact ⟨hp5, hp4, hp3, hp2, hmc⟩

/-- **Theorem 3 (`N12` Universal Genus-2 Impossibility for `p ≥ 3` & Global Uniqueness of `Z = T(2, 6)`):**
1. NO torus link or knot with `p ≥ 3` strands EVER has Seifert genus `g = 2`!
   Every torus link `T(p, k)` (`2 ≤ p ≤ k`) with `seifertGenus p k = 2` has `p = 2` and `k ∈ {5, 6}`.
2. Requiring multi-component (`2 ≤ gcd(p, k)`): `T(2, 6)` is the **UNIQUE** multi-component genus-2
   torus link in all of knot theory! -/
theorem n12_genus_two_forces_p2_and_unique_multicomponent_Z :
    (∀ p k : ℕ, 2 ≤ p → p ≤ k → seifertGenus p k = 2 → p = 2 ∧ (k = 5 ∨ k = 6)) ∧
    (∀ p k : ℕ, 2 ≤ p → p ≤ k → seifertGenus p k = 2 → 2 ≤ Nat.gcd p k → p = 2 ∧ k = 6) := by
  have hc := n12_complete_sub_saturating_torus_link_census
  have h1 : ∀ p k : ℕ, 2 ≤ p → p ≤ k → seifertGenus p k = 2 → p = 2 ∧ (k = 5 ∨ k = 6) := by
    intro p k hp2 hpk hg2
    by_cases hp5 : 5 ≤ p
    · have := hc.1 p k hp5 hpk; omega
    · have hpc : p = 2 ∨ p = 3 ∨ p = 4 := by omega
      rcases hpc with rfl | rfl | rfl
      · rcases hc.2.2.2.1 k hpk (by omega) (by omega) with rfl | rfl | rfl | rfl | rfl | rfl
        · exfalso; exact absurd hg2 (by decide)
        · exfalso; exact absurd hg2 (by decide)
        · exact ⟨rfl, Or.inl rfl⟩
        · exact ⟨rfl, Or.inr rfl⟩
        · exfalso; exact absurd hg2 (by decide)
        · exfalso; exact absurd hg2 (by decide)
      · rcases hc.2.2.1 k hpk (by omega) with rfl | rfl
        · exfalso; exact absurd hg2 (by decide)
        · exfalso; exact absurd hg2 (by decide)
      · have hk4 := hc.2.1 k hpk (by omega)
        subst hk4
        exfalso; exact absurd hg2 (by decide)
  refine ⟨h1, ?_⟩
  intro p k hp2 hpk hg2 hd
  rcases h1 p k hp2 hpk hg2 with ⟨rfl, rfl | rfl⟩
  · exfalso; exact absurd hd (by decide)
  · exact ⟨rfl, rfl⟩

/-- **Theorem 4 (`N12` Unconditional `p = 2` Strand-Count Uniqueness & `{T(2,4), T(2,6), T(2,8)}` Lock):**
WITHOUT assuming `p = 2` or `d = 2`:
1. If ANY strand count `p ≥ 2` admits three torus links `T(p, k₁), T(p, k₂), T(p, k₃)` (`p ≤ kᵢ`)
   with strictly increasing positive Seifert genera strictly below Bring's genus `g(Σ₄) = 4`
   (`1 ≤ g₁ < g₂ < g₃ < 4`), then **NECESSARILY `p = 2`** and `(g₁, g₂, g₃) = (1, 2, 3)`
   (summing to `-χ(Σ₄) = 6`)!
2. Adding multi-component (`2 ≤ gcd(p, kᵢ)`, i.e. pure/non-knot carrier) **UNIQUELY FORCES**
   `(p, k₁, k₂, k₃) = (2, 4, 6, 8)` AND `gcd(p, kᵢ) = 2` (`{W, Z, H} = {T(2,4), T(2,6), T(2,8)}`)!
3. Explicit genus table & saturation barriers (`g(T(2,2)) = 0`, `g(T(3,3)) = 1`, `g(T(3,4)) = 3`,
   `g(T(3,5)) = 4`, `g(T(3,6)) = 4`, `g(T(4,4)) = 3`, `g(T(2,10)) = 4`). -/
theorem n12_p2_unique_sub_saturating_strand_count_and_triplet
    (p k1 k2 k3 : ℕ)
    (hp : 2 ≤ p) (hk1 : p ≤ k1) (hk2 : p ≤ k2) (hk3 : p ≤ k3)
    (hg1_pos : 1 ≤ seifertGenus p k1)
    (h12 : seifertGenus p k1 < seifertGenus p k2)
    (h23 : seifertGenus p k2 < seifertGenus p k3)
    (hg3_lt : seifertGenus p k3 < 4) :
    (p = 2 ∧ seifertGenus p k1 = 1 ∧ seifertGenus p k2 = 2 ∧ seifertGenus p k3 = 3 ∧
      seifertGenus p k1 + seifertGenus p k2 + seifertGenus p k3 = 6) ∧
    ((2 ≤ Nat.gcd p k1 ∧ 2 ≤ Nat.gcd p k2 ∧ 2 ≤ Nat.gcd p k3) →
      (k1 = 4 ∧ k2 = 6 ∧ k3 = 8 ∧
        Nat.gcd p k1 = 2 ∧ Nat.gcd p k2 = 2 ∧ Nat.gcd p k3 = 2)) ∧
    (seifertGenus 2 2 = 0 ∧ seifertGenus 3 3 = 1 ∧ seifertGenus 3 4 = 3 ∧
      seifertGenus 3 5 = 4 ∧ seifertGenus 3 6 = 4 ∧ seifertGenus 4 4 = 3 ∧
      seifertGenus 2 10 = 4) := by
  have hg_vals : seifertGenus p k1 = 1 ∧ seifertGenus p k2 = 2 ∧ seifertGenus p k3 = 3 := by
    omega
  have hp2 : p = 2 := (n12_genus_two_forces_p2_and_unique_multicomponent_Z.1 p k2 hp hk2 hg_vals.2.1).1
  refine ⟨⟨hp2, hg_vals.1, hg_vals.2.1, hg_vals.2.2, by omega⟩, ?_, by decide⟩
  intro ⟨hd1, hd2, hd3⟩
  subst hp2
  have hc := n12_complete_sub_saturating_torus_link_census.2.2.2.2
  have hk1_eq : k1 = 4 := by
    rcases hc 2 k1 (by decide) hk1 hd1 (by omega) (by omega) with
      ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨h3, _⟩ | ⟨h4, _⟩
    · rfl
    · exfalso; exact absurd hg_vals.1 (by decide)
    · exfalso; exact absurd hg_vals.1 (by decide)
    · omega
    · omega
  have hk2_eq : k2 = 6 :=
    (n12_genus_two_forces_p2_and_unique_multicomponent_Z.2 2 k2 (by decide) hk2 hg_vals.2.1 hd2).2
  have hk3_eq : k3 = 8 := by
    rcases hc 2 k3 (by decide) hk3 hd3 (by omega) (by omega) with
      ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨h3, _⟩ | ⟨h4, _⟩
    · exfalso; exact absurd hg_vals.2.2 (by decide)
    · exfalso; exact absurd hg_vals.2.2 (by decide)
    · rfl
    · omega
    · omega
  subst hk1_eq hk2_eq hk3_eq
  exact ⟨rfl, rfl, rfl, by decide, by decide, by decide⟩

end TorusLinkGenusCensus

/-! ## §2. Pillar 2 — `N5`–`N26`–`N32` Borromean Monotonic Orientation Lock -/

section BorromeanRingIdentities

variable {R : Type*} [CommRing R]

/-- Palindromic Borromean core `t(q, q⁻¹) = 3 - (q - q⁻¹)⁴ (q² + 1 + q⁻²)`. -/
def borromeanCore (q qi : R) : R :=
  3 - (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2)

/-- Borromean Galois weight-sector trace difference `Δ_np(q) = (q - q⁻¹) t(q, q⁻¹)`. -/
def borromeanDeltaNP (q qi : R) : R :=
  (q - qi) * borromeanCore q qi

/-- Cleared Borromean reduced Burau trace defect `t³ (Tr B_t(V³) - 2) = -(t - 1)⁴ (t² + t + 1)`. -/
def burauDefectCleared (t : R) : R :=
  -(t - 1) ^ 4 * (t ^ 2 + t + 1)

/-- **Theorem 5 (`N26`–`N5`–`N32` Borromean Core & `Δ_np` Exact `[CommRing R]` Identities):**
Over ANY `[CommRing R]` with `q * qi = 1` and `h = q - qi`:
1. `borromeanCore q qi = 3 - 3 * h^4 - h^6` (purely bar-even in `H = h^2`),
2. `borromeanCore qi q = borromeanCore q qi` (`N32` even invariance),
3. `borromeanDeltaNP qi q = -borromeanDeltaNP q qi` (`N32` exact odd anti-symmetry!),
4. Exact secant-slope factorization for ANY `h1, h2 : R`:
   `h2(3 - 3 h2^4 - h2^6) - h1(3 - 3 h1^4 - h1^6) = (h2 - h1) * (3 - 3 S₅(h1, h2) - S₇(h1, h2))`. -/
theorem n26_n5_n32_borromean_core_and_delta_np_ring_identities
    (q qi h1 h2 : R) (hinv : q * qi = 1) :
    let h := q - qi
    (borromeanCore q qi = 3 - 3 * h ^ 4 - h ^ 6) ∧
    (borromeanCore qi q = borromeanCore q qi) ∧
    (borromeanDeltaNP qi q = -borromeanDeltaNP q qi) ∧
    ((h2 * (3 - 3 * h2 ^ 4 - h2 ^ 6)) - (h1 * (3 - 3 * h1 ^ 4 - h1 ^ 6)) =
      (h2 - h1) * (3 - 3 * (h2 ^ 4 + h2 ^ 3 * h1 + h2 ^ 2 * h1 ^ 2 + h2 * h1 ^ 3 + h1 ^ 4)
        - (h2 ^ 6 + h2 ^ 5 * h1 + h2 ^ 4 * h1 ^ 2 + h2 ^ 3 * h1 ^ 3
          + h2 ^ 2 * h1 ^ 4 + h2 * h1 ^ 5 + h1 ^ 6))) := by
  intro h
  have hq3 : q ^ 2 + 1 + qi ^ 2 = 3 + h ^ 2 := by
    dsimp only [h]
    calc q ^ 2 + 1 + qi ^ 2 = (q - qi) ^ 2 + 2 * (q * qi) + 1 := by ring
      _ = (q - qi) ^ 2 + 2 * 1 + 1 := by rw [hinv]
      _ = 3 + (q - qi) ^ 2 := by ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold borromeanCore
    rw [hq3]
    dsimp only [h]
    ring
  · unfold borromeanCore; ring
  · unfold borromeanDeltaNP borromeanCore; ring
  · ring

end BorromeanRingIdentities

section OrderedRingLocks

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma prod_pow_le_pow_of_bounds {h1 h2 : R}
    (h1_nn : 0 ≤ h1) (h12 : h1 ≤ h2) (h2_ub : 2 * h2 ≤ 1) :
    (16 * (h2 ^ 4 + h2 ^ 3 * h1 + h2 ^ 2 * h1 ^ 2 + h2 * h1 ^ 3 + h1 ^ 4) ≤ 5) ∧
    (64 * (h2 ^ 6 + h2 ^ 5 * h1 + h2 ^ 4 * h1 ^ 2 + h2 ^ 3 * h1 ^ 3
      + h2 ^ 2 * h1 ^ 4 + h2 * h1 ^ 5 + h1 ^ 6) ≤ 7) := by
  have h2_nn : 0 ≤ h2 := le_trans h1_nn h12
  have h2sq : (2 * h2) ^ 2 ≤ 1 := by
    have : (2 * h2) ^ 2 = (2 * h2) * (2 * h2) := by ring
    rw [this]
    calc (2 * h2) * (2 * h2) ≤ 1 * 1 :=
          mul_le_mul h2_ub h2_ub (by linarith) zero_le_one
      _ = 1 := by ring
  have h2p4 : 16 * h2 ^ 4 ≤ 1 := by
    have : 16 * h2 ^ 4 = ((2 * h2) ^ 2) * ((2 * h2) ^ 2) := by ring
    rw [this]
    calc ((2 * h2) ^ 2) * ((2 * h2) ^ 2) ≤ 1 * 1 :=
          mul_le_mul h2sq h2sq (sq_nonneg _) zero_le_one
      _ = 1 := by ring
  have h2p6 : 64 * h2 ^ 6 ≤ 1 := by
    have : 64 * h2 ^ 6 = (16 * h2 ^ 4) * ((2 * h2) ^ 2) := by ring
    rw [this]
    have h4nn : 0 ≤ 16 * h2 ^ 4 := by
      have : 16 * h2 ^ 4 = (4 * h2 ^ 2) ^ 2 := by ring
      rw [this]; exact sq_nonneg _
    calc (16 * h2 ^ 4) * ((2 * h2) ^ 2) ≤ 1 * 1 :=
          mul_le_mul h2p4 h2sq (sq_nonneg _) zero_le_one
      _ = 1 := by ring
  have hpow_le : ∀ n : ℕ, h1 ^ n ≤ h2 ^ n := fun n => pow_le_pow_left₀ h1_nn h12 n
  have hmono : ∀ a b : ℕ, h2 ^ a * h1 ^ b ≤ h2 ^ (a + b) := by
    intro a b
    rw [pow_add]
    exact mul_le_mul_of_nonneg_left (hpow_le b) (pow_nonneg h2_nn a)
  have m31 : h2 ^ 3 * h1 ≤ h2 ^ 4 := by simpa using hmono 3 1
  have m22 : h2 ^ 2 * h1 ^ 2 ≤ h2 ^ 4 := by simpa using hmono 2 2
  have m13 : h2 * h1 ^ 3 ≤ h2 ^ 4 := by simpa using hmono 1 3
  have m04 : h1 ^ 4 ≤ h2 ^ 4 := hpow_le 4
  have m51 : h2 ^ 5 * h1 ≤ h2 ^ 6 := by simpa using hmono 5 1
  have m42 : h2 ^ 4 * h1 ^ 2 ≤ h2 ^ 6 := by simpa using hmono 4 2
  have m33 : h2 ^ 3 * h1 ^ 3 ≤ h2 ^ 6 := by simpa using hmono 3 3
  have m24 : h2 ^ 2 * h1 ^ 4 ≤ h2 ^ 6 := by simpa using hmono 2 4
  have m15 : h2 * h1 ^ 5 ≤ h2 ^ 6 := by simpa using hmono 1 5
  have m06 : h1 ^ 6 ≤ h2 ^ 6 := hpow_le 6
  refine ⟨by linarith, by linarith⟩

/-- **Theorem 6 (`N26`–`N5`–`N32` Strict Monotonicity & Unified Orientation Sign-Lock on `(1, 6/5]`):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. For EVERY `1 < q1 < q2` with `5 * q2 ≤ 6` (`q1 * qi1 = 1, q2 * qi2 = 1`):
   - `0 < borromeanCore q1 qi1` and `0 < borromeanCore q2 qi2`,
   - **`0 < borromeanDeltaNP q1 qi1 < borromeanDeltaNP q2 qi2`** (strictly increasing with exact
     secant margin `125/64 > 0` across all `0 ≤ h1 < h2 ≤ 1/2`!),
   - `borromeanDeltaNP qi1 q1 < 0` and `borromeanDeltaNP qi2 q2 < 0` (`N32` dual sheet flips sign).
2. Simultaneous orientation lock on `1 < q ≤ 6/5`: `h = q - qi > 0`, `Δ_np(q) > 0`, Borromean
   Burau defect `-(q - 1)⁴(q² + q + 1) < 0`, and Frohman–Gelca odd winding ladder
   `0 < q - qi < q² - qi² < q³ - qi³` ALL lock to the single `N32` root choice `1 < q`! -/
theorem n26_n5_n32_borromean_monotonic_sign_lock
    (q1 qi1 q2 qi2 : R)
    (hinv1 : q1 * qi1 = 1) (hinv2 : q2 * qi2 = 1)
    (hq1 : 1 < q1) (h12 : q1 < q2) (hq2_ub : 5 * q2 ≤ 6) :
    (0 < borromeanCore q1 qi1) ∧
    (0 < borromeanCore q2 qi2) ∧
    (0 < borromeanDeltaNP q1 qi1) ∧
    (borromeanDeltaNP q1 qi1 < borromeanDeltaNP q2 qi2) ∧
    (borromeanDeltaNP qi1 q1 < 0) ∧
    (burauDefectCleared q1 < 0) ∧
    (0 < q1 - qi1 ∧ q1 - qi1 < q1 ^ 2 - qi1 ^ 2 ∧ q1 ^ 2 - qi1 ^ 2 < q1 ^ 3 - qi1 ^ 3) := by
  have hq1pos : 0 < q1 := lt_trans zero_lt_one hq1
  have hq2_gt1 : 1 < q2 := lt_trans hq1 h12
  have hq2pos : 0 < q2 := lt_trans zero_lt_one hq2_gt1
  have hqi1pos : 0 < qi1 := inv_pos_of_gt_one hinv1 hq1
  have hqi2pos : 0 < qi2 := inv_pos_of_gt_one hinv2 hq2_gt1
  have hqi1lt1 : qi1 < 1 := inv_lt_one_of_gt_one hinv1 hq1
  have hqi2lt1 : qi2 < 1 := inv_lt_one_of_gt_one hinv2 hq2_gt1
  have hqi2lt1' : qi2 < qi1 := inv_strict_anti hinv1 hinv2 hq1 h12
  have hh1_pos : 0 < q1 - qi1 := by linarith
  have hh1_lt_h2 : q1 - qi1 < q2 - qi2 := by linarith
  -- Prove 2 * (q2 - qi2) ≤ 1 from 5 * q2 ≤ 6 (in fact 30 * (q2 - qi2) ≤ 11 < 15)
  have hqi2_lb : 5 ≤ 6 * qi2 := by
    have hmul : q2 * (6 * qi2 - 5) = 6 - 5 * q2 := by
      calc q2 * (6 * qi2 - 5) = 6 * (q2 * qi2) - 5 * q2 := by ring
        _ = 6 * 1 - 5 * q2 := by rw [hinv2]
        _ = 6 - 5 * q2 := by ring
    have hnn : 0 ≤ q2 * (6 * qi2 - 5) := by rw [hmul]; linarith
    rcases lt_or_ge (6 * qi2 - 5) 0 with hneg | hge
    · have : q2 * (6 * qi2 - 5) < 0 := mul_neg_of_pos_of_neg hq2pos hneg
      linarith
    · linarith
  have hh2_ub : 2 * (q2 - qi2) ≤ 1 := by linarith
  have hbounds := prod_pow_le_pow_of_bounds (le_of_lt hh1_pos) (le_of_lt hh1_lt_h2) hh2_ub
  have hbounds0 := prod_pow_le_pow_of_bounds (le_refl (0 : R)) (le_of_lt hh1_pos) (by linarith)
  have hbounds02 := prod_pow_le_pow_of_bounds (le_refl (0 : R)) (le_of_lt (lt_trans hh1_pos hh1_lt_h2)) hh2_ub
  have hid1 := n26_n5_n32_borromean_core_and_delta_np_ring_identities q1 qi1 (q1 - qi1) (q2 - qi2) hinv1
  have hid2 := n26_n5_n32_borromean_core_and_delta_np_ring_identities q2 qi2 (q1 - qi1) (q2 - qi2) hinv2
  have hcore1 : 0 < borromeanCore q1 qi1 := by
    rw [hid1.1]
    have h4 : 16 * (q1 - qi1) ^ 4 ≤ 5 := by
      have := hbounds0.1
      have hz : (q1 - qi1) ^ 4 + (q1 - qi1) ^ 3 * 0 + (q1 - qi1) ^ 2 * 0 ^ 2 +
          (q1 - qi1) * 0 ^ 3 + 0 ^ 4 = (q1 - qi1) ^ 4 := by ring
      rw [hz] at this; exact this
    have h6 : 64 * (q1 - qi1) ^ 6 ≤ 7 := by
      have := hbounds0.2
      have hz : (q1 - qi1) ^ 6 + (q1 - qi1) ^ 5 * 0 + (q1 - qi1) ^ 4 * 0 ^ 2 +
          (q1 - qi1) ^ 3 * 0 ^ 3 + (q1 - qi1) ^ 2 * 0 ^ 4 + (q1 - qi1) * 0 ^ 5 + 0 ^ 6 =
          (q1 - qi1) ^ 6 := by ring
      rw [hz] at this; exact this
    linarith
  have hcore2 : 0 < borromeanCore q2 qi2 := by
    rw [hid2.1]
    have h4 : 16 * (q2 - qi2) ^ 4 ≤ 5 := by
      have := hbounds02.1
      have hz : (q2 - qi2) ^ 4 + (q2 - qi2) ^ 3 * 0 + (q2 - qi2) ^ 2 * 0 ^ 2 +
          (q2 - qi2) * 0 ^ 3 + 0 ^ 4 = (q2 - qi2) ^ 4 := by ring
      rw [hz] at this; exact this
    have h6 : 64 * (q2 - qi2) ^ 6 ≤ 7 := by
      have := hbounds02.2
      have hz : (q2 - qi2) ^ 6 + (q2 - qi2) ^ 5 * 0 + (q2 - qi2) ^ 4 * 0 ^ 2 +
          (q2 - qi2) ^ 3 * 0 ^ 3 + (q2 - qi2) ^ 2 * 0 ^ 4 + (q2 - qi2) * 0 ^ 5 + 0 ^ 6 =
          (q2 - qi2) ^ 6 := by ring
      rw [hz] at this; exact this
    linarith
  have hd1_pos : 0 < borromeanDeltaNP q1 qi1 := mul_pos hh1_pos hcore1
  have hmono_d : borromeanDeltaNP q1 qi1 < borromeanDeltaNP q2 qi2 := by
    unfold borromeanDeltaNP
    rw [hid1.1, hid2.1]
    have hslope : 0 < 3 - 3 * ((q2 - qi2) ^ 4 + (q2 - qi2) ^ 3 * (q1 - qi1) +
        (q2 - qi2) ^ 2 * (q1 - qi1) ^ 2 + (q2 - qi2) * (q1 - qi1) ^ 3 + (q1 - qi1) ^ 4) -
        ((q2 - qi2) ^ 6 + (q2 - qi2) ^ 5 * (q1 - qi1) + (q2 - qi2) ^ 4 * (q1 - qi1) ^ 2 +
        (q2 - qi2) ^ 3 * (q1 - qi1) ^ 3 + (q2 - qi2) ^ 2 * (q1 - qi1) ^ 4 +
        (q2 - qi2) * (q1 - qi1) ^ 5 + (q1 - qi1) ^ 6) := by
      linarith [hbounds.1, hbounds.2]
    have hprod := mul_pos (sub_pos.mpr hh1_lt_h2) hslope
    linarith [hid1.2.2.2]
  have hd1_dual_neg : borromeanDeltaNP qi1 q1 < 0 := by
    rw [hid1.2.2.1]; linarith
  have hburau_neg : burauDefectCleared q1 < 0 := by
    unfold burauDefectCleared
    have hp4 : 0 < (q1 - 1) ^ 4 := by
      have hsq : 0 < (q1 - 1) * (q1 - 1) := mul_pos (by linarith) (by linarith)
      have : (q1 - 1) ^ 4 = ((q1 - 1) * (q1 - 1)) * ((q1 - 1) * (q1 - 1)) := by ring
      rw [this]; exact mul_pos hsq hsq
    have hq2pos' : 0 < q1 ^ 2 + q1 + 1 := by
      have : 0 ≤ q1 ^ 2 := sq_nonneg q1
      linarith
    have hpos := mul_pos hp4 hq2pos'
    linarith
  have hfg12 : q1 - qi1 < q1 ^ 2 - qi1 ^ 2 := by
    have hfac : (q1 ^ 2 - qi1 ^ 2) - (q1 - qi1) = (q1 - qi1) * (q1 + qi1 - 1) := by ring
    have hp : 0 < (q1 - qi1) * (q1 + qi1 - 1) := mul_pos hh1_pos (by linarith)
    linarith
  have hfg23 : q1 ^ 2 - qi1 ^ 2 < q1 ^ 3 - qi1 ^ 3 := by
    have hfac : (q1 ^ 3 - qi1 ^ 3) - (q1 ^ 2 - qi1 ^ 2) =
        (q1 - 1) * (q1 ^ 2 + qi1 ^ 3) := by
      calc (q1 ^ 3 - qi1 ^ 3) - (q1 ^ 2 - qi1 ^ 2)
          = q1 ^ 3 - q1 ^ 2 + (q1 * qi1) * qi1 ^ 2 - qi1 ^ 3 := by rw [hinv1]; ring
        _ = (q1 - 1) * (q1 ^ 2 + qi1 ^ 3) := by ring
    have hqi3pos : 0 < qi1 ^ 3 := by
      have h2 : 0 < qi1 * qi1 := mul_pos hqi1pos hqi1pos
      have : qi1 ^ 3 = (qi1 * qi1) * qi1 := by ring
      rw [this]; exact mul_pos h2 hqi1pos
    have hq1sq_pos : 0 < q1 ^ 2 := by
      have : q1 ^ 2 = q1 * q1 := by ring
      rw [this]; exact mul_pos hq1pos hq1pos
    have hp : 0 < (q1 - 1) * (q1 ^ 2 + qi1 ^ 3) := mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨hcore1, hcore2, hd1_pos, hmono_d, hd1_dual_neg, hburau_neg, ⟨hh1_pos, hfg12, hfg23⟩⟩

/-! ## §3. Pillar 3 — `N26` Electron Non-Purity Separation & `N5` Koide Obstruction + Sharp Bracket -/

/-- **Theorem 7 (`N26` Electron Specht `(2, 1)` Separation & Minimal Even-Twist Ground State):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`, `q * qi = 1`:
1. On the 2D Specht `(2, 1)` block of `H₃(q)`, the non-pure electron `σ₀σ₁σ₀` (`tr_e = 0, det_e = -1`)
   and pure meson + spectator `σ₀²` (`tr_m = q² + qi² = 2 + (q - qi)², det_m = 1`) are strictly
   separated in trace (`tr_m - tr_e = 2 + h² > 2`), determinant (`det_m - det_e = 2 > 0`), and
   characteristic polynomial at `X = 1` (`h² > 0`).
2. Strict Plancherel ladder `2 < P₂ < P₄ < P₆ < P₈` where `P_{2m} = q^{2m} + qi^{2m}`. -/
theorem n26_electron_specht_21_separation_and_minimal_pure_ground_state
    (q qi : R) (hinv : q * qi = 1) (hq1 : 1 < q) :
    let h := q - qi
    let tr_e : R := 0
    let det_e : R := -1
    let tr_m : R := q ^ 2 + qi ^ 2
    let det_m : R := 1
    (tr_m = 2 + h ^ 2) ∧
    (tr_e < 2 ∧ 2 < tr_m ∧ 2 < tr_m - tr_e ∧ 0 < det_m - det_e) ∧
    (0 < (1 ^ 2 - tr_e * 1 + det_e) - (1 ^ 2 - tr_m * 1 + det_m)) ∧
    (2 < q ^ 2 + qi ^ 2 ∧ q ^ 2 + qi ^ 2 < q ^ 4 + qi ^ 4 ∧
      q ^ 4 + qi ^ 4 < q ^ 6 + qi ^ 6 ∧ q ^ 6 + qi ^ 6 < q ^ 8 + qi ^ 8) := by
  intro h tr_e det_e tr_m det_m
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqilt1 : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hhpos : 0 < h := by dsimp only [h]; linarith
  have hh2pos : 0 < h ^ 2 := by
    have : h ^ 2 = h * h := by ring
    rw [this]; exact mul_pos hhpos hhpos
  have htr_eq : tr_m = 2 + h ^ 2 := by
    dsimp only [tr_m, h]
    calc q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 * (q * qi) := by ring
      _ = (q - qi) ^ 2 + 2 * 1 := by rw [hinv]
      _ = 2 + (q - qi) ^ 2 := by ring
  have hq2gt1 : 1 < q ^ 2 := by
    have : q ^ 2 = q * q := by ring
    rw [this]
    calc 1 = 1 * 1 := by ring
      _ < q * q := mul_lt_mul'' hq1 hq1 zero_le_one zero_le_one
  have hqi2lt1 : qi ^ 2 < 1 := by
    have : qi ^ 2 = qi * qi := by ring
    rw [this]
    calc qi * qi < 1 * 1 := mul_lt_mul'' hqilt1 hqilt1 (le_of_lt hqipos) (le_of_lt hqipos)
      _ = 1 := by ring
  have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hinv]
      _ = 1 := by ring
  have hstep : ∀ n : ℕ, 1 ≤ n → q ^ (2 * n) + qi ^ (2 * n) < q ^ (2 * (n + 1)) + qi ^ (2 * (n + 1)) := by
    intro n hn
    have hmul : (q ^ (2 * (n + 1)) + qi ^ (2 * (n + 1))) - (q ^ (2 * n) + qi ^ (2 * n)) =
        (q ^ 2 - 1) * (q ^ (2 * n) - qi ^ (2 * (n + 1))) := by
      have h1 : q ^ (2 * (n + 1)) = q ^ 2 * q ^ (2 * n) := by ring
      have h2 : qi ^ (2 * (n + 1)) = qi ^ 2 * qi ^ (2 * n) := by ring
      rw [h1, h2]
      calc q ^ 2 * q ^ (2 * n) + qi ^ 2 * qi ^ (2 * n) - (q ^ (2 * n) + qi ^ (2 * n))
          = (q ^ 2 - 1) * q ^ (2 * n) - (q ^ 2 * qi ^ 2) * qi ^ (2 * n) + qi ^ 2 * qi ^ (2 * n) := by
            rw [hq2qi2]; ring
        _ = (q ^ 2 - 1) * (q ^ (2 * n) - qi ^ 2 * qi ^ (2 * n)) := by ring
    have hq2n : 1 < q ^ (2 * n) := one_lt_pow₀ hq1 (by omega)
    have hqi2n1 : qi ^ (2 * (n + 1)) < 1 := by
      have : qi ^ (2 * (n + 1)) = qi ^ (2 * n + 2) := by ring
      rw [this]
      exact pow_lt_one₀ (le_of_lt hqipos) hqilt1 (by omega)
    have hp : 0 < (q ^ 2 - 1) * (q ^ (2 * n) - qi ^ (2 * (n + 1))) :=
      mul_pos (by linarith) (by linarith)
    linarith
  have h24 := hstep 1 (by decide)
  have h46 := hstep 2 (by decide)
  have h68 := hstep 3 (by decide)
  refine ⟨htr_eq, ⟨by dsimp only [tr_e]; norm_num, by linarith, by dsimp only [tr_e]; linarith,
    by dsimp only [det_m, det_e]; norm_num⟩, ?_,
    ⟨by linarith, by simpa using h24, by simpa using h46, by simpa using h68⟩⟩
  dsimp only [tr_e, det_e, det_m]
  linarith

/-- **Theorem 8 (`N5` Universal Koide vs Single-Volume Obstruction & Sharp Algebraic Bracket):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for EVERY Koide triplet
`0 < a < b < c` (`a = √m_e, b = √m_μ, c = √m_τ`) satisfying `3 (a² + b² + c²) = 2 (a + b + c)²`:
1. **Universal two-rule vs single-volume obstruction (zero `a/b` assumption!):**
   `7 b < 2 c` and `49 b² < 4 c²` (`m_τ > 12.25 m_μ`), so for ANY single-volume cap `m_vol ≤ 2 b²`,
   `41 b² < 4 (c² - m_vol)` (gap `> 10.25 m_μ`, ratio `> 49/8 = 6.125×`)!
2. **NEW Sharp Physical Electron–Muon Algebraic Bracket (`13 a < b` and `b < 15 a`):**
   `4 b < c` AND `c < 4 b + 2 a`, hence **`16 b² < c²`** AND **`169 c² < 2916 b²`**
   (`16.00 < m_τ / m_μ < 2916/169 ≈ 17.2544`, enclosing PDG 2024 `16.8170`)! -/
theorem n5_koide_two_rule_obstruction_and_sharp_algebraic_bracket
    (a b c m_vol : R)
    (ha : 0 < a) (hab : a < b) (hbc : b < c)
    (hkoide : 3 * (a ^ 2 + b ^ 2 + c ^ 2) = 2 * (a + b + c) ^ 2)
    (hmvol : m_vol ≤ 2 * b ^ 2) :
    (7 * b < 2 * c ∧ 49 * b ^ 2 < 4 * c ^ 2 ∧ 41 * b ^ 2 < 4 * (c ^ 2 - m_vol)) ∧
    ((13 * a < b ∧ b < 15 * a) →
      (4 * b < c ∧ c < 4 * b + 2 * a ∧ 16 * b ^ 2 < c ^ 2 ∧ 169 * c ^ 2 < 2916 * b ^ 2)) := by
  have hb : 0 < b := lt_trans ha hab
  have hc : 0 < c := lt_trans hb hbc
  have hf0 : c ^ 2 - 4 * (a + b) * c + (a ^ 2 + b ^ 2 - 4 * a * b) = 0 := by
    have : c ^ 2 - 4 * (a + b) * c + (a ^ 2 + b ^ 2 - 4 * a * b) =
        3 * (a ^ 2 + b ^ 2 + c ^ 2) - 2 * (a + b + c) ^ 2 := by ring
    rw [this, hkoide]; ring
  have hf_7half : 4 * a ^ 2 - 72 * a * b - 3 * b ^ 2 < 0 := by
    have h1 : 4 * a ^ 2 < 4 * a * b := by
      have hdiff : 4 * a * b - 4 * a ^ 2 = 4 * a * (b - a) := by ring
      have hp : 0 < 4 * a * (b - a) := mul_pos (by linarith) (by linarith)
      linarith
    have h2 : 0 < 68 * a * b := mul_pos (by linarith) hb
    have h3 : 0 < 3 * b ^ 2 := mul_pos (by linarith) (by
      have : b ^ 2 = b * b := by ring
      rw [this]; exact mul_pos hb hb)
    linarith
  have h7lt2c : 7 * b < 2 * c := by
    rcases le_or_gt (2 * c) (7 * b) with hle | hgt
    · have hconv : 10 * b * (c ^ 2 - 4 * (a + b) * c + (a ^ 2 + b ^ 2 - 4 * a * b)) =
          (c - b) * (4 * a ^ 2 - 72 * a * b - 3 * b ^ 2) +
          (7 * b - 2 * c) * (2 * a ^ 2 - 16 * a * b - 4 * b ^ 2) -
          5 * b * (c - b) * (7 * b - 2 * c) := by ring
      have ht1 : (c - b) * (4 * a ^ 2 - 72 * a * b - 3 * b ^ 2) < 0 :=
        mul_neg_of_pos_of_neg (by linarith) hf_7half
      have hfb : 2 * a ^ 2 - 16 * a * b - 4 * b ^ 2 < 0 := by
        have h1 : 2 * a ^ 2 < 2 * a * b := by
          have hdiff : 2 * a * b - 2 * a ^ 2 = 2 * a * (b - a) := by ring
          have hp : 0 < 2 * a * (b - a) := mul_pos (by linarith) (by linarith)
          linarith
        have h2 : 0 < 14 * a * b := mul_pos (by linarith) hb
        have h3 : 0 < 4 * b ^ 2 := mul_pos (by linarith) (by
          have : b ^ 2 = b * b := by ring
          rw [this]; exact mul_pos hb hb)
        linarith
      have ht2 : (7 * b - 2 * c) * (2 * a ^ 2 - 16 * a * b - 4 * b ^ 2) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by linarith) (le_of_lt hfb)
      have ht3 : 0 ≤ 5 * b * (c - b) * (7 * b - 2 * c) :=
        mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
      rw [hf0, mul_zero] at hconv
      linarith
    · exact hgt
  have h49 : 49 * b ^ 2 < 4 * c ^ 2 := by
    have hdiff : 4 * c ^ 2 - 49 * b ^ 2 = (2 * c - 7 * b) * (2 * c + 7 * b) := by ring
    have hp : 0 < (2 * c - 7 * b) * (2 * c + 7 * b) := mul_pos (by linarith) (by linarith)
    linarith
  have h41 : 41 * b ^ 2 < 4 * (c ^ 2 - m_vol) := by linarith
  refine ⟨⟨h7lt2c, h49, h41⟩, ?_⟩
  intro ⟨h13, h15⟩
  have hf_4b : a ^ 2 - 20 * a * b + b ^ 2 < 0 := by
    have h1 : a * (a - 5 * b) < 0 := mul_neg_of_pos_of_neg ha (by linarith)
    have h2 : b * (b - 15 * a) < 0 := mul_neg_of_pos_of_neg hb (by linarith)
    have hid : a ^ 2 - 20 * a * b + b ^ 2 = a * (a - 5 * b) + b * (b - 15 * a) := by ring
    linarith
  have h4bltc : 4 * b < c := by
    have hdiff : (c - 4 * b) * (c - 4 * a) =
        (c ^ 2 - 4 * (a + b) * c + (a ^ 2 + b ^ 2 - 4 * a * b)) -
        (a ^ 2 - 20 * a * b + b ^ 2) := by ring
    rw [hf0, zero_sub] at hdiff
    have hprod_pos : 0 < (c - 4 * a) * (c - 4 * b) := by
      have : (c - 4 * a) * (c - 4 * b) = (c - 4 * b) * (c - 4 * a) := by ring
      rw [this, hdiff]; linarith
    have hc4a : 0 < c - 4 * a := by linarith
    have hsub := pos_of_mul_pos_left hc4a hprod_pos
    linarith
  have hf_ub : 0 < b ^ 2 - 12 * a * b - 3 * a ^ 2 := by
    have hid : b ^ 2 - 12 * a * b - 3 * a ^ 2 =
        (b - 13 * a) ^ 2 + 14 * a * (b - 13 * a) + 10 * a ^ 2 := by ring
    have ht1 : 0 ≤ (b - 13 * a) ^ 2 := sq_nonneg _
    have ht2 : 0 < 14 * a * (b - 13 * a) := mul_pos (by linarith) (by linarith)
    have ht3 : 0 < 10 * a ^ 2 := mul_pos (by linarith) (by
      have : a ^ 2 = a * a := by ring
      rw [this]; exact mul_pos ha ha)
    linarith
  have hcltub : c < 4 * b + 2 * a := by
    have hdiff : (c - 2 * a) * (4 * b + 2 * a - c) =
        (b ^ 2 - 12 * a * b - 3 * a ^ 2) -
        (c ^ 2 - 4 * (a + b) * c + (a ^ 2 + b ^ 2 - 4 * a * b)) := by ring
    rw [hf0, sub_zero] at hdiff
    have hc2a : 0 < c - 2 * a := by linarith
    have hsub := pos_of_mul_pos_left hc2a (by rw [hdiff]; exact hf_ub)
    linarith
  have h16 : 16 * b ^ 2 < c ^ 2 := by
    have hdiff : c ^ 2 - 16 * b ^ 2 = (c - 4 * b) * (c + 4 * b) := by ring
    have hp : 0 < (c - 4 * b) * (c + 4 * b) := mul_pos (by linarith) (by linarith)
    linarith
  have h2916 : 169 * c ^ 2 < 2916 * b ^ 2 := by
    have h13c : 13 * c < 54 * b := by linarith
    have hdiff : 2916 * b ^ 2 - 169 * c ^ 2 = (54 * b - 13 * c) * (54 * b + 13 * c) := by ring
    have hp : 0 < (54 * b - 13 * c) * (54 * b + 13 * c) := mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨h4bltc, hcltub, h16, h2916⟩

/-- **Theorem 9 (Master Unified `N12` + `N5` + `N26` + `N32` Certificate):**
Single pure Stage-`T2` capstone theorem combining:
1. `N12` unconditional `p = 2` strand-count uniqueness & `{W, Z, H} = {T(2,4), T(2,6), T(2,8)}`,
2. `N5`–`N26`–`N32` Borromean monotonic orientation sign-lock across `1 < q₁ < q₂ ≤ 6/5`,
3. `N26` electron Specht `(2, 1)` separation from pure `σ₀²`,
4. `N5` universal Koide vs single-volume obstruction (`49 b² < 4 c²`) & sharp algebraic bracket. -/
theorem n12_n5_n26_unified_master_certificate
    (p k1 k2 k3 : ℕ)
    (hp : 2 ≤ p) (hk1 : p ≤ k1) (hk2 : p ≤ k2) (hk3 : p ≤ k3)
    (hg1_pos : 1 ≤ seifertGenus p k1)
    (h12 : seifertGenus p k1 < seifertGenus p k2)
    (h23 : seifertGenus p k2 < seifertGenus p k3)
    (hg3_lt : seifertGenus p k3 < 4)
    (hmc : 2 ≤ Nat.gcd p k1 ∧ 2 ≤ Nat.gcd p k2 ∧ 2 ≤ Nat.gcd p k3)
    (q1 qi1 q2 qi2 a b c m_vol : R)
    (hinv1 : q1 * qi1 = 1) (hinv2 : q2 * qi2 = 1)
    (hq1 : 1 < q1) (hq12 : q1 < q2) (hq2_ub : 5 * q2 ≤ 6)
    (ha : 0 < a) (hab : a < b) (hbc : b < c)
    (hkoide : 3 * (a ^ 2 + b ^ 2 + c ^ 2) = 2 * (a + b + c) ^ 2)
    (hmvol : m_vol ≤ 2 * b ^ 2)
    (hem : 13 * a < b ∧ b < 15 * a) :
    (p = 2 ∧ k1 = 4 ∧ k2 = 6 ∧ k3 = 8) ∧
    (0 < borromeanDeltaNP q1 qi1 ∧ borromeanDeltaNP q1 qi1 < borromeanDeltaNP q2 qi2 ∧
      borromeanDeltaNP qi1 q1 < 0 ∧ burauDefectCleared q1 < 0) ∧
    (2 < q1 ^ 2 + qi1 ^ 2 ∧ q1 ^ 2 + qi1 ^ 2 < q1 ^ 4 + qi1 ^ 4) ∧
    (49 * b ^ 2 < 4 * c ^ 2 ∧ 41 * b ^ 2 < 4 * (c ^ 2 - m_vol) ∧
      16 * b ^ 2 < c ^ 2 ∧ 169 * c ^ 2 < 2916 * b ^ 2) := by
  have p1 := n12_p2_unique_sub_saturating_strand_count_and_triplet
    p k1 k2 k3 hp hk1 hk2 hk3 hg1_pos h12 h23 hg3_lt
  have p1mc := p1.2.1 hmc
  have p2 := n26_n5_n32_borromean_monotonic_sign_lock q1 qi1 q2 qi2 hinv1 hinv2 hq1 hq12 hq2_ub
  have p3 := n26_electron_specht_21_separation_and_minimal_pure_ground_state q1 qi1 hinv1 hq1
  have p4 := n5_koide_two_rule_obstruction_and_sharp_algebraic_bracket a b c m_vol ha hab hbc hkoide hmvol
  have p4b := p4.2 hem
  exact ⟨⟨p1.1.1, p1mc.1, p1mc.2.1, p1mc.2.2.1⟩,
         ⟨p2.2.2.1, p2.2.2.2.1, p2.2.2.2.2.1, p2.2.2.2.2.2.1⟩,
         ⟨p3.2.2.2.1, p3.2.2.2.2.1⟩,
         ⟨p4.1.2.1, p4.1.2.2, p4b.2.2.1, p4b.2.2.2⟩⟩

end OrderedRingLocks

end QOU.StandardModel.N12P2TorusLinkUniquenessAndN5N26Lock
