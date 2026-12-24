---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-037-71-linearly-transforming-building-blocks
section_title: "Linearly transforming building blocks"
section_number: 7.1
pages: 69-71
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Consider a spontaneous symmetry breakingG→ H ⊂ G, with Xi∈ g/h denoting the
broken generators. We are interested in the EFT of the Goldstone bosonsπi(x). In a non-
linear realization, the building block of the EFT Lagrangian is the unitary representation
matrix [37, 48]
ξ(x) =eiπi(x)Xi/fπ, (7.1)
and its derivatives; namely, the Lagrangian is aG-invariant polynomial ofξ,ξ−1, and their
derivatives.
As a non-linear realization, under a transformationg∈G,ξ is stipulated to transform
as
gξ =ξ′h(g,ξ ), i.e. ξ→ξ′ =gξh−1(g,ξ ), (7.2)
where we requireh(g,ξ )∈ H. In this section, we only considerglobal transformations g.
However, observe thath(g,ξ ) is local, as it depends onξ(x). To better see what polynomials
are invariant under the transformation eq. (7.2), it is helpful to deﬁne the Maurer-Cartan
form
wµ≡ξ−1∂µξ =ui
µXi +va
µTa =uµ +vµ, (7.3)
with Ta∈ h denoting the unbroken generators.40 Note in particular thatwµ is valued in
the Lie algebrag, withvµ∈ h belonging to the unbroken algebra anduµ∈ g/h in the coset
space. Following eq. (7.2), it is easy to see that the Maurer-Cartan form transforms as
wµ→hwµh−1 +h(∂µh−1). (7.4)
Since h(∂µh−1)∈ h, the components ofwµ must transform as
uµ→huµh−1, (7.5a)
vµ→hvµh−1 +h(∂µh−1). (7.5b)
We see thatuµ transforms homogeneously while the transformation ofvµ is inhomogeneous,
similar to a gauge ﬁeld. If we putvµ together with the derivative∂µ, namely if we deﬁne
Dµ≡∂µ +vµ,
then the transformation ofDµ is homogeneous:
Dµ→hDµh−1.
40The typical convention includes a factor ofi in the deﬁnition,wµ =−iuµ−ivµ, so thatuµ and vµ are
Hermitian. Formulas that follow are easily modiﬁed to adhere to the standard convention.
– 67 –
This can be understood from a diﬀerent perspective by regarding the transformation ofξ
in eq. (7.2) as a bi-linear transformation under a larger groupG×H, withG global and
H local. From this point of view, vµ is the gauge ﬁeld for the local groupH, and Dµ
the covariant derivative. As usual, the covariant derivative also leads to a ﬁeld strength
Fµν≡ [Dµ,Dν] which transforms homogeneously.
Now we see that the linearly transforming building blocks of the Lagrangian areξ,uµ,
Dµ, andFµν, with their transformation properties under the groupG×H as
ξ→gξh−1, (7.6a)
uµ→huµh−1, (7.6b)
Dµ→hDµh−1, (7.6c)
Fµν→hFµνh−1. (7.6d)
Note that ξ is the only component that retains explicit dependence ong ∈ G under a
transformation. However, eq. (7.3) implies we can always trade derivatives ofξ for products
of ξ and uµ,
Dµξ =∂µξ−ξvµ =ξuµ,
Dµξ−1 =∂µξ−1 +vµξ−1 =−uµξ−1,
i.e. ξ only enters without derivatives. Then to make invariant terms underG, we have to
form the combinationξ−1ξ. But sinceξ−1ξ = 1,ξ drops out of the Lagrangian. Therefore,
we are left with the building blocksuµ, Dµ, andFµν. Because these building blocks only
transform underH, imposingH-invariance is equivalent to the originalG-invariance.
It seems that we have converted the original non-linear realization theory of the global
symmetry G into a linearly realized theory of the local groupH with a “matter ﬁeld”uµ,
covariant derivativeDµ, and ﬁeld strengthFµν. However, a crucial feature is that—contrary
to a usual gauge theory—the gauge ﬁeldvµ (and hence the ﬁeld strengthFµν) is actually
not an independent degree of freedom from the ﬁelduµ. To see this, consider the identity
of the Maurer-Cartan form
∂µwν−∂νwµ + [wµ,wν] = 0, (7.7)
which trivially follows from∂µ(ξ−1ξ) = 0. In terms ofuµ, Dµ, andFµν this reads
Dµuν−Dνuµ + [uµ,uν] +Fµν = 0. (7.8)
Recalling that
[Ta,T b]∈ h,
[Ta,Xi]∈ g/h,
we clearly haveFµν∈ h andDµuν−Dνuµ∈ g/h. But [uµ,uν] could have both components:
[uµ,uν] = [uµ,uν]h + [uµ,uν]g/h.
– 68 –
Splitting into components, eq. (7.8) reads41
Fµν =−[uµ,uν]h, (7.11a)
Dµuν−Dνuµ =−[uµ,uν]g/h. (7.11b)
Eq. (7.11a) shows that the ﬁeld strengthFµν is fully determined by the ﬁelduµ. This
resultisexpected. Recallthat H isconsideredasalocalgroupbecauseinthetransformation
eq. (7.2),h(g,ξ ) is local, as it depends onξ(x). However, this also means that while the
group H is considered as “gauged”, its local transformation parameter is not introduced as
a free parameter, but instead fully ﬁxed by the ﬁeldξ(x). Therefore, the gauge ﬁeld should
not be expected as an independent ﬁeld from the “matter” ﬁelduµ.
To sum up, in a non-linear realization of the global symmetryG, all local operators can
be built from justtwo building blocks,uµ and the covariant derivativeDµ. These objects
transform linearly under the unbroken groupH. By forming operators invariant under the
unbroken groupH, we are guaranteed that these areG-invariant as well.
