# Thirteen open conjectures on particles, molecules and information: verdicts (2027-01-02)

Scope: the open conjectures of the Standard Model annex (5), `molecular-construction` (4), `information-theory` (2)
and `knots-particles-confinement` (2). The owner approved the nine page changes by card tap on 2027-01-02 at
09:47:17Z ("Yes, all nine"), and the pages are changed as described.

## 1. Verdicts

| Block | What was found | Now |
|---|---|---|
| `shell-closure-nf-term-count` | Exact for all but finitely many crossing powers, for each fixed number of electrons (proved). Exact for Z ≤ 14 (computed) | Stays open; add the proved result |
| `shell-filling-pairing-gap` | With equivalent orbitals it is one inequality: the valence repulsion is positive (proved) | Stays open; add the reduction |
| `shell-filling-cost-separation` | With equivalent orbitals it says each inner repulsion is smaller than the distance to the valence level (proved) | Stays open; add the reduction |
| `four-term-pair-nucleon` | The page says χ₍₂,₁₎ has no product form. It has one, for both words (proved). The flavours are input and the independence of the photon coefficients holds by construction | Definition of the two words; the new values are `nucleon-word-two-dim-character` |
| `sm-colour-stabilizer-action` | Axiom S0 now supplies a separate colour strand of degree three, and for that strand the statement is proved at q = 1 | Proposition for the S0 strand; the tensor-product readings become a remark |
| `g-action-on-aether` | On the strand-pair slots constraint (G-2) is false, (G-3) contains a measured value, and the Lean class is satisfied trivially | Remark |
| `dispersion-suppression-scale` | A requirement for agreement with an observed bound, with no mechanism defined | Remark |
| `p-bandwidth-bound` | At fixed q the bandwidth is a constant, so the condition only says "polynomial time" | Remark |
| `h2s-angle-s3-braid-holonomy` | The formula is a fit to two measured angles, its parity premise fails in the convention in use, and the page already has a route with no fit | Recycle Bin; the accuracy row, which never used this formula, now names the premise it rests on |
| `physics-sm-completeness-against-qou` | Restated on 2027-01-01; it rests on faithfulness questions for Hecke and Burau representations, which are open | Stays open |
| `ckm-hodge-dual-coupling`, `ckm-three-plus-one-lines`, `common-scale-skew-cayley-ckm-texture` | Named premises that the owner chose to keep; other work is in progress on quark mixing | Not touched |

## 2. What is proved (Lean, standard axioms only)

**Term count, `QOU.Observations.QuotientAtomPowerCount`.** Fix the number k ≥ 1 of electrons and let the crossing be
(σ₀⁻¹)ⁿ with n free. Over ℤ[q, q⁻¹] the quotient atom has exactly (⌈k/2⌉ + 1)! terms, except for finitely many n
(`finite_exceptional_powers`). So the known upper bound is attained for every number of electrons. The conjecture is
the case n = k, and the theorem does not show that k is not exceptional.

The reason: [2] qⁿ (σ₀⁻¹)ⁿ = (1 − s) σ₀ + (q⁻¹ + q s) with s = (−q²)ⁿ. Up to a non-zero factor each coefficient is
therefore the value at s of one polynomial that does not depend on n. At s = 0 and q = 2 every letter is positive, so
all coefficients are positive (`core_pos`) and the polynomial is not zero. It has finitely many roots, and the powers
of −q² are all different.

**Shell filling, `QOU.Observations.ShellFillingEquivalentOrbitals`.** Let the first electron in an orbital of shell i
cost ε(i) and the second ε(i) + U(i), with U ≥ 0. Then, at every electron count,

* Hund's rule holds if and only if U(valence) > 0 (`hund_iff_repulsion_pos`);
* all inner shells are full when the valence shell is reached if and only if ε(i) + U(i) < ε(valence) for each inner
  shell i that has an orbital (`aufbau_iff_levels`).

For the pairing gap a symmetry that permutes the valence orbitals and keeps the costs is enough
(`pairingGap_iff_one_orbital`). The site cost Φ₁ of the paper has no definition from which the signs could be read, so
both conjectures stay open.

**Proton and neutron words, `QOU.Confinement.ConfinedNucleonTwoDimCharacter`.** With h = q − q⁻¹, over every
commutative ring (`two_dim_characters`):

* 4χ₍₂,₁₎(𝔭) = h (h² + 2)(h⁶ + 4h⁴ + 3h² − 1),
* 4χ₍₂,₁₎(𝔫) = h (h² + 4)(h⁶ + 4h⁴ + 3h² − 1),
* (q + q⁻¹)² · 4χ₍₂,₁₎(𝔭) = (q² + q⁻²) · 4χ₍₂,₁₎(𝔫).

This is for the words printed on the page, with the crossings at σ₀, σ₀, σ₁. Unlike the one-dimensional characters,
these values depend on that placement. At the value of q in use they are −0.0920 and −0.1820, the numbers in the
page's tables.

## 3. What is computed, not proved

For Z = 7 to 14 every coefficient of the quotient atom is non-zero modulo one prime at one chosen q, which excludes a
vanishing coefficient over ℤ[q, q⁻¹]. The counts are 120, 120, 720, 720, 5040, 5040, 40320, 40320. Attempts at a
proof of the case n = k by leading terms in q, by h → 0 and by roots of unity failed: leading terms cancel, and the
sign pattern is not uniform in Z.

## 4. Literature

* R. R. X. Du and R. P. Stanley, *Some Hecke algebra products and corresponding random walks*, arXiv:0809.0166,
  expand products of factors 1 + r T_i in the basis T_w and get explicit positive coefficients. Our words have a
  factor with a sign that changes with n, which their products do not have. We found no result on the support of
  products like ours; the search was short.
* The characters of H₃(q) are classical (Iwahori 1964; Jones 1987). The product forms above are a direct computation.
* That Hund's rule needs a positive cost for a second electron in one orbital is standard. The statement here is the
  equivalence for the linear assignment problem of the paper.
