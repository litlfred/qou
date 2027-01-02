import QOU.BringsSurface.BringH1Standard
import Mathlib.Data.Sym.Sym2
import Mathlib.Data.List.Rotate
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Logic.Relation
import QOU.BringsSurface.BringLengthSpectrum
import Mathlib.Algebra.Quaternion

/-!
# Bring's surface contains an embedded torus with one hole

Bring's surface is the regular map `{5,4}` with darts `S₅` (`BringRegularMap`). Cone each of its
24 pentagons from its centre: this gives a triangulated surface with 54 corners, 180 edges and
120 triangles. Everything here is a statement about that triangulation, by permutations.

Human-readable statement of what this file proves:

1. **The surface** (`isTriangulated`). The 360 directed edges `S₅ × {0,1,2}` with reversal and
   next side form a closed triangulated surface. It is oriented: the sides of every triangle run
   round it in a cycle, and the two triangles at an edge run along it in opposite directions.
2. **Two loops** (`simple_A`, `simple_B`, `meet_once`, `crosses`). `loopA` goes from a corner
   through the centre of a pentagon to a corner not next to the first, crosses straight into the
   opposite pentagon there, and does this three times: six spokes, three corners, three centres.
   `loopB` is `loopA` after a quarter turn about its first corner. Both are simple, they have that
   corner and nothing else in common, and they cross there.
3. **The handle** (`bring_embedded_handle`). The 46 triangles that touch the two loops form an
   embedded torus with one hole: round each corner they are one fan or the whole disc, so their
   union is a surface with boundary; it is connected; corners minus edges plus triangles is
   `33 − 80 + 46 = −1`; and the boundary is one simple closed path, of 22 edges. An oriented
   connected surface with Euler characteristic `−1` and one boundary circle has genus 1. The loops
   stay off the boundary (`loops_off_rim`).
4. **Which loops these are** (`w_cube`, `quat_relations`, `loop_word_eq_systole_witness`).
   Unrolled in the plane, `loopA` is the word `w³`, `w = F²S²`, in the quarter turn `S` at a corner
   and the fifth of a turn `F` at a centre; `w³ = 1` in `S₅`. The rotations `S²` and `F` are
   realised in the quaternion order that `BringLengthSpectrum` uses for Bring's group, over any
   commutative ring with `φ² = φ + 1`. There `w³` is, up to sign, the element of trace `2 + 5φ` of
   `systole_witness_nrd`, and `2 + 5φ` is the smallest trace (`principal_traces`).

## What is not proved here

* That `loopA` and `loopB` are freely homotopic to two shortest closed geodesics. Item 4 is the
  algebraic part, for `loopA`; `loopB` is its image under a symmetry. The rest is cited or
  classical: that the quaternion order gives the tiling of the hyperbolic plane with Bring's group
  as the kernel to `S₅`, as cited in `BringLengthSpectrum`, and that a trace `t` means the length
  `2 arccosh(t/2)`.
* That the shortest geodesics themselves are simple and cross once. That was found numerically.
  For geodesics it would follow from the loops here, since closed geodesics on a hyperbolic
  surface meet as few times as their homotopy classes allow.
* That the conditions of `IsOneHoledTorus` characterise the torus with one hole. This is the
  classification of compact surfaces with boundary, used here as the reading of the definition.
* Nothing here is about lengths or about particles.

The tables (`tailT`, `handleT`, `rankT`) are certificates: each is checked against the definitions
by `decide +kernel`.

-- Ref: [edge1978] W. L. Edge, Bring's curve, J. London Math. Soc. (2) 18 (1978) 539–545.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.BringEmbeddedHandle

open Equiv Equiv.Perm QOU.BringRegularMap QOU.BringsSurface.BringH1Standard

/-! ## 1. Triangulated surfaces, simple loops, one-holed tori -/

section Surface

variable {D V : Type*} (e f : Perm D) (v : D → V)

/-- Turn about the tail of a directed edge, to the next directed edge with that tail. -/
def turn : Perm D := e * f⁻¹

/-- `D` is the set of directed edges of a closed oriented triangulated surface: `e` reverses an
edge, `f` moves to the next side of the triangle, and `v` names the tail, so that two directed
edges have the same tail exactly when one is turned into the other. -/
structure IsTriangulated : Prop where
  rev_rev : ∀ d, e (e d) = d
  rev_ne : ∀ d, e d ≠ d
  next_three : ∀ d, f (f (f d)) = d
  next_ne : ∀ d, f d ≠ d
  tail_iff : ∀ d d', v d = v d' ↔ (turn e f).SameCycle d d'

/-- A closed path of directed edges that visits no corner twice. The head of `d` is the tail of
`f d`. -/
structure IsSimpleLoop (l : List D) : Prop where
  ne_nil : l ≠ []
  closed : l.map (fun d => v (f d)) = (l.map v).rotate 1
  simple : (l.map v).Nodup

/-- Four directed edges with one tail, `a, a'` from one path and `b, b'` from another, **cross**:
turning from `a` to `a'` meets exactly one of `b`, `b'`. -/
def Crosses (r : Perm D) (a a' b b' : D) : Prop :=
  [a, a', b, b'].Nodup ∧ ∃ j, (r ^ j) a = a' ∧ (∀ i < j, (r ^ i) a ≠ a') ∧
    Xor (∃ i < j, (r ^ i) a = b) (∃ i < j, (r ^ i) a = b')

variable [DecidableEq D] [DecidableEq V]

/-- The triangles whose sides are the directed edges in `T` form an embedded torus with one
hole. -/
structure IsOneHoledTorus (T : Finset D) : Prop where
  /-- `T` is a set of whole triangles. -/
  next_mem : ∀ d ∈ T, f d ∈ T
  /-- Round each corner the triangles of `T` form one fan or the whole disc: at most one of them
  is the last before a gap. -/
  disc : ∀ d ∈ T, ∀ d' ∈ T, v d = v d' → turn e f d ∉ T → turn e f d' ∉ T → d = d'
  /-- One can walk inside `T` from any side to any other. -/
  connected : ∀ d ∈ T, ∀ d' ∈ T,
    Relation.ReflTransGen (fun x y => y ∈ T ∧ (y = f x ∨ y = e x)) d d'
  /-- Corners minus edges plus triangles is `-1`. -/
  euler : ((T.image v).card : ℤ) - (T.image fun d => s(d, e d)).card
    + (T.image fun d => ({d, f d, f (f d)} : Finset D)).card = -1
  /-- The sides of `T` with no triangle of `T` across them form one simple closed path. -/
  boundary : ∃ l : List D, IsSimpleLoop f v l ∧ ∀ d, d ∈ l ↔ d ∈ T ∧ e d ∉ T

/-- The triangles with a corner on one of the edges in `l`, given by their sides. -/
def star [Fintype D] (l : List D) : Finset D :=
  Finset.univ.filter fun d => v d ∈ l.map v ∨ v (f d) ∈ l.map v ∨ v (f (f d)) ∈ l.map v

variable {e f v}

omit [DecidableEq D] [DecidableEq V] in
/-- The disc condition follows from the boundary being a simple loop. -/
theorem disc_of_boundary (h : IsTriangulated e f v) {T : Finset D} (hT : ∀ d ∈ T, f d ∈ T)
    {l : List D} (hl : IsSimpleLoop f v l) (hb : ∀ d, d ∈ l ↔ d ∈ T ∧ e d ∉ T) :
    ∀ d ∈ T, ∀ d' ∈ T, v d = v d' → turn e f d ∉ T → turn e f d' ∉ T → d = d' := by
  have hi : ∀ d, f⁻¹ d = f (f d) := fun d => by
    rw [Perm.inv_eq_iff_eq]; exact (h.next_three d).symm
  have hm : ∀ d ∈ T, turn e f d ∉ T → f (f d) ∈ l := fun d hd ht =>
    (hb _).2 ⟨hT _ (hT _ hd), by rwa [turn, Perm.mul_apply, hi] at ht⟩
  have hn : (l.map fun d => v (f d)).Nodup := by
    rw [hl.closed, List.nodup_rotate]; exact hl.simple
  intro d hd d' hd' hv ht ht'
  have := List.inj_on_of_nodup_map hn (hm d hd ht) (hm d' hd' ht')
    (by simpa only [h.next_three] using hv)
  exact f.injective (f.injective this)

omit [DecidableEq D] [DecidableEq V] in
/-- Steps inside a set of whole triangles can be undone. -/
theorem reach_symm (h : IsTriangulated e f v) {T : Finset D} (hT : ∀ d ∈ T, f d ∈ T) {d d' : D}
    (hd : d ∈ T) (hr : Relation.ReflTransGen (fun x y => y ∈ T ∧ (y = f x ∨ y = e x)) d d') :
    d' ∈ T ∧ Relation.ReflTransGen (fun x y => y ∈ T ∧ (y = f x ∨ y = e x)) d' d := by
  induction hr with
  | refl => exact ⟨hd, .refl⟩
  | @tail b c _ hbc ih =>
    obtain ⟨hb, ih⟩ := ih
    obtain ⟨hc, rfl | rfl⟩ := hbc
    · exact ⟨hc, .head ⟨hT _ hc, .inl rfl⟩ (.head ⟨by rwa [h.next_three], .inl rfl⟩
        (by rwa [h.next_three]))⟩
    · exact ⟨hc, .head ⟨hb, .inr (h.rev_rev b).symm⟩ ih⟩

omit [DecidableEq D] [DecidableEq V] in
/-- If every side in `T` other than `d₀` has a step inside `T` that lowers `rank`, then `T` is
connected. -/
theorem connected_of_rank (h : IsTriangulated e f v) {T : Finset D} (hT : ∀ d ∈ T, f d ∈ T)
    (d₀ : D) (rank : D → ℕ) (hr : ∀ d ∈ T, d = d₀ ∨ (f d ∈ T ∧ rank (f d) < rank d) ∨
      (e d ∈ T ∧ rank (e d) < rank d)) :
    ∀ d ∈ T, ∀ d' ∈ T,
      Relation.ReflTransGen (fun x y => y ∈ T ∧ (y = f x ∨ y = e x)) d d' := by
  have key : ∀ n, ∀ d ∈ T, rank d = n →
      Relation.ReflTransGen (fun x y => y ∈ T ∧ (y = f x ∨ y = e x)) d d₀ := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro d hd hn
      obtain rfl | ⟨hm, hlt⟩ | ⟨hm, hlt⟩ := hr d hd
      · exact .refl
      · exact .head ⟨hm, .inl rfl⟩ (ih _ (hn ▸ hlt) _ hm rfl)
      · exact .head ⟨hm, .inr rfl⟩ (ih _ (hn ▸ hlt) _ hm rfl)
  intro d hd d' hd'
  exact (key _ d hd rfl).trans (reach_symm h hT hd' (key _ d' hd' rfl)).2

omit [DecidableEq V] in
/-- Counting edges: one directed edge for each. -/
theorem card_edges_eq (h : IsTriangulated e f v) (T : Finset D) (k : D → ℕ)
    (hk : Function.Injective k) :
    (T.image fun d => s(d, e d)).card =
      (T.filter fun d => k d < k (e d) ∨ e d ∉ T).card := by
  symm
  refine Finset.card_bij (fun d _ => s(d, e d)) (fun d hd =>
    Finset.mem_image_of_mem _ (Finset.mem_filter.1 hd).1) ?_ ?_
  · intro d hd d' hd' hs
    rw [Finset.mem_filter] at hd hd'
    obtain ⟨hs, -⟩ | ⟨hs, hs'⟩ := Sym2.eq_iff.1 hs
    · exact hs
    · obtain h1 | h1 := hd.2
      · obtain h2 | h2 := hd'.2
        · rw [hs'] at h1; rw [← hs] at h2; omega
        · exact absurd (hs ▸ hd.1) h2
      · exact absurd (hs' ▸ hd'.1) h1
  · intro x hx
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 hx
    by_cases h1 : k d < k (e d) ∨ e d ∉ T
    · exact ⟨d, Finset.mem_filter.2 ⟨hd, h1⟩, rfl⟩
    · rw [not_or, not_not, not_lt] at h1
      have hne := fun h2 => h.rev_ne d (hk h2)
      refine ⟨e d, Finset.mem_filter.2 ⟨h1.2, .inl ?_⟩, ?_⟩
      · rw [h.rev_rev]; exact lt_of_le_of_ne h1.1 hne
      · rw [h.rev_rev]; exact Sym2.eq_swap

end Surface

/-! ## 2. Bring's map with every pentagon coned from its centre -/

/-- Directed edges of the coned map. `(g, 0)` is the dart `g`, `(g, 1)` runs from its head to
the centre of its pentagon and `(g, 2)` from that centre to its tail. -/
abbrev Edge := Dart × Fin 3

/-- Next side of the triangle. -/
def next : Perm Edge := (Equiv.refl Dart).prodCongr (finRotate 3)

/-- Reverse a directed edge. -/
def rev : Perm Edge :=
  Function.Involutive.toPerm
    (fun x => match x.2 with
      | 0 => (x.1 * A, 0)
      | 1 => (x.1 * F, 2)
      | 2 => (x.1 * F⁻¹, 1))
    (by rintro ⟨g, i⟩; fin_cases i <;> simp [mul_A_A])

/-- A number for each directed edge. -/
def key (d : Edge) : ℕ := code d.1 + 120 * d.2

/-- The name of the tail: the least number of a directed edge with that tail. -/
def tail (d : Edge) : ℕ :=
  (List.range 8).foldl (fun n i => min n (key ((turn rev next ^ i) d))) (key d)

theorem key_injective : Function.Injective key := by
  rintro ⟨g, i⟩ ⟨h, j⟩ hk
  simp only [key] at hk
  have h1 := (code g).2
  have h2 := (code h).2
  have h3 : code g = code h := Fin.ext (by omega)
  have h4 : i = j := Fin.ext (by omega)
  rw [code_injective h3, h4]

theorem foldl_min_mem (k : ℕ → ℕ) (l : List ℕ) (n : ℕ) :
    l.foldl (fun n i => min n (k i)) n = n ∨ ∃ i, l.foldl (fun n i => min n (k i)) n = k i := by
  induction l generalizing n with
  | nil => exact .inl rfl
  | cons a l ih =>
    rw [List.foldl_cons]
    obtain h | h := ih (min n (k a))
    · rw [h]
      obtain h' | h' := min_choice n (k a)
      · exact .inl h'
      · exact .inr ⟨a, h'⟩
    · exact .inr h

/-- The tail is named by one of the directed edges that leave it. -/
theorem tail_eq_key (d : Edge) : ∃ i : ℕ, tail d = key ((turn rev next ^ i) d) := by
  obtain h | h := foldl_min_mem (fun i => key ((turn rev next ^ i) d)) (List.range 8) (key d)
  · exact ⟨0, h⟩
  · exact h

/-- The tails of the 360 directed edges, nine bits each, in the order of `key`. -/
def tailT : ℕ :=
  0x83bd60cfb7bbc60af482405faf381bea05007fbe5fcfc7c3d9e4f080bce00f97b3c1fef27f41e06f57ebe1f90682bee09027d3dde8f17dbc5f4ff7e3c9f2f07c41604f47bbf9ed0483c060d03803f5eaf37abdde8fd7f3e1e6f67940e08fa78bf1e102834020f0580bfdf6f983c1a0b0481c0a03007fbf9fafc7dbe9f2f87bbd9eaf479bc9e2f026924984b251206a311a0cc64300e864381b0d0600a010200c040032984c863311806630190d468310d860341d0e064060001014080131980c4653218496482513498490c868301c0e86c0202000100a0330988c0643298c924a241309a4b188c860341a8cc0a0401808020032990c662309809a4c2592892481a8d06632188c03a1c0d868321832984c86331180c66031194c86130988c0643298cca6431988c26026924984b25120964825134984924928904c2692c9a4c2592892481a8c46833190c06630190d46831188c860341a8cc6a34198c862300e864381b0d06036180d07438190c868301c0e86c3a1c0d86832180280408030100006000101408010080800040280c0a04018080200

/-- The tail, read off the table. -/
def name (d : Edge) : ℕ := (tailT >>> (9 * key d)) % 512

theorem tail_eq_name : tail = name := by
  funext d; revert d; decide +kernel

theorem tail_turn : ∀ d, tail (turn rev next d) = tail d := by
  rw [tail_eq_name]; decide +kernel

theorem tail_turn_pow (i : ℕ) (d : Edge) : tail ((turn rev next ^ i) d) = tail d := by
  induction i with
  | zero => rfl
  | succ i ih => rw [pow_succ', Perm.mul_apply, tail_turn, ih]

/-- **The coned map is a closed oriented triangulated surface**, and `tail` names its corners. -/
theorem isTriangulated : IsTriangulated rev next tail where
  rev_rev d := Function.Involutive.toPerm_involutive _ d
  rev_ne := by decide +kernel
  next_three := by rintro ⟨g, i⟩; fin_cases i <;> rfl
  next_ne := by rintro ⟨g, i⟩; fin_cases i <;> simp [next]
  tail_iff d d' := by
    constructor
    · intro h
      obtain ⟨i, hi⟩ := tail_eq_key d
      obtain ⟨j, hj⟩ := tail_eq_key d'
      have hk := key_injective (hi.symm.trans (h.trans hj))
      exact ((SameCycle.refl _ d).pow_right (n := i)).trans
        (hk ▸ ((SameCycle.refl _ d').pow_right (n := j)).symm)
    · intro h
      obtain ⟨i, rfl⟩ := h.exists_nat_pow_eq
      exact (tail_turn_pow i d).symm

/-- `S₅` acts on the coned map by left multiplication. -/
def shift (g : Dart) (d : Edge) : Edge := (g * d.1, d.2)

theorem shift_next (g : Dart) (d : Edge) : shift g (next d) = next (shift g d) := rfl

theorem shift_rev (g : Dart) (d : Edge) : shift g (rev d) = rev (shift g d) := by
  obtain ⟨h, i⟩ := d
  fin_cases i <;> simp [shift, rev, Function.Involutive.toPerm, mul_assoc]

set_option maxRecDepth 20000

/-! ## 3. The two loops and the surface round them -/

/-- Two corners along a pentagon, then the opposite pentagon at that corner. -/
def w : Dart := F * F * S * S

/-- The loop: from a corner to the centre of its pentagon, on to a corner that is not next to
the first, across it to the opposite pentagon, three times over. -/
def loopA : List Edge :=
  [(F⁻¹, 1), (F * F, 2), (w * F⁻¹, 1), (w * (F * F), 2), (w * w * F⁻¹, 1), (w * w * (F * F), 2)]

/-- The same loop after a quarter turn about its first corner. -/
def loopB : List Edge := loopA.map (shift S)

/-- All triangles that touch one of the two loops. -/
def handle : Finset Edge := star next tail (loopA ++ loopB)

theorem simple_A : IsSimpleLoop next tail loopA := by
  rw [tail_eq_name]; exact ⟨by decide, by decide +kernel, by decide +kernel⟩

theorem simple_B : IsSimpleLoop next tail loopB := by
  rw [tail_eq_name]; exact ⟨by decide, by decide +kernel, by decide +kernel⟩

/-- The triangles of the handle: bit `n` stands for the triangle on the dart with code `n`. -/
def handleT : ℕ := 0x109741772858272359121349058649

/-- The names of the corners of the two loops. -/
def loopCorners : List ℕ := [0, 240, 48, 243, 27, 256, 0, 249, 75, 250, 52, 258]

theorem corners : (loopA ++ loopB).map tail = loopCorners := by
  rw [tail_eq_name]; decide +kernel

theorem mem_handle (d : Edge) : d ∈ handle ↔ handleT.testBit (code d.1) = true := by
  have h : ∀ d : Edge, (name d ∈ loopCorners ∨
      name (next d) ∈ loopCorners ∨
      name (next (next d)) ∈ loopCorners) ↔
      handleT.testBit (code d.1) = true := by decide +kernel
  rw [handle, star, Finset.mem_filter, corners, tail_eq_name, h]
  simp

/-- The two loops have one corner in common. -/
theorem meet_once : ∀ x ∈ loopA.map tail, x ∈ loopB.map tail ↔ x = tail (F⁻¹, 1) := by
  rw [tail_eq_name]; decide +kernel

/-- At the common corner each loop leaves by its first edge and arrives by its last. -/
theorem crosses : Crosses (turn rev next) (F⁻¹, 1) (rev (w * w * (F * F), 2))
    (shift S (F⁻¹, 1)) (shift S (rev (w * w * (F * F), 2))) :=
  ⟨by decide +kernel, 4, by decide +kernel, by decide +kernel,
    .inr ⟨by decide +kernel, by decide +kernel⟩⟩

/-- The rim of the handle, 22 edges. -/
def rim : List Edge :=
  [(dec 90, 0), (dec 105, 0), (dec 56, 1), (dec 111, 2), (dec 106, 0), (dec 78, 1), (dec
   116, 2), (dec 102, 0), (dec 57, 1), (dec 6, 2), (dec 27, 1), (dec 54, 2), (dec 89, 1),
   (dec 15, 2), (dec 52, 1), (dec 85, 2), (dec 93, 0), (dec 44, 1), (dec 83, 2), (dec 94,
   0), (dec 66, 1), (dec 88, 2)]

theorem simple_rim : IsSimpleLoop next tail rim := by
  rw [tail_eq_name]; exact ⟨by decide, by decide +kernel, by decide +kernel⟩

/-- The numbers of the rim edges. -/
def rimKeys : List ℕ :=
  [90, 105, 176, 351, 106, 198, 356, 102, 177, 246, 147, 294, 209, 255, 172, 325, 93,
   164, 323, 94, 186, 328]

theorem rim_keys : rim.map key = rimKeys := by decide +kernel

theorem mem_rim (d : Edge) : d ∈ rim ↔ d ∈ handle ∧ rev d ∉ handle := by
  have h : ∀ d : Edge, key d ∈ rimKeys ↔
      handleT.testBit (code d.1) = true ∧ ¬ handleT.testBit (code (rev d).1) = true := by
    decide +kernel
  rw [mem_handle, mem_handle, ← h, ← rim_keys, List.mem_map_of_injective key_injective]

theorem next_mem_handle : ∀ d ∈ handle, next d ∈ handle := fun d hd => by
  rw [mem_handle] at hd ⊢; exact hd

/-- Number of steps inside the handle from a side to the first spoke of `loopA`, five bits each. -/
def rankT : ℕ :=
  0xc000007000e044ab02000000020452b015a900140900000380688000001e002d2500120000eb0380c5000b0000f001e0000120006703400800050000000c0780000040e002800680010000d000006000c048cc018000000003d4900dca001608000003c04880000020003146000e00010c03c0d4000c0001000200000120008802c00880060000001008700000410002000700020000b000006800d04ced01c00000010416a0118800120880000400580000001c00356700100000ca0340e4800a0000e0022000011000a9030008000400000008067800003d200240078003

/-- The rank of a directed edge, read off the table. -/
def rank (d : Edge) : ℕ := (rankT >>> (5 * key d)) % 32

theorem rank_step : ∀ d ∈ handle, d = (F⁻¹, 1) ∨ (next d ∈ handle ∧ rank (next d) < rank d) ∨
    (rev d ∈ handle ∧ rank (rev d) < rank d) := by
  intro d
  rw [mem_handle, mem_handle, mem_handle]
  revert d
  decide +kernel

/-- One side of a handle triangle out of each corner of the handle. -/
def cornerReps : List Edge :=
  [(dec 0, 0), (dec 10, 0), (dec 3, 0), (dec 0, 1), (dec 36, 0), (dec 3, 1), (dec 32, 0),
   (dec 6, 1), (dec 9, 1), (dec 10, 1), (dec 64, 1), (dec 41, 1), (dec 15, 1), (dec 16, 1),
   (dec 18, 1), (dec 66, 1), (dec 69, 1), (dec 92, 1), (dec 44, 1), (dec 0, 2), (dec 66, 2),
   (dec 3, 2), (dec 6, 2), (dec 9, 2), (dec 10, 2), (dec 78, 2), (dec 44, 2), (dec 15, 2),
   (dec 16, 2), (dec 27, 2), (dec 18, 2), (dec 52, 2), (dec 56, 2)]

/-- The names of the corners of the handle. -/
def handleCorners : List ℕ :=
  [0, 2, 3, 24, 25, 27, 28, 48, 51, 52, 72, 73, 75, 76, 96, 97, 98, 99, 100, 240, 242,
   243, 246, 249, 250, 251, 253, 255, 256, 257, 258, 259, 260]

theorem cornerReps_tails : cornerReps.map tail = handleCorners := by
  rw [tail_eq_name]; decide +kernel

theorem card_corners : (handle.image tail).card = 33 := by
  have h : handle.image tail = (cornerReps.map tail).toFinset := by
    have h1 : ∀ d ∈ cornerReps, d ∈ handle := by
      intro d; rw [mem_handle]; revert d; decide +kernel
    have h2 : ∀ d ∈ handle, tail d ∈ cornerReps.map tail := by
      intro d; rw [mem_handle, cornerReps_tails, tail_eq_name]; revert d; decide +kernel
    ext n
    rw [List.mem_toFinset, Finset.mem_image]
    constructor
    · rintro ⟨d, hd, rfl⟩; exact h2 d hd
    · intro hn
      obtain ⟨d, hd, rfl⟩ := List.mem_map.1 hn
      exact ⟨d, h1 d hd, rfl⟩
  rw [h, List.toFinset_card_of_nodup (by rw [cornerReps_tails]; decide +kernel), List.length_map]
  rfl

theorem card_edges : (handle.image fun d => s(d, rev d)).card = 80 := by
  rw [card_edges_eq isTriangulated handle key key_injective]
  have h : (handle.filter fun d => key d < key (rev d) ∨ rev d ∉ handle) =
      Finset.univ.filter fun d => handleT.testBit (code d.1) = true ∧
        (key d < key (rev d) ∨ ¬ handleT.testBit (code (rev d).1) = true) := by
    ext d; simp only [Finset.mem_filter, mem_handle, Finset.mem_univ, true_and]
  rw [h]
  decide +kernel

theorem card_triangles :
    (handle.image fun d => ({d, next d, next (next d)} : Finset Edge)).card = 46 := by
  have h : handle.image (fun d => ({d, next d, next (next d)} : Finset Edge)) =
      (Finset.univ.filter fun g : Dart => handleT.testBit (code g) = true).image
        fun g => ({(g, 0), (g, 1), (g, 2)} : Finset Edge) := by
    ext x
    simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and, mem_handle]
    constructor
    · rintro ⟨⟨g, i⟩, hg, rfl⟩
      refine ⟨g, hg, ?_⟩
      ext y
      fin_cases i <;> simp [next] <;> tauto
    · rintro ⟨g, hg, rfl⟩
      exact ⟨(g, 0), hg, rfl⟩
  rw [h, Finset.card_image_of_injective]
  · decide +kernel
  · intro g g' hg
    have : ((g, 0) : Edge) ∈ ({(g', 0), (g', 1), (g', 2)} : Finset Edge) := by
      have h' : ({(g, 0), (g, 1), (g, 2)} : Finset Edge) = {(g', 0), (g', 1), (g', 2)} := hg
      rw [← h']; simp
    simpa using this

/-- **The triangles that touch the two loops form an embedded torus with one hole.** -/
theorem isOneHoledTorus : IsOneHoledTorus rev next tail handle where
  next_mem := next_mem_handle
  disc := disc_of_boundary isTriangulated next_mem_handle simple_rim mem_rim
  connected := connected_of_rank isTriangulated next_mem_handle (F⁻¹, 1) rank rank_step
  euler := by rw [card_corners, card_edges, card_triangles]; norm_num
  boundary := ⟨rim, simple_rim, mem_rim⟩

/-- No corner of the two loops is on the rim. -/
theorem loops_off_rim : ∀ d ∈ rim, tail d ∉ (loopA ++ loopB).map tail := by
  rw [corners, tail_eq_name]; decide +kernel

/-- **Bring's surface contains an embedded torus with one hole.** On the coned `{5,4}` map,
`loopA` and its quarter turn `loopB` are simple loops with one common corner, where they cross,
and the triangles that touch them form an embedded torus with one hole. -/
theorem bring_embedded_handle :
    IsTriangulated rev next tail ∧ IsSimpleLoop next tail loopA ∧ IsSimpleLoop next tail loopB ∧
      (∀ x ∈ loopA.map tail, x ∈ loopB.map tail ↔ x = tail (F⁻¹, 1)) ∧
      Crosses (turn rev next) (F⁻¹, 1) (rev (w * w * (F * F), 2))
        (shift S (F⁻¹, 1)) (shift S (rev (w * w * (F * F), 2))) ∧
      IsOneHoledTorus rev next tail (star next tail (loopA ++ loopB)) :=
  ⟨isTriangulated, simple_A, simple_B, meet_once, crosses, isOneHoledTorus⟩

/-! ## 4. The loop unrolled in the tiling of the plane -/

/-- The word of the loop closes on Bring's surface. -/
theorem w_cube : w ^ 3 = 1 := by decide +kernel

section Unroll

open QOU.BringLengthSpectrum
open scoped Quaternion

variable {R : Type*} [CommRing R] (φ : R)

/-- The quaternion `i` of `(−1, φ)`: the half turn `S²` about a corner. -/
def quatI : ℍ[R, -1, 0, φ] := ⟨0, 1, 0, 0⟩

/-- Twice the quaternion `φ e − j − k` of the order in `BringLengthSpectrum`,
`e = (1 + i + φ j + φ k) / 2`: the fifth of a turn `F` about a pentagon's centre. -/
def quatF : ℍ[R, -1, 0, φ] := ⟨φ, φ, φ - 1, φ - 1⟩

variable {φ}

/-- The square of `quatF`. -/
theorem quatF_sq (h : φ ^ 2 = φ + 1) :
    quatF φ * quatF φ = ⟨2 * φ - 2, 2 + 2 * φ, 2, 2⟩ := by
  ext <;> simp [quatF] <;> grind

/-- **The rotations `S²` and `F` in Bring's quaternion order.** They satisfy, up to sign, the
relations `(S²)² = F⁵ = (F S²)⁵ = 1` of the group they generate in the `{5,4}` tiling.
`quatF` is twice a quaternion, so its fifth powers carry `2⁵`. -/
theorem quat_relations (h : φ ^ 2 = φ + 1) :
    quatI φ * quatI φ = -1 ∧ quatF φ ^ 5 = -32 ∧ (quatF φ * quatI φ) ^ 5 = 32 := by
  have h32 : (32 : ℍ[R, -1, 0, φ]) = ⟨32, 0, 0, 0⟩ := rfl
  have hp : ∀ x : ℍ[R, -1, 0, φ], x ^ 5 = x * x * (x * x) * x := fun x => by
    simp only [pow_succ, pow_zero, one_mul, mul_assoc]
  have hFI : quatF φ * quatI φ * (quatF φ * quatI φ) =
      ⟨2 * φ - 2, -2 - 2 * φ, -2, 2⟩ := by
    ext <;> simp [quatF, quatI] <;> grind
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [quatI]
  · rw [hp, quatF_sq h, h32]
    ext <;> simp [quatF] <;> grind
  · rw [hp, hFI, h32]
    ext <;> simp [quatF, quatI] <;> grind

/-- **The unrolled loop is the corpus's shortest element of Bring's group.** The cube of the word
`w = F²S²` is, up to sign, `γ` with `2γ = (2 + 5φ) − (2 + φ) i − (1 + 3φ) j + (1 + 3φ) k`. That is
the element of `systole_witness_nrd`, of reduced norm 1 and trace `2 + 5φ`. Here `w` is taken with
`2F` for `F`, so `w³` carries `4³ = 64` and `2γ` carries `32`. -/
theorem loop_word_eq_systole_witness (h : φ ^ 2 = φ + 1) :
    (quatF φ * quatF φ * quatI φ) ^ 3 =
        -(32 * ⟨2 + 5 * φ, -2 - φ, -1 - 3 * φ, 1 + 3 * φ⟩ : ℍ[R, -1, 0, φ]) ∧
      nrd φ (2 + 5 * φ) (-2 - φ) (-1 - 3 * φ) (1 + 3 * φ) = 4 := by
  refine ⟨?_, systole_witness_nrd φ h⟩
  have h32 : (32 : ℍ[R, -1, 0, φ]) = ⟨32, 0, 0, 0⟩ := rfl
  have h1 : quatF φ * quatF φ * quatI φ = ⟨-2 - 2 * φ, 2 * φ - 2, 2, -2⟩ := by
    rw [quatF_sq h]
    ext <;> simp [quatI]; grind
  have h2 : (⟨-2 - 2 * φ, 2 * φ - 2, 2, -2⟩ * ⟨-2 - 2 * φ, 2 * φ - 2, 2, -2⟩ :
      ℍ[R, -1, 0, φ]) = ⟨24 * φ, -8 * φ, -8 - 8 * φ, 8 + 8 * φ⟩ := by
    ext <;> simp <;> grind
  rw [h1, pow_succ, pow_two, h2, h32]
  ext <;> simp <;> grind

end Unroll

end QOU.BringsSurface.BringEmbeddedHandle
