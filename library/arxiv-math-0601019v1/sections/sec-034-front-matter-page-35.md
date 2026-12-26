---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-034-front-matter-page-35
section_title: "Front matter (page 35)"
section_number: null
pages: 35-35
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 35
For instance, one can take Bn’s to be growing boxes Bn = {(x,t ) : |t| ≤ n, |x| ≤ n}.
Clearly, 2X = lim
←−
2Bn, and we equip 2 X with the projective limit topology. In other
words, a sequence {Xn} ⊂ 2X converges toX ⊂ X if and only if for any m ≥ 1 there
exists M =M (m) such that for n>M we have Xn ∩ Bm =X ∩ Bm. It is easy to
see that the topology does not depend on the choice of Bn’s. Since projective limits
of compact topological spaces are compact, the space 2 X is compact with respect
to this topology.
A random point process on X is, by deﬁnition, a Borel probability measure on
2X.13 One way to construct random point processes on X is to provide a count-
able set X1,X 2,... of subsets of X and the set of positive weights w1,w 2,... ;
Prob{Xi} =wi, satisfying the normalization condition ∑
i≥1wi = 1.
The correlation functions ρn of a random point process on X are probabilities
for random subsets of X to contain a given ﬁnite set:
ρn(t1,x 1;... ;tn,xn) = Prob {X ⊂ X | {(τ1,x 1),..., (τn,xn)} ⊂ X}.
For a ﬁnite set B ⊂ X, the values of the correlation functions on B deﬁne the
projection of the measure on 2 X to 2B uniquely. Indeed, the two sets of 2 |B| − 1
numbers giving for any nontrivial subset B0 of B the probability that the intersection
of the random set X ⊂ X with B contains B0 or coincides with B0 are related
by a nondegenerate linear transformation obtained from the inclus ion-exclusion
principle. One set consists of the values of the correlation function s while the other
one consists of the weights of the subsets with respect to the pro jected measure on
2B. For example, for B = {b1,b 2} we have
Prob{X ∈ 2X |X ∩ B = {b1}} =ρ1(b1) −ρ2(b1,b 2),
Prob{X ∈ 2X |X ∩ B = {b2}} =ρ1(b2) −ρ2(b1,b 2),
Prob{X ∈ 2X |X ∩ B = {b1,b 2}} =ρ2(b1,b 2).
Lemma 4.1. Let P1, P2,... be a sequence of random point processes on Z2, and
assume that, as m → ∞ , all correlation functions of Pm converge pointwise: For
any n = 1, 2,... and any (τi,xi) ∈ Z2, i = 1,...,n , we have
lim
m→∞
ρn(τ1,x 1;... ;τn,xn | Pm) =: rn(τ1,x 1;... ;τn,xn).
Then there exists a unique random point process P on Z2 such that
rn(τ1,x 1;... ;τn,xn) = ρn(τ1,x 1;... ;τn,xn | P ).
Proof. The uniqueness of P was demonstrated above. The same argument shows
that for any ﬁnite set B, the set of possible values of the correlation functions of
a probability measure on 2 B is described by a ﬁnite list of linear inequalities. For
instance, in the case B = {b1,b 2} these inequalities are
Prob{∅} = 1 −ρ1(b1) −ρ1(b2) +ρ2(b1,b 2) ≥ 0,
Prob{b1} =ρ1(b1) −ρ2(b1,b 2) ≥ 0, Prob{b2} =ρ1(b2) −ρ2(b1,b 2) ≥ 0,
Prob{b1,b 2} =ρ2(b1,b 2) ≥ 0.
13In the conventional terminology, this is actually the deﬁni tion of a simple or multiplicity free
random point process. Since all our processes are multiplic ity free, the deﬁnition above is general
enough for our purposes.
