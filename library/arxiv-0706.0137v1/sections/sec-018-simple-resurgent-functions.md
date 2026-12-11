---
doc_id: arxiv-0706.0137v1
doc_title: "Resurgent functions and splitting problems"
section_id: sec-018-simple-resurgent-functions
section_title: "Simple resurgent functions"
section_number: null
pages: 23-25
source_pdf: 0706.0137v1.pdf
source_sha256: 8cc1fa123896c2c9
toc_source: inferred
doc_brief: "Resurgent functions and splitting problems — The present text is an introduction to ´Ecalle’s theory of resurgent functions and alien calculus, in connection with problems of exponentially small"
---
Deﬁnition 6 Let ω ∈C. We say that a function ˆϕ, which is holomorphic in an open disc
D ⊂C to which ω is adherent, “has a simple singularity at ω” if there exist C ∈C and
ˆΦ(ζ), reg(ζ) ∈C{ζ} such that
ˆϕ(ζ) =
C
2πi(ζ −ω) + 1
2πi
ˆΦ(ζ −ω) log(ζ −ω) + reg(ζ −ω)
(27)
for all ζ ∈D with |ζ −ω| small enough. We then use the notation
singω ˆϕ = C δ + ˆΦ ∈C δ ⊕C{ζ}.
Obviously, a change of branch of the logarithm in (27) only results in the replacement
of reg(ζ) by another regular germ; the interesting part of the formula is the singularity encoded
by the “residuum” C and the “variation” ˆΦ which are unambiguously determined. For instance,
the variation (also called “the minor of the singularity of ˆϕ at ω”) can be written
ˆΦ(ζ) = ˆϕ(ω + ζ) −ˆϕ(ω + ζ e−2πi),
where it is understood that considering ω + ζ e−2πi means following the analytic continuation
of ˆϕ along the circular path t ∈[0, 1] 7→ω + ζ e−2πit (the analytic continuation exists when |ζ|
is small enough, since ˆΦ and reg are regular near the origin).
Any analytic function
∨Φ(ζ) which diﬀer from ˆϕ(ω + ζ) by a regular germ is called a “major”
of the singularity singω ˆϕ. Any major thus satisﬁes
sing0
∨Φ = singω ˆϕ,
ˆΦ(ζ) =
∨Φ(ζ) −
∨Φ(ζ e−2πi)
(the minor is the variation of any major). In fact, the singularity can be identiﬁed with an
equivalence class of majors modulo C{ζ}. This will be used as a way of generalising the previous
deﬁnition to deal with more complicated singularities in Section 3.
For any path γ issuing from 0 and lying in C \ 2πi Z, and for any ˆϕ ∈b
H(R), we denote
by contγ ˆϕ the branch of ˆϕ obtained by following the analytic continuation of ˆϕ along γ, which is
a function holomorphic at least in any open disc containing the extremity γ(1) of γ and avoiding
2πi Z. In particular, if ω ∈2πi Z satisﬁes |ω −γ(1)| < π, there is a disc D avoiding 2πi Z which
contains γ(1) and to which ω is adherent.
Deﬁnition 7 A “simple resurgent function” is any ˆχ = c δ + ˆϕ(ζ) ∈C δ ⊕b
H(R) such that, for
each ω ∈2πi Z and for each path γ which starts from 0, lies in C \ 2πi Z and has its extremity
in the disc of radius π centred at ω, the branch contγ ˆϕ has a simple singularity at ω.
One can check that the corresponding subspace of C δ ⊕b
H(R) is stable by convolution:
Proposition 5 The subspace RESsimp consisting of all simple resurgent functions is a subalge-
bra of the convolution algebra C δ ⊕b
H(R).
(This can be done with the help of the symmetrically contractile paths of Lemma 3; see the
arguments given in the proof of Lemma 4 below.)
As a consequence, the Borel transform ˆϕ of the solution of equation (8), which belongs
to b
H(R) according to Theorem 2, must be a simple resurgent function. Indeed, as indicated in
the proof of this theorem, ˆϕ can be expressed as a uniformly convergent series P
n≥1 ˆϕn, where
the functions ˆϕn ∈b
H(R) are deﬁned inductively by (23). It is essentially suﬃcient to check that
each ˆϕn belongs to RESsimp, and this is easily done by induction ( ˆϕ1 is meromorphic with simple
poles because E is; since ˆar ∈ζ2C{ζ} is entire, one can write ˆar = 1 ∗1 ∗ˆa′′
r with ˆa′′
r ∈RESsimp,
hence ˆϕn = E (1 ∗1 ∗ˆAn) with ˆAn ∈RESsimp by the inductive hypothesis; one concludes by
observing that the singularities of 1 ∗1 ∗ˆAn have no residuum and that their variations have
valuation at least 1 at the origin, while E(ζ) = −
1
ζ−ω + reg(ζ −ω)).
The Borel transform ˆψ of the solution of equation (21) is also a simple resurgent function,
because the space RESsimp enjoys stability properties similar to the properties of C δ ⊕b
H(R)
indicated in Propositions 1 and 2 of Section 1.4.
What we just deﬁned is the “convolutive model of the algebra of simple resurgent functions”.
The “formal model of the algebra of simple resurgent functions” ]
RESsimp is deﬁned as the
subalgebra of C ⊕˜H obtained by pulling back RESsimp by B. The formal solution ˜v = Id + ˜ψ of
Abel’s equation can thus be viewed as a simple resurgent change of variable which normalises f,
with ˜u = Id + ˜ϕ ∈Id + ]
RESsimp as inverse transformation.
