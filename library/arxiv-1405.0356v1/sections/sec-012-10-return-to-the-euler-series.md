---
doc_id: arxiv-1405.0356v1
doc_title: "Introduction to 1 -summability and resurgence"
section_id: sec-012-10-return-to-the-euler-series
section_title: "Return to the Euler series"
section_number: 10
pages: 23-25
source_pdf: 1405.0356v1.pdf
source_sha256: 7b317d0f45080113
toc_source: outline
doc_brief: "Introduction to 1 -summability and resurgence — This text is about the mathematical use of certain divergent power series. The ﬁrst part is an introduction to 1-summability."
---
Return to the Euler series
As already mentioned (right after Deﬁnition 9.2), ˆϕE ∈N(I, 0) with I = (−π, π). We can thus
extend the domain of analyticity of ϕE = L0 ˆϕE, a priori holomorphic in π0 = { ℜe z > 0 }, by
gluing the Laplace transforms Lθ ˆϕE, −π < θ < π, each of which is holomorphic in the open
half-plane πθ bisected by the ray of direction −θ and having the origin on its boundary. But if
we take no precaution this yields a multiple-valued function: there are two possible values for
ℜe z < 0, according as one uses θ close to π or to −π.
A ﬁrst way of presenting the situation consists in considering the subinterval J+ = (0, π),
the Borel sum ϕ+ = S J+ ˜ϕE holomorphic in D(J+, 0) = C \ iR+ which extends analytically ϕE
there, and J−= (−π, 0), ϕ−= S J−˜ϕE analytic continuation of ϕE in D(J−, 0) = C \ iR−. See
the ﬁrst two parts of Figure 2.
The intersection of the domains C \ iR+ and C \ iR−has two connected components, the
half-planes { ℜe z > 0 } and { ℜe z < 0 }; both functions ϕ+ and ϕ−coincide with ϕE on the
former, whereas a simple adaptation of the proof of Lemma 9.4 involving Cauchy’s residue
theorem yields
ℜe z < 0 =⇒ϕ+(z) −ϕ−(z) = 2πi ez.
(45)
(This corresponds to the cohomological viewpoint presented in [Lod13]: (ϕ+, ϕ−) deﬁnes a
0-cochain.)
Another way of putting it is to declare that ϕE = S I ˜ϕE is a holomorphic function on
˜D(I, 0) = { z ∈˜C | −3π
2 < arg z < 3π
2 }
(cf. Section 9.4) and to rewrite (45) as
π
2 < arg z < 3π
2
=⇒ϕE(z e−2πi) −ϕE(z) = 2πi ez.
(46)
23
Figure 2: Borel sums of the Euler series. Left and middle: ϕ± extends ϕE in the cut plane
D(J±, 0). Right: ϕ+(z) −2πi ez extends ϕ−
∗= ϕ−
|{ℜe z<0} in the cut plane D(J+, 0).
Remark 10.1. [Stokes phenomenon for ϕE.] Let us consider the restriction ϕ−
∗of the above
function ϕ−to the left half-plane { ℜe z < 0 }. Using (45) we can write it as ϕ+(z) −2πi ez,
where ϕ+ is holomorphic in an open sector bisected by iR−, namely the cut plane D+ = C\iR+,
and the other term is an entire function: this provides the analytic continuation of ϕ−
∗through
the cut iR−to the whole of D+. See the third part of Figure 2.
Observe that ϕ+ ∼1 ˜ϕE in D+, in particular it tends to 0 at ∞along the directions contained
in D+, while the exponential ez oscillates along iR−and is exponentially growing in the right
half-plane: we see that, for ϕ−, the asymptotic behaviour encoded by ˜ϕE in the left half-plane
breaks when we cross the limiting direction iR−; the asymptotic behaviour of the analytic
continuation is oscillatory on iR−(up to a correction which tends to 0) and after the crossing
we ﬁnd exponential growth.
A similar analysis can be performed with ϕ+
∗= ϕ+
|{ℜe z<0} when one crosses iR+, writing it
as ϕ−(z) + 2πi ez. This is a manifestation of the Stokes phenomenon evoked in Remark 9.7.
Exercise 10.1. Use (46) to prove that ϕE is the restriction to ˜D(I, 0) of a function which is
holomorphic in the whole of ˜C. (Hint: Show that the formula z ∈˜C 7→ϕ(z) := ϕE(z e−2πim) −
2πim ez if m ∈Z and arg z ∈(2πm −3π
2 , 2πm + 3π
2 ) makes sense.) In which sectors of ˜C is the
Euler series asymptotic to this function?
Exercise 10.2. What kind of singularity has ϕE(z) when |z| →0? (Hint: Find an elementary
function L(z) such that L(z e−2πi) −L(z) = −2πi ez and consider ϕE + L.)
Observe that the Euler equation −dϕ
dz + ϕ = z−1 is a non-homogeneous linear diﬀerential
equation; the solutions of the associated homogeneous equation are the functions λ ez, λ ∈C.
By virtue of the general properties of the summation operator S θ, any Borel sum of ˜ϕE is an
analytic solution of the Euler equation. In particular, the Borel sums ϕ+ and ϕ−are solutions
each in its own domain of deﬁnition; on formula (45) we can check that their restrictions to
{ℜe z < 0} diﬀer by a solution of the homogeneous equation, as should be. In fact, any two
branches of the analytic continuation of ϕE diﬀer by an integer multiple of 2πi ez. Among all
the solutions of the Euler equation, ϕE can be characterised as the only one which tends to 0
when z →∞along a ray of direction ∈(−π
2 , π
2 ) (whereas, in the directions of (π
2 , 3π
2 ), this is no
longer a distinctive property of ϕE: all the solutions tend to 0 in those directions!).
Exercise 10.3. How can one use the so-called method of “variation of constants” to ﬁnd directly
an integral formula for the solution ϕE of the Euler equation?
24
