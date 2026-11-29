---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-007-53-schrodinger-operators-on-the-half-line-with-ℓ
section_title: "Schr¨odinger operators on the half line with ℓ≥1"
section_number: 5.3
pages: 25-28
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
Schr¨odinger operators on the half line with ℓ≥1
In this subsection we consider the operator
H0,ℓ= −d2
dr2 + ℓ(ℓ+ 1)
r2
,
ℓ= 1, 2, . . . ,
(5.47)
on the space H = L2(R+). It will provide us with examples of resolvent expansions, where
we can verify Assumption (A5) with ν ≥3 odd and arbitrarily large. Note that the cases
ν = −1 and ν = 1 were covered in the preceding sections.
25
It is well-known that the operator H0,ℓis essentially selfadjoint on C∞
0 ((0, ∞)). We now
give the integral kernel of the resolvent (H0,ℓ+ κ2)−1. To this end we need some results
on special functions. We denote by jℓ(z) the spherical Bessel functions of the ﬁrst kind,
and by h(1)
ℓ(z) the spherical Bessel functions of the third kind. We follow the notation and
normalizations given in [1, Section 10.1]. We then deﬁne
uℓ(z) = zjℓ(z),
wℓ(z) = izh(1)
ℓ(z).
We need the expansions of these two functions around zero. Using [1, (9.1.10),(10.1.1)],
we get after some simpliﬁcations,
uℓ(z) = zℓ+12ℓ
∞
X
k=0
(−1)k(k + ℓ)!
k!(2(k + ℓ) + 1)!z2k
(5.48)
For the function wℓ(z) we change the variable to get a simpliﬁed expression. Using [1,
(10.1.16)], we get, computing as in [17],
wℓ(iζ) = i−ℓζ−ℓ
∞
X
n=0
dnζn,
(5.49)
dn = (−1)n−1
ℓ
X
k=0
k≥ℓ−n
(ℓ+ k)!(−2)−k
k!(ℓ−k)!
1
(n −ℓ+ k)!.
(5.50)
We recall from [17] the following result on the expansion coeﬃcients of h(1)
1 . Note that we
have not made the ℓ-dependence in dn explicit, in order to avoid a complicated notation.
Lemma 5.7. The coeﬃcients (5.50) have the following property
dn = 0
for n = 1, 3, . . . , 2ℓ−1.
(5.51)
We now recall (see any standard text, for example [3, 26]) that the kernel of the resolvent
is given as
(H0,ℓ+ κ2)−1(r, r′) = −i
κuℓ(iκr<)wℓ(iκr>).
(5.52)
Here we have introduced the standard notation
r> = max{r, r′},
r< = min{r, r′}.
(5.53)
The expansion results for uℓand wℓthen lead to asymptotic expansions for the resol-
vents. We keep the same notation as in the previous subsection, so we introduce the weight
function ργ(r) = ⟨r⟩−γ/2, now for r ∈R+.
Proposition 5.8. Assume that γ > 2p + 3. We then have an expansion
ργ(H0,ℓ+ κ2)−1ργ =
p−1
X
j=0
κj eGj + κprp(κ).
(5.54)
26
Here the expansion coeﬃcients are bounded operators on H, and the error term rp(κ) is
uniformly bounded for κ small. We have
eGj = 0,
j = 1, 3, . . . , 2ℓ−1.
(5.55)
We have the following integral kernel expressions (assuming γ > 2ℓ+ 5)
eG0(r, r′) = ργ(r)(r<)ℓ+1(r>)−ℓ
2ℓ+ 1
ργ(r′),
(5.56)
eG2(r, r′) = ργ(r)(r<)ℓ+1(r>)−ℓ
2ℓ+ 1

−1
2(r<)2 +
ℓ
2ℓ−1(r>)2

ργ(r′),
(5.57)
eG2ℓ+1(r, r′) = 2ℓℓ!d2ℓ+1
(2ℓ+ 1)!ργ(r)(−r · r′)ℓ+1ργ(r′).
(5.58)
Proof. The results (5.48), (5.49), and (5.52) yield, after some computations, the existence
of an asymptotic expansion of the form given in (5.54). The result (5.55) is a consequence
of Lemma 5.7, since the expansion of z−ℓ−1uℓ(z) only contains even powers of z. The kernel
expressions follow after some tedious computations, which we omit. In the expression for
(5.58) we used the relation r< · r> = r · r′.
We can now describe our results. We consider the two channel set-up, where we now
take the Hilbert space H = L2(R+) ⊕C, and replace (5.5) by
H =

H0,ℓ
0
0
0

.
(5.59)
Theorem 5.9 (Two channel case). Consider the two channel case with H given by
(5.59). Assume that W given by (5.6) satisﬁes (5.8) with γ > 2ℓ+ 5. Assume that
⟨W12, rℓ+1⟩̸ = 0.
Then we have ν = 2ℓ+ 1 and
gν = (−1)ℓ+1

√π
2ℓ+1Γ(ℓ+ 3
2)
2
|⟨W12, rℓ+1⟩|2,
(5.60)
where Γ denotes the usual Gamma function.
Proof. We insert the expansion coeﬃcients into (3.11), and after some simple computations,
the result follows. A computer algebra computation using (5.50) yields the closed form of
the coeﬃcient, given in the theorem.
Remark 5.10. The above result should be compared with the results in [4]. Here the same
Hamiltonian is investigated using analytic continuation of the resolvent. The expression in
(5.60) agrees with the one in [4].
27
Remark 5.11. One can also consider the operator
H = −d2
dr2 + ℓ(ℓ+ 1)
r2
+ V (r),
(5.61)
where V decays suﬃciently rapidly at inﬁnity. The analysis of the threshold can be carried
out along the same lines as above. In this case one can get a simple eigenvalue at the
threshold for suitable V . The detailed analysis shows that also in the one channel case one
can get examples, where (A5) is satisﬁed with ν arbitrarily large.
Remark 5.12. The results obtained here are similar to those in [17] for −∆+ V on
L2(Rm), m ≥5 and odd. The free Schr¨odinger operator has an asymptotic expansion with
coeﬃcients having the same properties as above. The link between the two cases is given
by m = 2ℓ+ 3. One could use the results in [17] to get one channel examples similar to
those mentioned in the previous remark.
