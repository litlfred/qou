# Twelve conjectures in the foundations, Bring's surface and the surreals annex (2027-01-02)

Every conjecture block in `meqou-foundations`, `brings-surface` and the surreals annex, with a verdict.
"Lean" means checked by Lean 4.35 with the axioms propext, Classical.choice and Quot.sound only. "By hand"
means a written proof that Lean has not checked.

| Conjecture | Verdict | Where |
|---|---|---|
| Least action at every place | **true** for both selection rules | Lean, `SelectionRulePlaces.least_action_at_every_place` |
| Writhe-independent Levi grading | **true and elementary**: equivalent to two orbits with one writhe | Lean, `hypercharge_exists_iff` |
| Peter–Weyl for the Fourier transform | **true for O_q(SU(2))** over any ring with the quantum integers inverted; open for a general universe | Lean, `peter_weyl_quantum_integers` |
| Colour elliptic monodromy | **in print** (Lvovski 2019, sections 2 and 3) | cited; topology not in Lean |
| Motivic obstruction, Euler form | **false** | Lean, `cyclotomic_two_endo_eq_id`; §3 |
| Symmetric braid labellings of Bring's surface | **both parts settled**: 30 strands is the least | by hand, §1; group theory in Lean |
| Euclidean field on the Reeb circle | **true but empty as stated**: a free field does it | by hand, §2; statement sharpened |
| Groupoid Hecke realisation | **false** for a general groupoid; weak form true for n ≥ 6; the quotient map is open for n ≥ 5 | Lean, `exists_groupoid_not_embeds`; §4 |
| Cosimplicial crossed groupoid | **items 1 and 2 settled on commutative overlaps**; item 3 and the other overlaps open | Lean on main, `OqSLCharacters.char_offDiag`, over the ring of the overlap |
| Descent of the classical instanton | not well posed until the bundle and the star operator are fixed | literature added |
| Levi degeneracy | contains the Navier–Stokes problem; stays open | not touched |
| Hyperbolic rows of the depth correspondence | a literature table; the seven-crossing row was out of date | corrected |

## 1. Bring's surface: 30 strands is the least

Notation: K is the surface group, Δ = Δ(2,5,5) ⊃ K with quotient A₅, f : K → B_n is A₅-equivariant,
G = f(K), C(G) its centraliser in B_n, Z the centre of B_n. Since b_δ is determined modulo C(G), δ ↦ b_δ is a
homomorphism from Δ to N(G)/C(G).

Facts used: (F1) finite subgroups of B_n/Z are cyclic, generated up to conjugacy by a power of δ or ε; in particular the
exponent sum modulo n(n−1) is injective on them. (F2) A pseudo-Anosov braid has centraliser ℤ², and the
centraliser of a periodic non-central braid is an annular braid group on d ≤ n/2 strands, the subgroup of B_{d+1} that fixes one strand.
(F3) A reducible subgroup that is infinite modulo Z has a non-empty canonical reduction system, invariant under its normaliser; collapsing its
outermost tubes gives a braid group image that is finite modulo the centre or contains a pseudo-Anosov.
(F4) H₁(B;ℚ) restricted to A₅ is 2·V₄ with V₄ irreducible of dimension 4. (F5) Δ^ab = ℤ/5.

**Claim.** For n ≤ 29 the group G is commutative. Induction on n; suppose G is not commutative. Then n ≥ 3, because
B₂ is commutative.

*(A) G finite modulo Z.* Then G/(G∩Z) is cyclic, so G is commutative. Contradiction.

*(B) G contains a pseudo-Anosov and is irreducible.* C(G) is the intersection of copies of ℤ², and, G being
non-commutative, C(G)/(C(G)∩Z) is finite: C(G) = ⟨p⟩ with p^m = Δ². If m = 1, Δ maps to B_n/Z. The element
of order two of Δ and the two of order five go to periodic elements; by (F1) each is detected by the
exponent sum modulo n(n−1), and by (F5) the exponent sum of the element of order two is zero. So it dies,
Δ acts through a cyclic group, and the image of K modulo Z is cyclic: G is commutative. If m ≥ 2, every b_δ
normalises ⟨p⟩, and the exponent sum of p is not zero, so b_δ commutes with p, which is periodic. So G and every b_δ lie in an annular braid group inside B_{d+1}, d ≤ n/2, and the
equivariance takes place there. Since n ≥ 3, d + 1 < n, and induction applies.

*(C) G reducible.* By (A) G is infinite modulo Z, so (F3) applies. Let π be the collapse of the outermost tubes. π∘f is equivariant on fewer strands, and by (F3)
with (A) and (B) its image is commutative of rank at most two and torsion free. By (F4) it is trivial. So K fixes
every tube and G lies in a product of braid groups B_k, one for each tube. The braid b_δ is determined only up
to C(G), and C(G) may itself permute tubes. So let Δ act on the set of C(G)-orbits of tubes, called blocks; C(G) is normal in
N(G), so this is an action, and K acts trivially, so it goes through A₅. Orbits of A₅ have size 1, 5, 6, 10, 12, 15, ….
Since C(G) commutes with G, the components of G on the tubes of one block are conjugate. Some A₅-orbit of s blocks, whose tubes
have k strands each, has non-commutative components K → B_k, and sk ≤ 29. Lean `tube_count`: s = 1, or k ≤ 2, or
s = 5 with k ≤ 5, or s = 6 with k ≤ 4. If s = 1, multiply each b_δ by an element of C(G) so that it keeps one chosen tube. Its restriction to
the tube is defined up to full twists of the tube, which are central in B_k and do not change the conjugation. So the
component is A₅-equivariant on k < n strands, and induction applies. If k ≤ 2 the group B_k is commutative. Two cases remain. In both the component f' : K → B_k is equivariant for the
subgroup H ⊂ Δ that keeps one block: for h in H multiply b_h by an element of C(G) so that it keeps one chosen tube.

*(C5) s = 5, k ≤ 5.* H has index five in Δ and contains K with quotient A₄. By Riemann–Hurwitz and the cycle types of
the generators (the element of order two has one fixed point on five letters, those of order five have none), H is the
group of a torus with one cone point of order two: ⟨s, g, c | [s,g]c = c² = 1⟩.

*(C6) s = 6, k ≤ 4.* H has index six with quotient D₅, and is the group of a sphere with cone points 2, 2, 5, 5.

In both cases argue again by (A), (B), (C) for G' = f'(K) and H. If G' is finite modulo the centre it is commutative by (A).
Otherwise k ≥ 3. A tube with one strand is called a strand, and only tubes with at least two strands are called thick.
- Irreducible with C(G') = Z. In (C5) the cone element c is a commutator, so its exponent sum is zero; its image in
  B_k/Z has finite order, and by (F1) it dies (Lean `cone_eq_one`, `exponent_detects_delta`,
  `exponent_detects_epsilon`). Then the image of H in B_k/Z is commutative, so commutators of G' are central with
  exponent sum zero, hence trivial. In (C6) B_k/Z has no element of order five for k ≤ 4 ((F1) and Lean `no_order_five`), so by
  Lean `sphere_image` the image of H has at most two elements and G' is commutative.
- Irreducible with larger C(G'): as in (B), G' lies in an annular braid group on d ≤ k/2 strands, inside B_{d+1} with
  d + 1 < k, equivariantly for H. Induction on k applies.
- Reducible, where G' keeps every thick tube and each b_h can be chosen to do so (strands may be exchanged): the braids that
  keep each thick tube form a direct product of the outer braids, a mixed braid group, and the groups of the tubes. The outer image of K is commutative by the two items above, and the inner ones by induction on k. So G' is
  commutative. (The outer image need not be trivial here: V₄ restricted to A₄ contains the trivial representation.)
- Reducible otherwise: some b_h or an element of G' exchanges two thick tubes. Since k ≤ 5 both have two strands, and at most one strand is left. The braids that keep the pair of tubes form a
  group S of elements ((u, v), β), with u, v ∈ ℤ the inner twists and β the outer braid. Let p : S → D_∞ send it to
  (u − v, whether β exchanges the tubes). The outer image of G' is commutative, so a commutator of G' has β = 1, and its
  u + v is zero because u + v is a homomorphism to ℤ. So p is injective on commutators of G', and G' is commutative if p(G') is
  (Lean `commute_of_image`). Suppose p(G') is not commutative. Its centraliser in D_∞ is trivial, so p(C(G')) = 1 and H maps
  to D_∞. In (C5) the element c dies there (Lean `dihedral_cone_eq_one`), so the image is commutative. In (C6) c and d die,
  since D_∞ has no element of order five, and the image has at most two elements. Contradiction.

So no n ≤ 29 occurs.

**Part (a), n ≤ 9.** By the claim G is commutative. If G is finite modulo Z it is cyclic, and by (F4) f is trivial. If G is irreducible its rank is at most two, and by (F4) f is trivial. If G is
reducible and infinite modulo Z the outer braid is trivial by the same argument, and a non-trivial component needs k ≥ 2. An orbit of s ≥ 5 blocks would need
n ≥ 10, so s = 1, and induction on n applies.

**What of this is in Lean.** `MathlibExt/EquivariantNormaliser.lean` proves, for any group B with an exponent sum that satisfies (F1):
b_δ is unique modulo C(G), and Δ acts accordingly (`exists_hom`); case (B) with m = 1 (`triangle_commute`) and with m ≥ 2
(`realise_commutes_of_zpowers`); the first item of (C5) and of (C6) (`torus_commute`, `sphere_commute`); and their last item, two
exchanged tubes (`torus_commute_exchange`, `sphere_commute_exchange`). `MathlibExt/TriangleSmallRank.lean` proves that an equivariant
commutative image of rank at most three is trivial (`triangle_small_rank`). This takes the place of (F4) and uses only that K has finite
index in Δ. It also proves that Δ has no subgroup of index 2, 3 or 4 (`triangle_index`). By hand remain: (F1) to (F3), the two
presentations from Riemann–Hurwitz, the splitting of a reducible braid into outer and inner parts, and the induction that joins the cases.

**Sharpness.** For n = 30 a non-commutative image exists (Lean `BringBraidLabellings.exists_nonabelian`). ∎

The orbit size s = 10 or 12 gives k ≤ 2. At n = 30 the cases (s, k) = (5, 6), (6, 5) and (10, 3) are not
excluded; the existence proof uses the last one.

## 2. The Euclidean field on the Reeb circle

Take K(x − y) a continuous, non-constant positive definite function on ℝ³ invariant under Euclidean motions, for example
exp(−|x − y|²), and the Gaussian field on the circle of length β times ℝ³ with two-point function
cosh(β/2 − |τ − τ'|) K(x − y). It is symmetric and invariant. For times in the half circle the reflected two-point
function is cosh(β/2 − τ − τ') K, the sum of a_τ a_τ' K/2 and a_τ⁻¹ a_τ'⁻¹ K/2 with a_τ = e^{β/4 − τ}. So the one-particle
space is E ⊕ E, with E the Hilbert space of K, and translation by σ acts by e^{−σ} on the first summand and e^{σ}
on the second. By Wick's theorem the reconstructed space is the symmetric Fock space of E ⊕ E, graded by
(number in the first) − (number in the second). E is separable of infinite dimension, so each integer weight space is
separable of infinite dimension. In L²(h) the Reeb flow has the integer weights with infinite-dimensional spaces as well. A
unitary map that matches weights gives J, with conditions 1, 2 and 3. Density: the vectors for two different times
separate the two summands.

So conditions 1 to 3 see only the spectrum of the flow. A naive repair fails: suppose the field takes values in the
algebra and is covariant under Euclidean motions of ℝ³ acting by automorphisms of the algebra. The motion
group is perfect, and the automorphism group of O_q(SU(2)) is solvable when q is not a root of unity (a torus extended by a group of order two), so the action is trivial and the field is constant in
space. The sharpened statement asks that the product be used, and leaves open how.

## 3. The Euler form of the motivic obstruction

The local component at p and level k is the Galois action on ℤ[q]/Φ_{p^k}(q). For p^k = 2 this ring is ℤ and has no
non-trivial endomorphism, so the component is trivial, whatever χ(A) is. For p^k > 2 the local Galois group acts
through (ℤ/p^k)^×, which is not trivial. Neither case sees χ(A). H¹(ℚ_p, μ_n) is ℚ_p^×/n and never zero for n ≥ 2. What is
true about χ(A) is the statement on the class κ₀ in `thm:qu-to-qou`, item 3, and the pages now cite that.

## 4. The weak form of the Hecke realisation for n ≥ 6

Krammer 2002, Theorem B: the representation of B_n on a free ℝ[t^{±1}]-module of rank n(n−1)/2 is faithful when q is real
with 0 < q < 1. With q rational it is defined over ℚ[t^{±1}]. The hook formula gives dim (n−3,2,1) = n(n−2)(n−4)/3. It is
16 ≥ 15 at n = 6 and 35 ≥ 21 at n = 7, and the quotient by n(n−1)/2 grows. So B_n embeds in the units of a block. For n = 2, 3 the
quotient map itself is injective, for n = 4 by a 2026 preprint. For n = 5 the largest block has size 6 < 10 and we know no
embedding.

## 5. Literature

- S. Lvovski, *On monodromy in families of elliptic curves over ℂ*, Moscow Math. J. 19 (2019) 597–613, arXiv:1705.02129 (sections 2, 3 read).
- D. Krammer, *Braid groups are linear*, Ann. of Math. 155 (2002), arXiv:math/0405198 (Theorem B read).
- G. Landi, C. Pagani, C. Reina, *A Hopf bundle over a quantum four-sphere from the symplectic group*, arXiv:math/0407342 (abstract read); F. Bonechi, N. Ciccoli, L. Dąbrowski, M. Tarlini, arXiv:math/0306114 (abstract read).
- T. Ohtsuki, *On the asymptotic expansions of the Kashaev invariant of hyperbolic knots with seven crossings*, Int. J. Math. 28 (2017) 1750096 (record only; the full text was not available).
- For §1: Ivanov 1992; Birman–Lubotzky–McCarthy 1983; González-Meneses–Wiest 2004; Birman–Gebhardt–González-Meneses 2007; Paris–Rolfsen 2000, as in the conjecture block.

## 6. Independent check

A second agent read the pages, the audit and the Lean statements on 2027-01-02 without running Lean. It found no false theorem. It found
that §1 (C) had used an action of Δ on tubes where only an action on blocks exists, that part (a) was not derived, and a wrong inference in
the older text for (a); all three are corrected above and on the page. The corrections themselves were not reviewed again. In Lean,
the hypotheses of `least_action_at_every_place` (a Markov trace, a place) are not instantiated for ℚ(q).

A third agent, which had not seen the first review's findings before forming its own view, then reconstructed §1 step by step on the same day.
It found that the claim and the proof stand. It corrected one false sentence (only tubes with two or more strands were meant in the last
case), asked for the finite case to be taken first, and found that the page's argument for a finite image failed when the image is central.
These are repaired above and on the page, and these last repairs were not reviewed again. It confirmed (F2) in the source; (F1) and (F3) it
knew only from memory.

## 7. What stays open

The quotient map B_n → H_n(q) for n ≥ 5; Peter–Weyl for a universe given only by axioms; gerbes over overlaps with
non-commutative functions; the field that uses the product of the quantum group; the quantum instanton; Navier–Stokes. In Lean: the
braid-group facts F1 to F3, and the topology of the elliptic monodromy.
