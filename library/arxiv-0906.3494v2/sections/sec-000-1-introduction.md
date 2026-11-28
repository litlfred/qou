---
doc_id: arxiv-0906.3494v2
doc_title: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-2
source_pdf: 0906.3494v2.pdf
source_sha256: 293479db6f86a30f
toc_source: outline
doc_brief: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II — In this sequel we extend the derivation of the third order helicity to magnetic ﬁelds supported on unlinked domains in 3-space."
---
In the recent work [21] the author derived a new formula for the third order helicity
H123(B; T ) of a volume preserving vector ﬁeld B supported on invariant unlinked domains
∪iTi in the 3-sphere S3. Here by unlinked we understand disjoint compact handlebodies with
smooth boundary such that every pair of 1-cycles in H1(Ti) and H1(Tj), i̸ = j has a linking
number zero, Figures 1 and 2 show examples of such domains. Note that it is a much weaker
property as unlinked in the standard sense of the word (see e.g. [34]).
A purpose of this sequel is to derive a formula for H123(B; T ) for domains ∪iTi of the
3-space R3, Theorem 2.2(i), as this setting is more natural from perspective of applications
to ﬂuid dynamics [35]. The main theorems can be considered as an extension of Laurence
and Stredulinsky results from [25, 26] to vector ﬁelds supported on invariant unlinked han-
dlebodies in R3. It may seem at ﬁrst like a minor improvement since S3 = R3 ∪{∞}, and
one could simply “pull-back” the formula obtained in [21] to R3. However, the new formula
obtained here is qualitatively diﬀerent, it involves familiar Green forms {ω1,2, ω2,3, ω3,1} rep-
resenting generators of the cohomology ring of the conﬁguration space Conf3(R3) of three
points in R3. It also allows us to derive an L2-energy bound for B (Theorem 2.8) which
involves the ﬂat geometry rather than the spherical geometry, as in [21]. In our Key Lemma,
we obtain an integral for the ¯µ123-invariant of 3-component Borromean links in R3, i.e. links
with vanishing pairwise linking numbers. Note that the Borromean links are also known as
homotopy Brunnian [22, 23].
Helicity invariants measure topological complexity of the ﬂow and are relevant in the
context of e.g. plasma physics where B is a magnetic ﬁeld frozen in the velocity ﬁeld of
plasma [35, 10, 31]. Most known helicity invariants, such as Woltjer’s helicity [2] or higher
Date: October 24, 2018.
2000 Mathematics Subject Classiﬁcation. Primary: 76W05, 57M25, Secondary: 58F18, 58A10.
Key words and phrases. 3rd order helicity, Milnor ¯µ-invariants, link maps, magnetic ﬁelds.
∗The author acknowledges the support of DARPA #FA9550-08-1-0386.
1
2
R. KOMENDARCZYK
helicities introduced in [7, 39] are vector ﬁeld analogs of Milnor linking numbers [29, 30]. All
of them, with an exception of Woltjer’s helicity, are deﬁned under restrictive assumptions
either on the vector ﬁeld B or its domain. The reader should consult [3, 19, 10] for background
material on helicity invariants and more speciﬁcally to Open Problem 7.18 posed by Arnold
and Khesin in [3, p. 176] which asks to what extent these restrictive assumptions can be
removed (see Remark 2.7). In physics, helicity invariants ﬁnd a direct application in the
phenomena of magnetic relaxation. An interested reader will ﬁnd a thorough exposition
of the subject in the work of Moﬀatt [31]. Speciﬁcally, Moﬀatt discusses why Borromean
conﬁgurations of invariant tubes are relevant for the magnetic relaxation process. In short,
if we minimize energy subject to keeping Woltjer’s helicity constant, as Woltjer did in 1958
[43], we obtain a “force-free” ﬁeld (i.e. the Beltrami ﬁeld). However, this ﬁeld is not in fact
realized under natural evolution, because its helicity is not the only invariant. Therefore, a
construction of higher helicities may contribute to a better understanding of nature of the
energy minimizers. The author is not aware however if Borromean conﬁgurations have been
observed in dynamical systems occurring in nature such as the magnetic ﬁelds on the Sun.
Throughout the article we use the convenient language of diﬀerential forms. In Section
1 we state our main results Theorem 2.2 and Theorem 2.8 together with the necessary
background. Section 2 is devoted to proofs of main theorems which use an integral formula
for ¯µ123-invariant of 3-component Borromean links in R3, this formula is stated in Key Lemma
of the paper. A self contained exposition of all necessary background for Key Lemma and
its proof are presented in Section 4 and the appendix.
Acknowledgments: I wish to thank Professor Fred Cohen for constant support and for teach-
ing me about conﬁguration spaces, I am equally grateful to Professor Paul Melvin for con-
versations about ¯µ-invariants.
