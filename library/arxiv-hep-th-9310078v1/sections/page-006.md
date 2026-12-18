---
doc_id: arxiv-hep-th-9310078v1
doc_title: "arXiv:hep-th/9310078v1 14 Oct 1993"
section_id: page-006
section_title: "Page 6"
section_number: null
pages: 6-6
source_pdf: 9310078v1.pdf
source_sha256: cafecd5f7a42772e
toc_source: undetermined
doc_brief: "arXiv:hep-th/9310078v1 14 Oct 1993 — 15 sections: Page 1; Page 2; Page 3"
---
6 SUSUMU ARIKI, TOMOHIDE TERASOMA, AND HIROFUMI YAMADA
Proof. (1) It is a direct consequence of the deﬁnition of T −1
k .
(2) Use the descending induction on k. The case k = n is nothing but the case
k = n in (1). If
T −1
k · · ·T −1
n (i2, · · · , in, i1) ≡q−µi1 (k)(i2, · · · , ik−1, i1, ik, · · · , in)
mod Wj+1,k−1,
then we have
T −1
k−1T −1
k · · · T −1
n (i2, · · · , in, i1) ≡q−µi1 (k−1)(i2, · · · , ik−2, i1, ik−1, ··, in)
mod ( Wj+1,k−2 + T −1
k−1Wj+1,k−1).
Since T −1
k−1Wj+1,k−1 ⊂ Wj+1,k−2 by (1), the induction proceeds.
(3) By putting k = 2 in (2), we have
T −1
2 · · · T −1
n θ̟(i1, · · · , in) ≡ ui1 (i1, · · · , in) mod Wj+1,1.
If i1 > j , then ( i1, · · · , in) ≡ 0 mod Wj+1,1. Thus we have T1(i1, · · · , in) ∈ Wj,1
and
T1(i1, · · · , in) ≡ uj(i1, · · · , in) mod Wj+1,1.
Therefore ( T1 − uj)Wj,1 ⊂ Wj+1,1.
(4) We have ( T1 − ur) · · · (T1 − u1)W1,1 ⊂ (T1 − ur) · · ·(T1 − uk)Wk,1 for 1 ≤ k ≤ r,
which means ( T1 − u1) · · ·(T1 − ur) = 0. □
Lemma 2.3.
(1) θTj = Tj−1θ and ̟Tj = Tj̟ for j ≥ 3.
(2) θ2T2 = Tnθ2 and θ−1̟θ̟T 2 = T2θ−1̟θ̟ .
(3) T1T2T1 = (T −1
2 · · · T −1
n )(T −1
2 · · · T −1
n−1)(θ̟)2.
(4) We have
(T −1
2 · · · T −1
n )(T −1
2 · · · T −1
n−1)Tn
= (T −1
2 · · · T −1
k )(T −1
2 · · · T −1
k−1)Tk(T −1
k+1 · · ·T −1
n )(T −1
k · · ·T −1
n−1)
for k ≥ 3.
(5) T1T2T1T2 = T2T1T2T1.
Proof. (1) and (2) are direct consequences of the deﬁnition of θ and ̟.
(3) By (1), we have
T1T2T1 = (T −1
2 · · · T −1
n )θ̟(T −1
3 · · · T −1
n )θ̟
= (T −1
2 · · · T −1
n )θ(T −1
3 · · · T −1
n )̟θ̟
= (T −1
2 · · · T −1
n )(T −1
2 · · · T −1
n−1)(θ̟)2.
(4) Use the descending induction on k. It is obvious when k = n. For k ≥ 3, we
have
(T −1
2 · · · T −1
k )(T −1
2 · · · T −1
k−1)Tk(T −1
k+1 · · · T −1
n )(T −1
k · · · T −1
n−1)
= (T −1
2 · · · T −1
k−1)(T −1
2 · · · T −1
k−2)×
(T −1
k T −1
k−1Tk)(T −1
k+1 · · · T −1
n )(T −1
k · · · T −1
n−1)
= (T −1
2 · · · T −1
k−1)(T −1
2 · · · T −1
k−2)×
(Tk−1T −1
k T −1
k−1)(T −1
k+1 · · · T −1
n )(T −1
k · · · T −1
n−1)
= (T −1
2 · · · T −1
k−1)(T −1
2 · · · T −1
k−2)Tk−1(T −1
k · · · T −1
n )(T −1
k−1T −1
k · · · T −1
n−1)
