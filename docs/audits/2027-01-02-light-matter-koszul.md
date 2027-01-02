# A Koszul bicomplex with one grading for light and one for matter (option K)

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, nothing that derives q
(owner ruling 2026-08-02).

Owner, 2027-01-02: "or bikoszul complex for light and V or matter?" The earlier note
`2027-01-01-fine-structure-and-koszul-bicomplex.md` (answer: no) took V and W, both matter. Here one grading
is light (symmetric letters x_i) and one is matter (exterior letters θ_i). The swarm manager's start, at
q = 1: with d = λΣ x_i ∂/∂θ_i and e = μΣ θ_i ∂/∂x_i, (d + e)² = λμ·(number of light letters + number of matter
letters), so light and matter count with the same weight and only λμ is free. Its objection: x ↦ tx sends
λ ↦ tλ and μ ↦ μ/t and leaves the square unchanged.

## 1. Rules, fixed before the derivation

- **B1. Quantum version.** Say what replaces the count for a Hecke strand, from the book's
  `prop:koszul-dirac` (Lean `MathlibExt.KoszulPair.koszul_dirac`). Is it one q-number of the total degree,
  or separate weights for light and for matter?
- **B2. Star structure.** Say whether the book's star structure makes e the adjoint of d, and which norm of a
  light letter then follows. Say which freedom the rescaling x ↦ tx leaves.
- **B3. Neutral light.** The letters x carry the strand's index, so they are charged, while light is neutral.
  Say whether the equal weight survives for a neutral light object (V*⊗V, the line's pair, or a mixed part).
- **B4. What a norm of a light letter is.** Say whether it is the coefficient K of the curvature term at
  long wavelength, or only the normalisation of one letter at one place, and say exactly where it stops.
- **B5. The photon-twisted Koszul complex.** Check what
  `2026-12-30-generic-bsm-empirical-sandbox-and-photon-koszul-bridge.md` calls an "exact electromagnetic
  coupling size", and whether it is a choice of vertex.
- **B6.** One comparison with a measured number is allowed, only after these rules are committed, and only
  if a number comes out.

## 2. Results

**B1, the quantum count is one q-number of the total degree.** The book's Koszul pair (`def:koszul-pair`)
is built from the letters of **one** strand Y. K^{p,j} is a quotient of M = τ(Y)^{⊗n}: p strands in the
symmetric part, j in the exterior part, and d and ∂ move one strand from one part to the other, with
coefficient 1. `prop:koszul-dirac` (Lean `MathlibExt.KoszulPair.koszul_dirac`, any commutative ring) gives
(d + ∂)² = ⟨N⟩ = a^{N−1} + a^{N−2}b + … + b^{N−1} on the part with N = p + j strands, where a and −b are the
two eigenvalues of the crossing. For a Hecke strand, a = rq and b = rq⁻¹, so ⟨N⟩ = r^{N−1}[N]_q. There are no
separate weights for light and for matter: the count depends only on the total N. At q = r = 1 it is N, the
swarm manager's λμ·(light + matter) with λμ = 1.

**B2, the rescaling does not arise in the book, and no page gives a star on the pair.** In the book's pair,
the "light" (symmetric) and "matter" (exterior) letters are the same letters of Y, so x ↦ tx cannot be
applied to one kind alone. The equal weight is forced by the construction, not by a star structure. What
is left free is the overall scale: r in ⟨N⟩ = r^{N−1}[N]_q, the scale of the crossing. I found no page that
puts an inner product or a star on K^{p,j} making ∂ the adjoint of d (searched: the Koszul pages and the
pages that mention both "Koszul" and "adjoint" or "star"). So B2's "which norm of x follows" has no answer
on the pages, and the relative weight does not need one.

**B3, neutral light: the theorem does not transfer.** `prop:koszul-dirac` needs a strand whose crossing has
two eigenvalues (`prop:two-eigenvalue-strand`).
- V*⊗V = 1 ⊕ (adjoint) has a crossing with more than two eigenvalues, so the theorem does not apply to it.
  The equal weight for a neutral light object built this way is not given by the book.
- The line L has Λ²L = 0, so only j ≤ 1 occurs, and the pair degenerates.
- A "mixed" reading (one letter of each kind, K^{p,1}) is still made of the letters of one strand; it does
  not make the light letter neutral.
So the equal weight survives only where light and matter are the symmetric and exterior parts of the same
charged strand. That is not the photon.

**B4, a norm of a light letter is not K.** The Koszul operator is algebraic: it acts on tensor powers at one
place, with no position, no connection and no curvature. Its square is the scalar ⟨N⟩ on each part. So
anything it fixes is a normalisation of letters at one place, with no length. K is the coefficient of ∫F∧⋆F
at long wavelength, and it needs a connection and a derivative. It stops exactly there: the pair has no
curvature term to carry K. This agrees with today's re-gluing result (`d4-weight-from-the-two-three-move`)
and option M (`k-from-matter`).

**B5, the "exact electromagnetic coupling size" of the 2026-12-30 note is a choice, and internally
inconsistent.**
- Its K_γ(p) = (1 − pV_γ)(1 − pV_γ⁻¹) contains the Koszul variable p, which is free.
- Its charge-Q form, K_γ(Q; p) = (1 − p)² + Q²h²p, is stated *when* V_γ(Q) + V_γ(Q)⁻¹ = 2 − Q²h². That is an
  assumption: it chooses how a charge Q enters the vertex.
- At Q = 1 that assumption disagrees with the same note's item 1. There, the Hecke doublet has
  V_γ + V_γ⁻¹ = −1 − h², so the gap is (3 + h²)p = [3]_q p. The charge-Q form at Q = 1 gives h²p. The two differ
  by 3p, so the "size" depends on which of the two is used.
- So the note does not derive a coupling size. It fixes one by a choice of vertex, and its two choices
  disagree.

## 3. Answer

Option K gives the relative weight of light and matter for free only when both are the symmetric and
exterior parts of one strand. There the book's pair forces equal weight, with one q-number ⟨N⟩ of the total
degree. It does not give it for a neutral light object, because the two-eigenvalue theorem does not apply.
It fixes no norm of a light letter through a star (no page gives one), and any normalisation it gives
would be at one place, with no length, so it is not K. The "exact coupling size" of the 2026-12-30 note is
a choice of vertex, and its two formulas disagree at Q = 1. No number comes out, so no comparison is made
(B6).

## 4. Follow-ups (swarm manager, 2027-01-02)

**(a) Neutral light, one letter of V and one of V\*.** A Koszul pair in which the light letter is the neutral
mixed part would need a crossing on Y = V*⊗V, or a bigraded complex of bidegree (k, k′), in which the
symmetric and exterior parts are complementary.
- `prop:koszul-dirac` rests on (β − a)(β + b) = 0. That quadratic relation is what makes the symmetriser and
  antisymmetriser complementary projections, and it is what makes d∂ + ∂d a scalar ⟨N⟩ on each part.
- The crossing on (V*⊗V)⊗(V*⊗V) has more than two eigenvalues (for d = 2, three on the adjoint summand, plus
  the trivial summand). Then no quadratic relation holds, the two projections are not complementary, and
  the argument of the theorem does not go through.
- Whether *some* other pair (a quadratic algebra with adjoint letters) has a scalar square is not settled
  here. I did not prove "none" for d = 2, and the library holds no source on braided symmetric and exterior
  algebras of the adjoint (searched `INDEX.md` for "Zwicknagl", "braided symmetric", "quadratic algebra",
  "Koszul dual"). So: not given by the book, and not excluded here.

**(b) The contradiction, in one line.** The same proposition, `twisted-koszul-and-parametric-width-pullback`
(on main), gives in item 1 K(p; V, V⁻¹) − K(p; 1, 1) = (3 + h²)p = [3]_q p for the photon vertex V = σ₀σ₁⁻¹.
In item 2 it gives K_ch(p, h, 1) − K_ch(p, h, 0) = h²p for "writhe-character weight" Q = 1. So the shift
for one unit of charge is [3]_q p in item 1 and h²p in item 2.
- As algebra both items are correct: item 2 is a definition, K_ch := (1 − p)² + Q²h²p, with arithmetic on
  it. The conflict is in the reading: the 2026-12-30 audit calls item 2 the "exact electromagnetic coupling
  size" of the photon-twisted complex, while the photon-twisted complex of item 1 gives [3]_q p at unit
  charge.
- What rests on the Q-form (git grep on main):
  - the page's own item 2 and its Lean twin `twisted-koszul-and-parametric-width-pullback.lean`;
  - `QOU/Core/GenericBSMDeformationAndPhotonKoszulBridge.lean`;
  - the probes `computations/standard_model/generic_bsm_empirical_sandbox_probe.py`,
    `photon_twisted_koszul_gammaw_box_d0g2_d0g3_and_spin_j_bar_parity_d0g1_probe.py` and
    `pibeta_solar_pp_and_coherent_cevns_probe.py`, with their witnesses;
  - the two 2026-12-30 audit notes.
  I did not check what each of these concludes from the Q-form. Correcting the page is a content change,
  for the owner.

## 5. Corrections after the checker (2027-01-02) — these override §§2–4 where they differ

1. **B2, the rescaling does arise, as a change of basis.** Multiplying K^{p,j} by t^p turns d into t·d and ∂
   into t⁻¹·∂, and leaves the square unchanged. So the swarm manager's objection applies: the book has only
   fixed both coefficients to 1. What is right: the square is (the product of the two coefficients)·⟨N⟩, so
   the equal weight holds in every such basis and carries no information about the size of a light letter.
2. **B3 and §4(a), the reason is wrong and the claim too strong.** "More than two eigenvalues" is right for
   general q but not at q = 1. There the crossing of V*⊗V with itself is the plain exchange, with eigenvalues
   1 and −1, and the theorem applies, so at q = 1 there is a pair with neutral letters and equal weight. The
   unit object is a second example at every q: its crossing is 1, so j ≤ 1. So "the equal weight survives
   only where light and matter are parts of the same charged strand" is withdrawn.
   **The correct and stronger reason (checker):** d turns one exterior letter into one symmetric letter and
   commutes with the symmetry, so the two letters carry the same charge. If the light letter is neutral, its
   matter letter is neutral too. Neutral light with charged matter is excluded for every map that exchanges
   one letter for one letter.
   **What would have to be different for charged matter and neutral light:** a map that takes one matter
   letter to one matter letter plus one light letter, or moves a compensating letter. That is the vertex
   itself, matter → matter ⊗ light. It is not a Koszul pair, and `prop:koszul-dirac` says nothing about it.
3. **B5 and §4(b), "contradiction" and "internally inconsistent" are too strong.** The page's item 2 is a
   definition for a different vertex. V = σ₀σ₁⁻¹ has V + V⁻¹ = −(1 + h²) on the Hecke doublet; at h = 0 it is
   a rotation of order three. The vertex of the charge form has V + V⁻¹ = 2 − Q²h², which is 2 at h = 0. So
   they are two different vertices, and Q = 1 in the second is not the photon vertex. The algebra on the
   page is right. **Corrected statement: the 2026-12-30 audit note gives the charge form as the photon's
   coupling size, but the photon vertex does not satisfy its condition at Q = 1.**
   One more fact (checker): the charge form does not fit repeated charge either. If V + V⁻¹ = 2 − h², then
   V² + V⁻² = 2 − 4h² + h⁴, not 2 − 4h². So for a charge-Q vertex V^Q the form holds only to leading order in h.
4. **§4(b), the file list.** The checker's narrower search found the page, its proof and the Lean file, but
   not the probes. I found the probes by a search for the Lean names; as stated there, I did not check what
   they conclude.
