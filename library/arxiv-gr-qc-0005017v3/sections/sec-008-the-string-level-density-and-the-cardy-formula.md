---
doc_id: arxiv-gr-qc-0005017v3
doc_title: "arXiv:gr-qc/0005017v3 22 Aug 2000"
section_id: sec-008-the-string-level-density-and-the-cardy-formula
section_title: "The String Level Density and the Cardy Formula"
section_number: null
pages: 11-13
source_pdf: carlip-2000-log-corrections-cardy.pdf
source_sha256: c9054be254010c9c
toc_source: inferred
---
The expression (2.9) for the density of states diﬀers from the “level density” of string
theory [25], which counts the oscillator states of a string theory. In this appendix I in-
vestigate the diﬀerences, while simultaneously obtaining a useful check of the methods of
section 2.
Let us begin by using the procedure that led to Eqn. (2.9) to evaluate the “partition
function” p(n) of Ramanujan and Hardy [26], the number of partitions of an integer n into
a sum of smaller integers. It is easy to see that p(n) is also the number of oscillator states
of a bosonic string in one transverse dimension. The generating function for p(n) is
G(τ) =
X
p(n)e2πinτ =
∞
Y
n=1

1 −e2πinτ
−1
= e
2πiτ
24 η−1(τ),
(A.1)
where η(τ) is the Dedekind eta function. This is almost a chiral partition function Z(τ)
for a c = 1 conformal ﬁeld theory, but not quite: the modular transformation properties of
η(τ) diﬀer slightly from the standard conformal ﬁeld theory form. Indeed,
η−1(−1/τ) = (−iτ)−1/2η−1(τ),
(A.2)
so unlike Cardy’s partition function (2.4), the quantity e−2πiτ/24G(τ) is not exactly modular
invariant. It is straightforward to incorporate the extra factor in the transformation (A.2)
into the integral (2.6), however: one must simply replace ˜Z(−1/τ) by (−iτ)1/2 ˜Z(−1/τ).
This translates into a term f(τ0) = (−iτ0)1/2 = (−b/a)1/4 in Eqn. (2.8), giving
p(n) ∼
1
√
48neπ
√2n
3 ,
(A.3)
in exact agreement with the asymptotic results of Ramanujan and Hardy.
The generalization to a partition with N “colors” is immediate. The relevant generating
function is now
GN(τ) =
X
pN(n)e2πinτ =
∞
Y
n=1

1 −e2πinτ
−N
=

e
2πiτ
24 η−1(τ)
N
,
(A.4)
giving a factor of (−iτ0)N/2 in Eqn. (2.8) and an asymptotic behavior
pN(n) ∼1
√
2
N
24
 N+1
4
n−N+3
4
exp


2π
s
Nn
6


.
(A.5)
This can be recognized as the “level density” for a bosonic string in N transverse dimen-
sions, as ﬁrst computed by Huang and Weinberg in the context of the Veneziano model [27].
This expression and its superstring generalization have been used by Solodukhin to examine
logarithmic corrections in the string-black hole correspondence [28].
Let us now try to understand the reason for the diﬀerences between the densities of
states (2.9) in conformal ﬁeld theory and the level density (A.5). The key observation is
that the partition function for a scalar ﬁeld in conformal ﬁeld theory is not actually given
by Eqn. (A.1), but is rather [29]
Z(τ) = τ −1/4
2
e
2πiτ
24 η−1(τ),
(A.6)
where the extra factor of τ −1/4
2
comes from zeta function regularization of a determinant,
that is, from zero-modes of the boson. Under the transformation τ →−1/τ, we have
τ2 →τ2/|τ|2, and it is easily checked that the resulting factor of |τ|2 is just what is needed
to compensate for the transformation (A.2) of η(τ), restoring the Cardy formula (2.9).
The role of the zero-modes can be explored further by considering a string compactiﬁed
on a circle of radius R. The Virasoro generators L0 and ¯L0 are then [29]
L0 = 1
2
 r
2R + sR
2
+ N
¯L0 = 1
2
 r
2R −sR
2
+ ¯N,
(A.7)
where r and s are integer-valued momentum and winding numbers and N and ¯N are the
usual oscillator number operators. The level density (A.3) counts oscillator states alone,
implicitly taking r = s = 0. To incorporate the winding states, we should instead consider
the sum
ρ(∆, ¯∆) ∼
X
r,s
p
 
∆−1
2
 r
2R + sR
2!
· p
 
¯∆−1
2
 r
2R −sR
2!
.
(A.8)
Approximating the sums by integrals, we can write (A.8) in terms of modiﬁed Bessel func-
tions I1(2π
q
∆/6) and I1(2π
q
¯∆/6), and it is straightforward to check that the asymptotic
behavior of (A.8) is precisely that of a c = 1 conformal ﬁeld theory, as given by Eqn. (2.9).
The Cardy formula (2.9) can thus be understood as a total density of states, including
both the oscillator states counted by (A.5) and the winding states or zero-modes that can
contribute to ∆and ¯∆.
Appendix B.
