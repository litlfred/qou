# Generations, chirality, mixing and mass gaps: gap map (S2, 2026-12-04)

Stability epic `qou-5vkl`, SM/eightfold epic `qou-8lxd`, worker package `qou-gen3`.
Fronts `8f-gen`, `8f-mass`. Thread "Derive generations, chirality and mixing".
Beans re-measured from `cat/cat-harness/beans` on 2026-12-04 ~15:30Z.

Status words: **proved** (Lean, sorry-free, standard axioms), **conditional** (proved from a named
Lean hypothesis class with no instance), **open**, **false** (refuted in Lean or by exact
computation). Tier: **standard** means true of any such structure and is not evidence for the
framework; **framework** means it uses a QOU identification.

## Literature first

- A simple closed curve on a closed orientable surface separates iff it is null-homologous; a separating curve is null-homotopic iff one side is a disk (Epstein 1966; Farb–Margalit, *A Primer on Mapping Class Groups*, §1.3).

- Element orders of `S₅` are the lcm of the parts of partitions of 5: `{1,…,6}` (standard).
- Milnor fibre of `z^a + w^b` has monodromy of order `lcm(a,b)` (Milnor 1968, *Singular points
  of complex hypersurfaces*; Brieskorn–Pham). The fibre of `z² + w^{2k}` is the fibre surface of
  the torus link `T(2,2k)`.
- Seifert's algorithm on a positive braid gives a minimal-genus surface (Stallings 1978;
  Cromwell 1989). For the 2-strand closure of `σ^{2k}`: `g = k − 1`.
- Jones polynomial of the Hopf link: the braid-class mass of `def:mass-identity` is a
  framing-corrected Jones–Ocneanu trace, so it is a link invariant (Alexander–Markov). Any two
  braids closing to the same oriented link have the same mass.

## Gap map

| # | item | bean | status | tier | where |
|---|---|---|---|---|---|
| G1 | On the ruled even ladder `T(2,2k)` (e, μ, τ = Hopf, `T(2,4)`, `T(2,6)`), the cyclic test and the monodromy test of `prop:s5-equivariant-torus-knots` coincide (`lcm(2,2k) = 2k`) and pass **exactly** for `k = 1, 2, 3` | `qou-xtcl` | **proved** | standard (group theory) | `QOU/StandardModel/EvenLeptonLadderS5Equivariance.lean` (`even_ladder_S5_test_iff`) |
| G2 | Genus bound `g ≤ 4` on the even ladder admits `k ≤ 5` (five links); equivariance is strictly stronger (`k = 4, 5` pass genus, fail the test) | `qou-xtcl` | **proved** (arithmetic on Seifert data) | standard | same file (`genus_bound_admits`, `equivariance_strictly_stronger`) |
| G3 | Three generations | `qou-x4qm`, `qou-7opd` | **conditional** on `EquivariantGenerationBridge` (no instance): "a generation is carried by `T(2,2k)` iff the `S₅` test passes" | framework | same file (`generation_count_three_of_bridge`) |
| G4 | Bridge reduced: on the even ladder the separating-essential premise (each boundary curve of the Seifert surface is an essential separating curve on `Σ₄`) gives exactly `k = 1,2,3`, the same set as the `S₅` test; on the odd ladder the two disagreed. `SeparatingEssentialGenerationBridge` implies `EquivariantGenerationBridge`. Without separation (connected complement) the count is four. Smallest remaining premise: the embedding keeps each link component null-homologous on `Σ₄`, as in `S³` (separating ⇔ null-homologous) | `qou-x4qm` (i) | **conditional** on that one premise; why it holds is **open** | standard counting, framework premise | `QOU/BringsSurface/EvenLadderEssentialCurves.lean` |
| G4b | Literal equivariant embedding (Milnor fibre of `T(2,2k)` embeds in `Σ₄` and its periodic monodromy extends to an element of `S₅`) is **impossible for k = 2, 3**: order-3 elements act freely on `Σ₄` but `h²` fixes `(±1,0)` on `F_3`; a 4-cycle has `Fix(g²) = Fix(g)` but `h²` fixes points `h` does not. So the S₅ order test is necessary, not sufficient, and cannot ground the bridge; the count rests on the null-homologous premise (G4) | `qou-x4qm` | **false** (literal reading), fibre part proved, `Σ₄` fixed-point data cited + exact probe | standard | `QOU/BringsSurface/EvenLadderMonodromyFixedPoints.lean`, `computations/probes/s2_even_ladder_fixed_points.py` |
| G4c | (2026-12-11) Null-homology premise reduced to colour: `H¹(Σ₄) ≅ 2·(W⊗sgn)` has no nonzero class fixed by an `S₃` permuting three of Bring's coordinates (also none fixed by a 5-cycle or by `⟨(01),(23)⟩`; so `H¹^{S₅}=0`). A colour-singlet component (invariant under the colour `S₃` of the Georgi–Glashow slot assignment `5̄ = 3̄ ⊕ 2`) is therefore null-homologous. The weak swap and the lepton's own order-2/4/6 rotation each fix a 2-dim subspace, so only colour forces it. Remaining premises: which three coordinates are colour (the slot assignment, already a conditional definition in `StrandSlotSeparatesGen1`), and that a colour singlet transforms by the trivial, not the sign, character of `S₃` (sign-twisted fixed classes exist, #13720) | `qou-x4qm` | **conditional** on the slot assignment; group theory **proved** | standard + framework | `QOU/BringsSurface/ColourSingletNullHomology.lean`, `computations/probes/s2_bring_h1_fixed_subspaces.py` |
| G5 | `T(2,8)` Higgs candidate fails the same test (`S₅` has no element of order 8) | `qou-pgzo` | **proved** (the group fact); relevance depends on whether the test applies to all carriers | standard | `no_order_eight` |
| G6 | Hopf meson `σ₁²` and electron `σ₁σ₂σ₁` have equal mass `[4]/q³`; mirror meson `σ₁⁻²` has `q⁶·m(e)` | (S4 flag, `qou-kl39`) | **proved** | standard (link invariant) | `QOU/Observations/MesonElectronMassCoincidence.lean` |
| G7 | Mass reads only the link class, so it cannot separate a meson and a lepton with the same closure, nor e and μ under the least-trace words | `def:mass-identity` | **open**; any fix (read strand count, jet level or a normal form) is a core-definition change and needs Carl's own tap | framework | `MassReadingForced.lean`, G6 |
| G8 | Generation = jet level (`#9945`): level weight `U(ℏ^k m) = U(m) − k/(q−1)`; sign of the level exponent | `qou-x4qm` | **conditional** (bounded-below is a hypothesis, `Transcendental/LevelWeightSign`) | framework | `LevelWeightEnergy.lean` |
| G9 | Chirality u_L vs u_R: the strand slot plus a dual flag separates the 8 gen-1 states (`#9674`); the global L/R bit equals a choice of basepoint `S₅`-orbit (#11197 addendum 3); the bit's value is not fixed | `qou-wqto`, `qou-h0zz` | **conditional** on the Georgi–Glashow slot assignment; bit value **open** | framework | `StrandSlotSeparatesGen1.lean` |
| G10 | CKM / PMNS: no categorical flavour basis or mixing-matrix object. `#9225` (Chau–Keung unitarity, Jarlskog closed form) is generic algebra | `qou-pj82`, `qou-y0mq`, `qou-gen3` | **open**; the algebra is standard | standard | `BringGenerationSplitAndCKMTexture.lean` |
| G11 | `m_τ` word identified (`T(2,6)` class, Carl's tap 2026-12-04); ring mass derived, ratio to data not derived | `qou-pvu4`, `qou-se9w` | identification **landed**; mass ratio **open** | framework | `LeptonLinkLadderReadings.lean` |
| G12 | Quark masses `μ_u`, `μ_d` open inputs; `m_s`, `m_c`, `m_b`, `m_t` no carrier-to-mass map | `qou-ha6c`, `qou-qneo`, `qou-b1k4`, `qou-37y0` | **open** | — | — |
| G13 | Neutrino masses: unknot / empty-word carrier, no splitting mechanism. S4: the empty word is its own antiparticle, so L must live on the strand slot (card with Carl) | `qou-qydm` | **open**; waits on S4's card | framework | — |

## What moved today

- `qou-xtcl` is re-posed. Its question "what excludes `T(2,9)`" belonged to the retired odd
  ladder. On the ruled even ladder the two corpus equivariance tests agree and give exactly
  three (G1), the genus bound gives five (G2), and the branch-point pair count of
  `ex:archimedean-yekutieli` gives three. So under the ruled words the knot-side count and the
  branch-point count now agree at three, which they did not on the odd ladder. The bridge G4 is
  still asserted, not derived, and the 2026-10-10 owner decision ("adopt no criterion") stands:
  nothing here adopts a criterion. The bean stays open on G4.
- The bridge is reduced to one topological premise (G4): each lepton component stays null-homologous on the aether. Two independent premises now give the same three links.
- S4's flag on the mass identity is confirmed in Lean (G6). It does not change any definition.

## Bean recommendations (not enacted without evidence of landed work)

- `qou-pvu4`: the "no knot identification" half is done by Carl's tap (2026-12-04,
  `owner-rulings.md`). Retitle to the mass-ratio half; do not close.
- `qou-lsp9`: its premise (odd `T(2,n)` ladder, Morgan–Voyce net as mass) is superseded by the
  even ladder and `def:mass-identity` ring masses (`#9879`, `#9940`). Recommend scrap as
  superseded on the owner's card; not closed here.
- `qou-7opd`: duplicate of `qou-x4qm` (both "three generations"); recommend linking it as
  blocked-by `qou-x4qm`.

No measured value enters any statement above.
