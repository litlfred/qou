/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.BorromeanGluing
import QOU.Core.TetHolonomy

/-!
# The relations of the two octahedra of the Borromean rings

The face pairings of the two ideal octahedra of `QOU.Core.BorromeanGluing` are words in the three
meridians (`bWord`). Here the words are taken in the group of the Borromean rings itself, or in
any group.

* `bWord_hol`: of the sixteen edge cycles, twelve give the trivial word. The other four say that
  `b` commutes with `c⁻¹ a⁻¹ c a` and that `a` commutes with `b c b⁻¹ c⁻¹`.
* `artin_commute`: both follow from the relations `β(xᵢ) = xᵢ` of the closed braid
  `β = (σ₀σ₁⁻¹)³`. The relation of the second strand is the first statement, and with it the
  relation of the first strand becomes the second.
* `bReach_all`: every element of the Borromean group is the holonomy of a closed walk of face
  crossings at tetrahedron `0`.

-- Ref: [thurston1978] Ch. 6 (the Borromean rings complement as two ideal octahedra)
-- Ref: [ratcliffe] §11.2 (side and cycle relations)
-/

namespace QOU.Core.BorromeanGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

/-! The entries of an explicit list. -/

private theorem vec3 {α : Type*} (a b c : α) :
    ![a, b, c] 0 = a ∧ ![a, b, c] 1 = b ∧ ![a, b, c] 2 = c :=
  ⟨rfl, rfl, rfl⟩

private theorem vec4 {α : Type*} (a b c d : α) :
    ![a, b, c, d] 0 = a ∧ ![a, b, c, d] 1 = b ∧ ![a, b, c, d] 2 = c ∧ ![a, b, c, d] 3 = d :=
  ⟨rfl, rfl, rfl, rfl⟩

private theorem vec8 {α : Type*} (a b c d e f g h : α) :
    ![a, b, c, d, e, f, g, h] 0 = a ∧ ![a, b, c, d, e, f, g, h] 1 = b ∧ ![a, b, c, d, e, f, g, h] 2 = c ∧ ![a, b, c, d, e, f, g, h] 3 = d ∧ ![a, b, c, d, e, f, g, h] 4 = e ∧ ![a, b, c, d, e, f, g, h] 5 = f ∧ ![a, b, c, d, e, f, g, h] 6 = g ∧ ![a, b, c, d, e, f, g, h] 7 = h :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem vec16 {α : Type*} (a b c d e f g h i j k l m n o p : α) :
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 0 = a ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 1 = b ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 2 = c ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 3 = d ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 4 = e ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 5 = f ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 6 = g ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 7 = h ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 8 = i ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 9 = j ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 10 = k ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 11 = l ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 12 = m ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 13 = n ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 14 = o ∧
    ![a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p] 15 = p :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

variable {H : Type*} [Group H]

/-- **Paired faces carry inverse words.** -/
theorem bWord_partner (a b c : H) (i : Fin 8) (k : Fin 4) :
    bWord a b c (bGluing.partner i k).1 (bGluing.partner i k).2 = (bWord a b c i k)⁻¹ := by
  fin_cases i <;> fin_cases k <;> simp [bWord, bGluing, mul_assoc]

/-- **The relations of the closed braid `(σ₀σ₁⁻¹)³`** give the two commutation relations. -/
theorem artin_commute {a b c : H}
    (h : artinWord borromeanSignedWord ![a, b, c] = ![a, b, c]) :
    Commute (c⁻¹ * a⁻¹ * c * a) b ∧ Commute (b * c * b⁻¹ * c⁻¹) a := by
  have h1 := congrFun h 1
  have h0 := congrFun h 0
  simp only [artinWord, borromeanSignedWord, List.foldl, artinStep, Fin.mk_zero, Fin.mk_one,
    vec3, vec4, vec8] at h0 h1
  have k1 : Commute (c⁻¹ * a⁻¹ * c * a) b := by
    rw [commute_iff_eq, ← mul_inv_eq_iff_eq_mul]
    refine Eq.trans ?_ h1
    group
  refine ⟨k1, ?_⟩
  -- `a` commutes with `b (a⁻¹ c a) b⁻¹ a⁻¹ c⁻¹ = (b c b⁻¹ c⁻¹) a⁻¹`
  have k0 : Commute (b * (a⁻¹ * c * a) * b⁻¹ * a⁻¹ * c⁻¹) a := by
    have k : Commute (a * (b * (a⁻¹ * c * a) * b⁻¹ * a⁻¹ * c⁻¹)) a := by
      rw [commute_iff_eq, ← mul_inv_eq_iff_eq_mul]
      refine Eq.trans ?_ h0
      group
    have := ((Commute.refl a).inv_left).mul_left k
    rwa [inv_mul_cancel_left] at this
  have e : b * c * b⁻¹ * c⁻¹ = b * (a⁻¹ * c * a) * b⁻¹ * a⁻¹ * c⁻¹ * a := by
    have k2 := k1.inv_right.eq
    calc b * c * b⁻¹ * c⁻¹ = b * c * (b⁻¹ * (c⁻¹ * a⁻¹ * c * a)) * a⁻¹ * c⁻¹ * a := by group
      _ = b * c * ((c⁻¹ * a⁻¹ * c * a) * b⁻¹) * a⁻¹ * c⁻¹ * a := by rw [k2]
      _ = _ := by group
  rw [e]
  exact k0.mul_left (Commute.refl a)

/-- The faces crossed in each edge cycle. -/
def bExits : Fin 16 → List (Fin 8 × Fin 4) :=
  ![[(0, 0), (5, 1), (4, 2), (5, 0), (0, 2), (1, 0)],
    [(0, 0), (5, 3), (4, 0), (5, 0), (0, 1), (1, 3)],
    [(0, 0), (5, 2), (6, 0), (7, 2), (4, 1), (1, 2), (2, 1), (3, 2)],
    [(0, 1), (1, 1), (4, 0), (5, 3), (4, 1), (1, 3)],
    [(0, 1), (1, 2), (2, 0), (7, 2), (4, 0), (5, 2), (6, 1), (3, 2)],
    [(0, 2), (1, 1), (4, 2), (5, 1), (4, 1), (1, 0)],
    [(0, 2), (1, 2), (2, 2), (3, 2)],
    [(0, 3), (3, 0), (2, 3), (1, 1), (4, 3), (7, 1), (6, 3), (5, 0)],
    [(0, 3), (3, 1), (6, 3), (5, 1), (4, 3), (7, 0), (2, 3), (1, 0)],
    [(0, 3), (3, 3), (2, 3), (1, 3)],
    [(2, 0), (7, 1), (6, 2), (7, 0), (2, 2), (3, 0)],
    [(2, 0), (7, 3), (6, 0), (7, 0), (2, 1), (3, 3)],
    [(2, 1), (3, 1), (6, 0), (7, 3), (6, 1), (3, 3)],
    [(2, 2), (3, 1), (6, 2), (7, 1), (6, 1), (3, 0)],
    [(4, 2), (5, 2), (6, 2), (7, 2)],
    [(4, 3), (7, 3), (6, 3), (5, 3)]]

theorem bExits_eq : ∀ r, ((List.range (bPeriod r)).map fun m =>
    exitFace (bGluing.next^[m] (bReps r))) = bExits r := by decide

/-- **The words of the edge cycles are `1`** once `b` commutes with `c⁻¹ a⁻¹ c a` and `a` with
`b c b⁻¹ c⁻¹`. -/
theorem bWord_hol {a b c : H} (h1 : Commute (c⁻¹ * a⁻¹ * c * a) b)
    (h2 : Commute (b * c * b⁻¹ * c⁻¹) a) (r : Fin 16) :
    cycleHol bGluing (fun x => bWord a b c x.1 x.2) (bReps r) (bPeriod r) = 1 := by
  have k1 : (c⁻¹ * a⁻¹ * c * a)⁻¹ * b * (c⁻¹ * a⁻¹ * c * a) = b := by
    rw [mul_assoc, ← h1.eq, inv_mul_cancel_left]
  have k2 : (b * c * b⁻¹ * c⁻¹) * a * (b * c * b⁻¹ * c⁻¹)⁻¹ = a := by
    rw [h2.eq, mul_inv_cancel_right]
  rw [cycleHol_eq, bExits_eq]
  fin_cases r <;> simp only [bExits, bWord, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    vec4, vec8, vec16, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil] <;> try group
  · calc _ = ((c⁻¹ * a⁻¹ * c * a)⁻¹ * b * (c⁻¹ * a⁻¹ * c * a))⁻¹ * b := by group
      _ = 1 := by rw [k1, inv_mul_cancel]
  · calc _ = (c⁻¹ * a⁻¹ * c * a)⁻¹ * b * (c⁻¹ * a⁻¹ * c * a) * b⁻¹ := by group
      _ = 1 := by rw [k1, mul_inv_cancel]
  · calc _ = (b * c * b⁻¹ * c⁻¹) * a * (b * c * b⁻¹ * c⁻¹)⁻¹ * a⁻¹ := by group
      _ = 1 := by rw [k2, mul_inv_cancel]
  · calc _ = ((b * c * b⁻¹ * c⁻¹) * a * (b * c * b⁻¹ * c⁻¹)⁻¹)⁻¹ * a := by group
      _ = 1 := by rw [k2, inv_mul_cancel]

/-- **Every element is the holonomy of a closed walk** at tetrahedron `0`, if `a, b, c` generate
the group. -/
theorem bReach_all {a b c : H} (hgen : Subgroup.closure {a, b, c} = ⊤) (g : H) :
    Reach bGluing (bWord a b c) 0 0 g := by
  have hwf := bGluing_wellFormed
  have hpp := bWord_partner a b c
  have hface : ∀ i k, Reach bGluing (bWord a b c) 0 0 (bWord a b c i k) := fun i k => by
    have hr := bReach_to_zero _ _ _ _ _ (Reach.step k (bReach_from_zero a b c i))
    simpa using hr.symm hwf hpp
  have hg : g ∈ Subgroup.closure {a, b, c} := by rw [hgen]; trivial
  induction hg using Subgroup.closure_induction with
  | mem x hx =>
    rcases hx with rfl | rfl | rfl
    exacts [hface 3 0, hface 0 1, hface 1 1]
  | one => exact .base
  | mul x y _ _ hx hy => exact hx.trans hy
  | inv x _ hx => exact hx.symm hwf hpp

end QOU.Core.BorromeanGluing
