---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-037-front-matter-page-38
section_title: "Front matter (page 38)"
section_number: null
pages: 38-38
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
38 ALEXEI BORODIN
Theorem 4.4. For any doubly inﬁnite sequences {a[k],b [k]}k∈Z of admissible spe-
cializations of Λ and any c ∈ (0,π ), there exists a determinantal 14 point process on
Z × Z with the correlation kernel
Kσ,τ (x −y) =



1
2πi
eic
∫
e−ic
(
H(a(σ,τ ];ζ−1)H(b(σ,τ ];ζ)
)−1 dζ
ζx−y+1, σ ≤τ,
− 1
2πi
e−ic
∫
eic
H(a(τ,σ ];ζ−1)H(b(τ,σ ];ζ) dζ
ζx−y+1, σ >τ,
where the integrals are taken over positively oriented arch es of the unit circle.
Comments. 1. The equal time values of the kernel above are exactly those of t he
discrete sine kernel on Z; for any τ ∈ Z
Kτ,τ (x −y) = 1
2πi
eic
∫
e−ic
dζ
ζx−y+1 = eic(x−y) −e−ic(x−y)
2πi(x −y) = sin(c(x −y))
π(x −y) .
In this sense the kernels Kσ,τ (x −y) provide extensions of the discrete sine kernel.
2. The point processes in questions are clearly invariant with respec t to the shifts
of the space coordinate. If one wants the processes to be invaria nt with respect to
the time shifts as well, one has to take all specializations a[k] to be the same, and
all specializations b[k] to be the same.
3. Using Lemma 4.1 we can slightly relax the conditions on the specializat ions
a[k], b[k] by allowing the parameters αi to be equal to 1. (Recall that they are
required to be strictly less than 1 by the deﬁnition of admissible specia lizations.)
Taking trivial specializations a[k] and choosing b[k] so that H(b[k];u) = (1 −u)−1,
we obtain the kernel
Kσ,τ (x −y) =



1
2πi
eic
∫
e−ic
(1 −ζ)τ−σ dζ
ζx−y+1, σ ≤τ,
− 1
2πi
e−ic
∫
eic
(1 −ζ)τ−σ dζ
ζx−y+1, σ >τ,
which is the incomplete beta kernel of [OR1]. We will also see this kernel arising
in the bulk limit of the cylindric partitions in the subsequent sections.
4. The choice H(a[k];u) = H(b[k];u) = econstk·u yields the extension of the
discrete sine kernel obtained in [BO2, Theorem 4.2].
Proof. It suﬃces to prove the statement for the processes on {1,...,N } × Z and
ﬁnite sequences {a[k],b [k]}N
k=1 of admissible specializations. Indeed, then one can
just embed such processes in 2 Z×Z and take the limit as N → ∞ using Lemma 4.1.
In the ﬁnite N case we use Proposition 4.3 to construct a process on {1,..., 2N +
1} ×Z with extra 2(N + 1) specializationsa[N + 1],b [N + 1],...,a [2N + 1],b [2N + 1]
deﬁned by
a[N +k] = b[k], b [N +k] = a[k], k = 1,...,N,
H(a[2N + 1];u) = H(b[2N + 1];u) = eMu, M > 0.
14i.e., with determinantal correlation functions.
