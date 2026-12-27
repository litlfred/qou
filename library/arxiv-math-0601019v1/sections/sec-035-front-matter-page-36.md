---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-035-front-matter-page-36
section_title: "Front matter (page 36)"
section_number: null
pages: 36-36
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
36 ALEXEI BORODIN
Clearly, these inequalities are preserved under limit transitions. Hen ce, for any
of the ﬁnite sets Bm used above there exists a unique probability measure Pm on
2Bm such that its correlation functions coincide with the restrictions of the limit
functions rn to Bm. Moreover, these measures are consistent: for m1 > m2 the
projection of the measure Pm1 on 2Bm1 to 2Bm2 coincides with Pm2. (Indeed, both
these measures have the same correlation functions rn|Bm2 .) Since 2 X = lim
←−
2Bm,
we can take P = lim
←−
Pm. □
Observe that all that was said above is not speciﬁc to the set X = Z2 and applies
equally well to any discrete countable set X. In particular, we will consider random
point processes on XN := {1,...,N } × Z below. Since XN ⊂ X, a random point
process on XN may also be viewed as a process on X whose point conﬁgurations
are contained in XN almost surely.
Let us now return to the periodic Schur process. So far we have no t discussed
the positivity of the weights which we used to deﬁne the process. On e way (but
not the only way, see e.g. §8 below) to guarantee the nonnegativity of the weights
W(λ,µ ) introduced in the beginning of §1 is to take t > 0 and to demand that
all the specializations of the skew Schur functions are nonnegative . The following
classical result is useful.
Due to the Jacobi-Trudi formula
sλ/µ = det[hλi−i−µj +j]r
i,j=1, r ≥ max{ℓ(λ),ℓ (µ)},
see [Macd, §I (5.4)], we need to guarantee the nonnegativity of the determinan ts in
the right-hand side (here hn’s are the complete homogeneous symmetric functions).
Recall that a sequence {cn}∞
n=0 is called totally positive if all minors of the matrix
[ci−j]i,j≥0 are nonnegative. Here all c−k fork> 0 are assumed to be equal to zero.
We will only consider totally positive sequences with c0 = 1; clearly, multiplication
of all members of a sequence by the same positive number does not a ﬀect total
positivity.
The following statement was independently proved by Aissen-Edrei- Schoenberg-
Whitney in 1951 [AESW], [Ed], and by Thoma in 1964 [Th]. An excellent expos ition
of deep relations of this result to representation theory of the inﬁ nite symmetric
group can be found in Kerov’s book [Ke].
Theorem 4.2. A sequence {cn}∞
n=0, c0 = 1 , is totally positive if and only if its
generating series has the form
∞∑
n=0
cnun =eγu
∏
i≥1(1 +βiu)∏
i≥1(1 −αiu) =:TPα,β,γ (u)
for certain nonnegative parameters {αi}, {βi} and γ such that ∑
i(αi +βi)< ∞.
Equivalently, an algebra homomorphism φ : Λ → C takes nonnegative values on
all skew Schur functions if and only if the sequence {φ(hn)}n≥0 is totally positive,
that is, ∑
n≥0
φ(hn)un =TPα,β,γ (u)
for a suitable choice of parameters (α,β,γ ).
