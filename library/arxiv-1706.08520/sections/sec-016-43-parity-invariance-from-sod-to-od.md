---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-016-43-parity-invariance-from-sod-to-od
section_title: "Parity invariance: from SO(d) to O(d)"
section_number: 4.3
pages: 33-35
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
If the EFT under consideration is parity invariant, then the spacetime rotation group is
O(d). Parity acts as a reﬂection inRd, so thatO(d) is a certain product of thisZ2 action
timesSO(d). Therefore, as a group,O(d) consists of two connected components, the parity
even componentO+(d) =SO(d) and the parity odd componentO−(d).
For a single real scalar ﬁeld, when including parity invariance the main piece of the
Hilbert series,H0, is given by
H0(φ,p ) =
∫
dµO(d)det□(1−pg)Z(φ,p,x ), (4.24)
where the integral is over allg ∈ O(d) with measure dµO(d). The det □(1−pg) factor
reduces to the1/P (p;x) factor of eq. (4.16a) on the parity even component. We recall from
eq. (4.19) thatZ is an inﬁnite product ofl = (n, 0,..., 0) representations,
Z(φ,p,x ) =
∞∏
n=0
1
det(n,0,...,0)(1−φp∆0+ng).
The integral in eq. (4.24) is split into the parity even and odd pieces ofO(d),
H0(φ,p ) = 1
2
∫
dµ+det□(1−pg+)Z+ + 1
2
∫
dµ−det□(1−pg−)Z−
≡ 1
2
[
H0,+(φ,p ) +H0,−(φ,p )
]
, (4.25)
where g± ∈ O±(d), Z± = Z(g±), dµ± = dµO±(d) is the Haar measure normalized as∫
dµ± = 1, and the factors of1/2 are a consequence of further normalizing
∫
dµO(d) = 1.
The parity even pieceH0,+ is given by eq. (4.16a). In this subsection, our focus is on
bringing the parity odd piece,
H0,−(φ,p ) =
∫
dµ−det□(1−pg−)Z−(φ,p,x ), (4.26)
into a more amenable form for explicit computation.
The group O(d) is segmented into the cosets of itsSO(d) subgroup. Therefore, a
general elementg−∈O−(d) can be taken in the formg− =g+P, withg+∈SO(d) andP
denoting the parity element. The basic procedure is to make use of this relation to work
out the determinantsdet(n,0,...,0)(1−ag−) and the measuredµ− in eq. (4.26). This is fairly
simple in odd dimensions because we can take parity to commute with rotations so that
O(2r+1) = SO(2r+1)×Z2. In even dimensions the parity element does not commute with
general rotations so that the orthogonal group is a semidirect productO(2r) =SO(2r)⋉Z2.
This complicates the procedure in even dimensions; here we summarize the result and work
out the details in app. C.
Odd dimensions:d = 2r + 1
We can take the action of parity to ﬂip the sign of all components of a vector,P :vµ→−vµ,
i.e. ρ□(P) = −I where ρl(P) denotes the representation matrix and I is the identity
– 31 –
matrix.. Then the action on general tensor representations is easy to deduce: a tensor of
odd rank (odd number of indices) ﬂips sign, while an even rank tensor is invariant:
ρl(P) = (−1)|l|I, (4.27)
where|l|≡ l1 +··· +lr. The above is valid for tensor representations,li∈ N (see eq. (4.34)
below for spinors).
For the Hilbert series in eq. (4.26), all the determinants are over the symmetric tensor
representationsl = (n, 0,..., 0). Usingg− =g+P and eq. (4.27), we get the determinants
det(n,0,...,0)
(
1−ag−
)
= det(n,0,...,0)
(
1− (−1)nag+
)
. (4.28)
The (n, 0,..., 0) representations arise from addingn derivatives on top of the ﬁeldφ, so
this captures the obvious statement that∂nφ ﬂips sign under parity if there are an odd
number of derivatives.
The measure onO−(2r + 1) is the parity transformation of theSO(2r + 1) measure;
since the adjoint representation,l = (1, 1, 0,..., 0), doesn’t transform under parity, neither
does the measure. Therefore, we havedµ− =dµ+.
Let us put these together and reweight the Hilbert series in a momentum grading
scheme by sendingp→ t and φ→ φ/t∆0, so thatt encodes how many derivatives there
are. In this scheme, eq. (4.26) gives
H(2r+1)
0,−
( φ
t∆0
,t
)
=
∫
dµ+det(1,0,...,0)(1 +tg+)
∞∏
n=0
1
det(n,0,...,0) [1−φ(−t)ng+]
=H(2r+1)
0,+
( φ
(−t)∆0
,−t
)
. (4.29)
Even dimensions:d = 2r
In even dimensions, we takeP as a reﬂection about the hyperplane orthogonal to the
dth axis in Rd, i.e. ρ□(P) = diag(1,..., 1,−1). Since P does not commute with general
rotations, more eﬀort is required to track the action ofP on generall = (l1,...,l r) irreps
and to work out the determinants and measure in eq. (4.26). The details are worked out in
app. C. The end result is (see eq. (C.39))
H(2r)
0,− (φ,p ) =
∫
dµSp(2r−2)
1−p2
P (2r−2)(p; ˜x)PE
[
φp∆0P (2r−2)(p; ˜x) +φ2p2∆0+2
1−p2P (2r−2)(p2; ˜x2)
]
,
(4.30)
where the integral is over the symplectic groupSp(2r− 2),P (2r−2) is the usualP function
but in 2r− 2 dimensions, and ˜x≡ (x1,...,x r−1).
Intrinsic parity
So far we have focused on scalar ﬁelds with trivial intrinsic parity. To show how to address
intrinsic parity, we discuss two typical ﬁeld contents: pseudoscalars and spinors.
Let parity act on the spacetime coordinates (in Euclidean space) by switching the sign
of the last coordinate,(z1,...,z d)→ (z1,...,z d−1,−zd). Under this parity transformation
– 32 –
a scalar ﬁeldφ(z) only has its arguments transform,φ(z1,...,z d)→ φ(z1,...,z d−1,−zd),
while a pseudoscalarϕ(z) also ﬂips sign:ϕ(z1,...,z d)→− ϕ(z1,...,z d−1,−zd). We have
already explained in this section how to include parity for scalars: one splits the Hilbert
series into its contribution from even and odd pieces,H(φ,p ) = 1
2
[
H+(φ,p ) +H−(φ,p )
]
,
and then proceeds to computingH±(φ,p ). For a pseudoscalar, the procedure is essentially
the same except that on the parity odd piece, the spurionϕ also needs to ﬂip sign. In other
words,
H(ϕ,p ) = 1
2
[
H+(ϕ,p ) +H−(−ϕ,p )
]
. (4.31)
For spinors, we need to split the cases of even and odd dimensions. In even dimensions
the spinors are chiral, and parity interchanges the two chiralitiesψL↔ ψR. Their direct
sum ψ = ψL⊕ψR forms a representation underO(2r). We assign a single spurionψ for
this representation and follow a procedure similar to the scalar case to computeH+(ψ,p )
and H−(ψ,p ) (see also the gauge ﬁeld example in appendix C.4). The full Hilbert series is
again given by their average
H(ψ,p ) = 1
2
[
H+(ψ,p ) +H−(ψ,p )
]
. (4.32)
In odd dimensions spinors are not chiral. In Minkowski signature, the two components
ψ and ¯ψ, transform under parity as
Pψ (z0,...,z 2r−1,z 2r)P−1 =±iγ2rψ(z0,...,z 2r−1,−z2r), (4.33a)
P ¯ψ(z0,...,z 2r−1,z 2r)P−1 =∓ ¯ψ(z0,...,z 2r−1,−z2r)iγ2r, (4.33b)
where iγ2r is hermitian with our metric(+,−,..., −), and both signs± ensure P 2 = 1.
Note that the signs are opposite forψ and ¯ψ. After Wick rotation, we can combine it
with 180◦ rotations in all other coordinates so that parity reverses all of the spacetime
coordinates. After switching to the(+, +,..., +) metric, we ﬁnd
Pψ (z)P−1 =±ψ(−z), (4.34a)
P ¯ψ(z)P−1 =∓ ¯ψ(−z). (4.34b)
We see thatψ and ¯ψ transform separately underO(2r + 1), namely each of them forms a
representation ofO(2r + 1), but they have opposite intrinsic parity. As a result, the mass
term ¯ψψ is odd under parity. This is expected because the little group for a massive fermion
in odd dimensions isSO(2r), whose spinors are chiral. For the Hilbert series calculation, one
computes the parity odd pieceH−(ψ, ¯ψ,p ) again in a similar way with the scalar case. But
to account for their intrinsic parities, we send the spurionsψ→ψ, ¯ψ→− ¯ψ in accordance
with eq. (4.34). That is, the full Hilbert series is given by
H(ψ, ¯ψ,p ) = 1
2
[
H+(ψ, ¯ψ,p ) +H−(ψ,− ¯ψ,p )
]
. (4.35)
