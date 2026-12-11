---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-014-51-critical-points
section_title: "Critical points"
section_number: 5.1
pages: 19-21
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Critical points
We return now to the mainstream of our development. Let M be a closed, oriented
6-manifold. A global 3-form Ωon M deﬁnes at each point a vector in Λ3T ∗and so a
global section λ(Ω) of (Λ6T ∗)2. We take |λ(Ω)|, which is a non-negative continuous
section of (Λ6T ∗)2, and the square root (a section of Λ6T ∗) which lies in the given
orientation class.
Thus
p
|λ(Ω)| is a continuous 6-form on M, which is smooth
wherever λ(Ω) is non-zero. We deﬁne a functional Φ on C∞(Λ3T ∗) by
Φ(Ω) =
Z
M
p
|λ(Ω)|
(22)
Since λ : Λ3T ∗→(Λ6T ∗)2 is GL(6, R)-invariant, Φ is clearly invariant under the
action of orientation-preserving diﬀeomorphisms.
The functional Φ is homogeneous of degree 2 in Ω, just like the norm square of a
form using a Riemannian metric and it is natural to try and apply “non-linear Hodge
theory” – to look for critical points of Φ on a cohomology class of closed 3-forms on
M. We ﬁnd the following:
Theorem 13 Let M be a compact complex 3-manifold with trivial canonical bundle
and Ωthe real part of a non-vanishing holomorphic 3-form. Then Ωis a critical point
of the functional Φ restricted to the cohomology class [Ω] ∈H3(M, R).
19
Conversely, if Ωis a critical point on a cohomology class of an oriented closed 6-
manifold M and λ(Ω) < 0 everywhere, then Ωdeﬁnes on M the structure of a complex
manifold such that Ωis the real part of a non-vanishing holomorphic 3-form.
Proof:
Choose a non-vanishing 6-form ǫ on M and assume that Ωis a closed 3-form
with λ(Ω) < 0 (as is the case for the real part of a holomorphic 3-form). Writing
λ(Ω) = −φ(Ω)2ǫ2
we have
Φ(Ω) =
Z
M
φ(Ω)ǫ.
Since λ(Ω)̸ = 0, φ is smooth so take the ﬁrst variation of this functional:
δΦ( ˙Ω) =
Z
M
dφ( ˙Ω)ǫ
(23)
From the symplectic interpretation, dφ( ˙Ω) = ω(Xφ, ˙Ω) and Xφ = −ˆΩ, so that
dφ( ˙Ω)ǫ = −ˆΩ∧˙Ω
and therefore (23) gives
δΦ( ˙Ω) = −
Z
M
ˆΩ∧˙Ω
(24)
We are varying in a ﬁxed cohomology class, so ˙Ω= dϕ for some 2-form ϕ. Putting
this in the integral, we have
δΦ( ˙Ω) = −
Z
M
ˆΩ∧dϕ =
Z
M
dˆΩ∧ϕ
by Stokes’ theorem. Thus δΦ = 0 at Ωfor all ϕ if and only if
dˆΩ= 0.
If M is a complex manifold with a non-vanishing holomorphic 3-form Ω+ iˆΩthen
since a holomorphic 3-form is closed, dΩ= dˆΩ= 0 and so Ωis a critical point for Φ.
Conversely, assume that d(Ω+ iˆΩ) = 0 and λ(Ω) < 0. Then a complex 1-form θ is of
type (1, 0) with respect to the almost complex structure IΩif and only if
θ ∧(Ω+ iˆΩ) = 0.
20
Taking the exterior derivative
dθ ∧(Ω+ iˆΩ) = 0
which means that dθ has no (0, 2) component. But from the Newlander-Nirenberg
theorem this means that IΩis integrable. Since (Ω+ iˆΩ) is of type (3, 0),
0 = d(Ω+ iˆΩ) = ¯∂(Ω+ iˆΩ)
and so is holomorphic.
✷
Example: A Calabi-Yau threefold is by deﬁnition a K¨ahler manifold with a covariant
constant (and hence nonvanishing) holomorphic 3-form, and so its complex structure
appears as a critical point of the functional. These are perhaps the most interesting
and plentiful examples. On the other hand, at the opposite extreme from the K¨ahler
case are the non-K¨ahler complex threefolds with trivial canonical bundle which are
diﬀeomorphic to connected sums of k ≥2 copies of S3 × S3 (see [9]).
