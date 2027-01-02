import QOU.Core.SurfacePeriods

/-!
# The bilinear relation without a basis of curves

Let `c` and `g` be closed cochains on a closed triangulated surface. Suppose that on every component of the surface the periods of `c` and `g` are
proportional. Then `c ∧ g`, summed over the surface, is `0` (`IsClosed.pairing_eq_zero`). No curves have to be chosen on the surface.

**Proof.** Split `c` into its parts on the components. On one component, either `c` has no periods, or a combination `a g - b c` with `a ≠ 0` has no
periods. A cochain without periods pairs to `0` with every closed cochain, and `c` pairs to `0` with itself.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing.Sides

open Finset

variable {D : Type*} (S : Sides D) {M : Type*} [AddCommGroup M] {R : Type*} [CommRing R]

/-- **Two sides are on the same component** of the surface. -/
def Joined (a b : D) : Prop := Relation.EqvGen (fun a b => b = S.rot a ∨ b = S.cross a) a b

variable {S}

theorem joined_rot (a : D) : S.Joined a (S.rot a) := .rel _ _ (.inl rfl)

theorem joined_cross (a : D) : S.Joined a (S.cross a) := .rel _ _ (.inr rfl)

/-- The components of a finite surface are numbered. -/
theorem exists_components [Finite D] (S : Sides D) :
    ∃ (N : ℕ) (q : D → Fin N), (∀ d, q (S.rot d) = q d) ∧ (∀ d, q (S.cross d) = q d) ∧ ∀ a b, q a = q b → S.Joined a b := by
  let s : Setoid D := Relation.EqvGen.setoid fun a b => b = S.rot a ∨ b = S.cross a
  let e := Finite.equivFin (Quotient s)
  refine ⟨_, fun d => e (Quotient.mk s d), fun d => ?_, fun d => ?_, fun a b h => Quotient.exact (e.injective h)⟩
  · exact congrArg e (Quotient.sound (s := s) (.symm _ _ (joined_rot d)))
  · exact congrArg e (Quotient.sound (s := s) (.symm _ _ (joined_cross d)))

section part

variable {N : ℕ} {q : D → Fin N}

/-- The part of a cochain on one component. -/
def part (q : D → Fin N) (k : Fin N) (c : D → M) (e : D) : M := if q e = k then c e else 0

theorem q_around (h1 : ∀ d, q (S.rot d) = q d) (h2 : ∀ d, q (S.cross d) = q d) (e : D) : q (S.around e) = q e := by rw [around, h1, h2, h1]

theorem IsPotential.part (h1 : ∀ d, q (S.rot d) = q d) (h2 : ∀ d, q (S.cross d) = q d) {u c : D → M} (h : S.IsPotential u c) (k : Fin N) :
    S.IsPotential (part q k u) (Sides.part q k c) := fun e => by
  rw [Sides.part, Sides.part, Sides.part, q_around h1 h2, h e]
  split_ifs
  · rfl
  · rw [add_zero]

theorem IsClosed.part (h1 : ∀ d, q (S.rot d) = q d) (h2 : ∀ d, q (S.cross d) = q d) {c : D → M} (h : S.IsClosed c) (k : Fin N) :
    S.IsClosed (part q k c) where
  tri e := by
    simp only [Sides.part, h1]
    split_ifs
    · exact h.tri e
    · rw [add_zero, add_zero]
  vertex e := by
    have h3 : ∀ j, q (S.around^[j] e) = q e := fun j => by
      induction j with
      | zero => rfl
      | succ j ih => rw [Function.iterate_succ_apply', q_around h1 h2, ih]
    simp only [Sides.part, h3]
    split_ifs
    · exact h.vertex e
    · exact sum_const_zero

theorem Curve.eval_part (h1 : ∀ d, q (S.rot d) = q d) (h2 : ∀ d, q (S.cross d) = q d) (C : S.Curve) (c : D → M) (k : Fin N) :
    C.eval (part q k c) = if q C.start = k then C.eval c else 0 := by
  have h3 : ∀ b d, q (S.exit b d) = q d := fun b d => by
    unfold exit
    split_ifs
    · exact h1 d
    · rw [h1, h1]
  have h4 : ∀ j, q (walk S.move C.start C.turns j) = q C.start := fun j => by
    induction j with
    | zero => rfl
    | succ j ih => rw [walk, move, h2, h3, ih]
  simp only [Curve.eval, period, arc, part, h3, h4]
  split_ifs
  · rfl
  · simp only [smul_zero, sum_const_zero]

end part

variable [Fintype D]

/-- **A closed cochain without periods pairs to `0`** with every closed cochain. -/
theorem IsClosed.pairing_eq_zero_of_eval (h2 : IsLeftRegular (2 : R)) {u c g : D → R} (hu : S.IsPotential u c) (hg : S.IsClosed g)
    (h0 : ∀ C : S.Curve, C.eval c = 0) : S.pairing u c g = 0 := by
  obtain ⟨p, hp, h⟩ := S.exists_primitive (c := c) fun d b N hN => h0 ⟨d, b, N, hN⟩
  obtain ⟨h3, h4⟩ := S.pairing_primitive (c := fun e => 2 * c e) hp (fun e => by rw [← h e]; simp) hg
  have h5 : S.IsPotential (fun e => 2 * u e) fun e => 2 * c e := fun e => by simp only [hu e, mul_add]
  refine h2 ?_
  show 2 * _ = 2 * _
  rw [← S.pairing_mul, S.pairing_congr h5 h3 hg, h4, mul_zero]

/-- **The bilinear relation for proportional periods.** -/
theorem IsClosed.pairing_eq_zero [IsDomain R] (h2 : (2 : R) ≠ 0) {u c g : D → R} (hu : S.IsPotential u c) (hc : S.IsClosed c) (hg : S.IsClosed g)
    (h : ∀ C C' : S.Curve, S.Joined C.start C'.start → C.eval c * C'.eval g = C'.eval c * C.eval g) : S.pairing u c g = 0 := by
  have hr : IsLeftRegular (2 : R) := fun a b e => mul_left_cancel₀ h2 e
  obtain ⟨N, q, q1, q2, hq⟩ := S.exists_components
  have hs : ∀ f : D → R, f = fun e => ∑ k, Sides.part q k f e := fun f => funext fun e => by
    simp only [Sides.part, sum_ite_eq, mem_univ, if_true]
  rw [hs u, hs c, S.pairing_sum]
  refine sum_eq_zero fun k _ => ?_
  have hu' := hu.part q1 q2 k
  have hc' := hc.part q1 q2 k
  have hg' := hg.part q1 q2 k
  -- only the part of `g` on the component matters
  have e1 : S.pairing (Sides.part q k u) (Sides.part q k c) g = S.pairing (Sides.part q k u) (Sides.part q k c) (Sides.part q k g) := by
    simp only [pairing, area, vertexArea, Sides.part, q1, q_around q1 q2]
    congr 1
    · exact sum_congr rfl fun e _ => by split_ifs <;> simp
    · exact congrArg _ (sum_congr rfl fun e _ => by split_ifs <;> simp)
  rw [e1]
  by_cases h3 : ∀ C : S.Curve, C.eval (Sides.part q k c) = 0
  · exact pairing_eq_zero_of_eval hr hu' hg' h3
  push_neg at h3
  obtain ⟨C, h3⟩ := h3
  have hC : q C.start = k := by
    by_contra hC
    exact h3 (by rw [C.eval_part q1 q2, if_neg hC])
  rw [C.eval_part q1 q2, if_pos hC] at h3
  obtain ⟨w, hw⟩ := S.exists_isPotential hg'.vertex
  have h4 : S.IsPotential (fun e => C.eval c * w e + -C.eval g * Sides.part q k u e) fun e => C.eval c * Sides.part q k g e + -C.eval g * Sides.part q k c e := fun e => by
    simp only [hw e, hu' e]
    ring
  have h5 := pairing_eq_zero_of_eval hr h4 hc' fun C' => by
    rw [C'.eval_add, C'.eval_mul, C'.eval_mul, C'.eval_part q1 q2, C'.eval_part q1 q2]
    split_ifs with h6
    · linear_combination h C C' (hq _ _ (hC.trans h6.symm))
    · ring
  rw [S.pairing_add, S.pairing_mul, S.pairing_mul] at h5
  have h6 := S.pairing_antisymm hu' hu'
  have h7 : S.pairing (Sides.part q k u) (Sides.part q k c) (Sides.part q k c) = 0 := hr (by linear_combination h6)
  rw [h7, mul_zero, add_zero] at h5
  rw [S.pairing_antisymm hu' hw, (mul_eq_zero.1 h5).resolve_left h3, neg_zero]

end QOU.Core.AngledGluing.Sides
