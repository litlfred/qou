---
doc_id: arxiv-1704.05621v2
doc_title: "PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS OF q-EHRHART POLYNOMIALS"
section_id: sec-003-4-proof-of-theorem
section_title: "Proof of Theorem ??"
section_number: 4
pages: 9-12
source_pdf: arxiv-1704.05621v2.pdf
source_sha256: 22311cc263e08d51
toc_source: outline
doc_brief: "PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS OF q-EHRHART POLYNOMIALS — Recently, Chapoton found a q-analog of Ehrhart polynomials, which are polynomials in x whose coeﬃcients are rational"
---
In this section we assume that P is a naturally labeled poset on {1, 2, . . . , m}
and b1 ≤ b2 ≤ · · · ≤ bm is the increasing rearrangement of mc(1) , . . . ,mc(m).
For a polynomial f (q) in q, deﬁne
qmax(f (q)) = max {i : [qi]f (q) ⁄= 0},
qmin(f (q)) = min {i : [qi]f (q) ⁄= 0}.
10 JANG SOO KIM AND U-KEUN SONG
When f (q) = 0, we use the following convention:
qmax(0) = −∞, q min(0) = ∞.
Recall that
FP (q, x) =
∑
π∈L(P )
qmaj(π)
m∏
i=1
([i − des(π)]q + qi−des(π)x)
=
m−1∑
s=0
∑
π∈L(P ),des(π)=s
qmaj(π)
m∏
i=1
(qi−sx + [i − s]q).
Since P is naturally labeled, L(P ) contains the identity permutation. Therefore,
(8) FP (q, x) = A + B,
where
A =
m∏
i=1
(qix + [i]q),
B = x
m−1∑
s=1
∑
π∈L(P ),des(π)=s
qmaj(π)−(s
2)
s−1∏
i=1
(x − [i]q)
m−s∏
i=1
(qix + [i]q).
Since [ x0]FP (q, x) = [ x0]A = [m]q!, we have
qmax([x0]FP (q, x)) =
( m
2
)
, q min([x0]FP (q, x)) = 0 .
Therefore, in order to prove Theorem 2.5, it suﬃces to show the fo llowing two
propositions.
Proposition 4.1. For 1 ≤ k ≤ m, we have
qmax([xk]FP (q, x)) =
( m
2
)
+ k.
Proposition 4.2. For 1 ≤ k ≤ m, we have
qmin([xk]FP (q, x)) = b1 + · · · + bk.
Proof of Proposition 4.1. By (8), it is enough to show that
(9) qmax([xk]A) =
( m
2
)
+ k,
(10) qmax([xk]B) <
( m
2
)
+ k.
In order to get the largest power of q, when we expand the product in A, we must
select qix or qi−1. This implies (9).
PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS 11
To prove (10), consider π ∈ Sm with des( π) = s ≥ 1. Then
qmax
(
[xk−1]qmaj(π)−(
s
2)
s−1∏
i=1
(x − [i]q)
m−s∏
i=1
(qix + [i]q)
)
≤
s∑
i=1
(m − i) −
( s
2
)
+
s−1∑
i=1
(i − 1) +
m−s∑
i=1
(i − 1) + (k − 1)
=
( m
2
)
− (s − 1) + (k − 1) <
( m
2
)
+ k.
Therefore, we obtain (10). □
The rest of this section is devoted to proving Proposition 4.2.
For π ∈ Sm with des( π) = s ≥ 1 and an integer 1 ≤ k ≤ m, let
(11) t(π, k) = [ xk−1]qmaj(π)−(
s
2)
s−1∏
i=1
(x − [i]q)
m−s∏
i=1
(qix + [i]q).
Then we always have
(12) qmin(t(π, k)) ≥ maj(π) −
( des(π)
2
)
.
We need the following two lemmas.
Lemma 4.3. Let π ∈ Sm with des(π) = s ≥ 1. Then, for s ≤ k ≤ m, we have
qmin(t(π, k)) = maj( π) − ks +
( k + 1
2
)
.
Proof. It is easy to see that the smallest power of q in [ xk−1]t(π, k) is obtained if
and only if we select xs−1 in the ﬁrst product and q1+2+···+(k−s)xk−s in the second
product in (11). Thus, we obtain
qmin(t(π, k)) = maj( π) −
( s
2
)
+
( k − s + 1
2
)
,
which is equivalent to the lemma. □
Lemma 4.4. Let P be a naturally labeled poset on {1, 2, . . . , m}. Suppose that P
is not a chain. Then, for 1 ≤ k ≤ m, we have
qmin([xk]B) = min
{
maj(π) − k des(π) +
( k + 1
2
)
: π ∈ L(P ), 1 ≤ des(π) ≤ k
}
.
Proof. Let
m1 = min{qmin(t(π, k)) : π ∈ L(P ), 1 ≤ des(π) ≤ k},
m2 = min{qmin(t(π, k)) : π ∈ L(P ), des(π) ≥ k + 1}.
By (12), for π ∈ L(P ) with des( π) ≥ k + 1, we have
qmin(t(π, k)) ≥ maj(π) −
( des(π)
2
)
.
12 JANG SOO KIM AND U-KEUN SONG
By Lemma 3.1, we can ﬁnd σ ∈ L(P ) such that Des( σ) = Des( π) \ {max(Des(π))}.
Since max(Des( π)) ≥ des(π), we have
maj(π) −
( des(π)
2
)
≥ maj(σ) + des(π) −
( des(π)
2
)
> maj(σ) −
( des(σ)
2
)
.
By repeating this argument, we obtain that
(13) maj( π) −
( des(π)
2
)
> maj(τ ) −
( des(τ )
2
)
,
for some τ ∈ L(P ) with des( τ ) = k.
On the other hand, by Lemma 4.3, we have
(14) qmin([xk−1]t(τ, k)) = maj( τ ) − k2 +
( k + 1
2
)
= maj( τ ) −
( des(τ )
2
)
.
By (13) and (14), we have m1 < m 2. Therefore qmin([xk]B) = m1. By applying
Lemma 4.3 to m1, we obtain the desired identity. □
Now we give a proof of Proposition 4.2.
Proof of Proposition 4.2. First, observe that
qmin([xk]A) =
( k + 1
2
)
.
If P is a chain, then the identity permutation is the only linear extension of P .
In this case B = 0 and bi = i. Thus
qmin([xk]FP (q, x)) = qmin([xk]A) =
( k + 1
2
)
= b1 + · · · + bk.
Now suppose that P is not a chain. By Lemma 4.4 and Corollary 3.5 we have
qmin([xk]B) = b1 + · · · + bk ≤
( k + 1
2
)
.
Therefore we also obtain
qmin([xk]FP (q, x)) = b1 + · · · + bk. □
