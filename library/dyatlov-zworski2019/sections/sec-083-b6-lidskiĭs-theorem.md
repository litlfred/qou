---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-083-b6-lidskiĭs-theorem
section_title: "B.6. Lidskiĭ's theorem"
section_number: null
pages: 512-514
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
Let A ∈L1(H; H). In this section, we further explore the relation between
the spectrum of A, the trace tr A, and the determinant det(I −A). Consider
the holomorphic function
D(z) := det(I −zA),
z ∈C.
By (B.5.23), away from the zeroes of D we have
∂z log D(z) = −tr((I −zA)−1A).
In this section, we prove
PROPOSITION B.30. For A ∈L1(H; H),
det(I −zA) =
Y
j
(1 −zλj(A)).
Before we start the proof, let us note that by taking the derivative at
z = 0, we get the following theorem of Lidski˘ı:
PROPOSITION B.31. For A ∈L1(H; H), we have
tr A =
X
j
λj(A).
The proof of Proposition B.30 starts with analyzing the zeroes of D(z):
LEMMA B.32. The zeroes of D(z) are given by λj(A)−1 for λj(A)̸ = 0,
and the multiplicity of λj(A)−1 as a zero of D(z) is equal to the (algebraic)
multiplicity of λj(A) as an eigenvalue of A.
Proof. 1.The fact that the zeroes of D(z) are exactly λj(A)−1 follows imme-
diately from Proposition B.28.
2. To see that the multiplicities coincide, we ﬁx λ = λj(A) and note that
the multiplicity of λ−1 as a zero of D(z) is equal to
(B.6.1)
1
2πi
I
λ−1 ∂z log D(z) dz = −1
2πi tr
I
λ−1(I −zA)−1A dz
where integration is over a contour containing λ−1 but no other zeroes of
D(z).
Let Πλ be deﬁned in (B.5.2), then using the change of variables
z 7→z−1 we compute
−1
2πi
I
λ−1(I −zA)−1A dz =
1
2πi
I
λ
z−1(z −A)−1A dz = Πλ,
thus (B.6.1) is equal to tr Πλ, that is, the multiplicity of λ as an eigenvalue
of A.
□
B.6. LIDSKI˘I’S THEOREM
513
Proof of Proposition B.30. 1. First we note that D(z) is of subexponential
growth, namely for each ε > 0, there exists Cε such that
(B.6.2)
|D(z)| ≤Cεeε|z|.
Indeed, by (B.5.11) and approximation by ﬁnite rank operators, for each n
|D(z)| ≤
∞
Y
j=0
(1 + |z|sj(A)) ≤e
P∞
j=n sj(A)|z|
n−1
Y
j=0
(1 + |z|sj(A)),
and we have P∞
j=n sj(A) ≤ε for n large enough.
2. We now note that by (B.5.9), P∞
j=0 |λj(A)| < ∞. It follows that the
function W(z) := Q∞
j=0(1 −zλj(A)) is entire, satisﬁes the bound (B.6.2),
and has the same zeros as D(z), counted with multiplicities.
Therefore
D(z) = eg(z)W(z), where g is an entire function. In terminology of entire
functions we have shown that D(z) is an entire of function of type 0. Hence,
see §D.2, g = 0, proving Proposition B.30.
□
As an example of an application we record the following lemma which
is useful in the text:
LEMMA B.33. Suppose that
Hs := ⟨x⟩sL2(Rn),
∥u∥2
Hs :=
Z
Rn⟨x⟩−2s|u(x)|2dx.
and that a linear operator A : H0 →H0 extends to an operator eA : H1 →H1.
If A ∈L1(H0) and eA ∈L1(H1) then
(B.6.3)
trH0 A = trH1 eA.
Proof. 1. Lidski˘ı’s theorem shows that the trace is the same for topologi-
cally equivalent inner products: the eigenvalues are independent of a speciﬁc
choice of the inner product.
2. Let B0 = B(0, 1) and Bj = B(0, 2j) \ B(0, 2j−1), j ≥1, and deﬁne the
following equivalent inner product on Hs:
(B.6.4)
⟨u, v⟩s :=
∞
X
j=0
2−2sj⟨u, v⟩L2(Bj).
Let {ej,ℓ}∞
ℓ=0, supp ej,ℓ⊂Bj be an orthonormal basis of L2(Bj).
Then
{ej,ℓ}∞
j,ℓ=0 is an orthonormal basis of H0 and {fj,ℓ}∞
j,ℓ=0, fj,ℓ:= 2jsej,ℓis
an orthonormal basis of Hs (with respect to the innner product ⟨•, •⟩s in
(B.6.4)).
514
B. EXERCISES
3. We now have
trH0 A =
∞
X
j,ℓ=0
⟨Aej,ℓ, ej,ℓ⟩0 =
∞
X
j,ℓ=0
Z
Bj
Aej,ℓ(x)ej,ℓ(x)dx
=
∞
X
j,ℓ=0
Z
Bj
eAej,ℓ(x)ej,ℓ(x)dx =
∞
X
j=0
2−2sj
∞
X
ℓ=0
Z
Bj
eAfj,ℓ(x)fj,ℓ(x)dx
=
∞
X
j,ℓ=0
⟨eAfj,ℓ, fj,ℓ⟩1 = trH1 eA,
completing the proof.
□
