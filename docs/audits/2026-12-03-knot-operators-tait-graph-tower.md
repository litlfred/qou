# Knot operators on the graph tower: what can be seen, proved, and only read

Date: 2026-12-03. Owner question (verbatim): *"look at the knot convolution operators... how do
they show up the graph k-tower of a particle interaction? can we actually see the graph? like
take the intersection q-sphere of an interaction, we do the unfolding, the unfolding happens on a
subgraph that traces out a knot that corresponds to knot operators? ... so we see like a knot
interaction taking place/unfolding on torus"*.

This note is mathematics only. It makes no physical claim, and no measured value enters it.

![Tait graphs along the tower](figures/2026-12-03-tait-tower/tait_tower.png)

## 1. The pieces already in the corpus

| Piece | Where | Status |
|---|---|---|
| Knot-indexed convolution grid `H_q^{(n,K)}`. A knot operator is a braid word in `B_n`, acting in `H_n(q)`. The convolution `*_q` lands in `⊕ H_q^{(n_1+n_2, K')}`. | `mass-theory/knot-indexed-convolution-grid` (+ tables) | stated, grid |
| The two Markov moves are the two directions of the tower. Conjugation is horizontal; stabilisation `β ↦ βσ_n^{±1}` is vertical (`H_n ↪ H_{n+1}`). | `braids-and-knots/markov-moves-brane-tower` | remark |
| Unfolding morphism `↑ : P → P^↑` via the Hecke inclusion; `tr_M` is preserved once `k_max ≤ n_0`. | `nuclear-interactions/level-sufficiency` | proposition |
| Glued q-spheres. In Model B, crossings sit only on the edges strictly inside the shared patch. One hinge with twist weight `w` closes to `T(2,w)`, whose Tait graph is the `w`-cycle with determinant `w`. Two twist regions `[2,2]` give the figure-eight, whose Tait graph is a triangle with one doubled edge, determinant 5. | Lean `QOU/BringsSurface/GluedKnotModels.lean`, `GluedSphereKnotsTransfer.lean` (bean `qou-g2ph`) | sorry-free |
| Kirchhoff determinants. Gluing at a vertex makes the determinants multiply (this is connected sum on Tait graphs). `C_n` has `n` spanning trees. | Lean `QOU/MassTheory/MTower/ConductanceComplexity.lean` | sorry-free |
| A braid diagram's checkerboard network. Star–triangle is the braid relation; Kron reduction keeps the terminal response. | `quantum-networks-and-entanglement/electrical-collision-rewrite-bridge` | proposition |

So the owner's "intersection q-sphere" already exists as the glued-sphere construction. Its
"subgraph that traces out a knot" is the set of interior patch edges in Model B, and in the
one-hinge case the knot is a torus link.

## 2. New in this note: the Tait graph along the Hecke tower

**Construction.** Draw the closure of `β ∈ B_n` in the annulus around the braid axis. Slot `j`
lies between strands `j` and `j+1`; slot 0 is the centre and slot `n` is the outside. Shade the
odd slots.

- A shaded slot with `m` crossings contributes an `m`-cycle that winds once around the axis.
- A crossing in an unshaded slot is a rung joining the two neighbouring shaded slots.
- The Goeritz sign of an edge is (letter exponent) × (+1 for a shaded slot, −1 for an unshaded slot).

**Lemma (tower).** Stabilisation `β ↦ βσ_n^{±1}` (from `B_n` to `B_{n+1}`) adds exactly one edge
to the Tait graph:

- a **loop**, if the old outside slot `n` is shaded (`n` odd);
- a **pendant edge** to the new outside region, if it is not (`n` even).

Every other vertex and edge is unchanged.

*Proof.* The new letter is the only crossing in slot `n`.

- If slot `n` is shaded, it has one region, and the crossing joins that region to itself. The rungs from slot `n−1` still end on that region.
- If slot `n` is unshaded, the crossing is a rung from the old slot `n−1` region to the new outside slot `n+1`. That slot has no other crossings, so it is a new vertex of degree 1. ∎

**Consequences.**

- The **core** stays the same at every level of the tower. The core is what remains after repeatedly deleting loops and leaf edges.
- So does the Kirchhoff complexity:
  - a loop does not enter the Laplacian;
  - a pendant edge is a wedge with `K_2`, which has one spanning tree (`det_wedge`).
- In the Kauffman bracket / signed Tutte polynomial, the loop or pendant edge contributes only a
  monomial factor. That factor is the one the Markov normalisation `z` absorbs.

This is the graph form of `level-sufficiency`: unfolding adds a removable edge and never touches
the part of the graph that carries the knot.

**Probe (preregistered).** Script: `computations/knots/tait_graph_hecke_tower_probe.py`. Output:
`tait_graph_hecke_tower_probe.out.json`. Integer arithmetic only.

Cases: Hopf `σ₀²`, trefoil `σ₀³`, `T(2,5)`, `T(3,4) = (σ₀σ₁)⁴`, `T(3,5)`, figure-eight
`(σ₀σ₁⁻¹)²`, and the electron word `σ₀σ₁σ₀`. Each case was unfolded three times. All five
predictions hold:

| Prediction | Result |
|---|---|
| P1: one loop or pendant per step, with the parity as predicted | holds, 21 of 21 steps |
| P2: core unchanged | holds |
| P3: `|det reduced Goeritz| = |Δ(−1)|` (Δ from the reduced Burau representation, an independent route), at every level | holds; dets 2, 3, 5, 3, 1, 5, 2 |
| P4: core of `σ₀^w` is `C_w`; core of `(σ₀σ₁)^q` is the signed wheel `W_q` (rim +, spokes −) | holds |
| P5: core of the electron word is the digon, the Hopf-link graph | holds (`σ₀σ₁σ₀` is conjugate to `σ₀²σ₁`, one unfolding of `σ₀²`) |

The figure-eight core (a triangle with one doubled edge) agrees with `GluedKnotModels.figure_eight_det`.

One measured caveat on signs: for the non-alternating `T(3,4)`, the unsigned tree count of the
wheel `W_4` is 45, but `det = 3`. The determinant needs the **signed** graph. Counting spanning
trees is enough only for alternating diagrams.

## 3. Where the torus is

- Every closed braid lies in a solid torus around its braid axis. The cycles of the Tait graph
  wind once around that axis, so they are longitudes.
- The knot itself lies on a torus surface only if it is a torus knot or link. Those are exactly
  the corpus's generators: Hopf (electron closure), `T(2,3)`, `T(2,5)`, `T(3,4)`, `T(3,5)`
  (`brings-surface/torus-knot-generators-interpretation`).
- For `T(2,w)` the Tait cycle `C_w` sits over the core circle of the torus (panel (e)).
- For `T(3,q)` the graph is the wheel `W_q`: a `q`-cycle around the core, plus the outside region as hub.
- The hyperbolic knots `4₁` and `5₂` lie on no torus.

## 4. What is proved, what is a reading, what needs a class

**Proved or cited.**

- (i) The Tait graph of a knot operator's closure, and the tower lemma above. The proof is
  elementary; the probe checks it on seven words at four levels.
- (ii) Model B, one hinge, gives `T(2,w)` with graph `C_w` (Lean, sorry-free).
- (iii) The determinant equals the reduced Goeritz determinant (Gordon–Litherland, cited), and is
  multiplicative under vertex gluing (Lean).
- (iv) The Markov trace of `β` (Jones, under the corpus normalisation) is a signed Tutte
  polynomial of the Tait graph. Cited: Kauffman 1989, *A Tutte polynomial for signed graphs*;
  Thistlethwaite 1987. It is not derived in the corpus.

**Only a reading.**

- That a physical interaction *is* the gluing of two q-spheres along a patch. The Lean files keep
  physical readings out on purpose.
- That the "graph k-tower" of a particle is the tower of Tait graphs of its braid word under
  stabilisation.
- That the knot "unfolds on a torus" for anything other than torus knots and links.

**Would need a new conjecture class.** A sketch, not added to Lean here:

```lean
class PatchBraidReadout (Patch : Type*) (R : Type*) [CommRing R] where
  readout   : Patch → Σ n, BraidGroup n          -- braid word read off the patch subgraph
  closure_eq : ∀ P, medialLink P ≅ closure (readout P).2   -- Model B knot = closure of readout
  refine    : ∀ P, readout (refine P) = stabilise (readout P)   -- patch refinement = tower step
  glue      : ∀ P Q, readout (glue P Q) = conv (readout P) (readout Q)  -- gluing = *_q
```

Its content is two claims.

- **Tower claim.** Refining the shared patch is a Markov stabilisation.
- **Convolution claim.** Gluing two patches is the convolution `*_q` of the grid.

Neither is known.

- Refinement facts are in `GluedSphereKnotsTransfer` item C: Kron-exact steps at most ×4 the
  cell count. They concern cell counts, not braids.
- Model A (every edge is a crossing) already gives prime knots at one shared facet, so the
  readout is model-dependent.

## 5. Bearing on the open "unifying explanation"

The tower lemma explains one derived rule uniformly: **trace-class invariants are level-independent
because unfolding only adds removable edges to the Tait graph.** It does not explain dispersion: PR #11065 found the recursion order is the A-polynomial L-degree,
and nothing here relates the Tait graph to that degree. Chirality is visible only in the edge
signs (mirror image flips every sign); whether that connects to the chiral-holonomy result
(#10967) is not examined here.

## Preregistration (written before the probe ran)


Written 2026-12-03 before running the probe.

## Question
For a braid word beta in B_n (a knot operator in H_n(q)), the checkerboard (Tait) graph of its
closure. What happens to that graph along the tower H_n -> H_{n+1}, beta -> beta*sigma_n?

## Construction (fixed in advance)
Closed braid drawn in an annulus; slot j sits between strand j and j+1 (slot 0 = centre, slot n =
outside). Shade odd slots. A shaded slot with m crossings has m regions (cyclic); a crossing in a
shaded slot is an edge between consecutive regions; a crossing in an unshaded slot is an edge
joining the regions of slots j-1 and j+1 at that position. Goeritz sign of an edge =
(letter exponent) * (+1 shaded slot, -1 unshaded slot). Integer arithmetic only.

## Predictions
P1. Each stabilisation adds exactly one edge: a loop if the old outside slot n is shaded (n odd),
    a pendant edge if not (n even). Checked for three successive stabilisations.
P2. The core (graph after repeatedly deleting loops and leaf edges) is unchanged along the tower.
P3. |det reduced Goeritz| equals |Delta(-1)|, with Delta from the Burau representation, at every
    level. Expected: Hopf 2, trefoil 3, T(2,5) 5, T(3,4) 3, T(3,5) 1, figure-eight 5,
    electron sigma0 sigma1 sigma0 2.
P4. Core of T(2,w) = sigma0^w is the w-cycle; core of T(3,q) = (sigma0 sigma1)^q is the wheel W_q.
P5. Core of the electron word sigma0 sigma1 sigma0 is the digon (Hopf link graph).

Any failure is reported as found. A mismatch in P3 at level 0 means the sign convention is wrong;
that would be reported, not tuned away.
