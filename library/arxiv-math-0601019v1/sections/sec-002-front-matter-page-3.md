---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-002-front-matter-page-3
section_title: "Front matter (page 3)"
section_number: null
pages: 3-3
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 3
This family includes two previously obtained in [OR1] and [BO2] extension s as
special cases. Such abundance of two-dimensional extensions is r ather unexpected:
In all previously known examples, probabilistic models yielded only one e xtension
per model, and for most one-dimensional determinantal point proc esses no more
than one extension is known.
The second application is a computation of the correlation functions and their
bulk scaling limits for a measure on (ordinary) partitions introduced in [NO] in
connection with certain supersymmetric gauge theories.
Let us describe our results in more detail.
The periodic Schur process depends on a natural number N (the period), a
parameter t, |t|< 1, and 2N specializations a[1],b [1],...,a [N ],b [N ] of the algebra
Λ of symmetric functions. 3 The process lives on periodic sequences of 2 N partitions
λ(N ) =λ(0) ⊃µ(1) ⊂λ(1) ⊃ · · · ⊂ λ(N−1) ⊃µ(N ) ⊂λ(N ) =λ(0),
and it assigns to such a sequence the weight proportional to
t|λ(0)|sλ(0)/µ(1) (a[1])sλ(1)/µ(1) (b[1]) · · ·sλ(N −1)/µ(N ) (a[N ])sλ(N )/µ(N ) (b[N ]).
Here sλ/µ’s are the skew Schur functions. The proportionality coeﬃcient (wh ich
we explicitly compute) is chosen so that the sum of all weights is equal to 1. The
weights can be viewed either as complex numbers or as formal series in Λ⊗2N [t].
Whent = 0 the partition λ(0) =λ(N ) must be empty in order for the sequence to
have a nonzero weight, and the periodic Schur process turns into t he conventional
Schur process of [OR1]. On the other hand, if all the specializations a[k],b [k] are
trivial, the periodic Schur process turns into the uniform measure o n partitions,
which assigns to a partition λ the weight proportional to t|λ|.
Denote by Z′ the set Z+ 1
2 . To any sequence of partitions as above it is convenient
to associate a point conﬁguration (subset) in {1,...,N } × Z′ = Z′ ⊔... ⊔ Z′ given
by {
λ(1)
i −i + 1
2
}
i≥1 ⊔... ⊔
{
λ(N )
i −i + 1
2
}
i≥1.
This set determines the sequence ( λ(1),...,λ (N )) uniquely.
Correlation functions are deﬁned as probabilities, with respect to t he periodic
Schur process, 4 that this random point conﬁguration contains a ﬁxed ﬁnite set of
points:
ρn(τ1,x 1,...,τ n,xn) = Prob
{
xj ∈
{
λ(τj )
i −i + 1
2
}
i≥1 |j = 1,...,n
}
.
It turns out that the algebraic structure of the correlation func tions substantially
simpliﬁes if one considers a modiﬁcation of the periodic Schur process which we call
the shift-mixed periodic Schur process. It can be viewed as the product measure o f
the periodic Schur process and a measure on Z given by
Prob{S} = const ·zSt
S2
2 , S ∈ Z, z ∈ C,
3A specialization of Λ is an algebra homomorphism of Λ to C.
4One should remember that these “probabilities” do not have t o be positive and, moreover,
may be just formal series of symmetric functions.
