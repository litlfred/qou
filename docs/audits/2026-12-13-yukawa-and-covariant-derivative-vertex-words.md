# Candidate vertex words for the Yukawa vertex f f H and the covariant derivative D (2026-12-13)

Beans `qou-zefj` (Yukawa vertex word) and `qou-huev` (covariant-derivative words), epic `qou-4iop`.
Scope (a): exact construction and Readings. Nothing wired, no Derived claim, no measured value anywhere.
Preregistration (committed before the run): `computations/probes/yukawa_covariant_vertex/PREREGISTRATION.md`.
Probe: `vertex_probe.py`, output `vertex_results.json`, `vertex_probe.out.txt`.
Lean: `QOU/StandardModel/YukawaCovariantVertexWords.lean` (4 theorems, sorry-free, lean-direct exit 0,
`#print axioms`: `propext`, `Quot.sound` only).

Follows PR #14068 (dim-6 h-order), which left four Warsaw classes unrealised: ψ²H³, ψ²XH (need a Yukawa
word) and H⁴D², ψ²H²D (need a covariant-derivative word); and PR #14062 (forces catalogue), where f f H had
only a texture and the Higgs knot T(2,8), no vertex.

## Answer first

1. **Covariant derivative = the tower (Jucys–Murphy) element.** When a new strand passes once round the
   strands already present (the step H₂ ⊂ H₃ of the tower), its word is J₂ = σ₁σ₀²σ₁. Exactly, to all
   orders and in any ring with the quadratic relation,
   **J₂ = 1 + h(σ₁ + σ₁σ₀σ₁)** (Lean `jucysMurphy_two`; also J₃ on H₄ checked in the probe).
   So D := J₂ − 1 is **exactly h times** the q-Jucys–Murphy element, and its h → 0 shadow is the classical
   Jucys–Murphy element (0 2) + (1 2), the transposition sum that is the KZ / Drinfeld–Kohno infinitesimal
   connection. This is a concrete form of the owner's idea *"braid as a graph; tower associated to it when
   it goes through a particle interaction"*: the vertex is the tower map's commutant generator.
   A derivative costs one power of h.
2. **Yukawa = chirality flip through the Higgs word, and it vanishes classically.** With the corpus left and
   right lines of a crossing (P_L, P_R of `Confinement/RightHandedSingletChannel.lean`), the candidate
   Y3 = Π_L(σ₀) · σ₁⁸ · Π_R(σ₀) (left line in, the T(2,8) Higgs word, right line out) satisfies
   **Y3 = h · Π_L(σ₀) σ₁(σ₁⁶ + σ₁⁴ + σ₁² + 1) Π_R(σ₀)** (Lean `yukawaSandwich_eq_smul`), with nonzero
   leading symbol (probe). Its classical image is **zero**: unlike every vertex word of #14068 (plain
   order 0, departure order 1), the whole Yukawa element is O(h).
3. **This is not Higgs-specific (honest limit).** Any even power σ₁^{2k} gives the same h-divisibility
   (it is a pure braid, classically 1, and Π_LΠ_R = 0); W = σ⁴ and Z = σ⁶ behave identically; an odd power
   (σ₁⁷) gives a nonzero classical image (plain order 0). What singles out "Higgs" here is only the corpus
   assignment T(2,8); the h-suppression comes from the closure word being a pure braid.
4. **The four missing classes are now realised (as Readings)** with connected h-order = number of vertices
   and **no zero divisor** in any product (table below). With Y3 the whole product, not only its connected
   part, is O(h).

## Candidates (exact, `vertex_results.json`)

ord = (q−1)-valuation (= h-valuation) of x − cl(x), cl = classical image on the positive section.

| candidate | ord | classical image | note |
|---|---|---|---|
| Y1 = Π_L(σ₀)Π_R(σ₁) | 1 | (1+s₀)(1−s₁) ≠ 0 | flip between two different crossings; classically nonzero |
| Y2 = σ₀⁸·J₂ | 1 | 1 | Higgs pair encircled by the fermion strand |
| **Y3 = Π_L(σ₀)σ₁⁸Π_R(σ₀)** | 1 | **0** | exactly h × nonzero element |
| **D1 = J₂ − 1** | 1 | 0 | = h(σ₁ + σ₁σ₀σ₁); shadow (0 2)+(1 2) |
| D2 = σ₀² − 1 | 1 | 0 | = hσ₀, one pure-braid generator |
| D3a = ad_V(e), e electron | 1 | s₁ − s₀ | inner derivation by the chiral letter V = σ₀σ₁⁻¹ |
| D3b = ad_V(V) | ∞ (zero) | 0 | control |

## Dimension-6 classes (Readings from tree/loop topology; vertex count is built in)

**Status after the owner ruling of 2026-12-13 ("Y3 sandwich + JM element"): all four rows are Conditional,
never Derived.** They are conditional on the class `YukawaCovariantReading` in
`QOU/StandardModel/YukawaCovariantVertexWords.lean` (sorry-free; axioms `propext`, `Quot.sound`), which
carries the Reading (Yukawa = Π_L(s₀)·s₁⁸·Π_R(s₀), D = J₂ − 1) as fields. From it Lean derives that each
connected part is divisible by h³ (`psi2H3_dvd`, `psi2XH_dvd`, `H4D2_dvd`, `psi2H2D_dvd`). That the order is
exactly 3 (no zero divisor) is the probe's exact result, not yet in Lean.

| class | Reading | factor orders | connected order | zero divisor? |
|---|---|---|---|---|
| ψ²H³ | Y · σ₁⁸ · σ₀⁸ (Y = Y1, Y2, Y3) | 1,1,1 | 3 | no |
| ψ²XH | Y · V · V (Y = Y1, Y2, Y3) | 1,1,1 | 3 | no |
| H⁴D² | J₂ · J₂ · σ₀⁸ (also with σ₀²) | 1,1,1 | 3 | no |
| ψ²H²D | J₂ · σ₀⁸ · V (also with σ₀²) | 1,1,1 | 3 | no |

With Y3, the plain (whole-element) order of ψ²H³ and ψ²XH is 1, not 0.

Caution on the tree/loop count: #14068 counted tree classes as 2-vertex products. My ψ²H³ Reading uses three
factors (one Yukawa, two Higgs insertions) because the corpus has no Higgs self-vertex word; with a
2-vertex Reading the connected order would be 2. The vertex count is a Reading, not a prediction.

## Literature (first; recalled, not fetched: arxiv.org is blocked here and none is in `library/`)

* A.-A. Jucys, Rep. Math. Phys. 5 (1974) 107; G. E. Murphy, J. Algebra 69 (1981) 287 (JM elements);
  A. Okounkov, A. Vershik, Selecta Math. 2 (1996) 581 (JM elements generate the commutant of S_{n−1} in S_n,
  the tower picture); A. Ram, Proc. LMS 75 (1997) 99 (q-analogue L_k in H_n).
* V. G. Drinfeld, Leningrad Math. J. 1 (1990) 1419; T. Kohno, Ann. Inst. Fourier 37 (1987) 139
  (KZ monodromy = Hecke/braid representation; infinitesimal generator the transposition Casimir).
* C. F. Dunkl, Trans. AMS 311 (1989) 167 (Dunkl operators: a covariant derivative whose connection is
  built from reflections).
* A. Connes, J. Lott, Nucl. Phys. B Proc. Suppl. 18 (1990) 29; A. Chamseddine, A. Connes, M. Marcolli,
  Adv. Theor. Math. Phys. 11 (2007) 991 (Higgs as the inner fluctuation of the finite Dirac operator; Yukawa
  = the finite Dirac operator between the L and R sheets). This is the model for Y as a chirality flip.
* M. Dubois-Violette, R. Kerner, J. Madore, J. Math. Phys. 31 (1990) 316 (derivation-based calculus;
  Higgs from inner derivations).
* Corpus: `Confinement/RightHandedSingletChannel.lean`, `YukawaVacuumPairing.lean`, `YukawaStrandOrder.lean`
  (bean `qou-99qc`): the right line s = q·ud − du of the matter ⊗ Higgs crossing; the weak insertion kills it.

Bibliographic details are from memory and must be checked before any citation enters content.

## New choices (for the N table)

These are Readings I chose, each a candidate N-table row, not a derivation:
* N-Y1: the Yukawa vertex is the chirality sandwich Π_L(σᵢ)·(Higgs word)·Π_R(σᵢ) on one crossing (vs Y1, Y2).
* N-Y2: the Higgs word inside it is T(2,8) = σ⁸ (only its parity matters for the h-order).
* N-D1: the covariant derivative is the tower JM element J_k − 1 (vs D2 single generator, D3 inner derivation).
* The vertex counts in the class Readings.

## Open items

* Decided 2026-12-13 by owner card: Y3 and the JM element (row in `docs/coordination/owner-rulings.md`).
  Open: a derivation of the identification, so the four rows can move from Conditional to Derived.
* Flavour (three families) and the Yukawa strengths are untouched; `YukawaTypeStrength.lean` already shows
  type-blind constructions give no quark/lepton split.
* ρ = 1 (bean `qou-huev`) is not addressed: D1 gives a derivative word, not the custodial relation.
* Conditional class written: `YukawaCovariantReading` (see the status note above the dim-6 table).
* The non-vanishing of the leading symbols (no zero divisor) is computed, not yet in Lean.

## Cross-check from the vertex-graph thread (PR #14078, its audit §5c, §5d, §7)

* That thread confirms J₂ = 1 + h(σ₁ + σ₁σ₀σ₁) independently.
* Its tower map is a different placement; J₂ (a new strand wound round the old ones) is a third one.
* Under the Markov expectation, E₂(J₂) = (1 + 2hz)·1 + h²z·σ₀: it stays mixed, as their overlap case does.
* Their reading: what blocks the individual SM rows is the decoration labels (N30, N34–N37), not the words.

## Routes from Conditional to Derived (owner, 2026-12-13: "pursue threads to close conditional->derived")

Preregistered in the PREREGISTRATION addendum before the run; exact, `derivation_probe.py` at q = 2 over Q.
All predictions passed.

**D (covariant derivative): reduced to one cited premise plus one cited theorem.**
* Premise (gauge covariance): a derivative on the new strand commutes with the old algebra H_{k−1}.
* `jucysMurphy_two_comm` (Lean, braid relation only): J₂ commutes with s₀.
* Cited theorem (Jucys 1974, Murphy 1981, Okounkov–Vershik 1996; q-version Isaev–Ogievetsky; also the
  Jucys–Murphy chapter of `library/hecke-alg`): the centraliser of H₂ in H₃ is spanned by 1, s₀, J₂, s₀J₂.
  Checked exactly: centraliser dimension 4, equal to that span.
* `centraliser_classical_zero_form` (Lean): a centraliser element that vanishes classically is
  (c + d s₀)(J₂ − 1).
* So covariance plus classical vanishing forces D = (central coefficient)·(J₂ − 1). The leftover coefficient
  c + d s₀ lies in the centre of the old algebra: it is the coupling, not a choice of word.
* Still open for Derived: (i) the centraliser theorem is cited, not in Lean; (ii) the covariance premise is
  a premise, so this is a Reading backed by a cited premise; (iii) only H₂ ⊂ H₃ is checked, not general k.

**Yukawa: the sandwich is the grading-odd part (Chamseddine–Connes 2007, arXiv:0706.3688 §3, held at
`library/arxiv-0706.3688v1`).** In NCG the finite Dirac operator is odd for the chirality grading, so its
Yukawa block maps L to R and back.
* With e_L = Π_L/[2] and e_R = Π_R/[2], exact: e_L + e_R = 1, e_L² = e_L, e_L e_R = 0.
* Y3 = [2]²·e_L X e_R for the Higgs word X = σ₁⁸.
* The mirror block e_R X e_L is also nonzero.
* So the grading-odd principle forces the pair (Y3, its mirror), the analogue of (Y, Y†) in the
  Connes–Chamseddine D_F. That removes the choice "sandwich versus Y1/Y2" in favour of a cited premise.
* Still choices: which crossing carries the grading (s₀), and the Higgs word.
* Not done: the Lean statement of the Peirce identity, and the mirror block in the dim-6 rows.

Net: both words move from "chosen" to "forced by a cited premise". The four dim-6 rows stay Conditional.
Derived would need the premises themselves to come from the corpus: covariance from the brane gauge action,
and the grading from the electron/photon chirality letter.

## Both premises from the tower (owner, 2026-12-13: "work all tractable")

All in `YukawaCovariantVertexWords.lean`, section `TowerPremises`. lean-direct exit 0, sorry-free. Axioms are
the standard Mathlib ones (`propext`, `Classical.choice`, `Quot.sound`).

* **Covariance is a consequence, not a premise.**
  * `fullTwist_three`: Δ₃² = Δ₂²·J₂.
  * `fullTwist_comm_a`: Δ₃² commutes with s₀; this uses only the braid relation.
  * So J₂ is the ratio of the full twists of two consecutive tower levels. Its commuting with the old strand
    follows from the centrality of the full twist.
* **Okounkov–Vershik count in Lean.** `centraliser_H2_in_H3`: given that the six reduced words form a basis
  and h a unit of the scalar ring, every element commuting with s₀ is α + β s₀ + γ J₂ + δ s₀J₂. With
  `centraliser_classical_zero_form`, the classically vanishing ones are (c + d s₀)(J₂ − 1). The "six words
  are a basis" input is a hypothesis; it is standard for H₃ and is not built here.
* **The chirality split is forced by one crossing.**
  * `lineL_eigen` and `lineR_eigen`: Π_L and Π_R are the q and −q⁻¹ eigenprojectors of the crossing.
  * `lineIdempotent_classify`: over a domain of scalars, with 1 and s independent, 2 ≠ 0 and [2] = q + q⁻¹
    a unit, the only idempotents a + b s with b ≠ 0 are Π_L/[2] and Π_R/[2].
  * So the grading needs no NCG input. Only the label "left" for the q-eigenspace is a convention, and so is
    the choice of which crossing.
* **What still keeps the rows Conditional.**
  * The identification "this element is the Yukawa vertex / covariant derivative" is an ansatz, by the owner
    framing of 2026-11-18, and is never a theorem. What is now derived is uniqueness inside that ansatz:
    D = (old-level central coefficient)·(J₂ − 1), and Yukawa = the grading-odd part of the Higgs word.
  * The Higgs word T(2,8) and the vertex counts remain choices.
  * General k, now in Lean (section `AllStrands`):
    * `towerJM_comm_old`: the tower element of every level commutes with all old generators, using braid
      and far commutation only.
    * `towerJM_eq_one_add_smul`: it departs from 1 at order h.
  * Still open: the centraliser count beyond H₂ ⊂ H₃, and the basis hypothesis.
