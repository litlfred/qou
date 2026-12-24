import MathlibExt.OneLoopTorsion.Unimodular
import QOU.Core.TwoBridgeKnot
import Mathlib.Algebra.Group.TypeTags.Basic

/-!
# The C-, R- and meridian equations are unimodular

Among the logarithms of the shape parameters of the collapsed 2-bridge triangulation, take those at
the south corners as free. The C-, R- and meridian equations, linear in these logarithms, determine
the others (`Word.pivot_injective`), over every commutative ring. Hence the determinant of
the system in the other logarithms is `± 1` (`Word.exists_det_pivot`). This is the reason why the
variable reduction of Garoufalidis–Yoon (arXiv 2411.03801, §4.3) changes the determinant of the
Jacobian only by a monomial.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- The corners whose parameter is eliminated: north and inner. -/
abbrev Elim (one p : Fin (n + 1)) := {i // i ∈ Ioc one p} ⊕ {i // i ∈ Ioo one p}

variable {R : Type*} [CommRing R]

/-- The function on the corners with the values `a` at the south corners and `b` at the others;
`0` at the removed corners. -/
def spread (w : Word n) (a : Seg one p → R) (b : Elim one p → R) (x : Fin (n + 1) × Fin 4) : R :=
  if x.2 = north (w.letter x.1) then (if hi : x.1 ∈ Ioc one p then b (.inl ⟨x.1, hi⟩) else 0)
  else if x.2 = south (w.letter x.1) then (if hi : x.1 ∈ Ico one p then a ⟨x.1, hi⟩ else 0)
  else (if hi : x.1 ∈ Ioo one p then b (.inr ⟨x.1, hi⟩) else 0)

theorem spread_N (a : Seg one p → R) (b : Elim one p → R) {i : Fin (n + 1)} (hi : i ∈ Ioc one p) :
    w.spread a b (w.N i) = b (.inl ⟨i, hi⟩) := by
  exact (if_pos rfl).trans (dif_pos hi)

theorem spread_S (a : Seg one p → R) (b : Elim one p → R) {i : Fin (n + 1)} (hi : i ∈ Ico one p) :
    w.spread a b (w.S i) = a ⟨i, hi⟩ := by
  have hv : ∀ b : Bool, south b ≠ north b := by decide
  exact (if_neg (hv _)).trans ((if_pos rfl).trans (dif_pos hi))

theorem spread_I (a : Seg one p → R) (b : Elim one p → R) {i : Fin (n + 1)} (hi : i ∈ Ioo one p) :
    w.spread a b (w.I i) = b (.inr ⟨i, hi⟩) := by
  have hv : ∀ b : Bool, inner b ≠ north b ∧ inner b ≠ south b := by decide
  exact (if_neg (hv _).1).trans ((if_neg (hv _).2).trans (dif_pos hi))

/-- The left sides of the C-equation of `i`, and of the equation that is closed by the corner `N_j`:
the R-equation of the region above it, or the meridian equation if this is the region beside the
crossing `1`. -/
def linEq (w : Word n) (one p : Fin (n + 1)) (z : Fin (n + 1) × Fin 4 → R) : Elim one p → R
  | .inl j => z (w.N j.1) + (if w.overAt j.1 = 0 then
      (∑ k ∈ Ioo one j.1, z (w.I k)) - z (w.S one)
      else (∑ k ∈ Ioo (w.overAt j.1) j.1, z (w.I k)) + z (w.S (w.overAt j.1)))
  | .inr i => z (w.N i.1) + (z (w.S i.1) + z (w.I i.1))

theorem spread_add (a a' : Seg one p → R) (b b' : Elim one p → R) :
    w.spread (a + a') (b + b') = w.spread a b + w.spread a' b' := by
  funext x; simp only [spread, Pi.add_apply]; split_ifs <;> simp

theorem spread_smul (c : R) (a : Seg one p → R) (b : Elim one p → R) :
    w.spread (c • a) (c • b) = c • w.spread a b := by
  funext x; simp only [spread, Pi.smul_apply, smul_eq_mul]; split_ifs <;> simp

theorem linEq_add (z z' : Fin (n + 1) × Fin 4 → R) :
    linEq w one p (z + z') = linEq w one p z + linEq w one p z' := by
  funext j
  rcases j with j | i
  · simp only [linEq, Pi.add_apply, sum_add_distrib]; split_ifs <;> ring
  · simp only [linEq, Pi.add_apply]; ring

theorem linEq_smul (c : R) (z : Fin (n + 1) × Fin 4 → R) :
    linEq w one p (c • z) = c • linEq w one p z := by
  funext j
  rcases j with j | i
  · simp only [linEq, Pi.smul_apply, smul_eq_mul, ← mul_sum]; split_ifs <;> ring
  · simp only [linEq, Pi.smul_apply, smul_eq_mul]; ring

/-- **The pivot block**: the equations in the eliminated logarithms. -/
def pivot (R : Type*) [CommRing R] (w : Word n) (one p : Fin (n + 1)) :
    (Elim one p → R) →ₗ[R] Elim one p → R where
  toFun b := linEq w one p (w.spread (0 : Seg one p → R) b)
  map_add' b b' := by
    rw [← linEq_add, ← spread_add, add_zero]
  map_smul' c b := by
    rw [RingHom.id_apply, ← linEq_smul, ← spread_smul, smul_zero]

/-- Solutions of the linear equations, as solutions in the multiplicative group of the ring. -/
theorem reduced_of_linEq (h : w.Mixed one p) {z : Fin (n + 1) × Fin 4 → R}
    (hz : linEq w one p z = 0) : w.Reduced one p fun x => Multiplicative.ofAdd (z x) where
  c_eq i a b := congrFun hz (.inr ⟨i, mem_Ioo.2 ⟨a, b⟩⟩)
  r_eq i j a hij b := by
    have h0 : 0 < i := h.zero_lt_one.trans_le a
    have e := congrFun hz (.inl ⟨j, mem_Ioc.2 ⟨a.trans_lt hij.1, b⟩⟩)
    simp only [linEq, overAt_next h0 hij, if_neg h0.ne', Pi.zero_apply] at e
    rw [← ofAdd_sum]
    have e' : z (w.N j) + (z (w.S i) + ∑ k ∈ Ioo i j, z (w.I k)) = 0 := by
      linear_combination e
    exact congrArg Multiplicative.ofAdd e'
  meridian t ht b := by
    have h0 : w.overAt t = 0 := w.before_eq_zero fun m x y e => by
      have hm : one ≤ m := Fin.le_def.2 (by
        have := Fin.lt_def.1 x; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
      rcases hm.eq_or_lt with rfl | hm
      · exact ht.2.1 e.symm
      · exact absurd (ht.2.2 m hm fun e' => ht.2.1 (e.symm.trans e')) (not_le.2 y)
    have e := congrFun hz (.inl ⟨t, mem_Ioc.2 ⟨ht.1, b⟩⟩)
    simp only [linEq, h0, if_true, Pi.zero_apply] at e
    rw [← ofAdd_sum]
    have e' : z (w.N t) + ∑ k ∈ Ioo one t, z (w.I k) = z (w.S one) := by
      linear_combination e
    exact congrArg Multiplicative.ofAdd e'

/-- **The south corners determine the others.** -/
theorem pivot_injective (h : w.Mixed one p) : Function.Injective (pivot R w one p) := by
  refine (injective_iff_map_eq_zero _).2 fun b hb => ?_
  obtain ⟨x, hx⟩ := (reduced_of_linEq h hb).exists_segments h
  have h1 := h.one_val
  have hx1 : ∀ i, one ≤ i → i < p → x i = 1 := fun i a c => by
    have e := hx.south i a c
    simp only [spread_S (0 : Seg one p → R) b (mem_Ico.2 ⟨a, c⟩)] at e
    have e : (1 : Multiplicative R) = pw (w.letter i) (x i)⁻¹ := e
    revert e; cases w.letter i <;> intro e
    · exact ((inv_inv (x i)).symm.trans e.symm)
    · exact inv_eq_one.1 e.symm
  have hpr : ∀ i, one < i → i ≤ p → x (pr i) = 1 := fun i a c => by
    have a' := Fin.lt_def.1 a; have c' := Fin.le_def.1 c
    refine hx1 _ (Fin.le_def.2 ?_) (Fin.lt_def.2 ?_) <;> simp only [pr] <;> omega
  have hpw : ∀ b : Bool, pw b (1 : Multiplicative R) = 1 := fun b => by cases b <;> simp [pw]
  funext j
  rcases j with ⟨j, hj⟩ | ⟨i, hi⟩
  · obtain ⟨a, c⟩ := mem_Ioc.1 hj
    have e := hx.north j a c
    simp only [spread_N (0 : Seg one p → R) b hj, hpr j a c, hpw] at e
    exact e
  · obtain ⟨a, c⟩ := mem_Ioo.1 hi
    have e := hx.inner i a c
    simp only [spread_I (0 : Seg one p → R) b hi, hpr i a c.le, hx1 i a.le c, div_one, hpw] at e
    exact e

/-- The coefficients of the pivot block are integers. -/
theorem pivot_cast (f : ℤ →+* R) (b : Elim one p → ℤ) (j : Elim one p) :
    f (pivot ℤ w one p b j) = pivot R w one p (fun i => f (b i)) j := by
  have hs : ∀ x, f (w.spread (0 : Seg one p → ℤ) b x) =
      w.spread (0 : Seg one p → R) (fun i => f (b i)) x := fun x => by
    simp only [spread, Pi.zero_apply]; split_ifs <;> simp
  change f (linEq w one p _ j) = linEq w one p _ j
  rcases j with j | i
  · simp only [linEq, ← hs]; split_ifs <;> simp
  · simp only [linEq, ← hs, map_add]

theorem pivot_single_cast (R : Type*) [CommRing R] (i j : Elim one p) :
    ((pivot ℤ w one p (Pi.single j 1) i : ℤ) : R) = pivot R w one p (Pi.single j 1) i := by
  refine (pivot_cast (Int.castRingHom R) _ i).trans (congrArg (fun b => pivot R w one p b i) ?_)
  funext l
  by_cases hl : l = j
  · subst hl; simp
  · simp [Pi.single_eq_of_ne hl]

/-- **The pivot block has determinant `± 1`.** -/
theorem exists_det_pivot (h : w.Mixed one p) :
    ∃ ε : ℤˣ, ∀ (R : Type*) [CommRing R], LinearMap.det (pivot R w one p) = ((ε : ℤ) : R) := by
  have hu := isUnit_det_of_injective_mod (pivot ℤ w one p) (fun q => pivot (ZMod q) w one p)
    (fun q i j => pivot_single_cast (ZMod q) i j) fun q _ => pivot_injective h
  refine ⟨hu.unit, fun R _ => ?_⟩
  rw [IsUnit.unit_spec]
  exact (map_det_eq_of_single (Int.castRingHom R) _ _ (pivot_single_cast R)).symm

end Word

end QOU.Core.OctahedralGluing
