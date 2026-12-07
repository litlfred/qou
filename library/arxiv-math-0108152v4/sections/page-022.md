---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-022
section_title: "Page 22"
section_number: null
pages: 22-22
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
22
P. P. BOALCH
Proof.
Choose any holomorphic map eF : eS →G asymptotic to bF at 0 and such that
F[A0] = A (using multisummation for example—the hypotheses imply eS has opening
< π/(k −1)). Then (as in the uniqueness part above) there exists a constant C ∈G
such that F = eFzΛeQCe−Qz−Λ in S ∩eS. Thus eFzΛeQCe−Qz−Λ is the analytic continu-
ation of F to eS. Now since eF −1F is asymptotic to 1 at 0 in S ∩eS, Lemma 22 implies
C ∈U+, where the root ordering is determined by any θ in S ∩eS. But since eS contains
no Stokes directions, Lemma 22 implies zΛeQCe−Qz−Λ is asymptotic to 1 at 0 in all of
eS. In turn it follows that the analytic continuation of F is asymptotic to bF on all S∪eS. □
Finally the last statement of Theorem 1 is immediate either from the morphism prop-
erties of multisummation, or from uniqueness.
□
Proof (of Lemma 6). To see Sj ∈Stod(A0) recall from Lemma 4 that Stod(A0) = U+
where the root order is determined by the bisecting direction θ(d) of d. Now observe
d
Sect(j−1)l ∩d
Sectjl contains θ(d) and so by Theorem 1 (if j̸ = 1) zΛeQSje−Qz−Λ =
Σjl( bF)−1Σ(j−1)l( bF) is asymptotic to 1 along θ(d). Thus Lemma 22 implies Sj ∈Stod(A0).
(For j = 1 the argument is the same once the change in branch of log(z) is accounted
for.) In turn to see Ki ∈Stodi(A0) simply observe Stodi(A0) = Stod(A0) ∩Stod′(A0)
(where d = (di, . . . , di+l−1) and d′ = (di−l+1, . . . , di) are the two half-periods ending on
di), and that the above argument implies Ki is in this intersection, since Σi( bF)−1Σi−1( bF)
is asymptotic to 1 along both θ(d) and θ(d′).
□
Now we will establish the surjectivity of the irregular Riemann–Hilbert map in Theorem
2. Fix a formal type A0 and let A be the corresponding set of anti-Stokes directions. Also
ﬁx a choice of initial sector and branch of log(z) as in Section 2. Now choose arbitrarily
a Stokes factor Kd ∈Stod(A0) for each d ∈A.
Theorem 5. There exists a meromorphic connection A on the trivial principal G-bundle
over ∆having formal type A0 and Stokes factors {Kd}.
Proof.
(This is an adaptation of [5] Section 9.7, except we replace the key step with
a ∂-problem, as was suggested by Malgrange [27] and ﬂeshed out in [3] Section 4.4.)
First we remark that it is suﬃcient to construct A only in a neighbourhood of the origin
because any such connection is gauge equivalent to a connection deﬁned over the whole
disc. (One may prove this as follows: Given A over ∆ǫ := {z
 |z| ≤ǫ}, choose any
holomorphic connection A1 on G × ∆∗with the same monodromy as A around 0. The
ratio Φ1 · Φ−1 of corresponding fundamental solutions then deﬁnes a holomorphic map
from ∆∗
ǫ to G which we use as a clutching function to deﬁne a principal G-bundle P over
∆. The connections A, A1 deﬁne a single meromorphic connection on P. Moreover P is
trivial since all G-bundles over a disk are—cf. [16] p.370.)
Now choose j such that Kdj̸ = 1. By induction on the number of non-trivial Stokes
factors we may assume there is a connection B having Stokes factor Kd for each d̸ = dj
but having Stokes factor 1 ∈Stodj(A0) along dj. Write K = Kdj for simplicity and let
