---
doc_id: arxiv-1604.08304v4
doc_title: "STOCHASTIC R MATRIX FOR Uq(A(1) n )"
section_id: sec-005-31-commuting-transfer-matrices
section_title: "Commuting transfer matrices"
section_number: 3.1
pages: 9-9
source_pdf: arxiv-1604.08304v4.pdf
source_sha256: cd1ce8a4348f752c
toc_source: outline
---
on the stochastic R matricesS(z) and S(λ,µ ). To extract Markov processes from them one has to ﬁnd an
appropriate specialization that fulﬁlls the basic axioms of the Markov matrix. This issue will be argued
in Section 3.2, 3.3 and 3.4.
First consider the S matrix Sl,m(z) with positive integers l and m. For l,m 1,...,m L ∈ Z≥1 and
parameters z,w 1,...,w L, set
T (l,z |m1,...,mL
w1,...,wL
) = TrVl
(
Sl,mL
0,L (z/wL) · · ·Sl,m1
0,1 (z/w1)
)
∈ End (Vm1 ⊗ · · · ⊗VmL ). (32)
In the terminology of the quantum inverse scattering method, it is t he row transfer matrix of the Uq(A(1)
n )
vertex model of length L with periodic boundary condition whose quantum space is Vm1 ⊗ · · · ⊗VmL with
inhomogeneity parameters w1,...,w L and the auxiliary space Vl signiﬁed by 0 with spectral parameter
z. The Sl,mi
0,i (z/wi) is the S matrix (15) acting as Sl,mi(z/wi) on Vl ⊗Vmi and as identity elsewhere.
The dependence on q has been suppressed in the notation. Note the obvious property T (l,z |m1,...,mL
w1,...,wL
) =
T (l,az | m1,...,mL
aw1,...,awL
) for any a.
Thanks to Proposition 4 and the general principle [1], it forms a commu ting family:
[T (l,z |m1,...,mL
w1,...,wL
),T (l′,z ′|m1,...,mL
w1,...,wL
)] = 0. (33)
We write the action of T =T (l,z |m1,...,mL
w1,...,wL
) on the vector representing a row conﬁguration as 6
T |β1,...,β L⟩ =
∑
αi∈Bmi
Tα1,...,αL
β1,...,βL |α1,...,α L⟩ ∈Vm1 ⊗ · · · ⊗VmL. (34)
The matrix element is depicted as the concatenation of (7) as
Tα1,...,αL
β1,...,βL =
∑
γ1,...,γL∈Bl
✲✻γL γ1
β1
α1
✲✻ γ2
β2
α2
· · · ✲✻γL−1 γL.
βL
αL
(35)
By the construction the T satisﬁes the weight conservation:
Tα1,...,αL
β1,...,βL = 0 unless α1 + · · · +αL =β1 + · · · +βL ∈ Zn+1
≥0 . (36)
Next we proceed to the transfer matrix associated with the specia lized S matrix S(λ,µ ) in (25):
T(λ|µ1,...,µ L) = TrW (S0,L(λ,µL) · · · S0,1(λ,µ 1)) ∈ End(W ⊗L), (37)
where the notations are similar to (32). Its matrix element Tα1,...,αL
β1,...,βL is again given by (35) if the i-th
vertex from the left is regarded as S(λ,µi)γi,αi
γi−1,βi in (26) and αi’s and the sum over γi’s are taken from
Zn
≥0. Since the summand vanishes unless γi ≤ βi for all i, the sum (35) for γi ∈ Zn
≥0 is ﬁnite and
T(λ|µ1,...,µ L) is well-deﬁned. We have the commutativity
[T(λ|µ1,...,µ L), T(λ′|µ1,...,µ L)] = 0
and the weight conservation analogous to (36).
