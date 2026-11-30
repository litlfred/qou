---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-050-414-cluster-poisson-varieties-fg1
section_title: "Cluster Poisson varieties FG1"
section_number: 4.1.4
pages: 40-41
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Cluster Poisson varieties, also known as cluster X -varieties [FG03b], are geometric objects
which are in duality to cluster algebras of Fomin-Zelevinsky [FZ01].
We assign to a seed s a complex algebraic torus XΛ := Hom(Λ , C∗), called the seed
torus. A vector v∈ Λ gives rise to a function Xv on the torus obtained by evaluation
at v. A mutation in the direction of a vector ek gives rise to a birational isomorphism
µek :XΛ−→X Λ , obtained by specilalising q = 1 in (36). It acts on the function Xv by
µ∗
ek :Xv↦−→Xv(1 +Xek)−(ei,ek). (37)
The Poisson bracket is the quasiclassical limit of the commutator:
{Xv1,Xv2} := lim
q→1
[Xv1,Xv2]/2(q− 1) = (v1,v 2)Xv1Xv2.
Thus (37) is a Poisson map. An isomorphism of seeds leads to a Poisson isomorphism
of the seed tori. Compositions of seed mutations and seed isomorph isms are seed cluster
transformations. So a seed cluster transformation gives rise to a Poisson birational iso-
morphism of the seed tori. A seed cluster transformation s→ s acting trivially on the
functions Xv is a trivial seed cluster transformation . Consider all seeds obtained from a
given seed s by a sequence of mutations. We assign to these seeds their seed to rus, and
glue pairs of tori related by mutations into a space ~X by using birational isomorphisms
(37). Trivial seed cluster transformations give rise to automorph isms of ~X . Taking the
quotient of ~X by these automorphisms, we get a cluster Poisson variety X .6
Non-trivial cluster seed transformations s→ s lead to automorphisms of the X , which
form the cluster modular group . We will see such examples in Section 6.
6It could be a non-separated space rather then a variety.
40
A cluster Poisson variety is nothing else but a collection of seed tori XΛ glued via the
cluster transformations. The algebra of regular functions O(XΛ ) on a cluster torus is an
algebra of Laurent polynomials. So a cluster Poisson variety is descr ibed by a collection of
algebras of Laurent polynomials and birational automorphisms (37) providing the gluing
transformations. The algebra O(X ) of regular functions on a cluster Poisson variety X
can be identiﬁed with the subalgebra of the algebra O(XΛ ) consisting of the elements
which remains Laurent polynomials after any cluster transformatio n.
This suggests that one should think about the quantum torus algeb ra TΛ as of the
algebra of regular functions on a non-commutative quantum torus , and that these algebras
together with the mutation maps (36) should be thought of as a qua ntum cluster variety.
We deﬁne the algebra Oq(X ) of regular functions on a quantum cluster variety as the
subalgebra of the quantum torus algebra TΛ consisting of all elements which remain
Laurent polynomials after any quantum cluster transformation.
