# Uncertainty of a transcription, level by level (2026-12-28)

**Scope:** findings only. No paper text, definition or number changes, and no measured value is used.
**Lean:** `QOU.LiftingDescent.RecursiveUncertainty`, in `QOU/LiftingDescent/RecursiveTranscriptionUncertainty.lean`.
**Scripts:** `computations/probes/recursive_transcription_uncertainty/` (exact arithmetic, no floats).
**Bean:** `qou-rtu7`.  **Issue:** #21200.

## Literature

- Yekutieli, *Nonabelian multiplicative integration on surfaces*, arXiv:1007.1250v4, Theorems 0.4.2 and 0.5: the kernel of the feedback is central, and the faces of a tetrahedron multiply to the integral of the 3-curvature. In `library/arxiv-1007.1250v4`.
- The recursion Eₙ₊₁ = Lₙ Eₙ + δₙ and its closed form are the standard discrete Grönwall estimate for one-step methods. No new claim is made for it.
- In this repository: `prop:crossed-module-inertia-central`, `thm:shaped-tetrahedra-qsc-and-nonabelian-stokes`, `thm:ontological-transcription-counting-ring`, `prop:braiding-dirac-twist-defect`. None of them gives an uncertainty that is defined level by level.

## 1. What the central piece is

Take a crossed module Φ : H → G (paper: `crossed-module-inertia-central`). G is what is observed. H is the full data.
Cut a cell h into pieces h₁, …, h_m whose observable parts compose exactly: Φ(h₁)⋯Φ(h_m) = Φ(h).

**Leftover:** Ω = h₁⋯h_m · h⁻¹.

Then Φ(Ω) = 1 and Ω is central (proved in Lean: `leftover_mem_ker`, `leftover_central`). So the discrepancy is invisible to
observation, and it commutes with everything. For the four faces of a tetrahedron this is Yekutieli's 3-dimensional Stokes
theorem (arXiv:1007.1250, Theorem 0.5): the faces with their tails multiply to the integral of a curvature with values in Ker Φ.
The paper already has this element as `threeCurvatureDefect`. If Φ is injective, the leftover is always trivial.

When cells are cut again, the leftovers multiply (`leftover_refine`).

## 2. The recursive definition

- E₀ = ε, the input error. It is a variable. The precision of m_e belongs in a comparison remark, never in the proof.
- Eₙ₊₁ = Lₙ Eₙ + δₙ, where δₙ bounds the size of the leftovers at level n and Lₙ how far transport stretches an error.

Proved in Lean:
- any error with eₙ₊₁ ≤ Lₙ eₙ + δₙ and e₀ ≤ ε stays below Eₙ (`error_le_bound`);
- Eₙ = (∏ Lᵢ) ε + Σₖ (∏_{j>k} Lⱼ) δₖ (`bound_eq`);
- if every Lₙ = 1, Eₙ never falls below ε: refining cannot beat the input (`input_le_bound`);
- brackets xₙ ± wₙ with wₙ = dₙ + wₙ₊₁ are nested (`bracket_nested`). The paper's counting-ring theorem takes such brackets as given.

**With the q-Planck constant.** On the filtration the paper's step unit is ħⁿ, with ħ = 1 − q⁻¹. If Lₙ = 1 and δₙ = D ħⁿ, then
Eₙ = ε + D q (1 − ħⁿ), so Eₙ ≤ ε + D q at every level (`bound_hbar`, `bound_hbar_le`; needs q > 0 and ħ ≥ 0).
That δₙ = D ħⁿ is a **choice**. The paper gives ħⁿ as a step unit; I found no proof that the leftover has that size.

## 3. Exact example

Triples (x, y, w) with product (x+x′, y+y′, w+w′+xy′). Only (x, y) is observed. Path with velocity X + tY on [0, 1], halved N times.
(`example.py`, all checks pass.)

| depth | observed (x, y) | hidden w | still missing |
|---|---|---|---|
| 0 | (1, 1/2) | 1/4 | 1/12 |
| 1 | (1, 1/2) | 5/16 | 1/48 |
| 2 | (1, 1/2) | 21/64 | 1/192 |
| N | (1, 1/2) | 1/3 − 1/(12·4ᴺ) | 1/(12·4ᴺ) |

The observed part is exact at every depth. A piece of length ℓ leaves exactly ℓ³/16, all of it central.

## 4. The photon formula: τ⟨cap ⊗ cup, photon ⊗ particle⟩

**It works as written if each cap and cup joins a photon strand to a particle strand.** Then the diagram is the trace of the product,
τ⟨γ(φ), P⟩ = tr(γ(φ) P), with γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹. This is the paper's categorical action tr(Φ) with Φ = γ(φ)P.
If the caps close the photon on itself, the result is a product of two numbers and nothing is observed; that reading needs an extra connecting word.

Exact checks on three strands (`photon_pairing.py`, `flow_test.py`):

- **What the photon fixes.** On the two-channel block (2,1), the middle edge of the pentagon, the four terms span every 2×2 matrix; their determinant is
  (q²−q+1)(q²+q+1)/q², nonzero for real q. So φ sets the middle edge freely, up to scale.
- **What is free.** The position of the photon, a braid u, acting as uγu⁻¹. This is the choice left to the q-ILP. One position reads 4 of the 5 visible directions; all positions together read 5.
- **What no photon can read.** The sixth direction, the antisymmetriser of three strands. It is central and its trace against everything is 0.
  `reading_unchanged` proves that adding it to the particle changes no reading.
- So the free part is **not** all leftover. The position is a choice; only the sixth direction is of the leftover's kind (invisible and central).
  I have not shown that it equals δₙ at each level. **From four strands on the invisible part is no longer central**, so the match holds at three strands only.

## 5. The flow from the Dirac operator and the Lagrangian

- The paper's Dirac operator is 𝒟 = q⁻¹N + (1−q⁻¹)P. Its Reeb term P has weight 1 − q⁻¹ = ħ. Its Lagrangian is 𝒟² + ψ*⊗𝒟ψ.
- Its q-Reeb flow is defined separately, from the Reeb derivation. In the blocks I read, it is **not** derived from 𝒟. Deriving it would be new work.
- The classical statement (the wave group of a twisted Dirac operator follows the geodesic flow, the Reeb flow of the unit cotangent bundle, with parallel transport from the twist) is standard, but I did not find it proved in the paper.
- For a braid the paper has a discrete Dirac operator, the braiding one, whose square is the full monodromy (`prop:braiding-dirac-twist-defect`).
  On three strands a full turn F = (σ₀σ₁)³ is central and acts by q⁶, 1, q⁻⁶ on the three blocks.
- In the test: turning photon and particle together changes no reading. A half turn of the photon alone exchanges φ₀ and φ₁ and turns the vertex σ₀σ₁⁻¹ into σ₁σ₀⁻¹. F on the particle alone does change the reading.
- **So curvature is not the leftover.** The curvature of the braiding is central, but it is visible. Only its part in the unseen block could enter δₙ.

## 6. The q-ILP at a Wick step

- Two costs a < b with uncertainties u, v keep their order if u + v < b − a. A flip needs u + v ≥ b − a (`order_safe`, `flip_needs_overlap`). Then a flip is possible, not forced (`flip_possible`).
- Crossings and active pairs are whole numbers, so if the leftover touches only the action, only ties in both can flip. This agrees with `tie_of_order_change` in PR 21166.
- Example: isospin triplet against colour octet, tied at eight crossings. The octet's value minus the triplet's is χ²−χ−1: it is 1 at q = 1, 0.988 at 11/10, 0.286 at 13/10, −0.011 at 4/3. Close to the crossing point a tiny uncertainty is enough.
- I found no support for "leftover = gap between the q-ILP and its relaxation". Minimising x ≥ 0 with 2x ≥ 1 has gap 1/2 and no leftover at all.

## 7. The three couplings

The leftover is central, so it cannot act through the non-abelian directions of SU(2) or SU(3). That is compatible with "hypercharge only", but does not prove it: a central element can also lie in the centre of SU(2) or SU(3).
**No number per level comes out**, so there is nothing to compare.

## 8. Readings of the tiling

| Reading | Central piece | Size |
|---|---|---|
| Stokes leftover (used here) | invisible central element | varies by level |
| Halve the edges of a tetrahedron | an octahedron | 1/2 of the volume |
| Cut four corners off a cube | a regular tetrahedron | 1/3 of the volume |
| Angles do not close | a gap; the paper's shaped model turns it into a central element | the missing angle |
| Star refinement of a network | none; exact | 0 |

## 9. Status

Lean: no `sorry`, standard axioms only. Expectations were written down before each run (`PREREGISTERED.md`, beside the scripts); all held, except that I had not foreseen the change of vertex under a half turn.
Open: the size of δₙ, the value of Lₙ, a crossed module for the paper's own transcription at every level, and the flow from the Dirac operator.
