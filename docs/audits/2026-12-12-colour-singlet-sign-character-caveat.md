# S3: the colour-singlet null-homology reduction needs orientation-preserving invariance

Date 2026-12-12. Beans `qou-x4qm`, `qou-xtcl`, `qou-gen3`. Gap register row S3.
Builds on PR #13467 (`ColourSingletNullHomology.lean`). No measured value enters.

## 1. Corpus first
- `docs/audits/2026-12-07-generations-null-homology-premise.md`: linking number does not justify null-homology.
- #13467: a class of `H¹(Σ₄; R)` fixed by the colour `S₃` (coordinates {2,3,4}) is zero; reduces the premise of `EvenLadderEssentialCurves` to the slot assignment `5̄ = 3̄ ⊕ 2`.

## 2. Literature
- Farb–Margalit, *A Primer on Mapping Class Groups*, §1.3: a simple closed curve on a closed orientable surface separates iff it is null-homologous (held in the argument by citation, not in the library).
- Boden–Karimi, arXiv:2111.07409: a link in `Σ × I` is null-homologous iff it has a Seifert surface (cited in the 2026-12-07 audit).
- Equivariant Poincaré duality for the orientation-preserving `S₅` action: used by #13467 as a citation; standard.
No source was found that treats orientation reversal under a symmetry as a separate case here.

## 3. Result (Lean, `ColourSingletSignTwisted.lean`, no `sorry`)
`signTwisted_colour_exists`: over any non-trivial ring with 30 a unit there is `x ≠ 0` in `H¹(Σ₄; R)` with `σ x = sgn(σ) x` for `σ = (2 3), (3 4)`. With the trivial character the only class is 0 (#13467). So "colour singlet" has to mean invariance with the trivial character: an oriented component sent to itself with reversed orientation by an odd colour permutation is not covered.

## 4. Consequence
The null-homology premise rests on two conditional items: (1) the slot assignment, (2) each lepton component is mapped to itself, orientation preserved, by the colour `S₃`. Item 2 is not stated in #13467. Status stays **Conditional**; nothing is wired; `SeparatingEssentialGenerationBridge` stays open.
