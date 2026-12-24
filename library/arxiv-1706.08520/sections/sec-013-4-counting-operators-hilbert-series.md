---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-013-4-counting-operators-hilbert-series
section_title: "Counting operators: Hilbert series"
section_number: 4
pages: 25-26
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
We now proceed to building the Hilbert series as a partition function on the operator basis
K. As discussed in the Section 2, the essential idea is to consider the enlarged operator
– 23 –
spaceJ and select outK⊂J .J is built from tensor products of single particle modules
RΦi. In the special case that theRΦi are representations of the conformal group, thenJ
itself forms a (reducible) representation of the conformal group; decomposingJ back into
conformal irreps, we identifyK as the scalar primaries.
To explicitly obtain the Hilbert series, we associate charactersχΦi(q,x ) to the RΦi,
allowing us to deﬁne a generating function forJ. The piece corresponding toK is then
selected using character orthogonality, such that we ultimately arrive at a matrix integral
expression for the Hilbert series.
We stress that the reduction fromJ toK can also be addressed without recourse to
conformal representation theory. We will show in sec. 7.2 how the cohomological nature of
the IBP redundancy allows us to obtain the Hilbert series using the language of diﬀerential
forms.
WebeginbyderivinganexplicitintegralexpressionfortheHilbertseriesforarealscalar
inddimensions. Alongtheway, weshowhowthephysicalpartitionfunctioncanbeobtained
rather simply from our formalism. We next present the straightforward generalization to
multiple ﬁelds and possible internal gauge and global symmetries. It is then explained how
to include parity if one wishes to consider parity invariant EFTs; this will prove useful for
the study of the real scalar ﬁeld presented in section 5. Some of the derivation and details
in these ﬁrst sections are rather technical and bear little weight on practical computations
of H. For this reason we give a summary of the main expression for the Hilbert series in
section 4.4, emphasizing its basic ingredients.
