---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-033-tags-and-orientations
section_title: "Tags and orientations"
section_number: null
pages: 73-74
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
Tags and orientations
In this section I’ll describe an equivalence between my categories and the categories pre-
viously described for n = 2, in §6.1 and for n = 4, in §6.3. The description will also
encompass the equivalence described for n = 3 in §6.2; I’m doing these separately because
further complications arise when n is even.
The usual spider for Uq(sl2), the Temperley-Lieb category, has unoriented edges.
Similarly, Kim’s proposed spider for Uq(sl4) does not specify orientations on the ‘thick’
edges, that is, those edges labelled by 2. Moreover, as in Kuperberg’s Uq(sl3) spider, only
a subset of the edge labels I use appear; he only has edges labelled 1 and 2.
Nevertheless, those spiders are equivalent to the spiders described here. First, the
issue of the edge label 3 being disallowed is treated exactly as above in §6.2; we notice that
at n = 4, there are no vertices involving edges labelled 3, so we can remove any internal
3-edges by cancelling tags, and, at the cost of keeping track of a natural isomorphism,
remove external 3-edges too. There’s a second issue, however, caused by the unoriented
edges. The category equivalences we deﬁne will have to add and remove orientation data,
and tags.
1This picturesque description needs a patch for the identity 2-edge; there we create a pair of tags ﬁrst, so
we have something to chop off at either end.
68
Thus we deﬁne two functors, ι, which decorates spider diagrams with ‘complete
orientation data’, and π, which forgets orientations and tags (entirely for n = 2, and only
on the 2 edges for n = 4). The forgetful functor also ‘chops off’ any 3 edges (in the n = 4
case), just like the functor in §6.2. The decorating functor ι simply ﬁxes an up-to-isotopy
representative of a diagram, and orients each unoriented edge up the page, placing tags at
critical points of unoriented edges as follows:
ι
 
!
=
ι
 
!
=
.
It’s well deﬁned because opposite tags cancel. The composition π ◦ι is clearly the identity.
The other composition ι ◦π isn’t quite, but is natural isomorphic to the identity, via the tag
maps.
6.5
