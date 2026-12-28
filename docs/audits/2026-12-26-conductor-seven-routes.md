# Every route to conductor 7 and to W, and the weakest single extra premise (Dec 26 2026)

Thread "Derive why flavour picks conductor 7". Lean for the premise:
`QOU/EightfoldWay/FlavourOddConductorPremise.lean`. Nothing here is adopted.

## Routes tried, and exactly where each stops
| # | Route | Lean / PR | What it reaches | Why it does not derive 7 (or W) |
|---|---|---|---|---|
| 1 | Complex 3 inside the PSL(2,p) family | `FiniteFlavourCandidates` (#11307) | p = 7 | takes the PSL(2,p) family as given |
| 2 | Conductor-7 modular data | `ConductorSevenModular` (#15614) | the PSL(2,7) relations | ζ with Φ₇(ζ) = 0 is a hypothesis; no ring with it is built |
| 3 | Braid side: irreducible 3-dim B₃ rep, finite image, complex | `FlavourLevelSelection` (#15641) | primitive ⇒ PSL(2,7), N = 7 | primitivity is a named hypothesis, and it is needed: the monomial witness is complex with N = 14 |
| 4 | Rank-3 modular data | #15641 follow-up (f702feae69) | primitive ⇔ no nontrivial invertible simple (Z₃ reducible, Ising N = 16, SO(3)₅ N = 7) | "no invertible" is not derived |
| 5 | Flavour = integer-spin part of SU(2)_k (hypothesis E) | `FlavourEvenPartLevel` (#15723) | rank 3 ⇔ k ∈ {4, 5}; no invertible ⇒ k = 5 ⇒ 7 | needs (E) and "no invertible" (the same premise as row 4) |
| 6 | Read (E) on W itself | core axiom Hom(𝟙, W⊗W) = 0; `every_simple_self_dual` (#19841) | — | every SU(2)_k simple is self-dual, so (E) can only describe the B₃ hom space, never W |
| 7 | Colour versus flavour level | #16010, `rank_three_split`, monodromy (Dec 25) | level 4 condenses to SU(3)₁ (colour, naming ruling), level 5 does not; k = 5 splits as a Deligne factor | separates the two levels; does not pick flavour's level without (E) |
| 8 | Spin multiplicity three (the 2026-12-04 lead) | `SpinMultiplicityThreeBraidNoGo` (#19841) | — | B₃ action is 2 + 1 at every q; B₄ image infinite at r = 7; paired object self-dual |
| 9 | Generations as linking-number lines | #15641 discussion | — | that is the imprimitive case (conductor 14), so it competes with 7; owner question |

W itself: an axiom datum (owner card 2026-12-04, "W stays postulated"); rows 6 and 8 rule out the
two routes that tried to identify it, and by the naming ruling W is the colour fundamental.

## The weakest single extra premise
Standing hypotheses shared by rows 3–5: the generation B₃ representation is 3-dimensional,
irreducible and has finite projective image; the core axiom supplies "complex" (not
projectively self-dual). On these, the imprimitive case splits by the line permutation
π(σ₁) ∈ S₃, which is non-trivial because σ₁ and σ₂ are conjugate and generate:
- 3-cycle (image ℤ/3): σ₁³ is a scalar (`cyclic_type_cube_scalar`), so N | 3: spherical, hence
  real (#15641 step 2), excluded by complex. A brute-force scan of monomial ℤ/3-type irreducible
  representations over μ_m, m ≤ 9, found only N = 3, as the lemma says.
- transposition (image S₃, a 3-cycle could not generate S₃): σ₁^N scalar forces 2 | N
  (`transposition_type_even`).

So **N odd ⇒ primitive ⇒ N = 7** (`odd_conductor_forces_seven`), and conversely N = 7 is odd.
On the standing hypotheses, "the flavour twist has odd projective order" is equivalent to
primitivity, and it cannot be weakened to "3 ∤ N" or "N ≥ 6": the even conductors of the
transposition type (e.g. N = 14) meet every other hypothesis (`even_fourteen_on_dichotomy`).
In modular-data language (row 4) the same premise reads "no nontrivial invertible simple".

`FlavourOddConductorPremise` records it as a class with **no instance**
(`conductor_seven_of_premise`). Nothing on main derives the oddness of the twist. Whether a core
axiom (for example the boson condition on Λ³W) could supply it is not examined here.

## Standards
No measured input, no fit, nothing adopted. Cited: Blichfeldt's list and the (2,3)-generation
step (#15641), the spherical bound (#15641), the structure of imprimitive groups in dimension 3.
