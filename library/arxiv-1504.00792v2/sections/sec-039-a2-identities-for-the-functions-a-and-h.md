---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-039-a2-identities-for-the-functions-a-and-h
section_title: "A.2 Identities for the functions A and H"
section_number: null
pages: 60-62
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Recall the deﬁnition of the function A(·|k), see Equation (8) of Section 2.2,
A(u|k) = 1
k′
(
Dc(u|k) +E−K
K u
)
, where Dc(u|k) =
∫ u
0
dc2(v|k) dv.
Lemma 44. The function A(·|k) is odd and satisﬁes the following identities:
• A(K−u|k) =−A(u|k) + 1
k′ ns(u|k) dc(u|k), (60)
• A(v−u|k) = A(v|k)− A(u|k)−k′ sc(u|k) sc(v|k) sc(v−u|k), (61)
• A(u + 2K|k) = A(u|k), (62)
• A(u + 2iK′|k) = A(u|k) + iπ
k′K, (63)
• dA
du (u|k) = dc2(u|k)
k′ − K−E
k′K . (64)
Proof. Consider Jacobi epsilon function E(·|k), see also [Law89, 3.4.25],
∀u∈ C, E(u|k) =
∫ u
0
dn2(v|k) dv. (65)
Performing the change of variable u→ iu in E(iu|k′) and using Jacobi imaginary transfor-
mation (56), the function A can be expressed as
A(u|k) =− i
k′ E(iu|k′) +E−K
k′K u. (66)
The function A is odd because E is. Moreover, Jacobi epsilon function satisﬁes the following:
• E(−u +iK′|k) =−E(u|k) +i(K′−E′)− cs(u|k) dn(u|k), ([Law89, 3.6.17]) (67)
• E(v−u|k) = E(v|k)− E(u|k) +k2 sn(u|k) sn(v|k) sn(v−u|k), ([Law89, 3.5.14]) (68)
• E(2K|k) = 2E, E(2iK′|k) = 2i(K′−E′), ([Law89, 3.6.22]). (69)
60
We ﬁrst prove (60). From Identities (66) and (67), we have
A(−u +K|k) + A(u|k) =− i
k′ (E(−iu +iK|k′) + E(iu|k′)) +E−K
k′
=− i
k′ (i(K−E)− cs(iu|k′) dn(iu|k′)) +E−K
k′
= i
k′ cs(iu|k′) dn(iu|k′).
The proof is concluded using Jacobi imaginary transformation (56). We turn to the proof of
(61). Using the deﬁnition of A( v−u|k) and Identity (68) evaluated at k′, we have:
A(v−u|k) = A(v|k)− A(u|k)−ik′ sn(iu|k′) sn(iv|k′) sn(i(v−u)|k′).
The proof is again concluded using Jacobi imaginary transformation (56). We now move to
the proof of (62) and (63). From (69) used with k′ instead of k, we have
A(2K|k) =− i
k′ E(2iK|k′) + 2E−K
k′ =− i
k′ 2i(K−E) + 2E−K
k′ = 0,
A(2iK′|k) =− i
k′ (E(−2K′|k′)) + 2iK′(E−K)
k′K =− i
k′ (−2E′) + 2iK′(E−K)
k′K = iπ
k′K,
where the last equality is a consequence of Legendre’s identity (6). The proof of (62) (resp.
(63)) is concluded using (61) evaluated at −u and 2K (resp.−u and 2iK′).
Finally, Equation (64) readily follows from (66).
Recall the deﬁnition of the function H(u|k) = −ik′K′
π A(iu
2|k′), see (9).
Lemma 45. The function H(·|k) satisﬁes the following properties:
• H(u + 4K|k) =H(u|k) + 1,
• H(u + 4iK′|k) =H(u|k),
• lim
k→0
H(u|k) = u
2π,
• H has a simple pole in the rectangle [0, 4K] + [0, 4iK′], at 2iK′, with residue 2K′
π .
Proof. The ﬁrst two properties of Lemma 45 immediately follow from using (62) and (63) in
(9). The limit of H as k→ 0 is computed using the alternative expression (66):
H(u|k) =−ik′K′
π A
(iu
2
⏐⏐⏐k′
)
= K′
π
(
E
(u
2
⏐⏐⏐k
)
+ E′−K′
K′
u
2
)
.
We conclude using the fact that lim k→0 E(u|k) = u, see (65) and Section 2.2, together with
limk→0E′(k) = 1.
Finally, dc has a simple pole at K with residue 1, hence by (7) the same holds true for Dc.
Accordingly Dc(iu
2|k′) has a pole of order 1 at −2iK′ with residue−2i. Using the expression
(8) as well as the fact that H is odd completes the proof.
61
