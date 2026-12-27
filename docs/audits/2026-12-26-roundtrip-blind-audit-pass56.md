# RT-3 blind round-trip audit, pass 56 (bean qou-da6d)

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–55 (four blind legs;
here A+B and C+D were each run by one blind reader). "verified" = checked against
the source; "agent" = blind-leg finding not re-checked. Findings only;
restatements and kind changes are owner decisions (§4).

## 1. Sample

The last 7 unaudited blocks from the pass 55 draw. With this pass every block in
the 1,099-block population added up to 2026-12-26 has a blind round-trip record.

## 2. Lean proof classes

G 5, T 2. No `sorry`, `axiom` or `native_decide`. Screens: no photon form; P07's
Markov parameter is q³/(1+q²), convention D; no convention C; no measured values.

Set aside after checking: P05 — leg B feared `hπ.exists_smooth_section` and
`hπ.exists_diffeomorph` were structure fields. They are theorems
(`SmoothSection/ExistsSmoothSection.lean:30`, `ExistsDiffeomorph.lean:30`);
`IsSmoothPrincipalBundle` carries only projection, action, freeness and local
trivialisations. G.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | prop:mixed-cable-recoupling-defect | G | Identity checked by hand: 2·glued − δ²(a₀+a₁)(b₀+b₁) = (2−δ²)(a₀−a₁)(b₀−b₁); δ never assumed a unit though weights use 1/[2]²; "a full twist is central" unproved; item 5 needs c to cancel | agent |
| P02 | prop:pure-gauge-pairing-zero-modes | G | Part 3 asserts the mate slides across η; that is the snake-identity lemma and the whole content; part 4 likewise; physics paragraph and unproved "many more zero modes" in the statement | agent |
| P03 | prop:flavour-colour-object-gates-blind | T | `colourTripleData` and `flavourTripleData` are literal records equal by `decide` (line 88); the theorem rewrites with that equality. Narrative: "any gate from Sym³ or Λ³" exceeds the argument; the antisymmetric flavour singlet in 3⊗3⊗3 is missed; triality depends on an unfixed complex structure; level-4/level-5 claims unproved inside the statement | verified (Lean), agent (rest) |
| P04 | prop:observability-q-independent | T | `LayerHom L X Y := X ⟶ Y` ignores `L` (line 35), so the iff is `Iff.rfl`; narrative admits this. Possible vacuity if Ad(A) contains the unit; "q > 1" for a 𝔾_m section needs order | verified (Lean), agent (rest) |
| P05 | prop:principal-bundle-smooth-section | G | See §2; fibre transitivity used unstated; C^n calculus on possibly incomplete normed space unspecified | set aside |
| P06 | prop:nilpotent-jordan-form-over-a-ring | G | Item 3 argued in one direction; left/right modules unstated | agent |
| P07 | thm:markov-trace-ring-level-unique | G | Convention D; ι vs ι∘ι notation; "uniqueness half of Jones–Markov" names item 3, which fixes one z | agent |

## 4. Owner decisions (none taken here)

1. P03 and P04: the Lean is true by definition; restate with content, or keep
   as recorded trivialities.
2. P02: prove the sliding identity from the snake identities.
