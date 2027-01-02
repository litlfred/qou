import MathlibExt.BraidModular
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Algebra.Group.Action.End
import Mathlib.Algebra.Group.Opposite
import Mathlib.Tactic.Group
import Mathlib.Tactic.DeriveFintype

/-!
# Three-strand braid words walk on every triangulated surface

A triangulated surface is given by its directed edges `D` with two permutations: `e` reverses
an edge (`e² = 1`) and `f` moves to the next edge of the same triangle (`f³ = 1`).

A strip of triangles is laid by a word in `σ₁, σ₂`: enter a triangle by an edge, then
`σ₁` leaves by the edge on the left (`e ∘ f`) and `σ₂⁻¹` leaves by the edge on the right
(`e ∘ f⁻¹`). Which letter is "left" is a choice of orientation.

Human-readable statement of what this file proves:

1. **The braid fixes the strip's end.** The two turns satisfy the braid relation, so the walk
   factors through `B₃` (`walk_eq_turnHom`, `walk_congr`): words that are equal as braids end
   on the same edge, on every triangulated surface. The half twist `σ₁σ₂σ₁` is the reversal of
   the edge (`turnHom_delta`), and the full twist acts trivially (`turnHom_fullTwist`). The strip
   closes after `n` rounds exactly when the `n`-th power of the braid fixes the first edge
   (`walk_rounds`).
2. **Coned polygon maps.** From a map with corner-of-face rotation `φ` and edge half-turn `α`,
   coning every face from its centre gives a triangulation with directed edges `M × Fin 3`
   (`coneE`, `coneF`). If four faces meet at every corner, `(φα)⁴ = 1`, then one round of
   `σ₁⁴σ₂⁻¹` from an edge leaving the polygon's centre is conjugate to `φ⁻¹` (`muon_round`),
   and one round of `σ₁⁶σ₂⁻¹` is conjugate to `α` (`tau_round`). So the first closes after
   exactly as many rounds as the polygon has sides (`muon_minimalPeriod`), the second after two.
   One round of `(σ₁σ₂⁻¹)³` from a side is the commutator `α φ⁻² α φ²` (`proton_round`).
3. **The hyperbolic tiling and Bring's surface.** In the rotation group
   `⟨φ, α | φ⁵, α², (φα)⁴⟩` of the `{5,4}` tiling the first word closes after exactly 5 rounds
   (`hyperbolic_muon`), while two rounds of `(σ₁σ₂⁻¹)³` do not close (`hyperbolic_proton_open`).
   On Bring's surface (`S₅`) they do (`bring_proton`).

Names such as "muon" follow the corpus's words for these braids; every statement here is about
braid words and permutations only. No analysis, no numbers measured anywhere.

-- Ref: [kattan2024] arXiv:2402.08782, for the Farey map as the universal triangular map (a
theorem of D. Singerman, *Universal tessellations*, 1988) and for Bring's surface as a regular map.
-/

namespace BraidWalk

open Equiv BraidModular MulOpposite

/-! ### Part 1: the walk -/

section Walk

variable {D : Type*} (e f : Perm D)

/-- The left turn: next edge of the triangle, then cross it. This is `σ₁`. -/
def left : Perm D := e * f

/-- The right turn: previous edge of the triangle, then cross it. This is `σ₂⁻¹`. -/
def right : Perm D := e * f⁻¹

/-- One letter of a braid word, `(i, true) = σ_{i+1}` and `(i, false) = σ_{i+1}⁻¹`. -/
def turn : Fin 2 × Bool → Perm D
  | (0, true) => left e f
  | (0, false) => (left e f)⁻¹
  | (1, true) => (right e f)⁻¹
  | (1, false) => right e f

/-- Read the word from left to right, turning at every letter. -/
def walk (w : List (Fin 2 × Bool)) (d : D) : D := w.foldl (fun x l => turn e f l x) d

variable {e f}

/-- The images of the two generators, in the opposite group because words are read left to
right while permutations compose right to left. -/
def turnImg (e f : Perm D) : Fin 2 → (Perm D)ᵐᵒᵖ := ![op (left e f), op (right e f)⁻¹]

/-- The two turns satisfy the braid relation, on every triangulated surface. -/
theorem turnImg_rel (he : e * e = 1) (hf : f * f * f = 1) :
    ∀ r ∈ braidRels, FreeGroup.lift (turnImg e f) r = 1 := by
  intro r hr
  simp only [braidRels, Set.mem_singleton_iff] at hr
  subst hr
  have he' : e⁻¹ = e := inv_eq_of_mul_eq_one_right he
  rw [map_mul, map_inv, mul_inv_eq_one]
  simp only [map_mul, σw, FreeGroup.lift_apply_of, turnImg,
    Matrix.cons_val_zero, Matrix.cons_val_one, ← op_mul, left, right, mul_inv_rev, inv_inv, he']
  congr 1
  calc e * f * (f * e * (e * f)) = e * f * f * (e * e) * f := by group
    _ = e * (f * f * f) := by rw [he]; group
    _ = (f * f * f) * e := by rw [hf]; group
    _ = f * (e * e) * (f * f) * e := by rw [he]; group
    _ = f * e * (e * f * (f * e)) := by group

/-- **Braids act on the directed edges of every triangulated surface.** -/
def turnHom (he : e * e = 1) (hf : f * f * f = 1) : B3 →* (Perm D)ᵐᵒᵖ :=
  PresentedGroup.toGroup (turnImg_rel he hf)

variable (he : e * e = 1) (hf : f * f * f = 1)

@[simp] theorem turnHom_σ₁ : turnHom he hf σ₁ = op (left e f) := PresentedGroup.toGroup.of _
@[simp] theorem turnHom_σ₂ : turnHom he hf σ₂ = op (right e f)⁻¹ := PresentedGroup.toGroup.of _

/-- **The walk only depends on the braid**: it is the action of the braid the word spells. -/
theorem walk_eq_turnHom (w : List (Fin 2 × Bool)) (d : D) :
    walk e f w d = unop (turnHom he hf (PresentedGroup.mk braidRels (FreeGroup.mk w))) d := by
  induction w generalizing d with
  | nil =>
    have : (FreeGroup.mk ([] : List (Fin 2 × Bool))) = 1 := rfl
    simp [walk, this]
  | cons l w ih =>
    have hw : FreeGroup.mk (l :: w) = FreeGroup.mk [l] * FreeGroup.mk w := by
      rw [FreeGroup.mul_mk]; rfl
    have hl : unop (turnHom he hf (PresentedGroup.mk braidRels (FreeGroup.mk [l]))) =
        turn e f l := by
      have h0 : turnHom he hf (PresentedGroup.mk braidRels (FreeGroup.of 0)) = op (left e f) :=
        turnHom_σ₁ he hf
      have h1 : turnHom he hf (PresentedGroup.mk braidRels (FreeGroup.of 1)) =
          op (right e f)⁻¹ := turnHom_σ₂ he hf
      obtain ⟨i, b⟩ := l
      have hinv : ∀ i : Fin 2, FreeGroup.mk [(i, false)] = (FreeGroup.of i)⁻¹ := fun i => rfl
      have hpos : ∀ i : Fin 2, FreeGroup.mk [(i, true)] = FreeGroup.of i := fun i => rfl
      fin_cases i <;> cases b <;> simp [hinv, hpos, h0, h1, turn]
    rw [hw, map_mul, map_mul, unop_mul, Perm.mul_apply, hl, ← ih]
    rfl

include he hf in
/-- **The braid fixes the strip's end.** Words equal in `B₃` lead from any edge to the same
edge. -/
theorem walk_congr {w w' : List (Fin 2 × Bool)}
    (h : PresentedGroup.mk braidRels (FreeGroup.mk w) =
      PresentedGroup.mk braidRels (FreeGroup.mk w')) (d : D) :
    walk e f w d = walk e f w' d := by
  rw [walk_eq_turnHom he hf, walk_eq_turnHom he hf, h]

/-- The half twist reverses the edge. -/
theorem turnHom_delta : turnHom he hf (σ₁ * σ₂ * σ₁) = op e := by
  have he' : e⁻¹ = e := inv_eq_of_mul_eq_one_right he
  rw [map_mul, map_mul, turnHom_σ₁, turnHom_σ₂, ← op_mul, ← op_mul]
  congr 1
  simp only [left, right, mul_inv_rev, inv_inv, he']
  calc e * f * (f * e * (e * f)) = e * f * f * (e * e) * f := by group
    _ = e * (f * f * f) := by rw [he]; group
    _ = e := by rw [hf, mul_one]

/-- The full twist acts trivially, so the strip only sees the braid up to full twists. -/
theorem turnHom_fullTwist : turnHom he hf ((σ₁ * σ₂ * σ₁) * (σ₁ * σ₂ * σ₁)) = 1 := by
  rw [map_mul, turnHom_delta, ← op_mul, he, op_one]

include he in
/-- Walking the same strip backwards exchanges left and right. -/
theorem reverse_strip : e * left e f * e = (right e f)⁻¹ := by
  have he' : e⁻¹ = e := inv_eq_of_mul_eq_one_right he
  simp only [left, right, mul_inv_rev, inv_inv, he']
  rw [← mul_assoc, he, one_mul]

omit he hf in
/-- Rounds of a word are iterates of one round. -/
theorem walk_rounds (w : List (Fin 2 × Bool)) (n : ℕ) (d : D) :
    walk e f (List.replicate n w).flatten d = (walk e f w)^[n] d := by
  induction n generalizing d with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ, List.flatten_cons, Function.iterate_succ_apply, ← ih]
    simp [walk, List.foldl_append]

end Walk

/-! ### Part 2: coning the faces of a polygon map -/

section Cone

variable {M : Type*} (φ α : Perm M)

/-- Next edge in the triangle: side, then the edge to the centre, then the edge from it. -/
def coneF : Perm (M × Fin 3) := (Equiv.refl M).prodCongr (finRotate 3)

/-- Reversal: a side meets the side of the neighbouring polygon; an edge to the centre is the
edge from the centre in the next triangle of the same polygon. -/
def coneE (hα : α * α = 1) : Perm (M × Fin 3) :=
  Function.Involutive.toPerm
    (fun x => match x.2 with
      | 0 => (α x.1, 0)
      | 1 => (φ x.1, 2)
      | 2 => (φ⁻¹ x.1, 1))
    (by
      rintro ⟨m, i⟩
      have h : α (α m) = m := by rw [← Perm.mul_apply, hα, Perm.one_apply]
      fin_cases i <;> simp [h])

variable (hα : α * α = 1)

theorem coneE_sq : coneE φ α hα * coneE φ α hα = 1 := by
  ext1 x
  exact Function.Involutive.toPerm_involutive _ x

theorem coneF_cube : (coneF : Perm (M × Fin 3)) * coneF * coneF = 1 := by
  ext1 ⟨m, i⟩
  fin_cases i <;> rfl

@[simp] theorem left_0 (m : M) : left (coneE φ α hα) coneF (m, 0) = (φ m, 2) := rfl
@[simp] theorem left_1 (m : M) : left (coneE φ α hα) coneF (m, 1) = (φ⁻¹ m, 1) := rfl
@[simp] theorem left_2 (m : M) : left (coneE φ α hα) coneF (m, 2) = (α m, 0) := rfl
@[simp] theorem right_0 (m : M) : right (coneE φ α hα) coneF (m, 0) = (φ⁻¹ m, 1) := rfl
@[simp] theorem right_1 (m : M) : right (coneE φ α hα) coneF (m, 1) = (α m, 0) := rfl
@[simp] theorem right_2 (m : M) : right (coneE φ α hα) coneF (m, 2) = (φ m, 2) := rfl

/-- `σ₁⁴σ₂⁻¹`. -/
def muonWord : List (Fin 2 × Bool) := [(0, true), (0, true), (0, true), (0, true), (1, false)]
/-- `σ₁⁶σ₂⁻¹`. -/
def tauWord : List (Fin 2 × Bool) :=
  [(0, true), (0, true), (0, true), (0, true), (0, true), (0, true), (1, false)]
/-- `(σ₁σ₂⁻¹)³`. -/
def protonWord : List (Fin 2 × Bool) :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- One round of `σ₁⁴σ₂⁻¹` where four faces meet at every corner is a turn of the polygon,
seen from another place: it is conjugate to `φ⁻¹`. -/
theorem muon_round (h4 : (φ * α) ^ 4 = 1) (m : M) :
    walk (coneE φ α hα) coneF muonWord (m, 2) = (((φ * α) * φ⁻¹ * (φ * α)⁻¹) m, 2) := by
  have hα' : α⁻¹ = α := inv_eq_of_mul_eq_one_right hα
  have key : φ * (φ * α * (φ * α)) = (φ * α) * φ⁻¹ * (φ * α)⁻¹ := by
    have h2 : φ * α * (φ * α) = (φ * α)⁻¹ * (φ * α)⁻¹ := by
      rw [← mul_inv_rev, eq_inv_iff_mul_eq_one, ← h4]; simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    rw [h2, mul_inv_rev, hα']; group
  rw [← key]
  simp [walk, muonWord, turn]

/-- One round of `σ₁⁶σ₂⁻¹` is conjugate to the half-turn about a side. -/
theorem tau_round (h4 : (φ * α) ^ 4 = 1) (m : M) :
    walk (coneE φ α hα) coneF tauWord (m, 2) = ((φ * α * φ⁻¹) m, 2) := by
  have hα' : α⁻¹ = α := inv_eq_of_mul_eq_one_right hα
  have key : φ * (φ * α * (φ * α) * (φ * α)) = φ * α * φ⁻¹ := by
    have h3 : φ * α * (φ * α) * (φ * α) = (φ * α)⁻¹ := by
      rw [eq_inv_iff_mul_eq_one, ← h4]; simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    rw [h3, mul_inv_rev, hα', mul_assoc]
  rw [← key]
  simp [walk, tauWord, turn]

/-- One round of `(σ₁σ₂⁻¹)³` from a side is the commutator `α φ⁻² α φ²`. No condition on the
corners is used. -/
theorem proton_round (m : M) :
    walk (coneE φ α hα) coneF protonWord (m, 0) = ((α * φ⁻¹ * φ⁻¹ * α * φ * φ) m, 0) := by
  simp [walk, protonWord, turn]

/-- Rounds of a word that acts by `g` on one type of edge. -/
theorem rounds_of_round {w : List (Fin 2 × Bool)} {i : Fin 3} {g : Perm M}
    (h : ∀ m, walk (coneE φ α hα) coneF w (m, i) = (g m, i)) (n : ℕ) (m : M) :
    walk (coneE φ α hα) coneF (List.replicate n w).flatten (m, i) = ((g ^ n) m, i) := by
  rw [walk_rounds]
  induction n generalizing m with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, h, ih, pow_succ, Perm.mul_apply]

/-- **The strip of `σ₁⁴σ₂⁻¹` closes after `n` rounds exactly when `n` steps round the polygon
close.** -/
theorem muon_closes_iff (h4 : (φ * α) ^ 4 = 1) (n : ℕ) (m : M) :
    walk (coneE φ α hα) coneF (List.replicate n muonWord).flatten (m, 2) = (m, 2) ↔
      (φ ^ n) ((φ * α)⁻¹ m) = (φ * α)⁻¹ m := by
  rw [rounds_of_round φ α hα (muon_round φ α hα h4), Prod.mk.injEq, conj_pow, inv_pow]
  simp only [and_true, Perm.mul_apply (φ * α * _), Perm.mul_apply (φ * α)]
  rw [← Perm.eq_inv_iff_eq, Perm.inv_eq_iff_eq, eq_comm]

/-- **The strip of `σ₁⁶σ₂⁻¹` always closes after two rounds.** -/
theorem tau_two_rounds (h4 : (φ * α) ^ 4 = 1) (m : M) :
    walk (coneE φ α hα) coneF (List.replicate 2 tauWord).flatten (m, 2) = (m, 2) := by
  rw [rounds_of_round φ α hα (tau_round φ α hα h4), conj_pow, pow_two, hα]
  simp

end Cone

/-! ### Part 3: maps with a rotation group, the hyperbolic tiling, Bring's surface -/

section Regular

variable {G : Type*} [Group G] (φ α : G)

/-- Left multiplication by a group element, as a permutation of the group. -/
abbrev lm (g : G) : Perm G := MulAction.toPermHom G G g

/-- The coned surface of the regular map with rotation group `G`. -/
def regE (hα : α * α = 1) : Perm (G × Fin 3) :=
  coneE (lm φ) (lm α) (by rw [← map_mul, hα, map_one])

variable {φ α} (hα : α * α = 1) (h4 : (φ * α) ^ 4 = 1)

include h4 in
/-- **On a regular map the first strip closes after `n` rounds exactly when `φⁿ = 1`**, so the
number of rounds is the number of sides of the polygon. -/
theorem muon_regular (n : ℕ) (m : G) :
    walk (regE φ α hα) coneF (List.replicate n muonWord).flatten (m, 2) = (m, 2) ↔
      φ ^ n = 1 := by
  rw [regE, muon_closes_iff _ _ _ (by rw [← map_mul, ← map_pow, h4, map_one]),
    ← map_pow, ← map_mul, ← map_inv]
  simp

/-- `(σ₁σ₂⁻¹)³` closes after `n` rounds exactly when the `n`-th power of the commutator is
trivial. -/
theorem proton_regular (n : ℕ) (m : G) :
    walk (regE φ α hα) coneF (List.replicate n protonWord).flatten (m, 0) = (m, 0) ↔
      (α * φ⁻¹ * φ⁻¹ * α * φ * φ) ^ n = 1 := by
  rw [regE, rounds_of_round _ _ _ (proton_round _ _ _)]
  simp only [← map_inv, ← map_mul, ← map_pow]
  simp

include h4 in
/-- The number of rounds, exactly: the order of the rotation about the polygon's centre. -/
theorem muon_minimalPeriod (m : G) :
    Function.minimalPeriod (walk (regE φ α hα) coneF muonWord) (m, 2) = orderOf φ := by
  refine Nat.dvd_antisymm ?_ ?_
  · rw [← Function.isPeriodicPt_iff_minimalPeriod_dvd]
    show _ = _
    rw [← walk_rounds, muon_regular hα h4]
    exact pow_orderOf_eq_one φ
  · apply orderOf_dvd_of_pow_eq_one
    rw [← muon_regular hα h4 _ m, walk_rounds]
    exact Function.isPeriodicPt_minimalPeriod _ _

end Regular

/-! #### The rotation group of the hyperbolic `{5,4}` tiling -/

/-- `φ⁵`, `α²`, `(φα)⁴`: five sides, two sides to an edge, four pentagons at a corner. -/
def tilingRels : Set (FreeGroup (Fin 2)) :=
  {(.of 0) ^ 5, .of 1 * .of 1, (.of 0 * .of 1) ^ 4}

/-- The rotation group of the `{5,4}` tiling of the hyperbolic plane. -/
abbrev Tiling := PresentedGroup tilingRels

/-- One fifth of a turn about a pentagon's centre. -/
abbrev rot : Tiling := PresentedGroup.of 0
/-- The half-turn about the middle of a side. -/
abbrev half : Tiling := PresentedGroup.of 1

theorem rot_pow : rot ^ 5 = 1 :=
  PresentedGroup.one_of_mem (rels := tilingRels) (Or.inl rfl)
theorem half_sq : half * half = 1 :=
  PresentedGroup.one_of_mem (rels := tilingRels) (Or.inr (Or.inl rfl))
theorem corner_pow : (rot * half) ^ 4 = 1 :=
  PresentedGroup.one_of_mem (rels := tilingRels) (Or.inr (Or.inr rfl))

/-- Any group with the three relations receives the tiling group. -/
theorem lift_tilingRels {H : Type*} [Group H] {a b : H} (h5 : a ^ 5 = 1) (h2 : b * b = 1)
    (h4 : (a * b) ^ 4 = 1) : ∀ r ∈ tilingRels, FreeGroup.lift ![a, b] r = 1 := by
  rintro r (rfl | rfl | rfl) <;> simpa

/-- Bring's surface: a fifth of a turn. -/
def bRot : Perm (Fin 5) := finRotate 5
/-- Bring's surface: a half-turn about a side. -/
def bHalf : Perm (Fin 5) := swap 0 1

theorem bRot_pow : bRot ^ 5 = 1 := by decide
theorem bHalf_sq : bHalf * bHalf = 1 := by decide
theorem bCorner_pow : (bRot * bHalf) ^ 4 = 1 := by decide

instance : Fact (Nat.Prime 5) := ⟨by decide⟩

theorem orderOf_bRot : orderOf bRot = 5 :=
  orderOf_eq_prime bRot_pow (by decide)

theorem orderOf_rot : orderOf rot = 5 := by
  refine orderOf_eq_prime rot_pow fun h => ?_
  have := congrArg (PresentedGroup.toGroup (lift_tilingRels bRot_pow bHalf_sq bCorner_pow)) h
  rw [PresentedGroup.toGroup.of, map_one] at this
  exact absurd this (by decide)

/-- **In the hyperbolic plane the strip of `σ₁⁴σ₂⁻¹` is already a closed ring of exactly five
rounds**, one for each side of the pentagon. -/
theorem hyperbolic_muon (m : Tiling) :
    Function.minimalPeriod (walk (regE rot half half_sq) coneF muonWord) (m, 2) = 5 := by
  rw [muon_minimalPeriod half_sq corner_pow, orderOf_rot]

/-- **On Bring's surface it needs the same five rounds.** -/
theorem bring_muon (m : Perm (Fin 5)) :
    Function.minimalPeriod (walk (regE bRot bHalf bHalf_sq) coneF muonWord) (m, 2) = 5 := by
  rw [muon_minimalPeriod bHalf_sq bCorner_pow, orderOf_bRot]

/-- **On Bring's surface `(σ₁σ₂⁻¹)³` closes after two rounds, and not after one.** -/
theorem bring_proton (m : Perm (Fin 5)) :
    walk (regE bRot bHalf bHalf_sq) coneF (List.replicate 2 protonWord).flatten (m, 0) = (m, 0) ∧
      walk (regE bRot bHalf bHalf_sq) coneF (List.replicate 1 protonWord).flatten (m, 0)
        ≠ (m, 0) := by
  rw [proton_regular, Ne, proton_regular]
  exact ⟨by decide +kernel, by decide +kernel⟩

/-! #### The proton strip is a loop of the covering, not of the plane -/

/-- A fifth of a turn in another quotient of the tiling (rotation group of order 360). -/
def aRot : Perm (Fin 6) := swap 0 1 * swap 1 2 * swap 2 3 * swap 3 4
/-- A half-turn in that quotient. -/
def aHalf : Perm (Fin 6) := swap 1 3 * swap 4 5

/-- **In the hyperbolic plane two rounds of `(σ₁σ₂⁻¹)³` do not close.** So its closing on
Bring's surface comes from the surface, not from the tiling. -/
theorem hyperbolic_proton_open (m : Tiling) :
    walk (regE rot half half_sq) coneF (List.replicate 2 protonWord).flatten (m, 0)
      ≠ (m, 0) := by
  rw [Ne, proton_regular]
  intro h
  have := congrArg (PresentedGroup.toGroup
    (lift_tilingRels (a := aRot) (b := aHalf) (by decide +kernel) (by decide +kernel) (by decide +kernel))) h
  simp only [map_pow, map_mul, map_inv, PresentedGroup.toGroup.of, map_one] at this
  exact absurd this (by decide +kernel)

end BraidWalk
