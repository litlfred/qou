# One object W read as both colour and flavour (N30, N34, N35), 2026-12-05

Owner, 2026-12-05 09:54Z: *"explor ecolor W / N35... how reoslve?"*

## The defect

- `def:flavoured-quantum-observable-universe` (owner ruling 2026-11-27) adds **one** object `W` with `Λ³W ≅ 𝟙` and `Hom(𝟙, W ⊗ W) = 0`, and calls it the **flavour** fundamental. The eightfold chapter reads it as flavour: decuplet = `Sym³W`, with `Ω⁻ = sss` (#11307).
- `def:labelled-mass-trace` and named choice N30 read the same `W` as **colour**: a quark strand is `W ⊠ V`, and the baryon colour factor is read on `Λ³W ≅ 𝟙`.
- N35 (`5 = C ⊕ V`) needs a colour triplet `C`, and does not say whether `C` is `W`.
- The flavoured block already says so in one sentence: *"Whether the flavour triple and the colour triple coincide is a separate open problem."*

## Literature first

Greenberg 1964 (`greenberg1964`) and Han–Nambu 1965 (`han-nambu1965`): the Δ⁺⁺ = uuu and the Ω⁻ = sss are symmetric in flavour, spin and space, so Fermi statistics needs a separate antisymmetric label. That label is colour. Colour SU(3) is exact (a gauge symmetry). Flavour SU(3) (Gell-Mann 1962, `gellmann1962`) is approximate and broken by the quark masses.

## The categorical version of Greenberg's argument

Take a quark to be one strand and impose N36 (matter strands are antisymmetric) on three quarks. Then:

- **One object (`W` = colour = flavour).** The three-quark states are `Λ³W`, which is one-dimensional. That gives one baryon, not an octet and a decuplet.
- **Two objects (colour `C`, flavour `F`, quark = `F ⊗ C`).** By the skew Cauchy identity `Λ³(F ⊗ C) = Sym³F ⊗ Λ³C ⊕ S₂₁F ⊗ S₂₁C ⊕ Λ³F ⊗ Sym³C`. The dimensions are `84 = 10·1 + 8·8 + 1·10`. Here `Sym³F ⊗ Λ³C` is the flavour decuplet as a colour singlet.

So, given N36, the octet-and-decuplet results of the eightfold chapter and the colour-singlet reading of N30 cannot both use the same `W`. **This is a derivation, not a choice:** colour and flavour are different objects. What is still open is where each one comes from.

## Ways to resolve it

| | What it means | What it costs | What it risks | What it commits to |
|---|---|---|---|---|
| **A. Two axiom objects** | Add `W_c` (colour) beside `W_f` (flavour), each with the rank-3 datum | One more axiom object; N30 and the labelled mass rename `W` to `W_c` | The axiom count grows; nothing derives either object | Both SU(3)s are postulated as exact |
| **B. W is colour; flavour is derived** | Keep one axiom object and rename it colour. The flavour triple is u, d (the two weights of `V`) and s (the generation-2 down strand, as `kaon.md` already reads it) | The eightfold chapter is re-based on a derived 3-dim flavour span (`Sym³`, traceless `End` and GMO need only dim 3); the 11-27 ruling's "flavour" label changes | `Λ³F ≅ 𝟙` is no longer exact for flavour, which is correct physics: flavour SU(3) is broken | Colour is the only rank-3 axiom; flavour SU(3) becomes approximate |
| **C. W is flavour; colour is the strand channel** | Colour is the antisymmetric (1³) Hecke channel on three strands; no colour object | N30's baryon factor `(−q⁻¹)^{n₊}(−q)^{n₋}` is exactly the sign character of H₃(q), so it survives. The meson factor `q^{−16/3}` uses sl₃ twists and would need rework | Mesons lose their colour factor; one strand can carry no colour index | Colour is not an object |

**Default if unanswered:** nothing changes, and the double reading stays flagged in the register (N30, N35).

**Recommendation (judgement):** B. It keeps one rank-3 axiom, puts it where the Standard Model has an exact symmetry, and derives flavour as an approximate one, matching the literature above. A is the cheapest fallback.

## Ruling

Owner card 2026-12-05 09:56Z: **B**. Applied: N34 and N35 reworded, the flavoured definition and the eightfold table updated, ruling recorded. Still open (step two): restate the eightfold multiplet results (`Sym³W` decuplet, octet, GMO, PR #11307, `QOU/EightfoldWay/FlavourFundamentalMultiplets.lean`) on the derived flavour triple, and decide whether to rename the defined term and the Lean identifiers.

## Superseding ruling

Owner card tap 2026-12-05 17:56Z, option *"Keep shared (current text)"*: one $W$ serves both the colour and flavour roles; do not split. This supersedes option B above. N34 carries the text; the Greenberg argument is kept as the reason an exact flavour object stays Open.
