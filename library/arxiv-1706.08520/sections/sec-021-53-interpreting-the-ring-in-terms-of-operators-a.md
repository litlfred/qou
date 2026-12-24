---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-021-53-interpreting-the-ring-in-terms-of-operators-a
section_title: "Interpreting the ring in terms of operators and amplitudes"
section_number: 5.3
pages: 44-45
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
We were able to completely solve the operator basis atn = 4 in section 5.2, by which we
mean that we found a set of generators, and understood the relations among them (or lack
of relations). This enables us to easily construct the independent polynomials—i.e. the
independent operators—F (4,k)
α in the basis (hereα labels the independent operators at the
givenn andk). Before proceeding to the more general case—where things get signiﬁcantly
more involved—let us use the relatively simple and concrete formulas of then = 4 case to
reﬂect on what this means.
The association of a polynomial equation in the momenta of the particles with a given
operator is exactly what one obtains when deriving the Feynman rule in momentum space
for an operator. That is, an operatorO(n,k)
α involvingn powers ofφ andk derivatives gives
rise to a momentum space Feynman ruleF (n,k)
α . For example, forn = 4 distinguishable
scalars the ring in eq. (5.18a) corresponds to operators as
sntm∈ C[s,t ] ⇔ ∂µ1...∂ µn∂ν1...∂ νmφ1∂µ1...∂ µnφ2∂ν1...∂ νmφ3φ4. (5.29)
– 42 –
...
An=
X
k,↵
O(n,k)
↵ +...
Figure 1 . Contact interaction contributions to then-point scattering amplitude from Feynman
diagrams associated with the operatorsO(n,k)
α .
Actually, to be precise, the above should have the derivatives traceless—such a construction
of operators is generally cumbersome, and this is one way in which the momentum space
picture is advantageous. Another advantage is in the permutation symmetry: elements
(st +su +tu)n(stu)m∈ C[e2,e 3] of eq. (5.22a) essentially correspond to the same type of
operator as above (with right number of derivatives, of course) but with the ﬂavor indices
dropped, all φi = φ. In this case, the operator may look simpler, but it is masking the
fact that one has to go through the exercise of symmetrization (taking all possible Wick
contractions) for any quantity computed.
The polynomialsF (n,k)
α form the Feynman rules. Consider then-point tree-level am-
plitude in the EFT of a real scalar ﬁeld. The operatorsO(n,k)
α contribute as contact inter-
actions, as depicted in Fig. 1. Further contributions involving propagators are indicated by
the +... in the ﬁgure.
More explicitly, we can write the generaln point, tree-level amplitude,An, as
An(p1,...,p n) =
∑
k
∑
α
cαF (n,k)
α (p1,...,p n) +... . (5.30)
The cα are the Wilson coeﬃcients of the operatorsO(n,k)
α in the Lagrangian. For example,
if we impose aZ2 symmetry φ→− φ (which eliminates theφ3 vertex), then = 4 point
amplitude only involves contact interactions at tree-level,
A4(p1,...,p 4) =
∑
n,m
cn,m(st +su +tu)n(stu)m. (5.31)
A well-known result is that unitarity and analyticity constrain the Wilson coeﬃcient associ-
ated to (∂φ)4 to be positive,c1,0> 0 [64]. This result is obtained in the forward scattering
regime wherest+su+tu→−s2 andstu→ 0. The structure of the operator basis in terms
of the twogenerators e2 =st +su +tu ande3 =stu suggestscn,0> 0 for alln≥ 1; indeed,
this is true [64].
