import QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.StandardModel.BraidLengthFiltrationComponentsAndBrunnianBirth`

The braid-length filtration on three-strand pure braid words: at which word length the three
strands first come together, measured by two graphs on the strands and by one degree-2 count.

* **Crossing graph** of a word: an edge between two strands that cross at least once in the word.
  It depends on the word, not only on the braid.
* **Linking graph**: an edge between two strands with non-zero linking number. It is an invariant
  of the braid.
* **Gauss triple count** `gaussTriple`: a three-term signed count of ordered pairs of crossings
  (a Gauss-diagram formula of Polyak type). On zero-linking pure words it is Milnor's triple
  linking number.

All statements are decided on the census of freely reduced words of length `≤ 6` built in
`BorromeanPureBraidUniquenessAndNeutronOrientationN26` (1,457 words). No ring, no parameter.

## Results

* `pure_component_census_le_six`: number of pure freely reduced words by
  `(b₀ crossing, b₀ linking)`: `L=0`: `(3,3):1`; `L=2`: `(2,2):4`;
  `L=4`: `(2,2):4, (1,2):8, (1,1):16`; `L=6`: `(2,2):4, (1,2):80, (1,1):240, (1,3):16`.
* `linking_components_birth_levels`: a pure word of length `≤ 1` has three linking components,
  of length `≤ 3` at least two; `σ₀²` has two and `σ₀²σ₁²` has one.
* `borromean_cubes_connect_at_degree_two`: on each of the four Borromean cubes the crossing graph
  is connected, the linking graph has three components, and `gaussTriple = ±1`; on the twelve
  Artin relator words (the trivial braid) `gaussTriple = 0`.
* `canonical_genus_pure_connected`: for pure words with connected crossing graph, twice the
  canonical (Seifert) genus `2b₀ + L - n - μ` is `0` at `L = 4` (24 words) and `2` at `L = 6`
  (336 words); and `σ₀⁴` (split, `L = 4`) already has canonical genus `1`.

-- Ref: [milnor1954] Link groups
-- Ref: [polyak1997] On Milnor's triple linking number
-- Ref: [stallings1978] Constructions of fibred knots and links
-/

set_option autoImplicit false

namespace QOU.StandardModel.BraidLengthFiltrationComponentsAndBrunnianBirth

open QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26

/-- Strands (by origin) at the two positions a letter acts on. -/
def actingPair (st : StrandLinkState) : B3Letter → ℕ × ℕ
  | .s0 | .s0Inv => (st.sAt0, st.sAt1)
  | .s1 | .s1Inv => (st.sAt1, st.sAt2)

/-- Mark the unordered pair `{u, v}` as having crossed. -/
def markPair (x : Bool × Bool × Bool) (u v : ℕ) : Bool × Bool × Bool :=
  if (u == 0 && v == 1) || (u == 1 && v == 0) then (true, x.2.1, x.2.2)
  else if (u == 0 && v == 2) || (u == 2 && v == 0) then (x.1, true, x.2.2)
  else (x.1, x.2.1, true)

/-- Which strand pairs `(01, 02, 12)` cross at least once in the word. -/
def crossedPairsAux : StrandLinkState → Bool × Bool × Bool → List B3Letter → Bool × Bool × Bool
  | _, x, [] => x
  | st, x, a :: w =>
    crossedPairsAux (st.step a) (markPair x (actingPair st a).1 (actingPair st a).2) w

/-- Crossed strand pairs of a word. -/
def crossedPairs (w : List B3Letter) : Bool × Bool × Bool :=
  crossedPairsAux StrandLinkState.init (false, false, false) w

/-- Number of connected components of a graph on three vertices with the given edges. -/
def b0OfEdges (e : Bool × Bool × Bool) : ℕ :=
  if (e.1 && e.2.1) || (e.1 && e.2.2) || (e.2.1 && e.2.2) then 1
  else if e.1 || e.2.1 || e.2.2 then 2 else 3

/-- Components of the crossing graph of a word. -/
def b0Cross (w : List B3Letter) : ℕ := b0OfEdges (crossedPairs w)

/-- Components of the linking graph of a word. -/
def b0Link (w : List B3Letter) : ℕ :=
  let st := evalStrandLink w
  b0OfEdges (st.c01 != 0, st.c02 != 0, st.c12 != 0)

/-- Crossings of a word as `(over strand, under strand, sign)`, strands labelled by origin. -/
def crossingListAux : StrandLinkState → List B3Letter → List (ℕ × ℕ × ℤ)
  | _, [] => []
  | st, a :: w =>
    let p := actingPair st a
    (if a.sign == 1 then (p.1, p.2, a.sign) else (p.2, p.1, a.sign)) ::
      crossingListAux (st.step a) w

/-- Crossings of a word. -/
def crossingList (w : List B3Letter) : List (ℕ × ℕ × ℤ) :=
  crossingListAux StrandLinkState.init w

/-- The three ordered patterns `(first crossing, second crossing)` of the Gauss count. -/
def gaussPattern (c d : ℕ × ℕ × ℤ) : Bool :=
  (c.1 == 1 && c.2.1 == 0 && d.1 == 2 && d.2.1 == 1) ||
  (c.1 == 1 && c.2.1 == 2 && d.1 == 2 && d.2.1 == 0) ||
  (c.1 == 2 && c.2.1 == 0 && d.1 == 1 && d.2.1 == 0)

/-- Signed count of ordered pairs of crossings matching `gaussPattern`. -/
def gaussPairSum : List (ℕ × ℕ × ℤ) → ℤ
  | [] => 0
  | c :: rest =>
    (rest.map (fun d => if gaussPattern c d then c.2.2 * d.2.2 else 0)).sum + gaussPairSum rest

/-- Gauss triple count of a word (Milnor's triple linking number on zero-linking pure words). -/
def gaussTriple (w : List B3Letter) : ℤ := gaussPairSum (crossingList w)

/-- Number of Seifert-surface pieces of the closure: `3 -` number of generators used. -/
def seifertB0 (w : List B3Letter) : ℕ :=
  3 - (if w.any (fun a => a == .s0 || a == .s0Inv) then 1 else 0)
    - (if w.any (fun a => a == .s1 || a == .s1Inv) then 1 else 0)

/-- Twice the canonical genus of the closure of a pure three-strand word:
`2g = 2b₀ + L - n - μ` with `n = μ = 3`. -/
def twiceCanonicalGenusPure (w : List B3Letter) : ℤ :=
  2 * (seifertB0 w : ℤ) + (w.length : ℤ) - 6

/-- Pure word with given component counts of the crossing and linking graphs. -/
def pureWith (i j : ℕ) (w : List B3Letter) : Bool :=
  isPureBraid w && (b0Cross w == i) && (b0Link w == j)

/-- **Census by `(b₀ crossing, b₀ linking)`**, pure freely reduced words, `L = 0, 2, 4, 6`. -/
theorem pure_component_census_le_six :
    ((freelyReducedWordsOfLen 0).filter (pureWith 3 3)).length = 1 ∧
    ((freelyReducedWordsOfLen 2).filter (pureWith 2 2)).length = 4 ∧
    [countFreelyReducedLen4 (pureWith 2 2), countFreelyReducedLen4 (pureWith 1 2),
      countFreelyReducedLen4 (pureWith 1 1)] = [4, 8, 16] ∧
    [countFreelyReducedLen6 (pureWith 2 2), countFreelyReducedLen6 (pureWith 1 2),
      countFreelyReducedLen6 (pureWith 1 1), countFreelyReducedLen6 (pureWith 1 3)] =
      [4, 80, 240, 16] := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- **Birth levels of the linking graph.** A pure word of length `≤ 1` has three linking
components and one of length `≤ 3` at least two; `σ₀²` has two and `σ₀²σ₁²` has one. -/
theorem linking_components_birth_levels :
    (∀ w : List B3Letter, w.length ≤ 1 → isPureBraid w = true → b0Link w = 3) ∧
    (∀ w : List B3Letter, w.length ≤ 3 → isPureBraid w = true → 2 ≤ b0Link w) ∧
    b0Link [.s0, .s0] = 2 ∧ b0Link [.s0, .s0, .s1, .s1] = 1 := by
  have h1 : allB3Letters.all (fun a => !isPureBraid [a] || b0Link [a] == 3) = true := by decide
  have h2 : allB3Letters.all (fun a => allB3Letters.all (fun b =>
      !isPureBraid [a, b] || decide (2 ≤ b0Link [a, b]))) = true := by decide
  have h3 : allB3Letters.all (fun a => allB3Letters.all (fun b => allB3Letters.all (fun c =>
      !isPureBraid [a, b, c] || decide (2 ≤ b0Link [a, b, c])))) = true := by decide
  refine ⟨?_, ?_, by decide, by decide⟩
  · intro w hlen hp
    rcases w with _ | ⟨a, _ | ⟨b, rest⟩⟩
    · decide
    · have ha := List.all_eq_true.mp h1 a (mem_allB3Letters a)
      simpa [hp] using ha
    · simp at hlen
  · intro w hlen hp
    rcases w with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, rest⟩⟩⟩⟩
    · decide
    · have ha := List.all_eq_true.mp h1 a (mem_allB3Letters a)
      have : b0Link [a] = 3 := by simpa [hp] using ha
      omega
    · have ha := List.all_eq_true.mp h2 a (mem_allB3Letters a)
      have hb := List.all_eq_true.mp ha b (mem_allB3Letters b)
      simpa [hp] using hb
    · have ha := List.all_eq_true.mp h3 a (mem_allB3Letters a)
      have hb := List.all_eq_true.mp ha b (mem_allB3Letters b)
      have hc := List.all_eq_true.mp hb c (mem_allB3Letters c)
      simpa [hp] using hc
    · simp at hlen

/-- **The Borromean cubes connect at degree two.** On each of the four Borromean cubes the
crossing graph is connected, the linking graph has three components, and the Gauss triple count
is `±1`; on the twelve Artin relator words it is `0`. -/
theorem borromean_cubes_connect_at_degree_two :
    (borromeanCubeWords6.all (fun w =>
      (b0Cross w == 1) && (b0Link w == 3) &&
        (gaussTriple w == 1 || gaussTriple w == -1)) = true) ∧
    (borromeanCubeWords6.map gaussTriple).sum = 0 ∧
    (artinIdentityWords6.all (fun w =>
      (b0Cross w == 1) && (b0Link w == 3) && (gaussTriple w == 0)) = true) := by
  refine ⟨by decide, by decide, by decide⟩

/-- **Canonical genus of pure words with connected crossing graph**: `2g = 0` on all 24 such
words at `L = 4` and `2g = 2` on all 336 at `L = 6`; the split word `σ₀⁴` has `2g = 2` at
`L = 4`. So "genus one first appears at `L = 6`" holds for pure words with connected crossing
graph and fails without connectedness. -/
theorem canonical_genus_pure_connected :
    countFreelyReducedLen4
        (fun w => isPureBraid w && (b0Cross w == 1) && (twiceCanonicalGenusPure w == 0)) = 24 ∧
    countFreelyReducedLen4 (fun w => isPureBraid w && (b0Cross w == 1)) = 24 ∧
    countFreelyReducedLen6
        (fun w => isPureBraid w && (b0Cross w == 1) && (twiceCanonicalGenusPure w == 2)) = 336 ∧
    countFreelyReducedLen6 (fun w => isPureBraid w && (b0Cross w == 1)) = 336 ∧
    isPureBraid [.s0, .s0, .s0, .s0] = true ∧
    twiceCanonicalGenusPure [.s0, .s0, .s0, .s0] = 2 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

end QOU.StandardModel.BraidLengthFiltrationComponentsAndBrunnianBirth
