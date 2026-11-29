---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-023-63-the-structure-of-singular-quotients
section_title: "The Structure of Singular Quotients"
section_number: 6.3
pages: 36-37
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
In this section we will describe a more general situation, when the zero-level set of
the 3-Sasakian moment map 6.1.1 is not necessarily smooth and the group action on the
level set is not necessarily locally free.
Let G be a Lie group acting smoothly and properly on a manifold S and let H ⊂G
be a subgroup. Using standard notation we will denote by SH ⊂S the set of points in S
where the stability group is exactly equal to H and by S(H) ⊂S the set of points with
stabilizer conjugate to H in G. It follows than that the normalizer N(H) of H in G acts
freely on S(H). Then we have the following theorem due to Dancer and Swann [D-Sw]:
Theorem 6.3.1: Let (S, g) be a 3-Sasakian manifold with a connected compact Lie group
G acting on S smoothly and properly by 3-Sasakian isometries. Let µS be the corre-
sponding 3-Sasakian moment map. Then the quotient µ−1
S (0)/G is a union of the smooth,
3-Sasakian manifolds (S(H) ∩µ−1
S (0))/G, where (H) runs over the conjugacy classes of
stabilizers of points in S.
Quite often S(H) does not meet the zero locus of the moment map. Then the stratum
(S(H) ∩µ−1
S (0))/G is empty.
Example 6.3.2: We start with the 3-Sasakian sphere S4n+3 in the notation of the previous
section. But now we consider a diﬀerent circle action U(1), namely
ϕp,q;m
t
(u) = (τ pu1, . . ., τ pum, τ qum+1, . . ., τ qun+1),
τ = e2πit,
u ∈S4n+3,
where 0 ≤m ≤n + 1 and p, q ∈Z. Let S(p, q; m) = S4n+3///U(1) be the quotient.
(i) First, let p, q be relatively prime positive integers bigger than 1 and 2 ≤m ≤n −1.
Then, the stratiﬁed manifold S(p, q; m) consists of 3 strata. The stratum of the highest
dimension corresponding to H = {id} is an open incomplete 3-Sasakian manifold. The
two strata of lower dimension are easily seen to be the homogeneous spaces: one with
H = Zq is the homogeneous 3-Sasakian space of SU(n + 1 −m) and the one with
H = Zp is the homogeneous 3-Sasakian space of SU(m).
In this case, S(p, q; m)
is actually a compact 3-Sasakian orbifold and the stratiﬁcation of Theorem 6.3.1
coincides with the orbifold stratiﬁcation.
(ii) Consider S(0, p; m), where p > 1 and 2 ≤m ≤n −1. There are two strata now: the
stratum of the highest dimension corresponds to H = Zp and the second stratum is
36
just the sphere S4m−1 with H = U(1). The space S(0, p; m) is not an orbifold but,
as pointed out in [D-Sw], it does have a length space structure.
(iii) Consider S(0, 1; n).
Here H is either U(1) or trivial but the set S4n+3
id
does not
meet the zero locus of the moment map.
Hence, there is only one stratum and
S(0, 1; n) = S4n−1.
(iv) Finally, consider S(0, 1; n −1). The stability group H is either U(1) or trivial. The
stratum corresponding to H = U(1) is the sphere S4n−5. We leave it as an exercise
to the reader to show that S(0, 1; n −1) is an orbifold and that it can be identiﬁed
with S4n−1/Z2, where (w1, ...., wn) ∈S4n−1, where Z2 acts on the last quaternionic
coordinate by multiplication by ±1.
