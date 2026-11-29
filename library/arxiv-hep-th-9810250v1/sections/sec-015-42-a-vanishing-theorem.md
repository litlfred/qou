---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-015-42-a-vanishing-theorem
section_title: "A Vanishing Theorem"
section_number: 4.2
pages: 24-26
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
Now, let (S, g) be a compact 3-Sasakian manifold of dimension 4n+3 and 3-Sasakian
structure {ξa, ηa, Φa}. Throughout this section we shall suppose that p ≤2n+1. Referring
to the splitting of the tangent bundle of S into TS = V3 ⊕H, we shall say that a p-form
u ∈Ωp(S) has bidegree (i, p−i) if it is a section of the subbundle of Vp T ∗S isomorphic to
the dual of Vi V3 ⊗Vp−i H. In particular, u is called 3-horizontal if it has bidegree (0, p),
or equivalently if ξa⌊u = 0 for a = 1, 2, 3. An element ω ∈Ωp(S) is called invariant if
h∗ω = ω for all h ∈Sp(1). In the regular case, there is a principal Sp(1)-bundle π : S →O,
and ω is both 3-horizontal and invariant if and only if it is the pullback π∗ˆω of a form
ˆω on the quaternionic K¨ahler base O. Now the curvature forms ¯Φa deﬁned in 2.3.4 are
horizontal with respect to the foliation F3. The Killing ﬁelds ξa transform according to
the adjoint representation of Sp(1), and the same is true of the associated triples ηa, dηa,
and Φa. For example, if h ∈Sp(1), we may write
4.2.1
h∗Φa =
X
b
habΦb,
a = 1, 2, 3,
where hab are components of the image of h in Sp(1)/Z2 ∼= SO(3). The 3-forms
24
4.2.2
Υ = η1 ∧η2 ∧η3,
Θ =
X
a
ηa ∧¯Φa =
X
a
ηa ∧dηa + 6Υ
have respective bidegrees (3, 0), (1, 2), and are clearly invariant. Their exterior derivatives
are
4.2.3
dΥ = η1 ∧η2 ∧¯Φ3 + η2 ∧η3 ∧¯Φ1 + η3 ∧η1 ∧¯Φ2,
dΘ = Ω+ 2dΥ,
where the 4-form Ωis deﬁned in section 2.3. In fact, Ωis the canonical 4-form determined
by the quaternionic structure of Proposition 1.2.4 of the subbundle H, and is the pullback
of the fundamental 4-form ˆΩon the quaternionic K¨ahler orbifold O (see section 2.2).
Theorem 4.1.2(i) implies that any harmonic p-form with p ≤2n + 1 on the com-
pact 3-Sasakian manifold S is 3-horizontal. Apply 4.1.1 so as to obtain Φa : Hp(S) →
Hp(S),
a = 1, 2, 3,
p ≤2n + 1, and 4.1.3 to get
4.2.4
(Iau)(X1, X2, . . ., Xp) = u(ΦaX1, ΦaX2, . . ., ΦaXp).
Now, using the basic identities of Proposition 1.2.4 we can generalize Proposition 4.1.4 to
get the following result due to Kuo [Kuo]:
Proposition 4.2.5: Let Ia : Hp(S) →Hp(S), a = 1, 2, 3, and p ≤2n + 1. Then
4.2.6
Ib ◦Ia = (−δab)pI +
X
c
(ǫabc)pIc.
In particular, when p is odd, {I1, I2, I3} deﬁnes an almost quaternionic structure on the
vector space Hp(S).
We are now ready to prove the main theorem (Vanishing Theorem) of this section:
Theorem 4.2.7: Let u ∈Hp(S), p ≤2n + 1.
(i) If p is odd then u ≡0.
(ii) If p is even then Iau = u for a = 1, 2, 3.
Proof: Let u ∈Hp(S). We shall in fact show that I1u = I2u irrespective of whether p
is even or odd; the result then follows from the identities 4.2.6 and symmetry between the
indices 1,2,3. By 4.2.1, we may choose an isometry h ∈Sp(1) so that h∗Φ1 = Φ2. Both u
and I1u are harmonic, so h∗u = u and
(I1u)(X1, . . ., Xp) = (h∗(I1u))(X1, . . ., Xp) = u((h∗Φ1)(X1), . . ., (h∗Φ1)(Xp)) =
= u(Φ2X1, . . . , Φ2Xp) = (I2u)(X1, . . . , Xp).
Corollary 4.2.8: Let (S, g) be a compact 3-Sasakian manifold of dimension 4n + 3.
Then the odd Betti numbers b2k+1 of S are all zero for 0 ≤k ≤n.
We should point out that Corollary 4.2.8 does not apply to compact Sasakian or
even Sasakian-Einstein manifolds. In [B-G 2] the authors construct examples of Sasakian-
Einstein manifolds with certain non-vanishing odd Betti numbers within the range given
25
in Corollary 4.2.8.
For example, in dimension 7 there are circle bundles over Fermat
hypersurfaces in CP3, as well as circle bundles over certain complete intersections that
admit Sasakian-Einstein structures and have b3̸ = 0. These are the only known examples
of Sasakian-Einstein manifolds which cannot admit any 3-Sasakian structure.
