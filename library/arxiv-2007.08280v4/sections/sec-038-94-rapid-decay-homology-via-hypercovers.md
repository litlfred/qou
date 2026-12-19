---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-038-94-rapid-decay-homology-via-hypercovers
section_title: "Rapid decay homology via hypercovers"
section_number: 9.4
pages: 55-56
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
andf∈O (X) a regular function. We describeH rd
n (X,f ) viaC+(SmAﬀ/A1).
A simplicial or bisimplicial variety X•→X is called a hypercover ofX if
it is a hypercover for the h-topology. We do not go into detail s about this
topology, which is introduced and studied in [Voe96]. For ou r purposes it
suﬃces to remark that hypercovers are universal homological isomorphisms:
Hn(X an
• , Z)→ Hn(X an, Z) is an isomorphism and the same is true after
passing to any base change T → X an. The only examples that we are
going to need are open and closed covers, Section 10.3. We say that a
hypercover is smooth, proper and/or aﬃne, respectively, ifallXn are smooth,
proper and/or aﬃne. By resolution of singularities, every v ariety has an h-
cover by a smooth aﬃne variety. It is obtained as an open aﬃne c over of a
desingularisation. By applying the procedure of [Del74, Se ction 6.2.5], this
implies that every hypercover can be reﬁned by a smooth aﬃne h ypercover.
Lemma 9.10. LetX be a variety over k, and f∈O (X) a regular function.
Let X•→ X be a smooth aﬃne hypercover and C(X) the total complex of
X• in C+(SmAﬀ/Z). Then there is a natural isomorphism
H rd
n (X,f )∼=H rd
n (C(X)).
Proof. Let r∈ R. We put Tr(X) = f −1(Sr) with Sr ={z∈ C|ℜ (z)≥r}.
By Deﬁnition 6.1 and the comment below it, rapid decay homolo gy of X is
computed by
S∗(X an)/S∗(Tr(X))
for r big enough. We pass to the projective limit with respect to r. Note
that the projective limit is exact in this case because the ho mology groups
are ﬁnite dimensional. It preserves quasi-isomorphisms, i n particular the
limit complex
proj lim
r
S∗(X an)/S∗(Tr(X))
still computes rapid decay homology. Our task is to link it to Srd
∗ (X•,f •)
via a chain of quasi-isomorphisms.
Let again r∈ R. We put Tr(Xn) = f −1
n (Sr)⊂ X an
n where fn : Xn→
X→ A1 is the structure map of Xn. The hypercover X•→X is a universal
homological isomorphism, hence the base change Tr(X•)→ Tr(X) is also
a universal homological isomorphism. This implies that S∗(X an)/Tr(X) is
quasi-isomorphic to (the total complex of) S∗(X an
• )/S∗(Tr(X•)). By passing
to the limit, we deduce that
proj lim
r
S∗(X an)/S∗(Tr(X))← proj lim
r
S∗(X an
• )/S∗(Tr(X•))
is a quasi-isomorphism.
By [FJ20, Proposition 3.5.2] (see also Proposition 6.4) and the fact that
S∗(−) computes singular homology (see Theorem 1.4), we have for e ach n
and suﬃciently large r, a quasi-isomorphism
S∗(X an
n )/S∗(Tr(Xn))→S∗(B ¯Xn(Xn))/S∗(Tr(Xn))←Srd
∗ (Xn,fn).
56 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
We pass to the projective limit and then take total complexes . (Not the
other way around; r “big enough” may depend on n.) This induces quasi-
isomorphisms
proj limrS∗(B ¯X•(X•))/S∗(Tr(X•))
proj limrS∗(X an
• )/S∗(Tr(X•)) Srd
∗ (X•,f •)
We have completed our task. □
Remark 9.11. (1) The proof accomplishes more than was claimed: We
ﬁnd functorial chains of quasi-isomorphisms computing rap id decay
homology rather than simply an isomorphism on homology.
(2) The proof was written for the simplicial case, but the same argument
works for bisimplical hypercovers as used for Y in Section 10.3.
