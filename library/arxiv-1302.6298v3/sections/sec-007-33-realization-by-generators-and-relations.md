---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-007-33-realization-by-generators-and-relations
section_title: "Realization by generators and relations"
section_number: 3.3
pages: 8-8
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
We consider the fundamental representation V (ϖ1) of Uq(g) for g = An−1,Cn,G 2. Set N =
dimV (ϖ1). It is known [5, 18] that Aq(g) for g = An−1,Cn,G 2 is realized as an associative
algebra with appropriate generators ( tij)1≤i,j≤N corresponding to Vr(ϖ1)⊗V (ϖ1) satisfying
RTT relations
∑
m,p
Rij,mptmktpl =
∑
m,p
tjptimRmp,kl, (13)
and additional ones depending on g. See below for each g under consideration. In all cases,
there exists a comultiplication ∆ : Aq→Aq⊗Aq given by
∆(tij) =
∑
k
tik⊗tkj. (14)
3.3.1 An−1 case
We present formulae for Aq(An−1). In this case N = n. Let u1 and v1 be the highest-weight
vectors of V (ϖ1) and Vr(ϖ1) such that ( v1,u 1) = 1 and set uj = fj−1fj−2··· f1u1, vj =
v1e1e2··· ej−1 for 2≤j≤n. Then the constant R matrix is given by
∑
i,j,k,l
Rij,klEik⊗Ejl =q
∑
i
Eii⊗Eii +
∑
i⁄=j
Eii⊗Ejj +
(
q−q−1)∑
i>j
Eij⊗Eji,
where Eij is the matrix unit. Define tij = Ψϖ1(vi⊗uj). Then the RTT relations among
(tij)1≤i,j≤N read explicitly as follows
[tik,tjl] =
{
0, i<j, k>l,(
q−q−1)
tjktil, i<j, k<l,
tiktjk =qtjktik, i<j, t kitkj =qtkjtki, i<j.
In An−1 case we need another condition that the quantum determinant is 1, i.e.,
∑
σ∈Sn
(−q)𝓁(σ)t1σ1··· tnσn = 1,
where Sn =W (An−1) is the symmetric group of degree n and 𝓁(σ) is the length of σ.
According to Definition 1, we have σ1 =t13 and σ2 =t12t23−qt22t13. As an exposition, we
note that σiei in (39) is derived from
⟨σ1e1,P⟩ =⟨t13e1,P⟩ = (v1e1,Pu 3) = (v2,Pu 3) =⟨t23,P⟩,
⟨σ2e2,P⟩ =⟨(t12⊗t23−qt22⊗t13)∆(e2), ∆(P )⟩ =⟨t12k2⊗t23e2−qt22e2⊗t13, ∆(P )⟩
=⟨t12⊗t33−qt32⊗t13, ∆(P )⟩ =⟨t12t33−qt32t13,P⟩
for any P∈Uq(A2). See e.g. [17] for an extensive treatment.
