---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-5
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
Introduction
The main purpose of this paper is to study the following question. Consider a Schr¨odinger
operator
H = −∆+ V
on L2(R3),
where for the moment we assume that V ∈C∞
0 (R3). The essential spectrum of H is the
half line [0, ∞), and it is well-known that this spectrum is purely absolutely continuous.
H may have a ﬁnite number of negative eigenvalues, and there may also be an eigenvalue
∗Department of Mathematical Sciences, Aalborg University, Fredrik Bajers Vej 7G, DK-9220 Aalborg
Ø, Denmark. E-mail: matarne@math.aau.dk
†MaPhySto – A Network in Mathematical Physics and Stochastics, funded by the Danish National
Research Foundation.
‡Department of Theoretical Physics, University of Bucharest, P. O. Box MG11, 76900 Bucharest,
Romania. E-mail: nenciu@barutu.fizica.unibuc.ro
§Institute of Mathematics “Simion Stoilow” of the Romanian Academy, P.O.Box 1-764, RO-014700
Bucharest, Romania. E-mail: Gheorghe.Nenciu@imar.ro
1
at the threshold zero. Suppose that zero is a nondegenerate eigenvalue with normalized
eigenfunction Ψ0. Let W ∈C∞
0 (R3), and assume that it is nonnegative. Consider for small
ε > 0 the family of Hamiltonians
H(ε) = H + εW.
Since the perturbation is nonnegative, the zero eigenvalue cannot become an isolated nega-
tive eigenvalue, and since it is well-known that H(ε) cannot have eigenvalues embedded in
(0, ∞), only two possibilities remain. Zero can remain an eigenvalue, or it can disappear.
In the latter case one expects that it becomes a resonance. This is the kind of question
that we will study.
The existence of the resonance can be veriﬁed in several ways, depending upon the
“deﬁnition” of what a resonance is. One may look at this question in the spectral form.
Thus one looks at a meromorphic continuation of the resolvent in some sense, and expects
to ﬁnd a pole close to zero in the complex energy plane. One can also study the question
from the time-dependent point of view. Here one looks at the behavior of ⟨Ψ0, e−itH(ε)Ψ0⟩,
which describes the survival probability for e−itH(ε)Ψ0, i.e. the probability to remain in the
state Ψ0 at time t. The resonance will then manifest itself in the form of a behavior of the
type
⟨Ψ0, e−itH(ε)Ψ0⟩= e−itλ(ε) + δ(ε, t),
t > 0,
(1.1)
i.e. corresponding to a metastable state. Here λ(ε) = x0(ε) −iΓ(ε) with x0(ε) > 0 and
Γ(ε) > 0 and, as far as a resonance deﬁned in the spectral sense exists, should coincide
with the resonance position. The error term in (1.1) should satisfy δ(ε, t) →0 as ε →0.
Our main theorem gives conditions on H and W that lead to such results, with ex-
pressions for the leading terms in x0(ε) and Γ(ε), as ε →0. In the case of an eigenvalue
embedded in the interior of the absolutely continuous spectrum, formulae for computing
the leading term in Γ(ε) are often referred to as the Fermi Golden Rule. Thus we ﬁnd
versions of the Fermi Golden Rule in the case, where the eigenvalue is embedded at a
threshold.
Let us give an outline of the main results, referring to the theorems for precise as-
sumptions and conditions. The results are obtained in a semi-abstract framework. One
of the main tools needed is the asymptotic expansion of the resolvent R(z) = (H −z)−1
around zero. It is convenient to use the variable κ = −i√z, z ∈C \ [0, ∞). We assume an
expansion of the form
R(−κ2) = 1
κ2 P0 +
N
X
j=−1
κjGj + O(κN+1)
(1.2)
as κ →0.
This type of expansion is known to hold for Schr¨odinger operators in odd
dimensions, with suﬃciently rapidly decaying V . The expansion holds in the topology of
bounded operators between weighted L2-spaces. See [18, 17, 25, 19]. For the perturbation
W we assume that it decays suﬃciently rapidly, and as a crucial condition, we require
b = ⟨Ψ0, WΨ0⟩> 0.
(1.3)
2
We do not assume that W is nonnegative. We assume that there exists an odd integer ν,
such that
gν = ⟨Ψ0, WGνWΨ0⟩̸ = 0,
Gj = 0,
j = −1, 1, 3, . . . , ν −2.
Our main abstract result then states that (1.1) holds. Furthermore, we have the estimate
|δ(ε, t)| ≤Cεp(ν),
with p(ν) = min{2, (2 + ν)/2}. We have the expansions
Γ(ε) = −iν−1gνbν/2ε2+(ν/2)(1 + O(ε)),
x0(ε) = bε(1 + O(ε)),
as ε →0. The proof of these results is based on the representation
⟨Ψ0, e−itH(ε)Ψ0⟩= lim
η↘0
1
π
Z
e−itx Im⟨Ψ0, (H(ε) −x −iη)−1Ψ0⟩dx.
The idea is ﬁrst to localize to an interval Iε ⊆( 1
2bε, 3
2bε), depending on ε and ν, and then,
by using the resolvent expansion, replace the term
Im⟨Ψ0, (H(ε) −x −iη)−1Ψ0⟩
in the integrand by a Lorentzian function
Γ(ε)
(x −x0(ε))2 + Γ(ε)2.
To obtain this approximation we use the Schur-Livsic-Feshbach-Grushin (SLFG for short)
formula to localize the essential terms. During all steps one has to control the errors. The
detailed computations then lead to the result outlined above.
We apply these semi-abstract results to a number of cases involving Schr¨odinger oper-
ators in three and one dimensions, and on the half line. We consider both the one channel
and the two channel cases. As an example of the type of results obtained, assume as above
that H = −∆+ V on L2(R3) has zero as a nondegenerate eigenvalue (and no threshold
resonance), with Ψ0 a normalized real-valued eigenfunction. Let
Xj =
Z
R3 Ψ0(x)V (x)xjdx,
j = 1, 2, 3.
Assume that at least one Xj̸ = 0. Then ν = −1, and we have
g−1 = b2
12π(X2
1 + X2
2 + X2
3).
There is a large literature concerned with establishing the spectral form of the Fermi
Golden Rule in a rigorous framework.
In particular, using dilation-analyticity, it was
3
established in [30], in a large number of cases, including atoms and molecules. See also
the discussion in [29]. The case of bound states embedded at a threshold is much less
studied. The coupling constant case has been studied by several authors, see for example
[28, 11, 12]. To compare with our results, one has to take W = −V , in order to satisfy
(1.3), since (−∆+V )Ψ0 = 0 implies ⟨Ψ0, V Ψ0⟩= ⟨Ψ0, ∆Ψ0⟩< 0. Then the explicit results
in [11] correspond to our case ν = −1, and the results agree. The spectral form of the
resonance problem has been studied near band edges for periodic Schr¨odinger operators in
the semi-classical limit, in [23]. A general framework for a uniﬁed treatment of resonances
and eigenvalues near thresholds has been given in [13], using meromorphic continuation of
resolvents. The ﬁrst paper to rigorously establish the time-dependent form above, with a
remainder estimate, was the one by Skibsted [32].
The only work in the spectral form directly related to our study that we are aware of
(even at a nonrigorous level), is that of Baumgartner [4], where some simpliﬁed two-channel
models are considered. In these cases explicit computations can be performed, and one can
explain how the usual Fermi Golden Rule has to be modiﬁed to be applied in the threshold
case.
The time-dependent approach has been developed much later.
Let us remark that
here there is no need of an analytic continuation. The time-dependent approach, without
analyticity, was initiated in [27] and continued in [21]. In [15] it was investigated how
to get a better error term by using the perturbation theory in the spirit of Simon [30]
in the dilation-analytic framework.
In addition, again using the analytic continuation
of the resolvent, the Fermi Golden Rule has been rigorously established in some models
of quantum ﬁeld theory and open systems (see [7, 16], and references therein).
More
recently, a number of authors have developed a general time-dependent approach, without
analyticity, see for example [22, 34, 33, 24, 6, 35]. As far as we can determine, none of
these approaches can be applied directly to the threshold eigenvalue case. (See however the
remarks in [33, 6] concerning some examples of Schr¨odinger operators in high dimensions.)
It should be noted that all the time-dependent approaches (except [15]) use the SLFG
formula in some form, or something equivalent to it. As we already said, we also rely
heavily on the SLFG formula.
As in [4] one may describe the results stated above as explaining how the usual Fermi
Golden Rule has to be modiﬁed to be applied in the threshold case.
In the case of a
resonance arising from the perturbation of an eigenvalue embedded in the continuum, one
ﬁnds that the imaginary part of the resonance behaves generically like ε2 as ε →0. We ﬁnd
the behavior ε2+(ν/2), ν = −1, 1, . . ., which is quite diﬀerent. In particular, for ν ≥1 the
resonance arising from the threshold eigenvalue has a larger lifetime than one arising from
an eigenvalue embedded in the continuum, i.e. one has an enhancement of the lifetime.
On the contrary, for ν = −1 the lifetime is smaller, i.e. one has an enhancement of the
decay. This is clearly seen in the two channel case, when a threshold resonance is present
in the open channel, and can be explained heuristically as the eﬀect of the increase, due
to the threshold resonance, of the density of states near the threshold.
Let us brieﬂy outline the contents of the paper. In Section 2 we give the SLFG formula,
and introduce the factorization method. In Section 3 we give our semi-abstract results,
4
modelled on Schr¨odinger operators in odd dimensions. The main result is stated as Theo-
rem 3.7. In Section 4 we give some results on the case where the eigenvalue is embedded
in the continuum, sharpening (when no analytic continuation is available) the existing es-
timates on supt>0 |δ(ε, t)| . In the diﬀerentiable case, as far as the dependence upon ε is
concerned, our estimate on supt>0 |δ(ε, t)| is optimal. Let us note that these results are
applicable to Schr¨odinger operators in both even and odd dimensions.
Then in Section 5 we verify the assumptions in Section 3 in a number of cases: (i) A
Schr¨odinger operator on L2(R3), both in the one channel and the two channel cases. (ii)
A Schr¨odinger operator on L2(R). Here it only makes sense to consider the two channel
case, since for rapidly decaying potentials zero cannot be an eigenvalue. (iii) The operator
−d2/dr2 + ℓ(ℓ+ 1)r−2 on L2(R+). The results in this subsection relate directly to [4,
Section V]. In all cases we determine the values of ν and compute gν explicitly. Finally,
for the reader’s convenience, in the Appendix we reobtain the results we need from [18], in
the framework given in [19].
We conclude the introduction with the remark that in the case of a threshold eigenvalue
embedded in the continuum, as can be seen in atoms and molecules, one can combine the
approaches in Sections 3 and 4, to obtain results, which we refrain from stating in detail.
