---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-029-points
section_title: "Points"
section_number: null
pages: 38-40
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Next we deﬁne the value of Zψ
N on a point, which will be a Uω-module. It is natural to describe
these via the natural action of W on spaces of quasi-periodic functions as in Section 4.
Deﬁnition 5.6. For a, b ∈C× and µ ∈C let ΓN(a, b, µ) be the vector space of functions
f :

β ∈C

 e2πiβ = b
	
→C
on the lattice of logarithms of b that are quasi-periodic with constant a and period N:
f(β + N) = af(β).
It is clear that
(x · f)(β) = f(β + 1)
(y · f)(β) = ωβf(β)
(z · f)(β) = ωµf(β)
makes ΓN(a, b, µ) a W-module. Its isomorphism class is determined by (a, b, ωµ), which we can
identify with the central character χ : Z(W) →C deﬁned by
χ(xN) = a
χ(yN) = b
χ(z) = ωµ.
We write |a, β⟩for the function |a, β⟩(β) = 1 and |a, β⟩(β′) = 0 if β̸ ≡β′ (mod N).
These satisfy
(5.1)
|a, β + N⟩= a−1 |a, β⟩
as |a, β + N⟩(β) = a−1 |a, β + N⟩(β + N) = a−1. Usually a is clear and we abbreviate
|a, β⟩= |β⟩. For any β with e2πiβ = b the set {|β⟩, |β + 1⟩, . . . , |β + N −1⟩} is a basis of
ΓN(a, b, µ). In this basis the action of W is given by
x · |β⟩= |β −1⟩
y · |β⟩= ωβ |β⟩
z · |β⟩= ωµ |β⟩.
We conclude that ΓN(a, b, µ) is a N-dimensional simple W-module.18 The family of vector spaces
(a, b, ωµ) 7→Γ(a, b, µ) is a rank N bundle over (C×)3.
When deﬁning Zψ
N it is most natural to use the basis |β⟩, . . . , |β + N −1⟩of the W-module
ΓN(a, b, µ). The earlier paper [MR25] uses a slightly diﬀerent basis of these modules. If we make
the additional choice of α with e2πiα = a then the vectors
(5.2)
bvn := ω−nα |β + n⟩
are a basis of Zψ
N(a, b, µ) indexed by Z/NZ with action
x · bvn = ωαbvn−1
y · bvn = ωβ+nbvn
z · bvn = ωµbvn.
While this action is manifestly periodic (not quasi-periodic) the additional choice of α turns out to
be inconvenient. One can also consider the Fourier dual vectors
(5.3)
v(α) :=
N−1
X
k=0
ω(β+k)α |β + k⟩
which have v(α + N) = bv(α) and
x · v(α) = ωαv(α)
y · v(α) = v(α + 1)
z · v(α) = ωµv(α) .
5. The quantum invariant Zψ
N
38
Remark 5.7. Thinking of ΓN(a, b, µ) as a Uω-module {v(α) , . . . , v(α −N + 1)} is a weight basis
because
K · v(α) = x · v(α) = ωαv(α) .
However, since
E · v(α) = ωµ+1/2(1 −ωα−µ)v(α + 1)
for generic χ ker E will be trivial and there is no natural choice of highest weight. When a̸ = ω±Nµ
E and F act invertibly on the Uω-module ΓN(a, b, µ) and we say it is cyclic. The Casimir acts on
ΓN(a, b, µ) by ωµ+1/2 + ω−µ−1/2 and the parameter µ is the analogue of a highest weight for
ΓN(a, b, µ), although when ΓN(a, b, µ) is cyclic it is neither a half-integer nor an eigenvalue of K.
Deﬁnition 5.8. The functor Zψ
N assigns a positively oriented point the module
Zψ
N



u
(g, [v], µ)
gu


= ΓN
det(gu, e2)
det(u, e2) , −ve2
vu , µ

= ΓN
a↓
a↑, b, ωµ

where a↑, a↓are the region parameters of the top and bottom regions, b is the segment parameter,
and µ is the log-meridian. (Note the rule for region parameters diﬀers from Deﬁnition 4.1.) We
abbreviate
Zψ
N(χ) = Zψ
N(+, χ) = ΓN(χ)
to mean the value on a colored point with associated character χ = (a↓/a↑, b, ωµ) as above.
The direct sum
Zψ
N(g, [v]) :=
N−1
M
n=0
Zψ
N(g, [v], µ + n)
does not depend on a choice of log-meridian µ because the Uω-modules ΓN(a, b, µ) depend only
on ωµ. As for the classical invariant Iψ can think of Zψ
N(·) →A(·) as a bundle of Uω-modules
over the space of admissible shadow colorings of a point.
To deﬁne Zψ
N on negatively-oriented points we need to describe the dual modules. We can
make ΓN(a, b, µ)∗:= HomC(ΓN(a, b, µ) , C) a W-module by choosing an anti-automorphism
σ : W →W and deﬁning
(w · f)(v) := f(σ(w) · v) for w ∈W.
The natural choice is
σ(x) = x−1,
σ(y) = ωzy,
σ(z) = ω−1z−1
as then ϕ(S(X)) = σ(ϕ(X)) so the dual of a W-module is also the dual as a Uω-module. Under
this action the central character of ΓN(a, b, µ)∗is
χ−1 := (a−1, b, ω−µ−1).
As before the pivotal structure means we assign a negatively oriented point the dual module:
Zψ
N



u
(g, [v], µ)
g−1u


= ΓN

det(u, e2)
det(g−1u, e2), −ve2
vg−1u
∗
= ΓN
a↑
a↓, b, µ
∗
5. The quantum invariant Zψ
N
39
19 More precisely τR satisﬁes braid relations,
where τ(x ⊗y) = y ⊗x is the ﬂip map.
20 A braiding c will then be given by τR.
Again we abbreviate this by Zψ
N(−, χ). If we deﬁne ⟨β| ∈ΓN(a, b, µ)∗by ⟨β| (f) = f(β) then
(5.4)
⟨β + N| = a ⟨β| and ⟨β′|β⟩=
(
a(β′−β)/N
β′ ≡β
mod NZ
0
otherwise
and {⟨β| , . . . , ⟨β + N −1|} is a basis of ΓN(a, b, µ).
Because the pivotal element of Uω is ϖ = K1−N the cup and cap maps are given by
ev↑
χ : Zψ
N(−, χ) ⊗Zψ
N(+, χ) →C
⟨β| ⊗|β′⟩7→⟨β|β′⟩
(5.5)
coev↑
χ : C →Zψ
N(+, χ) ⊗Zψ
N(−, χ)
1 7→
N−1
X
n=0
|β + n⟩⊗⟨β + n|
(5.6)
ev↓
χ : Zψ
N(+, χ) ⊗Zψ
N(−, χ) →C
|β⟩⊗⟨β′| 7→⟨β′|1 −N + β⟩
(5.7)
coev↓
χ : C →Zψ
N(−, χ) ⊗Zψ
N(+, χ)
1 7→
N−1
X
n=0
⟨β + n| ⊗|β + n + N −1⟩
(5.8)
where χ is the central character determined by the diagram coloring and the signs indicate orienta-
tions. We summarize these rules graphically in equation (6.2).
