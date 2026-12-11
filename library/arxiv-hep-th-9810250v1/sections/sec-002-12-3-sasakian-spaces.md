---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-002-12-3-sasakian-spaces
section_title: "3-Sasakian Spaces"
section_number: 1.2
pages: 7-9
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
Using all the deﬁnitions of the previous section we now describe a more specialized
situation. Again, this can be done by an additional holonomy reduction requirement.
Definition 1.2.1: Let (S, g) be a Riemannian manifold of real dimension m. We say that
(S, g)
is
3-Sasakian
if
the
holonomy
group
of
the
metric
cone
on
S
(C(S), ¯g) = (R+ × S, dr2 + r2g) reduces to a subgroup of Sp( m+1
4 ).
In particular,
m = 4n + 3, n ≥1 and (C(S), ¯g) is hyperk¨ahler.
Since C(S) is hyperk¨ahler it has a hypercomplex structure {I1, I2, I3}. We can deﬁne
ξa = Ia(∂r) for each a = 1, 2, 3. Then using the well-known properties of a hypercomplex
structure together with Proposition 1.1.2 gives:
Proposition 1.2.2: Let (S, g) be a Riemannian manifold and let ∇denote the Levi-Civita
connection of g. Then S is 3-Sasakian if and only if it admits three characteristic vector
ﬁelds {ξ1, ξ2, ξ3} (that is, satisfying any of the corresponding conditions in Proposition
1.1.2) such that g(ξa, ξb) = δab and [ξa, ξb] = 2ǫabcξc.
Remark 1.2.3: By using Proposition 1.2.2 we can easily generalize the deﬁnition of a
3-Sasakian structure to orbifolds. A Riemannian orbifold S is a 3-Sasakian orbifold if
it admits three characteristic vector ﬁelds satisfying the conditions of Proposition 1.2.2,
and if the action of the local uniformizing groups leaves the characteristic vector ﬁelds
{ξ1, ξ2, ξ3} invariant.
The triple {ξ1, ξ2, ξ3} deﬁnes ηa(Y ) = g(ξa, Y ) and Φa(Y ) = ∇Y ξa for each a = 1, 2, 3.
We call {ξa, ηa, Φa}a=1,2,3 the 3-Sasakian structure on (S, g). The hyperk¨ahler geometry of
the cone C(S) gives S a “quaternionic structure” reﬂected by the composition laws of the
(1,1) tensors Φa. The following proposition describes additional properties of {ξa, ηa, Φa}
not listed in Proposition 1.1.8(i-iv).
Proposition 1.2.4: Let (S, g) be a 3-Sasakian manifold and let {ξa, ηa, Φa}a=1,2,3 be its
3-Sasakian structure. Then
ηa(ξb) = δab,
Φaξb = −ǫabcξc,
Φa ◦Φb −ξa ⊗ηb = −ǫabcΦc −δabid.
Remark 1.2.5: For any τ = (τ1, τ2, τ3) ∈R3 such that τ 2
1 + τ 2
3 + τ 2
3 = 1 the vector ﬁeld
ξ(τ) = τ1ξ1 + τ2ξ2 + τ3ξ3 has the Sasakian property. Therefore a 3-Sasakian manifold has
not just 3 but an S2 worth of Sasakian structures. This is in complete analogy with the
hyperk¨ahler case, and perhaps the name hypersasakian would have been more consistent.
However, most of the existing literature uses the name Sasakian 3-structure or, as we do,
3-Sasakian structure. Thus we have decided to stay with the latter.
Since a hyperk¨ahler manifold is Ricci-ﬂat, Proposition 1.1.9 and its corollary imme-
diately imply:
Corollary 1.2.6: Every 3-Sasakian manifold (S, g) of dimension 4n + 3 is Einstein with
Einstein constant λ = 2(2n + 1). Moreover, if S is complete it is compact with ﬁnite
fundamental group.
7
The important result that every 3-Sasakian manifold is Einstein was ﬁrst obtained by
Kashiwada [Kas] using tensorial methods. One can also easily verify the structure group
of any 3-Sasakian manifold is reducible to Sp(n) × I3, where I3 denotes the three by three
identity matrix [Kuo]. It follows [B-G-M 2] that
Corollary 1.2.7: Every 3-Sasakian manifold (S, g) is spin.
If (S, g) is compact the characteristic vector ﬁelds {ξ1, ξ2, ξ3} are complete and deﬁne
a 3-dimensional foliation F3 on S. The leaves of this foliation are necessarily compact as
{ξ1, ξ2, ξ3} deﬁnes a locally free Sp(1) action on S. Hence, the foliation F3 is automatically
quasi-regular and the space of leaves is a compact orbifold. We shall denote it by O.
Definition 1.2.8: Let (S, g) be be a compact 3-Sasakian manifold of dimension 4n + 3,
n ≥1, and let F3 be the 3-dimensional foliation deﬁned by {ξ1, ξ2, ξ3}. We say that S is
regular if F3 is regular.
Remark 1.2.9: When dim(S) = 3 the leaf space of the foliation F3 is a single point so
it makes no sense to talk about the regularity of F3. In this case we will say that S is
regular if the foliation F1 deﬁned by the characteristic vector ﬁeld ξ1 is regular.
For any τ ∈S2 we can consider again the characteristic vector ﬁeld ξ(τ) associated
with the direction τ. This vector ﬁeld deﬁnes a 1-dimensional foliation Fτ ⊂F3 ⊂S.
This foliation has compact leaves and deﬁnes a locally free circle action U(1)τ ⊂Sp(1) on
S. In the next section we will describe the geometry of these foliations. Here, we simply
conclude by the following observation concerning regularity properties of the foliations
Fτ ⊂F3 [Tan 2]:
Proposition 1.2.10: Let (S, g) be a compact 3-Sasakian manifold. If F3 is regular then
Fτ is regular for all τ ∈S2. Conversely, if Fτ is regular for some τ = τ0 ∈S2 then it is
regular for all τ and, hence, F3 is regular. Furthermore, if F3 is regular then either all the
leaves are diﬀeomorphic to SO(3) or all the leaves are diﬀeomorphic to S3.
Actually in the regular case it follows from a deeper result of Simon Salamon [Sal 1]
that all leaves are diﬀeomorphic to S3 in precisely one case, namely when S = S4n+3. (See
the next section for further discussion.)
Remark 1.2.11:
Note that every Sasakian-Einstein 3-manifold must also have a 3-
Sasakian structure. This is because in dimension four Ricci-ﬂat and K¨ahler is equivalent
to hyperk¨ahler. Every compact 3-Sasakian 3-manifold, by Proposition 1.1.2(iii), must be
a space of constant curvature 1. Hence, S is covered by a unit round 3-sphere and , in fact,
it is always the homogeneous spherical space form S3/Γ, where Γ is a discrete subgroup
of Sp(1) [Sas 2]. The homogeneous spherical space forms in dimension 3 are well-known.
They are Sp(1)/Γ where Γ is one of the ﬁnite subgroups of Sp(1), namely: Γ = Zm the
cyclic group of order m, Γ = D∗
m a binary dihedral group with m is an integer greater
than 2, Γ = T∗the binary tetrahedral group, Γ = O∗the binary octahedral group, Γ = I∗
the binary icosahedral group. The only regular 3-Sasakian manifolds in dimension 3 are
S3 and SO(3). More generally, the diﬀeomorphism classiﬁcation of compact Sasakian 3-
manifolds was recently completed by Geiges [Gei]. In addition to S3/Γ one gets compact
quotients of the double cover of PSL2(R) and the 3-dimensional Heisenberg group.
Remark 1.2.12: A Sasakian-Einstein structure on a 3-Sasakian manifold does not have
to be a part of the 3-Sasakian structure. The simplest example when this is the case
is the lens space Zk\S3. Consider the unit 3-sphere S3 ≃Sp(1) as the unit quaternion
σ ∈H. Such a sphere has two 3-Sasakian structures generated by the left and the right
multiplication. Consider the homogeneous space Zk\S3, where the Zk-action is given by
8
the multiplication from the left by ρ ∈Sp(1), ρk = 1. The quotient still has the “right”
3-Sasakian structure. But it also has a “left” Sasakian structure (the centralizer of Zk
in Sp(1) is an S1 and it acts on the coset from the left). This left Sasakian structure is
actually regular while none of the Sasakian structures of the right 3-Sasakian structure
can be regular unless k = 1, 2 [Tan 3].
