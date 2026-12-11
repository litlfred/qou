---
doc_id: arxiv-1405.0356v1
doc_title: "Introduction to 1 -summability and resurgence"
section_id: sec-040-33-simple-parabolic-germs-with-vanishing-resiter
section_title: "Simple parabolic germs with vanishing resiter"
section_number: 33
pages: 110-111
source_pdf: 1405.0356v1.pdf
source_sha256: 7b317d0f45080113
toc_source: outline
doc_brief: "Introduction to 1 -summability and resurgence — This text is about the mathematical use of certain divergent power series. The ﬁrst part is an introduction to 1-summability."
---
Simple parabolic germs with vanishing resiter
We now come to the heart of the matter, giving ourselves a germ F(t) ∈C{t} of holomorphic
tangent-to-identity diﬀeomorphism at 0 and the corresponding germ f(z) := 1/F(1/z) ∈G
at ∞.
The germ F gives rise to a discrete dynamical system F : U →C, where U is an open
neighbourhood of 0 on which a representative of F is holomorphic. This means that for any
t0 ∈U we can deﬁne a ﬁnite or inﬁnite forward orbit { tn = F ◦n(t0) | 0 ≤n < N }, where
N ∈N∗∪{∞} is characterized by t1 = F(t0) ∈U, . . . , tN−1 = F(tN−2) ∈U and tN =
F(tN−1) /∈U (so that apriori tN+1 cannot be deﬁned), and similarly a ﬁnite or inﬁnite backward
orbit { t−n = F ◦(−n)(t0) | 0 ≤n < M } with M ∈N∗∪{∞}.
We are interested in the local structure of the orbits starting close to 0, so the domain U
does not matter. Moreover, the qualitative study of a such a dynamical system is insensitive to
analytic changes of coordinate: we say that G is analytically conjugate to F if there exists an
invertible H ∈tC{t} such that G = H◦(−1) ◦F ◦H; the germ G is then itself tangent-to-identity
and it should be considered as equivalent to F from the dynamical point of view (because H
maps the orbits of F to those of G). The description of the analytic conjugacy classes is thus
dynamically relevant.
We suppose that F is non-degenerate in the sense that F ′′(0)̸ = 0.
Observe that G =
H◦(−1) ◦F ◦H
=⇒
G′′(0) = H′(0)F ′′(0), thus we can rescale the variable w so as to make
the second derivative equal to −2, i.e. we assume from now on F(t) = t −t2 + (ρ + 1)t3 + O(t4)
with a certain ρ ∈C, and correspondingly
f(z) = z + 1 −ρz−1 + O(z−2) ∈G1.
(208)
Such a germ F or f is called a simple parabolic germ.
Once we have done that, we should only consider tangent-to-identity changes of coordinate G,
so as to maintain the condition F ′′(0) = −2. In the variable z, this means that we shall study
the G -conjugacy class { h◦(−1) ◦f ◦h | h ∈G } ⊂G1.
As already alluded to, the
˜
G -conjugacy class of f in
˜
G1 plays a role in the problem, i.e.
we must also consider the formal conjugacy equivalence relation.
The point is that it may
happen that two holomorphic germs f and g are formally conjugate (there exists ˜h ∈˜
G such
that f ◦˜h = ˜h ◦g) without being analytically conjugate (there exists no h ∈G with the same
property): the G -conjugacy classes we are interested in form a ﬁner partition of G1 than the
˜
G -conjugacy classes.
It turns out that the number ρ in (208) is invariant by formal conjugacy and that two germs
with the same ρ are always formally conjugate (we omit the proof). This number is called
“resiter”.
We suppose further that the resiter ρ is 0, i.e. we limit ourselves to the most elementary
formal conjugacy class. This implies that our f is of the form (205) and formally conjugate to
f0(z) := z + 1, the most elementary simple parabolic germ with vanishing resiter, which may
be considered as a formal normal form for all simple parabolic germs with vanishing resiter.
The corresponding normal form at 0 is F0(t) :=
t
1+t. The orbits of the normal form are easily
computed: we have f◦n
0
= id +n and F ◦n
0 (t) =
t
1+nt for all n ∈Z, thus the backward and
forward orbits of a point t0̸ = 0 are inﬁnite and contained either in R (if t0 ∈R) or in a circle
passing through 0 centred at a point of iR∗.
In particular, all the forward orbits of F0 converge to 0 and all its backward orbits converge
in negative time to 0. If the formal conjugacy between F and F0 happens to be convergent,
110
then such qualitative properties of the dynamics automatically hold for the orbits of F itself (at
least for those which start close enough to 0). We shall see that in general the picture is more
complex. . .
