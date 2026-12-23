import QOU.Core.SimplexGluing

/-!
# QOU.Core.SimplexGluingCone — small neighbourhoods in glued simplices are cones

Near a class `x` of a gluing of simplices, each point `(t, q)` has exactly one point `p` of the class of
`x` near it in the simplex `t`, its **centre**, once the radius is small enough (`Glue.exists_cone`).
Moving `q` towards `p` on a straight line is compatible with the gluing (`Glue.IsCone.rel_mix`). So a small
neighbourhood shrinks to its centre inside the simplices, which is what shows that every path is
homotopic to a product of paths in single simplices. Coordinates in any densely ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Finset

variable {T I R : Type*} [Fintype I] [DecidableEq I] [CommRing R] [LinearOrder R]
  [IsStrictOrderedRing R] {c : ℕ}

namespace Point

/-- **The point `a p + b q` of the segment** from `q` to `p`. -/
def mix (a b : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) (p q : Point I R c) :
    Point I R c where
  coord i := a * p.coord i + b * q.coord i
  nonneg i := add_nonneg (mul_nonneg ha (p.nonneg i)) (mul_nonneg hb (q.nonneg i))
  sum_eq := by rw [sum_add_distrib, ← mul_sum, ← mul_sum, p.sum_eq, q.sum_eq, mul_one, mul_one, hab]
  card := by
    rcases ha.eq_or_lt with rfl | ha'
    · rw [zero_add] at hab
      subst hab
      simpa only [zero_mul, zero_add, one_mul] using q.card
    · refine p.card.trans (card_le_card fun i hi => ?_)
      have h1 : 0 < p.coord i := lt_of_le_of_ne (p.nonneg i) (Ne.symm (mem_filter.1 hi).2)
      exact mem_filter.2 ⟨mem_univ _,
        (add_pos_of_pos_of_nonneg (mul_pos ha' h1) (mul_nonneg hb (q.nonneg i))).ne'⟩

end Point

namespace Glue

open Point

variable {G : Glue T I} {x y z : T × Point I R c}

/-- The radius is so small that near each point there is at most one position of the class of `p`. -/
structure IsCone (ε : R) (p : Point I R c) : Prop where
  pos : 0 < ε
  small : Small ε p
  uniq : ∀ (τ τ' : Equiv.Perm I) (q : Point I R c), Near ε (p.map τ) q → Near ε (p.map τ') q →
    p.map τ = p.map τ'

/-- **Every point has such a radius.** -/
theorem exists_cone [DenselyOrdered R] (p : Point I R c) : ∃ ε : R, IsCone ε p := by
  obtain ⟨ε, h0, h1, -, h2⟩ := exists_uniq p p
  exact ⟨ε, h0, h1, h2⟩

variable {ε : R} (hx : IsCone ε x.2)

/-- `p` is the point of the class of `x` near `y`, in the simplex of `y`. -/
def Centre (G : Glue T I) (ε : R) (x y : T × Point I R c) (p : Point I R c) : Prop :=
  Rel G x (y.1, p) ∧ Near ε p y.2

omit [IsStrictOrderedRing R] in
include hx in
/-- **The centre is unique.** -/
theorem Centre.unique {p q : Point I R c} (hp : Centre G ε x y p) (hq : Centre G ε x y q) :
    p = q := by
  obtain ⟨τ, h1⟩ := hp.1.exists_perm
  obtain ⟨τ', h2⟩ := hq.1.exists_perm
  dsimp only at h1 h2
  have h3 := hp.2
  have h4 := hq.2
  rw [h1] at h3 ⊢
  rw [h2] at h4 ⊢
  exact hx.uniq τ τ' _ h3 h4

include hx in
/-- **Moving glued points towards their centres keeps them glued.** -/
theorem IsCone.rel_mix (a b : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) (h : Rel G y z) :
    ∀ {p q : Point I R c}, Centre G ε x y p → Centre G ε x z q →
      Rel G (y.1, mix a b ha hb hab p y.2) (z.1, mix a b ha hb hab q z.2) := by
  induction h with
  | rel y z h =>
    intro p q hp hq
    obtain ⟨hG, hk⟩ := h
    rename_i t t' k σ r
    have hpk : p.coord k = 0 := (hx.small.of_rel hp.1).eq_zero hp.2 hk
    have hq' : Centre G ε x (t', r.map σ) (p.map σ) :=
      ⟨hp.1.trans (.rel _ _ (.mk hG hpk)), hp.2.map σ⟩
    rw [Centre.unique hx hq hq']
    exact .rel _ _ (.mk hG (show a * p.coord k + b * r.coord k = 0 by
      rw [hpk, hk, mul_zero, mul_zero, add_zero]))
  | refl y =>
    intro p q hp hq
    rw [Centre.unique hx hp hq]
    exact Rel.refl _
  | symm _ _ _ ih => exact fun hp hq => (ih hq hp).symm
  | trans y z u h h' ih ih' =>
    intro p q hp hq
    obtain ⟨r, hr⟩ := (near_mem_of_rel hx.small h).1 ⟨p, hp⟩
    exact (ih hp hr).trans (ih' hr hq)

end Glue

end QOU.Core.SimplexGluing
