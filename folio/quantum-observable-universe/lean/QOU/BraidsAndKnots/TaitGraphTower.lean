import Mathlib.Tactic
import QOU.MassTheory.MTower.ConductanceComplexity

/-!
# Tait graphs of knot operators along the Hecke tower

Issue #11066, PR #11067. This file is pure combinatorics and linear algebra; it makes no physical
claim. Owner ruling 2026-12-03: the interaction is stated as gluing of electrical networks, in
mathematical terms only.

**Setting.** A knot operator is a braid word `β ∈ B_n` acting in `H_n(q)`. A letter `σ_i^e` is the
pair `(i, e)` (0-indexed, `e = ±1`). The closure of `β` is drawn in the annulus around the braid
axis. Slot `j` lies between strands `j` and `j + 1`; slot `0` is the centre and slot `n` the
outside, and the letter `σ_i` sits in slot `i + 1`. The odd slots are shaded.

**The Tait (checkerboard) graph** (`taitEdges`). A region is a pair `(slot, index)`.
* A shaded slot with `m` crossings is cut into `m` regions, arranged cyclically. Region `(j, a)`
  follows the `a`-th crossing of slot `j`; a slot without crossings is the single region `(j, 0)`.
* A crossing in a shaded slot is an edge between the regions before and after it.
* A crossing in an unshaded slot `j` is a rung, an edge between the regions of slots `j − 1` and
  `j + 1` at that position.
* The Goeritz sign of an edge is (letter exponent) × (`+1` for a shaded slot, `−1` for an unshaded
  slot).

**Tower lemma** (`taitEdges_stabilise`, `stabilise_edge`, `stabilise_pendant_fresh`). Unfolding
one level, `β ↦ β σ_{n−1}^{e}` from `B_n` to `B_{n+1}` (the Hecke inclusion followed by one
letter), appends exactly one edge and changes nothing else:
* a **loop** at the region `(n, 0)` when `n` is odd;
* a **pendant edge** from the region of slot `n − 1` to the new region `(n + 1, 0)` when `n` is
  even, and `(n + 1, 0)` occurs in no other edge.

**Laplacian.** `lapEntry E` is the signed (Goeritz) Laplacian of an edge list. A loop does not
change it (`lapEntry_loop`). A pendant edge changes it only by the rank-one term of that edge
(`lapEntry_append`). Grounded at its attachment vertex, a pendant edge of weight `s` is the
one-point gluing (`ConductanceComplexity.det_wedge`) of the old network with a single edge, so the
grounded determinant is multiplied by `s` (`pendant_det`); with `s = ±1` the absolute value is
unchanged. So the knot determinant, `|det|` of the reduced Goeritz matrix (Gordon–Litherland,
cited), is the same at every level of the tower.

**Explicit cases** (`trefoil_edges`, `electron_edges`, `t34_edges`, … and `*_det`). The Tait graph
of `σ₀^3` is the 3-cycle (determinant 3), of the Hopf word `σ₀^2` the digon (2), of the electron
word `σ₀σ₁σ₀` the digon plus a pendant (2), of `(σ₀σ₁)^4 = T(3,4)` the signed wheel `W₄` (|det| 3),
of `(σ₀σ₁)^5 = T(3,5)` the signed wheel `W₅` (|det| 1), of `T(2,5)` the 5-cycle (5), and of the
figure-eight `(σ₀σ₁⁻¹)^2` a triangle with one doubled edge (5), as in `GluedKnotModels`.

**Network gluing (conjecture class).** `PatchNetworkReadout` states, as a conjecture, that a patch
of a glued q-sphere (`GluedSphereKnotsTransfer`, Model B) reads out a braid word so that refining
the patch is one unfolding step and gluing patches side by side is the juxtaposition of braids
(the `n`-axis of the convolution grid). It has no instance here. Conditional on it, refining a
patch changes its Tait network by exactly one loop or one pendant edge (`refine_adds_one_edge`).

No `sorry`, no `axiom`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.TaitGraphTower

/-- A letter `σ_i^e`, written `(i, e)` with `i` 0-indexed. -/
abbrev Letter := ℕ × ℤ
/-- A braid word. -/
abbrev Word := List Letter
/-- A region of the closed-braid diagram: `(slot, index)`. -/
abbrev Region := ℕ × ℕ
/-- A signed edge `(u, v, s)` of the Tait graph. -/
abbrev Edge := Region × Region × ℤ

/-- The slot of a letter: `σ_i` sits in slot `i + 1`. -/
def slot (l : Letter) : ℕ := l.1 + 1

/-- The number of letters among the first `t` of `w` lying in slot `j`. -/
def cnt (w : Word) (j t : ℕ) : ℕ := ((w.take t).filter (fun l => decide (slot l = j))).length

/-- The number of crossings in slot `j`. -/
def tot (w : Word) (j : ℕ) : ℕ := cnt w j w.length

/-- The region of slot `j` at position `t` of the word. -/
def region (w : Word) (j t : ℕ) : Region :=
  (j, if tot w j = 0 then 0 else cnt w j t % tot w j)

/-- The signed Tait edge of the letter `l` at position `t` of `w`. -/
def edgeAt (w : Word) (t : ℕ) (l : Letter) : Edge :=
  if slot l % 2 = 1 then (region w (slot l) t, region w (slot l) (t + 1), l.2)
  else (region w (slot l - 1) t, region w (slot l + 1) t, -l.2)

/-- The signed Tait graph of the closure of `w`, as its list of edges. -/
def taitEdges (w : Word) : List Edge := w.mapIdx (fun t l => edgeAt w t l)

/-! ## Counting lemmas -/

lemma cnt_append_of_le (w : Word) (x : Letter) (j t : ℕ) (ht : t ≤ w.length) :
    cnt (w ++ [x]) j t = cnt w j t := by
  simp [cnt, List.take_append_of_le_length ht]

lemma tot_append (w : Word) (x : Letter) (j : ℕ) :
    tot (w ++ [x]) j = tot w j + if slot x = j then 1 else 0 := by
  unfold tot cnt
  simp only [List.length_append, List.length_singleton, List.take_length]
  rw [List.take_of_length_le (by simp), List.filter_append, List.length_append]
  by_cases h : slot x = j <;> simp [h]

lemma tot_eq_zero (w : Word) (j : ℕ) (h : ∀ l ∈ w, slot l ≠ j) : tot w j = 0 := by
  unfold tot cnt
  rw [List.take_length, List.length_eq_zero_iff, List.filter_eq_nil_iff]
  intro l hl
  simpa using h l hl

lemma region_fst (w : Word) (j t : ℕ) : (region w j t).1 = j := rfl

/-- Appending a letter in a slot that `w` does not use leaves every old region unchanged. -/
lemma region_append (w : Word) (x : Letter) (j t : ℕ) (ht : t ≤ w.length)
    (hx : ∀ l ∈ w, slot l ≠ slot x) : region (w ++ [x]) j t = region w j t := by
  unfold region
  by_cases hj : slot x = j
  · subst hj
    have h0 : tot w (slot x) = 0 := tot_eq_zero w _ hx
    have h1 : tot (w ++ [x]) (slot x) = 1 := by rw [tot_append, h0]; simp
    simp [h0, h1, Nat.mod_one]
  · rw [tot_append, if_neg hj, add_zero, cnt_append_of_le _ _ _ _ ht]

lemma edgeAt_append (w : Word) (x : Letter) (t : ℕ) (l : Letter) (ht : t < w.length)
    (hx : ∀ l ∈ w, slot l ≠ slot x) : edgeAt (w ++ [x]) t l = edgeAt w t l := by
  unfold edgeAt
  split_ifs <;>
    simp [region_append w x _ _ (Nat.le_of_lt ht) hx, region_append w x _ _ ht hx]

/-! ## The tower lemma -/

/-- **Unfolding appends one edge.** Appending a letter in an unused slot keeps every old Tait edge
and adds exactly the edge of the new letter. -/
theorem taitEdges_append (w : Word) (x : Letter) (hx : ∀ l ∈ w, slot l ≠ slot x) :
    taitEdges (w ++ [x]) = taitEdges w ++ [edgeAt (w ++ [x]) w.length x] := by
  unfold taitEdges
  rw [List.mapIdx_append]
  congr 1
  · apply List.ext_getElem (by simp)
    intro i h1 h2
    simp only [List.getElem_mapIdx]
    have hi : i < w.length := by simpa using h1
    rw [edgeAt_append w x i _ hi hx]
  · simp

lemma slot_stab (n : ℕ) (hn : 1 ≤ n) (e : ℤ) : slot ((n - 1, e) : Letter) = n := by
  simp [slot]; omega

/-- The edge added by the unfolding `β ↦ β σ_{n−1}^e`: a loop at `(n, 0)` for odd `n`, and a
pendant edge from slot `n − 1` to the new region `(n + 1, 0)` for even `n`. -/
theorem stabilise_edge (w : Word) (n : ℕ) (hn : 1 ≤ n) (hw : ∀ l ∈ w, slot l < n) (e : ℤ) :
    edgeAt (w ++ [((n - 1, e) : Letter)]) w.length (n - 1, e) =
      if n % 2 = 1 then (((n, 0) : Region), ((n, 0) : Region), e)
      else (region w (n - 1) w.length, ((n + 1, 0) : Region), -e) := by
  have hs := slot_stab n hn e
  have hx : ∀ l ∈ w, slot l ≠ slot ((n - 1, e) : Letter) := by
    intro l hl; rw [hs]; exact Nat.ne_of_lt (hw l hl)
  have h0 : tot w n = 0 := tot_eq_zero w n (fun l hl => by rw [← hs]; exact hx l hl)
  have h1 : tot (w ++ [((n - 1, e) : Letter)]) n = 1 := by rw [tot_append, h0, hs]; simp
  have hn1 : tot w (n + 1) = 0 :=
    tot_eq_zero w (n + 1) (fun l hl => by have := hw l hl; omega)
  have hn1' : tot (w ++ [((n - 1, e) : Letter)]) (n + 1) = 0 := by
    rw [tot_append, hn1, hs]; simp
  unfold edgeAt
  rw [hs]
  split_ifs with h
  · simp [region, h1, Nat.mod_one]
  · rw [region_append w _ _ _ le_rfl hx]
    simp [region, hn1']

/-- The new vertex `(n + 1, 0)` is fresh: every edge of `β ∈ B_n` stays in slots `≤ n`. -/
theorem taitEdges_slots_le (w : Word) (n : ℕ) (hw : ∀ l ∈ w, slot l < n) :
    ∀ ed ∈ taitEdges w, ed.1.1 ≤ n ∧ ed.2.1.1 ≤ n := by
  intro ed hed
  unfold taitEdges at hed
  rw [List.mem_mapIdx] at hed
  obtain ⟨i, hi, rfl⟩ := hed
  have hl := hw _ (List.getElem_mem hi)
  unfold edgeAt
  split_ifs <;> simp [region_fst] <;> omega

/-- **Tower lemma.** For `β ∈ B_n` (all letters in slots `< n`), the Tait graph of the unfolding
`β σ_{n−1}^e ∈ B_{n+1}` is the Tait graph of `β` with exactly one edge appended: a loop for odd
`n`, a pendant edge for even `n`. -/
theorem taitEdges_stabilise (w : Word) (n : ℕ) (hn : 1 ≤ n) (hw : ∀ l ∈ w, slot l < n) (e : ℤ) :
    taitEdges (w ++ [((n - 1, e) : Letter)]) = taitEdges w ++
      [if n % 2 = 1 then (((n, 0) : Region), ((n, 0) : Region), e)
       else (region w (n - 1) w.length, ((n + 1, 0) : Region), -e)] := by
  have hs := slot_stab n hn e
  rw [taitEdges_append w _ (fun l hl => by rw [hs]; exact Nat.ne_of_lt (hw l hl)),
    stabilise_edge w n hn hw e]

/-- In the pendant case the new vertex `(n + 1, 0)` lies on no old edge, so it has degree one. -/
theorem stabilise_pendant_fresh (w : Word) (n : ℕ) (hw : ∀ l ∈ w, slot l < n) :
    ∀ ed ∈ taitEdges w, ed.1 ≠ ((n + 1, 0) : Region) ∧ ed.2.1 ≠ ((n + 1, 0) : Region) := by
  intro ed hed
  obtain ⟨h1, h2⟩ := taitEdges_slots_le w n hw ed hed
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rw [h] at h1; simp at h1
  · rw [h] at h2; simp at h2

/-- The unfolded word stays in range for the next step: all its letters lie in slots `< n + 1`. -/
lemma stab_slots_lt (w : Word) (n : ℕ) (hn : 1 ≤ n) (hw : ∀ l ∈ w, slot l < n) (e : ℤ) :
    ∀ l ∈ w ++ [((n - 1, e) : Letter)], slot l < n + 1 := by
  intro l hl
  rcases List.mem_append.1 hl with h | h
  · exact Nat.lt_succ_of_lt (hw l h)
  · simp at h; subst h; rw [slot_stab n hn e]; omega

/-! ## The signed Laplacian of an edge list -/

/-- The signed (Goeritz) Laplacian of an edge list: `Σ_{(u,v,s)} s (δ_u − δ_v)(δ_u − δ_v)ᵀ`. -/
def lapEntry (E : List Edge) (a b : Region) : ℤ :=
  (E.map fun ed => ed.2.2 * ((if a = ed.1 then 1 else 0) - (if a = ed.2.1 then 1 else 0)) *
    ((if b = ed.1 then 1 else 0) - (if b = ed.2.1 then 1 else 0))).sum

/-- Appending an edge adds its rank-one term. -/
lemma lapEntry_append (E : List Edge) (u v : Region) (s : ℤ) (a b : Region) :
    lapEntry (E ++ [(u, v, s)]) a b = lapEntry E a b +
      s * ((if a = u then 1 else 0) - (if a = v then 1 else 0)) *
        ((if b = u then 1 else 0) - (if b = v then 1 else 0)) := by
  simp [lapEntry]

/-- **A loop does not change the Laplacian.** -/
theorem lapEntry_loop (E : List Edge) (u : Region) (s : ℤ) (a b : Region) :
    lapEntry (E ++ [(u, u, s)]) a b = lapEntry E a b := by
  rw [lapEntry_append]; simp

/-- **A pendant edge only touches its two endpoints.** Away from `v` and the new vertex `x`, the
Laplacian of `E` plus the pendant edge `(v, x, s)` equals that of `E`. -/
theorem lapEntry_pendant_off (E : List Edge) (v x : Region) (s : ℤ) (a b : Region)
    (ha : a ≠ v ∧ a ≠ x) : lapEntry (E ++ [(v, x, s)]) a b = lapEntry E a b := by
  rw [lapEntry_append]; simp [ha.1, ha.2]

open QOU.MTower.ConductanceComplexity Matrix in
/-- **A pendant edge of weight `s`, grounded at its attachment vertex, multiplies the reduced
determinant by `s`.** The new vertex is the one vertex of `Unit`; it sees only the grounded vertex
(weight `s`) and nothing on the old side, which is exactly the one-point gluing of
`ConductanceComplexity.det_wedge`. -/
theorem pendant_det {R : Type*} [CommRing R] {V : Type*} [Fintype V] [DecidableEq V]
    (c : V → V → R) (s₀ : V → R) (s : R) :
    (reducedLap (wedgeC c (fun _ _ : Unit => (0 : R))) (Sum.elim s₀ (fun _ : Unit => s))).det =
      s * (reducedLap c s₀).det := by
  rw [det_wedge, mul_comm]
  congr 1
  simp [reducedLap, Matrix.det_unique]

/-! ## Explicit cases -/

/-- `σ₀^3` (trefoil `T(2,3)`, in `B₂`): the 3-cycle. -/
theorem trefoil_edges :
    taitEdges [(0, 1), (0, 1), (0, 1)] =
      [((1, 0), (1, 1), 1), ((1, 1), (1, 2), 1), ((1, 2), (1, 0), 1)] := by decide

/-- One unfolding of the trefoil, `σ₀^3 σ₁ ∈ B₃`: the 3-cycle plus a pendant edge to `(3, 0)`. -/
theorem trefoil_unfold1_edges :
    taitEdges [(0, 1), (0, 1), (0, 1), (1, 1)] =
      [((1, 0), (1, 1), 1), ((1, 1), (1, 2), 1), ((1, 2), (1, 0), 1), ((1, 0), (3, 0), -1)] := by
  decide

/-- Two unfoldings, `σ₀^3 σ₁ σ₂ ∈ B₄`: the same, plus a loop at `(3, 0)`. -/
theorem trefoil_unfold2_edges :
    taitEdges [(0, 1), (0, 1), (0, 1), (1, 1), (2, 1)] =
      [((1, 0), (1, 1), 1), ((1, 1), (1, 2), 1), ((1, 2), (1, 0), 1), ((1, 0), (3, 0), -1),
        ((3, 0), (3, 0), 1)] := by decide

/-- The Hopf word `σ₀^2 ∈ B₂`: the digon. -/
theorem hopf_edges : taitEdges [(0, 1), (0, 1)] = [((1, 0), (1, 1), 1), ((1, 1), (1, 0), 1)] := by
  decide

/-- The electron word `σ₀σ₁σ₀ ∈ B₃`: the digon (the Hopf graph) plus a pendant edge to `(3, 0)`. -/
theorem electron_edges :
    taitEdges [(0, 1), (1, 1), (0, 1)] =
      [((1, 0), (1, 1), 1), ((1, 1), (3, 0), -1), ((1, 1), (1, 0), 1)] := by decide

/-- `σ₀^5` (`T(2,5)`): the 5-cycle. -/
theorem t25_edges :
    taitEdges [(0, 1), (0, 1), (0, 1), (0, 1), (0, 1)] =
      [((1, 0), (1, 1), 1), ((1, 1), (1, 2), 1), ((1, 2), (1, 3), 1), ((1, 3), (1, 4), 1),
        ((1, 4), (1, 0), 1)] := by decide

/-- `(σ₀σ₁)^4` (`T(3,4)`): the signed wheel `W₄`, rim `+1`, spokes to the outside `(3, 0)` `−1`. -/
theorem t34_edges :
    taitEdges [(0, 1), (1, 1), (0, 1), (1, 1), (0, 1), (1, 1), (0, 1), (1, 1)] =
      [((1, 0), (1, 1), 1), ((1, 1), (3, 0), -1), ((1, 1), (1, 2), 1), ((1, 2), (3, 0), -1),
        ((1, 2), (1, 3), 1), ((1, 3), (3, 0), -1), ((1, 3), (1, 0), 1), ((1, 0), (3, 0), -1)] := by
  decide

/-- The figure-eight `(σ₀σ₁⁻¹)^2`: a triangle on `(1,0), (1,1), (3,0)` with the edge
`(1,0)–(1,1)` doubled. -/
theorem fig8_edges :
    taitEdges [(0, 1), (1, -1), (0, 1), (1, -1)] =
      [((1, 0), (1, 1), 1), ((1, 1), (3, 0), 1), ((1, 1), (1, 0), 1), ((1, 0), (3, 0), 1)] := by
  decide

/-! ### Reduced Goeritz determinants -/

/-- The reduced Goeritz matrix: the signed Laplacian on the vertices `V 1, …, V k`, with `V 0`
grounded (its row and column deleted). -/
def redMat (E : List Edge) {k : ℕ} (V : Fin (k + 1) → Region) : Matrix (Fin k) (Fin k) ℤ :=
  fun i j => lapEntry E (V i.succ) (V j.succ)

open Matrix

theorem trefoil_det :
    (redMat (taitEdges [(0, 1), (0, 1), (0, 1)]) ![(1, 0), (1, 1), (1, 2)]).det = 3 := by
  rw [trefoil_edges]
  have : redMat [((1, 0), (1, 1), 1), ((1, 1), (1, 2), 1), ((1, 2), (1, 0), 1)]
      ![(1, 0), (1, 1), (1, 2)] = !![2, -1; -1, 2] := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  rw [this]; simp [det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

/-- After two unfoldings the determinant is still 3 (the pendant vertex `(3, 0)` is kept, the loop
is invisible). -/
theorem trefoil_unfold2_det :
    (redMat (taitEdges [(0, 1), (0, 1), (0, 1), (1, 1), (2, 1)])
      ![(1, 0), (1, 1), (1, 2), (3, 0)]).det = -3 := by
  rw [trefoil_unfold2_edges]
  have : redMat [((1, 0), (1, 1), 1), ((1, 1), (1, 2), 1), ((1, 2), (1, 0), 1),
      ((1, 0), (3, 0), -1), ((3, 0), (3, 0), 1)] ![(1, 0), (1, 1), (1, 2), (3, 0)] =
      !![2, -1, 0; -1, 2, 0; 0, 0, -1] := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  rw [this]; simp [det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

theorem hopf_det : (redMat (taitEdges [(0, 1), (0, 1)]) ![(1, 0), (1, 1)]).det = 2 := by
  rw [hopf_edges]
  have : redMat [((1, 0), (1, 1), 1), ((1, 1), (1, 0), 1)] ![(1, 0), (1, 1)] = !![2] := by
    ext i j; fin_cases i; fin_cases j; decide
  rw [this]; simp

theorem electron_det :
    (redMat (taitEdges [(0, 1), (1, 1), (0, 1)]) ![(1, 0), (1, 1), (3, 0)]).det = -2 := by
  rw [electron_edges]
  have : redMat [((1, 0), (1, 1), 1), ((1, 1), (3, 0), -1), ((1, 1), (1, 0), 1)]
      ![(1, 0), (1, 1), (3, 0)] = !![1, 1; 1, -1] := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  rw [this]; simp [det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

theorem t25_det :
    (redMat (taitEdges [(0, 1), (0, 1), (0, 1), (0, 1), (0, 1)])
      ![(1, 0), (1, 1), (1, 2), (1, 3), (1, 4)]).det = 5 := by
  rw [t25_edges]
  have : redMat [((1, 0), (1, 1), 1), ((1, 1), (1, 2), 1), ((1, 2), (1, 3), 1),
      ((1, 3), (1, 4), 1), ((1, 4), (1, 0), 1)] ![(1, 0), (1, 1), (1, 2), (1, 3), (1, 4)] =
      !![2, -1, 0, 0; -1, 2, -1, 0; 0, -1, 2, -1; 0, 0, -1, 2] := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  rw [this]; simp [det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

/-- `T(3,4)`: the signed wheel grounded at the hub has determinant `−3`, so `det T(3,4) = 3`. The
unsigned wheel `W₄` has 45 spanning trees: the signs matter for this non-alternating diagram. -/
theorem t34_det :
    (redMat (taitEdges [(0, 1), (1, 1), (0, 1), (1, 1), (0, 1), (1, 1), (0, 1), (1, 1)])
      ![(3, 0), (1, 0), (1, 1), (1, 2), (1, 3)]).det = -3 := by
  rw [t34_edges]
  have : redMat [((1, 0), (1, 1), 1), ((1, 1), (3, 0), -1), ((1, 1), (1, 2), 1),
      ((1, 2), (3, 0), -1), ((1, 2), (1, 3), 1), ((1, 3), (3, 0), -1), ((1, 3), (1, 0), 1),
      ((1, 0), (3, 0), -1)] ![(3, 0), (1, 0), (1, 1), (1, 2), (1, 3)] =
      !![1, -1, 0, -1; -1, 1, -1, 0; 0, -1, 1, -1; -1, 0, -1, 1] := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  rw [this]; simp [det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

theorem fig8_det :
    (redMat (taitEdges [(0, 1), (1, -1), (0, 1), (1, -1)]) ![(3, 0), (1, 0), (1, 1)]).det = 5 := by
  rw [fig8_edges]
  have : redMat [((1, 0), (1, 1), 1), ((1, 1), (3, 0), 1), ((1, 1), (1, 0), 1),
      ((1, 0), (3, 0), 1)] ![(3, 0), (1, 0), (1, 1)] = !![3, -2; -2, 3] := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  rw [this]; simp [det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

/-! ## Network gluing: a conjecture class -/

/-- Shift a word by `k` strands (place it to the right of `k` other strands). -/
def shiftWord (k : ℕ) (w : Word) : Word := w.map fun l => (l.1 + k, l.2)

/-- **Conjecture (network readout of a glued-sphere patch).** A patch of the shared region of two
glued q-sphere networks (`GluedSphereKnotsTransfer`, Model B: crossings only on interior edges)
reads out a braid word on `index P` strands, so that:
* refining the patch is one unfolding step of the Hecke tower, `β ↦ β σ_{n−1}^{e}`;
* gluing two patches side by side is the juxtaposition of their braids (`n₁ + n₂` strands), the
  `n`-axis of the knot-indexed convolution grid.

This is a statement about electrical networks and braid words only. It has no instance in the
corpus; refinement is known only to multiply cell counts by at most 4
(`GluedSphere.fine_cells_le`). -/
class PatchNetworkReadout (Patch : Type*) where
  /-- Strand number of the braid read off a patch. -/
  index : Patch → ℕ
  /-- The braid word read off a patch. -/
  readout : Patch → Word
  /-- Refinement of the patch network. -/
  refine : Patch → Patch
  /-- Side-by-side gluing of two patch networks. -/
  glue : Patch → Patch → Patch
  /-- The readout is a braid word in `B_{index P}`. -/
  readout_slots : ∀ P, ∀ l ∈ readout P, slot l < index P
  /-- At least one strand. -/
  index_pos : ∀ P, 1 ≤ index P
  /-- Refining a patch is one unfolding step: one more strand and one more letter. -/
  refine_index : ∀ P, index (refine P) = index P + 1
  refine_readout : ∀ P, ∃ e : ℤ, (e = 1 ∨ e = -1) ∧
    readout (refine P) = readout P ++ [((index P - 1, e) : Letter)]
  /-- Gluing patches side by side juxtaposes their braids. -/
  glue_index : ∀ P Q, index (glue P Q) = index P + index Q
  glue_readout : ∀ P Q, readout (glue P Q) = readout P ++ shiftWord (index P) (readout Q)

/-- **Conditional on `PatchNetworkReadout`:** refining a patch changes its Tait network by exactly
one appended edge, a loop or a pendant edge on a fresh vertex. Hence (`lapEntry_loop`,
`pendant_det`) the knot determinant of the patch is the same at every refinement level. -/
theorem refine_adds_one_edge {Patch : Type*} [PatchNetworkReadout Patch] (P : Patch) :
    ∃ ed : Edge, taitEdges (PatchNetworkReadout.readout (PatchNetworkReadout.refine P)) =
      taitEdges (PatchNetworkReadout.readout P) ++ [ed] ∧
      (ed.1 = ed.2.1 ∨ (ed.2.1 = (PatchNetworkReadout.index P + 1, 0) ∧
        ∀ f ∈ taitEdges (PatchNetworkReadout.readout P), f.1 ≠ ed.2.1 ∧ f.2.1 ≠ ed.2.1)) := by
  obtain ⟨e, -, he⟩ := PatchNetworkReadout.refine_readout P
  set n := PatchNetworkReadout.index P
  have hn := PatchNetworkReadout.index_pos P
  have hw := PatchNetworkReadout.readout_slots P
  rw [he, taitEdges_stabilise _ n hn hw e]
  refine ⟨_, rfl, ?_⟩
  split_ifs
  · exact Or.inl rfl
  · exact Or.inr ⟨rfl, stabilise_pendant_fresh _ n hw⟩

end QOU.BraidsAndKnots.TaitGraphTower
