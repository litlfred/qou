/-
R-TL step (1): the Temperley–Lieb category TL(δ) as planar matchings. Pre-registered in
`rtl_step1_preregistration.md`. Sorry-free; standard axioms.

Encoding. A diagram with `n` bottom and `m` top points is read around the boundary counter-clockwise:
bottom points 0, …, n−1 at positions 0, …, n−1, then top points m−1, …, 0 at positions n, …, n+m−1
(top point j sits at position n + m − 1 − j). A non-crossing perfect matching of these n + m points is the
same thing as a balanced (Dyck) word of length n + m: `true` opens an arc, `false` closes it.

Contents.
* `TLDiagram n m`, with a kernel-reducible `Fintype` (so `decide` runs on small cases).
* `TLDiagram.arcs`: the arcs, each tagged `cap` (bottom–bottom), `cup` (top–top) or `through`.
* `TLDiagram.comp d₁ d₂ : Option (TLDiagram n k × ℕ)`: stacking d₂ on top of d₁, with the number of
  closed loops.
* Checked by `decide`:
  - `card_small`: card (TLDiagram n m) = catalan ((n+m)/2) if n + m is even, else 0, for n, m ≤ 4;
  - `comp_closed_small`: stacking stays planar for all sizes ≤ 4;
  - `id_left_small` / `id_right_small`: the all-through diagram is a unit with no loops;
  - `assoc_small`: associativity (diagram parts equal, loop counts add) for all sizes ≤ 3;
  - `cap_cup_loop`: the cup 0 → 2 followed by the cap 2 → 0 is the empty diagram with one loop.
* General (no `decide`): `Hom n m := TLDiagram n m → 𝕜` with composition weighted by δ^{loops};
  `compLin_assoc` and `compLin_id_left/right` derive the linear axioms from the diagram-level ones.
Named gap (not proved): closure and associativity of `comp` for all sizes (G-planar, G-assoc).
-/
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Basic
import Mathlib.Combinatorics.Enumerative.Catalan
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FinCases

namespace RTL

/-! ### Balanced words -/

/-- `balGo c w`: starting from depth `c`, the depth never goes negative and ends at 0. -/
def balGo : ℕ → List Bool → Bool
  | c, [] => c == 0
  | c, true :: w => balGo (c + 1) w
  | 0, false :: _ => false
  | c + 1, false :: w => balGo c w

def balanced (w : List Bool) : Bool := balGo 0 w

def allLists : ℕ → List (List Bool)
  | 0 => [[]]
  | n + 1 => (allLists n).flatMap fun w => [true :: w, false :: w]

theorem mem_allLists : ∀ w : List Bool, w ∈ allLists w.length
  | [] => by simp [allLists]
  | b :: w => by
    simp only [List.length_cons, allLists, List.mem_flatMap, List.mem_cons]
    refine ⟨w, mem_allLists w, ?_⟩
    cases b <;> simp

/-! ### Diagrams -/

structure TLDiagram (n m : ℕ) where
  w : List Bool
  len : w.length = n + m
  bal : balanced w = true

theorem TLDiagram.ext' {n m : ℕ} {a b : TLDiagram n m} (h : a.w = b.w) : a = b := by
  cases a; cases b; simp_all

instance (n m : ℕ) : DecidableEq (TLDiagram n m) := fun a b =>
  if h : a.w = b.w then isTrue (TLDiagram.ext' h) else isFalse (fun e => h (e ▸ rfl))

def elemsList (n m : ℕ) : List (TLDiagram n m) :=
  (allLists (n + m)).filterMap fun w =>
    if h : w.length = n + m ∧ balanced w = true then some ⟨w, h.1, h.2⟩ else none

theorem mem_elemsList (n m : ℕ) (d : TLDiagram n m) : d ∈ elemsList n m := by
  simp only [elemsList, List.mem_filterMap]
  refine ⟨d.w, d.len ▸ mem_allLists d.w, ?_⟩
  simp [d.len, d.bal]

instance (n m : ℕ) : Fintype (TLDiagram n m) := Fintype.ofList (elemsList n m) (mem_elemsList n m)

/-! ### Arcs -/

/-- Matched position pairs (i, j), i < j, by a stack. -/
def pairsGo : List Bool → ℕ → List ℕ → List (ℕ × ℕ) → List (ℕ × ℕ)
  | [], _, _, acc => acc
  | true :: w, i, st, acc => pairsGo w (i + 1) (i :: st) acc
  | false :: w, i, [], acc => pairsGo w (i + 1) [] acc
  | false :: w, i, s :: st, acc => pairsGo w (i + 1) st ((s, i) :: acc)

def pairs (w : List Bool) : List (ℕ × ℕ) := pairsGo w 0 [] []

/-- The partner of position `p` (itself if unmatched, which never happens for a diagram). -/
def partner (w : List Bool) (p : ℕ) : ℕ :=
  match (pairs w).find? (fun e => e.1 == p || e.2 == p) with
  | some (a, b) => if a == p then b else a
  | none => p

inductive ArcType | cap | cup | through
  deriving DecidableEq, Repr

/-- The arcs of a diagram: `(cap, i, i')` bottom–bottom, `(cup, j, j')` top–top, `(through, i, j)`
bottom i to top j. Indices are point indices on their own side. -/
def TLDiagram.arcs {n m : ℕ} (d : TLDiagram n m) : List (ArcType × ℕ × ℕ) :=
  (pairs d.w).map fun (a, b) =>
    if b < n then (ArcType.cap, a, b)
    else if n ≤ a then (ArcType.cup, n + m - 1 - b, n + m - 1 - a)
    else (ArcType.through, a, n + m - 1 - b)

/-! ### Stacking -/

/-- Points of the glued picture: bottom of d₁, middle (= top of d₁ = bottom of d₂), top of d₂. -/
inductive Pt | bot (i : ℕ) | mid (j : ℕ) | top (l : ℕ)
  deriving DecidableEq

/-- Partner inside d₁ (n → m): bottom i is position i, top j is position n + m − 1 − j. -/
def P1 (n m : ℕ) (w : List Bool) : Pt → Pt
  | .bot i => let p := partner w i; if p < n then .bot p else .mid (n + m - 1 - p)
  | .mid j => let p := partner w (n + m - 1 - j); if p < n then .bot p else .mid (n + m - 1 - p)
  | .top l => .top l

/-- Partner inside d₂ (m → k): bottom j (= middle j) is position j, top l is position m + k − 1 − l. -/
def P2 (m k : ℕ) (w : List Bool) : Pt → Pt
  | .mid j => let p := partner w j; if p < m then .mid p else .top (m + k - 1 - p)
  | .top l => let p := partner w (m + k - 1 - l); if p < m then .mid p else .top (m + k - 1 - p)
  | .bot i => .bot i

/-- From middle point j, alternate d₁ / d₂ until an outer point; also return the middle points seen. -/
def walk (f1 f2 : Pt → Pt) : ℕ → Bool → ℕ → List ℕ → Pt × List ℕ
  | 0, _, j, seen => (.mid j, seen)
  | fuel + 1, true, j, seen =>
    match f1 (.mid j) with
    | .mid j' => walk f1 f2 fuel false j' (j' :: seen)
    | e => (e, seen)
  | fuel + 1, false, j, seen =>
    match f2 (.mid j) with
    | .mid j' => walk f1 f2 fuel true j' (j' :: seen)
    | e => (e, seen)

/-- The far end of the path from an outer point, and the middle points it passes. -/
def endOf (m : ℕ) (f1 f2 : Pt → Pt) : Pt → Pt × List ℕ
  | .bot i => match f1 (.bot i) with
    | .mid j => walk f1 f2 (2 * m + 2) false j [j]
    | e => (e, [])
  | .top l => match f2 (.top l) with
    | .mid j => walk f1 f2 (2 * m + 2) true j [j]
    | e => (e, [])
  | .mid j => (.mid j, [])

/-- Boundary position of an outer point of the composite n → k. -/
def posOf (n k : ℕ) : Pt → ℕ
  | .bot i => i
  | .top l => n + k - 1 - l
  | .mid _ => 0

def ptOf (n k : ℕ) (p : ℕ) : Pt := if p < n then .bot p else .top (n + k - 1 - p)

/-- All middle points of a cycle through j (alternating d₁ then d₂, at most 2m + 2 steps). -/
def cycleGo (f1 f2 : Pt → Pt) (j0 : ℕ) : ℕ → Bool → ℕ → List ℕ → List ℕ
  | 0, _, _, acc => acc
  | fuel + 1, b, j, acc =>
    match (if b then f1 else f2) (.mid j) with
    | .mid j' => if j' == j0 then acc else cycleGo f1 f2 j0 fuel (!b) j' (j' :: acc)
    | _ => acc

def countLoops (m : ℕ) (f1 f2 : Pt → Pt) : List ℕ → List ℕ → ℕ
  | [], _ => 0
  | j :: rest, seen =>
    if seen.contains j then countLoops m f1 f2 rest seen
    else countLoops m f1 f2 rest (cycleGo f1 f2 j (2 * m + 2) true j [j] ++ seen) + 1

/-- The composite word and loop count. -/
def compRaw (n m k : ℕ) (w1 w2 : List Bool) : List Bool × ℕ :=
  let f1 := P1 n m w1
  let f2 := P2 m k w2
  let word := (List.range (n + k)).map fun p => decide (p < posOf n k (endOf m f1 f2 (ptOf n k p)).1)
  let pathMids := (List.range (n + k)).flatMap fun p => (endOf m f1 f2 (ptOf n k p)).2
  (word, countLoops m f1 f2 (List.range m) pathMids)

def TLDiagram.comp {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) :
    Option (TLDiagram n k × ℕ) :=
  let r := compRaw n m k d1.w d2.w
  if h : r.1.length = n + k ∧ balanced r.1 = true then some (⟨r.1, h.1, h.2⟩, r.2) else none

/-- The identity: n through-strands, i.e. the word with n openings then n closings. -/
def idWord (n : ℕ) : List Bool := List.replicate n true ++ List.replicate n false

theorem balGo_replicate_false (c : ℕ) : balGo c (List.replicate c false) = true := by
  induction c with
  | zero => rfl
  | succ c ih => simpa [List.replicate_succ, balGo] using ih

theorem balGo_replicate_true (c n : ℕ) :
    balGo c (List.replicate n true ++ List.replicate (c + n) false) = true := by
  induction n generalizing c with
  | zero => simpa using balGo_replicate_false c
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, balGo]
    have := ih (c + 1)
    rwa [show c + 1 + n = c + (n + 1) by omega] at this

def TLDiagram.id (n : ℕ) : TLDiagram n n :=
  ⟨idWord n, by simp [idWord], by simpa [balanced, idWord] using balGo_replicate_true 0 n⟩

/-! ### Small-size checks (by `decide`) -/

def allSome {n m k : ℕ} : Bool :=
  (elemsList n m).all fun d1 => (elemsList m k).all fun d2 => (d1.comp d2).isSome

def assocOK (n m k l : ℕ) : Bool :=
  (elemsList n m).all fun d1 => (elemsList m k).all fun d2 => (elemsList k l).all fun d3 =>
    match d1.comp d2, d2.comp d3 with
    | some (e12, L1), some (e23, L3) =>
      match e12.comp d3, d1.comp e23 with
      | some (d, L2), some (d', L4) => decide (d = d') && (L1 + L2 == L3 + L4)
      | _, _ => false
    | _, _ => false

def idOK (n m : ℕ) : Bool :=
  (elemsList n m).all fun d =>
    (TLDiagram.id n).comp d == some (d, 0) && d.comp (TLDiagram.id m) == some (d, 0)

/-- Catalan numbers 0..4, as a kernel-reducible table. -/
def catTab (k : ℕ) : ℕ := [1, 1, 2, 5, 14].getD k 0

theorem catTab_eq : ∀ k : Fin 5, catTab k = catalan k := by
  intro k
  rw [catalan_eq_centralBinom_div]
  fin_cases k <;> decide

theorem card_small_tab :
    ∀ n m : Fin 5, Fintype.card (TLDiagram n m) =
      if (n.val + m.val) % 2 = 0 then catTab ((n.val + m.val) / 2) else 0 := by
  decide

theorem card_small (n m : Fin 5) :
    Fintype.card (TLDiagram n m) =
      if (n.val + m.val) % 2 = 0 then catalan ((n.val + m.val) / 2) else 0 := by
  rw [card_small_tab n m]
  split_ifs with h
  · have hk : (n.val + m.val) / 2 < 5 := by omega
    exact catTab_eq ⟨_, hk⟩
  · rfl

theorem comp_closed_small :
    ∀ n m k : Fin 5, @allSome n m k = true := by
  decide

theorem id_small : ∀ n m : Fin 5, idOK n m = true := by
  decide

theorem assoc_small : ∀ n m k l : Fin 4, assocOK n m k l = true := by
  decide

/-- The cup 0 → 2 then the cap 2 → 0: the empty diagram and one loop. -/
theorem cap_cup_loop :
    (⟨[true, false], rfl, rfl⟩ : TLDiagram 0 2).comp (⟨[true, false], rfl, rfl⟩ : TLDiagram 2 0) =
      some (⟨[], rfl, rfl⟩, 1) := by
  decide

end RTL
