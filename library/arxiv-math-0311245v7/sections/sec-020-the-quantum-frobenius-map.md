---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-020-the-quantum-frobenius-map
section_title: "The quantum Frobenius map"
section_number: null
pages: 37-39
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Center of the quantum space when q is not a root of unity . Let α ∈ KerL[∗, ∗]. Then the
elementXα is in the center of the quantum torus T q
i . The torus HX can be treated as a commutative
quantum positive space, see (32). Recall the character χα of the torus HX corresponding to α.
Lemma 3.10 There exists a unique map of quantum positive spaces θq : Xq → HX such that for any
seed we have θ∗
qχα =Xα, where α ∈ KerL[∗, ∗].
Proof. Since the element Xα of the quantum torus TΛ corresponding to a vector α ∈ KerL[∗, ∗] lies
in the center, conjugation by Ψ q(Xk) acts on them as the identity. The Lemma follows.
Center of the quantum space when q is a root of unity . Whenq is a root of unity, the quantum
space has a much larger center, which we are going to describe now. Let ˆεij ∈ Z. For a seed i, denote
by {Yi} (respectively {Xi}) the corresponding cluster coordinates on X (respectively on Xq). If qN = 1
then XN
i are in the center of the quantum torus algebra Ti.
Theorem 3.11 Let q = ζN be a primitive N -th root of unity. Let us assume that qdk is a primitive
N -th root of unity, and for every seed i the corresponding function εij satisﬁes (2εij,N ) = 1 . Then
there exists a map of positive spaces, called the quantum Fro benius map,
FN : Xq − → X such that F∗
N (Yi) := XN
i
in any cluster coordinate system.
Proof. To check that the quantum Frobenius map commutes with a muta tion µk : i → i′, it is
suﬃcient to check that it commutes with the conjugation by Ψ q(Xk). Here we consider the generic q,
and only after the conjugation specialize q to a root of unity.
Let us assume that εik = −a ≤ 0. Then we have to show that, specialising qk = 1 in
Ψ qk(q2aN
k Xk)Ψ q(Xk)−1,
we get (1 + XN
k )a. The statement is equivalent to the identity
N −1∏
b=0
Ga(qk;q2ba
k Xk) = (1 + XN
k )a. (61)
Notice that qk is a primitive N -th root of unity and, since (2 a,N ) = 1, the set {−2ab}, when b ∈
{1,...,N − 1}, consists of all residues modulo N except zero. Thus each factor of the product
Ga(qk;Xk) =
a∏
i=1
(1 +q2i−1
k Xk)
contributes (1 + XN
k ) thanks to the formula ∏ N −1
c=0 (1 +q2i−1+c
k Z) = 1 + ZN.
The argument in the case εik =a> 0 is similar. In fact it can be reduced to the previous case usi ng
(µq
k)2 = Id and ε′
ik = −εik. The theorem is proved.
Examples. a) Let ˆS be a marked hyperbolic surface. Then the pair of moduli space s (XPGL 2, bS, ASL2, bS)
has a cluster ensemble structure with εij ∈ {0, ±1, ±2} ([FG1], Chapter 10; [FG]). Thus it satisﬁes the
assumptions of the theorem for any odd N .
b) A cluster ensemble of ﬁnite type satisﬁes the assumptions of the theorem for any odd N in all
cases except G2, where the condition is ( N, 6) = 1.
Remark. Sometimes it makes sense to restrict the functor deﬁning th e space Xq to a subgroupoid ˆG′
of ˆG, restricting therefore the set of values of the exchange fun ction. For example for the pair of moduli
spaces (XPGL m,S, ASLm,S) one may consider only those mutations which were introduce d in Chapter 10
of [FG1] to decompose ﬂips. Then the restricted cluster func tion takes values in {0, ±1, ±2}, dk = 1,
and the fundamental group of the restricted groupoid ˆG′ contains the classical modular group of S. So
the quantum Frobenius map in this case commutes with the acti on of the classical modular group. If
the modular group Γ is ﬁnitely generated, we can always restr ict to a subgroupoid ˆG′ of ˆG which has
the same fundamental group and a bounded set of values |εij|.
