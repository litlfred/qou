---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-007-42-plancherel-and-paley-wiener-type-theorems
section_title: "Plancherel and Paley-Wiener type theorems"
section_number: 4.2
pages: 22-25
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
cation of Theorem 2.4 to H = L2(W) leads to the following range
theorems for the Floquet transform:
Theorem 4.2.
• UΓ is isometry from L2(Rn) onto L2(T∗, L2(W)).
• UΓf(·, k) is inﬁnitely diﬀerentiable on T∗as a function with
values in L2(W) iﬀthe norms ∥f∥L2(W+γ) decay when |γ| 7→∞
faster than any power of |γ|.
• UΓf(·, k) is analytic in a complex neighborhood of T∗as a func-
tion with values in L2(W), iﬀthe norms ∥f∥L2(W+γ) decay ex-
ponentially fast when |γ| 7→∞.
Dealing with diﬀerential operators, we will be also interested in the
behavior of Sobolev spaces Hs(Rn) under the Floquet transform. This
seems to be a piece of cake, just replacing everywhere L2 with Hs.
Well, not so fast:
Proposition 4.3. UΓ is an isometry from Hs(Rn) onto a proper
subspace of L2(T∗, Hs(W)).
Oops! What is wrong with Sobolev spaces? The answer is not hard
to ﬁgure out.
Indeed, if one takes an arbitrary function F(x, k) in
L2(T∗, Hs(W)), its alleged pre-image under the Floquet transform can
be, as we have ﬁgured out before, recovered by taking Fourier coef-
ﬁcients of F and distributing them to the appropriate shifts of the
fundamental domain W. The resulting function is, by construction,
in Hs inside of each of the shifted copies of W. Moreover, the sum
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
23
of squares of their Hs norms is ﬁnite. The problem is that there is
nothing enforcing the smoothness across the boundary between two
adjacent cells.
Fortunately, it is not hard to ﬁx this and describe the range of the
transform explicitly. Clearly some boundary conditions are needed to
glue the pieces together. And indeed these are easy to establish for
instance when s = 2 (or any s ∈Z+). It is, however, easier to avoid
this and to adopt a much more telling (and applicable for any s ≥0)
view.
The clue on how to do this comes from the automorphicity
property (4.6, 4.7). We introduce the following
Deﬁnition 4.4. For any k ∈Cn, the space Hs
k(W) is the space of
restrictions to W of Hs
loc-function on Rn that are automorphic with the
given k:
(4.11)
Hs
k(W) := {f|W | f ∈Hs
loc(Rn), f(x + γ) = eik·γf(x) a.e., ∀γ ∈Γ}.
Another useful object is a k-dependent smooth line bundle over T.
Let us ﬁx k ∈Cn and consider ﬁrst the trivial line bundle E := Rn ×C
over Rn. We deﬁne a (k-dependent) Γ-action on E as follows:
(4.12)
For any γ ∈Γ and (x, c) ∈E, τk(γ)(x, c) := (x + γ, eik·xc).
Deﬁnition 4.5. We denote by Ek the line bundle over the torus
T obtained by factoring out the action τk of Γ on the bundle E.
Now the following claims are immediate to obtain:
Proposition 4.6. Let s ≥0. Then, for any k,
(1) Hs
k is a closed subspace in Hs(W).
(2) H0
k = L2
k = L2(W).
(3) Hs
k+k′ = Hs
k for any k′ ∈Γ∗.
(4) A function u belongs to Hs
k iﬀ
(4.13) u(x) = eik·xv(x) with v(x) being Γ −periodic, i.e. v ∈Hs(T).
(5) Moreover, Hs := S
k Hs(k) is an analytic Banach vector sub-
bundle of the trivial bundle Cn × Hs(W) over Cn.
(6) There is a natural correspondence between Γ-automorphic func-
tions on Rn with a quasi-momentum k and sections of the linear
bundle Ek over T.
(7) Under this correspondence, elements of Hs
k correspond to Hs-
sections of the bundle Ek.
(8) The operator H preserves the Γ-automorphicity. In particular,
H deﬁnes an elliptic operator H(k) on sections of the bundle
Ek.
24
PETER KUCHMENT
Remark 4.7.
• In the particular case when H is the Laplacian −∆, the op-
erators −∆(k) are called twisted Laplacians. We call H(k)
twisted Schr¨odinger operators, or (more common) Bloch
Hamiltonians.
• The advantage of dealing with the family of operators H(k)
rather than the single operator H is that each H(k), being
an elliptic operator in sections of a bundle over a compact
manifold T, has purely discrete spectrum, unlike the operator
H, whose spectrum is continuous.
• For the operator H = −∆+ V (x), the corresponding H(k)
acts by the same diﬀerential expression on W with the domain
H2
k, i.e.
with the cyclic boundary conditions.
In this view,
the domain of the operator analytically rotates with k, while
the diﬀerential expression of H stays the same. One of its ad-
vantages is that the domain Hs
k of the operator is Γ∗-periodic
with respect to k, so it can be considered as depending on the
Floquet multiplier z = (eik1, ..., eikn) only.
• Alternatively, according to (4.13), the operator H(k) can be
considered as acting, for all k, on periodic functions on T. This
is achieved by commuting with an exponential function:
(4.14)
e−ik·x ◦(−∆+ V (x)) ◦eik·x.
This leads to the following diﬀerential expression for H(k)
(4.15)
−∆−2ik · ∇+ k2 + V (x)
acting on the torus T, i.e., on Γ-periodic functions. The advan-
tage of this representation is the explicit polynomial dependence
of the diﬀerential expression on the quasi-momentum and the
domain being ﬁxed. On the other hand, explicit periodicity in
k is lost.
There are advantages and disadvantages of both represen-
tations.
It is thus recommended to choose them judiciously,
depending on the problem.
• The latter representation can be generalized to any periodic
diﬀerential operator L(x, D), where D := 1
i
∂
∂x:
(4.16)
L(k) = L(x, D + k).
We can now formulate the exact range theorem for the Floquet trans-
form in Sobolev spaces:
Theorem 4.8.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
25
• UΓ is isometry from Hs(Rn) onto the space L2(T∗, Hs) of the
L2-sections of the bundle Hs.
• The section UΓf(·, k) is inﬁnitely diﬀerentiable on T∗iﬀthe
norms ∥f∥Hs(W+γ) decay when ∥γ∥7→∞faster than any power
of ∥γ∥.
• The section UΓf(·, k) is analytic in a complex neighborhood of
T∗iﬀthe norms ∥f∥Hs(W+γ) decay exponentially fast when ∥γ∥7→
∞.
