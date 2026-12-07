---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-054-43-quantum-integrable-system
section_title: "Quantum integrable system"
section_number: 4.3
pages: 45-47
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Recall the quantum torus algebra TΛ assigned to a lattice Λ with a skew-symmetric
integral form (∗,∗), see Section 4.1.3. Each vector v∈ Λ gives rise to an element Xv∈ TΛ .
Each Hamiltonian Hα,a is a sum of diﬀerent monomials with coeﬃcients +1. So it
can be upgraded uniquely to an element of the quantum torus algebr a TΛ assigned to a
minimal bipartite surface graph Γ:
Hα;a :=
∑
v
Xv∈ TΛ (45)
where the sum is over the vectors v parametrising the monomials in the classical Hamilto-
nianHα,a. The element (45) is the quantum Hamiltonian. Similarly one deﬁnes qua ntum
Casimirs corresponding to the classical Casimir monomials.
Proposition 4.9. Let Γ→ Γ ′ be a spider move. Then the corresponding quantum cluster
transformation preserves the quantum Hamiltonians and Cas imirs.
Proof. The Casimirs lie in the center and thus commute with Ψ q(Xv).
For the quantum Hamiltonians we use a version of the strategy employed at Section 4.2.
First, let us do a calculation at q = 1. Let us denote by qijpij (respectivelyq′
ijp′
ij) the part
of the modiﬁed partition function involving the dimer covers which con nect the vertices i
and j to the outside vertices. Here pij (respectively p′
ij) is the factor calculated by using
the matchings involving only the six edges a,b,c,d,e,f (respectively,A,B,C,D,E,F ) on
Figure 22.
We write A∼B when A/B is independent of
W,W 1,W 2,W 3,W 4, and W ′,W ′
1,W ′
2,W ′
3,W ′
4. (46)
Since the product of all face weights is equal to one, we have
WW 1W2W3W4∼ 1, W ′W ′
1W ′
2W ′
3W ′
4∼ 1.
Below we work modulo these relations. The 1-cycle assigned to any no n trivial Laurent
polynomial in W,W 1,W 2,W 3,W 4 has a non-trivial contribution of the edges a,b,c,d,e,f .
45
The qij are Laurent polynomials in the face weights for Γ, well deﬁned modulo a
common Casimir used to correct the partition function. Therefore they do not depend on
the left face weights in (46). So we can calculate the contribution of the W ’s from (46)
to the ratios of p’s by looking at (43). For example, we get
p13
p12
∼ be +dc
bf = e
f + dc
bf∼W3 +WW 3.
Indeed, the contribution of a,b,c,d,e,f on Γ to the 1-cycle assigned to W3 is [e]− [f ],
and the contribution to WW 3 is [d] + [c]− [b]− [f ]. These Laurent polynomials in W are
uniquely deﬁned modulo WW 1W2W3W4∼ 1.
The same argumentation in general delivers the following result:
p13
p12
∼W3 +WW 3, p14
p12
∼WW 3W4, p23
p12
∼WW 2W3,
p24
p12
∼W −1
1 , p34
p12
∼W −1
1 W3.
Similarly, we get
p′
13
p′
12
∼W ′
3, p14
p12
∼W ′
3W ′
4, p′
23
p′
12
∼W ′
2W ′
3,
p′
24
p′
12
∼ (W ′
1)−1 +W (W ′
1)−1, p′
34
p′
12
∼ (W ′
1)−1W ′
3.
Now it is straitforward to chack that the mutation at W formula amounts to mapping the
ﬁve Laurent polynomilas in W ′’s to the similar Lauren polynomials in W ’s. Moreover,
the same is true for the quantum mutation maps, assuming that the Laurent polynomials
above are written with the correcting q-factors provided by the formula (33):
W ′
3↦−→W3(1 +qW ). q −1W ′
3W ′
4↦−→W3WW 4, ...
It remains to notice that WW 1W2W3W4↦−→W ′W ′
1W ′
2W ′
3W ′
4.
Theorem 4.10. Let Γ be a minimal bipartite graph on a torus T. Then the quantum
Hamiltonians (45) commute.
The quantum Casimirs generate the center. The quantum Hamil tonians Hα;a together
with the quantum Casimirs provide a quantum cluster integra ble system in Oq(XN ).
Proof. One has
[Xv,Xw] = (q(v,w)−q(w,v))Xv+w.
Using the notation of Lemma 3.8, we have
[Xµ1,Xµ2] + [X~µ1,X ~µ2] = (q(µ1,µ2)−q(µ2,µ1))Xµ1+µ2 + (q(~µ1,~µ2)−q(~µ2,~µ1))X~µ1+~µ2.
By construction we have µ1 +µ2 = ~µ1 +~µ2. So the commutator is zero by Lemma 3.8.
Therefore the quantum Hamiltonians commute. The claim about Casim irs is obvious
since they are monomials. The last claim follows Proposition 4.9 and Theo rem 3.7ii).
46
