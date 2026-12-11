---
doc_id: arxiv-1604.08304v4
doc_title: "STOCHASTIC R MATRIX FOR Uq(A(1) n )"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-2
source_pdf: arxiv-1604.08304v4.pdf
source_sha256: cd1ce8a4348f752c
toc_source: outline
---
Quantum groups and theory of quantum integrable systems provid e eﬃcient algebraic and analytic
tools to evaluate non-equilibrium characteristics in stochastic proc esses in statistical mechanics. See for
example [12, 28, 24, 27, 32, 8, 5, 7, 6] and references therein. Ty pically in such an approach, one sets up a
row transfer matrix or its derivative as in usual vertex or spin chain models [1], and seeks the situation that
admits an interpretation as a Markov matrix of a certain dynamical s ystem on a one-dimensional chain.
It leads to a postulate more stringent than the models in the equilibriu m setting. Namely, the transfer
matrix or its derivative must have non-negative oﬀ-diagonal elemen ts and they should further satisfy a
certain sum-to-unity or sum-to-zero conditions assuring the tot al probability conservation depending on
whether the time evolution is discrete or continuous, respectively.
One may try to modify a given transfer matrix so as to ﬁt them, but d oing so indiscreetly leads to a loss
of the essential merit, the integrability or put more practically, the Bethe ansatz solvability. In this way an
important general question arises; Can one architect the transf er matrices or their constituent quantum
R matrices so as to fulﬁll the basic axioms of Markov matrices without s poiling the integrability?
The aim of this paper is to answer it aﬃrmatively for the R matrix associated with the symmetric tensor
representations of the Drinfeld-Jimbo quantum aﬃne algebra Uq(A(1)
n ) [9, 14]. By now, the quantum R
matrix itself is a well-known classic. Nevertheless investigation of the above question elucidates a num ber
of remarkable insights which have hitherto escaped notice.
For a quick exposition, let R(z) be the quantum R matrix on the symmetric tensor representation
Vl ⊗Vm of degrees l andm with spectral parameter z. Then there is a suitable (stochastic) gauge S(z) of
R(z) that satisﬁes the sum-to-unity condition ∑
γ,δS(z)γ,δ
α,β = 1 (Theorem 6) preserving the Yang-Baxter
equation (Proposition 4). Moreover its nonzero elements at z =ql−m are described explicitly for l ≤m
asS(z =ql−m)γ,δ
α,β = Φ q2 (γ|β;q−2l,q −2m) (α,β,γ,δ ∈ Zn
≥0) in terms of the function Φ q(γ|β;λ,µ ) deﬁned
in (19) as
q
∑
1≤i<j≤n(βi−γi)γj
(µ
λ
) γ1+···+γn (λ;q)γ1+···+γn (µ
λ ;q)β1+···+βn−γ1−···−γn
(µ;q)β1+···+βn
n∏
i=1
(q;q)βi
(q;q)γi (q;q)βi−γi
.
See Proposition 7 1. For n = 1 this function emerged essentially in the explicit formulas of the R matrix
and the Q operators for Uq(A(1)
1 ) [25, 26]. Around the same time it was also introduced in the form
ϕ(m|m′) = Φ q(m|m′; ν
µ,ν )|n=1 to the realm of stochastic models by Povolotsky [27, eq.(8)] motivat ed by
[10], which triggered many subsequent studies, e.g. [7, 6].
In this paper we establish the above formula for general n substantially in Theorem 2. Our strategy
is to resort to the characterization of the R matrix as the commutant of Uq(A(1)
n ) [9, 14], which takes
advantage of the most essential machinery of the theory rather than manipulating concrete formulas as in
the preceding works. Our proof of Theorem 6 also captures the su m-to-unity relations (17) conceptually
1 For simplicity, it is quoted omitting the distinction betwe en β and ¯β etc.
2 A. KUNIBA, V. V. MANGAZEEV, S. MARUYAMA, AND M. OKADO
from the representation theory of quantum groups. It manifest s that the totality of those relations is
nothing but the Uq(An)-orbit of the unit normalization condition (5) on the trivial highest weight ve ctor.
Such a mechanism is quite likely to work similarly in many other algebras an d representations.
Based on these ﬁndings on the R matrices, we ﬁrst formulate two kinds of commuting families of discre te
time Markov processes on a one-dimensional chain. They are descr ibed in terms of n species of particles
obeying totally asymmetric dynamics with and without constraint on t heir numbers occupying a site or
hopping to the right at one time step. From the constraint-free ca se we then further extract the continuous
time versions by diﬀerentiating the Markov transfer matrix by λ in Φ q(γ|β;λ,µ ) parameterizing the
commuting family. The procedure is analogous to the standard deriv ation of spin chain Hamiltonians
as in [1, eq.(10.14.20)]. A curiosity encountered in our model is that th e transfer matrix admits two
“Hamiltonian points” λ = 1 and λ =µ at which such calculations can naturally be executed as in (60).
They lead to the two Markov matrices H and ˆH which are interpreted as n-species totally asymmetric zero
range processes (TAZRPs) in which particles hop to the right and to the left adjacent site, respectively.
By the construction the commutativity [ H, ˆH] = 0 holds, therefore the superposition aH +b ˆH yields an
integrable asymmetric zero range process in which n species of particles can hop to either direction.
In the TAZRP corresponding to H, the local transition rate is given by
q
∑
1≤i<j≤n(βi−γi)γj µγ1+···+γn−1(q;q)γ1+···+γn−1
(µqβ1+···+βn−γ1−···−γn ;q)γ1+···+γn
n∏
i=1
(q;q)βi
(q;q)γi (q;q)βi−γi
for the nontrivial process 2 in which γi among the βi particles of species i in the departure site are moving
out (γi ≤ βi). When µ = 0, the transitions are limited to the case γ1 + · · · +γn = 1, and the model
reduces to the n-speciesq-boson process derived in [31] whose n = 1 case further goes back to [28]. When
n = 1, the above transition rate for general µ reproduces the one in [30, p2] by a suitable adjustment.
In the TAZRP associated to ˆH, the relevant transition rate (59) is similar to the above. In particu lar,
at µ = 0 and ǫ = 1 it reduces to
q
∑
1≤i<j≤nγi(βj −γj )(q;q)γ1+···+γn−1
n∏
i=1
(q;q)βi
(q;q)γi(q;q)βi−γi
.
At q = 0, it gives rise to a kinematic constraint ∑
1≤i<j≤nγi(βj −γj) = 0 which is translated into a
simple priority rule on the species of particles that are jumping out to gether. It precisely reproduces the
n-species TAZRP explored in [17, 18] under a suitable adjustment of c onventions.
Once the models are identiﬁed in the framework of quantum integrab le systems, spectra of the Markov
matrices with the periodic boundary condition follow from the Bethe a nsatz. We present the eigenvalue
formulas adjusted to the stochastic setting under consideration . Steady state eigenvalues, given explicitly
in (77), are naturally identiﬁed with those associated with the trivial Baxter Q functions.
The layout of the paper is as follows. In Section 2 we derive several p roperties of the Uq(A(1)
n )
quantumR matrixR(z) and its stochastic versions S(z) and S(λ,µ ) that are essential for applications in
the subsequent sections. In Section 3 the commuting transfer ma trices built upon the S(z) and S(λ,µ )
are shown to satisfy the basic axioms of Markov matrices in a certain range of parameters. The associated
stochastic processes are formulated, which generalize various kn own models for n = 1. Section 4 presents
the Bethe ansatz eigenvalue formulas of the Markov matrices toge ther with some examples of steady
states. Section 5 is a summary. Appendix A contains explicit forms of simple examples of the R matrix.
Throughout the paper we ﬁx n ∈ Z≥1 and use the notation [ i,j ] = {k ∈ Z | i ≤ k ≤ j}, the charac-
teristic function θ(true) = 1,θ (false) = 0, the Kronecker delta δα,β =δα
β =δα1,...,αm
β1,...,βm =∏ m
j=1θ(αj =βj),
|α| = α1 + · · · +αm for arrays α = (α1,...,α m),β = (β1,...,β m) of any length m, [u] = qu−q−u
q−q−1 , the
q-Pochhammer symbol ( z;q)m = ∏ m
j=1(1 −zqj−1), the q-factorial (q)m = (q;q)m and the q-binomial(m
k
)
q =θ(k ∈ [0,m ]) (q)m
(q)k(q)m−k
.
