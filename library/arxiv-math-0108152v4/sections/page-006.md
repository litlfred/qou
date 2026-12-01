---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-006
section_title: "Page 6"
section_number: null
pages: 6-6
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
6
P. P. BOALCH
For this we need to choose a branch of log(z) along d1 which we then extend in a positive
sense across Sect1, d2, Sect2, d3, . . . , Sect0 in turn. It will be convenient later (when A0
varies) to encode the (discrete) choice of initial sector Sect0 and branch of log(z) in terms
of the choice of a single point ep ∈f
∆∗of the universal cover of the punctured disc, lying
over Sect0.
Deﬁnition 5. Fix data (A0, z, ep) as above and suppose (P, A, s0) is a compatibly framed
connection with formal type A0.
• The canonical fundamental solution of A on the ith sector is the holomorphic map
Φi := Σi( bF)zΛeQ : Secti −→G
where zΛ uses the choice (determined by ep) of log(z) on Secti.
• The Stokes factors Ki (i = 1, . . . , #A) of A are deﬁned as follows. If Φi is continued
across the anti-Stokes ray di+1 then on Secti+1 we have: Ki+1 := Φ−1
i+1 ◦Φi for 1 ≤i <
#A and K1 := Φ−1
1
◦Φ#A ◦M−1
0 , where M0 := e2π√−1·Λ ∈T is the ‘formal monodromy’.
• The Stokes multipliers Si (i = 1, . . . , 2k −2) of A are
Si := Kil · · · K(i−1)l+1,
(1)
where l = #A/(2k −2). Equivalently if Φil is continued across dil+1, . . . , d(i+1)l and onto
Sect(i+1)l then: Φil = Φ(i+1)lSi+1 for i = 1, . . . , 2k −3, and Φil = ΦlS1M0 for i = 2k −2.
Note that the canonical solutions Φi are appropriately equivariant under change of
trivialisation, so are naturally identiﬁed with A-horizontal sections of P. It follows that
the Stokes factors and Stokes multipliers are constant (z-independent) elements of G.
Also, from the proof of Lemma 4, note that Si uniquely determines each Stokes factor
appearing in (1). In the appendix we will establish the basic lemma:
Lemma 6. Ki ∈Stodi(A0) and Sj ∈Stod(A0) where d = (d(j−1)l+1, . . . , djl).
It is immediate from Deﬁnition 5 and the last part of Theorem 1 that the Stokes
multipliers are independent of the trivialisation choice in Lemma 1, and so are well deﬁned
(group valued) functions on H(A0). The main result of this section is then:
Theorem 2. Fix the data (A0, z, ep) as above. Let U+ = Stod(A0) where d = (d1, . . . , dl)
is the ﬁrst half-period and let U−denote the opposite full unipotent subgroup of G. Then
the ‘irregular Riemann–Hilbert map’ taking the Stokes multipliers induces a bijection
H(A0)
∼
=
−→(U+ × U−)k−1;
[(P, A, s0)] 7−→(S1, . . . , S2k−2).
In particular H(A0) is isomorphic to a complex vector space of dimension (k −1) · (#R).
Proof.
For injectivity, suppose we have two compatibly framed meromorphic connec-
tions with bF1[A0] = As
1 and bF2[A0] = As
2 and having the same Stokes multipliers. There-
fore the Stokes factors are also equal and it follows immediately that Σi( bF2) ◦Σi( bF1)−1
has no monodromy around 0 and does not depend on i, and thereby deﬁnes a holomor-
phic map g : ∆∗→G. Thus on any sector g has asymptotic expansion bF2 ◦bF −1
1
and so
(by Riemann’s removable singularity theorem) we deduce the formal series bF2 ◦bF −1
1
is
