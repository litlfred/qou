---
doc_id: arxiv-1606.01978v2
doc_title: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 2-2
source_pdf: arxiv-1606.01978v2.pdf
source_sha256: 51cd3cea6735e04e
toc_source: outline
doc_brief: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES — Using the theory of PBW bases, one can realize the crystal B(∞ ) for any semisimple Lie algebra over C using Kostant"
---
The crystal B(∞) of a semisimple Lie algebra g over C is a combinatorial object
that contains a lot of information about g and its ﬁnite-dimensional representations.
Lusztig’s early construction of canonical basis can be inte rpreted as giving a number of
parameterizations of B(∞), one for each reduced expression for the longest element w0
in the Weyl group (see [ 15, Chapters 41 and 42] or [ 20]). In each of these realizations
at least one of the crystal operators is very simple, but othe rs may be complicated.
However, Lusztig explicitly describes how the realization s are related for reduced ex-
pressions that diﬀer by a braid move (see also Berenstein and Z elevinsky [ 1] for the
non-simply-laced cases). This gives a way to realize the who le crystal: an element is
a PBW monomial with respect to some chosen reduced expressio n. To apply a crystal
operator, modify the element via a sequence of braid moves un til that operator is simple,
then apply the operator, then modify it back.
This procedure is algorithmic, but can be complicated. In ty pe An there is a simpler
realization, using multisegments, where the crystal opera tors are given by a bracketing
rule. As discussed in [ 5], this is naturally identiﬁed with Lusztig’s crystal struc ture for
the reduced expression
w0 = (s1s2s3 · · · sn)(s1 · · ·sn−1) · · · (s1s2)s1.
Our main result is to generalize this by giving conditions on a reduced expression that
ensure Lusztig’s crystal structure is given by a similar rul e, and to describe the resulting
structure. For these words the crystal operators can be unde rstood by combining many
rank two calculations, and this combining is controlled by a bracketing procedure. There
is at least one such reduced expression in every type except p ossibly E8 and F4, and
we give detailed examples in the classical types. We do not co nsider type G2 simply
because the rank 2 calculation is more diﬃcult. The method in [5] does not generalize
easily outside of type An, and the proof here is quite diﬀerent.
Reineke [ 17] has also given explicit rules for calculating crystal oper ators on certain
PBW monomials/Kostant partitions, which he does by identif ying a Kostant partition
with an isomorphism class of quiver representation. Howeve r, our method works in
diﬀerent generality: Reineke requires the reduced expressi on to be adapted to some ori-
entation of the Dynkin diagram, while we require a “simply br aided” reduced expression
(see Deﬁnition 4.1). For example, the reduced expression we use for type Dn in §5.2
is not adapted to any orientation. Kwon [ 10] recently showed that Reineke’s structure
does come from a bracketing rules in some cases (type A when the orientation has a
single sink), and it would be interesting to compare that to t he construction here.
