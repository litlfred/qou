---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-029-62-characteristic-cohomology-and-hδd
section_title: "Characteristic cohomology and H(δ|d)"
section_number: 6.2
pages: 40-42
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
We now consider the cohomology groups H n−p
0 (d|δ) for all values p = 1,...,n , and
not just for p = 1. Using again lemma 5.1 and theorem 5.1, these groups can be
described independently of the antiﬁelds. In that context, they are known as the
“characteristic cohomology groups” H n−p
char of the stationary surface Σ ∞ and deﬁne
the “higher order conservation laws”. For instance, for p = 2, they are given, in dual
notation, by “supercurrents” k[µν] such that∂µk[µν] ≈ 0, where two such supercurrents
are identiﬁed if they diﬀer on shell by an identically conser ved supercurrent: k[µν] ∼
k[µν] +∂λl[λµν] +t[µν], where t[µν] ≈ 0.
In the same way, one generalizes non-trivial global symmetr ies by considering the
cohomology groups H n
k (δ|d), for k = 1, 2,... . These groups are referred to as “higher
order (non-trivial) global symmetries”.
The deﬁnitions are such that the isomorphism between higher order conserved
currents and higher order symmetries still holds:
Theorem 6.2 One has the following isomorphisms
k <n : H n
k (δ|d) ≃H n−1
k−1 (δ|d) ≃... ≃H n−k+1
1 (δ|d) ≃H n−k
0 (d|δ) ; (6.16)
H n
n (δ|d) ≃H n−1
n−1 (δ|d) ≃... ≃H 1
1 (δ|d) ≃H 0
0 (d|δ)/R ; (6.17)
k >n : H n
k (δ|d) ≃H n−1
k−1 (δ|d) ≃... ≃H 1
k−n+1(δ|d) ≃H 0
k−n(δ) = 0 . (6.18)
6We derive and write cohomological results systematically f or the case that the cohomology under
study is computed over R. They hold analogously over C.
and
H p
k (δ|d) ≃H p−1
k−1(d|δ) for k >1 and 0 <p ≤n. (6.19)
In particular, the cohomology groups H n
k (δ|d) (1 ≤ k ≤ n) are isomorphic to the
characteristic cohomology groups H n−k
0 (d|δ) (modulo the constants for k =n).
Proof: One proves equation (6.19) and the last isomorphisms in (6.1 6), (6.17) as
Theorem 6.1. The last equality in (6.18) holds because of the acyclicity of δ in all
positive antiﬁeld numbers (see Section 5). The proof of the r emaining isomorphisms
illustrates the general technique of the descent equations of which we shall make
ample use in the sequel. Let ai
j be a δ-cocycle modulo d, δai
j +dai−1
j−1 = 0, i > 1,
j > 1. Then, dδai−1
j−1 = 0, from which one infers, using the triviality of d in form-
degreei − 1 (0 <i − 1<n ) that δai−1
j−1 +dai−2
j−2 = 0 for some ai−2
j−2. Thus, ai−1
j−1 is also a
δ-cocycle modulo d. If ai
j is modiﬁed by trivial terms ( ai
j →ai
j +δbi
j+1 +dbi−1
j ), then,
ai−1
j−1 is also modiﬁed by trivial terms. This follows again from H i−1(d) = 0. Thus the
“descent” [ ai
j] → [ai−1
j−1] from the class of ai
j inH i
j(δ|d) to the class of ai−1
j−1 inH i−1
j−1(δ|d)
deﬁnes a well-deﬁned application from H i
j(δ|d) to H i−1
j−1(δ|d). This application is both
injective (because Hj(δ) = 0) and surjective (because Hj−1(δ) = 0). Hence, the
groupsH i
j(δ|d) and H i−1
j−1(δ|d) are isomorphic.
Remark: The isomorphism H n−k+1
1 (δ|d) ≃ H n−k
0 (d|δ) (n > k) uses H n−k(d) = 0,
which is true only in the space of forms with an explicit x-dependence. If one does
not allow for an explicit x-dependence, H n−k(d) is isomorphic to the space ∧n−kR of
constant forms. The last equality in (6.16) reads then H n−k+1
1 (δ|d) ≃H n−k
0 (d|δ)/∧n−k
R.
The results on the groups H p
k (δ|d) are summarized in the table below. The ﬁrst
row contains the characteristic cohomology groups H n−p
char while F (Σ) corresponds to
the local functionals deﬁned on the stationary surface, i.e ., the equivalence classes of
n-forms depending on the original ﬁelds alone, where two such forms are identiﬁed if
they diﬀer, on the stationary surface, by a d-exactn-form,ωn
0 ∼ωn
0 +dηn−1
0 +δη n
1 . The
characteristic cohomology group H 0
char, in particular, contains the functions that are
constant when the equations of motion hold. All the cohomolo gy groupsH i
i (δ|d) along
the principal diagonal are isomorphic to H 0
char/R; those along the parallel diagonals
are isomorphic among themselves. The unwritten groups H p
k (δ|d) with k > n all
vanish.
k\p 0 1 2 ... ... n − 2 n − 1 n
0 H 0
char/R H 1
char H 2
char H n−2
char H n−1
char F (Σ)
1 0 H 0
char/R H 2
1 H n−2
1 H n−1
1 H n
1
2 0 0 H 0
char/R H n−2
2 H n−1
2 H n
2
...
...
n − 2 0 0 0 H 0
char/R H n−1
n−2 H n
n−2
n − 1 0 0 0 0 H 0
char/R H n
n−1
n 0 0 0 0 0 H 0
char/R
