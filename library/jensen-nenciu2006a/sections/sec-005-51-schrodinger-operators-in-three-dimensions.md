---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-005-51-schrodinger-operators-in-three-dimensions
section_title: "Schr¨odinger operators in three dimensions"
section_number: 5.1
pages: 21-22
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
Schr¨odinger operators in three dimensions
We ﬁrst present the results in the case where the Schr¨odinger operator acts in three di-
mensions. The point zero is classiﬁed into four cases. It may be a regular point, in which
case there is no singularity in the resolvent expansion. In the other three cases there exists
at least one non-zero solution to (−∆+ V )Ψ = 0, in the space L2,−s(R3), 1/2 < s ≤3/2.
It turns out that Ψ ∈L2(R3), if and only if ⟨V, Ψ⟩= 0, see Lemma A.2. In case there
are solutions with ⟨V, Ψ⟩̸ = 0, it is said that H has a resonance at the threshold. Among
these solutions, one can choose a distinguished one, Ψc, called the canonical zero resonance
function and all the others can be written as Ψ = αΨc + ˜Ψ with α̸ = 0 and ˜Ψ ∈L2(R3).
See the Appendix for further details.
Our ﬁrst result concerns the one channel case. Note that we take Ψ0 to be real-valued.
Theorem 5.1 (One channel case). Assume that V and W satisfy (5.3) and (5.4) with
β > 9 and γ > 5, respectively. Assume that (A1-3) holds for H = −∆+ V . Let
Xj =
Z
R3 Ψ0(x)V (x)xjdx,
j = 1, 2, 3.
(5.19)
Assume either that Xj̸ = 0 for at least one j, or that ⟨Ψ0, WΨc⟩̸ = 0. Then ν = −1, and
we have
g−1 = b2
12π(X2
1 + X2
2 + X2
3) + |⟨Ψ0, WΨc⟩|2.
(5.20)
If H does not have a resonance at the threshold, but still Xj̸ = 0 for at least one j, then
the second term in the right hand side of (5.20) should be omitted, i.e.
g−1 = b2
12π(X2
1 + X2
2 + X2
3).
(5.21)
Proof. Under our assumptions on V we have an asymptotic expansion (3.3) with N = −1,
see Theorem A.4, and furthermore
G−1 = P0V G0
3V P0 + |Ψc⟩⟨Ψc|.
(5.22)
Insert this expression into (3.11) and use the explicit kernel (A.3) together with the result
(see Lemma A.2)
Z
R3 Ψ0(x)V (x)dx = 0
(5.23)
to get (5.20).
If H does not have a resonance at the threshold, then (see Theorem A.4) the last term
in the right hand side of (5.22) should be omitted.
Remark 5.2. Let us explain through an example the signiﬁcance of the conditions in the
theorem. Take
V (x) =
(
−V0,
if |x| ≤1,
0,
if |x| > 1.
21
Here V0 > 0 is a parameter. By adjusting this parameter, one can get a radial solution to
(−∆+V )ψ = 0 for any angular momentum ℓ= 0, 1, . . ., which decays as |x|−ℓ, as |x| →∞.
Thus for ℓ= 0 we get a zero resonance. For ℓ= 1 we get zero eigenvalues, such that at
least one Xj̸ = 0, see (5.19). For ℓ≥2 all Xj = 0. For ℓ≥1 the eigenvalue at zero is
not simple. Examples with a simple zero eigenvalue can be obtained using only the radial
part, see Remark 5.11. Note that in order to get ⟨Ψ0, WΨc⟩̸ = 0 one will have to take a
non-radial perturbation W.
Concerning the two channel case we have the following result.
Theorem 5.3 (Two channel case). Assume that V and W satisfy (5.3) and (5.4) with
β > 9 and γ > 5, respectively.
(i) Assume that −∆+ V has neither a threshold resonance nor a threshold eigenvalue.
Then ν ≥1, and we have
g1 = −1
4π |⟨W12, (I + G0
0V )−11⟩|2.
(5.24)
(ii) Assume that −∆+ V has a threshold resonance, and no threshold eigenvalue. Let
Ψc denote the canonical zero resonance function. Assume that ⟨W12, Ψc⟩̸ = 0. Then
ν = −1, and
g−1 = |⟨W12, Ψc⟩|2.
(5.25)
Proof. In the two channel case we have Ψ0 = [ 0
1 ]. We start with part (i). We get the re-
quired resolvent expansion (3.3) from Theorem A.3. Under the assumption on the potential
V (3.3) holds for N = 1 and
G1 =
−1
4π |(I + G0
0V )−11⟩⟨(I + G0
0V )−11|
0
0
0

,
Now the proof consists in combining this expression with the deﬁnition (3.11) and the
matrix W. This leads to the result stated in part (i). Concerning part (ii), then we use
Theorem A.4 (see (A.19)) and perform the same computations as for part (i).
Remark 5.4. Note that the function ψ = (I + G0
0V )−11 satisﬁes (−∆+ V )ψ = 0 in the
sense of distributions. Thus it is a generalized zero energy eigenfunction. Compare with
the discussion in [4].
