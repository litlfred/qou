---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-013-5-a-degenerate-tetrahedron-with-non-degenerate-f
section_title: "A degenerate tetrahedron with non-degenerate faces"
section_number: 5
pages: 24-28
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
We apply the diﬀerence equation of the previous section to a sequen ce of
labels in which the corresponding tetrahedra degenerates to a deg enerate tetrahe-
dron with non-degenerate faces. The two possible limiting cases are shown below in
Figure 6. Let l0
ab, θ0
ab denote the lengths, resp. angles of the degeneration. Following
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 25
Figure 6. Two limiting cases
Schulten and Gordon [36] we deﬁne
φ0 = r(k)
2π
∑
a<b
θ0
ablab θ0
ab =
{
0, if θab ≤ π/2 ;
π, if θab > π/ 2 .
In the two limiting cases shown above, we have
φ0 = π(j12 + j23 + j34 + j41 + 2), resp. π(j12 + j23 + j31 + 3
2 ).
Hence φ0 is an integer, resp. half integer, times π. By Sch¨ aﬂi’s formula 2.4.1 (m)
(33) d( φ − φ0) = r(k)
2π
∑
(θab − θ0
ab)dlab
which implies φ − φ0 < 0, resp. φ − φ0 > 0 for tetrahedra near the ﬁrst, resp.
second, limiting case.
We apply the LG-WKB method to arrive at a conjectural formula. In order
for f to be a solution to the recursion relation (23), f1, f2 must satisfy
(∆ ab + 2 − 2 cos(θab − θ0
ab))f (jab) = 0 .
According to ansatz described by Schulten and Gordon, in the semic lassical limit
the solution must solve the diﬀerential equation
(34)
( ∂2
∂jab
− (θab − θ0
ab)2
)√
sin(θab − θ0
ab)
θab − θ0
ab
f (jab) = 0 .
Let F (x) denote a solution to the Airy equation F ′′(x) = xF (x). Deﬁne
f (jab) =
(sin(θab − θ0
ab)
θab − θ0
ab
)−1/2
A(jab)F (Ω( jab)).
Inserting this into (34) gives
(A′′
A + Ω ′2Ω + ( θab − θ0
ab)2
)
F (Ω( jab)) +
(
2 A′
A Ω ′ + Ω ′′
)
F ′(Ω( jab)) = 0 .
Assuming that A′′/A ≈ 0, the solution is
Ω( jab) = − 3
2
(∫
(θab − θ0
ab)djab
)2/3
= − 3
2 (φ(jab) − φ0(jab))2/3
A(jab) = C|φ(jab) − φ0(jab)|1/4θ−1/2
ab .
26 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
We need to choose F, f to agree with the solution in the transversal case. Introduce
the regular and irregular Airy functions
Ai(x) = 1
π
∫ ∞
0
cos(t3/3+xt)dt, Bi(x) = 1
π
∫ ∞
0
(exp(−t3/3+xt)+sin(t3/3+xt))dt.
For large x one has the asymptotics
(35) Ai( −x) ∼ π−1/2x−1/4 cos(ξ − π
4 ), Bi(−x) ∼ π−1/2x−1/4(− sin(ξ − π
4 ))
where ξ = 2
3 x3/2. It follows that the function
(36) f = 2π3/2Z 1/4
r3/2 sin(θab)1/2
{
cos(φ0) Ai(−Z) − sin(φ0) Bi(−Z) φ − φ0 < 0
cos(φ0) Bi(−Z) − sin(φ0) Ai(−Z) φ − φ0 < 0
where
Z = ( 3
2 |φ − φ0|)2/3
satisﬁes the asymptotic recursion and matches up with the non-de generate solu-
tion.
Lemma 5.0.3. In the limit θab → θ0
ab,
φ − φ0
|G+(l)|3/2 → 3r
2πA1A2A3A4
.
Proof. Using (15), at lab = l0
ab we have
∂
∂lab
|G+(l)|3/2
A1A2A3A4
= 3
A1A2A3A4
|G+(l)| ∂
∂lab
|G+(l)|1/2
= 3
A1A2A3A4
|G+(l)|1/2 AaAb sin(θab)
sin(lab)
∂
∂lab
AcAd sin(θcd)
sin(lcd)
= 3|G+(l)|1/2
A1A2A3A4
AaAb sin(θab)
sin(lab)
AcAd cos(θcd)
sin(lcd)
∂θcd
∂lab
= 3 |G+(l)|1/2 sin(θab) cos(θcd)
sin(lab) sin(lcd)
sin(lab) sin(lcd)
|G+(l)|1/2
= 3 cos( θcd) sin(θab).
The Lemma now follows from L’Hopital’s rule. □
The values of the Airy functions at zero are
Ai(0) = (3 2/3Γ( 2
3 ))−1, Bi(0) = (3
1
6 Γ( 2
3 ))−1.
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 27
Therefore, the limit of the 6 j symbol as jab → j0
ab is ( −1)j12+j23+j34+j41 resp.
(−1)j12+j23+j13 times
lim
jab→j0
ab
sin(θab)1/2
|G+(l)|1/4 f (jab) = lim
jab→j0
ab
2π3/2(( 3
2 |φ − φ0|)2/3)1/4
r3/2|G+(l)|1/4 Ai(0)
= 2 π3/2(3/2)1/6
( 3r
2πAaAbAcAd
) 1
6
3−2/3Γ
(2
3
)−1
= r−4/322/33−1/3π4/3(AaAbAcAd)−1/6Γ
(2
3
)−1
which is (b) in Theorem 1.0.1.
The LG-WKB method for ﬁnite diﬀerence equations near a turning po int is
studied by Geronimo, Bruno and Assche in [18, Theorem 3.8]. The ass umptions
[18, p.106] that guarantee that an approximate solution converge s to the solution
given by the ansatz translate to the conditions
(37)
( ∂
∂lab
)i
(θab − θ0
ab)2 ∈ C0((0, π)), i = 0, 1, 2, 3;
(38)
( ∂
∂lab
)i (θab − θ0
ab)2
lab − l0
ab
∈ C0((0, π)), i = 0, 1, 2.
To see that these conditions holds, note that by (16) cos 2(θab − θ0
ab) is a smooth
function of lab. Hence so is ( θab −θ0
ab)2 for θab suﬃciently close to 0 , π, which proves
(37). (38) follows since ( θab − θ0
ab)2 has a simple zero at lab = l0
ab. Condition (iii)
on [18, p.106] is achieved by choosing the sign of the parameter t appropriately,
for t = ±(lab − l0
ab) suﬃciently small.
Unfortunately we do not know whether there are any conﬁguratio ns of the
type described in Theorem 1.0.1 (b), that is, degenerate tetrahed ra with non-
degenerate faces and all edge lengths commensurate with π. However, the following
generalization of Theorem 1.0.1 (b) is non-vacuous:
Theorem 5.0.4. Let jab(k) ∈ [0, (r − 2)/2] ∩ Z/2 be a sequence of labels such
that lab(k) = ( jab(k) + 1
2 )/r(k) converge to the edge lengths lab of a degenerate
tetrahedron with non-degenerate faces and lab(k) − lab = O(k−1). The sequence{
j12(k) j23(k) j13(k)
j34(k) j14(k) j24(k)
}
is asymptotic to the expression in Theorem 1.0.1 (b)
as k → ∞.
Proof. By the discussion above, the sequence has asymptotics given by (3 6). By
Schl¨ aﬂi’s formula and Taylor’s theorem,φ − φ0 < C (θab − θ0
ab) = O(k−1/2). Hence
the argument in the Airy function in (36) goes to zero, which complet es the proof.
□
28 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
