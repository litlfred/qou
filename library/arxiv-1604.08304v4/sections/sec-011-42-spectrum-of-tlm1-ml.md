---
doc_id: arxiv-1604.08304v4
doc_title: "STOCHASTIC R MATRIX FOR Uq(A(1) n )"
section_id: sec-011-42-spectrum-of-tlm1-ml
section_title: "Spectrum of T(l|m1,…, mL)"
section_number: 4.2
pages: 16-17
source_pdf: arxiv-1604.08304v4.pdf
source_sha256: cd1ce8a4348f752c
toc_source: outline
---
Markov matrix T (l|m1,...,m L) in (39). Under the specialization z =ql and wi =qmi, the second term
in (69) vanishes, therefore the eigenvalue formula takes the fact orized form
Λ(l,ql| m1,...,mL
qm1,...,qmL ) = Qn(q2l)
Qn(1) =
Nn∏
j=1
1 −q2lu(n)
j
1 −u(n)
j
(70)
in terms of u(n)
j ’s that are determined from the specialized Bethe equation:
−
L∏
i=1
(
1 −u(n)
j
1 −q2miu(n)
j
) δa,n
=q2Na+1−2Na
Qa−1(q−1/u(a)
j )Qa(q2/u(a)
j )Qa+1(q−1/u(a)
j )
Qa−1(q/u(a)
j )Qa(q−2/u(a)
j )Qa+1(q/u(a)
j )
. (71)
4.3. Spectrum of T(λ |µ 1, . . . , µ L). The Markov transfer matrix T(λ|µ1,...,µ L) was deﬁned in (37).
Below we write down a natural extrapolation of the results in the pre vious subsection in view of the
correspondence (27) although their rigorous derivation is yet to b e supplied.
The eigenvalues Λ( λ|µ1,...,µ L) of T(λ|µ1,...,µ L) and the Bethe equation are given by
Λ(λ|µ1,...,µ L) =
Nn∏
j=1
1 −λ−1u(n)
j
1 −u(n)
j
, (72)
−
L∏
i=1
(
1 −u(n)
j
1 −µ−1
i u(n)
j
) δa,n
=
Na−1∏
k=1
u(a)
j −u(a−1)
k
u(a)
j −qu(a−1)
k
Na∏
k=1
u(a)
j −qu(a)
k
qu(a)
j −u(a)
k
Na+1∏
k=1
qu(a)
j −u(a+1)
k
u(a)
j −u(a+1)
k
, (73)
where q1/2 has been avoided by replacing u(a)
j in (71) |q→q1/ 2 with q(n−a)/2u(a)
j .
4.4. Spectrum of τ (λ |µ ), H and ˆH. Let us further specialize (72) and (73) so as to ﬁt τ (λ|µ) in
(41). By setting µi =µ, the eigenvalues of τ (λ|µ) (denoted by the same symbol) and the relevant Bethe
equation are given by
τ (λ|µ) =
Nn∏
j=1
1 −λ−1u(n)
j
1 −u(n)
j
, (74)
−
(
1 −u(n)
j
1 −µ−1u(n)
j
) Lδa,n
=
Na−1∏
k=1
u(a)
j −u(a−1)
k
u(a)
j −qu(a−1)
k
Na∏
k=1
u(a)
j −qu(a)
k
qu(a)
j −u(a)
k
Na+1∏
k=1
qu(a)
j −u(a+1)
k
u(a)
j −u(a+1)
k
. (75)
When n = 1, these results reduce to [27, eq.(38) and Bethe eq. on p17] by r eplacing (u(1)
j ,µ,λ ) with
(νuj,ν,ν/µ ). From (60), eigenvalues of the continuous time Markov matrices H and ˆH (denoted by the
STOCHASTIC R MATRIX 17
same symbols) are obtained by diﬀerentiation with respect to λ. Since the Bethe roots are independent
of λ, they are given by
H = −ǫ
Nn∑
j=1
µ−1u(n)
j
1 −u(n)
j
, ˆH =ǫ
Nn∑
j=1
u(n)
j
µ −u(n)
j
(76)
in terms of solutions to the same Bethe equation (75). One can dete ct the “spectral equivalence” implied
by (62) also from the Bethe ansatz result here. Denote the syste m of Bethe equations (75) symboli-
cally by B({u(a)
j },q,µ ) and the eigenvalue formulas (76) by H({u(n)
j },ǫ,µ ) and ˆH({u(n)
j },ǫ,µ ). Then
it is easy to see that B({u(a)
j },q,µ ) is equivalent to B({v(a)
j },q −1,µ −1) with v(a)
j = µ−1qn−au(a)
j and
µ−1H({v(n)
j }, −ǫ,µ −1) = ˆH({u(n)
j },ǫ,µ ).
