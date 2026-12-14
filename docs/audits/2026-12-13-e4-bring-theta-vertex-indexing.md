# E4: indexing vertex operators by H1 of Bring's curve (issue #14215)

Sub-gap E4 of the structural-gaps synthesis (PR #14200, §6 and §11), labelled
SPECULATION there. The question: do Alvarez-Gaumé–Moore–Vafa theta functions with
characteristics supply the map from loops on Bring's curve X to the braid word group
that synthesis §6 says nothing supplies?

**Verdict.** For any target read through its abelianization, **no** (scope (b), with
the invariant named below). AGMV does supply S5-compatible sector labels, but only
into a momentum lattice that carries the sign-twisted standard representation of S5.
A non-abelian map π1(X) → B_n is not excluded and stays open.

## 0. Preregistration

Committed before any computation: `computations/probes/bring_theta_vertex_e4/PREREGISTRATION.md`
(commit `ba0c69282`). Four predictions; all four held. One result was not predicted
(the Z/5 below).

## 1. Literature first

- **AGMV 1986** (held: `library/alvarez-gaume-moore-vafa-1986-theta-functions-modular-invari`).
  On a genus-g surface the sectors of a chiral boson with momentum lattice Λ are
  labelled by H1(X; ℤ) ⊗ Λ (loop momenta and windings); the lattice sum is a theta
  function with characteristics; the characteristics are spin structures; chiral
  fermions are bosonized on the SO(2n) weight lattice and the spin-structure-α
  partition function is proportional to θ[α](0). So AGMV labels are **abelian**:
  points of H¹(X; Λ) = Hom(H1(X; ℤ), Λ) and theta characteristics. A labelling
  compatible with Bring's symmetry is a point of Hom_{S5}(H1(X; ℤ), Λ).
- **Braden–Disney-Hogg 2024** (held: `library/s40879-023-00706-0`) and the corpus
  Lean `BringThetaCharacteristicsSymplectic.lean`: S5-orbits on the 136 even
  characteristics [1, 5, 5, 5, 10, 10, 10, 30, 30, 30] and the 120 odd ones
  [20, 20, 20, 60]; exactly one S5-invariant characteristic, q0, and it is even.
- `BringQuadric.lean`: no even theta constant vanishes. So in AGMV terms the unique
  S5-invariant spin structure has a nonzero chiral-fermion partition function (no zero
  mode). This was already in the corpus; E4 adds nothing to it.
- PR #10930: H1(X; ℤ) is free of rank 8, rationally 2·(2,1³), and H1(X; ℤ)_{S5} = 0.

## 2. Results

Probe: `computations/probes/bring_theta_vertex_e4/bring_theta_vertex_e4_probe.py`
(exact integers and fractions; cell complex copied from the PR #10930 probe; output
`bring_theta_vertex_e4_probe.out.json`).

**T1 (Lean, sorry-free, generic target).** `MathlibExt/TwistedNormEquivariantVanishing.lean`,
`twisted_equivariant_eq_zero`: for a finite group G, a sign character χ and a target
with no |G|-torsion, if the χ-twisted norm Σ χ(g)·g kills M then every χ-equivariant
additive map M → A is zero. `invariant_eq_zero` is the χ = 1 case.

**T2 (exact).** On H1(X; ℤ):

| χ | twisted norm kills H1 | Hom_{S5}(H1, ℤ_χ) | coinvariants (H1 ⊗ χ)_{S5} |
|---|---|---|---|
| trivial | yes | 0 | 0 (reproduces #10930) |
| sign | yes | 0 | **ℤ/5** |

The ℤ/5 was not predicted (the preregistration left the torsion open). It matches the S5-coinvariants of the A4 weight lattice ℤ⁵/ℤ(1,…,1), which are also ℤ/5;
this is a consistency remark, not a derivation of the torsion.

**T3 (exact; two independent routes agree).** Rank of Hom_{S5}(H1(X; ℤ), Λ), by
Frobenius reciprocity on the cell complex (edge stabiliser ⟨A⟩ acts by −1, vertex
stabiliser ⟨S⟩) and by the character inner product with tr(g | H1) = 2 − Σ(−1)^k tr(g | C_k):

| Λ | rank | predicted |
|---|---|---|
| A4 root lattice (standard rep) | 0 | 0 |
| A4 ⊗ sign | 2 | 2 |
| ℤ⁵, permutation action (SO(10) weight coordinates) | 0 | 0 |
| ℤ⁵, signed permutation action | 2 | 2 |

H1 character by cycle type (1⁵, 2, 2², 3, 3·2, 4, 5): (8, −4, 0, 2, 2, 0, −2) = 2·(2,1³),
matching #10930.

**T4 (consequence of T1 + T2).** Let π1(X) → B_n be equivariant for some S5-action on
B_n by automorphisms. Any automorphism acts on B_n^ab = ℤ by ±1, so composing with the
exponent sum gives a χ-equivariant map H1(X; ℤ) → ℤ for χ trivial or sign. By T1 and T2
it is zero: **every loop maps to a word of exponent sum (writhe) zero.**

## 3. What this means

- **The word-group reading of E4 fails.** The invariant is that neither the trivial nor
  the sign character occurs in H1(X; ℚ) = 2·(2,1³) (equivalently X/S5 has genus 0).
  That is a scope-(b) exclusion for maps read through their abelianization, not for
  non-abelian maps.
- **One residue survives, mod 5.** Since (H1 ⊗ sgn)_{S5} = ℤ/5, there is a nonzero
  sign-equivariant label H1(X; ℤ) → ℤ/5, unique up to a unit. A word-group target
  whose abelianization were read mod 5 with the mirror acting by −1 could carry a
  writhe-mod-5 class. No such target is in the corpus; this is recorded, not proposed.
- **What an equivariant AGMV labelling needs.** A momentum lattice carrying the
  sign-twisted standard representation, for example the A4 root lattice or ℤ⁵ with
  signed permutations, each giving rank 2 (one per copy of (2,1³) in H1).
  *Speculation, not a claim:* A4 is the SU(5) root lattice and ℤ⁵ ⊂ D5* holds the
  SO(10) weights, the lattice AGMV use to bosonize five complex fermions. Whether that
  connects to the SU(5)-on-V+W* candidate is not tested here.
- **Writhe zero and the photon.** The photon's chiral vertex σ₀σ₁⁻¹ has writhe zero and
  the electron word σ₀σ₁σ₀ has writhe 3. T4 is consistent with loops on Bring producing
  the former and not the latter; that reading is speculation and is not used anywhere.

## 4. Open

- A non-abelian S5-equivariant map π1(X) → B_n, or the reason none exists.
- Whether the ℤ/5 sign-twisted class has a role.

## 5. Follow-up (preregistration Addendum 1; owner: "keep going")

Probe: `computations/probes/bring_theta_vertex_e4/bring_theta_vertex_e4_mod5_probe.py`
(exact, mod 5). Lean: `MathlibExt/TorsionGeneratedToTorsionFree.lean` (sorry-free,
lean-direct exit 0). All predictions held.

**T5. The ℤ/5 label is the signed dart count.** s(dart g) = sgn(g) mod 5. It obeys the
reverse-dart rule, it is left sign-equivariant, and every face sums to ±5, so it is a mod-5
cocycle and not an integral one. The closed walk geo·geo·turnL·geo·geo·turnL has signed
count 2, so s ≠ 0 on H1, and since the equivariant group is ℤ/5, every sign-equivariant
label H1 → ℤ/5 is c·s. In words: on Bring's map, "count the darts you traverse, even ones
+1 and odd ones −1" is a homology invariant of loops only modulo 5, because each pentagonal
face contributes ±5.

**T6. The orbifold route is closed.** `restrict_eq_one_of_triangle`: a group generated by
two elements of finite order maps trivially to any torsion-free group, and so does every
subgroup. With Δ(2,4,5) the orbifold group of X → X/S5 and braid groups torsion-free
(Kassel–Turaev 2008, cited, not formalized), every map π1(X) → B_n that extends to the
orbifold group is trivial. Scope (b) for the extending maps; the invariant is torsion.
A merely S5-equivariant non-abelian map that does not extend is still open.

**T7. The label on dart walks of corpus words.** Values of s on W(β; τ):

| word | writhe | s(W) mod 5 (all walk choices) |
|---|---|---|
| empty | 0 | 2 |
| σ₀ | 1 | 2 |
| σ₁ | 1 | 0 |
| photon V = σ₀σ₁⁻¹ | 0 | 3 |
| V³ | 0 | 1 |
| electron σ₀σ₁σ₀ | 3 | 2 |
| full twist (σ₀σ₁)³ | 6 | 2 |
| wOpenA, wOpenB | 2, 2 | 2, 0 |
| wTrefoil4 | 4 | 2 |
| signedCore6, signedCore8A | 0, 2 | 1, 1 |
| nuc11PosB | 11 | 1 |
| nuc9Pos, nuc11PosA, signedCore8B, wDoubleHopf | 9, 11, 2, 4 | {0,2}, {0,3}, {0,3}, {1,4} |

- (i) Held: 4 of 17 words depend on the walk-table choice (24 of 120 darts have
  optimal walks with different labels).
- (ii) Held: s(W) is not ±writhe mod 5 on the 13 choice-free words. Post hoc (not
  preregistered): subtracting the empty word's value 2 does not give writhe either.
- So the surviving label is a genuine invariant of loops, but the dart walk does not carry
  writhe into it. The word-to-loop map stays a reading, as §8b of the vacuum-loop audit
  found mod 2.

## 6. Non-abelian maps that do not extend to the orbifold group (Addendum 2)

Owner: "look", meaning find a test of the case T6 leaves open. Preregistered in
[Addendum 2](../../computations/probes/bring_theta_vertex_e4/PREREGISTRATION.md) before
any compute or Lean.

**Literature first.** Two results settle most of it:

- Birman, Gebhardt and González-Meneses, *Conjugacy in Garside groups III: periodic
  braids*, arXiv math/0609616, Theorem 4 (after Eilenberg 1934 and Kerékjártó 1919). A
  braid of finite order modulo the centre Z(B_n) = ⟨Δ²⟩ is conjugate to a power of δ or
  ε, where δⁿ = ε^{n−1} = Δ². So every finite order in B_n/Z divides n or n − 1.
- Dyer and Grossman 1981 (also stated in Chen, Kordek and Margalit, arXiv 1910.00712):
  Out(B_n) = ℤ/2, generated by inversion.

Neither source is in the qou library or bibliography yet; they are cited, not
formalised.

**Equivariance.** f: π1(X) → B_n is A5-equivariant if each δ in the orbifold group
Δ(2,5,5) of X → X/A5 has some b_δ ∈ B_n with f(δkδ⁻¹) = b_δ f(k) b_δ⁻¹. Because A5 is
perfect and Out(B_n) = ℤ/2, this is the most general way A5 can act compatibly. It is
strictly weaker than extending f to Δ (T6).

| test | prediction | result |
|---|---|---|
| T8: trivial multiplicity of H1 ⊗ ℚ restricted to A5 | 0 | **0** (and ⟨χ, χ⟩_{A5} = 4, so H1 ⊗ ℚ = 2 · V₄) |
| T8: the A5 norm kills H1(X; ℤ) | yes | **yes** |
| T9: two generators of finite order, target without that torsion ⇒ map trivial (Lean) | provable | **sorry-free** (`eq_one_of_closure_pair_no_torsion`) |

**Claim (a): no equivariant map with image centraliser Z(B_n) when 5 ∤ n(n−1).** If the
centraliser of f(K) is the centre, b_δ is determined modulo Z, and δ ↦ [b_δ] is a
homomorphism Δ(2,5,5) → B_n/Z. Its two order-5 generators can only go to elements of
order dividing 5, and by the periodic-braid theorem there are none except 1 when
5 ∤ n(n−1). By T9 the homomorphism is trivial, so f(K) ⊂ Z, and then the centraliser
is all of B_n, a contradiction for n ≥ 3. This covers n = 3, 4, 7, 8, 9, 12, ….

**Claim (b): every A5-equivariant map π1(X) → B_3 is trivial.** In B_3/Z ≅ PSL(2, ℤ) =
ℤ/2 ∗ ℤ/3, a non-abelian subgroup has trivial centraliser, so by (a) the image is
abelian. Abelian subgroups of PSL(2, ℤ) are cyclic, so f(K) is free abelian of rank at
most 2 (B_3 is torsion-free). A5 then acts on f(K) through a finite subgroup of
GL(2, ℤ), whose order is at most 12, so it acts trivially. So f is A5-invariant, and it
vanishes by T8 and the twisted-norm lemma (χ = 1). The braid-group facts here are
cited; the two group-theory steps that are not cited (T9 and the twisted norm) are in
Lean.

**Status.** Under the strongest reading Bring's symmetry admits no braid labelling of
loops: by abelianisation (§2), by extension to the orbifold group (T6), and for
equivariant maps into B_3 (claim b). This is a scope (b) negative for those three
readings; the invariants are the vanishing trivial and sign parts of H1, torsion
freeness, and the finite orders in B_n/Z.

**Still open** (bean `qou-60sp`):

- n = 4 with reducible image (centraliser larger than the centre). This includes abelian
  image of rank up to 5, where A5 ⊂ GL(4, ℤ) can act and Hom_{A5} is non-zero
  rationally. Whether such an image can be realised with the normaliser acting through
  A5 is not settled.
  *Correction (§8):* "rank up to 5" is wrong. A free abelian subgroup of B_n has rank at
  most cd(B_n) = n − 1, so 3 for n = 4, and §8 shows abelian images vanish for n ≤ 5.
- n = 5 and n = 6, the first braid groups with periodic braids of order 5 (δ in B_5,
  ε in B_6). Here claim (a) fails, so a non-abelian equivariant map is possible in
  principle.
  *Superseded by §7:* claim (a) does not fail there; an exponent-sum argument covers
  every n.

## 7. All n: the exponent sum detects every torsion element of B_n/Z (Addendum 3)

Owner: "All" (take on n = 5 and n = 6). Preregistered in
[Addendum 3](../../computations/probes/bring_theta_vertex_e4/PREREGISTRATION.md). While
designing a conjugator search for n = 5, an argument appeared that needs no search. It
was written down as a prediction before any computation or Lean. The prediction of
Addendum 2 that n = 5, 6 stay open in the centraliser-equals-centre case was withdrawn
in the same addendum.

**The argument.**

1. The exponent sum e: B_n → ℤ sends Δ² to n(n−1), so it gives
   ē: B_n/Z → ℤ/n(n−1).
2. By the periodic-braid theorem (§6), a torsion element of B_n/Z is conjugate to δ^k
   or ε^k. Here e(δ^k) = k(n−1) and e(ε^k) = kn, and these vanish modulo n(n−1) exactly
   when the power is central. So **ē is non-zero on every non-trivial torsion element.**
3. In Δ(2,5,5) every map to an abelian group kills the order-2 generator x. Its
   abelianisation is ℤ/5, with x ↦ 0.
4. So for F: Δ(2,5,5) → B_n/Z, the image F(x) is torsion with ē = 0, hence F(x) = 1.
   The image of F is then cyclic, generated by F(y).
5. Then f(π1 X) lies in the preimage of a cyclic group, which is abelian. That
   contradicts the centraliser being Z(B_n).

| test | prediction | result |
|---|---|---|
| T10: abelianisation of Δ(2,5,5) | ℤ/5, x ↦ 0 | **ℤ/5, x ↦ 0** (for comparison, Δ(2,4,5) gives ℤ/2 with x ↦ 1) |
| T10: e(δ) = n−1, e(ε) = n; central powers exactly the multiples of n, n−1 (n = 3..8) | yes | **yes** |
| T10: δⁿ = ε^{n−1} under Burau at t = 2/3 (necessary check only) | yes | **yes**, n = 3..8 |
| T11 (i): x² = y⁵ = (xy)⁵ = 1 ⇒ any abelian map kills x (Lean) | provable | **sorry-free** (`abelian_map_kills_order_two`) |
| T11 (ii): with ψ injective on involutions, F(x) = 1 and range F ⊂ ⟨F y⟩ (Lean) | provable | **sorry-free** (`range_le_zpowers_of_triangle_255`, `map_commute_of_triangle_255`) |

**Claim (a′).** For every n ≥ 3, no A5-equivariant map π1(X) → B_n has image with
centraliser Z(B_n). This replaces claim (a) of §6, which needed 5 ∤ n(n−1), and it
covers n = 5 and n = 6. The proof uses the A5 orbifold group Δ(2,5,5). The S5 orbifold
group Δ(2,4,5) does not have the same property (its order-2 generator survives in the
abelianisation). That does not matter here, because S5-equivariance implies
A5-equivariance.

**Status.** For equivariant maps whose image has trivial-centre centraliser, this is a
scope (b) negative for all n. The invariants are the abelianisation of Δ(2,5,5) and the
exponent sum on periodic braids. The periodic-braid theorem and e(Δ²) = n(n−1) are
cited; the group theory is in Lean.

**Still open** (bean `qou-60sp`): equivariant maps whose image has a centraliser larger
than the centre. These are reducible images, for example a braid on n strands acting
only on a sub-bundle of strands, or abelian images. For n = 3 this case is closed
(claim b). For n ≥ 4 it is not.

## 8. Reducible images: abelian images, and what can commute with the image (Addendum 4)

Owner: "Work it". Preregistered in
[Addendum 4](../../computations/probes/bring_theta_vertex_e4/PREREGISTRATION.md).
G = f(π1 X) is the image of an A5-equivariant map. §7 excluded C(G) = Z(B_n); here
C(G) is larger.

**Literature.**

- González-Meneses and Wiest, *On the structure of the centralizer of a braid*, arXiv
  math/0305156.
  - Prop. 4.1: the centraliser of a pseudo-Anosov braid is ℤ².
  - Thm 3.2, 3.4 and Cor. 3.6, after Bessis–Digne–Michel: the centraliser of a
    non-central periodic braid is the braid group B_d(D*) of an annulus on d < n
    strands.
- Arnold 1970, also Fox–Neuwirth 1962: cd(B_n) = n − 1, so a free abelian subgroup of
  B_n has rank at most n − 1.

| test | prediction | result |
|---|---|---|
| T12: multiplicity of V4 in H1 ⊗ ℚ restricted to A5 | 2 | **2** (V4 irreducible; so A5-stable quotients have dimension 0, 4 or 8) |
| T13: e ∘ f = 0 (from T8: e ∘ f is A5-invariant) | yes | **yes**: every equivariant f lands in [B_n, B_n] |

**Claim (c): abelian images vanish for n ≤ 5.**

1. Suppose G is abelian. B_n is torsion-free, so G is free abelian.
2. A5 acts on G by conjugation through the b_δ. This is well defined, because C(G)
   acts trivially on G, and π1 X acts trivially because G is abelian.
3. f maps H1 onto G equivariantly, so G ⊗ ℚ is an A5-quotient of 2·V4. By T12 its rank
   is 0, 4 or 8, and it has no fixed vector.
4. A central element of G would be a fixed vector, so G ∩ Z(B_n) = 1. Then
   G × Z(B_n) is free abelian of rank rk G + 1 ≤ n − 1.
5. A non-zero G has rank at least 4, so n ≥ 6.

**Claim (d): if G is non-abelian, C(G) contains no pseudo-Anosov braid.** The centraliser
of such a braid is abelian and would contain G.

**Consequence for n ≤ 5.** The remaining case has three conditions:

- G is non-abelian;
- every element of C(G) is periodic or reducible;
- C(G) is strictly larger than the centre.

If C(G) contains a non-central periodic p, then G lies in C(p) ≅ B_d(D*) with d < n.
For n = 4 that leaves only p conjugate to δ² (d = 2), because the other periodic
centralisers are cyclic. The obstacle to an induction on n is that the b_δ need not
centralise p. They only normalise C(G), and C(G) may contain several conjugates of p.

**Status.**

- Abelian images are excluded for n ≤ 5, a scope (b) negative. The invariants are
  cd(B_n) and the absence of a trivial A5 part in H1.
- Non-abelian images with a periodic or reducible centraliser are **open** for
  n ≥ 4.
- Abelian images are open for n ≥ 6. A route for n = 6 is through
  Birman–Lubotzky–McCarthy: the normaliser permutes the at most n − 2 interior
  reduction curves, which is too few for A5 to move. That argument is not written out
  here.
