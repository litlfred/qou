---
doc_id: arxiv-1102.4148v4
doc_title: "On cluster theory and quantum dilogarithm identities"
section_id: sec-001-2-sketch-of-proof-of-reinekes-theorem
section_title: "Sketch of proof of Reineke's theorem"
section_number: 2
pages: 8-10
source_pdf: arxiv-1102.4148v4.pdf
source_sha256: 9ea5263756e61a42
toc_source: outline
doc_brief: "On cluster theory and quantum dilogarithm identities — These are expanded notes from three survey lectures given at the 14th In- ternational Conference on Representations of Algebras (IC RA XIV) held"
---
Let us ﬁx a discrete stability condition Z : K0(mod kQ)→ C. Since Q is a Dynkin
quiver, its representation theory is ‘independent of k’. In particular, the stability
function Z is discrete for any choice of k and the dimension vectors of the stable
objects do not depend on k. So the product (1.4) is independent of k.
Now notice that the coeﬃcients of the series EQ,Z in (1.4) lie in the subring R
of Q(q1/ 2) obtained from the polynomial ring Q[q1/ 2] by inverting q1/ 2 and all the
polynomials ql− 1, l≥ 1. Thus, in order to prove that EQ,Z is independent of Z,
it suﬃces to show that its image under specializing q to any prime power pm is
independent of Z.
On cluster theory and quantum dilogarithm identities 9
So let us assume now that q is a prime power pm and that k is a ﬁnite ﬁeld with
q elements. Let A be the category of ﬁnite-dimensional kQ-modules. We consider
the completed (non twisted, opposite) Ringel-Hall algebra ˆH(A): its elements are
formal series with rational coeﬃcients
∑
[A]
aM [M ] ,
where the sum is taken over the set [ A] of isomorphism classes [ M ] of k-ﬁnite-
dimensional right kQ-modules M . The product of ˆH(A) is the continuous bilinear
map determined by
[L][M ] =
∑
cN
LM [N ] ,
where cN
LM is the number of submodules L′ of N which are isomorphic to L and
such that N/L′ is isomorphic to M .
By King’s Proposition 1.4, each kQ-module M admits a unique HN-ﬁltration
with semistable subquotients of strictly decreasing phase. In the R ingel-Hall alge-
bra, this translates into the identity
∑
[A]
[M ] =
↷∏
µ decreasing
∑
[Aµ ]
[L] , (2.1)
where the sum on the left is taken over all isomorphism classes, the p roduct on
the right over the possible (rational) phases in decreasing order an d each factor
is the sum over the isomorphism classes of semi-stable modules L with phase µ.
This identity shows that the product on the right hand side is in fact in dependent
of the choice of Z. It remains to ‘transport’ this identity from the Hall algebra to
our algebra of non commutative power series. For this, we deﬁne ˆAQ, spec to be the
algebra obtained by specializing q = pm in the subring of ˆAQ formed by the series
with coeﬃcients in the ring R deﬁned above and we deﬁne the integration map
∫
: ˆH(A)→ ˆAQ, spec
to be the continuous Q-linear map which takes the class [ M ] of a module to
q1/ 2⟨dim M, dim M⟩ ydim M
| Aut(M )| ,
where| Aut(M )| is the order of the automorphism group of M , the notation dim M
denotes the class of M in K0(A) and the form ⟨,⟩ is the Euler form deﬁned by
⟨dim L, dim M⟩ = dim Hom(L, M)− dim Ext1(L, M).
Lemma 2.1. The integration map is an algebra homomorphism.
10 Bernhard Keller
For a proof, see for example Lemma 1.7 of [60] or Lemma 6.1 of [56]. One easily
computes that if M is a module with End(M ) = k, then we have
∫ ∑
[M n] = E(ydim M ).
Hence if we apply the integration map to the identity (2.1) and use the fact that
all objects of Aµ are sums of a unique stable object, we ﬁnd the equality
∫ ∑
[A]
[L] =
↷∏
Mstable
E(ydim M ) ,
where the factors on the right appear in the order of decreasing p hase. This
equality clearly shows that the right hand side does not depend on th e choice of
