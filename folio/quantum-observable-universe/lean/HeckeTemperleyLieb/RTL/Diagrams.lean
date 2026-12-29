/-
R-TL step (1) [moved to the library from computations/probes/mtower/rtl_tl_diagrams.lean so that ρ and the injectivity glue can import it]: the Temperley–Lieb category TL(δ) as planar matchings. Pre-registered in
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
* General (all n, m): `openSet_injective` (a diagram is fixed by its arcs' left ends); `balGo_iff`, `equivDyck`
  (diagrams n → m with n + m = 2k ≃ Mathlib Dyck words of semilength k) and `card_general`
  (card = catalan ((n+m)/2) if n + m even, else 0).
-/
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic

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

/-! ### The linear category TL(δ) -/

section Linear

variable {𝕜 : Type*} [CommRing 𝕜] (δ : 𝕜)

/-- Morphisms n → m: 𝕜-linear combinations of diagrams. -/
abbrev Hom (n m : ℕ) := TLDiagram n m → 𝕜

/-- Coefficient of `e` in `d₁ ∘ d₂`: δ^{loops} if stacking gives `e`. -/
def coef {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (e : TLDiagram n k) : 𝕜 :=
  match d1.comp d2 with
  | some (e', L) => if e' = e then δ ^ L else 0
  | none => 0

def compLin {n m k : ℕ} (f : Hom (𝕜 := 𝕜) n m) (g : Hom (𝕜 := 𝕜) m k) : Hom (𝕜 := 𝕜) n k :=
  fun e => ∑ d1, ∑ d2, f d1 * g d2 * coef δ d1 d2 e

def idHom (n : ℕ) : Hom (𝕜 := 𝕜) n n := fun d => if d = TLDiagram.id n then 1 else 0

/-- Value of an optional (diagram, loops) at `d`. -/
def val {n l : ℕ} : Option (TLDiagram n l × ℕ) → TLDiagram n l → 𝕜
  | some (e, L), d => if e = d then δ ^ L else 0
  | none, _ => 0

def leftAssoc {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l) :
    Option (TLDiagram n l × ℕ) :=
  (d1.comp d2).bind fun p => (p.1.comp d3).map fun q => (q.1, p.2 + q.2)

def rightAssoc {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l) :
    Option (TLDiagram n l × ℕ) :=
  (d2.comp d3).bind fun p => (d1.comp p.1).map fun q => (q.1, p.2 + q.2)

theorem sum_coef_left {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l)
    (d : TLDiagram n l) :
    ∑ e, coef δ d1 d2 e * coef δ e d3 d = val δ (leftAssoc d1 d2 d3) d := by
  unfold leftAssoc
  rcases h : d1.comp d2 with _ | ⟨e', L⟩
  · simp [coef, h, val]
  · simp only [coef, h, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true,
      Option.bind_some]
    rcases h' : e'.comp d3 with _ | ⟨d'', L'⟩
    · simp [val]
    · simp only [Option.map_some, val]
      split_ifs <;> simp [pow_add]

theorem sum_coef_right {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l)
    (d : TLDiagram n l) :
    ∑ e, coef δ d2 d3 e * coef δ d1 e d = val δ (rightAssoc d1 d2 d3) d := by
  unfold rightAssoc
  rcases h : d2.comp d3 with _ | ⟨e', L⟩
  · simp [coef, h, val]
  · simp only [coef, h, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true,
      Option.bind_some]
    rcases h' : d1.comp e' with _ | ⟨d'', L'⟩
    · simp [val]
    · simp only [Option.map_some, val]
      split_ifs <;> simp [pow_add, mul_comm]

theorem sum4 {α β γ ε : Type*} [Fintype α] [Fintype β] [Fintype γ] [Fintype ε]
    (F : α → β → γ → ε → 𝕜) :
    ∑ e, ∑ c, ∑ a, ∑ b, F a b c e = ∑ a, ∑ b, ∑ c, ∑ e, F a b c e := by
  calc ∑ e, ∑ c, ∑ a, ∑ b, F a b c e = ∑ c, ∑ e, ∑ a, ∑ b, F a b c e := Finset.sum_comm
  _ = ∑ c, ∑ a, ∑ b, ∑ e, F a b c e := by
        refine Finset.sum_congr rfl fun c _ => ?_
        calc ∑ e, ∑ a, ∑ b, F a b c e = ∑ a, ∑ e, ∑ b, F a b c e := Finset.sum_comm
        _ = ∑ a, ∑ b, ∑ e, F a b c e := Finset.sum_congr rfl fun a _ => Finset.sum_comm
  _ = ∑ a, ∑ c, ∑ b, ∑ e, F a b c e := Finset.sum_comm
  _ = ∑ a, ∑ b, ∑ c, ∑ e, F a b c e := Finset.sum_congr rfl fun a _ => Finset.sum_comm

theorem sum3 {β γ ε : Type*} [Fintype β] [Fintype γ] [Fintype ε] (G : β → γ → ε → 𝕜) :
    ∑ e, ∑ b, ∑ c, G b c e = ∑ b, ∑ c, ∑ e, G b c e := by
  calc ∑ e, ∑ b, ∑ c, G b c e = ∑ b, ∑ e, ∑ c, G b c e := Finset.sum_comm
  _ = ∑ b, ∑ c, ∑ e, G b c e := Finset.sum_congr rfl fun b _ => Finset.sum_comm

/-- Diagram-level associativity implies associativity of the linear composition. -/
theorem compLin_assoc {n m k l : ℕ}
    (hA : ∀ (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l),
      leftAssoc d1 d2 d3 = rightAssoc d1 d2 d3)
    (f : Hom (𝕜 := 𝕜) n m) (g : Hom (𝕜 := 𝕜) m k) (h : Hom (𝕜 := 𝕜) k l) :
    compLin δ (compLin δ f g) h = compLin δ f (compLin δ g h) := by
  funext d
  have L : compLin δ (compLin δ f g) h d =
      ∑ d1, ∑ d2, ∑ d3, f d1 * g d2 * h d3 * val δ (leftAssoc d1 d2 d3) d := by
    simp only [compLin, Finset.sum_mul]
    refine (sum4 (fun d1 d2 d3 e => f d1 * g d2 * coef δ d1 d2 e * h d3 * coef δ e d3 d)).trans ?_
    refine Finset.sum_congr rfl fun d1 _ => Finset.sum_congr rfl fun d2 _ =>
      Finset.sum_congr rfl fun d3 _ => ?_
    rw [← sum_coef_left, Finset.mul_sum]
    exact Finset.sum_congr rfl fun e _ => by ring
  have R : compLin δ f (compLin δ g h) d =
      ∑ d1, ∑ d2, ∑ d3, f d1 * g d2 * h d3 * val δ (rightAssoc d1 d2 d3) d := by
    simp only [compLin, Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun d1 _ => ?_
    refine (sum3 (fun d2 d3 e => f d1 * (g d2 * h d3 * coef δ d2 d3 e) * coef δ d1 e d)).trans ?_
    refine Finset.sum_congr rfl fun d2 _ => Finset.sum_congr rfl fun d3 _ => ?_
    rw [← sum_coef_right, Finset.mul_sum]
    exact Finset.sum_congr rfl fun e _ => by ring
  rw [L, R]
  simp only [hA]

theorem compLin_id_left {n m : ℕ} (hI : ∀ d : TLDiagram n m, (TLDiagram.id n).comp d = some (d, 0))
    (f : Hom (𝕜 := 𝕜) n m) : compLin δ (idHom n) f = f := by
  funext e
  have hc : ∀ x, coef δ (TLDiagram.id n) x e = if x = e then 1 else 0 := fun x => by
    simp [coef, hI]
  simp only [compLin, idHom, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
    if_true, Finset.sum_ite_irrel, Finset.sum_const_zero, hc, mul_ite, mul_one, mul_zero]

theorem compLin_id_right {n m : ℕ} (hI : ∀ d : TLDiagram n m, d.comp (TLDiagram.id m) = some (d, 0))
    (f : Hom (𝕜 := 𝕜) n m) : compLin δ f (idHom m) = f := by
  funext e
  have hc : ∀ x, coef δ x (TLDiagram.id m) e = if x = e then 1 else 0 := fun x => by
    simp [coef, hI]
  simp only [compLin, idHom, mul_ite, mul_one, mul_zero, ite_mul, zero_mul, Finset.sum_ite_eq',
    Finset.mem_univ, if_true, hc, one_mul]

end Linear

/-! ### The small-size category axioms, as propositions -/

def assocCheck (n m k l : ℕ) : Bool :=
  (elemsList n m).all fun d1 => (elemsList m k).all fun d2 => (elemsList k l).all fun d3 =>
    decide (leftAssoc d1 d2 d3 = rightAssoc d1 d2 d3)

theorem assoc_of_check {n m k l : ℕ} (h : assocCheck n m k l = true) (d1 : TLDiagram n m)
    (d2 : TLDiagram m k) (d3 : TLDiagram k l) : leftAssoc d1 d2 d3 = rightAssoc d1 d2 d3 := by
  simp only [assocCheck, List.all_eq_true, decide_eq_true_eq] at h
  exact h d1 (mem_elemsList _ _ d1) d2 (mem_elemsList _ _ d2) d3 (mem_elemsList _ _ d3)

def idCheck (n m : ℕ) : Bool :=
  (elemsList n m).all fun d =>
    decide ((TLDiagram.id n).comp d = some (d, 0) ∧ d.comp (TLDiagram.id m) = some (d, 0))

theorem id_of_check {n m : ℕ} (h : idCheck n m = true) (d : TLDiagram n m) :
    (TLDiagram.id n).comp d = some (d, 0) ∧ d.comp (TLDiagram.id m) = some (d, 0) := by
  simp only [idCheck, List.all_eq_true, decide_eq_true_eq] at h
  exact h d (mem_elemsList _ _ d)

set_option maxHeartbeats 0 in
theorem assocCheck_small : ∀ n m k l : Fin 4, assocCheck n m k l = true := by
  decide

set_option maxHeartbeats 0 in
theorem idCheck_small : ∀ n m : Fin 5, idCheck n m = true := by
  decide

theorem diag_assoc_small (n m k l : Fin 4) (d1 : TLDiagram n m) (d2 : TLDiagram m k)
    (d3 : TLDiagram k l) : leftAssoc d1 d2 d3 = rightAssoc d1 d2 d3 :=
  assoc_of_check (assocCheck_small n m k l) d1 d2 d3

theorem diag_id_small (n m : Fin 5) (d : TLDiagram n m) :
    (TLDiagram.id n).comp d = some (d, 0) ∧ d.comp (TLDiagram.id m) = some (d, 0) :=
  id_of_check (idCheck_small n m) d

/-- TL(δ) on objects 0..3: the linear composition is associative. -/
theorem compLin_assoc_small {𝕜 : Type*} [CommRing 𝕜] (δ : 𝕜) (n m k l : Fin 4)
    (f : Hom (𝕜 := 𝕜) n m) (g : Hom (𝕜 := 𝕜) m k) (h : Hom (𝕜 := 𝕜) k l) :
    compLin δ (compLin δ f g) h = compLin δ f (compLin δ g h) :=
  compLin_assoc δ (diag_assoc_small n m k l) f g h

/-- TL(δ) on objects 0..4: the identity diagrams are two-sided units. -/
theorem compLin_id_small {𝕜 : Type*} [CommRing 𝕜] (δ : 𝕜) (n m : Fin 5) (f : Hom (𝕜 := 𝕜) n m) :
    compLin δ (idHom n) f = f ∧ compLin δ f (idHom m) = f :=
  ⟨compLin_id_left δ (fun d => (diag_id_small n m d).1) f,
   compLin_id_right δ (fun d => (diag_id_small n m d).2) f⟩

/-! ### Diagrams are determined by their arcs' left ends (for F20 / F16's injectivity glue) -/

/-- The open-bracket positions of the boundary word (every arc's left end, in boundary positions). -/
def TLDiagram.openSet {n m : ℕ} (d : TLDiagram n m) : Finset ℕ :=
  ((List.range (n + m)).filter fun i => d.w.getD i false).toFinset

theorem mem_openSet {n m : ℕ} (d : TLDiagram n m) (i : ℕ) :
    i ∈ d.openSet ↔ i < n + m ∧ d.w.getD i false = true := by
  simp [TLDiagram.openSet]

/-- General (all n, m): a diagram is determined by the set of its arcs' left ends. -/
theorem openSet_injective {n m : ℕ} {d1 d2 : TLDiagram n m} (h : d1.openSet = d2.openSet) :
    d1 = d2 := by
  apply TLDiagram.ext'
  apply List.ext_getElem (by rw [d1.len, d2.len])
  intro i h1 h2
  have k1 : i < n + m := d1.len ▸ h1
  have e : d1.w.getD i false = d2.w.getD i false := by
    have := congrArg (i ∈ ·) h
    simp only [mem_openSet, k1, true_and, eq_iff_iff] at this
    cases a : d1.w.getD i false <;> cases b : d2.w.getD i false <;> simp_all
  simpa [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h1, List.getElem?_eq_getElem h2] using e

/-! ### G-card: the Catalan count for all n, m (via Mathlib's `DyckWord`) -/

/-- `balGo c w` ⇔ every prefix has at most `c +` #opens closes, and the total closes = `c +` #opens. -/
theorem balGo_iff : ∀ (w : List Bool) (c : ℕ), balGo c w = true ↔
    (∀ i, (w.take i).count false ≤ c + (w.take i).count true) ∧ w.count false = c + w.count true
  | [], c => by
    simp only [balGo, beq_iff_eq, List.take_nil, List.count_nil, add_zero, zero_le, implies_true,
      true_and]
    omega
  | true :: w, c => by
    rw [balGo, balGo_iff w (c + 1)]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨fun i => ?_, ?_⟩
      · cases i with
        | zero => simp
        | succ i => simpa [List.take_succ_cons, List.count_cons, add_assoc, add_comm 1] using h1 i
      · simp [List.count_cons]; omega
    · rintro ⟨h1, h2⟩
      refine ⟨fun i => ?_, ?_⟩
      · have := h1 (i + 1)
        simp [List.take_succ_cons, List.count_cons] at this; omega
      · simp [List.count_cons] at h2; omega
  | false :: w, 0 => by
    simp only [balGo, Bool.false_eq_true, false_iff, not_and]
    intro h1
    have := h1 1
    simp at this
  | false :: w, c + 1 => by
    rw [balGo, balGo_iff w c]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨fun i => ?_, ?_⟩
      · cases i with
        | zero => simp
        | succ i =>
          have := h1 i
          simp [List.take_succ_cons, List.count_cons]; omega
      · simp [List.count_cons]; omega
    · rintro ⟨h1, h2⟩
      refine ⟨fun i => ?_, ?_⟩
      · have := h1 (i + 1)
        simp [List.take_succ_cons, List.count_cons] at this; omega
      · simp [List.count_cons] at h2; omega

def toStep : Bool → DyckStep
  | true => DyckStep.U
  | false => DyckStep.D

def ofStep : DyckStep → Bool
  | DyckStep.U => true
  | DyckStep.D => false

theorem toStep_injective : Function.Injective toStep := by
  intro a b h; cases a <;> cases b <;> simp_all [toStep]

theorem count_U (w : List Bool) : (w.map toStep).count DyckStep.U = w.count true := by
  rw [show DyckStep.U = toStep true from rfl, List.count_map_of_injective _ _ toStep_injective]

theorem count_D (w : List Bool) : (w.map toStep).count DyckStep.D = w.count false := by
  rw [show DyckStep.D = toStep false from rfl, List.count_map_of_injective _ _ toStep_injective]

theorem ofStep_toStep (w : List Bool) : (w.map toStep).map ofStep = w := by
  rw [List.map_map]; conv_rhs => rw [← List.map_id w]
  congr 1; funext b; cases b <;> rfl

theorem toStep_ofStep (l : List DyckStep) : (l.map ofStep).map toStep = l := by
  rw [List.map_map]; conv_rhs => rw [← List.map_id l]
  congr 1; funext s; cases s <;> rfl

/-- A balanced Bool word gives a Dyck word. -/
def toDyck (w : List Bool) (h : balGo 0 w = true) : DyckWord where
  toList := w.map toStep
  count_U_eq_count_D := by
    rw [count_U, count_D]; have := ((balGo_iff w 0).mp h).2; omega
  count_D_le_count_U i := by
    rw [← List.map_take, count_U, count_D]; have := ((balGo_iff w 0).mp h).1 i; omega

theorem balGo_of_dyck (p : DyckWord) : balGo 0 (p.toList.map ofStep) = true := by
  rw [balGo_iff]
  have hU : ∀ l : List DyckStep, (l.map ofStep).count true = l.count DyckStep.U := fun l => by
    conv_rhs => rw [← toStep_ofStep l]
    rw [count_U]
  have hD : ∀ l : List DyckStep, (l.map ofStep).count false = l.count DyckStep.D := fun l => by
    conv_rhs => rw [← toStep_ofStep l]
    rw [count_D]
  refine ⟨fun i => ?_, ?_⟩
  · rw [← List.map_take, hU, hD]; simpa using p.count_D_le_count_U i
  · rw [hU, hD]; simpa using p.count_U_eq_count_D.symm


/-- Diagrams n → m with n + m = 2k are exactly the Dyck words of semilength k. -/
def equivDyck {n m k : ℕ} (hk : n + m = 2 * k) : TLDiagram n m ≃ {p : DyckWord // p.semilength = k} where
  toFun d := ⟨toDyck d.w d.bal, by
    have h1 := (toDyck d.w d.bal).two_mul_semilength_eq_length
    have h2 : (toDyck d.w d.bal).toList.length = n + m := by simp [toDyck, d.len]
    omega⟩
  invFun p := ⟨p.1.toList.map ofStep, by
    have h1 := p.1.two_mul_semilength_eq_length
    rw [List.length_map, ← h1, p.2, hk], balGo_of_dyck p.1⟩
  left_inv d := TLDiagram.ext' (by
    show (d.w.map toStep).map ofStep = d.w
    exact ofStep_toStep d.w)
  right_inv p := Subtype.ext (DyckWord.ext (by
    show (p.1.toList.map ofStep).map toStep = p.1.toList
    exact toStep_ofStep _))

/-- G-card, general: card (TLDiagram n m) = catalan ((n+m)/2) if n + m is even, else 0. -/
theorem card_general (n m : ℕ) : Fintype.card (TLDiagram n m) =
    if (n + m) % 2 = 0 then catalan ((n + m) / 2) else 0 := by
  split_ifs with h
  · rw [Fintype.card_congr (equivDyck (k := (n + m) / 2) (by omega)),
      DyckWord.card_dyckWord_semilength_eq_catalan]
  · rw [Fintype.card_eq_zero_iff]
    refine ⟨fun d => ?_⟩
    have h1 := (toDyck d.w d.bal).two_mul_semilength_eq_length
    have h2 : (toDyck d.w d.bal).toList.length = n + m := by simp [toDyck, d.len]
    omega

/-! ### Stack-matching structure of `pairs` and recovery of a diagram (moved from `RTL/Injective.lean`)

General lemmas for all word lengths, proved by F16 (#10768) and moved here so that `Injective.lean`
and G-assoc/G-planar import one copy: `acc_split`, `pos_inv`, `bit_inv`, `fst_nodup`, `snd_nodup`,
`complete`; for `TLDiagram n n`: `dsound`, `dpair_disj`, the zero sets `topZ`/`botZ` and `recover`
(a diagram is determined by its cup first ends and cap second ends). -/

namespace Pairs



theorem acc_split : ∀ (w : List Bool) (i : ℕ) (st : List ℕ) (acc : List (ℕ × ℕ)),
    pairsGo w i st acc = pairsGo w i st [] ++ acc
  | [], _, _, _ => by simp [pairsGo]
  | true :: w, i, st, acc => by simp only [pairsGo]; exact acc_split w _ _ _
  | false :: w, i, [], acc => by simp only [pairsGo]; exact acc_split w _ _ _
  | false :: w, i, s :: st, acc => by
      simp only [pairsGo]
      rw [acc_split w _ _ ((s, i) :: acc), acc_split w _ _ [(s, i)]]
      simp

theorem drop_cons {W w : List Bool} {i : ℕ} {b : Bool} (h : W.drop i = b :: w) :
    W.getD i false = b ∧ W.drop (i + 1) = w ∧ i < W.length := by
  have hlt : i < W.length := by
    by_contra hc; push_neg at hc; rw [List.drop_eq_nil_of_le hc] at h; simp at h
  refine ⟨?_, ?_, hlt⟩
  · have := congrArg List.head? h
    rw [List.head?_drop] at this
    simp [List.getD_eq_getElem?_getD, this]
  · rw [← List.drop_drop, h]; rfl

/-- Positional invariant of new pairs. -/
theorem pos_inv : ∀ (w : List Bool) (i : ℕ) (st : List ℕ),
    ∀ e ∈ pairsGo w i st [], i ≤ e.2 ∧ e.2 < i + w.length ∧ (e.1 ∈ st ∨ (i ≤ e.1 ∧ e.1 < e.2))
  | [], _, _ => by simp [pairsGo]
  | true :: w, i, st => by
      intro e he
      simp only [pairsGo] at he
      obtain ⟨h1, h2, h3⟩ := pos_inv w (i + 1) (i :: st) e he
      refine ⟨by omega, by simp; omega, ?_⟩
      rcases h3 with h | h
      · rcases List.mem_cons.mp h with h | h
        · right; omega
        · left; exact h
      · right; omega
  | false :: w, i, [] => by
      intro e he
      simp only [pairsGo] at he
      obtain ⟨h1, h2, h3⟩ := pos_inv w (i + 1) [] e he
      refine ⟨by omega, by simp; omega, ?_⟩
      rcases h3 with h | h
      · simp at h
      · right; omega
  | false :: w, i, s :: st => by
      intro e he
      simp only [pairsGo] at he
      rw [acc_split] at he
      rcases List.mem_append.mp he with he | he
      · obtain ⟨h1, h2, h3⟩ := pos_inv w (i + 1) st e he
        refine ⟨by omega, by simp; omega, ?_⟩
        rcases h3 with h | h
        · left; exact List.mem_cons_of_mem _ h
        · right; omega
      · simp at he; subst he; simp

/-- Bit soundness against the global word: first ends carry `true`, second ends `false`. -/
theorem bit_inv (W : List Bool) : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), W.drop i = w →
    (∀ s ∈ st, W.getD s false = true) →
    ∀ e ∈ pairsGo w i st [], W.getD e.1 false = true ∧ W.getD e.2 false = false ∧ e.2 < W.length
  | [], _, _, _, _ => by simp [pairsGo]
  | true :: w, i, st, hw, hst => by
      obtain ⟨hb, hw', _⟩ := drop_cons hw
      intro e he
      simp only [pairsGo] at he
      refine bit_inv W w (i + 1) (i :: st) hw' ?_ e he
      intro s hs; rcases List.mem_cons.mp hs with h | h
      · subst h; exact hb
      · exact hst s h
  | false :: w, i, [], hw, _ => by
      obtain ⟨_, hw', _⟩ := drop_cons hw
      intro e he
      simp only [pairsGo] at he
      exact bit_inv W w (i + 1) [] hw' (by simp) e he
  | false :: w, i, s :: st, hw, hst => by
      obtain ⟨hb, hw', hlt⟩ := drop_cons hw
      intro e he
      simp only [pairsGo] at he
      rw [acc_split] at he
      rcases List.mem_append.mp he with he | he
      · exact bit_inv W w (i + 1) st hw' (fun x hx => hst x (List.mem_cons_of_mem _ hx)) e he
      · simp at he; subst he
        exact ⟨hst s (by simp), hb, hlt⟩

/-- Second ends are pairwise distinct. -/
theorem snd_nodup : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), ((pairsGo w i st []).map Prod.snd).Nodup
  | [], _, _ => by simp [pairsGo]
  | true :: w, i, st => by simp only [pairsGo]; exact snd_nodup w _ _
  | false :: w, i, [] => by simp only [pairsGo]; exact snd_nodup w _ _
  | false :: w, i, s :: st => by
      simp only [pairsGo]
      rw [acc_split, List.map_append, List.nodup_append]
      refine ⟨snd_nodup w _ _, by simp, ?_⟩
      intro a ha c hc
      simp at hc; rw [hc]
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp ha
      have := (pos_inv w (i + 1) st e he).1
      omega

/-- First ends are pairwise distinct, and lie on the stack or at later positions. -/
theorem fst_nodup : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), st.Nodup → (∀ s ∈ st, s < i) →
    ((pairsGo w i st []).map Prod.fst).Nodup
  | [], _, _, _, _ => by simp [pairsGo]
  | true :: w, i, st, hnd, hlt => by
      simp only [pairsGo]
      refine fst_nodup w (i + 1) (i :: st) ?_ ?_
      · exact List.nodup_cons.mpr ⟨fun h => by have := hlt i h; omega, hnd⟩
      · intro s hs; rcases List.mem_cons.mp hs with h | h
        · omega
        · have := hlt s h; omega
  | false :: w, i, [], _, _ => by
      simp only [pairsGo]; exact fst_nodup w (i + 1) [] (by simp) (by simp)
  | false :: w, i, s :: st, hnd, hlt => by
      simp only [pairsGo]
      rw [acc_split, List.map_append, List.nodup_append]
      have hnd' := (List.nodup_cons.mp hnd).2
      have hs : s ∉ st := (List.nodup_cons.mp hnd).1
      refine ⟨fst_nodup w (i + 1) st hnd' (fun x hx => by
        have := hlt x (List.mem_cons_of_mem _ hx); omega), by simp, ?_⟩
      intro a ha c hc
      simp at hc; rw [hc]
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp ha
      rcases (pos_inv w (i + 1) st e he).2.2 with h | h
      · intro heq; rw [heq] at h; exact hs h
      · have := hlt s (by simp); omega

/-- Completeness under balance: stack entries get popped, every `true` position is a first end
and every `false` position is a second end. -/
theorem complete : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), balGo st.length w = true →
    (∀ s ∈ st, s ∈ (pairsGo w i st []).map Prod.fst) ∧
    (∀ k < w.length, w.getD k false = true → i + k ∈ (pairsGo w i st []).map Prod.fst) ∧
    (∀ k < w.length, w.getD k false = false → i + k ∈ (pairsGo w i st []).map Prod.snd)
  | [], _, st, hb => by
      simp only [balGo, beq_iff_eq, List.length_eq_zero_iff] at hb
      subst hb; simp
  | true :: w, i, st, hb => by
      simp only [balGo] at hb
      simp only [pairsGo]
      obtain ⟨h1, h2, h3⟩ := complete w (i + 1) (i :: st) (by simpa using hb)
      refine ⟨fun s hs => h1 s (List.mem_cons_of_mem _ hs), ?_, ?_⟩
      · intro k hk hbit
        cases k with
        | zero => simpa using h1 i (by simp)
        | succ k =>
          have := h2 k (by simpa using hk) (by simpa using hbit)
          rwa [show i + 1 + k = i + (k + 1) by omega] at this
      · intro k hk hbit
        cases k with
        | zero => simp at hbit
        | succ k =>
          have := h3 k (by simpa using hk) (by simpa using hbit)
          rwa [show i + 1 + k = i + (k + 1) by omega] at this
  | false :: w, i, [], hb => by simp [balGo] at hb
  | false :: w, i, s :: st, hb => by
      simp only [List.length_cons, balGo] at hb
      simp only [pairsGo]
      obtain ⟨h1, h2, h3⟩ := complete w (i + 1) st hb
      rw [acc_split]
      refine ⟨?_, ?_, ?_⟩
      · intro x hx
        rcases List.mem_cons.mp hx with h | h
        · subst h; simp
        · simp only [List.map_append, List.mem_append]; left; exact h1 x h
      · intro k hk hbit
        cases k with
        | zero => simp at hbit
        | succ k =>
          have := h2 k (by simpa using hk) (by simpa using hbit)
          simp only [List.map_append, List.mem_append]; left
          rwa [show i + 1 + k = i + (k + 1) by omega] at this
      · intro k hk hbit
        cases k with
        | zero => simp
        | succ k =>
          have := h3 k (by simpa using hk) (by simpa using hbit)
          simp only [List.map_append, List.mem_append]; left
          rwa [show i + 1 + k = i + (k + 1) by omega] at this



section Diagram

open Finset

variable {n : ℕ}

theorem dsound (d : TLDiagram n n) : ∀ e ∈ pairs d.w,
    e.1 < e.2 ∧ e.2 < n + n ∧ d.w.getD e.1 false = true ∧ d.w.getD e.2 false = false := by
  intro e he
  have h1 := pos_inv d.w 0 [] e he
  have h2 := bit_inv d.w d.w 0 [] (by simp) (by simp) e he
  refine ⟨?_, ?_, h2.1, h2.2.1⟩
  · rcases h1.2.2 with h | h
    · simp at h
    · exact h.2
  · have := h2.2.2; rw [d.len] at this; exact this

theorem dfst (d : TLDiagram n n) : ((pairs d.w).map Prod.fst).Nodup :=
  fst_nodup d.w 0 [] (by simp) (by simp)

theorem dsnd (d : TLDiagram n n) : ((pairs d.w).map Prod.snd).Nodup := snd_nodup d.w 0 []

theorem dcomplete (d : TLDiagram n n) :
    (∀ p < n + n, d.w.getD p false = true → p ∈ (pairs d.w).map Prod.fst) ∧
    (∀ p < n + n, d.w.getD p false = false → p ∈ (pairs d.w).map Prod.snd) := by
  have hb : balGo ([] : List ℕ).length d.w = true := by simpa [balanced] using d.bal
  obtain ⟨_, h2, h3⟩ := complete d.w 0 [] hb
  refine ⟨fun p hp hbit => ?_, fun p hp hbit => ?_⟩
  · simpa [pairs] using h2 p (by rw [d.len]; exact hp) hbit
  · simpa [pairs] using h3 p (by rw [d.len]; exact hp) hbit

/-- Distinct pairs of a diagram share no endpoint. -/
theorem dpair_disj (d : TLDiagram n n) {e e' : ℕ × ℕ} (he : e ∈ pairs d.w) (he' : e' ∈ pairs d.w)
    (hne : e ≠ e') : e.1 ≠ e'.1 ∧ e.1 ≠ e'.2 ∧ e.2 ≠ e'.1 ∧ e.2 ≠ e'.2 := by
  have s := dsound d e he
  have s' := dsound d e' he'
  refine ⟨fun h => hne (List.inj_on_of_nodup_map (dfst d) he he' h), fun h => ?_, fun h => ?_,
    fun h => hne (List.inj_on_of_nodup_map (dsnd d) he he' h)⟩
  · have := s.2.2.1; rw [h, s'.2.2.2] at this; simp at this
  · have := s.2.2.2; rw [h, s'.2.2.1] at this; simp at this

def cups (d : TLDiagram n n) : Finset (ℕ × ℕ) := ((pairs d.w).filter fun e => n ≤ e.1).toFinset
def caps (d : TLDiagram n n) : Finset (ℕ × ℕ) := ((pairs d.w).filter fun e => e.2 < n).toFinset

theorem mem_cups (d : TLDiagram n n) (e : ℕ × ℕ) : e ∈ cups d ↔ e ∈ pairs d.w ∧ n ≤ e.1 := by
  simp [cups]

theorem mem_caps (d : TLDiagram n n) (e : ℕ × ℕ) : e ∈ caps d ↔ e ∈ pairs d.w ∧ e.2 < n := by
  simp [caps]

/-- Top zero set: first ends of cups = the true bits in the top half. -/
def topZ (d : TLDiagram n n) : Finset ℕ := (cups d).image Prod.fst
/-- Bottom zero set: second ends of caps = the false bits in the bottom half. -/
def botZ (d : TLDiagram n n) : Finset ℕ := (caps d).image Prod.snd

theorem mem_topZ (d : TLDiagram n n) (p : ℕ) :
    p ∈ topZ d ↔ n ≤ p ∧ p < n + n ∧ d.w.getD p false = true := by
  constructor
  · intro hp
    obtain ⟨e, he, rfl⟩ := mem_image.mp hp
    obtain ⟨hep, hn⟩ := (mem_cups d e).mp he
    have s := dsound d e hep
    exact ⟨hn, by omega, s.2.2.1⟩
  · rintro ⟨hn, hp, hb⟩
    obtain ⟨e, he, rfl⟩ := List.mem_map.mp ((dcomplete d).1 p hp hb)
    exact mem_image.mpr ⟨e, (mem_cups d e).mpr ⟨he, hn⟩, rfl⟩

theorem mem_botZ (d : TLDiagram n n) (p : ℕ) :
    p ∈ botZ d ↔ p < n ∧ d.w.getD p false = false := by
  constructor
  · intro hp
    obtain ⟨e, he, rfl⟩ := mem_image.mp hp
    obtain ⟨hep, hn⟩ := (mem_caps d e).mp he
    exact ⟨hn, (dsound d e hep).2.2.2⟩
  · rintro ⟨hn, hb⟩
    obtain ⟨e, he, rfl⟩ := List.mem_map.mp ((dcomplete d).2 p (by omega) hb)
    exact mem_image.mpr ⟨e, (mem_caps d e).mpr ⟨he, hn⟩, rfl⟩

/-- **Recovery.** A diagram is determined by its two zero sets. -/
theorem recover (d d' : TLDiagram n n) (ht : topZ d = topZ d') (hb : botZ d = botZ d') :
    d = d' := by
  apply TLDiagram.ext'
  apply List.ext_getElem (by rw [d.len, d'.len])
  intro p hp hp'
  have hpN : p < n + n := by rw [← d.len]; exact hp
  have g1 : d.w[p] = d.w.getD p false := by simp [List.getD_eq_getElem?_getD, hp]
  have g2 : d'.w[p] = d'.w.getD p false := by simp [List.getD_eq_getElem?_getD, hp']
  rw [g1, g2]
  by_cases hn : p < n
  · have h1 := mem_botZ d p
    have h2 := mem_botZ d' p
    rw [hb] at h1
    cases h : d.w.getD p false <;> cases h' : d'.w.getD p false <;> simp_all
  · have h1 := mem_topZ d p
    have h2 := mem_topZ d' p
    rw [ht] at h1
    push_neg at hn
    cases h : d.w.getD p false <;> cases h' : d'.w.getD p false <;> simp_all

theorem card_topZ (d : TLDiagram n n) : (topZ d).card = (cups d).card :=
  card_image_of_injOn fun e he e' he' h =>
    List.inj_on_of_nodup_map (dfst d) ((mem_cups d e).mp he).1 ((mem_cups d e').mp he').1 h

theorem card_botZ (d : TLDiagram n n) : (botZ d).card = (caps d).card :=
  card_image_of_injOn fun e he e' he' h =>
    List.inj_on_of_nodup_map (dsnd d) ((mem_caps d e).mp he).1 ((mem_caps d e').mp he').1 h

theorem sum_topZ (d : TLDiagram n n) : ∑ z ∈ topZ d, z = ∑ c ∈ cups d, c.1 :=
  sum_image fun e he e' he' h =>
    List.inj_on_of_nodup_map (dfst d) ((mem_cups d e).mp he).1 ((mem_cups d e').mp he').1 h

theorem sum_botZ (d : TLDiagram n n) : ∑ z ∈ botZ d, z = ∑ c ∈ caps d, c.2 :=
  sum_image fun e he e' he' h =>
    List.inj_on_of_nodup_map (dsnd d) ((mem_caps d e).mp he).1 ((mem_caps d e').mp he').1 h

/-- Crude bounds used by the key. -/
theorem card_le (d : TLDiagram n n) (C : Finset (ℕ × ℕ)) (hC : ∀ e ∈ C, e ∈ pairs d.w) :
    C.card ≤ n + n := by
  have : C.card ≤ (range (n + n)).card :=
    card_le_card_of_injOn Prod.fst (fun e he => mem_range.mpr (by
      have := dsound d e (hC e he); omega))
      (fun e he e' he' h => List.inj_on_of_nodup_map (dfst d) (hC e he) (hC e' he') h)
  simpa using this

theorem sum_fst_le (d : TLDiagram n n) (C : Finset (ℕ × ℕ)) (hC : ∀ e ∈ C, e ∈ pairs d.w) :
    ∑ c ∈ C, c.1 ≤ (n + n) * (n + n) := by
  calc ∑ c ∈ C, c.1 ≤ ∑ c ∈ C, (n + n) := sum_le_sum fun e he => by
        have := dsound d e (hC e he); omega
    _ = C.card * (n + n) := by rw [sum_const, smul_eq_mul]
    _ ≤ (n + n) * (n + n) := Nat.mul_le_mul_right _ (card_le d C hC)

theorem sum_snd_le (d : TLDiagram n n) (C : Finset (ℕ × ℕ)) (hC : ∀ e ∈ C, e ∈ pairs d.w) :
    ∑ c ∈ C, c.2 ≤ (n + n) * (n + n) := by
  calc ∑ c ∈ C, c.2 ≤ ∑ c ∈ C, (n + n) := sum_le_sum fun e he => by
        have := dsound d e (hC e he); omega
    _ = C.card * (n + n) := by rw [sum_const, smul_eq_mul]
    _ ≤ (n + n) * (n + n) := Nat.mul_le_mul_right _ (card_le d C hC)

end Diagram

end Pairs

end RTL
