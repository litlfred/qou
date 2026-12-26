/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.BandCoordinates

set_option autoImplicit false

/-!
# Cones and twisted bands of a closed braid: the triangles meet only in common faces

`meets`: any two triangles of the cones and the bands of `Crossings n m` meet only in the realization of their common vertices.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Seifert

open Set
open GeomBraid (lvl one_le_lvl lvl_injective)

variable {n m : ℕ} {D : Crossings n m}

namespace Crossings

/-- A weight on a band whose vertices lie on a cone triangle. -/
lemma isBary_cone {s : Fin m} {i : Fin 6} {t : V n m → ℝ} (ht : IsBaryOn (Finset.univ.image (D.bandTri s i)) t) {l : Fin n}
    {k : Fin (2 * m + 5)} (h : ∀ j, t (D.loc s j) ≠ 0 → D.loc s j ∈ Finset.univ.image (coneTri l k)) :
    IsBaryOn (Finset.univ.image (coneTri l k)) t := by
  refine ⟨ht.1, ht.2.1, fun v hv => ?_⟩
  by_contra hne
  have : v ∈ Finset.univ.image (D.bandTri s i) := by by_contra h'; exact hne (ht.2.2 v h')
  obtain ⟨r, -, rfl⟩ := Finset.mem_image.1 this
  exact hv (h _ hne)

lemma mem_cone_left (l : Fin n) (k : Fin (2 * m + 5)) : (rim l k : V n m) ∈ Finset.univ.image (coneTri l k) :=
  Finset.mem_image.2 ⟨1, Finset.mem_univ _, rfl⟩

lemma mem_cone_right {l : Fin n} {k k' : Fin (2 * m + 5)} (h : k + 1 = k') :
    (rim l k' : V n m) ∈ Finset.univ.image (coneTri l k) := by
  subst h; exact Finset.mem_image.2 ⟨2, Finset.mem_univ _, rfl⟩

/-- A weight on a band that lies on one of the two rims is a weight on a cone. -/
lemma exists_cone {s : Fin m} {i : Fin 6} {t : V n m → ℝ} (ht : IsBaryOn (Finset.univ.image (D.bandTri s i)) t)
    (h : (∀ j, 3 ≤ j → t (D.loc s j) = 0) ∨ (∀ j, j ≤ 2 ∨ 6 ≤ j → t (D.loc s j) = 0)) :
    ∃ l k, IsBaryOn (Finset.univ.image (coneTri l k)) t := by
  obtain ⟨c, -, h1, hz, hc, -⟩ := exists_coef ht
  have col := col_succ s
  rw [Fin.sum_univ_eight] at h1
  have fin : ∀ (l : Fin n) (k : Fin (2 * m + 5)), (∀ j, c j = 0 ∨ D.loc s j ∈ Finset.univ.image (coneTri l k)) →
      ∃ l k, IsBaryOn (Finset.univ.image (coneTri l k)) t := fun l k hk =>
    ⟨l, k, isBary_cone ht fun j hj => (hk j).resolve_left (by rw [hc]; exact hj)⟩
  rcases h with h | h
  · have y := fun j hj => (hc j).trans (h j hj)
    have y3 := y 3 (by decide); have y4 := y 4 (by decide); have y5 := y 5 (by decide); have y6 := y 6 (by decide)
    have y7 := y 7 (by decide)
    rcases coef_zero hz with ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ |
        ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩
    · refine fin (D.lo s) (Crossings.col s 0) fun j => ?_
      fin_cases j
      exacts [Or.inr (mem_cone_left _ _), Or.inr (mem_cone_right col.1), Or.inl z1, Or.inl y3, Or.inl y4, Or.inl y5, Or.inl y6,
        Or.inl y7]
    · refine fin (D.lo s) (Crossings.col s 0) fun j => ?_
      fin_cases j
      exacts [Or.inl z1, Or.inr (mem_cone_right col.1), Or.inl z2, Or.inl y3, Or.inl y4, Or.inl y5, Or.inl y6, Or.inl y7]
    · refine fin (D.lo s) (Crossings.col s 1) fun j => ?_
      fin_cases j
      exacts [Or.inl z1, Or.inr (mem_cone_left _ _), Or.inr (mem_cone_right col.2), Or.inl y3, Or.inl y4, Or.inl y5, Or.inl y6,
        Or.inl y7]
    all_goals exfalso; linarith
  · have y := fun j hj => (hc j).trans (h j hj)
    have y0 := y 0 (by decide); have y1 := y 1 (by decide); have y2 := y 2 (by decide); have y6 := y 6 (by decide)
    have y7 := y 7 (by decide)
    rcases coef_zero hz with ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ |
        ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩
    iterate 3 exfalso; linarith
    · refine fin (D.hi s) (Crossings.col s 1) fun j => ?_
      fin_cases j
      exacts [Or.inl y0, Or.inl y1, Or.inl y2, Or.inl z4, Or.inr (mem_cone_left _ _), Or.inr (mem_cone_right col.2), Or.inl y6,
        Or.inl y7]
    · refine fin (D.hi s) (Crossings.col s 1) fun j => ?_
      fin_cases j
      exacts [Or.inl y0, Or.inl y1, Or.inl y2, Or.inl z4, Or.inr (mem_cone_left _ _), Or.inl z5, Or.inl y6, Or.inl y7]
    · refine fin (D.hi s) (Crossings.col s 0) fun j => ?_
      fin_cases j
      exacts [Or.inl y0, Or.inl y1, Or.inl y2, Or.inr (mem_cone_left _ _), Or.inr (mem_cone_right col.1), Or.inl z4, Or.inl y6,
        Or.inl y7]

/-- A point of a cone at the place of a band has height zero: `L` is the level, `G` the lower level of the band, `S` its place, `h` a bound
for the height, `(x, y)` the place in the band, `(R0, R1)` the direction of the ray. -/
private lemma alpha_eq_zero {M α L G S h x y R0 R1 : ℝ} (hm : 0 ≤ M) (h0 : 0 ≤ α) (h1 : α ≤ 1) (hl : 1 ≤ L) (hg : 0 ≤ G)
    (hs0 : 0 ≤ S) (hs : S + 1 ≤ M) (hy : 0 ≤ y) (hy' : y ≤ 1 - h) (hx : 0 ≤ x) (hx' : x ≤ 1)
    (hZ : α * ((M + 3) * L) ≤ 2 * h) (hL : L ≤ G + 1 ∨ G + 2 ≤ L) (eX : S + x = α * (M / 2) + (1 - α) * R0)
    (eY : (1 - α) * R1 = -(G + 1 + y)) (g3 : |R1| = L ∨ |R0 - M / 2| = L + M / 2) (hhy : h ≤ y := by linarith) : α = 0 := by
  have p : (0 : ℝ) ≤ 1 - α := by linarith
  have h5 : 0 ≤ α * L := mul_nonneg h0 (by linarith)
  have hML : 0 ≤ M * (α * L) := mul_nonneg hm h5
  have e0 : α * ((M + 3) * L) = M * (α * L) + 3 * (α * L) := by ring
  rcases g3 with g | g
  · have e1 : (1 - α) * L = G + 1 + y := by
      rw [← g, ← abs_of_nonneg p, ← abs_mul, eY, abs_neg, abs_of_nonneg (by linarith)]
    have e2 : (1 - α) * L = L - α * L := by ring
    have h6 : α * L = 0 := by rcases hL with hL | hL <;> linarith
    exact (mul_eq_zero.1 h6).resolve_right (by linarith)
  · exfalso
    have e1 : (1 - α) * (L + M / 2) ≤ M / 2 := by
      rw [← g, ← abs_of_nonneg p, ← abs_mul,
        show (1 - α) * (R0 - M / 2) = S + x - M / 2 by rw [eX]; ring, abs_le]
      constructor <;> linarith
    have h3 : L ≤ α * (L + M / 2) := by linarith
    have h4 : α * ((M + 3) * L) ≤ 2 := by linarith
    have h5 : (M + 3) * L * L ≤ 2 * (L + M / 2) := by
      calc (M + 3) * L * L ≤ (M + 3) * L * (α * (L + M / 2)) := mul_le_mul_of_nonneg_left h3 (by positivity)
        _ = α * ((M + 3) * L) * (L + M / 2) := by ring
        _ ≤ 2 * (L + M / 2) := mul_le_mul_of_nonneg_right h4 (by positivity)
    have h7 : 0 ≤ M * (L * L - 1) := mul_nonneg hm (by nlinarith)
    nlinarith

/-- A point of a band that does not use the middle vertices lies on a rim. -/
lemma rim_of_mid {s : Fin m} {i : Fin 6} {t : V n m → ℝ} {c : Fin 8 → ℝ} (hz : ∀ j, (∀ k, bt i k ≠ j) → c j = 0) (hc : ∀ j, c j = t (D.loc s j))
    (h6 : c 6 = 0) (h7 : c 7 = 0) : (∀ j, 3 ≤ j → t (D.loc s j) = 0) ∨ (∀ j, j ≤ 2 ∨ 6 ≤ j → t (D.loc s j) = 0) := by
  rcases coef_zero hz with ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ |
      ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩
  iterate 3
    left; intro j hj; rw [← hc]
    fin_cases j <;> first | (exfalso; revert hj; decide) | assumption
  all_goals
    right; intro j hj; rw [← hc]
    fin_cases j <;> first | (exfalso; revert hj; decide) | assumption

set_option maxHeartbeats 800000 in
/-- **A band meets a cone only on the rim.** -/
lemma band_cone {s : Fin m} {i : Fin 6} {l : Fin n} {k : Fin (2 * m + 5)} {t t' : V n m → ℝ}
    (ht : IsBaryOn (Finset.univ.image (D.bandTri s i)) t) (ht' : IsBaryOn (Finset.univ.image (coneTri l k)) t')
    (h : realize D.pos t = realize D.pos t') : t = t' := by
  obtain ⟨c, c0, c1, hz, hc, e⟩ := exists_coef ht
  obtain ⟨k', u, α, hu, h0, h1, rfl⟩ := exists_cw ht'
  suffices H : (∀ j, 3 ≤ j → t (D.loc s j) = 0) ∨ (∀ j, j ≤ 2 ∨ 6 ≤ j → t (D.loc s j) = 0) by
    obtain ⟨l', k'', hh⟩ := exists_cone ht H
    exact cone_injective _ hh ht' h
  rw [e, pos, realize_cw] at h
  obtain ⟨gz, g1, g2, g3⟩ := gauge (m := m) l k'.isLt hu
  have hx := congrFun h 0
  have hy := congrFun h 1
  have hzz := congrFun h 2
  simp only [apex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val, gz, mul_zero, zero_add, add_zero, sumX, sumY, sumZ, sumW] at hx hy hzz
  generalize (flat n m).pt l k'.val u 0 = R0 at *
  generalize (flat n m).pt l k'.val u 1 = R1 at *
  rw [Fin.sum_univ_eight] at c1
  have a0 := c0 0; have a1 := c0 1; have a2 := c0 2; have a3 := c0 3; have a4 := c0 4; have a5 := c0 5; have a6 := c0 6
  have a7 := c0 7
  have hl := one_le_lvl l
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg _
  have hs : (s.val : ℝ) + 1 ≤ m := by exact_mod_cast s.isLt
  have hs0 : (0 : ℝ) ≤ s.val := Nat.cast_nonneg _
  have hg0 : (0 : ℝ) ≤ D.g s := Nat.cast_nonneg _
  -- a band above the plane of the rims
  rcases D.hz s with ⟨z0, hhg⟩ | hz1
  swap
  · have hn : 0 ≤ α * ((m + 3) * lvl l) := by positivity
    have hZ1 : -(c 6 + c 7) ≤ D.sg s * (c 6 - c 7) := by rcases D.hsg s with h | h <;> rw [h] <;> linarith
    have h2 : 0 ≤ (D.z s - 1) * (c 6 + c 7) := mul_nonneg (by linarith) (by linarith)
    have h3 : (D.z s - 1) * (c 6 + c 7) ≤ 0 := by nlinarith
    have h4 : c 6 + c 7 = 0 := (mul_eq_zero.1 (le_antisymm h3 h2)).resolve_left (by linarith)
    exact rim_of_mid hz hc (by linarith) (by linarith)
  have hd : (D.h s : ℝ) - D.g s = 1 := by rw [hhg]; push_cast; ring
  rw [hd, one_mul] at hy
  rw [z0, zero_mul, zero_add] at hzz
  -- the height of a point of the band
  have hZ : α * ((m + 3) * lvl l) = |c 6 - c 7| := by
    have hn : 0 ≤ α * ((m + 3) * lvl l) := by positivity
    have e1 : |D.sg s * (c 6 - c 7)| = α * ((m + 3) * lvl l) := by
      rw [hzz, show α * -((↑m + 3) * lvl l) = -(α * ((m + 3) * lvl l)) by ring, abs_neg, abs_of_nonneg hn]
    rw [← e1, abs_mul]
    rcases D.hsg s with h | h <;> rw [h] <;> simp
  have hZ1 : |c 6 - c 7| ≤ c 6 + c 7 := by rw [abs_le]; constructor <;> linarith
  have hα : α = 0 := by
    have hb : 0 ≤ c 3 + c 4 + c 5 + (c 6 + c 7) / 2 := by linarith
    have hb' : c 3 + c 4 + c 5 + (c 6 + c 7) / 2 ≤ 1 - (c 6 + c 7) / 2 := by linarith
    have hX0 : 0 ≤ (c 1 + c 4 + c 6 + c 7) / 2 + c 2 + c 5 := by linarith
    have hX1 : (c 1 + c 4 + c 6 + c 7) / 2 + c 2 + c 5 ≤ 1 := by linarith
    refine alpha_eq_zero hm h0 h1 hl hg0 hs0 hs hb hb' hX0 hX1 (by rw [hZ]; linarith) ?_ hx
      (by rw [← hy]; ring) g3
    rcases le_or_gt l.val (D.g s) with hle | hgt
    · left
      have : (l.val : ℝ) ≤ D.g s := by exact_mod_cast hle
      unfold lvl; linarith
    · right
      have : (D.g s : ℝ) + 1 ≤ l.val := by exact_mod_cast hgt
      unfold lvl; linarith
  subst hα
  have hR1 : R1 = -((D.g s : ℝ) + 1) - (c 3 + c 4 + c 5 + (c 6 + c 7) / 2) := by linarith
  have hR0 : R0 = (s.val : ℝ) + ((c 1 + c 4 + c 6 + c 7) / 2 + c 2 + c 5) := by linarith
  have g : |R1| = lvl l := by
    refine g3.resolve_right fun g => ?_
    have : |R0 - m / 2| ≤ m / 2 := by rw [abs_le]; constructor <;> linarith
    linarith
  rw [hR1, abs_of_neg (by linarith)] at g
  have h67 : c 6 = c 7 := by
    have : |c 6 - c 7| = 0 := by rw [← hZ, zero_mul]
    linarith [abs_eq_zero.1 this]
  have g' : (l.val : ℝ) = D.g s + (c 3 + c 4 + c 5 + (c 6 + c 7) / 2) := by unfold lvl at g; linarith
  rcases Nat.lt_trichotomy l.val (D.g s) with hlt | heq | hgt
  · exfalso
    have : (l.val : ℝ) + 1 ≤ D.g s := by exact_mod_cast hlt
    linarith
  · left
    rw [heq] at g'
    have y3 : c 3 = 0 := by linarith only [g', a3, a4, a5, a6, a7]
    have y4 : c 4 = 0 := by linarith only [g', a3, a4, a5, a6, a7]
    have y5 : c 5 = 0 := by linarith only [g', a3, a4, a5, a6, a7]
    have y6 : c 6 = 0 := by linarith only [g', a3, a4, a5, a6, a7]
    have y7 : c 7 = 0 := by linarith only [g', a3, a4, a5, a6, a7]
    intro j hj
    rw [← hc]
    fin_cases j <;> first | (exfalso; revert hj; decide) | assumption
  · right
    have g1 : (D.g s : ℝ) + 1 ≤ l.val := by exact_mod_cast hgt
    have y0 : c 0 = 0 := by linarith only [g', g1, c1, a0, a1, a2, a6, a7]
    have y1 : c 1 = 0 := by linarith only [g', g1, c1, a0, a1, a2, a6, a7]
    have y2 : c 2 = 0 := by linarith only [g', g1, c1, a0, a1, a2, a6, a7]
    have y6 : c 6 = 0 := by linarith only [g', g1, c1, a0, a1, a2, a6, a7]
    have y7 : c 7 = 0 := by linarith only [g', g1, c1, a0, a1, a2, a6, a7]
    intro j hj
    rw [← hc]
    fin_cases j <;> first | (exfalso; revert hj; decide) | assumption

/-- A point of a band at the first or the last place lies on a rim. -/
lemma exists_cone_of_X {s : Fin m} {i : Fin 6} {t : V n m → ℝ} (ht : IsBaryOn (Finset.univ.image (D.bandTri s i)) t)
    {c : Fin 8 → ℝ} (c0 : ∀ j, 0 ≤ c j) (c1 : ∑ j, c j = 1) (hz : ∀ j, (∀ k, bt i k ≠ j) → c j = 0) (hc : ∀ j, c j = t (D.loc s j))
    (hx : 1 ≤ (c 1 + c 4 + c 6 + c 7) / 2 + c 2 + c 5 ∨ (c 1 + c 4 + c 6 + c 7) / 2 + c 2 + c 5 ≤ 0) :
    ∃ l k, IsBaryOn (Finset.univ.image (coneTri l k)) t := by
  apply exists_cone ht
  rw [Fin.sum_univ_eight] at c1
  have a0 := c0 0; have a1 := c0 1; have a2 := c0 2; have a3 := c0 3; have a4 := c0 4; have a5 := c0 5; have a6 := c0 6
  have a7 := c0 7
  have h6 : c 6 = 0 := by rcases hx with hx | hx <;> linarith
  have h7 : c 7 = 0 := by rcases hx with hx | hx <;> linarith
  exact rim_of_mid hz hc h6 h7

/-- **Two bands meet only on the rims.** -/
lemma band_band {s s' : Fin m} (hss : s < s') {i i' : Fin 6} {t t' : V n m → ℝ}
    (ht : IsBaryOn (Finset.univ.image (D.bandTri s i)) t) (ht' : IsBaryOn (Finset.univ.image (D.bandTri s' i')) t')
    (h : realize D.pos t = realize D.pos t') : t = t' := by
  obtain ⟨c, c0, c1, hz, hc, e⟩ := exists_coef ht
  obtain ⟨c', c0', c1', hz', hc', e'⟩ := exists_coef ht'
  have hx := congrFun (e.symm.trans (h.trans e')) 0
  simp only [Matrix.cons_val_zero, sumX] at hx
  have hs : (s.val : ℝ) + 1 ≤ s'.val := by exact_mod_cast hss
  have u : (c 1 + c 4 + c 6 + c 7) / 2 + c 2 + c 5 ≤ 1 := by
    rw [Fin.sum_univ_eight] at c1
    linarith [c0 0, c0 1, c0 2, c0 3, c0 4, c0 5, c0 6, c0 7]
  have u' : 0 ≤ (c' 1 + c' 4 + c' 6 + c' 7) / 2 + c' 2 + c' 5 := by linarith [c0' 1, c0' 2, c0' 4, c0' 5, c0' 6, c0' 7]
  obtain ⟨l, k, h1⟩ := exists_cone_of_X ht c0 c1 hz hc (Or.inl (by linarith))
  obtain ⟨l', k', h2⟩ := exists_cone_of_X ht' c0' c1' hz' hc' (Or.inr (by linarith))
  exact cone_injective _ h1 h2 h

/-- The band of a crossing is embedded. -/
lemma band_self {s : Fin m} {i i' : Fin 6} {t t' : V n m → ℝ}
    (ht : IsBaryOn (Finset.univ.image (D.bandTri s i)) t) (ht' : IsBaryOn (Finset.univ.image (D.bandTri s i')) t')
    (h : realize D.pos t = realize D.pos t') : t = t' := by
  obtain ⟨c, c0, c1, hz, hc, e⟩ := exists_coef ht
  obtain ⟨c', c0', c1', hz', hc', e'⟩ := exists_coef ht'
  have h' := e.symm.trans (h.trans e')
  have hx := congrFun h' 0
  have hy := congrFun h' 1
  have hzz := congrFun h' 2
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at hx hy hzz
  have hs0 : D.sg s ≠ 0 := by rcases D.hsg s with h | h <;> rw [h] <;> norm_num
  have hd : (D.h s : ℝ) - D.g s ≠ 0 := by have : (D.g s : ℝ) < D.h s := by exact_mod_cast D.hgh s
                                          linarith
  have hY := mul_left_cancel₀ hd (sub_right_injective hy)
  rw [sumW_eq c0 c1 hz, sumW_eq c0' c1' hz', hY] at hzz
  have hcc := coef_unique c0 c0' c1 c1' hz hz' (add_left_cancel hx) hY (mul_left_cancel₀ hs0 (add_left_cancel hzz))
  funext v
  by_cases hv : ∃ j, D.loc s j = v
  · obtain ⟨j, rfl⟩ := hv
    rw [← hc, ← hc', hcc]
  · have : ∀ i, v ∉ Finset.univ.image (D.bandTri s i) := fun i h => by
      obtain ⟨k, -, h⟩ := Finset.mem_image.1 h; exact hv ⟨_, h⟩
    rw [ht.2.2 v (this i), ht'.2.2 v (this i')]

variable (D) in
/-- The triangles of the surface: of the cones, and of the bands. -/
def tri : (Fin n × Fin (2 * m + 5)) ⊕ (Fin m × Fin 6) → Fin 3 → V n m
  | Sum.inl x => coneTri x.1 x.2
  | Sum.inr x => D.bandTri x.1 x.2

/-- **Two triangles meet only in their common face.** -/
theorem meets (x y : (Fin n × Fin (2 * m + 5)) ⊕ (Fin m × Fin 6)) :
    MeetsProperly D.pos (Finset.univ.image (D.tri x)) (Finset.univ.image (D.tri y)) := by
  intro t t' ht ht' h
  rcases x with ⟨l, k⟩ | ⟨s, i⟩ <;> rcases y with ⟨l', k'⟩ | ⟨s', i'⟩
  · exact cone_injective _ ht ht' h
  · exact (band_cone ht' ht h.symm).symm
  · exact band_cone ht ht' h
  · rcases lt_trichotomy s s' with hs | rfl | hs
    · exact band_band hs ht ht' h
    · exact band_self ht ht' h
    · exact (band_band hs ht' ht h.symm).symm

end Crossings

end QOU.MathlibExt.PL.Seifert
