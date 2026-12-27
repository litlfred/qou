/-!
# Two-component leptons as essential multicurves on the aether surface `Σ₄`

Companion to `QOU.BringsSurface.EssentialSeparatingLeptonCount`, which treats
knots (one-boundary Seifert surfaces).  Owner ruling 2026-11-28 makes the
charged leptons closures of odd 3-braids that are two-component links.  This
file treats `e`, `μ` and the Whitehead word `C0`:

* `e = σ₀σ₁σ₀` (Hopf link, `lk = 1`),
* `μ = σ₀⁴σ₁⁻¹` (`T(2,4)`, `lk = 2`),
* the Whitehead word `C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹` (Whitehead link, `lk = 0`).

This file extends the same premise ("the lepton's minimal Seifert surface `F`
embeds in `Σ_g`, and its boundary is essential there") from one boundary curve
to two, and evaluates the extension on that ladder.

## The surface data

A connected two-boundary surface `F = Σ_{h,2}` (`χ = -2h`) embedded in `Σ_g`
has complement either

* **connected**: `Σ_{g',2}` with `g' + h + 1 = g` (each boundary curve is
  non-separating, the pair separates), or
* **split**: `Σ_{a,1} ⊔ Σ_{b,1}` with `a + b + h = g` (each boundary curve
  separates).

`euler_additivity` checks both against `χ(Σ_g) = 2 - 2g`.

## Two readings of "essential" for two curves

**Named unproved hypothesis, not a citation** (owner ruling 2026-11-28: no
citation in place of a proof).  That a simple closed curve on a closed
orientable surface is null-homotopic iff it bounds a disk, that two disjoint
essential curves are isotopic iff they cobound an annulus, and that every
embedded `Σ_{h,2}` has one of the two complements above, are not proved in
this repository.  They enter only through the hypothesis class
`SubsurfaceClassification` of §5.  §1 states the two readings on the
combinatorial side data:

* **weak** (`BoundaryEssential`): each boundary curve is essential, i.e. no
  complementary piece is a disk;
* **strict** (`BoundaryEssential ∧ NoParallelBoundary`): in addition the two
  curves are not parallel, i.e. no piece of `Σ_g ∖ ∂F` (including `F`) is an
  annulus.  This says `∂F` is a *multicurve* in the Farb–Margalit sense.

For one boundary curve the annulus clause is empty (both sides have one
boundary), so for knots both readings reduce to `IsEssential` of the companion
file.  The strict reading is therefore the faithful extension; the weak one is
recorded because it is the only one that keeps the electron.

## Genus of the words `e`, `μ`, `C0`, derived twice

* **From the braid word.** The Seifert-algorithm surface of an `s`-strand
  word with `n` crossings has `χ = s - n`, so
  `h = (n + 2 - s - r) / 2` for `r` components (`braidSeifertGenus`).  The
  three words are *homogeneous* (each generator occurs with one sign only)
  and contain both generators.  That this surface is then of minimal genus is
  Stallings' theorem.  It enters here as the class `StallingsHomogeneous` of
  §5, and `QOU.BringsSurface.HomogeneousThreeBraidGenus` proves it for the
  links in three-space.  Both generators are needed: the closure of `σ₀³` on
  three strands is a trefoil and a separate circle, of genus `1`, but
  `braidSeifertGenus` gives `0`.
* **From the two-variable Alexander polynomial** (the coloured Burau output on
  `main`, commit `a28cdee0d`: `Δ_e = 1`, `Δ_μ = 1 + t₁t₂`,
  `Δ_{C0} = (t₁ - 1)(t₂ - 1)`).  `orientedGenus ε` computes
  `span Δ(t, t^ε) / 2`.  That this is the minimal genus of the link oriented
  by `ε` on the second component (the alternating-genus theorem combined with
  the Torres specialisation), and that these three polynomials are the
  Alexander polynomials of the three closures, are **not proved here**: they
  are the named hypothesis `AlternatingAlexanderGenus` of §5.

The two computations agree in the braid orientation
(`genus_two_routes_agree`), and `Δ(1,1)` agrees with the linking number
counted on the braid word (`linking_two_routes_agree`).  These agreements are
checks on the combinatorics, not proofs of the hypotheses.

The fact that the Hopf band is an embedded annulus (used for "the electron is
excluded") is proved, sorry-free, on draft PR #10156
(`QOU.MathlibExt.PL.closure_cobound`), which is not merged; here it is part of
what `SubsurfaceClassification` supplies.

## Results (sorry-free, core Lean only, no empirical input)

§1–§4 are unconditional statements about the combinatorial data.  §5 states
the topological conclusions, each **conditional** on the named hypotheses it
takes as instance arguments.  `StallingsHomogeneous` has an instance for the
links in three-space (`QOU.BringsSurface.HomogeneousThreeBraidGenus`); no
instance of the other two is provided.

* `weakAdmissible_iff`: `Σ_{h,2}` embeds with essential boundary iff
  `h + 1 ≤ g`; `strictAdmissible_iff`: iff `1 ≤ h ∧ h + 2 ≤ g`.
  At `g = 4`: weak `h ∈ {0,1,2,3}`, strict `h ∈ {1,2}` (`strictLevels_bring`).
  For comparison, the knot filter gives `k ∈ {1,2,3}`: `g - 1` levels for one
  boundary curve, `g - 2` (strict) for two.
* `homogeneous_two_component_strict_bring`: for homogeneous two-component
  3-braid closures of length `n`, strict admits exactly `n ∈ {5, 7}`, weak
  exactly `n ∈ {3, 5, 7, 9}`.
* `ladder_strict`: under the strict reading the **electron is excluded**
  (its Seifert surface, the Hopf band, is an annulus, so its two boundary
  curves are parallel on `Σ₄`); `μ` and `C0` pass.  `ladder_weak`: all three
  pass.
* `filter_blind_mu_c0`: `μ` and `C0` have the same Seifert genus, so **no
  surface-embedding filter of this kind can separate them**: it sees only
  `(g, h, r)`.
* `orientation_profiles`: the Alexander route gives the genus in both
  orientation classes: `e ↦ (0,0)`, `μ ↦ (1,0)` (the antiparallel `T(2,4)`
  bounds an annulus), `C0 ↦ (1,1)`.  These three profiles are distinct and
  increase strictly in the product order (`profiles_strict_chain`).
  `strict_orientation_counts`: the number of orientation classes in which the
  strict filter admits the lepton is `0, 1, 2` for `e, μ, C0`.

## What is NOT established

0. Two topological inputs of §5 (`SubsurfaceClassification`,
   `AlternatingAlexanderGenus`) are hypotheses, not theorems.  Every
   topological statement here is conditional on one of them.  The third one,
   `StallingsHomogeneous`, is proved for the links in three-space.
1. The essentiality premise, and the choice between its two readings, are
   modelling statements, labelled as such.
2. **Neither reading produces the number 3.**  Strict admits two ladder members
   at one genus level, and has two levels in total; weak admits all three
   ladder members, but at two genus levels, out of four in total.  The three
   orientation profiles separate `e, μ, C0`, but they describe the three links
   that were given; they are not a count that stops at three.
3. A genus bound does not bound crossing number, so the filter by itself does
   not end the ladder of odd 3-braid closures; which closures of length 7 are
   non-split and prime (the strict filter's second level) is not enumerated
   here.
-/

namespace QOU.BringsSurface.EssentialSeparatingLinkCount

/-! ## 1. Two-boundary subsurfaces of `Σ_g` -/

/-- The complement of an embedded connected `Σ_{h,2}` in the closed genus-`g`
surface: connected (`Σ_{g',2}`) or split into two one-boundary pieces
(`Σ_{a,1} ⊔ Σ_{b,1}`). -/
inductive Complement (g h : Nat) where
  | connected (g' : Nat) (eq : g' + h + 1 = g)
  | split (a b : Nat) (eq : a + b + h = g)

/-- Euler characteristic of a genus-`k` surface with two boundary components. -/
def chiTwoBoundary (k : Nat) : Int := -2 * (k : Int)

/-- Euler characteristic of a genus-`k` surface with one boundary component. -/
def chiOneBoundary (k : Nat) : Int := 1 - 2 * (k : Int)

/-- Euler characteristic of the complement. -/
def complementChi {g h : Nat} : Complement g h → Int
  | .connected g' _ => chiTwoBoundary g'
  | .split a b _ => chiOneBoundary a + chiOneBoundary b

/-- Gluing `F` and its complement along two circles (`χ = 0`) gives `Σ_g`. -/
theorem euler_additivity {g h : Nat} (c : Complement g h) :
    chiTwoBoundary h + complementChi c = 2 - 2 * (g : Int) := by
  cases c with
  | connected g' e => simp only [complementChi, chiTwoBoundary]; omega
  | split a b e => simp only [complementChi, chiTwoBoundary, chiOneBoundary]; omega

/-- **Weak essentiality**: no complementary piece is a disk (each boundary
curve is essential).  A two-boundary piece is never a disk. -/
def BoundaryEssential {g h : Nat} : Complement g h → Prop
  | .connected _ _ => True
  | .split a b _ => a ≠ 0 ∧ b ≠ 0

/-- **No parallel boundary**: no piece of `Σ_g ∖ ∂F` is an annulus.  `F` is an
annulus iff `h = 0`; a connected complement is an annulus iff `g' = 0`;
one-boundary pieces are never annuli. -/
def NoParallelBoundary {g h : Nat} : Complement g h → Prop
  | .connected g' _ => h ≠ 0 ∧ g' ≠ 0
  | .split _ _ _ => h ≠ 0

/-- `Σ_{h,2}` embeds in `Σ_g` with essential boundary curves. -/
def WeakAdmissible (g h : Nat) : Prop :=
  ∃ c : Complement g h, BoundaryEssential c

/-- `Σ_{h,2}` embeds in `Σ_g` with boundary an essential multicurve (no
disk, no annulus among the pieces). -/
def StrictAdmissible (g h : Nat) : Prop :=
  ∃ c : Complement g h, BoundaryEssential c ∧ NoParallelBoundary c

theorem weakAdmissible_iff (g h : Nat) : WeakAdmissible g h ↔ h + 1 ≤ g := by
  constructor
  · rintro ⟨c, hc⟩
    cases c with
    | connected g' e => omega
    | split a b e =>
      simp only [BoundaryEssential] at hc
      omega
  · intro hg
    exact ⟨.connected (g - h - 1) (by omega), trivial⟩

theorem strictAdmissible_iff (g h : Nat) :
    StrictAdmissible g h ↔ 1 ≤ h ∧ h + 2 ≤ g := by
  constructor
  · rintro ⟨c, hE, hP⟩
    cases c with
    | connected g' e =>
      simp only [NoParallelBoundary] at hP
      omega
    | split a b e =>
      simp only [BoundaryEssential] at hE
      simp only [NoParallelBoundary] at hP
      omega
  · rintro ⟨h1, h2⟩
    refine ⟨.connected (g - h - 1) (by omega), trivial, ?_⟩
    show h ≠ 0 ∧ g - h - 1 ≠ 0
    exact ⟨by omega, by omega⟩

instance (g h : Nat) : Decidable (WeakAdmissible g h) :=
  decidable_of_iff _ (weakAdmissible_iff g h).symm

instance (g h : Nat) : Decidable (StrictAdmissible g h) :=
  decidable_of_iff _ (strictAdmissible_iff g h).symm

theorem bring_weak (h : Nat) : WeakAdmissible 4 h ↔ h ≤ 3 := by
  rw [weakAdmissible_iff]; omega

theorem bring_strict (h : Nat) : StrictAdmissible 4 h ↔ h = 1 ∨ h = 2 := by
  rw [strictAdmissible_iff]; omega

/-- Admissible genus levels for two-boundary Seifert surfaces. -/
def strictLevels (g : Nat) : List Nat :=
  (List.range (g + 1)).filter (fun h => decide (StrictAdmissible g h))

def weakLevels (g : Nat) : List Nat :=
  (List.range (g + 1)).filter (fun h => decide (WeakAdmissible g h))

theorem strictLevels_bring : strictLevels 4 = [1, 2] := by decide

theorem weakLevels_bring : weakLevels 4 = [0, 1, 2, 3] := by decide

/-- Strict has `g - 2` levels and weak has `g` (listed for `2 ≤ g ≤ 6`; the
general statements are the two `_iff` theorems). -/
theorem level_counts :
    (strictLevels 2).length = 0 ∧ (strictLevels 3).length = 1 ∧
    (strictLevels 4).length = 2 ∧ (strictLevels 5).length = 3 ∧
    (strictLevels 6).length = 4 ∧
    (weakLevels 2).length = 2 ∧ (weakLevels 4).length = 4 ∧
    (weakLevels 6).length = 6 := by decide

/-! ## 2. The words `e`, `μ`, `C0` and their genus from the braid word -/

/-- A 3-braid word: `±1` is `σ₀^{±1}`, `±2` is `σ₁^{±1}`. -/
abbrev Word := List Int

def eWord : Word := [1, 2, 1]
def muWord : Word := [1, 1, 1, 1, -2]
def c0Word : Word := [1, 1, -2, 1, -2]

/-- Homogeneous: each generator occurs with one sign only. -/
def isHomogeneous (w : Word) : Bool :=
  [1, 2].all fun i => !(w.contains i && w.contains (-i))

/-- The word has the letters `±1, ±2` only, and both generators occur. -/
def isFull (w : Word) : Bool :=
  (w.all fun x => x.natAbs == 1 || x.natAbs == 2) &&
    [1, 2].all fun i => w.contains i || w.contains (-i)

/-- Swap positions `i, i+1` of a three-strand arrangement. -/
def swapAt : Nat → List Nat → List Nat
  | 0, [a, b, c] => [b, a, c]
  | 1, [a, b, c] => [a, c, b]
  | _, l => l

/-- Which original strand sits at each position after the word. -/
def arrangement (w : Word) : List Nat :=
  w.foldl (fun p x => swapAt (x.natAbs - 1) p) [0, 1, 2]

def fixedPoints (p : List Nat) : Nat :=
  ((List.range 3).filter fun i => p[i]? == some i).length

/-- Number of components of the closure (cycles of the permutation in `S₃`). -/
def components (w : Word) : Nat :=
  match fixedPoints (arrangement w) with
  | 3 => 3
  | 1 => 2
  | _ => 1

/-- Genus of the Seifert-algorithm surface of the closure of an `s`-strand
word: `χ = s - n`, `χ = 2 - 2h - r`.  That it is minimal for homogeneous
words with both generators is `StallingsHomogeneous` (§5), proved in
`QOU.BringsSurface.HomogeneousThreeBraidGenus`. -/
def braidSeifertGenus (s : Nat) (w : Word) : Nat :=
  (w.length + 2 - s - components w) / 2

theorem ladder_homogeneous :
    isHomogeneous eWord = true ∧ isHomogeneous muWord = true ∧
    isHomogeneous c0Word = true := by decide

theorem ladder_full :
    isFull eWord = true ∧ isFull muWord = true ∧ isFull c0Word = true := by decide

theorem ladder_two_components :
    components eWord = 2 ∧ components muWord = 2 ∧ components c0Word = 2 := by
  decide

theorem ladder_braid_genus :
    braidSeifertGenus 3 eWord = 0 ∧ braidSeifertGenus 3 muWord = 1 ∧
    braidSeifertGenus 3 c0Word = 1 := by decide

/-- Twice the linking number, counted on the word: signed crossings between
strands of different components. -/
def linkingTwice (w : Word) : Int :=
  let fin := arrangement w
  let single := fun (s : Nat) => fin[s]? == some s
  (w.foldl (fun (acc : List Nat × Int) x =>
      let i := x.natAbs - 1
      let a := acc.1.getD i 0
      let b := acc.1.getD (i + 1) 0
      let n := if single a != single b then acc.2 + (if x > 0 then 1 else -1) else acc.2
      (swapAt i acc.1, n)) ([0, 1, 2], 0)).2

theorem ladder_linking :
    linkingTwice eWord = 2 ∧ linkingTwice muWord = 4 ∧ linkingTwice c0Word = 0 := by
  decide

/-- For a homogeneous two-component closure of a 3-braid word of length `n`,
the genus is `(n - 3)/2`; strict admits exactly `n ∈ {5, 7}` and weak exactly
`n ∈ {3, 5, 7, 9}`. -/
theorem homogeneous_two_component_strict_bring (n : Nat) (hn : n % 2 = 1) (h3 : 3 ≤ n) :
    (StrictAdmissible 4 ((n + 2 - 3 - 2) / 2) ↔ n = 5 ∨ n = 7) ∧
    (WeakAdmissible 4 ((n + 2 - 3 - 2) / 2) ↔ n = 3 ∨ n = 5 ∨ n = 7 ∨ n = 9) := by
  rw [strictAdmissible_iff, weakAdmissible_iff]
  constructor <;> omega

/-! ## 3. The ladder under the two readings -/

/-- Strict reading, braid orientation: the electron is excluded (Hopf band is an
annulus), `μ` and `C0` pass. -/
theorem ladder_strict :
    ¬ StrictAdmissible 4 (braidSeifertGenus 3 eWord) ∧
    StrictAdmissible 4 (braidSeifertGenus 3 muWord) ∧
    StrictAdmissible 4 (braidSeifertGenus 3 c0Word) := by decide

/-- Weak reading: all three pass. -/
theorem ladder_weak :
    WeakAdmissible 4 (braidSeifertGenus 3 eWord) ∧
    WeakAdmissible 4 (braidSeifertGenus 3 muWord) ∧
    WeakAdmissible 4 (braidSeifertGenus 3 c0Word) := by decide

/-- The filter sees only the genus, and `μ`, `C0` have the same genus: any
verdict on one is the verdict on the other. -/
theorem filter_blind_mu_c0 :
    (StrictAdmissible 4 (braidSeifertGenus 3 muWord) ↔
      StrictAdmissible 4 (braidSeifertGenus 3 c0Word)) ∧
    (WeakAdmissible 4 (braidSeifertGenus 3 muWord) ↔
      WeakAdmissible 4 (braidSeifertGenus 3 c0Word)) := by
  have h : braidSeifertGenus 3 muWord = braidSeifertGenus 3 c0Word := by decide
  rw [h]
  exact ⟨Iff.rfl, Iff.rfl⟩

/-- Distinct genus levels occupied by the ladder: two (`0` and `1`). -/
theorem ladder_genus_levels :
    ([eWord, muWord, c0Word].map (braidSeifertGenus 3)).eraseDups = [0, 1] := by
  decide

/-! ## 4. Both orientations, from the two-variable Alexander polynomial -/

/-- Two-variable Laurent polynomial: `((a, b), c)` is `c · t₁^a t₂^b`. -/
abbrev Poly2 := List ((Int × Int) × Int)

/-- `Δ_e = 1` (Hopf link). -/
def deltaE : Poly2 := [((0, 0), 1)]
/-- `Δ_μ = 1 + t₁t₂` (`T(2,4)`). -/
def deltaMu : Poly2 := [((0, 0), 1), ((1, 1), 1)]
/-- `Δ_{C0} = (t₁ - 1)(t₂ - 1) = t₁t₂ - t₁ - t₂ + 1` (Whitehead link). -/
def deltaC0 : Poly2 := [((1, 1), 1), ((1, 0), -1), ((0, 1), -1), ((0, 0), 1)]

/-- `Δ(t, t^ε)` as a list of (exponent, coefficient). -/
def specialize (ε : Int) (p : Poly2) : List (Int × Int) :=
  p.map fun x => (x.1.1 + ε * x.1.2, x.2)

def coeffAt (p : List (Int × Int)) (e : Int) : Int :=
  (p.filter (fun x => x.1 == e)).foldl (fun s x => s + x.2) 0

/-- Exponents `-4, …, 4`, enough for these polynomials. -/
def window : List Int := (List.range 9).map fun (i : Nat) => (i : Int) - 4

def supportExps (p : List (Int × Int)) : List Int :=
  window.filter fun e => coeffAt p e != 0

/-- Span (max minus min exponent with nonzero coefficient). -/
def span (p : List (Int × Int)) : Nat :=
  match supportExps p with
  | [] => 0
  | e :: es => ((es.getLast?.getD e) - e).toNat

/-- Genus of the link oriented by `ε` on the second component:
`span Δ(t, t^ε) / 2`.  That this is the genus of the link is the hypothesis
`AlternatingAlexanderGenus` (§5), not a theorem here. -/
def orientedGenus (ε : Int) (p : Poly2) : Nat := span (specialize ε p) / 2

/-- `Δ(1,1)`, compared with the linking number in `linking_two_routes_agree`. -/
def valueAtOne (p : Poly2) : Int := p.foldl (fun s x => s + x.2) 0

theorem orientation_profiles :
    (orientedGenus 1 deltaE, orientedGenus (-1) deltaE) = (0, 0) ∧
    (orientedGenus 1 deltaMu, orientedGenus (-1) deltaMu) = (1, 0) ∧
    (orientedGenus 1 deltaC0, orientedGenus (-1) deltaC0) = (1, 1) := by decide

/-- The braid route and the Alexander route give the same genus in the braid
orientation. -/
theorem genus_two_routes_agree :
    orientedGenus 1 deltaE = braidSeifertGenus 3 eWord ∧
    orientedGenus 1 deltaMu = braidSeifertGenus 3 muWord ∧
    orientedGenus 1 deltaC0 = braidSeifertGenus 3 c0Word := by decide

/-- Torres' `Δ(1,1)` equals the linking number counted on the braid word. -/
theorem linking_two_routes_agree :
    2 * valueAtOne deltaE = linkingTwice eWord ∧
    2 * valueAtOne deltaMu = linkingTwice muWord ∧
    2 * valueAtOne deltaC0 = linkingTwice c0Word := by decide

/-- The three profiles increase strictly in the product order:
`(0,0) < (1,0) < (1,1)`. -/
theorem profiles_strict_chain :
    orientedGenus 1 deltaE ≤ orientedGenus 1 deltaMu ∧
    orientedGenus (-1) deltaE ≤ orientedGenus (-1) deltaMu ∧
    (orientedGenus 1 deltaE, orientedGenus (-1) deltaE) ≠
      (orientedGenus 1 deltaMu, orientedGenus (-1) deltaMu) ∧
    orientedGenus 1 deltaMu ≤ orientedGenus 1 deltaC0 ∧
    orientedGenus (-1) deltaMu ≤ orientedGenus (-1) deltaC0 ∧
    (orientedGenus 1 deltaMu, orientedGenus (-1) deltaMu) ≠
      (orientedGenus 1 deltaC0, orientedGenus (-1) deltaC0) := by decide

/-- Number of orientation classes `ε ∈ {1, -1}` in which the strict filter
admits the link. -/
def strictOrientationCount (p : Poly2) : Nat :=
  ([1, -1].filter fun ε => decide (StrictAdmissible 4 (orientedGenus ε p))).length

theorem strict_orientation_counts :
    strictOrientationCount deltaE = 0 ∧ strictOrientationCount deltaMu = 1 ∧
    strictOrientationCount deltaC0 = 2 := by decide

/-! ## 5. Topological conclusions, conditional on named hypotheses

`SubsurfaceClassification` and `AlternatingAlexanderGenus` have no instance in
this repository.  Each is an explicit unproved hypothesis.
`StallingsHomogeneous` is proved for the links in three-space in
`QOU.BringsSurface.HomogeneousThreeBraidGenus`.  The theorems derive their
conclusions from the fields.  `LinkData` is the abstract interface: a type of oriented
two-component links with the invariants the hypotheses speak about. -/

/-- Abstract link data: closure of a 3-braid word, minimal Seifert genus of
the link oriented by `ε` on the second component (`ε = 1` is the braid
orientation), its two-variable Alexander polynomial, and the two embedding
predicates "a minimal Seifert surface embeds in `Σ_g` with boundary weakly /
strictly essential". -/
structure LinkData where
  Link : Type
  closure : Word → Link
  genus : Int → Link → Nat
  alexander : Link → Poly2
  alternating : Link → Prop
  embedsWeak : Nat → Int → Link → Prop
  embedsStrict : Nat → Int → Link → Prop

/-- **Unproved hypothesis (curves on surfaces).**  For a two-component link,
a minimal Seifert surface embeds in `Σ_g` with weakly / strictly essential
boundary iff the genus satisfies the combinatorial criterion of §1. -/
class SubsurfaceClassification (T : LinkData) : Prop where
  weak : ∀ g ε L, T.embedsWeak g ε L ↔ WeakAdmissible g (T.genus ε L)
  strict : ∀ g ε L, T.embedsStrict g ε L ↔ StrictAdmissible g (T.genus ε L)

/-- **Homogeneous braids.**  For a homogeneous two-component 3-braid word in
which both generators occur, the Seifert-algorithm surface has minimal genus.
For the links in three-space this is a theorem:
`QOU.BringsSurface.HomogeneousThreeBraidGenus.stallingsHomogeneous`. -/
class StallingsHomogeneous (T : LinkData) : Prop where
  genus_eq : ∀ w : Word, isHomogeneous w = true → isFull w = true → components w = 2 →
    T.genus 1 (T.closure w) = braidSeifertGenus 3 w

/-- **Unproved hypothesis (alternating links).**  The three ladder closures are
alternating with the stated Alexander polynomials, and for an alternating
two-component link the genus in orientation `ε = ±1` is
`span Δ(t, t^ε) / 2`. -/
class AlternatingAlexanderGenus (T : LinkData) : Prop where
  alt_e : T.alternating (T.closure eWord)
  alt_mu : T.alternating (T.closure muWord)
  alt_c0 : T.alternating (T.closure c0Word)
  alex_e : T.alexander (T.closure eWord) = deltaE
  alex_mu : T.alexander (T.closure muWord) = deltaMu
  alex_c0 : T.alexander (T.closure c0Word) = deltaC0
  genus_eq : ∀ L, T.alternating L → ∀ ε, (ε = 1 ∨ ε = -1) →
    T.genus ε L = orientedGenus ε (T.alexander L)

variable {T : LinkData}

/-- Braid orientation, strict reading: the electron does not embed, `μ` and
`C0` do.  Conditional on `SubsurfaceClassification` and `StallingsHomogeneous`. -/
theorem ladder_strict_embeds [SubsurfaceClassification T] [StallingsHomogeneous T] :
    ¬ T.embedsStrict 4 1 (T.closure eWord) ∧
    T.embedsStrict 4 1 (T.closure muWord) ∧
    T.embedsStrict 4 1 (T.closure c0Word) := by
  simp only [SubsurfaceClassification.strict]
  rw [StallingsHomogeneous.genus_eq (T := T) eWord (by decide) (by decide) (by decide),
    StallingsHomogeneous.genus_eq (T := T) muWord (by decide) (by decide) (by decide),
    StallingsHomogeneous.genus_eq (T := T) c0Word (by decide) (by decide) (by decide)]
  exact ladder_strict

/-- Braid orientation, weak reading: all three embed.  Same hypotheses. -/
theorem ladder_weak_embeds [SubsurfaceClassification T] [StallingsHomogeneous T] :
    T.embedsWeak 4 1 (T.closure eWord) ∧
    T.embedsWeak 4 1 (T.closure muWord) ∧
    T.embedsWeak 4 1 (T.closure c0Word) := by
  simp only [SubsurfaceClassification.weak]
  rw [StallingsHomogeneous.genus_eq (T := T) eWord (by decide) (by decide) (by decide),
    StallingsHomogeneous.genus_eq (T := T) muWord (by decide) (by decide) (by decide),
    StallingsHomogeneous.genus_eq (T := T) c0Word (by decide) (by decide) (by decide)]
  exact ladder_weak

/-- Both orientations, strict reading: `e` embeds in neither, `μ` only in the
braid orientation, `C0` in both.  Conditional on `SubsurfaceClassification`
and `AlternatingAlexanderGenus`. -/
theorem ladder_strict_both_orientations
    [SubsurfaceClassification T] [h : AlternatingAlexanderGenus T] :
    (¬ T.embedsStrict 4 1 (T.closure eWord) ∧ ¬ T.embedsStrict 4 (-1) (T.closure eWord)) ∧
    (T.embedsStrict 4 1 (T.closure muWord) ∧ ¬ T.embedsStrict 4 (-1) (T.closure muWord)) ∧
    (T.embedsStrict 4 1 (T.closure c0Word) ∧ T.embedsStrict 4 (-1) (T.closure c0Word)) := by
  simp only [SubsurfaceClassification.strict]
  rw [h.genus_eq _ h.alt_e 1 (.inl rfl), h.genus_eq _ h.alt_e (-1) (.inr rfl),
    h.genus_eq _ h.alt_mu 1 (.inl rfl), h.genus_eq _ h.alt_mu (-1) (.inr rfl),
    h.genus_eq _ h.alt_c0 1 (.inl rfl), h.genus_eq _ h.alt_c0 (-1) (.inr rfl),
    h.alex_e, h.alex_mu, h.alex_c0]
  decide

end QOU.BringsSurface.EssentialSeparatingLinkCount
