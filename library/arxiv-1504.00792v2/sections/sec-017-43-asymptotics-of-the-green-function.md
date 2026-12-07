---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-017-43-asymptotics-of-the-green-function
section_title: "Asymptotics of the Green function"
section_number: 4.3
pages: 24-28
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
In this section, we suppose that the graph G is quasicrystalline and compute asymptotics of
the Green function Gm(k)(x,y ) when the graph distance in G⋄ betweenx and y is large.
Under the quasicrystalline assumption, the number of directions ±eiα assigned to edges of
the diamond graph G⋄ is ﬁnite, and G⋄ can be seen as the projection of a monotone surface
in Z𝓁, see Section 2.1.2. The distance between two vertices x and y of G, measured as the
length of a minimal path, is thus the graph distance between x and y seen as vertices of G⋄.
It is also the graph distance in Z𝓁 between the corresponding points on the monotone surface,
and we denote it by|x−y|, where x−y∈ Z𝓁 is the vector between the points on the surface.
In order to state Theorem 14, we need the following notation. By [BdT11, Lemma 17], the
set{α1,...,α p} of zeros of e(x,y)(u) is contained in an interval of length 2 K− 2ε, for some
ε> 0. Let us denote by α the midpoint of this interval. We also need the function χ deﬁned
by
χ(u) = 1
|x−y| log{e(x,y)(u + 2iK′)},
which is analytic in the cylinder R/(4KZ) + (−2iK′, 2iK′).
Theorem 14. Let G be a quasicrystalline isoradial graph. When the distance |x−y| between
verticesx and y of G is large, we have
Gm(k)(x,y ) = k′
2
√
2π|x−y|χ′′(u0|k)
e|x−y|χ(u0|k)· (1 +o(1)), (23)
whereu0 is the unique u∈α + (−K +ε,K−ε) such that χ′(u|k) = 0, and χ(u0|k)< 0.
For periodic isoradial graphs, a geometric interpretation of u0 is provided in Section 5.5.2.
The proof consists in applying the saddle-point method to the contour integral expression (18)
given in Theorem 12. Note that the approach is diﬀerent from [Ken02], where the author
obtains asymptotics of the Green function by the Laplace method, as there are no saddle-
points in the critical case. The proof of Theorem 14 is split as follows. In Lemma 15, we
ﬁrst show that there is a unique u∈ α + (−K +ε,K −ε) such that χ′(u|k) = 0. Then,
in Lemma 16 we prove that χ(u0|k)< 0, implying exponential decay of the Green function.
Finally, we conclude the proof of Theorem 14. Note that Lemmas 15 and 16 do not use the
quasicrystalline assumption.
Let us introduce some notation. Denote by Nj the number of times a step eiαj is taken in a
minimal path from x to y, so that N1 +··· +Np =|x−y|. Using Equation (15), one has
e(x,y)(u) =
{
i
√
k′ sc
(u−α1
2
)}N1
×···×
{
i
√
k′ sc
(u−αp
2
)}Np
.
With nj =Nj/|x−y|, the function χ is equal to
χ(u) =n1 log
{√
k′ nd
(u−α1
2
)}
+··· +np log
{√
k′ nd
(u−αp
2
)}
, (24)
24
where we used (54) to simplify e(x,y)(u + 2iK′). Because of the logarithm, χ is not meromor-
phic on T(k), but is meromorphic (and even analytic) in the cylinderR/(4KZ)+(−2iK′, 2iK′).
Lemma 15. There is a unique u0 in α + (−K +ε,K−ε) such that χ′(u|k) = 0.
Proof. Rotating G, we assume that α = 0. Using [Law89, 2.5.8], the equation of Lemma 15
is equivalent to:
n1
sn· cn
dn
(u−α1
2
)
+··· +np
sn· cn
dn
(u−αp
2
)
= 0. (25)
The above function is meromorphic on the torus T(k). By Landen’s ascending transformation
(see (58) of Appendix A), Equation (25) can be rewritten in a simpler way, as follows:
n1 sn(v−γ1|𝓁) +··· +np sn(v−γp|𝓁) = 0, (26)
where 𝓁 and µ are deﬁned in (58), and we have noted v = (1+µ)u
2 and γi = (1+µ)αi
2 .
Using the relation (59) between K,K′ and K(𝓁),K′(𝓁), and the identity (1 + µ)(1 +𝓁) = 2,
under the change of variable, the torus T(k) becomes ~T(𝓁) = C/(4K(𝓁)Z + 2iK′(𝓁)Z), and
the γi’s are in (−K(𝓁) +~ε,K (𝓁)−~ε ). Hereafter we shall replace ~ε byε.
Letf be the function f(v) = 2(1 +µ)χ′( 2v
1+µ) deﬁned on the left-hand side of Equation (26).
We now show that f has a unique zero on the interval (−K(𝓁) +ε,K (𝓁)−ε).
First notice that in the degenerate case𝓁 = 0 this is obvious: the addition formula for the sine
function gives the unique solution v = arctan
( ∑p
j=1nj sin(γj)∑p
j=1nj cos(γj)
)
∈ (−π/2,π/ 2). In the other
degenerate case 𝓁 = 1, sn becomes the hyperbolic tangent function, and (26) is a sum of p
increasing functions on R, which obviously has a unique zero on R. The situation is more
complicated in the remaining cases 𝓁∈ (0, 1), where we show that:
1. f has 2p simple poles in~T(𝓁) (and thus also 2p zeros in~T(𝓁), counted with multiplicities);
2. f has at least one zero in the interval ( −K(𝓁) +ε,K (𝓁)−ε)⊂~T(𝓁), and at least one
zero in (K(𝓁) +ε, 3K(𝓁)−ε)⊂~T(𝓁);
3. f has at least 2p− 2 zeros on−iK′(𝓁) + R/(4K(𝓁)Z).
From 1, 2 and 3 it immediately follows that the zero of (26) on ( −K(𝓁) +ε,K (𝓁)−ε) is
unique.
Point 1 is clear: each function ni sn(v−γi|𝓁) has two simple poles, at points congruent to
γi−iK′(𝓁) and γi−iK′(𝓁) + 2K(𝓁). The poles cannot compensate for diﬀerent values of i,
since the γi’s are in an interval whose length is strictly less than 2 K(𝓁).
The intermediate value theorem yields Point 2. At v =−K(𝓁) +ε (resp.v =K(𝓁)−ε), each
sn(v−γi|𝓁) is negative (resp. positive). We thus have at least one solution in (−K(𝓁)+ε,K (𝓁)−
ε). Since sn(v + 2K(𝓁)|𝓁) =− sn(v|𝓁), the same holds in the interval ( K(𝓁) +ε, 3K(𝓁)−ε).
25
We now prove Point 3. In an interval of the form −iK′(𝓁) + [γi,γj], where γi and γj are
consecutive, the function f has at least one zero. Indeed, evaluating f at−iK′ +v and using
the addition formula (55) for sn by a quarter-period, we obtain
1
𝓁
( n1
sn(v−γ1|𝓁) +··· + np
sn(v−γp|𝓁)
)
.
As v→γi + 0 (resp. v→γj− 0) the above function goes to +∞ (resp.−∞). We conclude
with the intermediate value theorem. We thus obtain p− 1 zeros. The same reasoning on
−iK′(𝓁)+[γi +2K(𝓁),γj +2K(𝓁)] providesp−1 zeros. These zeros are mutually disjoint.
Lemma 16. One has the following inequality, implying exponential decay of the Green func-
tion,
χ(u0) = min{χ(u) :u∈α + (−K +ε,K−ε)}⩽ log{
√
k′ nd(ε/2)}< 0.
Proof. First recall from Lemma 15 and its proof that, on the interval α + (−K +ε,K−ε), in
the neighborhood of which χ is analytic,χ′ has a unique zero. It is negative at α−K +ε and
positive at α +K−ε. This implies that χ(u0) is the minimum of χ onα + (−K +ε,K−ε).
We now compute the value of χ(α):
χ(α) =n1 log
{√
k′ nd
(α−α1
2
)}
+··· +np log
{√
k′ nd
(α−αp
2
)}
.
Foru∈ (−K/2,K/ 2) one has nd(u)∈ [1, 1/
√
k′), see [AS64, 16.5.2]. Further, nd is decreasing
(resp. increasing) on (−K/2, 0] (resp. [0,K/ 2)). This implies that each term above satisﬁes
nj log
{√
k′ nd
(α−αj
2
)}
⩽nj log{
√
k′ nd(ε/2)}.
Proof of Theorem 14. Starting from Equation (18) deﬁning Gm(x,y ), performing the change
of variable u + 2iK′→u and using the deﬁnition of χ, the Green function between x and y
is rewritten as
Gm(x,y ) = k′
4iπ
∫
Cx,y
e|x−y|χ(u)du,
where Cx,y is the vertical closed loop deﬁned in Theorem 12, and is thus invariant by vertical
translation. Our aim is to compute asymptotics of this integral when |x−y| is large. We use
the saddle-point method (for classical facts our reference is [Cop65, Chapter 8]), with some
particularities coming from the fact the nj’s involved in the functionχ depend on|x−y| and
do not necessarily converge as |x−y|→∞ . For this reason, we will typically have to apply
the saddle-point method in a uniform way.
When the graph G is periodic, however, this is the classical saddle-point method. Indeed,
we can write e(x,y)(u) = e(x,y′)(u) e(y′,y)(u), where y′ is the point congruent to y in the same
fundamental domain as x. Then the periodicity allows to write e(y′,y)(u) as e(y′,y′′)(u)L. We
26
thus have to compute the asymptotics of
∫
Cx,y
e(x,y′)(u) e(y′,y′′)(u)Ldu for large values of L,
all functions in the integral being independent of L. Although the periodic case could be
considered more classically, and thus apart, we choose to treat both the periodic and non-
periodic cases at the same time. We move the contour Cx,y =ϕx,y + [−2iK′, 2iK′] into a new
one C′
x,y, directed upwards, going through u0 and satisfying some further properties, to be
speciﬁed now. See Figure 8 for a representation of the contours Cx,y and C′
x,y.
Neighborhood of the saddle-point. Nearu0 we choose C′
x,y to be [u0−iη,u 0+iη], where
η =|x−y|−α,α> 0 being ﬁxed later on. Hereafter we write χ(u) =χ(u0)+∑∞
j=2aj(u−u0)j,
and deﬁne F (u) =χ(u)−χ(u0)−a2(u−u0)2 =∑∞
j=3aj(u−u0)j. This function is analytic
on a disc centered atu0 and with some radiusr;M denotes its maximum on the disc. Simple
computations lead to the upper bound (see [Cop65, Equation (36.3)] for full details)
|F (u)|⩽ M|u−u0|3
r2(r−|u−u0|)⩽ 2M
r3|x−y|−3α⩽C·|x−y|−3α. (27)
In the last inequality we can choose C to be independent of |x−y|, thanks to the fact that
χ depends continuously on the nj’s. With the above estimation one can write
∫
[u0−iη,u0+iη]
e|x−y|χ(u)du =e|x−y|χ(u0)
∫
[u0−iη,u0+iη]
e|x−y|a2(u−u0)2
du· (1 +O(|x−y|1−3α))
=ie|x−y|χ(u0)
√
|x−y|a2
∫
[−
√
|x−y|a2η,
√
|x−y|a2η]
e−t2
dt· (1 +O(|x−y|1−3α))
=i√πe|x−y|χ(u0)
√
|x−y|a2
· (1 +O(|x−y|1−3α))· (1 +O(e−|x−y|a2η2
)). (28)
We now show thata2 =χ′′(u0)/2 remains bounded away from 0 independently of|x−y|. First,
it comes from the analytic implicit function theorem thatu0 is an analytic function of thenj’s.
Accordingly,a2 is positive and continuous on {(n1,...,n p) : nj> 0 and n1 +··· +np = 1}.
Under the quasicrystalline hypothesis this set is compact, and thus a2 can be bounded from
below by its (positive) minimum. To conclude, we take any 1/3<α< 1/2 to obtain that the
contribution of the neighborhood of u0 to the integral gives the result stated in Theorem 14.
Outside a neighborhood of the saddle-point. We prove that the rest of the integral
does not contribute in the limit. For this, we show that C′
x,y can be chosen such that:
∀u∈ C′
x,y\ [u0−iη,u 0 +iη], |eχ(u)|⩽|eχ(u0±iη)|. (29)
Recall that the exponential function e(x,y)(u + 2iK′) has its zeros on the interval ±2iK′ +
R/(4KZ), see Figure 8. Consider the steepest descent path starting from u0±iη until it
hits one of the zeros of the exponential function (note that obviously it cannot cross the
line [−2K, 2K] + 2iK′ before). The resulting contour C′
x,y is a deformation of Cx,y and is
symmetric (the level lines and hence the steepest descent paths of eχ(u) are symmetric with
27
respect to the horizontal axis, this comes from properties of the nd( ·) function, see [AS64,
16.21.4]).
On C′
x,y\ [u0−iη,u 0 +iη], we have|e|x−y|χ(u)|⩽e|x−y|χ(u0)e−|x−y|a2η2
eC|x−y|1−3α
by (27) and
(29), which readily implies that
∫
C′x,y\[u0−iη,u0+iη]
e|x−y|χ(u)du =O(e|x−y|χ(u0)e−|x−y|a2η2
eC|x−y|1−3α
), (30)
since we can take the supremum of the lengths of C′
x,y bounded, because of the continuity of
the level lines with respect to the parameters.
The integral (30) is exponentially negligible with respect to the integral (28) on [u0−iη,u 0 +
iη]. The proof of Theorem 14 is complete.
Remark 17. If there were an inﬁnite number of directions αj (non-quasicrystalline case),
the Green function would still exponentially decay to 0, see Proposition 18 and Lemma 16.
However, our conjecture is that the asymptotic behavior is exactly the same as in Theorem 14.
The technical issue is to prove that χ′′(u0) remains bounded away from 0 as |x−y| becomes
large. From our analysis, we only know that the second derivative at u0 is non-negative.
Proposition 18. Let G be any inﬁnite isoradial graph (not necessarily quasicrystalline).
When the distance |x−y| between verticesx and y of G is large, we have
Gm(k)(x,y ) =O
(
e|x−y|χ(u0|k))
,
whereu0 is the unique u∈α + (−K +ε,K−ε) such that χ′(u|k) = 0, and χ(u0|k)< 0.
Proof. The proof is the same as the one of Theorem 14: there exists a contour C′
x,y such
that (29) holds with η = 0. In this way, the upper bound of Proposition 18 immediately
follows.
