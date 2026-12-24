---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-010-front-matter-page-11
section_title: "Front matter (page 11)"
section_number: null
pages: 11-11
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 11
We will use the term periodic Schur process for this measure.
It is clear that without loss of generality we may consider only the dist ribution
ofλ’s. Indeed, by making some of the specializations a[k],b [k] trivial 9 we can force
any given µ(· ) to coincide with a neighboring λ(· ).
The periodic Schur process as deﬁned above is not symmetric with re spect to the
circular shifts λ(k) ↦→λ(k+l mod N ). This lack of symmetry can be easily repaired.
Introduce new specializations ~a[m],~b[m] of Λ by assigning the following values to
the power sums:
~ak[m] := s−kmak[m], ~bk[m] := skmbk[m],
where sN =t. Then we obtain
W(λ,µ ) = s|λ(1)|+|λ(2)|+···+|λ(N )|
×sλ(0)/µ(1)(~a[1])sλ(1)/µ(1) (~b[1]) · · ·sλ(N −1)/µ(N ) (~a[N ])sλ(N )/µ(N ) (~b[N ]),
and this expression already possesses the rotational symmetry. The index m of
~a[m] and ~b[m] can now be viewed as an element of Z/NZ. We will use both this
form of the measure and the initial non-symmetric one.
When all the specializations are trivial the measure concentrates o n the sequences
with coinciding terms: all λ’s andµ’s become equal. The resulting distribution on
one copy of Y is the so–called uniform measure: W( λ) = t|λ|. This observation
shows, in particular, that if one sets t = 1 then the partition function may become
inﬁnite.
Ift = 0 then λ(0) =λ(N ) must be empty, and the periodic Schur process coincides
with the conventional Schur process introduced in [OR1], see also [BR ].
In general, the periodic Schur process may be viewed as the conven tional Schur
process on Y started at the uniform distribution instead of the empty partition,
and conditioned to yield periodic trajectories.
When the period N is equal to 2, the periodic Schur process can be viewed as
an analog of the Schur measure of [O1] for the universal characte rs of the unitary
groups (see [Ko] for details on universal characters):
∑
µ(1),µ(2)∈Y
W(λ(1),λ (2);µ(1),µ (2)) = S[λ(1),λ(2)′](a[1],b [1]−)S[λ(1),λ(2) ′](a[2]−,b [2]).
Here the superscript “ −” in a specialization c stands for the change of signs of all
the power sums: pk(c−) := −pk(c).
Introduce the notation
Ak :=
N∑
m=1
ak[m], B k :=
N∑
m=1
bk[m].
9The trivial specialization of Λ is characterized by the fact that all power sums pk, k ≥ 1,
specialize to zero.
