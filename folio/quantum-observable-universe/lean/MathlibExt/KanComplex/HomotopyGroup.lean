import Mathlib.AlgebraicTopology.SimplicialSet.Basic
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic.IntervalCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Spheres in a Kan complex and the relations between them

A sphere of dimension `n + 1` at a vertex `x` of a simplicial set is an `(n + 1)`-simplex with all
faces equal to the degenerate simplex on `x`. A family of spheres `f 0, …, f (n + 2)` *bounds* if it is
the family of faces of an `(n + 2)`-simplex. All relations in the homotopy group are of this form.

* `SSet.HornFilling X`: every compatible family of all faces but one is the family of faces of a
  simplex (May, *Simplicial objects in algebraic topology*, Definition 1.3).
* `SSet.Sphere x n`, `SSet.Sphere.Bounds f`.
* `SSet.Sphere.exists_bounds`: all members of a family but one can be prescribed.
* `SSet.Sphere.Bounds.of_labels`: put a sphere `c p q` on every pair `p < q ≤ n + 3`. The pairs that
  contain `m` give a family `row c m` of `n + 3` spheres. If all rows but one bound, then so does the
  last one.
* `SSet.Sphere.bounds_pair`: the family with the same sphere at two consecutive places, and
  constant spheres elsewhere, bounds.
* `SSet.KanPi x n`: the homotopy group `π_(n+1)(X, x)`, a group, commutative for `n ≥ 1`.

The group laws follow from these three facts by a choice of labels.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

variable {X : SSet.{u}}

/-- Every horn has a filler, in terms of faces. -/
class HornFilling (X : SSet.{u}) : Prop where
  fill_zero (k : Fin 2) (y : X _⦋0⦌) : ∃ z : X _⦋1⦌, ∀ i, i ≠ k → X.δ i z = y
  fill (n : ℕ) (k : Fin (n + 3)) (y : Fin (n + 3) → X _⦋n + 1⦌)
    (h : ∀ i j : Fin (n + 2), i ≤ j → i.castSucc ≠ k → j.succ ≠ k →
      X.δ i (y j.succ) = X.δ j (y i.castSucc)) :
    ∃ z : X _⦋n + 2⦌, ∀ i, i ≠ k → X.δ i z = y i

theorem δ_δ {n : ℕ} {i j : Fin (n + 2)} (h : i ≤ j) (z : X _⦋n + 2⦌) :
    X.δ i (X.δ j.succ z) = X.δ j (X.δ i.castSucc z) := by
  simpa using ConcreteCategory.congr_hom (SimplicialObject.δ_comp_δ X h) z

/-- The degenerate simplex on a vertex. -/
def pt (x : X _⦋0⦌) (n : ℕ) : X _⦋n⦌ := X.map (SimplexCategory.const ⦋n⦌ ⦋0⦌ 0).op x

@[simp]
theorem δ_pt (x : X _⦋0⦌) (n : ℕ) (i : Fin (n + 2)) : X.δ i (pt x (n + 1)) = pt x n := by
  change (X.map _ ≫ X.map _) x = _
  rw [← X.map_comp]
  rfl

/-- The simplices with degenerate boundary on the vertex `x`. -/
def Sphere (x : X _⦋0⦌) (n : ℕ) : Type u :=
  {a : X _⦋n + 1⦌ // ∀ i, X.δ i a = pt x n}

namespace Sphere

variable {x : X _⦋0⦌} {n : ℕ}

instance : One (Sphere x n) := ⟨⟨pt x _, δ_pt x n⟩⟩

theorem one_val : (1 : Sphere x n).1 = pt x (n + 1) := rfl

/-- The family is the family of faces of a simplex. -/
def Bounds (f : ℕ → Sphere x n) : Prop := ∃ z : X _⦋n + 2⦌, ∀ j : Fin (n + 3), X.δ j z = (f j).1

theorem Bounds.congr {f g : ℕ → Sphere x n} (h : Bounds f) (hfg : ∀ j < n + 3, f j = g j) :
    Bounds g := by
  obtain ⟨z, hz⟩ := h
  exact ⟨z, fun j => by rw [hz, hfg j j.2]⟩

theorem bounds_one : Bounds (1 : ℕ → Sphere x n) := ⟨pt x _, fun j => δ_pt x _ j⟩

/-- All members of a family that bounds can be prescribed but one. -/
theorem exists_bounds [HornFilling X] (f : ℕ → Sphere x n) (k : ℕ) (hk : k < n + 3) :
    ∃ y : Sphere x n, Bounds (Function.update f k y) := by
  obtain ⟨z, hz⟩ := HornFilling.fill n ⟨k, hk⟩ (fun j => (f j).1) fun i j _ _ _ => by
    rw [(f _).2, (f _).2]
  have hy (i : Fin (n + 2)) : X.δ i (X.δ (⟨k, hk⟩ : Fin (n + 3)) z) = pt x n := by
    by_cases h : i.castSucc < ⟨k, hk⟩
    · obtain ⟨l, hl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt h)
      rw [hl] at h hz ⊢
      rw [δ_δ (Fin.castSucc_lt_succ_iff.mp h), hz _ h.ne, (f _).2]
    · have h' : (⟨k, hk⟩ : Fin (n + 3)) < i.succ :=
        (not_lt.mp h).trans_lt (Fin.castSucc_lt_succ (i := _))
      obtain ⟨l, hl'⟩ := Fin.eq_castSucc_of_ne_last (Fin.ne_last_of_lt h')
      have hl := hl'.symm
      rw [hl] at h' hz ⊢
      rw [← δ_δ (Fin.castSucc_lt_succ_iff.mp h'), hz _ h'.ne', (f _).2]
  refine ⟨⟨_, hy⟩, z, fun j => ?_⟩
  by_cases h : (j : ℕ) = k
  · subst h
    rw [Function.update_self]
  · rw [Function.update_of_ne h]
    exact hz j fun h' => h (congrArg Fin.val h')

/-- The labels on the pairs that contain `m`. -/
def row (c : ℕ → ℕ → Sphere x n) (m j : ℕ) : Sphere x n := if j < m then c j m else c m (j + 1)

/-- **If all rows but one bound, then so does the last one.** -/
theorem Bounds.of_labels [HornFilling X] (c : ℕ → ℕ → Sphere x n) (k : ℕ) (hk : k < n + 4)
    (h : ∀ m < n + 4, m ≠ k → Bounds (row c m)) : Bounds (row c k) := by
  have hw : ∀ m : Fin (n + 4), ∃ w : X _⦋n + 2⦌, m ≠ ⟨k, hk⟩ → ∀ j : Fin (n + 3),
      X.δ j w = (row c m j).1 := fun m => by
    by_cases hm : m = ⟨k, hk⟩
    · exact ⟨pt x _, fun h => absurd hm h⟩
    · obtain ⟨w, hw⟩ := h m m.2 fun h' => hm (Fin.ext h')
      exact ⟨w, fun _ => hw⟩
  choose w hw using hw
  have hsym (i j : ℕ) (hij : i ≤ j) : row c (j + 1) i = row c i j := by
    rw [row, row, if_pos (Nat.lt_succ_of_le hij), if_neg (not_lt.mpr hij)]
  obtain ⟨z, hz⟩ := HornFilling.fill (n + 1) ⟨k, hk⟩ w fun i j hij h₁ h₂ => by
    rw [hw _ h₂, hw _ h₁]
    exact congrArg _ (hsym i j hij)
  refine ⟨X.δ (⟨k, hk⟩ : Fin (n + 4)) z, fun i => ?_⟩
  by_cases h : i.castSucc < ⟨k, hk⟩
  · obtain ⟨l, hl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt h)
    have hk' : k = l + 1 := congrArg Fin.val hl
    have hil : i ≤ l := Fin.castSucc_lt_succ_iff.mp (hl ▸ h)
    rw [hl, δ_δ hil, hz _ h.ne, hw _ h.ne, hk']
    exact congrArg _ (hsym i l hil).symm
  · have h' : (⟨k, hk⟩ : Fin (n + 4)) < i.succ := (not_lt.mp h).trans_lt (Fin.castSucc_lt_succ (i := _))
    obtain ⟨l, hl'⟩ := Fin.eq_castSucc_of_ne_last (Fin.ne_last_of_lt h')
    have hl := hl'.symm
    have hk' : k = l := congrArg Fin.val hl
    have hil : l ≤ i := Fin.castSucc_lt_succ_iff.mp (hl ▸ h')
    rw [hl, ← δ_δ hil, hz _ h'.ne', hw _ h'.ne', hk']
    exact congrArg _ (hsym l i hil)

theorem σ_pt (x : X _⦋0⦌) (n : ℕ) (i : Fin (n + 1)) : X.σ i (pt x n) = pt x (n + 1) := by
  change (X.map _ ≫ X.map _) x = _
  rw [← X.map_comp]
  rfl

/-- **The same sphere at two consecutive places bounds.** -/
theorem bounds_pair (a : Sphere x n) (p : ℕ) (hp : p < n + 2) :
    Bounds fun j => if j = p ∨ j = p + 1 then a else 1 := by
  refine ⟨X.σ (⟨p, hp⟩ : Fin (n + 2)) a.1, fun j => ?_⟩
  beta_reduce
  rcases lt_trichotomy (j : ℕ) p with h | h | h
  · rw [if_neg (by omega)]
    obtain ⟨p, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, by omega⟩
    have h₁ : j = (⟨j, by omega⟩ : Fin (n + 2)).castSucc := rfl
    have h₂ : (⟨p + 1, hp⟩ : Fin (n + 2)) = (⟨p, by omega⟩ : Fin (n + 1)).succ := rfl
    have := ConcreteCategory.congr_hom (SimplicialObject.δ_comp_σ_of_le X (i := ⟨j, by omega⟩)
      (j := (⟨p, by omega⟩ : Fin (n + 1))) (Fin.mk_le_mk.mpr (Nat.le_of_lt_succ h))) a.1
    rw [h₁, h₂]
    refine Eq.trans this ?_
    change X.σ _ (X.δ _ a.1) = _
    rw [a.2, σ_pt]
    rfl
  · rw [if_pos (Or.inl h)]
    have h₁ : j = (⟨p, hp⟩ : Fin (n + 2)).castSucc := Fin.ext h
    rw [h₁]
    exact ConcreteCategory.congr_hom (SimplicialObject.δ_comp_σ_self X) a.1
  · by_cases h' : (j : ℕ) = p + 1
    · rw [if_pos (Or.inr h')]
      have h₁ : j = (⟨p, hp⟩ : Fin (n + 2)).succ := Fin.ext h'
      rw [h₁]
      exact ConcreteCategory.congr_hom (SimplicialObject.δ_comp_σ_succ X) a.1
    · rw [if_neg (by omega)]
      obtain ⟨l, hl⟩ : ∃ l : ℕ, (j : ℕ) = l + 1 := ⟨j - 1, by omega⟩
      have h₁ : j = (⟨l, by omega⟩ : Fin (n + 2)).succ := Fin.ext hl
      have h₂ : (⟨p, hp⟩ : Fin (n + 2)) = (⟨p, by omega⟩ : Fin (n + 1)).castSucc := rfl
      have := ConcreteCategory.congr_hom (SimplicialObject.δ_comp_σ_of_gt X (i := ⟨l, by omega⟩)
        (j := (⟨p, by omega⟩ : Fin (n + 1))) (show p < l by omega)) a.1
      rw [h₁, h₂]
      refine Eq.trans this ?_
      change X.σ _ (X.δ _ a.1) = _
      rw [a.2, σ_pt]
      rfl

/-- The family with four given members, constant after them. -/
def four (a b c d : Sphere x n) : ℕ → Sphere x n
  | 0 => a
  | 1 => b
  | 2 => c
  | 3 => d
  | _ => 1

/-- Labels on the ten pairs of five points, by rows. -/
def tenRow (c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ : Sphere x n) : ℕ → ℕ → Sphere x n
  | 0 => four c₀₁ c₀₂ c₀₃ c₀₄
  | 1 => four c₀₁ c₁₂ c₁₃ c₁₄
  | 2 => four c₀₂ c₁₂ c₂₃ c₂₄
  | 3 => four c₀₃ c₁₃ c₂₃ c₃₄
  | 4 => four c₀₄ c₁₄ c₂₄ c₃₄
  | _ => 1

/-- Labels on the ten pairs of five points. -/
def ten (c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ : Sphere x n) : ℕ → ℕ → Sphere x n
  | 0, 1 => c₀₁
  | 0, 2 => c₀₂
  | 0, 3 => c₀₃
  | 0, 4 => c₀₄
  | 1, 2 => c₁₂
  | 1, 3 => c₁₃
  | 1, 4 => c₁₄
  | 2, 3 => c₂₃
  | 2, 4 => c₂₄
  | 3, 4 => c₃₄
  | _, _ => 1

theorem row_ten (c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ : Sphere x n) (m j : ℕ) :
    row (ten c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄) m j =
      tenRow c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ m j := by
  rcases m with _ | _ | _ | _ | _ | m <;> rcases j with _ | _ | _ | _ | _ | j <;>
    simp only [row, tenRow, four] <;> try rfl
  all_goals (split_ifs <;> rfl)

/-- `Bounds.of_labels` for labels on five points. -/
theorem Bounds.of_ten [HornFilling X] {c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ : Sphere x n}
    (k : ℕ) (hk : k < n + 4) (h : ∀ m < 5, m < n + 4 → m ≠ k →
      Bounds (tenRow c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ m)) :
    Bounds (tenRow c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ k) := by
  refine (Bounds.of_labels (ten c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄) k hk
    fun m hm hmk => ?_).congr fun j _ => row_ten ..
  refine Bounds.congr (f := tenRow c₀₁ c₀₂ c₀₃ c₀₄ c₁₂ c₁₃ c₁₄ c₂₃ c₂₄ c₃₄ m) ?_
    fun j _ => (row_ten ..).symm
  by_cases h5 : m < 5
  · exact h m h5 hm hmk
  · obtain ⟨m, rfl⟩ : ∃ l, m = l + 5 := ⟨m - 5, by omega⟩
    exact bounds_one

theorem four_one : (four 1 1 1 1 : ℕ → Sphere x n) = 1 := by
  funext j
  rcases j with _ | _ | _ | _ | j <;> rfl

theorem bounds_four_one : Bounds (four 1 1 1 1 : ℕ → Sphere x n) := four_one ▸ bounds_one

theorem bounds_pair₀ (a : Sphere x n) : Bounds (four a a 1 1) :=
  (bounds_pair a 0 (by omega)).congr fun j _ => by
    rcases j with _ | _ | _ | _ | j <;> simp [four]

theorem bounds_pair₁ (a : Sphere x n) : Bounds (four 1 a a 1) :=
  (bounds_pair a 1 (by omega)).congr fun j _ => by
    rcases j with _ | _ | _ | _ | j <;> simp [four]

theorem bounds_pair₂ (a : Sphere x (n + 1)) : Bounds (four 1 1 a a) :=
  (bounds_pair a 2 (by omega)).congr fun j _ => by
    rcases j with _ | _ | _ | _ | j <;> simp [four]

/-- `c` is a product of `a` and `b`. -/
def IsProd (a b c : Sphere x n) : Prop := Bounds (four b c a 1)

namespace IsProd

variable [HornFilling X] {a b c a' b' c' : Sphere x n}

omit [HornFilling X] in
theorem one_mul (a : Sphere x n) : IsProd 1 a a := bounds_pair₀ a

omit [HornFilling X] in
theorem mul_one (a : Sphere x n) : IsProd a 1 a := bounds_pair₁ a

theorem exists_mul (a b : Sphere x n) : ∃ c, IsProd a b c := by
  obtain ⟨c, hc⟩ := exists_bounds (four b 1 a 1) 1 (by omega)
  refine ⟨c, hc.congr fun j _ => ?_⟩
  rcases j with _ | _ | _ | _ | j <;> simp [Function.update, four]

theorem exists_left_inv (a : Sphere x n) : ∃ b, IsProd b a 1 := by
  obtain ⟨c, hc⟩ := exists_bounds (four a 1 1 1) 2 (by omega)
  refine ⟨c, hc.congr fun j _ => ?_⟩
  rcases j with _ | _ | _ | _ | j <;> simp [Function.update, four]

variable {a₀₁ a₁₂ a₂₃ a₀₂ a₁₃ a₀₃ : Sphere x n}

theorem assoc (h₀₂ : IsProd a₀₁ a₁₂ a₀₂) (h₁₃ : IsProd a₁₂ a₂₃ a₁₃) (h : IsProd a₀₁ a₁₃ a₀₃) :
    IsProd a₀₂ a₂₃ a₀₃ := by
  refine Bounds.of_ten (c₀₁ := a₂₃) (c₀₂ := a₁₃) (c₀₃ := a₁₂) (c₀₄ := 1) (c₁₂ := a₀₃) (c₁₃ := a₀₂)
    (c₁₄ := 1) (c₂₃ := a₀₁) (c₂₄ := 1) (c₃₄ := 1) 1 (by omega) fun m hm _ hk => ?_
  interval_cases m
  exacts [h₁₃, absurd rfl hk, h, h₀₂, bounds_four_one]

theorem assoc' (h₀₂ : IsProd a₀₁ a₁₂ a₀₂) (h₁₃ : IsProd a₁₂ a₂₃ a₁₃) (h : IsProd a₀₂ a₂₃ a₀₃) :
    IsProd a₀₁ a₁₃ a₀₃ := by
  refine Bounds.of_ten (c₀₁ := a₂₃) (c₀₂ := a₁₃) (c₀₃ := a₁₂) (c₀₄ := 1) (c₁₂ := a₀₃) (c₁₃ := a₀₂)
    (c₁₄ := 1) (c₂₃ := a₀₁) (c₂₄ := 1) (c₃₄ := 1) 2 (by omega) fun m hm _ hk => ?_
  interval_cases m
  exacts [h₁₃, h, absurd rfl hk, h₀₂, bounds_four_one]

theorem symm (h : IsProd a 1 b) : IsProd b 1 a := assoc h (mul_one 1) (mul_one a)

theorem congr_mul (h : IsProd a b c) (hc : IsProd c 1 c') : IsProd a b c' := assoc' h (mul_one b) hc

theorem unique (h : IsProd a b c) (h' : IsProd a b c') : IsProd c 1 c' := assoc h (mul_one b) h'

theorem congr_right (h : IsProd a b c) (hb : IsProd b 1 b') : IsProd a b' c :=
  assoc' h hb (mul_one c)

theorem congr_left (h : IsProd a b c) (ha : IsProd a 1 a') : IsProd a' b c :=
  assoc ha (one_mul b) h

end IsProd

variable (x n) in
/-- Two spheres are homotopic if one is the product of the other and the constant sphere. -/
def setoid [HornFilling X] : Setoid (Sphere x n) where
  r a b := IsProd a 1 b
  iseqv := ⟨IsProd.mul_one, IsProd.symm, fun h h' => h.congr_mul h'⟩

end Sphere

/-- The homotopy group `π_(n+1)(X, x)` of a Kan complex. -/
def KanPi [HornFilling X] (x : X _⦋0⦌) (n : ℕ) : Type u := Quotient (Sphere.setoid x n)

namespace KanPi

open Sphere

variable [HornFilling X] {x : X _⦋0⦌} {n : ℕ}

/-- The class of a sphere. -/
def mk (a : Sphere x n) : KanPi x n := Quotient.mk _ a

theorem mk_surjective : Function.Surjective (mk : Sphere x n → KanPi x n) := Quotient.mk_surjective

theorem mk_eq {a b : Sphere x n} : mk a = mk b ↔ IsProd a 1 b := Quotient.eq (r := setoid x n)

noncomputable instance : Mul (KanPi x n) := ⟨Quotient.lift₂
  (fun a b => mk (IsProd.exists_mul a b).choose) fun a b a' b' ha hb => mk_eq.mpr
    (((IsProd.exists_mul a b).choose_spec.congr_left ha).congr_right hb |>.unique
      (IsProd.exists_mul a' b').choose_spec)⟩

theorem isProd_iff {a b c : Sphere x n} : IsProd a b c ↔ mk a * mk b = mk c :=
  ⟨fun h => mk_eq.mpr ((IsProd.exists_mul a b).choose_spec.unique h),
    fun h => (IsProd.exists_mul a b).choose_spec.congr_mul (mk_eq.mp h)⟩

instance : One (KanPi x n) := ⟨mk 1⟩

theorem mk_one : mk (1 : Sphere x n) = 1 := rfl

noncomputable instance : Inv (KanPi x n) :=
  ⟨fun a => mk (IsProd.exists_left_inv (Quotient.out a)).choose⟩

/-- The homotopy group is a group. -/
noncomputable instance : Group (KanPi x n) where
  mul_assoc a b c := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    obtain ⟨b, rfl⟩ := mk_surjective b
    obtain ⟨c, rfl⟩ := mk_surjective c
    obtain ⟨d, hd⟩ := IsProd.exists_mul a b
    obtain ⟨e, he⟩ := IsProd.exists_mul b c
    obtain ⟨f, hf⟩ := IsProd.exists_mul a e
    rw [isProd_iff.mp hd, isProd_iff.mp he, isProd_iff.mp hf, isProd_iff.mp (hd.assoc he hf)]
  one_mul a := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    exact isProd_iff.mp (IsProd.one_mul a)
  mul_one a := by
    obtain ⟨a, rfl⟩ := mk_surjective a
    exact isProd_iff.mp (IsProd.mul_one a)
  inv_mul_cancel a := by
    have h := isProd_iff.mp (IsProd.exists_left_inv (Quotient.out a)).choose_spec
    rwa [show mk (Quotient.out a) = a from Quotient.out_eq (s := setoid x n) a] at h

/-- A relation between three consecutive spheres. -/
theorem bounds_iff₃ {a b c : Sphere x n} : Bounds (four a b c 1) ↔ mk b = mk c * mk a :=
  isProd_iff.trans eq_comm

theorem bounds_iff₀ {a b c : Sphere x (n + 1)} :
    Bounds (four 1 a b c) ↔ mk b = mk a * mk c := by
  rw [← bounds_iff₃]
  constructor <;> intro h
  · refine Bounds.of_ten (c₀₁ := 1) (c₀₂ := 1) (c₀₃ := c) (c₀₄ := c) (c₁₂ := a) (c₁₃ := b)
      (c₁₄ := c) (c₂₃ := a) (c₂₄ := 1) (c₃₄ := 1) 3 (by omega) fun m hm _ hk => ?_
    interval_cases m
    exacts [bounds_pair₂ c, h, bounds_pair₁ a, absurd rfl hk, bounds_pair₀ c]
  · refine Bounds.of_ten (c₀₁ := 1) (c₀₂ := 1) (c₀₃ := c) (c₀₄ := c) (c₁₂ := a) (c₁₃ := b)
      (c₁₄ := c) (c₂₃ := a) (c₂₄ := 1) (c₃₄ := 1) 1 (by omega) fun m hm _ hk => ?_
    interval_cases m
    exacts [bounds_pair₂ c, absurd rfl hk, bounds_pair₁ a, h, bounds_pair₀ c]

theorem bounds_of_eq₂ {a b c : Sphere x (n + 1)} (h : mk a = mk b * mk c) :
    Bounds (four a b 1 c) := by
  obtain ⟨d, hd⟩ := mk_surjective (mk a)⁻¹
  refine Bounds.of_ten (c₀₁ := 1) (c₀₂ := d) (c₀₃ := 1) (c₀₄ := a) (c₁₂ := 1) (c₁₃ := b)
    (c₁₄ := b) (c₂₃ := a) (c₂₄ := 1) (c₃₄ := c) 4 (by omega) fun m hm _ hk => ?_
  interval_cases m
  · exact bounds_iff₀.mpr (by rw [hd, mk_one, inv_mul_cancel])
  · exact bounds_pair₂ b
  · exact bounds_iff₃.mpr (by rw [hd, mk_one, mul_inv_cancel])
  · exact bounds_iff₀.mpr h
  · exact absurd rfl hk

/-- **The homotopy groups in degrees at least `2` are commutative.** -/
theorem mul_comm' (a b : KanPi x (n + 1)) : a * b = b * a := by
  obtain ⟨a, rfl⟩ := mk_surjective a
  obtain ⟨b, rfl⟩ := mk_surjective b
  obtain ⟨d, hd⟩ : ∃ d, Bounds (four a 1 b d) := by
    obtain ⟨d, hd⟩ := exists_bounds (four a 1 b 1) 3 (by omega)
    refine ⟨d, hd.congr fun j _ => ?_⟩
    rcases j with _ | _ | _ | _ | j <;> simp [Function.update, four]
  obtain ⟨d', hd'⟩ := mk_surjective (mk d)⁻¹
  obtain ⟨e, he⟩ := mk_surjective (mk b * mk a)
  have h₁ : Bounds (four 1 a d b) := by
    refine Bounds.of_ten (c₀₁ := a) (c₀₂ := 1) (c₀₃ := 1) (c₀₄ := a) (c₁₂ := a) (c₁₃ := 1)
      (c₁₄ := 1) (c₂₃ := d) (c₂₄ := b) (c₃₄ := d) 2 (by omega) fun m hm _ hk => ?_
    interval_cases m
    · exact bounds_of_eq₂ (by rw [mk_one, one_mul])
    · exact bounds_pair₀ a
    · exact absurd rfl hk
    · exact bounds_pair₂ d
    · exact hd
  have h₂ : Bounds (four e 1 d' 1) := by
    refine Bounds.of_ten (c₀₁ := e) (c₀₂ := b) (c₀₃ := 1) (c₀₄ := a) (c₁₂ := 1) (c₁₃ := d')
      (c₁₄ := 1) (c₂₃ := 1) (c₂₄ := b) (c₃₄ := d) 1 (by omega) fun m hm _ hk => ?_
    interval_cases m
    · exact bounds_of_eq₂ he
    · exact absurd rfl hk
    · exact bounds_of_eq₂ (by rw [mk_one, one_mul])
    · exact bounds_iff₀.mpr (by rw [hd', mk_one, inv_mul_cancel])
    · exact hd
  rw [← bounds_iff₀.mp h₁, ← he, ← one_mul (mk e), ← mul_inv_cancel (mk d), mul_assoc, ← hd',
    ← bounds_iff₃.mp h₂, mk_one, mul_one]

noncomputable instance : CommGroup (KanPi x (n + 1)) := { mul_comm := mul_comm' }

end KanPi

end SSet
