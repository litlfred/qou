---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-006-4-floquet-transform-and-direct-integral-decompos
section_title: "Floquet transform and direct integral decomposition"
section_number: 4
pages: 20-22
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
Our main tools in 1D were the spectral analysis of the monodromy
operator and the Lyapunov reduction theorem.
Both of them rely
upon the propagator along the solutions of the Cauchy problem. This
raises some hopes that an analog of the 1D Floquet theory might work
for time-periodic PDEs of evolution type (parabolic, hyperbolic, non-
stationary Schr¨odinger), where such propagators are nicely deﬁned.
And indeed, sometimes this does happen, although, surprisingly (and
shamefully) some basic issues remain still unresolved (see some de-
tails in Section 9.1). However, for non-evolution (e.g., elliptic) periodic
PDEs using such propagators is all but impossible
. One thus has to
resort to a diﬀerent technique, which we outline below.
4.1. Floquet transform. As we have recalled above, Fourier series
transform functions of γ ∈Γ (even with values in a Hilbert space) into
functions of z ∈T∗:
{fγ}γ∈Γ 7→bf(z) :=
X
γ∈Γ
fγzγ =
X
γ∈Γ
fγeik·γ,
with standard L2 isometry and Paley-Wiener type theorems being pre-
served. Here k ∈Rn and z belongs to the unit torus T∗.
Let now f(x) be a function in L2
loc(Rn). We cover Rn by the shifted
copies of the fundamental domain W:
(4.1)
Rn =
[
γ∈Γ
(W −γ),
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
21
cut f into the corresponding pieces f|W−γ and then shift them all back
to the original W:
(4.2)
fγ(x) := f|W−γ(x −γ).
If we restrict here x to being in the Wigner-Seitz cell W, we get a
function on Γ with values in the Hilbert space L2(W):
(4.3)
γ ∈Γ 7→fγ ∈L2(W).
Now summing the Fourier series, we arrive to our main tool:
Deﬁnition 4.1. The Floquet transform9 UΓ acts as follows:
(4.4)
f(x) 7→UΓf(x, k) :=
X
γ∈Γ
fγ(x)eik·γ =
X
γ∈Γ
fγ(x)zγ.
I.e., this is just the sum of the Fourier series, whose coeﬃcients are the
pieces of f over the shifted copies of the fundamental domain.
Here, as before, z = (z1, ..., zn) := (eik1, ..., eikn) is the Floquet multi-
plier corresponding to the crystal momentum k = (k1, ..., kn). We will
also abuse notations, writing
UΓf(x, z) =
X
γ∈Γ
fγ(x)zγ
.
It will be convenient to extend UΓf(x, k) from x ∈W to the whole
Rn just by removing the restriction to W −γ in (4.2), which results in
(4.5)
f(x) 7→UΓf(x, k) :=
X
γ∈Γ
f(x −γ)eik·γ =
X
γ∈Γ
f(x −γ)zγ.
If this is done, then one observes the following useful properties:
UΓf(x + γ, k) = UΓf(x, k)eik·γ, γ ∈Γ,
(4.6)
UΓf(x + γ, z) = UΓf(x, k)zγ, γ ∈Γ,
(4.7)
UΓf(x, k + k′) = UΓf(x, k), k′ ∈Γ∗.
(4.8)
The ﬁrst two equalities, (4.6) and (4.7), say that, being considered on
the whole space Rn, UΓf(x, k) is Γ-automorphic with respect to x
9Neither the name “Floquet transform” is commonly accepted, nor Floquet intro-
duced this transform. Various other names have been suggested: Bloch transform,
Gelfand transform (due to [167]), Zak transform, and probably some others. Here
we see an instance of the so called Arnold’s principle: If a notion bears a per-
sonal name, then this name is not the name of the discoverer [10]. (See also the
Berry’s Principle: the Arnold’s Principle is applicable to itself and Stigler’s
law of eponymy [370].) However, it is handy to use a name, rather than point
a ﬁnger to a formula. Thus, the author chose Floquet, since this transform is very
natural for Floquet theory.
22
PETER KUCHMENT
with the character eik·γ (this is also called cyclic property, quasi-
periodicity, or Floquet property). The last one, (4.8) claims Γ∗-
periodicity with respect to k.
It is easy to get an inversion formula for the Floquet transform.
Indeed, it is enough to ﬁnd the Fourier coeﬃcients of UΓf(x, k) with
respect to k and place them where they belong, i.e. on the shifted
copies of the fundamental domain. This leads to the following inversion
formula:
(4.9)
f(x) =
Z
T∗UΓf(x, k)e−ik·γdk, x ∈W −γ, for any γ ∈Γ.
On the other hand, if we consider the Fourier coeﬃcients fγ as the
shifted copies of f in the whole space Rn, then just the zero’s coeﬃcient
recovers the whole function:
(4.10)
f(x) =
Z
T∗UΓf(x, k)dk, x ∈Rn.
