---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-015-71-asymptotics-of-the-greens-function
section_title: "Asymptotics of the Green’s function"
section_number: 7.1
pages: 18-20
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
Theorem 7.3
G(v1, v2) = − 1
2π log |v2 − v1| − γEuler
2π + O( 1
|v2 − v1| ).
Note that our Laplacian is positive semideﬁnite, which resu lts in the minus sign in
this formula.
Proof: Let v0 = w0, w1, . . . , wk = v1 be a path of rhombus edges from v0 to v1.
Let eiθj be the complex vector from wj to wj+1. As in the proof of Theorem 4.3 we
assume without loss of generality that θj ∈ [−π + ǫ, π − ǫ] for some ﬁxed ǫ independent
of v1, v2.
Let N = |v1 − v0|. We take r ≪ 1/N and R ≫ N . We integrate
− 1
8π2i
∫
C
1
z
k−1∏
j=0
z + eiθj
z − eiθj
log zdz,
where C is a curve which runs cclw around the ball of radius R around the origin, from
angle −π to π, then along the negative x-axis from −R to −r, then clockwise around
the ball of radius r from angle π to −π, and then back along the x-axis from −r to
−R.
The integral around the ball of radius r is
− 1
8π2i
∫ −π
π
(−1)k(1 + O(N r))(log r + iθ)idθ = (−1)k log r
4π (1 + O(N r)).
The diﬀerence between the value of log z above and below the x-axis is 2 πi, so that we
can combine the two parts of the integral along the x-axis into the integral of
− 1
4π
∫ −r
−R
1
z
k−1∏
j=0
z + eiθj
z − eiθj
dz.
This integral we split into a part from −R to −
√
N , from −
√
N to −1/
√
N and from
−1/
√
N to −r.
For small t < 0 we have
k−1∏
j=0
t + eiθj
t − eiθj
= (−1)ke2∑ e−iθj t+O(t2) = (−1)ke2(¯v1−¯v0)t+O(t2)
so that the integral near the origin is
− (−1)k
4π
∫ −r
−1/
√
N
e ¯αt +O(t2)
t dt
where α = 2(v1 − v0),
= − (−1)k
4π (1 + O( 1
N ))
∫ − ¯αr
− ¯α/
√
N
es
s ds
= − (−1)k
4π (1 + O( 1
N ))
( ∫ −1
− ¯α/
√
N
es
s ds +
∫ − ¯αr
−1
es − 1
s ds +
∫ − ¯αr
−1
ds
s
)
= − (−1)k
4π (log(r ¯α) + γEuler) + O( 1
N ).
The Euler γ constant γEuler comes from evaluating the ﬁrst two of these integrals in
the limit ¯αr → 0 and ¯α/
√
N → ∞.
In the intermediate range the integral is negligible (see th e proof of Theorem 4.3).
Near t = −R we have
∏ t + eiθj
t − eiθj
= e2∑ eiθj /t +O(t−2) = e2(v1−v0)/t +O(t−2)
so that the integral near −R is
− 1
4π
∫ −
√
N
−R
eα/t +O(t−2)
t dt = − 1
4π
∫ −
√
N /α
−R/α
e1/s
s ds,
= − 1
4π
( ∫ −1
−R/α
e1/s − 1
s ds +
∫ −1
−R/α
ds
s +
∫ −
√
N /α
−1
e1/s
s
)
= − 1
4π (− log(R/α) + γEuler) + O( 1
N ),
These are precisely the same integrals as in the “near r” case, under the change of
variable s → 1/s.
Finally the integral around the ball of radius R gives − 1
4π log R. The sum is there-
fore
− 1
4π (log α + (−1)k log ¯α) − (1 + (−1)k) γEuler
4π + O( 1
N )
which when k is even is
− 1
2π log |v1 − v0| − γEuler
2π + O( 1
N ) = − 1
2π Re(v1 − v0) − γEuler
2π + O( 1
N )
and when k is odd it is
− 1
4π log v1 − v0
¯v1 − ¯v0
+ O( 1
N ) = − i
2π Im log(v1 − v0) + O( 1
N ).
□
