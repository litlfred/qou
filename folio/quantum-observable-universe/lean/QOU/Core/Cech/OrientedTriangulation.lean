import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import QOU.Core.Cech.TriSurface

/-!
# Oriented triangulations of closed surfaces, and discrete Gauss–Bonnet

An `OrientedTriangulation` is a closed connected oriented triangulated surface given only by its
combinatorics: the vertices of each face, and the permutation that matches each side of a face
with the neighbouring side. The axioms say that it is a simplicial complex whose vertex links are
single cycles.

* `toTriSurface`, `valid`: its finite tables satisfy every hypothesis of `TriSurface.Valid`, so
  the realised surface, its open-star cover and its tangent cocycle are available for it.
* `sum_faceChernInt`: the face integers add up to `V − E + F`.

In a face, each corner at a vertex of degree `d` turns by `1/d` of a circle. So the turns of one
face differ from a whole number of circles only by its cone angles, and summed over the surface
the edge terms cancel in pairs.

No `sorry`, no axiom, no empirical input.

-- Ref: [milnor-stasheff1974] Cor. 11.12, surface case (bean qou-n0wz)
-/

set_option autoImplicit false

namespace CentralExtension.Cech

open Equiv Equiv.Perm Finset

/-- Next dart around a face: `(f, i) ↦ (f, i + 1)`. -/
def faceRot (nF : ℕ) : Perm (Fin nF × Fin 3) := Equiv.prodCongr (Equiv.refl _) (Equiv.addRight 1)

/-- A closed connected oriented triangulated surface. A dart `(f, i)` is the side of the face `f`
that leaves its `i`-th corner; `vert` is its first vertex and `rev` the same edge read backwards,
in the neighbouring face. -/
structure OrientedTriangulation (nV nF : ℕ) where
  /-- First vertex of a dart. -/
  vert : Fin nF × Fin 3 → Fin nV
  /-- The reversed dart. -/
  rev : Perm (Fin nF × Fin 3)
  rev_rev : ∀ d, rev (rev d) = d
  vert_rev : ∀ d, vert (rev d) = vert (faceRot nF d)
  /-- The corners of a face are three different vertices. -/
  corner_inj : ∀ f, Function.Injective fun i => vert (f, i)
  /-- A face is determined by its vertices. -/
  face_ext : ∀ f g, (∀ i, ∃ j, vert (f, i) = vert (g, j)) → f = g
  /-- A dart is determined by its two ends. -/
  dart_ext : ∀ d d', vert d = vert d' → vert (faceRot nF d) = vert (faceRot nF d') → d = d'
  /-- The darts leaving a vertex form one cycle of the rotation `d ↦ rev (faceRot⁻¹ d)`. -/
  link : ∀ d d', vert d = vert d' → (rev * (faceRot nF)⁻¹).SameCycle d d'
  vert_surj : Function.Surjective vert
  /-- Any two faces are joined by a chain of neighbouring faces. -/
  conn : ∀ f g, Relation.ReflTransGen (fun f g => ∃ i, (rev (f, i)).1 = g) f g

namespace OrientedTriangulation

variable {nV nF : ℕ} (T : OrientedTriangulation nV nF)

/-- Second vertex of a dart. -/
def tgt (d : Fin nF × Fin 3) : Fin nV := T.vert (faceRot nF d)

/-- Rotation around the first vertex. -/
def rot : Perm (Fin nF × Fin 3) := T.rev * (faceRot nF)⁻¹

theorem tgt_rev (d : Fin nF × Fin 3) : T.tgt (T.rev d) = T.vert d := by
  rw [tgt, ← T.vert_rev, T.rev_rev]

theorem vert_ne_tgt (d : Fin nF × Fin 3) : T.vert d ≠ T.tgt d := fun h => by
  have := T.corner_inj d.1 (a₁ := d.2) (a₂ := d.2 + 1) h
  revert this; generalize d.2 = i; revert i; decide

theorem rev_ne (d : Fin nF × Fin 3) : T.rev d ≠ d := fun h =>
  T.vert_ne_tgt d (by rw [← T.tgt_rev d, h, tgt])

theorem vert_rot (d : Fin nF × Fin 3) : T.vert (T.rot d) = T.vert d := by
  rw [rot, Perm.mul_apply, T.vert_rev, Perm.inv_def, Equiv.apply_symm_apply]

/-! ### Edges -/

/-- An edge, as the dart that goes from the smaller to the larger vertex. -/
abbrev Edge := {d : Fin nF × Fin 3 // T.vert d < T.tgt d}

/-- The number of edges. -/
def nE : ℕ := Fintype.card T.Edge

/-- Each edge has two darts and each face three. -/
theorem three_mul_faces : 3 * nF = 2 * T.nE := by
  have e : {d : Fin nF × Fin 3 // ¬ T.vert d < T.tgt d} ≃ T.Edge :=
    { toFun := fun d => ⟨T.rev d.1, by
        rw [T.tgt_rev, T.vert_rev]
        exact lt_of_le_of_ne (not_lt.1 d.2) (T.vert_ne_tgt d.1).symm⟩
      invFun := fun d => ⟨T.rev d.1, by
        rw [T.tgt_rev, T.vert_rev]; exact not_lt.2 d.2.le⟩
      left_inv := fun d => Subtype.ext (T.rev_rev _)
      right_inv := fun d => Subtype.ext (T.rev_rev _) }
  have h := Fintype.card_subtype_compl (fun d : Fin nF × Fin 3 => T.vert d < T.tgt d)
  have hle := Fintype.card_subtype_le (fun d : Fin nF × Fin 3 => T.vert d < T.tgt d)
  rw [Fintype.card_congr e] at h
  simp only [Fintype.card_prod, Fintype.card_fin] at h hle
  have h' : T.nE = nF * 3 - T.nE := h
  have hle' : T.nE ≤ nF * 3 := hle
  omega

/-! ### Degrees and ranks -/

/-- Degree of a vertex: the number of darts that leave it. -/
def deg (u : Fin nV) : ℕ := #{d | T.vert d = u}

theorem deg_pos (u : Fin nV) : 0 < T.deg u := by
  obtain ⟨d, rfl⟩ := T.vert_surj u
  exact card_pos.2 ⟨d, by simp⟩

theorem deg_vert (d : Fin nF × Fin 3) : T.deg (T.vert d) = #{y | T.rot.SameCycle d y} := by
  refine congrArg card (filter_congr fun y hy => ⟨fun h => T.link _ _ h.symm, ?_⟩)
  clear hy
  rintro ⟨k, rfl⟩
  induction k using Int.induction_on with
  | zero => rfl
  | succ n ih => rw [add_comm, zpow_add, zpow_one, Perm.mul_apply, T.vert_rot, ih]
  | pred n ih =>
    rw [← ih, sub_eq_neg_add, zpow_add, zpow_neg_one, Perm.mul_apply, ← T.vert_rot (T.rot⁻¹ _),
      Perm.inv_def, Equiv.apply_symm_apply]
theorem card_cycle_eq_minimalPeriod {α : Type*} [Fintype α] [DecidableEq α] (π : Perm α) (d : α) :
    #{y | π.SameCycle d y} = Function.minimalPeriod π d := by
  rw [← card_range (Function.minimalPeriod π d)]
  have hpos : 0 < Function.minimalPeriod π d := by
    refine Function.IsPeriodicPt.minimalPeriod_pos (orderOf_pos π) ?_
    rw [Function.IsPeriodicPt, Function.IsFixedPt, Perm.iterate_eq_pow, pow_orderOf_eq_one,
      Perm.one_apply]
  refine (card_bij (fun k _ => π^[k] d) ?_ ?_ ?_).symm
  · intro k _
    simp only [mem_filter, mem_univ, true_and, Perm.iterate_eq_pow]
    exact ⟨k, by rw [zpow_natCast]⟩
  · intro a ha b hb hab
    exact Function.iterate_injOn_Iio_minimalPeriod (by simpa using ha) (by simpa using hb) hab
  · intro y hy
    simp only [mem_filter, mem_univ, true_and] at hy
    obtain ⟨k, rfl⟩ := hy.exists_nat_pow_eq
    refine ⟨k % Function.minimalPeriod π d, mem_range.2 (Nat.mod_lt _ hpos), ?_⟩
    change π^[k % Function.minimalPeriod π d] d = _
    rw [Function.iterate_mod_minimalPeriod_eq, Perm.iterate_eq_pow]

theorem deg_dvd_of_rot_pow (d : Fin nF × Fin 3) {n : ℕ} (h : (T.rot ^ n) d = d) :
    T.deg (T.vert d) ∣ n := by
  rw [T.deg_vert, card_cycle_eq_minimalPeriod]
  refine Function.IsPeriodicPt.minimalPeriod_dvd ?_
  rw [Function.IsPeriodicPt, Function.IsFixedPt, Perm.iterate_eq_pow, h]

theorem vert_rot_pow (d : Fin nF × Fin 3) (n : ℕ) : T.vert ((T.rot ^ n) d) = T.vert d := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Perm.mul_apply, T.vert_rot, ih]

theorem deg_dvd_sub (d : Fin nF × Fin 3) {m n : ℕ} (h : (T.rot ^ m) d = (T.rot ^ n) d) :
    (T.deg (T.vert d) : ℤ) ∣ m - n := by
  wlog hmn : n ≤ m generalizing m n
  · rw [dvd_sub_comm]; exact this h.symm (le_of_not_ge hmn)
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn
  rw [pow_add, Perm.mul_apply] at h
  have := T.deg_dvd_of_rot_pow d ((T.rot ^ n).injective h)
  push_cast
  rw [add_sub_cancel_left]
  exact_mod_cast this

/-- A chosen dart that leaves the vertex `u`. -/
noncomputable def base (u : Fin nV) : Fin nF × Fin 3 := (T.vert_surj u).choose

theorem vert_base (u : Fin nV) : T.vert (T.base u) = u := (T.vert_surj u).choose_spec

theorem exists_rank (d : Fin nF × Fin 3) : ∃ n : ℕ, (T.rot ^ n) (T.base (T.vert d)) = d :=
  (T.link _ _ (T.vert_base _)).exists_nat_pow_eq

/-- Position of a dart in the rotation around its first vertex, from the chosen dart. -/
noncomputable def rank (d : Fin nF × Fin 3) : ℕ := (T.exists_rank d).choose

theorem rot_pow_rank (d : Fin nF × Fin 3) : (T.rot ^ T.rank d) (T.base (T.vert d)) = d :=
  (T.exists_rank d).choose_spec

theorem rank_rot (d : Fin nF × Fin 3) :
    (T.deg (T.vert d) : ℤ) ∣ T.rank (T.rot d) - T.rank d - 1 := by
  have h1 := T.rot_pow_rank d
  have h2 := T.rot_pow_rank (T.rot d)
  rw [T.vert_rot] at h2
  have h3 := T.deg_dvd_sub (T.base (T.vert d)) (m := T.rank (T.rot d)) (n := T.rank d + 1) (by
    rw [pow_succ', Perm.mul_apply, h1, h2])
  rw [T.vert_base] at h3
  push_cast at h3
  rwa [← sub_sub] at h3

/-! ### Tables indexed by pairs of vertices -/

/-- The value of `F` on the dart from `u` to `v`, or `z` if there is none. -/
noncomputable def onDart {β : Type*} (F : Fin nF × Fin 3 → β) (z : β) (u v : Fin nV) : β :=
  Function.extend (fun d => (T.vert d, T.tgt d)) F (fun _ => z) (u, v)

theorem onDart_apply {β : Type*} (F : Fin nF × Fin 3 → β) (z : β) (d : Fin nF × Fin 3) :
    T.onDart F z (T.vert d) (T.tgt d) = F d :=
  Function.Injective.extend_apply (f := fun d => (T.vert d, T.tgt d))
    (fun a b h => T.dart_ext a b (Prod.ext_iff.1 h).1 (Prod.ext_iff.1 h).2) F (fun _ => z) d

theorem onDart_rev {β : Type*} (F : Fin nF × Fin 3 → β) (z : β) (d : Fin nF × Fin 3) :
    T.onDart F z (T.tgt d) (T.vert d) = F (T.rev d) := by
  rw [← T.onDart_apply F z (T.rev d), T.tgt_rev, T.vert_rev, tgt]

theorem onDart_of_not {β : Type*} (F : Fin nF × Fin 3 → β) (z : β) {u v : Fin nV}
    (h : ¬ ∃ d, T.vert d = u ∧ T.tgt d = v) : T.onDart F z u v = z :=
  Function.extend_apply' _ _ _ fun ⟨d, hd⟩ => h ⟨d, (Prod.ext_iff.1 hd).1, (Prod.ext_iff.1 hd).2⟩

/-- Edges numbered by `Fin nE`. -/
noncomputable def edge : Fin T.nE ≃ T.Edge := (Fintype.equivFin T.Edge).symm

/-- The product of the vertex degrees. -/
def degProd : ℤ := ∏ u, (T.deg u : ℤ)

theorem degProd_pos : 0 < T.degProd := prod_pos fun u _ => by exact_mod_cast T.deg_pos u

theorem deg_dvd_degProd (u : Fin nV) : (T.deg u : ℤ) ∣ T.degProd :=
  dvd_prod_of_mem _ (mem_univ u)

/-! ### The tables of a surface -/

/-- The dart that carries the edge `e`, from its smaller to its larger vertex. -/
noncomputable def edgeDart (e : Fin T.nE) : Fin nF × Fin 3 := (T.edge e).1

/-- Third vertex of the face to the left of a dart. -/
def third (d : Fin nF × Fin 3) : Fin nV := T.vert (faceRot nF (faceRot nF d))

/-- The tables of a triangulation, before the edge paths and the Chern integers are filled in. -/
noncomputable def tables : TriSurface nV T.nE nF where
  fA f := T.vert (f, 0)
  fB f := T.vert (f, 1)
  fC f := T.vert (f, 2)
  eA e := T.vert (T.edgeDart e)
  eB e := T.tgt (T.edgeDart e)
  paths _ := []
  vertDeg := T.deg
  linkRank := T.onDart T.rank 0
  oppPos u v := T.onDart T.third u u v
  isAdj u v := decide (∃ d, T.vert d = u ∧ T.tgt d = v)
  faceChernInt _ := 0
  scale := 6 * T.degProd

theorem edgeDart_surj (d : Fin nF × Fin 3) :
    ∃ e, T.edgeDart e = d ∨ T.rev (T.edgeDart e) = d := by
  by_cases h : T.vert d < T.tgt d
  · exact ⟨T.edge.symm ⟨d, h⟩, .inl (by simp [edgeDart])⟩
  · refine ⟨T.edge.symm ⟨T.rev d, ?_⟩, .inr (by simp [edgeDart, T.rev_rev])⟩
    rw [T.tgt_rev, T.vert_rev]
    exact lt_of_le_of_ne (not_lt.1 h) (T.vert_ne_tgt d).symm

theorem edgeDart_lt (e : Fin T.nE) : T.vert (T.edgeDart e) < T.tgt (T.edgeDart e) := (T.edge e).2

theorem edgeDart_inj : Function.Injective T.edgeDart := fun _ _ h =>
  T.edge.injective (Subtype.ext h)

theorem edgeDart_ne_rev (e e' : Fin T.nE) : T.edgeDart e ≠ T.rev (T.edgeDart e') := fun h => by
  have h1 := T.edgeDart_lt e
  rw [h, T.tgt_rev, T.vert_rev] at h1
  exact lt_asymm h1 (T.edgeDart_lt e')

theorem inc_dart (d : Fin nF × Fin 3) (e : Fin T.nE) :
    T.tables.inc (T.vert d) (T.tgt d) e =
      (if d = T.edgeDart e then 1 else 0) - if d = T.rev (T.edgeDart e) then 1 else 0 := by
  have h1 : (T.vert d = T.tables.eA e ∧ T.tgt d = T.tables.eB e) ↔ d = T.edgeDart e :=
    ⟨fun h => T.dart_ext _ _ h.1 h.2, fun h => by rw [h]; exact ⟨rfl, rfl⟩⟩
  have h2 : (T.tgt d = T.tables.eA e ∧ T.vert d = T.tables.eB e) ↔ d = T.rev (T.edgeDart e) :=
    ⟨fun h => T.dart_ext _ _ (by rw [T.vert_rev]; exact h.2)
      (h.1.trans (T.tgt_rev _).symm), fun h => by
        rw [h, T.tgt_rev, T.vert_rev]; exact ⟨rfl, rfl⟩⟩
  have h3 := T.edgeDart_ne_rev e e
  unfold TriSurface.inc
  simp only [h1, h2]
  by_cases h : d = T.edgeDart e
  · subst h; simp [h3]
  · simp [h]; split_ifs <;> rfl

theorem tgt_zero (f : Fin nF) : T.tgt (f, 0) = T.vert (f, 1) := rfl
theorem tgt_one (f : Fin nF) : T.tgt (f, 1) = T.vert (f, 2) := rfl
theorem tgt_two (f : Fin nF) : T.tgt (f, 2) = T.vert (f, 0) := rfl

theorem inc_rev (d : Fin nF × Fin 3) (e : Fin T.nE) :
    T.tables.inc (T.tgt d) (T.vert d) e = - T.tables.inc (T.vert d) (T.tgt d) e := by
  have h := T.inc_dart (T.rev d) e
  have e1 : T.rev d = T.edgeDart e ↔ d = T.rev (T.edgeDart e) :=
    ⟨fun h => by rw [← h, T.rev_rev], fun h => by rw [h, T.rev_rev]⟩
  have e2 : T.rev d = T.rev (T.edgeDart e) ↔ d = T.edgeDart e := T.rev.injective.eq_iff
  rw [T.tgt_rev, T.vert_rev] at h
  simp only [e1, e2] at h
  rw [T.inc_dart d e, neg_sub, ← h]
  rfl

theorem D_eq (f : Fin nF) (e : Fin T.nE) :
    T.tables.D f e = (if f = (T.edgeDart e).1 then 1 else 0) -
      if f = (T.rev (T.edgeDart e)).1 then 1 else 0 := by
  have key : ∀ d : Fin nF × Fin 3,
      (∑ i : Fin 3, if (f, i) = d then (1 : ℤ) else 0) = if f = d.1 then 1 else 0 := by
    rintro ⟨g, j⟩
    by_cases h : f = g <;> simp [h]
  have hD : T.tables.D f e = ∑ i : Fin 3, T.tables.inc (T.vert (f, i)) (T.tgt (f, i)) e := by
    rw [Fin.sum_univ_three]
    have h := T.inc_rev (f, 2) e
    rw [T.tgt_two] at h
    change _ + _ - T.tables.inc (T.vert (f, 0)) (T.vert (f, 2)) e = _
    rw [h, sub_neg_eq_add]
    rfl
  rw [hD, sum_congr rfl fun i _ => T.inc_dart (f, i) e, sum_sub_distrib, key, key]

theorem side_sq (d : Fin nF × Fin 3) :
    ∑ e, T.tables.inc (T.vert d) (T.tgt d) e ^ 2 = 1 := by
  obtain ⟨e, he⟩ := T.edgeDart_surj d
  rw [sum_eq_single e, T.inc_dart]
  · obtain rfl | rfl := he
    · simp [T.edgeDart_ne_rev e e]
    · simp [(T.edgeDart_ne_rev e e).symm]
  · intro e' _ hne
    rw [T.inc_dart]
    obtain rfl | rfl := he
    · simp [T.edgeDart_ne_rev e e', T.edgeDart_inj.eq_iff, hne.symm]
    · simp [(T.edgeDart_ne_rev e' e).symm, T.edgeDart_inj.eq_iff, hne.symm]
  · simp

/-- Crossing one edge moves the face by one step. -/
theorem exists_step (f g : Fin nF) (h : ∃ i, (T.rev (f, i)).1 = g) :
    ∃ p : Fin T.nE × ℤ, ∀ f', p.2 * T.tables.D f' p.1 =
      (if f' = g then 1 else 0) - if f' = f then 1 else 0 := by
  obtain ⟨i, rfl⟩ := h
  obtain ⟨e, he | he⟩ := T.edgeDart_surj (f, i)
  · exact ⟨(e, -1), fun f' => by rw [T.D_eq, he]; ring⟩
  · refine ⟨(e, 1), fun f' => ?_⟩
    rw [T.D_eq, he, ← he, T.rev_rev, he]; ring

theorem exists_path [NeZero nF] (g : Fin nF) : ∃ L : List (Fin T.nE × ℤ), ∀ f,
    (L.map fun p => p.2 * T.tables.D f p.1).sum =
      (if f = g then 1 else 0) - if f = 0 then 1 else 0 := by
  induction T.conn 0 g with
  | refl => exact ⟨[], fun f => by simp⟩
  | tail _ h ih =>
    obtain ⟨L, hL⟩ := ih
    obtain ⟨p, hp⟩ := T.exists_step _ _ h
    exact ⟨p :: L, fun f => by rw [List.map_cons, List.sum_cons, hL, hp]; ring⟩

/-- Left side of the face identity. -/
noncomputable def faceTurn (f : Fin nF) : ℤ :=
  (T.tables.scaledEdgeBase (T.vert (f, 0)) (T.vert (f, 1)) +
      T.tables.scaledEdgeBase (T.vert (f, 1)) (T.vert (f, 2)) -
      T.tables.scaledEdgeBase (T.vert (f, 0)) (T.vert (f, 2))) +
    T.tables.scaledConeDefect (T.vert (f, 0)) + T.tables.scaledConeDefect (T.vert (f, 1)) +
    T.tables.scaledConeDefect (T.vert (f, 2))

theorem scaledEdgeBase_dart (d : Fin nF × Fin 3) :
    T.tables.scaledEdgeBase (T.vert d) (T.tgt d) =
      6 * T.degProd / T.deg (T.vert d) * T.rank d -
        6 * T.degProd / T.deg (T.tgt d) * T.rank (T.rev d) +
        if T.vert d < T.tgt d then 3 * T.degProd else -(3 * T.degProd) := by
  have h : T.tables.isAdj (T.vert d) (T.tgt d) = true := decide_eq_true ⟨d, rfl, rfl⟩
  have h2 : T.tables.scale / 2 = 3 * T.degProd := by
    change 6 * T.degProd / 2 = _; omega
  rw [TriSurface.scaledEdgeBase, if_pos h, h2]
  change _ / _ * ((T.onDart T.rank 0 _ _ : ℕ) : ℤ) - _ / _ * ((T.onDart T.rank 0 _ _ : ℕ) : ℤ) + _ = _
  rw [T.onDart_apply, T.onDart_rev]
  rfl

theorem isAdj_iff (u v : Fin nV) :
    T.tables.isAdj u v = true ↔ ∃ d, T.vert d = u ∧ T.tgt d = v := decide_eq_true_iff

theorem isAdj_symm (u v : Fin nV) : T.tables.isAdj v u = T.tables.isAdj u v := by
  rw [Bool.eq_iff_iff, T.isAdj_iff, T.isAdj_iff]
  constructor <;> rintro ⟨d, rfl, rfl⟩ <;> exact ⟨T.rev d, T.vert_rev d, T.tgt_rev d⟩

theorem isAdj_ne (u v : Fin nV) (h : T.tables.isAdj u v = true) : u ≠ v := by
  obtain ⟨d, rfl, rfl⟩ := (T.isAdj_iff u v).1 h
  exact T.vert_ne_tgt d

theorem scaledEdgeBase_antisymm (u v : Fin nV) :
    T.tables.scaledEdgeBase v u = - T.tables.scaledEdgeBase u v := by
  unfold TriSurface.scaledEdgeBase
  rw [T.isAdj_symm]
  split_ifs with h h1 h2 h2
  · exact absurd h1 (lt_asymm h2)
  · ring
  · ring
  · exact absurd (le_antisymm (not_lt.1 h1) (not_lt.1 h2)) (T.isAdj_ne _ _ h)
  · rfl

/-- One corner of a face turns by a whole number of circles, up to its cone angle. -/
theorem corner_dvd (d d' : Fin nF × Fin 3) (h : T.rot d = d') :
    6 * T.degProd ∣ 6 * T.degProd / T.deg (T.vert d) * ((T.rank d : ℤ) - T.rank d' + 1) := by
  obtain ⟨k, hk⟩ := T.rank_rot d
  obtain ⟨m, hm⟩ := (T.deg_dvd_degProd (T.vert d)).mul_left 6
  have h0 : (T.deg (T.vert d) : ℤ) ≠ 0 := by exact_mod_cast (T.deg_pos _).ne'
  rw [hm, Int.mul_ediv_cancel_left _ h0]
  refine ⟨-k, ?_⟩
  rw [h] at hk
  linear_combination (-m) * hk

theorem scale_dvd_faceTurn (f : Fin nF) : 6 * T.degProd ∣ T.faceTurn f := by
  have r0 : T.rot (f, 0) = T.rev (f, 2) := by
    rw [rot, Perm.mul_apply]; congr 1
  have r1 : T.rot (f, 1) = T.rev (f, 0) := by
    rw [rot, Perm.mul_apply]; congr 1
  have r2 : T.rot (f, 2) = T.rev (f, 1) := by
    rw [rot, Perm.mul_apply]; congr 1
  have c0 := T.corner_dvd _ _ r0
  have c1 := T.corner_dvd _ _ r1
  have c2 := T.corner_dvd _ _ r2
  have e0 := T.scaledEdgeBase_dart (f, 0)
  have e1 := T.scaledEdgeBase_dart (f, 1)
  have e2 := T.scaledEdgeBase_dart (f, 2)
  rw [T.tgt_zero] at e0
  rw [T.tgt_one] at e1
  rw [T.tgt_two, T.scaledEdgeBase_antisymm] at e2
  have hc : ∀ u, T.tables.scaledConeDefect u = 6 * T.degProd / T.deg u - T.degProd := by
    intro u
    change 6 * T.degProd / _ - 6 * T.degProd / 6 = _
    rw [Int.mul_ediv_cancel_left _ (by norm_num : (6 : ℤ) ≠ 0)]
    rfl
  have s : ∀ p : Prop, ∀ _ : Decidable p, ∃ k : ℤ,
      (if p then 3 * T.degProd else -(3 * T.degProd)) = 3 * T.degProd * (2 * k + 1) := by
    intro p _
    split_ifs
    · exact ⟨0, by ring⟩
    · exact ⟨-1, by ring⟩
  obtain ⟨k0, h0⟩ := s (T.vert (f, 0) < T.vert (f, 1)) inferInstance
  obtain ⟨k1, h1⟩ := s (T.vert (f, 1) < T.vert (f, 2)) inferInstance
  obtain ⟨k2, h2⟩ := s (T.vert (f, 2) < T.vert (f, 0)) inferInstance
  rw [h0] at e0
  rw [h1] at e1
  rw [h2] at e2
  have : T.faceTurn f =
      6 * T.degProd / T.deg (T.vert (f, 0)) * ((T.rank (f, 0) : ℤ) - T.rank (T.rev (f, 2)) + 1) +
      6 * T.degProd / T.deg (T.vert (f, 1)) * ((T.rank (f, 1) : ℤ) - T.rank (T.rev (f, 0)) + 1) +
      6 * T.degProd / T.deg (T.vert (f, 2)) * ((T.rank (f, 2) : ℤ) - T.rank (T.rev (f, 1)) + 1) +
      6 * T.degProd * (k0 + k1 + k2 + 1) := by
    unfold faceTurn
    rw [hc, hc, hc]
    linear_combination e0 + e1 + e2
  rw [this]
  exact dvd_add (dvd_add (dvd_add c0 c1) c2) (dvd_mul_right _ _)

/-- The finite tables of an oriented triangulation. -/
noncomputable def toTriSurface [NeZero nF] : TriSurface nV T.nE nF :=
  { T.tables with
    paths := fun g => (T.exists_path g).choose
    faceChernInt := fun f => T.faceTurn f / (6 * T.degProd) }

theorem mem_face_iff (f : Fin nF) (u : Fin nV) :
    u ∈ T.tables.face f ↔ ∃ i, T.vert (f, i) = u := by
  change u ∈ ({T.vert (f, 0), T.vert (f, 1), T.vert (f, 2)} : Finset _) ↔ _
  simp only [mem_insert, mem_singleton]
  constructor
  · rintro (rfl | rfl | rfl)
    exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]
  · rintro ⟨i, rfl⟩
    revert i
    simp [Fin.forall_fin_succ]

theorem face_eq_of_subset (f g : Fin nF) (h : T.tables.face f ⊆ T.tables.face g) : f = g :=
  T.face_ext f g fun i => by
    obtain ⟨j, hj⟩ := (T.mem_face_iff g _).1 (h ((T.mem_face_iff f _).2 ⟨i, rfl⟩))
    exact ⟨j, hj.symm⟩

theorem third_rev_not_mem (d : Fin nF × Fin 3) : T.third (T.rev d) ∉ T.tables.face d.1 := by
  intro h
  obtain ⟨f, i⟩ := d
  rcases hr : T.rev (f, i) with ⟨g, j⟩
  have v0 : T.vert (g, j) = T.vert (f, i + 1) := by rw [← hr, T.vert_rev]; rfl
  have v1 : T.vert (g, j + 1) = T.vert (f, i) := by
    have := T.tgt_rev (f, i); rw [hr] at this; exact this
  rw [hr] at h
  obtain ⟨k, hk⟩ := (T.mem_face_iff f _).1 h
  have hgf : g = f := T.face_ext g f fun l => by
    have : l = j ∨ l = j + 1 ∨ l = j + 1 + 1 :=
      (by decide : ∀ l j : Fin 3, l = j ∨ l = j + 1 ∨ l = j + 1 + 1) l j
    obtain rfl | rfl | rfl := this
    · exact ⟨_, v0⟩
    · exact ⟨_, v1⟩
    · exact ⟨k, hk.symm⟩
  subst hgf
  have a := T.corner_inj g v0
  have b := T.corner_inj g v1
  exact (by decide : ∀ i j : Fin 3, j = i + 1 → j + 1 = i → False) i j a b

instance valid [NeZero nF] : T.toTriSurface.Valid where
  scale_ne_zero := (mul_pos (by norm_num) T.degProd_pos).ne'
  cert f g := (T.exists_path g).choose_spec f
  colD e := by
    change ∑ f, T.tables.D f e = 0
    simp [T.D_eq, sum_sub_distrib]
  edge_ne e := (T.edgeDart_lt e).ne
  side_sq f := ⟨T.side_sq (f, 0), T.side_sq (f, 1), by
    have h := T.side_sq (T.rev (f, 2))
    rw [T.tgt_rev, T.vert_rev] at h
    exact h⟩
  face_distinct f := ⟨T.vert_ne_tgt (f, 0), T.vert_ne_tgt (f, 1), (T.vert_ne_tgt (f, 2)).symm⟩
  face0_unique h h0 hh := h0 (T.face_eq_of_subset 0 h (by
    rw [TriSurface.face, insert_subset_iff, insert_subset_iff, singleton_subset_iff]
    exact hh)).symm
  isAdj_ne := T.isAdj_ne
  isAdj_symm := T.isAdj_symm
  scaledEdgeBase_self u := if_neg fun h => T.isAdj_ne u u h rfl
  scaledEdgeBase_antisymm := T.scaledEdgeBase_antisymm
  face_opp_props f := by
    have o : ∀ d, T.tables.oppPos (T.vert d) (T.tgt d) = T.third d := fun d =>
      T.onDart_apply T.third _ d
    have o' : ∀ d, T.tables.oppPos (T.tgt d) (T.vert d) = T.third (T.rev d) := fun d =>
      T.onDart_rev T.third _ d
    have t0 : T.third (f, 0) = T.vert (f, 2) := rfl
    have t1 : T.third (f, 1) = T.vert (f, 0) :=
      congrArg (fun i => T.vert (f, i)) (by decide : (1 : Fin 3) + 1 + 1 = 0)
    have t2 : T.third (f, 2) = T.vert (f, 1) := rfl
    refine ⟨(T.isAdj_iff _ _).2 ⟨(f, 0), rfl, rfl⟩, (T.isAdj_iff _ _).2 ⟨(f, 1), rfl, rfl⟩,
      (T.isAdj_iff _ _).2 ⟨T.rev (f, 2), T.vert_rev _, T.tgt_rev _⟩, (o (f, 0)).trans t0, ?_,
      (o (f, 1)).trans t1, ?_, (o (f, 2)).trans t2, ?_⟩
    · exact fun h => T.third_rev_not_mem (f, 0) (o' (f, 0) ▸ h)
    · exact fun h => T.third_rev_not_mem (f, 1) (o' (f, 1) ▸ h)
    · exact fun h => T.third_rev_not_mem (f, 2) (o' (f, 2) ▸ h)
  face_unique_of_subset := T.face_eq_of_subset
  face_gauss_bonnet f := (Int.mul_ediv_cancel' (T.scale_dvd_faceTurn f)).symm

/-- **Discrete Gauss–Bonnet.** The face integers of a closed connected oriented triangulated
surface add up to its Euler characteristic `V − E + F`. -/
theorem sum_faceChernInt [NeZero nF] :
    ∑ f, T.toTriSurface.faceChernInt f = (nV : ℤ) - T.nE + nF := by
  have h1 : ∑ f, 6 * T.degProd * T.toTriSurface.faceChernInt f = ∑ f, T.faceTurn f :=
    sum_congr rfl fun f _ => Int.mul_ediv_cancel' (T.scale_dvd_faceTurn f)
  have h2 := TriSurface.sum_cob_eq_zero (S := T.toTriSurface) T.toTriSurface.scaledEdgeBase
    T.scaledEdgeBase_antisymm
  have h3 : ∑ f, T.faceTurn f = ∑ d, T.tables.scaledConeDefect (T.vert d) := by
    rw [Fintype.sum_prod_type]
    simp only [Fin.sum_univ_three]
    rw [← sub_eq_zero, ← sum_sub_distrib, ← h2]
    refine sum_congr rfl fun f _ => ?_
    change T.faceTurn f - _ = T.tables.scaledEdgeBase _ _ + T.tables.scaledEdgeBase _ _ -
      T.tables.scaledEdgeBase _ _
    unfold faceTurn
    ring_nf
    rfl
  have h4 : ∑ d, T.tables.scaledConeDefect (T.vert d) =
      ∑ u, (T.deg u : ℤ) * T.tables.scaledConeDefect u := by
    rw [← sum_fiberwise_of_maps_to (g := T.vert) (t := univ) fun _ _ => mem_univ _]
    refine sum_congr rfl fun u _ => ?_
    rw [sum_congr rfl fun d hd => by rw [(mem_filter.1 hd).2], sum_const, nsmul_eq_mul]
    rfl
  have h5 : ∀ u, (T.deg u : ℤ) * T.tables.scaledConeDefect u =
      6 * T.degProd - T.deg u * T.degProd := by
    intro u
    change (T.deg u : ℤ) * (6 * T.degProd / T.deg u - 6 * T.degProd / 6) = _
    rw [mul_sub, Int.mul_ediv_cancel' ((T.deg_dvd_degProd u).mul_left 6),
      Int.mul_ediv_cancel_left _ (by norm_num : (6 : ℤ) ≠ 0)]
  have h6 : ∑ u, (T.deg u : ℤ) = 3 * nF := by
    have := card_eq_sum_card_fiberwise (f := T.vert) (s := univ) (t := univ)
      fun _ _ => mem_univ _
    rw [card_univ, Fintype.card_prod, Fintype.card_fin, Fintype.card_fin] at this
    rw [mul_comm]
    exact_mod_cast this.symm
  have h7 : (3 * nF : ℤ) = 2 * T.nE := by exact_mod_cast T.three_mul_faces
  have h0 : (6 * T.degProd : ℤ) ≠ 0 := (mul_pos (by norm_num) T.degProd_pos).ne'
  refine mul_left_cancel₀ h0 ?_
  rw [mul_sum, h1, h3, h4, sum_congr rfl fun u _ => h5 u, sum_sub_distrib, 
    ← sum_mul univ (fun u => (T.deg u : ℤ)), h6]
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  linear_combination (-3 * T.degProd) * h7

/-! ### Example: the tetrahedron -/

/-- Vertices of the faces of the tetrahedron. -/
def tetraVert : Fin 4 × Fin 3 → Fin 4 := fun d =>
  (![![0, 1, 2], ![0, 3, 1], ![0, 2, 3], ![1, 3, 2]] : Fin 4 → Fin 3 → Fin 4) d.1 d.2

/-- Matching of the sides of the tetrahedron. -/
def tetraRev : Fin 4 × Fin 3 → Fin 4 × Fin 3 := fun d =>
  (![![(1, 2), (3, 2), (2, 0)], ![(2, 2), (3, 0), (0, 0)], ![(0, 2), (3, 1), (1, 0)],
    ![(1, 1), (2, 1), (0, 1)]] : Fin 4 → Fin 3 → Fin 4 × Fin 3) d.1 d.2

/-- The boundary of the tetrahedron, a triangulated sphere. -/
def tetrahedron : OrientedTriangulation 4 4 where
  vert := tetraVert
  rev := ⟨tetraRev, tetraRev, by decide, by decide⟩
  rev_rev := by decide
  vert_rev := by decide
  corner_inj := by decide
  face_ext := by decide
  dart_ext := by decide
  link := by decide
  vert_surj := by decide
  conn f g := by
    by_cases h : f = g
    · exact h ▸ .refl
    · exact .single ((by decide : ∀ f g : Fin 4, f ≠ g → ∃ i, (tetraRev (f, i)).1 = g) f g h)

/-- The sphere has `V − E + F = 2`. -/
example : ∑ f, tetrahedron.toTriSurface.faceChernInt f = 2 := by
  have h := tetrahedron.three_mul_faces
  have hE : tetrahedron.nE = 6 := by omega
  rw [sum_faceChernInt, hE]; norm_num

end OrientedTriangulation

end CentralExtension.Cech
