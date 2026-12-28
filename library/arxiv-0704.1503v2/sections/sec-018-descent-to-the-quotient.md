---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-018-descent-to-the-quotient
section_title: "Descent to the quotient"
section_number: null
pages: 39-42
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
Descent to the quotient
Proposition 4.2.1. The functor dGT ′ descends from Tn to the quotient Symn, where we call it
simply dGT .
Proof. Read the following Lemmas 4.2.2, 4.2.3, 4.2.4, 4.2.5 and 4.2.6.
Lemma 4.2.2. We ﬁrst check the relation in Equation (2.2.4).
dGT ′



= dGT ′





= dGT ′



.
dGT ′



= dGT ′





= dGT ′



.
Proof. This is direct from the deﬁnitions in Equation (4.1.2), and using the fact that we can
straighten strands in the target category Symn−1.
Lemma 4.2.3. Next, the relations in Equation (2.2.5).
dGT ′


= dGT ′


.
dGT ′
 
!
= dGT ′
 
!
.
34
Proof.
dGT ′


= qn−a
+ (−1)a
= qn−a
+ (−1)a
= dGT ′


making use of the deﬁnitions in Equations (4.1.2) and (4.1.3), and the identity appearing in
Equation (2.2.5) for Symn−1, and
dGT ′
 
!
=
+ (−1)aq−a
=
+ (−1)aq−a
= dGT ′
 
!
.
Lemma 4.2.4. We check the ‘rotation relation’ from Equation (2.2.7) is in the kernel of dGT ′, which
of course implies the ‘2π rotation relation from Equations (2.2.3) is also in the kernel.
dGT ′






(4.2.1)
= (−1)c
+ (−1)aq−a
+ (−1)bq−a−b
= dGT ′



.
dGT ′






(4.2.2)
= (−1)cqb+c
+ (−1)aqc
+ (−1)b
= dGT ′



.
35
Proof. The statement of the lemma essentially contains the proof; we’ll spell out Equation
(4.2.1) in gory detail:
dGT ′






= dGT ′


◦

1c∗⊗dGT ′



⊗1c

◦

dGT ′


⊗1a⊗b⊗c

=

+

◦
◦
 
1c∗⊗
 
(−1)b
+ (−1)cq−c
+
+ (−1)aq−c−a
!
⊗1c
!
◦
◦

qc−n
+ qc

⊗1a⊗b⊗c

= (−1)c
+ (−1)aq−a
+ (−1)bq−a−b
= dGT ′



.
Going from the third last to the second last line, we simply throw out all non-composable
cross terms.
The next two lemmas are similarly direct.
Lemma 4.2.5.
dGT ′
 
!
=
+ (−1)aq−a
= (−1)(n+1)adGT ′
 
!
.
dGT ′
 
!
= qa
+ (−1)n+a
= (−1)(n+1)adGT ′
 
!
.
Lemma 4.2.6.
dGT ′



= dGT ′
 
!
,
dGT ′



= dGT ′
 
!
.
36
We can now give the
Proof of Proposition 3.6.1. Somewhat surprisingly, the fact that dGT ′ descends from Tn to
Symn implies that Rep′ : Tn →SFundRepUq(sln) also descends to Symn, simply because
the outer square of Equation (4.0.1) commutes, as pointed out in Proposition 4.1.1.
