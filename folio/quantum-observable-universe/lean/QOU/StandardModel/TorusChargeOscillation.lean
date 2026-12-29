import MathlibExt.LocalWeightRatio
import QOU.StandardModel.TorusChargeOrthogonal

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# How much one link changes the plaquette charge (S6, `qou-f2xg`)

`uses k p` counts the sides of the plaquette `p` that are the link `k`. Every plaquette has four
sides (`sum_uses_link`) and every link is a side of six plaquettes (`sum_uses_plaquette`), counted
with multiplicity, for every `L ≥ 1`.

A term of the charge is at most `3` in absolute value (`abs_termAt_le`), since
`‖skew P‖² ≤ 12` for a unitary `P`. One link enters at most six terms, so it changes the charge by
at most `36` (`abs_charge_sub_le`).
-/

namespace QOU.StandardModel.TorusPlaquetteCharge

open Finset UnitaryDesign LocalWeightRatio

variable {L : ℕ}

/-- The first direction of a plaquette. -/
def dir1 (n : Fin 3) (b : Bool) : Fin 4 := if b then 0 else ![2, 1, 1] n
/-- The second direction of a plaquette. -/
def dir2 (n : Fin 3) (b : Bool) : Fin 4 := if b then n.succ else ![3, 3, 2] n

/-- The direction of a side. -/
def sideDir (n : Fin 3) (b : Bool) : Fin 4 → Fin 4 := ![dir1 n b, dir2 n b, dir1 n b, dir2 n b]

/-- The displacement of a side from the site of the plaquette. -/
def sideStep (L : ℕ) (n : Fin 3) (b : Bool) : Fin 4 → Site L :=
  ![0, e L (dir1 n b), e L (dir2 n b), 0]

/-- The sides of a plaquette. -/
def side (p : Site L × Fin 3 × Bool) (s : Fin 4) : Link L :=
  (p.1 + sideStep L p.2.1 p.2.2 s, sideDir p.2.1 p.2.2 s)

/-- How often the link `k` is a side of the plaquette `p`. -/
def uses (k : Link L) (p : Site L × Fin 3 × Bool) : ℕ := ∑ s, if side p s = k then 1 else 0

theorem sum_uses_link [NeZero L] (p : Site L × Fin 3 × Bool) : ∑ k, uses k p = 4 := by
  simp only [uses]
  rw [sum_comm]
  simp only [sum_ite_eq, mem_univ, if_true, sum_const, card_univ, Fintype.card_fin, smul_eq_mul]

theorem dir_count : ∀ i : Fin 4, ∑ q : Fin 3 × Bool, ∑ s, (if sideDir q.1 q.2 s = i then 1 else 0) = 6 := by
  decide

theorem sum_uses_plaquette [NeZero L] (k : Link L) : ∑ p, uses k p = 6 := by
  obtain ⟨z, i⟩ := k
  rw [← dir_count i, Fintype.sum_prod_type_right]
  refine sum_congr rfl fun q _ => ?_
  simp only [uses]
  rw [sum_comm]
  refine sum_congr rfl fun s _ => ?_
  have h : ∀ y : Site L, side (y, q) s = (z, i) ↔
      y = z - sideStep L q.1 q.2 s ∧ sideDir q.1 q.2 s = i := fun y => by
    rw [side, Prod.mk.injEq, eq_sub_iff_add_eq]
  simp only [h]
  by_cases hi : sideDir q.1 q.2 s = i
  · simp [hi]
  · simp [hi]

variable {G : Type*} [Group G]

theorem pl_eq_sides (U : Link L → G) (p : Site L × Fin 3 × Bool) :
    pl U p = U (side p 0) * U (side p 1) * (U (side p 2))⁻¹ * (U (side p 3))⁻¹ := by
  obtain ⟨y, n, b⟩ := p
  have h0 : y + (0 : Site L) = y := add_zero y
  cases b
  · change plaq U y (![2, 1, 1] n) (![3, 3, 2] n) = U (y + 0, _) * _ * _ * (U (y + 0, _))⁻¹
    rw [h0]; rfl
  · change plaq U y 0 n.succ = U (y + 0, _) * _ * _ * (U (y + 0, _))⁻¹
    rw [h0]; rfl

theorem uses_pl : Uses (uses (L := L)) fun p U => pl (G := G) U p := by
  intro k p h U U' hU
  have h1 : ∀ s, side p s ≠ k := fun s hs => by
    have := (sum_eq_zero_iff.1 h) s (mem_univ s)
    rw [if_pos hs] at this; exact one_ne_zero this
  change pl U p = pl U' p
  rw [pl_eq_sides, pl_eq_sides, hU _ (h1 0), hU _ (h1 1), hU _ (h1 2), hU _ (h1 3)]

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A] (t : Trace A)
  (ρ : G →* A) (hρ : ∀ a : G, star (ρ a) = ρ a⁻¹)

include hρ in
theorem hs_skew_le (P : G) : t.hs (t.skew (ρ P)) ≤ 12 := by
  have u1 : ∀ a, star (ρ a) * ρ a = 1 := fun a => by rw [hρ, ← map_mul, inv_mul_cancel, map_one]
  have u2 : ∀ a, ρ a * star (ρ a) = 1 := fun a => by rw [hρ, ← map_mul, mul_inv_cancel, map_one]
  rw [t.hs_skew (u2 P)]
  have h := t.nonneg (1 + ρ (P * P))
  rw [star_add, star_one, add_mul, mul_add, mul_add, one_mul, one_mul, mul_one, u1, map_add,
    map_add, map_add, t.star', t.one, map_mul] at h
  simp only [Complex.add_re, Complex.conj_re, Complex.re_ofNat] at h
  have := sq_nonneg (2 * (t.τ (ρ P)).im)
  linarith

include hρ in
theorem abs_term_le (P P' : G) (n : Fin 3) : |term t ρ P P' n| ≤ 3 := by
  set X := t.skew (ρ P) with hX
  set Y := t.skew (ρ P') with hY
  have hx : t.hs X ≤ 12 := hs_skew_le t ρ hρ P
  have hy : t.hs Y ≤ 12 := hs_skew_le t ρ hρ P'
  have e1 : t.hs X = -(t.τ (X * X)).re := by
    rw [Trace.hs, hX, t.star_skew, neg_mul, map_neg, Complex.neg_re]
  have e2 : t.hs Y = -(t.τ (Y * Y)).re := by
    rw [Trace.hs, hY, t.star_skew, neg_mul, map_neg, Complex.neg_re]
  have p1 := t.nonneg (X + Y)
  have p2 := t.nonneg (X - Y)
  have sX : star X = -X := t.star_skew _
  have sY : star Y = -Y := t.star_skew _
  rw [star_add, sX, sY, show (-X + -Y) * (X + Y) = -(X * X) - X * Y - Y * X - Y * Y by noncomm_ring,
    map_sub, map_sub, map_sub, map_neg, t.comm Y X] at p1
  rw [star_sub, sX, sY, show (-X - -Y) * (X - Y) = -(X * X) + X * Y + Y * X - Y * Y by noncomm_ring,
    map_sub, map_add, map_add, map_neg, t.comm Y X] at p2
  simp only [Complex.sub_re, Complex.add_re, Complex.neg_re] at p1 p2
  have h : |(t.τ (X * Y)).re| ≤ 12 := abs_le.2 ⟨by linarith, by linarith⟩
  have hs : |sgn n| = 1 := by fin_cases n <;> simp [sgn]
  rw [term, abs_mul, hs, one_mul, abs_mul, show |(-(1 / 4) : ℝ)| = 1 / 4 by norm_num]
  linarith

include hρ in
theorem abs_termAt_le (p : Site L × Fin 3) (U : Link L → G) : |termAt t ρ p U| ≤ 3 :=
  abs_term_le t ρ hρ _ _ _

include hρ in
/-- **One link changes the charge by at most `36`.** -/
theorem abs_charge_sub_le [NeZero L] (k : Link L) (U U' : Link L → G)
    (h : ∀ j, j ≠ k → U j = U' j) : |charge t ρ U - charge t ρ U'| ≤ 36 := by
  rw [charge_eq_sum, charge_eq_sum, ← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  have h1 : ∀ p : Site L × Fin 3, |termAt t ρ p U - termAt t ρ p U'| ≤
      6 * ∑ b : Bool, (uses k (p.1, p.2, b) : ℝ) := by
    intro p
    by_cases h0 : ∀ b, uses k (p.1, p.2, b) = 0
    · have e : termAt t ρ p U = termAt t ρ p U' := by
        have e1 : pl U (p.1, p.2, true) = pl U' (p.1, p.2, true) := uses_pl k _ (h0 true) U U' h
        have e2 : pl U (p.1, p.2, false) = pl U' (p.1, p.2, false) := uses_pl k _ (h0 false) U U' h
        rw [termAt, termAt, e1, e2]
      rw [e, sub_self, abs_zero]
      positivity
    · obtain ⟨b, hb⟩ := not_forall.1 h0
      have h2 : (1 : ℝ) ≤ uses k (p.1, p.2, b) := Nat.one_le_cast.2 (Nat.one_le_iff_ne_zero.2 hb)
      have h3 := single_le_sum (f := fun b : Bool => (uses k (p.1, p.2, b) : ℝ))
        (fun _ _ => Nat.cast_nonneg _) (mem_univ b)
      have h4 := abs_le.1 (abs_termAt_le t ρ hρ p U)
      have h5 := abs_le.1 (abs_termAt_le t ρ hρ p U')
      have h6 : (1 : ℝ) ≤ ∑ b : Bool, (uses k (p.1, p.2, b) : ℝ) := h2.trans h3
      exact abs_le.2 ⟨by linarith, by linarith⟩
  refine (sum_le_sum fun p _ => h1 p).trans ?_
  have h7 : ∑ p : Site L × Fin 3, ∑ b : Bool, (uses k (p.1, p.2, b) : ℝ) = 6 := by
    have := sum_uses_plaquette k
    rw [← Fintype.sum_prod_type', ← Equiv.sum_comp (Equiv.prodAssoc (Site L) (Fin 3) Bool).symm]
    exact_mod_cast this
  rw [← mul_sum, h7]; norm_num

end QOU.StandardModel.TorusPlaquetteCharge
