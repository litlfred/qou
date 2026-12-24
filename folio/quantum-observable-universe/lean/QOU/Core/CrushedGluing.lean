import QOU.Core.InvolutionReturn
import QOU.Core.GluingPermSign

/-!
# QOU.Core.CrushedGluing — crushing tetrahedra in a gluing of ideal tetrahedra

Crushing an edge `{a, b}` of an ideal tetrahedron to a point flattens the tetrahedron: its
faces opposite `a` and opposite `b` become one triangle, by the transposition `(a b)` of the
vertices, and its other two faces become edges. Garoufalidis–Yoon (arXiv 2411.03801, §3.2) pass
from the octahedral decomposition of a knot diagram to an ideal triangulation in this way,
crushing four edges and removing every tetrahedron that contains one of them.

A `Crushing` of a gluing `G` records which tetrahedra are kept and, for each of the others, its
transposition, with a set of **good** faces, those that survive as triangles: every face of a
kept tetrahedron is good, a face glued to a good face is good, and the good faces of a crushed
tetrahedron are exchanged in pairs by its transposition. A face of a kept tetrahedron is then
glued to the first kept face found by crossing crushed tetrahedra one after another.

**Theorem** (`Crushing.glue_wellFormed`): the kept tetrahedra, with these face pairings, form a
well-formed gluing. So faces are glued in pairs, no face to itself, and orientation is kept: a
path through `m` crushed tetrahedra composes `m + 1` odd gluings and `m` transpositions.

This is about the face pairings alone. That the glued space keeps its topological type is a
separate statement and is not claimed here. Finite combinatorics; no ring and no field.
-/

set_option autoImplicit false

namespace QOU.Core.CrushedGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.InvolutionReturn QOU.Core.GluingPermSign

/-- **Crushing data** for a gluing of `n` tetrahedra. -/
structure Crushing {n : ℕ} (G : Gluing n) where
  /-- The tetrahedra that are kept. -/
  kept : Fin n → Bool
  /-- The transposition of a crushed tetrahedron (the identity on a kept one). -/
  fold : Fin n → Equiv.Perm (Fin 4)
  /-- The faces that survive as triangles. -/
  good : Fin n × Fin 4 → Prop
  fold_kept : ∀ t, kept t = true → fold t = 1
  fold_swap : ∀ t, kept t = false → (fold t).IsSwap
  good_kept : ∀ t k, kept t = true → good (t, k)
  good_partner : ∀ t k, good (t, k) → good (G.partner t k)
  good_fold : ∀ t k, good (t, k) → good (t, fold t k)
  fold_ne : ∀ t k, kept t = false → good (t, k) → fold t k ≠ k

/-- An odd permutation of `Fin 4` has an odd number of inversions (all 24 checked). -/
theorem inversions_of_sign : ∀ σ : Equiv.Perm (Fin 4), Equiv.Perm.sign σ = -1 →
    inversions σ % 2 = 1 := by decide

namespace Crushing

variable {n : ℕ} {G : Gluing n} (C : Crushing G) (hG : G.WellFormed)

/-- Crossing a face. -/
def cross (G : Gluing n) (x : Fin n × Fin 4) : Fin n × Fin 4 := G.partner x.1 x.2

/-- Passing through a crushed tetrahedron. -/
def pass (x : Fin n × Fin 4) : Fin n × Fin 4 := (x.1, C.fold x.1 x.2)

/-- Crossing a face, carrying a vertex label. -/
def crossL (G : Gluing n) (z : (Fin n × Fin 4) × Fin 4) : (Fin n × Fin 4) × Fin 4 :=
  (cross G z.1, G.perm z.1.1 z.1.2 z.2)

/-- Passing through a crushed tetrahedron, carrying a vertex label. -/
def passL (z : (Fin n × Fin 4) × Fin 4) : (Fin n × Fin 4) × Fin 4 :=
  (C.pass z.1, C.fold z.1.1 z.2)

theorem fold_fold (t : Fin n) (k : Fin 4) : C.fold t (C.fold t k) = k := by
  cases h : C.kept t with
  | true => rw [C.fold_kept t h]; rfl
  | false =>
    obtain ⟨a, b, -, hs⟩ := C.fold_swap t h
    rw [hs, Equiv.swap_apply_def, Equiv.swap_apply_def]
    split_ifs <;> simp_all

include hG in
theorem cross_invol : Function.Involutive (cross G) := fun x => hG.2.1 x.1 x.2

theorem pass_invol : Function.Involutive C.pass := fun x =>
  Prod.ext rfl (C.fold_fold x.1 x.2)

include hG in
theorem crossL_invol : Function.Involutive (crossL G) := fun z =>
  Prod.ext (hG.2.1 z.1.1 z.1.2) (hG.2.2.2.1 z.1.1 z.1.2 z.2)

theorem passL_invol : Function.Involutive C.passL := fun z =>
  Prod.ext (C.pass_invol z.1) (C.fold_fold z.1.1 z.2)

/-- The stopping set: the faces of kept tetrahedra. -/
def Stop (x : Fin n × Fin 4) : Prop := C.kept x.1 = true

instance : DecidablePred C.Stop := fun x => inferInstanceAs (Decidable (C.kept x.1 = true))

theorem pass_of_stop (x : Fin n × Fin 4) (hx : C.Stop x) : C.pass x = x := by
  rw [pass, C.fold_kept x.1 hx]; rfl

/-- The path of a label lies over the path of its face. -/
theorem runL_fst (j : ℕ) (x : Fin n × Fin 4) (m : Fin 4) :
    (run (crossL G) C.passL j (x, m)).1 = run (cross G) C.pass j x := by
  induction j with
  | zero => rfl
  | succ j ih => rw [run_succ, run_succ, ← ih]; rfl

/-- The vertex correspondence along a path that passes `j` crushed tetrahedra. -/
def carry (j : ℕ) (x : Fin n × Fin 4) (m : Fin 4) : Fin 4 :=
  (run (crossL G) C.passL j (x, m)).2

theorem carry_succ (j : ℕ) (x : Fin n × Fin 4) (m : Fin 4) :
    C.carry (j + 1) x m =
      G.perm (run (cross G) C.pass j x).1 (C.fold (run (cross G) C.pass j x).1
        (run (cross G) C.pass j x).2) (C.fold (run (cross G) C.pass j x).1 (C.carry j x m)) := by
  rw [← C.runL_fst j x m, carry, run_succ]; rfl

include hG in
/-- The opposite vertex goes to the opposite vertex. -/
theorem carry_opposite (j : ℕ) (x : Fin n × Fin 4) :
    C.carry j x x.2 = (run (cross G) C.pass j x).2 := by
  induction j with
  | zero => exact hG.2.2.1 x.1 x.2
  | succ j ih => rw [carry_succ, ih, run_succ]; exact hG.2.2.1 _ _

include hG in
/-- The vertex correspondence of one gluing is an odd permutation. -/
theorem exists_perm (t : Fin n) (k : Fin 4) :
    ∃ σ : Equiv.Perm (Fin 4), ⇑σ = G.perm t k ∧ Equiv.Perm.sign σ = -1 := by
  have hinj : Function.Injective (G.perm t k) :=
    Function.LeftInverse.injective (hG.2.2.2.1 t k)
  refine ⟨Equiv.ofBijective _ (Finite.injective_iff_bijective.1 hinj), rfl, ?_⟩
  exact sign_eq_neg_one_of_inversions _ (hG.2.2.2.2 t k)

include hG in
/-- **A path through crushed tetrahedra reverses orientation.** -/
theorem exists_carry (j : ℕ) (x : Fin n × Fin 4)
    (h : ∀ i < j, C.kept (run (cross G) C.pass i x).1 = false) :
    ∃ σ : Equiv.Perm (Fin 4), ⇑σ = C.carry j x ∧ Equiv.Perm.sign σ = -1 := by
  induction j with
  | zero => exact exists_perm hG x.1 x.2
  | succ j ih =>
    obtain ⟨σ, hσ, hs⟩ := ih fun i hi => h i (by omega)
    set y := run (cross G) C.pass j x with hy
    obtain ⟨τ, hτ, ht⟩ := exists_perm hG y.1 (C.fold y.1 y.2)
    refine ⟨τ * (C.fold y.1 * σ), ?_, ?_⟩
    · funext m
      rw [carry_succ, ← hy, ← hτ, ← hσ]; rfl
    · rw [Equiv.Perm.sign_mul, Equiv.Perm.sign_mul, hs, ht,
        (C.fold_swap y.1 (h j (by omega))).sign_eq]
      decide

section Glue

/-- The number of crushed tetrahedra crossed from a face of a kept tetrahedron. -/
def len (x : Fin n × Fin 4) (hx : C.Stop x) : ℕ :=
  steps (cross_invol hG) C.pass_invol C.pass_of_stop x hx

/-- The kept face glued to a face of a kept tetrahedron. -/
def target (x : Fin n × Fin 4) (hx : C.Stop x) : Fin n × Fin 4 :=
  ret (cross_invol hG) C.pass_invol C.pass_of_stop x hx

theorem target_stop (x : Fin n × Fin 4) (hx : C.Stop x) : C.Stop (C.target hG x hx) :=
  ret_mem _ _ _ x hx

variable {n' : ℕ} (e : Fin n' ≃ {t // C.kept t = true})

/-- The face `k` of the `i`-th kept tetrahedron. -/
def face (i : Fin n') (k : Fin 4) : Fin n × Fin 4 := ((e i).1, k)

theorem face_stop (i : Fin n') (k : Fin 4) : C.Stop (C.face e i k) := (e i).2

/-- **The crushed gluing**: the kept tetrahedra, numbered by `e`, glued along the paths. -/
def glue : Gluing n' where
  partner i k := (e.symm ⟨(C.target hG _ (C.face_stop e i k)).1,
    C.target_stop hG _ (C.face_stop e i k)⟩, (C.target hG _ (C.face_stop e i k)).2)
  perm i k := C.carry (C.len hG _ (C.face_stop e i k)) (C.face e i k)

theorem face_partner (i : Fin n') (k : Fin 4) :
    C.face e ((C.glue hG e).partner i k).1 ((C.glue hG e).partner i k).2 =
      C.target hG _ (C.face_stop e i k) := by
  simp only [glue, face, Equiv.apply_symm_apply]

theorem target_congr {x y : Fin n × Fin 4} (h : x = y) (hx : C.Stop x) (hy : C.Stop y) :
    C.target hG x hx = C.target hG y hy ∧ C.len hG x hx = C.len hG y hy := by
  subst h; exact ⟨rfl, rfl⟩

/-- **Crushing keeps a gluing well-formed.** -/
theorem glue_wellFormed : (C.glue hG e).WellFormed := by
  have hSF : ∀ x, C.Stop (C.pass x) ↔ C.Stop x := fun x => Iff.rfl
  refine ⟨fun i k h => ?_, fun i k => ?_, fun i k => ?_, fun i k m => ?_, fun i k => ?_⟩
  · have hb := C.face_partner hG e i k
    rw [h] at hb
    refine ret_ne_self (cross_invol hG) C.pass_invol C.pass_of_stop (good := C.good)
      (fun x hx => C.good_partner x.1 x.2 hx) (fun x hx => C.good_fold x.1 x.2 hx)
      (fun x hx hf => ?_) (fun x => hG.1 x.1 x.2) (C.face e i k) (C.face_stop e i k)
      (C.good_kept _ _ (e i).2) hb.symm
    by_contra hk
    exact C.fold_ne x.1 x.2 (by simpa [Stop] using hk) hx (congrArg Prod.snd hf)
  · have h2 := ((C.target_congr hG (C.face_partner hG e i k) (C.face_stop e _ _)
      (C.target_stop hG _ (C.face_stop e i k))).1).trans
      (ret_ret (cross_invol hG) C.pass_invol C.pass_of_stop hSF _ (C.face_stop e i k))
    have h3 := congrArg (fun p : Fin n × Fin 4 => p.1) h2
    have h4 := congrArg (fun p : Fin n × Fin 4 => p.2) h2
    exact Prod.ext ((Equiv.symm_apply_eq e).2 (Subtype.ext h3)) h4
  · exact C.carry_opposite hG _ (C.face e i k)
  · have h2 := ((C.target_congr hG (C.face_partner hG e i k) (C.face_stop e _ _)
      (C.target_stop hG _ (C.face_stop e i k))).2).trans
      (steps_ret (cross_invol hG) C.pass_invol C.pass_of_stop hSF _ (C.face_stop e i k))
    change C.carry (C.len hG _ (C.face_stop e _ _)) (C.face e _ _) _ = m
    rw [h2, C.face_partner hG e i k]
    have hr := run_run (crossL_invol hG) C.passL_invol (C.len hG _ (C.face_stop e i k))
      (C.face e i k, m)
    have hz : run (crossL G) C.passL (C.len hG _ (C.face_stop e i k)) (C.face e i k, m) =
        (C.target hG _ (C.face_stop e i k), (C.glue hG e).perm i k m) :=
      Prod.ext (C.runL_fst _ _ _) rfl
    rw [hz] at hr
    exact congrArg Prod.snd hr
  · obtain ⟨σ, hσ, hs⟩ := C.exists_carry hG (C.len hG _ (C.face_stop e i k)) (C.face e i k)
      fun j hj => by
        have := not_mem_of_lt (cross_invol hG) C.pass_invol C.pass_of_stop hj
        simpa [Stop] using this
    change inversions (C.carry _ _) % 2 = 1
    rw [← hσ]; exact inversions_of_sign σ hs

end Glue

end Crushing

end QOU.Core.CrushedGluing
