import QOU.BringsSurface.EssentialSeparatingLinkCount

/-!
# A three-valued generation index on two-component leptons

Companion to `QOU.BringsSurface.EssentialSeparatingLinkCount` (PR #10129), which
gives the genus of the three ladder links in both relative orientations:
`e ↦ (0,0)`, `μ ↦ (1,0)`, `C0 ↦ (1,1)` (`orientation_profiles`).

## The index

A two-component link `L = K₁ ∪ K₂` has exactly two relative orientations
(`ε = ±1` on `K₂`; reversing both is the same oriented-link type up to
reversal).  Define

    gen(L) = #{ ε ∈ {+1, −1} : the ε-oriented link does not bound an annulus }
           = #{ ε : h(L_ε) ≥ 1 }.

`gen` is an invariant of the **unoriented** link (it ranges over both
orientations) and of its mirror image (bounding an annulus is mirror
invariant).  It needs no choice of orientation, of Bring's genus, or of a
modulus, and it can only take the values `0, 1, 2` (`genIndex_le_two`): the
bound is the number of relative orientations of a two-component link.

The annulus clause is the `NoParallelBoundary` clause of the strict reading in
`EssentialSeparatingLinkCount` (two boundary curves that cobound an annulus are
parallel, Epstein 1966).  Here it is used without the upper genus bound
`h ≤ g − 2`, so `Σ₄` plays **no role**: see "What is not established".

## Why every odd 3-braid closure has two components

An odd word maps to an odd permutation of `S₃`, i.e. a transposition, which
has one fixed point and one 2-cycle: the closure has exactly two components,
one of them the closure of a single strand (`ladder_two_components` in the
companion file checks the ladder).  So `r = 2` and the index is three-valued
for every lepton candidate of the 2026-11-28 ruling, not only the ladder.

## Classification on 3-braid closures (expected arguments for hypotheses H1–H3)

Not proved here (owner ruling 2026-11-28: no citation in place of a proof).
The items below sketch why H1–H3 are expected; the Lean carries them as the
fields of `AnnulusHypotheses` and derives the classification from them.

Let `L` be a non-split, prime two-component closure of a 3-braid.

1. One component is a single strand, hence unknotted.  If an orientation of
   `L` bounds an annulus `A`, both boundary curves are isotopic to the core of
   `A`, so the core is unknotted and `L = ∂A` is the torus link `T(2,2k)`,
   `k ≠ 0` (non-split).
2. In the parallel orientation `T(2,2k)` is the closure of the positive (or
   negative) 2-braid `σ^{2k}`, fibred with fibre the Seifert-algorithm surface
   (Stallings 1978), of genus `|k| − 1`.  So both orientations bound annuli
   iff `|k| = 1`, the Hopf link.
3. A hyperbolic link exterior contains no essential annulus (Thurston), and an
   annulus bounded by `L` meets the exterior in an annulus joining two
   different cusps, which is essential.  So every hyperbolic `L` has
   `gen(L) = 2`.

Hence `gen = 0` exactly for the Hopf link, `gen = 1` exactly for `T(2,2k)`,
`|k| ≥ 2`, and `gen = 2` for everything else (in particular every hyperbolic
closure).  By the link table (Rolfsen, Appendix C) the prime two-component
links of at most five crossings are `2²₁`, `4²₁`, `5²₁`, so the least-crossing
member of each class is

    gen 0 : Hopf = e,     gen 1 : T(2,4) = μ,     gen 2 : Whitehead = C0,

which is the owner's ladder of 2026-11-28, fixed earlier by crossing number
alone.  Every further closure (`6²₁ = T(2,6)` in class 1; `6²₂`, `6²₃`, the
`7²ᵢ` in class 2) falls in a class already occupied, so the index admits no
fourth generation.  A SnapPy enumeration of all odd 3-braid words of length
`3, 5, 7` (the thread's probe, not in the repo) agrees: the only non-hyperbolic
prime non-split closures it finds are `T(2,2)`, `T(2,4)`, `T(2,6)`; the other
non-hyperbolic ones are composite (Hopf # trefoil, Hopf # `5₁`,
`T(2,4)` # trefoil); the rest are hyperbolic (`5²₁`, `6²₂`, `6²₃`, `7²₁`,
`7²₂`, `7²₄`, `7²₅`, `7²₆`).

## Results here (sorry-free, core Lean only, no empirical input)

* `genIndex_le_two`, `genIndex_values`: the index is three-valued.
* `ladder_genIndex`: `e, μ, C0 ↦ 0, 1, 2`, computed from the Alexander
  profiles of the companion file, and `ladder_genIndex_injective`: the ladder
  meets each class exactly once.
* `torus_profiles`, `torus_genIndex`: for `T(2,2k)`, `k = 1, 2, 3`, the
  Alexander profile is `(k − 1, 0)`, so `gen = 0, 1, 1`: `T(2,6)` repeats the
  muon's class.  `torus_braid_genus`: the braid route gives the parallel
  genus `k − 1` for `k ≤ 8`.
* Two alternatives, recorded with their verdicts:
  - `ladder_lk_mod_three`: the linking number mod 3 (the `μ₃` holonomy of
    `K₂` in the 3-fold cyclic cover branched along the unknotted `K₁`) is
    `1, 2, 0` on the ladder, one per residue.  But it needs the braid
    orientation, and the orientation-free version (whether `K₂` lifts to one
    or three components, `gcd(lk, 3)`, cited) gives only two classes:
    `ladder_lift_components` = `1, 1, 3`.
  - `ladder_psl25_orders`: through `B₃ → SL(2,ℤ)` (Burau at `t = −1`) and
    reduction mod 5 (`S₅ ≅ PGL(2,5)` fixes the prime from `Aut(Σ₄)`), the
    images have projective orders `2, 3, 2`: `e` and `C0` collide, so this
    route does not separate the ladder.

## What is not established

1. The identification "generation = value of `gen`" is a proposal made after
   the ladder was known.  The index was not tuned to the ladder (it is the
   annulus clause of PR #10129's strict filter, counted over orientations),
   but its adoption is the owner's decision.
2. **It is not connected to the Prym count `3 = g − 1`.**  Here
   `3 = 2^{r−1} + 1` with `r = 2` forced by odd 3-braids; Bring's genus does
   not enter.  The two threes are different numbers that happen to agree.
3. Items 1–3 of the classification are unproved inputs, carried as the named
   hypotheses H1–H3 (`AnnulusHypotheses`) and H4 (`LadderSpanHypothesis`);
   the Lean derives the classification and the ladder values from them and
   checks the finite arithmetic on the Alexander and braid data.
-/

namespace QOU.BringsSurface.LinkAnnulusGenerationIndex

open QOU.BringsSurface.EssentialSeparatingLinkCount

/-! ## 1. The index on genus profiles -/

/-- Genus of a link in its two relative orientations. -/
abbrev Profile := Nat × Nat

/-- Number of relative orientations in which the link does not bound an
annulus (genus `≥ 1`). -/
def genIndex (p : Profile) : Nat :=
  (if p.1 = 0 then 0 else 1) + (if p.2 = 0 then 0 else 1)

theorem genIndex_le_two (p : Profile) : genIndex p ≤ 2 := by
  unfold genIndex; split <;> split <;> omega

theorem genIndex_values (p : Profile) :
    genIndex p = 0 ∨ genIndex p = 1 ∨ genIndex p = 2 := by
  have := genIndex_le_two p; omega

/-- All three values occur. -/
theorem genIndex_surjective (n : Nat) (hn : n ≤ 2) : ∃ p : Profile, genIndex p = n := by
  rcases (by omega : n = 0 ∨ n = 1 ∨ n = 2) with h | h | h <;> subst h
  · exact ⟨(0, 0), rfl⟩
  · exact ⟨(1, 0), rfl⟩
  · exact ⟨(1, 1), rfl⟩

/-- The profile of a two-variable Alexander polynomial (companion file). -/
def alexProfile (Δ : Poly2) : Profile := (orientedGenus 1 Δ, orientedGenus (-1) Δ)

/-! ## 2. The ladder -/

theorem ladder_genIndex :
    genIndex (alexProfile deltaE) = 0 ∧
    genIndex (alexProfile deltaMu) = 1 ∧
    genIndex (alexProfile deltaC0) = 2 := by decide

/-- The ladder meets each class exactly once. -/
theorem ladder_genIndex_injective :
    [deltaE, deltaMu, deltaC0].map (fun Δ => genIndex (alexProfile Δ)) = [0, 1, 2] := by
  decide

/-! ## 3. The torus family `T(2,2k)` -/

/-- `Δ_{T(2,2k)}(t₁,t₂) = 1 + t₁t₂ + ⋯ + (t₁t₂)^{k−1}`. -/
def deltaTorus (k : Nat) : Poly2 :=
  (List.range k).map fun (j : Nat) => (((j : Int), (j : Int)), (1 : Int))

theorem deltaTorus_one : deltaTorus 1 = deltaE := by decide
theorem deltaTorus_two : deltaTorus 2 = [((0, 0), 1), ((1, 1), 1)] := by decide

theorem torus_profiles :
    alexProfile (deltaTorus 1) = (0, 0) ∧
    alexProfile (deltaTorus 2) = (1, 0) ∧
    alexProfile (deltaTorus 3) = (2, 0) := by decide

/-- `T(2,6)` lands in the muon's class: no new generation. -/
theorem torus_genIndex :
    genIndex (alexProfile (deltaTorus 1)) = 0 ∧
    genIndex (alexProfile (deltaTorus 2)) = 1 ∧
    genIndex (alexProfile (deltaTorus 3)) = 1 := by decide

/-- `T(2,2k)` as the 3-braid word `σ₀^{2k} σ₁`. -/
def torusWord (k : Nat) : Word := List.replicate (2 * k) 1 ++ [2]

/-- Braid route: two components and parallel genus `k − 1`, for `1 ≤ k ≤ 8`. -/
theorem torus_braid_genus :
    ∀ k ∈ [1, 2, 3, 4, 5, 6, 7, 8],
      components (torusWord k) = 2 ∧ braidSeifertGenus 3 (torusWord k) = k - 1 := by
  decide

/-- The two routes agree on the parallel genus for `k = 1, 2, 3`. -/
theorem torus_two_routes_agree :
    ∀ k ∈ [1, 2, 3], orientedGenus 1 (deltaTorus k) = braidSeifertGenus 3 (torusWord k) := by
  decide

/-! ## 4. Alternative A: linking number mod 3 -/

/-- Linking number from the word (companion file counts twice it). -/
def linking (w : Word) : Int := linkingTwice w / 2

theorem ladder_lk_mod_three :
    linking eWord % 3 = 1 ∧ linking muWord % 3 = 2 ∧ linking c0Word % 3 = 0 := by decide

/-- Components of the preimage of `K₂` in the 3-fold cyclic cover branched
along the unknotted `K₁`: `gcd(lk, 3)` (cited).  Orientation-free, and only
two-valued. -/
def liftComponents (lk : Int) : Nat := if lk % 3 = 0 then 3 else 1

theorem ladder_lift_components :
    liftComponents (linking eWord) = 1 ∧ liftComponents (linking muWord) = 1 ∧
    liftComponents (linking c0Word) = 3 := by decide

/-! ## 5. Alternative B: image in `PSL(2,5)` -/

/-- A `2 × 2` matrix over `ℤ/5`, entries in `0..4`, row-major. -/
abbrev M2 := Nat × Nat × Nat × Nat

def mul5 : M2 → M2 → M2
  | (a, b, c, d), (e, f, g, h) =>
    ((a * e + b * g) % 5, (a * f + b * h) % 5, (c * e + d * g) % 5, (c * f + d * h) % 5)

/-- Burau at `t = −1`, reduced mod 5: `σ₀ ↦ [[1,1],[0,1]]`, `σ₁ ↦ [[1,0],[−1,1]]`. -/
def gen5 : Int → M2
  | 1 => (1, 1, 0, 1)
  | -1 => (1, 4, 0, 1)
  | 2 => (1, 0, 4, 1)
  | -2 => (1, 0, 1, 1)
  | _ => (1, 0, 0, 1)

def img5 (w : Word) : M2 := w.foldl (fun m x => mul5 m (gen5 x)) (1, 0, 0, 1)

def isScalarPM (m : M2) : Bool := m == (1, 0, 0, 1) || m == (4, 0, 0, 4)

/-- Order in `PSL(2,5)` (searched up to 10; `PSL(2,5) ≅ A₅` has orders `1,2,3,5`). -/
def pslOrder (m : M2) : Nat :=
  ((List.range 10).map (· + 1)).find? (fun n =>
    isScalarPM ((List.replicate n m).foldl mul5 (1, 0, 0, 1))) |>.getD 0

theorem ladder_psl25_orders :
    pslOrder (img5 eWord) = 2 ∧ pslOrder (img5 muWord) = 3 ∧
    pslOrder (img5 c0Word) = 2 := by decide

/-- The composite word `σ₀³σ₁²` (Hopf link # trefoil) also closes to two
components. Its knotted component bounds no annulus, so it has index 2 with
five crossings, tying the Whitehead link; the least-crossing selection of `C0`
therefore needs primality. -/
def hopfTrefoilWord : Word := [1, 1, 1, 2, 2]

theorem hopfTrefoil_two_components : components hopfTrefoilWord = 2 := by decide

/-- So the `PSL(2,5)` order does not separate `e` from `C0`. -/
theorem psl25_collides_e_c0 : pslOrder (img5 eWord) = pslOrder (img5 c0Word) := by decide

/-! ## 5b. Which invariants separate the τ closure `T(2,6)` from the muon's `T(2,4)`

`genIndex` counts the orientations that bound no annulus, so it cannot see past
`T(2,4)`: every `T(2,2k)` with `k ≥ 2` has index `1` (`torus_genIndex`). The
Alexander profile it is computed from does separate them, `(1,0)` against
`(2,0)` (`torus_profiles`): the count forgets the parallel genus.

On the three lepton words `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀⁶σ₁⁻¹`:

* parallel Seifert genus (braid route) `0, 1, 2`;
* linking number `1, 2, 3`, hence `lk mod 3 = 1, 2, 0`;
* lift components in the 3-fold cover `1, 1, 3`;
* order of the image in `PSL(2,5)` `2, 3, 5`.

The genus and the linking number grow with `k` and have no three-value bound:
`T(2,8)` has parallel genus `3` (`torus_braid_genus`). `lk mod 3` is three-valued
by construction and repeats at `T(2,8)` (`lk = 4 ≡ 1`, the electron's value).
The `PSL(2,5)` order is a conjugacy invariant of the braid, not of the closed
link (it is not Markov invariant). -/

/-- The τ word `σ₀⁶σ₁⁻¹` (closure `T(2,6)`). -/
def tauT26Word : Word := [1, 1, 1, 1, 1, 1, -2]

theorem lepton_words_two_components :
    components eWord = 2 ∧ components muWord = 2 ∧ components tauT26Word = 2 := by
  decide

theorem lepton_parallel_genus :
    braidSeifertGenus 3 eWord = 0 ∧ braidSeifertGenus 3 muWord = 1 ∧
      braidSeifertGenus 3 tauT26Word = 2 := by
  decide

theorem lepton_linking :
    linking eWord = 1 ∧ linking muWord = 2 ∧ linking tauT26Word = 3 := by decide

theorem lepton_lk_mod_three :
    linking eWord % 3 = 1 ∧ linking muWord % 3 = 2 ∧ linking tauT26Word % 3 = 0 := by
  decide

theorem lepton_lift_components :
    liftComponents (linking eWord) = 1 ∧ liftComponents (linking muWord) = 1 ∧
      liftComponents (linking tauT26Word) = 3 := by
  decide

theorem lepton_psl25_orders :
    pslOrder (img5 eWord) = 2 ∧ pslOrder (img5 muWord) = 3 ∧
      pslOrder (img5 tauT26Word) = 5 := by
  decide

/-- `genIndex` collides `μ` and `τ` while the profile separates them. -/
theorem genIndex_forgets_parallel_genus :
    genIndex (alexProfile (deltaTorus 2)) = genIndex (alexProfile (deltaTorus 3)) ∧
      alexProfile (deltaTorus 2) ≠ alexProfile (deltaTorus 3) := by
  decide

/-- The linking number mod 3 repeats: `T(2,8)` meets the electron's value. -/
theorem lk_mod_three_repeats_at_T28 :
    linking (torusWord 4) % 3 = linking eWord % 3 := by decide

/-! ## Named unproved hypotheses (owner ruling 2026-11-28: no citation in place of a proof)

The classification and the ladder evaluation use three classical facts that
are not yet formalised. Each is a field of a class below, so every theorem
that uses one carries it as an explicit instance hypothesis.

* `cable`  (H1): if an orientation of a two-component odd-3-braid closure
  bounds an annulus, the closure is `T(2,2k)` (the annulus core is the
  unknotted fixed-strand component).
* `antiparallel` (H2): `T(2,2k)` bounds an annulus in the antiparallel
  orientation (being formalised as `QOU.MathlibExt.PL.closure_cobound`, #10156).
* `parallel` (H3): `T(2,2k)` bounds an annulus in the parallel orientation iff
  `|k| = 1` (its Seifert genus is `|k| - 1`, by fibredness of homogeneous
  braid closures).
* `span` (H4, separate class): for the three ladder links the oriented
  Seifert genera equal the Alexander-span genera.
-/

/-- Abstract two-component closures with their annulus data and the three
named hypotheses H1–H3. Orientation `1` is parallel, `-1` antiparallel. -/
class AnnulusHypotheses (Link : Type) where
  /-- `bounds L ε`: the orientation `L_ε` bounds an embedded annulus. -/
  bounds : Link → Int → Bool
  /-- `twist L = some k` iff `L` is the torus link `T(2,2k)`, `k ≠ 0`. -/
  twist : Link → Option Int
  /-- H1 (cabling, unproved here). -/
  cable : ∀ L ε, bounds L ε = true → (twist L).isSome = true
  /-- H2 (antiparallel annulus, pending #10156). -/
  antiparallel : ∀ L k, twist L = some k → bounds L (-1) = true
  /-- H3 (parallel genus `|k| - 1`, unproved here). -/
  parallel : ∀ L k, twist L = some k → (bounds L 1 = true ↔ k.natAbs = 1)

namespace AnnulusHypotheses

variable {Link : Type} [AnnulusHypotheses Link]

/-- The orientation-annulus index of an abstract closure. -/
def gen (L : Link) : Nat :=
  (if bounds L 1 = true then 0 else 1) + (if bounds L (-1) = true then 0 else 1)

theorem gen_hopf (L : Link) (k : Int) (h : twist L = some k) (hk : k.natAbs = 1) :
    gen L = 0 := by
  have h1 := (parallel L k h).2 hk
  have h2 := antiparallel L k h
  simp [gen, h1, h2]

theorem gen_torus (L : Link) (k : Int) (h : twist L = some k) (hk : 2 ≤ k.natAbs) :
    gen L = 1 := by
  have h1 : bounds L 1 = false := by
    cases hb : bounds L 1 with
    | false => rfl
    | true => have := (parallel L k h).1 hb; omega
  have h2 := antiparallel L k h
  simp [gen, h1, h2]

theorem gen_other (L : Link) (h : twist L = none) : gen L = 2 := by
  have h1 : bounds L 1 = false := by
    cases hb : bounds L 1 with
    | false => rfl
    | true => have := cable L 1 hb; simp [h] at this
  have h2 : bounds L (-1) = false := by
    cases hb : bounds L (-1) with
    | false => rfl
    | true => have := cable L (-1) hb; simp [h] at this
  simp [gen, h1, h2]

/-- The classification, conditional on H1–H3. -/
theorem classification (L : Link) :
    (∀ k, twist L = some k → k.natAbs = 1 → gen L = 0) ∧
    (∀ k, twist L = some k → 2 ≤ k.natAbs → gen L = 1) ∧
    (twist L = none → gen L = 2) :=
  ⟨fun k h hk => gen_hopf L k h hk, fun k h hk => gen_torus L k h hk, gen_other L⟩

end AnnulusHypotheses

/-- H4: the oriented Seifert genera of the three ladder links equal their
Alexander-span genera (alternating links; unproved here). -/
class LadderSpanHypothesis (Link : Type) where
  seifertProfile : Link → Profile
  e : Link
  mu : Link
  c0 : Link
  span_e : seifertProfile e = alexProfile deltaE
  span_mu : seifertProfile mu = alexProfile deltaMu
  span_c0 : seifertProfile c0 = alexProfile deltaC0

/-- The ladder evaluation, conditional on H4. -/
theorem ladder_genIndex_of_span {Link : Type} [h : LadderSpanHypothesis Link] :
    genIndex (h.seifertProfile h.e) = 0 ∧ genIndex (h.seifertProfile h.mu) = 1 ∧
      genIndex (h.seifertProfile h.c0) = 2 := by
  rw [h.span_e, h.span_mu, h.span_c0]
  exact ladder_genIndex

end QOU.BringsSurface.LinkAnnulusGenerationIndex
