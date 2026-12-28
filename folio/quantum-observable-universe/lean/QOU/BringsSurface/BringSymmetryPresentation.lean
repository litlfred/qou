import QOU.BringsSurface.BringSymmetryCharacterTable
import HeckeTemperleyLieb.SymmetricCoxeter
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Tactic.Group

/-!
# The presented symmetry group of Bring's surface is `S₅ × C₂`

Let `P = ⟨r, s, t | r⁵, s², t², (rt)², (st)², (rs)⁴, (s r³ s r²)²⟩`. We show by hand that `P` is
isomorphic to `S₅ × C₂`, so it has order `240`.

Put `a_i = r^i s r^{-i}`. The relation `(rs)⁴ = 1` says `a₁ a₂ a₃ a₄ = r`, and the last relation says
that `a_i` and `a_{i+2}` commute. Since `r a₁ = a₂ r`, the first gives `a₁ a₂ a₁ · a₃ a₄ = a₂ a₁ a₂ · a₃ a₄`,
the braid relation. So `a₂, a₃, a₄, a₅ = s` satisfy the Coxeter relations of `S₅` and generate `r` and
`s`: the subgroup of rotations is an image of `S₅`. The relations with `t` say `t r t = r⁻¹` and
`t s t = s`, so every element is `π` or `π t` with `π` a rotation, and the map to `S₅ × C₂` separates
these elements.
-/

namespace QOU.BringsSurface.SymmetryGroup

open Equiv

/-- The three generators. -/
inductive Gen | r | s | t
  deriving DecidableEq

open FreeGroup in
/-- Cook's seven relators. -/
def rels : Set (FreeGroup Gen) :=
  {of .r ^ 5, of .s ^ 2, of .t ^ 2, (of .r * of .t) ^ 2, (of .s * of .t) ^ 2, (of .r * of .s) ^ 4,
    (of .s * of .r ^ 3 * of .s * of .r ^ 2) ^ 2}

/-- The presented group. -/
abbrev P : Type := PresentedGroup rels

/-- Generators of a group that satisfy Cook's relations. -/
structure Triple (H : Type*) [Group H] where
  r : H
  s : H
  t : H
  r5 : r ^ 5 = 1
  s2 : s ^ 2 = 1
  t2 : t ^ 2 = 1
  rt : (r * t) ^ 2 = 1
  st : (s * t) ^ 2 = 1
  rs : (r * s) ^ 4 = 1
  far : (s * r ^ 3 * s * r ^ 2) ^ 2 = 1

/-- The values on the generators. -/
def Triple.val {H : Type*} [Group H] (T : Triple H) : Gen → H
  | .r => T.r
  | .s => T.s
  | .t => T.t

/-- A triple gives a homomorphism from the presented group. -/
def Triple.hom {H : Type*} [Group H] (T : Triple H) : P →* H :=
  PresentedGroup.toGroup (f := T.val) (by
    intro x hx
    simp only [rels, Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp only [map_mul, map_pow, FreeGroup.lift_apply_of, Triple.val]
    exacts [T.r5, T.s2, T.t2, T.rt, T.st, T.rs, T.far])

theorem Triple.hom_of {H : Type*} [Group H] (T : Triple H) (g : Gen) : T.hom (PresentedGroup.of g) = T.val g :=
  PresentedGroup.toGroup.of _

theorem rel_one {x : FreeGroup Gen} (hx : x ∈ rels) : PresentedGroup.mk rels x = 1 :=
  PresentedGroup.one_of_mem hx

/-- The generators of the presented group. -/
def univ : Triple P where
  r := PresentedGroup.of .r
  s := PresentedGroup.of .s
  t := PresentedGroup.of .t
  r5 := rel_one (x := FreeGroup.of .r ^ 5) (by simp [rels])
  s2 := rel_one (x := FreeGroup.of .s ^ 2) (by simp [rels])
  t2 := rel_one (x := FreeGroup.of .t ^ 2) (by simp [rels])
  rt := rel_one (x := (FreeGroup.of .r * FreeGroup.of .t) ^ 2) (by simp [rels])
  st := rel_one (x := (FreeGroup.of .s * FreeGroup.of .t) ^ 2) (by simp [rels])
  rs := rel_one (x := (FreeGroup.of .r * FreeGroup.of .s) ^ 4) (by simp [rels])
  far := rel_one (x := (FreeGroup.of .s * FreeGroup.of .r ^ 3 * FreeGroup.of .s * FreeGroup.of .r ^ 2) ^ 2)
    (by simp [rels])

/-- The three explicit elements of `S₅ × C₂`. -/
def perms : Triple G where
  r := r
  s := s
  t := t
  r5 := relations_hold.1
  s2 := relations_hold.2.1
  t2 := relations_hold.2.2.1
  rt := relations_hold.2.2.2.1
  st := relations_hold.2.2.2.2.1
  rs := relations_hold.2.2.2.2.2.1
  far := relations_hold.2.2.2.2.2.2

/-! ### The Coxeter generators -/

namespace Triple

variable {H : Type*} [Group H] (T : Triple H)

/-- `a_i = r^i s r^{-i}`. -/
def a (i : ℕ) : H := T.r ^ i * T.s * (T.r ^ i)⁻¹

theorem a_succ (i : ℕ) : T.a (i + 1) = T.r * T.a i * T.r⁻¹ := by
  simp only [a, pow_succ']; group

theorem a_add (i k : ℕ) : T.a (i + k) = T.r ^ k * T.a i * (T.r ^ k)⁻¹ := by
  simp only [a, add_comm i k, pow_add]; group

theorem a_five (i : ℕ) : T.a (i + 5) = T.a i := by
  rw [a_add, T.r5]; simp

theorem s_mul : T.s * T.s = 1 := by rw [← sq]; exact T.s2

theorem a_mul_self (i : ℕ) : T.a i * T.a i = 1 := by
  have h : T.a i * T.a i = T.r ^ i * (T.s * T.s) * (T.r ^ i)⁻¹ := by simp only [a]; group
  rw [h, T.s_mul]; simp

/-- `a₁ a₂ a₃ a₄ = r`. -/
theorem prod_a : T.a 1 * T.a 2 * T.a 3 * T.a 4 = T.r := by
  have h : (T.r * T.s) ^ 4 = T.a 1 * T.a 2 * T.a 3 * T.a 4 * T.r ^ 5 * T.r⁻¹ := by
    simp only [a, pow_succ, pow_zero, one_mul]; group
  rw [T.rs, T.r5, mul_one] at h
  exact (mul_inv_eq_one.1 h.symm)

theorem prod_shift (i : ℕ) : T.a (1 + i) * T.a (2 + i) * T.a (3 + i) * T.a (4 + i) = T.r := by
  rw [a_add, a_add, a_add, a_add]
  have h : T.r ^ i * T.a 1 * (T.r ^ i)⁻¹ * (T.r ^ i * T.a 2 * (T.r ^ i)⁻¹) * (T.r ^ i * T.a 3 * (T.r ^ i)⁻¹)
      * (T.r ^ i * T.a 4 * (T.r ^ i)⁻¹) = T.r ^ i * (T.a 1 * T.a 2 * T.a 3 * T.a 4) * (T.r ^ i)⁻¹ := by group
  rw [h, T.prod_a, ← pow_succ, pow_succ']; group

theorem comm_zero_three : T.a 0 * T.a 3 = T.a 3 * T.a 0 := by
  have h : (T.s * T.r ^ 3 * T.s * T.r ^ 2) = T.a 0 * T.a 3 * T.r ^ 5 := by simp only [a]; group
  have h1 := T.far
  rw [h, T.r5, mul_one, sq] at h1
  have e0 := T.a_mul_self 0
  have e3 := T.a_mul_self 3
  calc T.a 0 * T.a 3 = (T.a 0 * T.a 3)⁻¹ := eq_inv_of_mul_eq_one_left h1
    _ = (T.a 3)⁻¹ * (T.a 0)⁻¹ := mul_inv_rev _ _
    _ = T.a 3 * T.a 0 := by rw [inv_eq_of_mul_eq_one_left e0, inv_eq_of_mul_eq_one_left e3]

theorem comm_three (i : ℕ) : T.a i * T.a (i + 3) = T.a (i + 3) * T.a i := by
  have h := congrArg (fun x => T.r ^ i * x * (T.r ^ i)⁻¹) T.comm_zero_three
  have e0 := T.a_add 0 i
  have e3 := T.a_add 3 i
  rw [zero_add] at e0
  rw [add_comm i 3, e0, e3]
  simp only at h
  calc _ = T.r ^ i * (T.a 0 * T.a 3) * (T.r ^ i)⁻¹ := by group
    _ = _ := h
    _ = _ := by group

theorem comm_two (i : ℕ) : T.a i * T.a (i + 2) = T.a (i + 2) * T.a i := by
  have h := T.comm_three (i + 2)
  rw [show i + 2 + 3 = i + 5 by ring, a_five] at h
  exact h.symm

theorem braid_one : T.a 1 * T.a 2 * T.a 1 = T.a 2 * T.a 1 * T.a 2 := by
  have h : T.r * T.a 1 = T.a 2 * T.r := by rw [show (2 : ℕ) = 1 + 1 from rfl, a_succ T 1]; group
  have h' : (T.a 1 * T.a 2 * T.a 3 * T.a 4) * T.a 1 = T.a 2 * (T.a 1 * T.a 2 * T.a 3 * T.a 4) := by
    rw [T.prod_a]; exact h
  have c4 : T.a 4 * T.a 1 = T.a 1 * T.a 4 := (T.comm_three 1).symm
  have c3 : T.a 3 * T.a 1 = T.a 1 * T.a 3 := (T.comm_two 1).symm
  have e : (T.a 1 * T.a 2 * T.a 1) * (T.a 3 * T.a 4) = (T.a 2 * T.a 1 * T.a 2) * (T.a 3 * T.a 4) := by
    calc _ = T.a 1 * T.a 2 * (T.a 1 * T.a 3) * T.a 4 := by group
      _ = T.a 1 * T.a 2 * T.a 3 * (T.a 1 * T.a 4) := by rw [← c3]; group
      _ = (T.a 1 * T.a 2 * T.a 3 * T.a 4) * T.a 1 := by rw [← c4]; group
      _ = _ := h'
      _ = _ := by group
  exact mul_right_cancel e

theorem braid (i : ℕ) : T.a (i + 1) * T.a (i + 2) * T.a (i + 1) = T.a (i + 2) * T.a (i + 1) * T.a (i + 2) := by
  have h := congrArg (fun x => T.r ^ i * x * (T.r ^ i)⁻¹) T.braid_one
  simp only at h
  rw [add_comm i 1, add_comm i 2, a_add, a_add]
  calc _ = T.r ^ i * (T.a 1 * T.a 2 * T.a 1) * (T.r ^ i)⁻¹ := by group
    _ = _ := h
    _ = _ := by group

/-- `(x y)³ = 1` from the braid relation between involutions. -/
theorem cube_of_braid {x y : H} (hx : x * x = 1) (hy : y * y = 1) (h : x * y * x = y * x * y) : (x * y) ^ 3 = 1 := by
  calc (x * y) ^ 3 = (x * y * x) * (y * x * y) := by simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    _ = (x * y * x) * (x * y * x) := by rw [← h]
    _ = x * (y * (x * x) * y) * x := by simp only [mul_assoc]
    _ = 1 := by rw [hx, mul_one, hy, mul_one, hx]

/-- The elements `a₂, a₃, a₄, a₅` satisfy the Coxeter relations of `S₅`. -/
theorem coxeter (i j : Fin 4) : (T.a (i + 2) * T.a (j + 2)) ^ (CoxeterMatrix.Aₙ 4 i j) = 1 := by
  have h1 : ∀ k, T.a k * T.a k = 1 := T.a_mul_self
  have sq2 : ∀ k l, T.a k * T.a l = T.a l * T.a k → (T.a k * T.a l) ^ 2 = 1 := fun k l h => by
    rw [sq]; nth_rewrite 2 [h]
    rw [mul_assoc, ← mul_assoc (T.a l), h1, one_mul, h1]
  have b := T.braid
  fin_cases i <;> fin_cases j <;> simp [CoxeterMatrix.Aₙ, h1] <;>
    first
    | exact cube_of_braid (h1 _) (h1 _) (b _)
    | exact cube_of_braid (h1 _) (h1 _) (b _).symm
    | exact sq2 _ _ (T.comm_two _)
    | exact sq2 _ _ (T.comm_two _).symm
    | exact sq2 _ _ (T.comm_three _)
    | exact sq2 _ _ (T.comm_three _).symm

theorem _root_.QOU.BringsSurface.SymmetryGroup.simple_eq (i : Fin 4) :
    (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).simple i = swap i.castSucc i.succ :=
  QOU.Hecke.SymmetricCoxeter.toPerm_simple 4 i

/-- The rotations: `S₅ → H`, `(i, i+1) ↦ a_{i+2}`. -/
noncomputable def rot : Perm (Fin 5) →* H :=
  (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).lift ⟨fun i => T.a (i + 2), T.coxeter⟩

theorem rot_swap (i : Fin 4) : T.rot (swap i.castSucc i.succ) = T.a (i + 2) := by
  have h := (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).lift_apply_simple (f := fun i : Fin 4 => T.a (i + 2))
    T.coxeter i
  rwa [simple_eq] at h

theorem rot_s : T.rot (swap 3 4) = T.s := by
  have h := T.rot_swap 3
  have e : T.a ((3 : Fin 4) + 2) = T.s := by
    have := T.a_five 0
    simp only [a, pow_zero, one_mul, inv_one, mul_one] at this
    exact this
  rw [e] at h
  exact h

theorem rot_r : T.rot (finRotate 5) = T.r := by
  have e : finRotate 5 = swap (0 : Fin 4).castSucc (0 : Fin 4).succ * swap (1 : Fin 4).castSucc (1 : Fin 4).succ
      * swap (2 : Fin 4).castSucc (2 : Fin 4).succ * swap (3 : Fin 4).castSucc (3 : Fin 4).succ := by decide
  rw [e, map_mul, map_mul, map_mul, rot_swap, rot_swap, rot_swap, rot_swap]
  exact T.prod_shift 1

/-! ### The normal form `π` or `π t` -/

theorem t_mul : T.t * T.t = 1 := by rw [← sq]; exact T.t2

theorem t_r : T.t * T.r = T.r⁻¹ * T.t := by
  have h := T.rt
  rw [sq] at h
  have h1 : T.r * (T.t * T.r) * T.t = 1 := by rw [← h]; group
  have h2 : T.t * T.r = T.r⁻¹ * T.t⁻¹ := by rw [mul_eq_one_iff_eq_inv] at h1; rw [← h1]; group
  rw [h2, inv_eq_of_mul_eq_one_left T.t_mul]

theorem t_s : T.t * T.s = T.s * T.t := by
  have h := T.st
  rw [sq] at h
  have h1 : T.s * (T.t * T.s) * T.t = 1 := by rw [← h]; group
  have h2 : T.t * T.s = T.s⁻¹ * T.t⁻¹ := by rw [mul_eq_one_iff_eq_inv] at h1; rw [← h1]; group
  rw [h2, inv_eq_of_mul_eq_one_left T.t_mul, inv_eq_of_mul_eq_one_left T.s_mul]

/-- The elements `π` and `π t`. -/
def Normal (x : H) : Prop := ∃ p : Perm (Fin 5), x = T.rot p ∨ x = T.rot p * T.t

theorem normal_mul_r {x : H} (h : T.Normal x) : T.Normal (x * T.r) := by
  obtain ⟨p, rfl | rfl⟩ := h
  · exact ⟨p * finRotate 5, Or.inl (by rw [map_mul, rot_r])⟩
  · exact ⟨p * (finRotate 5)⁻¹, Or.inr (by rw [map_mul, map_inv, rot_r, mul_assoc, t_r, mul_assoc])⟩

theorem normal_mul_s {x : H} (h : T.Normal x) : T.Normal (x * T.s) := by
  obtain ⟨p, rfl | rfl⟩ := h
  · exact ⟨p * swap 3 4, Or.inl (by rw [map_mul, rot_s])⟩
  · exact ⟨p * swap 3 4, Or.inr (by rw [map_mul, rot_s, mul_assoc, t_s, mul_assoc])⟩

theorem normal_mul_t {x : H} (h : T.Normal x) : T.Normal (x * T.t) := by
  obtain ⟨p, rfl | rfl⟩ := h
  · exact ⟨p, Or.inr rfl⟩
  · exact ⟨p, Or.inl (by rw [mul_assoc, t_mul, mul_one])⟩

end Triple

/-- Every element of the presented group is `π` or `π t`. -/
theorem normal (x : P) : univ.Normal x := by
  have hx : x ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := rels))) := by
    rw [PresentedGroup.closure_range_of]; trivial
  have hr : (univ.r)⁻¹ = univ.r * univ.r * univ.r * univ.r := by
    refine inv_eq_of_mul_eq_one_left ?_
    rw [← univ.r5]; simp only [pow_succ, pow_zero, one_mul]
  induction hx using Subgroup.closure_induction_right with
  | one => exact ⟨1, Or.inl (map_one _).symm⟩
  | mul_right x _ y hy ih =>
    obtain ⟨g, rfl⟩ := hy
    cases g
    · exact univ.normal_mul_r ih
    · exact univ.normal_mul_s ih
    · exact univ.normal_mul_t ih
  | mul_inv_cancel x _ y hy ih =>
    obtain ⟨g, rfl⟩ := hy
    cases g
    · change univ.Normal (x * (univ.r)⁻¹)
      rw [hr, ← mul_assoc, ← mul_assoc, ← mul_assoc]
      exact univ.normal_mul_r (univ.normal_mul_r (univ.normal_mul_r (univ.normal_mul_r ih)))
    · change univ.Normal (x * (univ.s)⁻¹)
      rw [inv_eq_of_mul_eq_one_left univ.s_mul]; exact univ.normal_mul_s ih
    · change univ.Normal (x * (univ.t)⁻¹)
      rw [inv_eq_of_mul_eq_one_left univ.t_mul]; exact univ.normal_mul_t ih

/-- The map to `S₅ × C₂` is the identity on the rotations. -/
theorem hom_rot (p : Perm (Fin 5)) : perms.hom (univ.rot p) = (p, 1) := by
  have hc : (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).lift ⟨_, univ.coxeter⟩ = univ.rot := rfl
  have h : perms.hom.comp univ.rot = MonoidHom.inl _ _ := by
    refine (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).ext_simple fun i => ?_
    rw [simple_eq, MonoidHom.comp_apply]
    change perms.hom (univ.rot (swap i.castSucc i.succ)) = _
    rw [Triple.rot_swap, Triple.a, map_mul, map_mul, map_inv, map_pow]
    change (perms.hom (PresentedGroup.of .r)) ^ (_ : ℕ) * perms.hom (PresentedGroup.of .s) *
      ((perms.hom (PresentedGroup.of .r)) ^ (_ : ℕ))⁻¹ = _
    rw [Triple.hom_of, Triple.hom_of]
    revert i; decide
  exact DFunLike.congr_fun h p

theorem hom_injective : Function.Injective perms.hom := by
  have ht : perms.hom univ.t = t := Triple.hom_of _ .t
  refine (injective_iff_map_eq_one _).2 fun x hx => ?_
  obtain ⟨p, rfl | rfl⟩ := normal x
  · rw [hom_rot] at hx
    rw [show p = 1 from congrArg Prod.fst hx, map_one]
  · rw [map_mul, hom_rot, ht] at hx
    have h2 : (1 : Multiplicative (ZMod 2)) * t.2 = 1 := congrArg Prod.snd hx
    exact absurd h2 (by decide)

theorem hom_surjective : Function.Surjective perms.hom := by
  have ht : perms.hom univ.t = t := Triple.hom_of _ .t
  rintro ⟨p, e⟩
  by_cases he : e = 1
  · exact ⟨univ.rot p, by rw [hom_rot, he]⟩
  · refine ⟨univ.rot (p * t.1⁻¹) * univ.t, ?_⟩
    rw [map_mul, hom_rot, ht]
    refine Prod.ext (by simp) ?_
    change 1 * t.2 = e
    revert he; revert e; decide

/-- **The presented group is `S₅ × C₂`**, with `r`, `s`, `t` going to the three explicit elements. -/
noncomputable def presentedEquiv : P ≃* G := MulEquiv.ofBijective perms.hom ⟨hom_injective, hom_surjective⟩

theorem presentedEquiv_of (g : Gen) : presentedEquiv (PresentedGroup.of g) = perms.val g := Triple.hom_of _ g

end QOU.BringsSurface.SymmetryGroup
