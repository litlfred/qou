---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-049-12-conclusion
section_title: "Conclusion"
section_number: 12
pages: 68-70
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
Fres´ an and Jossen develop a fully ﬂedged theory of exponential motives
in [FJ20]. It behaves very much like the theory of ordinary No ri motives.
In particular, there is a so-called “basic lemma” for aﬃne pa irs (X,Y,f ).
We refer to their book for further details. We denote by Pmot(k) the set of
periods of eﬀective exponential motives.
EXPONENTIAL PERIODS AND O-MINIMALITY 69
Proposition 12.1. The periods of eﬀective exponential motives are expo-
nential periods in the sense of Deﬁnition 6.10 for a tuple (X,Y,f,n ) withX
smooth,Y a strict normal crossings divisor and n = dimX. In other words,
Pmot(k)⊂P log(k).
Proof. By [FJ20, Theorem 4.3.2] (and its proof, in particular [FJ20 , Propo-
sition 4.3.7]) every eﬀective exponential motive M is a subquotient of some
exponential motive of the form Hn(X,Y,f ) for an aﬃne k-variety X, a
closed subvarietyY⊂X and a regular function f∈O (X). Without loss of
generality,Y can be chosen to contain all singularities of X, so that X /integerdivideY
is smooth. Hence the periods of M are also periods of Hn(X,Y,f ).
There is a blow-up π : ˜X→ X such that ˜X is smooth and ˜Y = π−1(Y )
is a simple normal crossings divisor. Note that excision hol ds for rapid
decay homology because it holds for singular homology. Hence we obtain an
isomorphism
H rd
n ( ˜X, ˜Y,f )∼=H rd
n (X,Y,f ).
This isomorphism lifts to an isomorphism of motives. Hence t hey have the
same periods. □
Remark 12.2. We proved an even stronger result in Proposition 11.1: all
exponential periods are even realised as cohomological exp onential periods
of log-pairs with X smooth and aﬃne .
Proposition 12.3. Periods of complexes of smooth aﬃne varieties are pe-
riods of eﬀective exponential Nori motives, i.e.,
PSmAﬀ (k)⊂P mot(k).
Proof. The argument is the same as in the case of ordinary Nori motive s,
see [HMS17, Theorem 11.4.2]. We give a sketch of the proof.
By [FJ20, Corollary 3.3.3], we may choose a good ﬁltrationF0X⊂F1X⊂
...F nX =X of an aﬃne varietyX, i.e., one where in every step the relative
homology is concentrated in a single degree equal to the dime nsion. By
[FJ20, Lemma 4.3.10] the exponential motives Hn(X,f ) for n≥ 0 of X are
computed as the homology of the complex of exponential Nori m otives
··· Hi+1(Fi+1X,FiX,f )→Hi(FiX,Fi−1X,f )→··· .
Given a complex X• of aﬃne varieties, we may choose compatible good
ﬁltrations on all entries of the complex. The exponential mo tives of X•
are deﬁned as the homology of the total complex of the double c omplex
Hi(FiXj,Fi−1Xj,fj). This is compatible with the period computation, hence
we have identiﬁed the periods of X• with the periods of exponential mo-
tives. □
Theorem 12.4. Letk⊂ C be a ﬁeld, k0 =k∩ R, and assume that k/k0 is
algebraic. Then the following subsets of C agree:
(1)Pnv(k), i.e., naive exponential periods over k;
(2)Pgnv(k), i.e., generalised naive exponential periods over k;
(3)Pabs(k), i.e., absolutely convergent exponential periods over k;
(4)Pmot(k), i.e., periods of all eﬀective exponential motives over k;
70 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
(5)Pcoh(k), i.e., the set of periods of all (X,Y,f,n ) with X a k-variety,
Y⊂X a subvariety, f∈O (X), and n∈ N0;
(6)Plog(k), i.e., periods of all tuples (X,Y,f,n ) with (X,Y ) a log pair,
f∈O (X), and n∈ N0;
(7)PSmAﬀ (k), i.e., periods of all tuples (X•,f •,n ) for complexes (X•,f •)∈
C−(SmAﬀ/A1) and n∈ N0.
Moreover, the real and imaginary part of these numbers are up to sign vol-
umes of bounded deﬁnable sets for the o-minimal structure Rsin,exp,k0 gener-
ated by exp, sin|[0,1] and with paramaters in k0, see Deﬁnition 2.13.
Proof. The statement on volumes of deﬁnable sets is Theorem 5.13.
The following diagram shows all the inclusions that we have p roved be-
tween the sets listed above.
Vol
Pnv Pgnv Pabs
Plog Pcoh PSmAﬀ
Pmot
Theorem 5.13
Lemma 5.5
Proposition 11.1
Corollary 5.21
Proposition 10.1
triv Rmk
9.14
Proposition 12.3Proposition 12.1
Therefore we have equality everywhere. □
