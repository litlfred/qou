---
doc_id: van-der-hoeven2006
doc_title: "Transseries and Real Diﬀerential Algebra"
section_id: sec-019-2-4-2-inﬁnitary-operators
section_title: "4. 2 Inﬁnitary operators"
section_number: 2
pages: 55-56
source_pdf: van-der-hoeven2006.pdf
source_sha256: f0ed93e43258b9b2
toc_source: inferred
doc_brief: "Transseries and Real Diﬀerential Algebra — 53 sections: Front matter; Foreword; Orderings"
---
The main idea behind strong linear algebra is to consider classical algebraic
structures with additional inﬁnitary summation operators P. These sum-
mation symbols are usually only partially deﬁned and they satisfy natural
axioms, which will be speciﬁed below for a few structures. Most abstract
nonsense properties for classical algebraic structures admit natural strong
analogues (see exercise 2. 20) .
A partial inﬁnitary operator on a set S is a partial map
Φ: P (κ; S) ⇀S,
where κ is an inﬁnite cardinal number and
P (κ; S) =
[
I ⊆κ
SI.
We call κ the maximal arity of the operator Φ. For our purposes, we may
usually take κ = ω, although higher arities can be considered [vdH97]. The
operator Φ: P(κ; S) ⇀S is said to be strongly commutative , if for all equiv-
alent families F and G in P (κ; S), we have F ∈dom Φ ⇔G ∈dom Φ and
F ∈dom Φ ⇒Φ(F) = Φ( G) .
It is convenient to extend commutative operators Φ to arbitrary families
F = ( fi) i∈I ∈SI of cardinality card I ⩽κ. This is done by taking a bijec-
tion ϕ: I →J with J ⊆κ and setting Φ( F) = Φ(( fϕ −1 ( j)) j∈J) , whenever
( fϕ −1 ( j)) j∈J ∈dom Φ. When extending Φ in this way, we notice that the
domain dom Φ of Φ really becomes a class (instead of a set) and that Φ is not
really a map anymore.
2. 4 Strong linear algebra
