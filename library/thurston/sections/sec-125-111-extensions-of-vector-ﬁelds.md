---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-125-111-extensions-of-vector-ﬁelds
section_title: "Extensions of vector ﬁelds"
section_number: 11.1
pages: 302-374
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
11.1. Extensions of vector ﬁelds
In §§8.4 and 8.12, we made use of the harmonic extensions of measurable functions
on S∞to study the limit set of a Kleinian group. More generally, any tensor ﬁeld
on S2
∞extends, by a visual average, over H3. To do this, ﬁrst identify S2
∞with the
unit sphere in Tx(H3), where x is a given point in H3. If y ∈S2
∞, this gives an
identiﬁcation i : Ty(S2
∞) →Tx(H3). There is a reverse map p : Tx(H3) →Ty(S2
∞)
coming from orthogonal projection to the image of i. We can use i∗and p∗to take
care of covariant tensor ﬁelds, like vector ﬁelds, and contravariant tensor ﬁelds, like
diﬀerential forms and quadratic forms, as well as tensor ﬁelds of mixed type. The
visual average of any tensor ﬁeld T on S2
∞is thus a tensor ﬁeld av T, of the same
type, on H3. In general, av T needs to be modiﬁed by a constant to give it the right
boundary behavior.
We need some formulas in order to make computations in the upper half-space
model. Let x be a point in upper half-space, at Euclidean height h above the bounding
Thurston — The Geometry and Topology of 3-Manifolds
285
11. DEFORMING KLEINIAN MANIFOLDS
plane C. A geodesic through x at angle θ from the vertical hits C at a distance
r = h cot(θ/2) from the foot z0 of the perpendicular from x to C.
11.3
Thus, dr = −(h/2) csc2(θ/2) dθ = −1
2(h+r2/h) dθ. Since the map from the visual
sphere at x to S2
∞is conformal, it follows that
dVx = 4

h + r2
h
−2
dµ,
where µ is Lebesgue measure on C and Vx is visual measure at x.
Any tensor T at the point x pushes out to a tensor ﬁeld T∞on S2
∞= ˆC by the
maps i∗and p∗. When X is a vector, then X∞is a holomorphic vector ﬁeld, with
derivative ﬁeld, with derivative ±∥X∥at its zeros. To see this, let τX be the vector
ﬁeld representing the inﬁnitesimal isometry of translation in the direction X. The
claim is that X∞= τX|S∞. This may be seen geometrically when X is at the center
in the Poincar´e disk model.
Alternatively if X is a vertical unit vector in the upper half-space, then we can
compute that
X∞= −sin θ ∂
∂θ = h
2
sin θ
sin2 θ/2
∂
∂r = r ∂
∂r = (z −z0) ∂
∂z,
where z0 is the foot of the perpendicular from x to C.
This clearly agrees with
the corresponding inﬁnitesimal isometry. (As a “physical” vector ﬁeld, ∂/∂z is the
same as the unit horizontal vector ﬁeld, ∂/∂x, on C. The reason for this notation is
that the diﬀerential operators ∂/∂x and ∂/∂z have the same action on holomorphic
286
Thurston — The Geometry and Topology of 3-Manifolds
11.1. EXTENSIONS OF VECTOR FIELDS
functions: they are directional derivatives in the appropriate direction. Even though
11.4
the complex notation may at ﬁrst seem obscure, it is useful because it makes it
meaningful to multiply vectors by complex numbers.)
When g is the standard inner product on Tx(H3), then
g∞(Y1, Y2) = 4

h + r2
h
−2
Y1 · Y2,
where Y1 · Y2 is the inner product of two vectors on C.
Let us now compute av(∂/∂z).
By symmetry considerations, it is clear that
av(∂/∂z) is a horizontal vector ﬁeld, parallel to ∂/∂z. Let e be the vector of unit
hyperbolic length, parallel to ∂/∂z at a point x in upper half-space. Then
e∞= −1
2h(z −z0 −h)(z −z0 + h) ∂
∂z.
We have
av ∂
∂z = 1
4π
Z
S2 ix
 ∂
∂z

dVx,
so
av ∂
∂z · e = 1
4π
Z
C
g∞
 ∂
∂z, e∞

dVx
= 1
4π
Z
C
Re

−1
2h(z −z0)2 −h2
16

h + r2
h
−4
dµ.
Clearly, by symmetry, the term involving Re(z −z0)2 integrates to zero, so we have
11.5
av ∂
∂z · e = 1
4π
Z ∞
0
Z 2π
0
r dθ · 8h

h + r2
h
−4
dr
= −2h2
3

h + r2
h
−3

∞
0 =
2
3
1
h.
Note that the hyperbolic norm of av(∂/∂z) goes to ∞as h →0, while the Euclidean
norm is the constant 2
3.
Thurston — The Geometry and Topology of 3-Manifolds
287
11. DEFORMING KLEINIAN MANIFOLDS
We now introduce the fudge factor by deﬁning the extension of a vector ﬁeld X
on S2
∞to be
ex(X) =
 3
2 av(X)
in H3,
X
on S2
∞.
Proposition 11.1.1. If X is continuous or Lipschitz, then so is ex(X). If X is
holomorphic, then ex(X) is an inﬁnitesimal isometry.
Proof. When X is an inﬁnitesimal translation of C, then ex(X) is the same
inﬁnitesimal translation of upper half-space.
Thus every “parabolic” vector ﬁeld
(with a zero of order 2) on S2
∞extends to the correct inﬁnitesimal isometry.
A
general holomorphic vector ﬁeld on S2
∞is of the form (az2 + bz + c)(∂/∂z) on C.
Since such a vector ﬁeld can be expressed as a linear combination of the parabolic
vector ﬁelds ∂/∂z, z2 ∂/∂z and (z−1)2 ∂/∂z, it follows that every holomorphic vector
ﬁeld extends to the correct inﬁnitesimal isometry.
Suppose X is continuous, and consider any sequence {xi} of points in H3 converg-
ing to a point at inﬁnity. Bring xi back to the origin O by the translation τi along
11.6
the line Oxi. If xi is close to S2
∞, τi spreads a small neighborhood of the endpoint yi
of the geodesic from O to xi over almost all the sphere. τi∗X is large on most of the
sphere, except near the antipodal point to yi, so it is close to a parabolic vector ﬁeld
Pi, in the sense that for any ǫ, and suﬃciently high i,
∥τi∗X −Pi∥≤ǫ · λi,
where λi is the norm of the derivative of τi at yi. Here Pi is the parabolic vector
ﬁeld agreeing with τi∗X at yi, and 0 at the antipodal point of yi. It follows that
ex X(xi) −X(yi) →0,
so X is continuous along ∂B3. Continuity in the interior is self-evident (if you see
the evidence).
Suppose now that X is a vector ﬁeld on S2
∞⊂R3 which has a global Lipschitz
constant
k = sup
y,y′∈S2
∥Xy −Xy′∥
∥y −y′∥
.
288
Thurston — The Geometry and Topology of 3-Manifolds
11.1. EXTENSIONS OF VECTOR FIELDS
Then the translates τi∗X satisfy
∥τi∗X −Pi∥≤B,
where B is some constant independent of i. This may be seen by considering stereo-
graphic projection from the antipodal point of yi. The part of the image of X −τ −1
i∗Pi
in the unit disk is Lipschitz and vanishes at the origin. When τi∗is applied, the re-
sulting vector ﬁeld on C satisﬁes a linear growth condition (with a uniform growth
constant). This shows that, on S2
∞, ∥τi∗X −Pi∥is uniformly bounded in all but a
11.7
neighborhood of the antipodal point of Y , where boundedness is obvious. Then
∥ex X(xi) −ex τi∗Pi(xi)∥≤B · µi,
where µi is the norm of the derivative of τ −1
i
at the origin in B3, or 1/λi up to a
bounded factor.
Since µi is on the order of the (Euclidean) distance of xi from yi, it follows that
ex X is Lipschitz along S2
∞.
To see that ex X has a global Lipschitz constant in B3, consider x ∈B3, and let τ
be a translation as before taking x to O, and P a parabolic vector ﬁeld approximating
τ∗X. The vector ﬁelds τ∗X −P obtained in this way are uniformly bounded, so it
is clear that the vector ﬁelds ex(τ∗X −P) have a uniform Lipschitz constant at the
origin in B3. By comparison with the upper half-space model, where τ∗can be taken
to be a similarity, we obtain a uniform bound on the local Lipschitz constant for
ex(X −τ −1
∗P) at an arbitrary point x. Since the vector ﬁelds τ −1
∗P are uniformly
Lipschitz, it follows that X is globally Lipschitz.
□
Note that the stereographic image in C of a uniformly Lipschitz vector ﬁeld on
S2
∞is not necessarily uniformly Lipschitz—consider z2 ∂/∂z, for example. This is
explained by the large deviation of the covariant derivatives on S2
∞and on C near the
point at inﬁnity. Similarly, a uniformly Lipschitz vector ﬁeld on B3 is not generally
uniformly Lipschitz on H3. In fact, because of the curvature of H3, a uniformly
Lipschitz vector ﬁeld on H3 must be bounded; such vector ﬁelds correspond precisely
to those Lipschitz vector ﬁelds on B3 which vanish on ∂B3.
11.8
Thurston — The Geometry and Topology of 3-Manifolds
289
11. DEFORMING KLEINIAN MANIFOLDS
A hyperbolic parallel vector ﬁeld along a curve near S1
∞appears to turn rapidly.
The signiﬁcance of the Lipschitz condition stems from the elementary fact that
Lipschitz vector ﬁelds are uniquely integrable. Thus, any isotopy ϕt of the boundary
of a Kleinian manifold OΓ = (B3 −LΓ)/Γ whose time derivative ˙ϕt is Lipschitz as a
vector ﬁeld on I × ∂OΓ extends canonically to an isotopy ex ϕt on OΓ. One may see
this most simply by observing that the proof that ex X is Lipschitz works locally.
A k-quasi-isometric vector ﬁeld is a vector ﬁeld whose ﬂow, ϕt, distorts distances
at a rate of at most k. In other words, for all x, y and t, ϕt must satisfy
e−ktd(x, y) ≤d(ϕtx, ϕty) ≤ektd(x, y).
A k-Lipschitz vector ﬁeld on a Riemannian manifold is k-quasi-isometric. In fact, a
Lipschitz vector ﬁeld X on B3 which is tangent to ∂B3 is quasi-isometry as a vector
ﬁeld on H3 = int B3. This is clear in a neighborhood of the origin in B3. To see
this for an arbitrary point x, approximate X near x by a parabolic vector ﬁeld, as in
the proof of 11.1.1, and translate x to the origin.
In particular, if ϕt is an isometry of ∂OΓ with Lipschitz time derivative, then ex ϕt
has a quasi-isometric time derivative, and ϕ1 is a quasi-isometry.
Our next step is to study the derivatives of ex X, so we can understand how a
11.9
more general isotopy such as ex ϕt distorts the hyperbolic metric. From the deﬁnition
of ex X, it is clear that ex is natural, or in other words,
ex(T∗X) = T∗
ex(X)

where T is an isometry of H3 (extended to S2
∞where appropriate).
If X is diﬀerentiable, we can take the derivative at T = id, yielding
ex [Y, X] = [Y, ex X]
for any inﬁnitesimal isometry Y . If Y is a pure translation and X is any point on the
axis of Y , then ∇XYx = 0. (Here, ∇is the hyperbolic covariant derivative, so ∇ZW
is the directional derivative of a vector ﬁeld W in the direction of the vector ﬁeld Z.)
Using the formula
[Y, X] = ∇Y X −∇XY,
we obtain:
Proposition 11.1.2. The direction derivative of ex X in the direction Yx, at a
point x ∈H3, is
∇Yx ex X = ex[Y, X],
where Y is any inﬁnitesimal translation with axis through x and value Yx at x.
□
290
Thurston — The Geometry and Topology of 3-Manifolds
11.1. EXTENSIONS OF VECTOR FIELDS
The covariant derivative ∇Xx, which is a linear transformation of the tangent
space Tx(H3) to itself, can be expressed as the sum of its symmetric and antisym-
metric parts,
11.10
∇X = ∇sX + ∇aX,
where
∇s
Y X · Y ′ = 1
2(∇Y X · Y ′ + ∇Y ′X · Y )
and
∇a
Y X · Y ′ = 1
2(∇Y X · Y ′ −∇Y ′X · Y ).
The anti-symmetric part ∇aX describes the inﬁnitesimal rotational eﬀect of the ﬂow
generated by X. It can be described by a vector ﬁeld curl X pointing along the axis
of the inﬁnitesimal rotation, satisfying the equation
∇a
Y X = 1
2 curl X × Y
where × is the cross-product. If e0, e1, e2 forms a positively oriented orthonormal
frame at X, the formula is
curl X =
X
i∈Z/3
(∇eiX · ei+1 −∇ei+1X · ei) ei+2.
Consider now the contribution to ex X from the part of X on an inﬁnitesimal area on
S2
∞, centered at y. This part of ex X has constant length on each horosphere about
y (since the ﬁrst derivative of a parabolic transformation ﬁxing y is the identity),
and it scales as e−3t, where t is a parameter measuring distance between horospheres
and increasing away from y. (Linear measurements scale as e−t. Hence, there is a
factor of e−2t describing the scaling of the apparent area from a point in H3, and a
factor of −et representing the scaling of the lengths of vectors.) Choose positively
oriented coordinates t, x1, x2, so that ds2 = dt2 +e2t(dx2
1 +dx2
2), and this inﬁnitesimal
contribution to ex X is in the ∂/∂x1 direction. Let e0, e1 and e2 be unit vectors in
the three coordinate directions. The horospheres t = constant are parallel surfaces,
of constant normal curvature 1 (like the unit sphere in R3), so you can see that
11.11
∇e0e0 = ∇e0e1 = ∇e0e2 = 0
∇e1e0 = +e1, ∇e1e1 = −e0, ∇e1e2 = 0
and
∇e2e0 = e2, ∇e2e2 = −e0, ∇e2e1 = 0.
(This information is also easy to compute by using the Cartan structure equations.)
The inﬁnitesimal contribution to ex X is proportional to Z = e−3te1, so
curl Z = (∇e0Z · e1 −∇e1Z · e0) e2
= −2e−3te2.
Thurston — The Geometry and Topology of 3-Manifolds
291
11. DEFORMING KLEINIAN MANIFOLDS
(The curl is in the opposite sense from the curving of the ﬂow lines because the eﬀect
of the ﬂow speeding up on inner horospheres is stronger.)
This is proportional to the contribution of iX to ex iX from the same inﬁnitesimal
region, so we have
Proposition 11.1.3.
Curl (ex X) = 2 ex(iX),
and consequently
Curl2 (ex X) = −4 ex X
and
Div (ex X) = 0.
Proof. The ﬁrst statement follows by integration of the inﬁnitesimal contribu-
tions to curl ex X. The second statement
curl curl ex X = 2 curl ex iX = 4 ex i2X = −4 ex X,
is immediate. The third statement follows from the identity div curl Y = 0, or by
considering the inﬁnitesimal contributions to ex X.
□
The diﬀerential equation curl2 ex X+ex X = 0 is the counterpart to the statement
that ex f = av f is harmonic, when f is a function. The symmetric part ∇sX of the
covariant derivative measures the inﬁnitesimal strain, or distortion of the metric, of
the ﬂow generated by X. That is, if Y and Y ′ are vector ﬁelds invariant by the ﬂow
of X, so that [X, Y ] = [X, Y ′] = 0, then ∇Y X = ∇XY and ∇Y ′X = ∇XY ′, so the
derivative of the dot product of Y and Y ′ in the direction X, by the Leibniz rule is
X(Y · Y ′) = ∇XY · Y ′ + Y · ∇XY ′
= ∇Y X · Y ′ + ∇Y ′X · Y
= 2(∇s
Y X · Y ′).
The symmetric part of ∇can be further decomposed into its eﬀect on volume
and a part with trace 0,
∇sX = 1
3 Trace(∇sX) · I + ∇s0X.
292
Thurston — The Geometry and Topology of 3-Manifolds
11.1. EXTENSIONS OF VECTOR FIELDS
Here, I represents the identity transformation (which has trace 3 in dimension 3).
Note that trace ∇sX = trace ∇X = divergence X = Σ∇eiX · ei where {ei} is an
orthonormal basis, so for a vector ﬁeld of the form ex X, ∇s ex X = ∇s0 ex X.
11.13
Now let us consider the analagous decomposition of the covariant derivative ∇X
of a vector ﬁeld on the Riemann sphere (or any surface). There is a decomposition
∇X = ∇aX + 1
2(trace ∇X)I + ∇s0X.
Deﬁne linear maps ∂and ∂of the tangent space to itself by the formulas
∂X(Y ) = 1
2{∇Y X −i∇iY X}
and
∂X(Y ) = 1
2{∇Y X + i∇iY X}
for any vector ﬁeld Y . (On a general surface, i is interpreted as a 90◦counter-clockwise
rotation of the tangent space of the surface.)
Proposition 11.1.4.
∂X = 1
2(trace ∇X)I + ∇aX
= 1
2{(div X)I + (curl X)iI}
and
∂X = ∇s0X.
∂X is invariant under conformal changes of metric.
Remark (Notational remark). Any vector ﬁeld on C be written X = f(z)∂/∂z,
in local coordinates. The derivative of f can be written df = fxdx + fydy. This can
be re-expressed in terms of dz = dx + idy and d¯z = dx −idy as
df = fzdz + f¯zd¯z
where
fz = 1
2(fx −ify)
and
11.14
f¯z = 1
2(fx + ify).
Then ∂f = fzdz and ¯∂f = f¯zd¯z are the complex linear and complex conjugate linear
parts of the real linear map df. Similarly, ∂X = fz dz ∂/∂z and ¯∂X = f¯z d¯z ∂/∂z are
the complex linear and conjugate linear parts of the map dX = ∇X.
Proof. If L : C →C is any real linear map, then
L = 1
2(L −i ◦L ◦i) + 1
2(L + i ◦L ◦i)
Thurston — The Geometry and Topology of 3-Manifolds
293
11. DEFORMING KLEINIAN MANIFOLDS
is clearly the decomposition into its complex linear and conjugate linear parts. A
complex linear map, in matrix form
 a
−b
b
a

,
is an expansion followed by a rotation, while a conjugate linear map in matrix form
 a
b
b
−a

,
is a symmetric map with trace 0.
To see that ¯∂X is invariant under conformal changes of metric, note that ∇XiY =
i∇XY and write ¯∂X without using the metric as
¯∂X(Y ) = 1
2{∇Y X + i∇iY X}
= 1
2{∇Y X −∇XY + i∇iY X −i∇XiY }
= 1
2{[Y, X] + i[iY, X]}.
□
We can now derive a nice formula for ∇s ex X:
Proposition 11.1.5. For any vector Y ∈Tx(H3) and any C1 vector ﬁeld X on
S2
∞,
11.15
∇s
Y ex X = 3/4π
Z
S2∞
i∗
¯∂X(Y∞)

dVx.
Proof. Clearly both sides are symmetric linear maps applied to Y , so it suﬃces
to show that the equation gives the right value for ∇Y ex X ·Y . From 11.1.2, we have
∇Y ex X · Y = ex [Y∞, X] · Y
= 3/8π
Z
S2[Y∞, X] · Y∞dVx
and also, at the point x (where ex iY∞= 0),
0 = [ex iY∞, X] · ex iY∞
= 3/8π
Z
S2[iY∞, X] · iY∞dVx
= 3/8π
Z
S2 −i [iY∞, X] · Y∞dVx.
294
Thurston — The Geometry and Topology of 3-Manifolds
11.1. EXTENSIONS OF VECTOR FIELDS
Therefore
∇s
Y ex X · Y = ∇Y ex X · Y
= 3/8π
Z
S2[Y∞, X] · Y∞+ i [iY∞, X] · Y∞dVx
= 3/4π
Z
¯∂X(Y∞) dVx

Y.
□
Thurston — The Geometry and Topology of 3-Manifolds
295
William P. Thurston
The Geometry and Topology of Three-Manifolds
Electronic version 1.1 - March 2002
http://www.msri.org/publications/books/gt3m/
This is an electronic edition of the 1980 notes distributed by Princeton University.
The text was typed in TEX by Sheila Newbery, who also scanned the ﬁgures. Typos
have been corrected (and probably others introduced), but otherwise no attempt has
been made to update the contents. Genevieve Walsh compiled the index.
Numbers on the right margin correspond to the original edition’s page numbers.
Thurston’s Three-Dimensional Geometry and Topology, Vol. 1 (Princeton University
Press, 1997) is a considerable expansion of the ﬁrst few chapters of these notes. Later
chapters have not yet appeared in book form.
Please send corrections to Silvio Levy at levy@msri.org.
CHAPTER 13
Orbifolds
As we have had occasion to see, it is often more eﬀective to study the quotient
manifold of a group acting freely and properly discontinuously on a space rather
than to limit one’s image to the group action alone. It is time now to enlarge our
vocabulary, so that we can work with the quotient spaces of groups acting properly
discontinuously but not necessarily freely. In the ﬁrst place, such quotient spaces
will yield a technical device useful for showing the existence of hyperbolic structures
on many three-manifolds. In the second place, they are often simpler than three-
manifolds tend to be, and hence they often give easy, graphic examples of phenomena
involving three-manifolds. Finally, they are beautiful and interesting in their own
right.
13.1. Some examples of quotient spaces.
We begin our discussion with a few examples of quotient spaces of groups acting
properly discontinuously on manifolds in order to get a taste of their geometric ﬂavor.
Example 13.1.1 (A single mirror). Consider the action of Z2 on R3 by reﬂection
in the y −z plane. The quotient space is the half-space x ≥0. Physically, one may
imagine a mirror placed on the y −z wall of the half-space x ≥0. The scene as
viewed by a person in this half-space is like all of R3, with scenery invariant by the
Z2 symmetry.
13.2
Thurston — The Geometry and Topology of 3-Manifolds
297
13. ORBIFOLDS
Example 13.1.2 (A barber shop). Consider the group G generated by reﬂections
in the planes x = 0 and x = 1 in R3. G is the inﬁnite dihedral group D∞= Z2 ∗Z2.
The quotient space is the slab 0 ≤x ≤1. Physically, this is related to two mirrors
on parallel walls, as commonly seen in a barber shop.
Example 13.1.3 (A billiard table). Let G be the group of isometries of the
Euclidean plane generated by reﬂection in the four sides of a rectangle R.
G is
isomorphic to D∞× D∞, and the quotient space is R. A physical model is a billiard
table. A collection of balls on a billiard table gives rise to an inﬁnite collection of balls
on R2, invariant by G. (Each side of the billiard table should be one ball diameter
larger than the corresponding side of R so that the centers of the balls can take any
position in R. A ball may intersect its images in R2.)
Ignoring spin, in order to make ball x hit ball y it suﬃces to aim it at any of the
images of y by G. (Unless some ball is in the way.)
Example 13.1.4 (A rectangular pillow). Let H be the subgroup of index 2 which
preserves orientation in the group G of the preceding example. A fundamental do-
13.3
main for H consists of two adjacent rectangles. The quotient space is obtained by
identifying the edges of the two rectangles by reﬂection in the common edge.
Topologically, this quotient space is a sphere, with four distinguished points or singu-
lar points, which come from points in R2 with non-trivial isotropy (Z2). The sphere
inherits a Riemannian metric of 0 curvature in the complement of these 4 points, and
298
Thurston — The Geometry and Topology of 3-Manifolds
13.1. SOME EXAMPLES OF QUOTIENT SPACES.
it has curvature Kpi = π concentrated at each of the four points pi. In other words,
a neighborhood of each point pi is a cone, with cone angle π = 2π −Kpi.
Exercise. On any tetrahedron in R3 all of whose four sides are congruent, every
geodesic is simple. This may be tested with a cardboard model and string or with
strips of paper. Explain.
Example 13.1.5 (An orientation-preserving crystallographic group). Here is one
more three-dimensional example to illustrate the geometry of quotient spaces. Con-
13.4
sider the 3 families of lines in R3 of the form (t, n, m+ 1
2), (m+ 1
2, t, n) and (n, m+ 1
2, t)
where n and m are integers and t is a real parameter. They intersect a cube in the
unit lattice as depicted.
Let G be the group generated by 180◦rotations about these lines. It is not hard
to see that a fundamental domain is a unit cube. We may construct the quotient
space by making all identiﬁcations coming from non-trivial elements of G acting on
the faces of the cube. This means that each face must be folded shut, like a book.
In doing this, we will keep track of the images of the axes, which form the singular
locus.
Thurston — The Geometry and Topology of 3-Manifolds
299
13. ORBIFOLDS
13.5
As you can see by studying the picture, the quotient space is S3 with singular locus
consisting of three circles in the form of Borromean rings. S3 inherits a Euclidean
structure (or metric of zero curvature) in the complement of these rings, with a
cone-type singularity with cone angle π along the rings.
In these examples, it was not hard to construct the quotient space from the group
action. In order to go in the opposite direction, we need to know not only the quotient
space, but also the singular locus and appropriate data concerning the local behavior
of the group action above the singular locus.
13.2. Basic deﬁnitions.
An orbifold∗O is a space locally modelled on Rn modulo ﬁnite group actions. Here
is the formal deﬁnition: O consists of a Hausdorﬀspace XO, with some additional
structure. XO is to have a covering by a collection of open sets {Ui} closed under
ﬁnite intersections. To each Ui is associated a ﬁnite group Γi, an action of Γi on an
open subset ˜Ui of Rn and a homeomorphism ϕi : Ui ≈˜Ui/Γi. Whenever Ui ⊂Uj,
∗This terminology should not be blamed on me. It was obtained by a democratic process in my
course of 1976-77. An orbifold is something with many folds; unfortunately, the word “manifold”
already has a diﬀerent deﬁnition. I tried “foldamani,” which was quickly displaced by the suggestion
of “manifolded.” After two months of patiently saying “no, not a manifold, a manifoldead,” we held
a vote, and “orbifold” won.
300
Thurston — The Geometry and Topology of 3-Manifolds
13.2. BASIC DEFINITIONS.
there is to be an injective homomorphism
fij : Γi֒ →Γj
and an embedding
˜ϕij : ˜Ui֒ →˜Uj
equivariant with respect to fij (i.e., for γ ∈Γi, ˜ϕij(γx) = fij(γ) ˜ϕij(x)) such that the
13.6
diagram below commutes.†
˜Ui
˜ϕij
✲˜Uj
˜Ui/Γi
❄ϕij = ˜ϕij/Γi✲˜Uj/Γi
❄
˜Uj/Γj
fij
❄
Ui
ϕi
✻
⊂
Uj
ϕj
✻
We regard ˜ϕij as being deﬁned only up to composition with elements of Γj, and
fij as being deﬁned up to conjugation by elements of Γj. It is not generally true that
˜ϕik = ˜ϕjk ◦˜ϕij when Ui ⊂Uj ⊂Uk, but there should exist an element γ ∈Γk such
that γ ˜ϕik = ˜ϕjk ◦˜ϕij and γ · fik(g) · γ−1 = fjk ◦fij(g).
Of course, the covering {Ui} is not an intrinsic part of the structure of an orb-
ifold: two coverings give rise to the same orbifold structure if they can be combined
consistently to give a larger cover still satisfying the deﬁnitions.
A G-orbifold, where G is a pseudogroup, means that all maps and group actions
respect G. (See chapter 3).
Example 13.2.1. A closed manifold is an orbifold, where each group Γi is the
trivial group, so that ˜U = U.
Example 13.2.2. A manifold M with boundary can be given an orbifold structure
mM in which its boundary becomes a “mirror.” Any point on the boundary has a
neighborhood modelled on Rn/Z2, where Z2 acts by reﬂection in a hyperplane.
13.7
†The commutative diagrams in Chapter 13 were made using Paul Taylor’s diagrams.sty package
(available at ftp://ftp.dcs.qmw.ac.uk/pub/tex/contrib/pt/diagrams/). —SL
Thurston — The Geometry and Topology of 3-Manifolds
301
13. ORBIFOLDS
Proposition 13.2.1. If M is a manifold and Γ is a group acting properly dis-
continuously on M, then M/Γ has the structure of an orbifold.
Proof. For any point x ∈M/Γ, choose ˜x ∈M projecting to x. Let Ix be the
isotropy group of ˜x (Ix depends of course on the particular choice ˜x.) There is a
neighborhood ˜Ux of ˜x invariant by Ix and disjoint from its translates by elements
of Γ not in Ix. The projection of Ux = ˜Ux/Ix is a homeomorphism. To obtain a
suitable cover of M/Γ, augment some cover {Ux} by adjoining ﬁnite intersections.
Whenever Ux1 ∩. . . ∩Uxk̸ = ∅, this means some set of translates γ1 ˜Ux1 ∩. . . ∩γk ˜Ukk
has a corresponding non-empty intersection. This intersection may be taken to be
^
z
}|
{
Ux1 ∩· · · ∩Uxk,
with associated group γ1Ix1γ−1
1
∩· · · ∩γkIxkγ−1
k
acting on it.
□
The orbifold mM arises in this way, for instance: it is obtained as the quotient
space of the Z2 action on the double dM of M which interchanges the two halves.
13.8
Henceforth, we shall use the terminology M/Γ to mean M/Γ as an orbifold.
Note that each point x in an orbifold O is associated with a group Γx, well-
deﬁned up to isomorphism: in a local coordinate system U = ˜U/Γ, Γx is the isotropy
group of any point in ˜U corresponding to x. (Alternatively Γx may be deﬁned as
the smallest group corresponding to some coordinate system containing x.) The set
ΣO = {x|Γx̸ = {1}} is the singular locus of O. We shall say that O is a manifold when
ΣO = ∅. Warning. It happens much more commonly that the underlying space XO
is a topological manifold, especially in dimensions 2 and 3. Do not confuse properties
of O with properties of XO.
302
Thurston — The Geometry and Topology of 3-Manifolds
13.2. BASIC DEFINITIONS.
The singular locus is a closed set, since its intersection with any coordinate patch
is closed. Also, it is nowhere dense. This is a consequence of the fact that a non-
trivial homeomorphism of a manifold which ﬁxes an open set cannot have ﬁnite order.
(See Newman, 1931. In the diﬀerentiable case, this is an easy exercise.)
When M in the proposition is simply connected, then M plays the role of universal
covering space and Γ plays the role of the fundamental group of the orbifold M/Γ,
(even though the underlying space of M/Γ may well be simply connected, as in the
examples of §13.1). To justify this, we ﬁrst deﬁne the notion of a covering orbifold.
Definition 13.2.2. A covering orbifold of an orbifold O is an orbifold ˜O, with a
projection p : X →XO between the underlying spaces, such that each point x ∈XO
has a neighborhood U = ˜U/Γ (where ˜U is an open subset of Rn) for which each
13.9
component vi of p−1(U) is isomorphic to ˜U/Γi, where Γi ⊂Γ is some subgroup. The
isomorphism must respect the projections.
Note that the underlying space X ˜O is not generally a covering space of XO.
As a basic example, when Γ is a group acting properly discontinuously on a
manifold M, then M is a covering orbifold of M/Γ. In fact, for any subgroup Γ′ ⊂Γ,
M/Γ′ is a covering orbifold of M/Γ. Thus, the rectangular pillow (13.1.4) is a two-fold
covering space of the billiard table (13.1.3).
Here is another explicit example to illustrate the notion of covering orbifold. Let
S be the inﬁnite strip 0 ≤x ≤1 in R2; consider the orbifold mS. Some covering
spaces of S are depicted below.
Thurston — The Geometry and Topology of 3-Manifolds
303
13. ORBIFOLDS
Definition 13.2.3. An orbifold is good if it has some covering orbifold which is
a manifold. Otherwise it is bad.
The teardrop is an example of a bad orbifold. The underlying space for a teardrop
is S2. ΣO consists of a single point, whose neighborhood is modelled on R2/Zn, where
Zn acts by rotations.
By comparing possible coverings of the upper half with possible coverings of the lower
half, you may easily see that the teardrop has no non-trivial connected coverings.
Similarly, you may verify that an orbifold O with underlying space XO = S2
having only two singular points associated with groups Zn and Zn is bad, unless
n = m. The orbifolds with three or more singular points on S2, as we shall see, are
always good. For instance, the orbifold below is S2 modulo the orientation-preserving
symmetries of a dodecahedron.
304
Thurston — The Geometry and Topology of 3-Manifolds
13.2. BASIC DEFINITIONS.
13.11
Proposition 13.2.4. An orbifold O has a universal cover ˜O. In other words, if
∗∈XO −ΣO is a base point for O,
˜O
p→O
is a connected covering orbifold with base point ˜∗which projects to ∗, such that for
any other covering orbifold
˜O′ p′
→O
with base point ˜∗′, p′(˜∗′) = ∗, there is a lifting q : ˜O →˜O′ of p to a covering map of
˜O′.
˜O
❅❅❅
q
❘
˜O′
✠
p′
O
p
❄
The universal covering orbifold ˜O, in some contexts, is often called the universal
branched cover. There is a simple way to prove 13.2.4 in the case ΣO has codimension
2 or more. In that case, any covering space of O is determined by the induced covering
space of XO −ΣO as its metric completion. Whether a covering Y space of XO −ΣO
comes from a covering space of O is a local question, which is expressed algebraically
by saying that π1(Y ) maps to a group containing a certain obvious normal subgroup
of π1(X −ΣO).
When O is a good orbifold, then it is covered by a simply connected manifold,
M. It can be shown directly that M is the universal covering orbifold by proving
that every covering orbifold is isomorphic to M/Γ′, for some Γ′ ⊂Γ, where Γ is the
group of deck transformations of M over O.
Proof of 13.2.4. One proof of the existence of a universal cover for a space X
goes as follows.
Consider pointed, connected covering spaces
˜Xi
pi→X.
For any pair of such covering spaces, the component of the base point in the ﬁber
product of the two is a covering space of both.
13.12
Thurston — The Geometry and Topology of 3-Manifolds
305
13. ORBIFOLDS
˜X3
✠
❅❅❅
❘
˜X1
˜X2
❅❅❅
❘
✠
X
(Recall that the ﬁber product of two maps fi : Xi →X is the space X1 ×X X2 =
{(x1, x2) ∈X1 × X2 : f1(x1) = f2(x2)}.)
If X is locally simply connected, or more generally, if it has the property that
every x ∈X has a neighborhood U such that every covering of X induces a trivial
covering of U (that is, each component of p−1(U) is homeomorphic to U), then one
can take the inverse limit over some set of pointed, connected covering spaces of X
which represents all isomorphism classes to obtain a universal cover for X.
We can follow this same outline with orbifolds, but we need to reﬁne the notion
of ﬁber product. The diﬃculty is best illustrated by example. Two covering maps
S1 = dI
f2
→mi
and
mi →mi
are sketched below, along with the ﬁber product of the underlying maps of spaces.
(This picture is sketched in R3 = R2 ×R1 R2.) The ﬁber product of spaces is a circle
but with a double point. In the deﬁnition of ﬁber product of orbifolds, we must
eliminate such double points, which always lie above ΣO.
To do this, we work in local coordinates. Let U ≈˜U/Γ be a coordinate system.
13.13
We may suppose that U is small enough so in every covering of O, p−1(U) consists
306
Thurston — The Geometry and Topology of 3-Manifolds
13.2. BASIC DEFINITIONS.
of components of the form ˜U/Γ′, Γ′ ⊂Γ. Let
Oi
pi→O
be covering orbifolds (i = 1, 2), and consider components of p−1
i (U), which for
notational convenience we identify with ˜U/Γ1 and ˜U/Γ2. Formally, we can write
˜U/Γ1 = {Γ1y | y ∈˜U}.
[It would be more consistent to use the notation Γ1\ ˜U
instead of ˜U/Γ1]. For each pair of elements γ1 and γ2 ∈Γ, we obtain a map
fγ1,γ2 : ˜U →˜U/Γ1 × ˜U/Γ2,
by the formula
fγ1,γ2y = (Γ1γ1y, Γ2γ2y).
In fact, fγ1,γ2 factors through
˜U/γ−1
1 Γ1γ1 ∩γ−1
2 Γ2γ2.
Of course, fγ1,γ2 depends only on the cosets Γ2γ1 and Γ2γ2. Furthermore, for any
γ ∈Γ, the maps fγ1,γ2 and fγ1γ,γ2γ diﬀer only by a group element acting on ˜U; in
particular, their images are identical so only the product γ1γ−1
2
really matters. Thus,
the “real” invariant of fγ1,γ2 is the double coset
Γ1γ1γ−1
2 Γ2 ∈Γ1\Γ/Γ2.
(Similarly, in the ﬁber product of coverings X1 and X2 of a space X, the components
are parametrized by the double cosets π1X1\π1X/π1X2.) The ﬁber product of ˜U/Γ1
and ˜U/Γ2 over ˜U/Γ, is deﬁned now to be the disjoint union, over elements γ repre-
senting double cosets Γ1\Γ/Γ2 of the orbifolds ˜U/Γ1 ∩γ−1Γ2γ. We have shown above
how this canonically covers ˜U/Γ1 and ˜U/Γ2, via the map f1,γ. This deﬁnition agrees
with the usual deﬁnition of ﬁber product in the complement of ΣO. These locally
deﬁned patches easily ﬁt together to give a ﬁber product orbifold O1 ×O O2. As in
the case of spaces, a universal covering orbifold ˜O is obtained by taking the inverse
limit over some suitable set representing all isomorphism classes of orbifolds.
□
The universal cover ˜O of an orbifold O is automatically a regular cover: for any
13.14
preimage of ˜x of the base point ∗there is a deck transformation taking ˜∗to ˜x.
Definition 13.2.5. The fundamental group π1(O) of an orbifold O is the group
of deck transformations of the universal cover ˜O.
The fundamental groups of orbifolds can be computed in much the same ways as
fundamental groups of manifolds. Later we shall interpret π1(O) in terms of loops
on O.
Here are two more deﬁnitions which are completely parallel to deﬁnitions for
manifolds.
Thurston — The Geometry and Topology of 3-Manifolds
307
13. ORBIFOLDS
Definition 13.2.6. An orbifold with boundary means a space locally modelled
on Rn modulo ﬁnite groups and Rn
+ modulo ﬁnite groups.
When XO is a topological manifold, be careful not to confuse ∂XO with ∂O or
X∂O.
Definition 13.2.7. A suborbifold O1 of an orbifold O2 means a subspace XO1 ⊂
XO2 locally modelled on Rd ⊂Rn modulo ﬁnite groups.
Thus, a triangle orbifold has seven distinct “closed” one-dimensional suborbifolds,
up to isotopy: one S1 and six mI’s.
Note that each of the seven is the boundary of a suborbifold with boundary (deﬁned
in the obvious way) with universal cover D2.
13.15
13.3. Two-dimensional orbifolds.
To avoid technicalities, we shall work with diﬀerentiable orbifolds from now on.
The nature of the singular locus of a diﬀerentiable orbifold may be understood
as follows. Let U = ˜U/Γ be any local coordinate system. There is a Riemannian
metric on ˜U invariant by Γ: such a metric may be obtained from any metric on ˜U by
averaging under Γ. For any point ˜x ∈˜U consider the exponential map, which gives
a diﬀeomorphism from the ǫ ball in the tangent space at ˜x to a small neighborhood
of ˜x. Since the exponential map commutes with the action of the isotropy group of
˜x, it gives rise to an isomorphism between a neighborhood of the image of ˜x in O,
and a neighborhood of the origin in the orbifold Rn/Γ, where Γ is a ﬁnite subgroup
of the orthgonal group On.
Proposition 13.3.1. The singular locus of a two-dimensional orbifold has these
types of local models:
(i) The mirror: R2/Z2, where Z2 acts by reﬂection in the y-axis.
(ii) Elliptic points of order n: R2/Zn, with Zn acting by rotations.
(iii) Corner reﬂectors of order n: R2/Dn, with Dn is the dihedral group of order
2n, with presentation
⟨a, b : a2 = b2 = (ab)n = 1⟩.
The generators a and b correspond to reﬂections in lines meeting at angle π/n.
13.16
308
Thurston — The Geometry and Topology of 3-Manifolds
13.3. TWO-DIMENSIONAL ORBIFOLDS.
Proof. These are the only three types of ﬁnite subgroups of O2.
□
It follows that the underlying space of a two-dimensional orbifold is always a topo-
logical surface, possibly with boundary. It is easy to enumerate all two-dimensional
orbifolds, by enumerating surfaces, together with combinatorial information which
determines the orbifold structure. From a topological point of view, however, it is
not completely trivial to determine which of these orbifolds are good and which are
bad.
We shall classify two-dimensional orbifolds from a geometric point of view. When
G is a group of real analytic diﬀeomorphisms of a real analytic manifold X, then
the elementary properties of (G, X)-orbifolds are similar to the case of manifolds (see
§3.5). In particular a developing map
D : ˜O →X
can be deﬁned for a (G, X)-orbifold O. Since we do not yet have a notion of paths
in O, this requires a little explanation. Let {Ui} be a covering of O by a collection of
open sets, closed under intersections, modelled on ˜Ui/Γi, with ˜Ui ⊂X, such that the
13.17
inclusion maps Ui ⊂Uj come from isometries ˜ϕij : ˜Ui →˜Uj. Choose a “base” chart
˜U0. When U0 ⊃Ui1 ⊂Ui2 ⊃· · · ⊂Ui2n is a chain of open sets (a simplicial path in
the one-skeleton of the nerve of {Ui}), then for each choice of isometries of the form
˜U0
γ0 ˜ϕi1,0
←−˜Ui1
γ′
2 ˜ϕi1,i2
−→
˜Ui2 ←−· · · −→˜Ui2n
one obtains an isometry of ˜Ui2n in X, obtained by composing the transition functions
(which are globally deﬁned on X). A covering space ˜O of O is deﬁned by the cov-
ering {(ϕ, ϕ( ˜Ui))} ⊂G × X, where ϕ is any isometry of ˜Ui obtained by the above
construction.
These are glued together by the obvious “inclusion” maps, (ϕ, ϕ ˜Ui)֒ →(ψ, ψ ˜Uj)
whenever ψ−1 ◦ϕ is of the form γj ◦˜ϕij for some γj ∈Γj.
Thurston — The Geometry and Topology of 3-Manifolds
309
13. ORBIFOLDS
The reader desiring a picture may construct a “foliation” of the space {(x, y, g) |
x ∈X, y ∈XO, g is the germ of a G-map between neighborhoods of x and y}. Any
leaf of this foliation gives a developing map.
Proposition 13.3.2. When G is an analytic group of diﬀeomorphisms of a man-
ifold X, then every (G, X)-orbiifold is good. A developing map
D : ˜O →X
and a holonomy homomorphism
H : π1(O) →G
are deﬁned.
If G is a group of isometries acting transitively on X, then if O is closed or
metrically complete, it is complete (i.e., D is a covering map). In particular, if X is
simply connected, then ˜O = X and π1(O) is a discrete subgroup of G.
13.18
Proof. See §3.5.
□
Here is an example. △2,3,6 has a Euclidean structure, as a 30◦, 60◦, 90◦triangle. The
developing map looks like this:
310
Thurston — The Geometry and Topology of 3-Manifolds
13.3. TWO-DIMENSIONAL ORBIFOLDS.
Here is a deﬁnition that will aid us in the geometric classiﬁcation of two-dimen-
sional orbifolds.
Definition 13.3.3. When an orbifold O has a cell-division of XO such that each
open cell is in the same stratum of the singular locus (i.e., the group associated to
the interior points of a cell is constant), then the Euler number χ(O) is deﬁned by
13.19
the formula
χ(O) =
X
ci
(−1)dim(ci)
1
|Γ(ci)|,
where ci ranges over cells and |Γ(ci)| is the order of the group Γ(ci) associated to
each cell. The Euler number is not always an integer.
The deﬁnition is concocted for the following reason. Deﬁne the number of sheets
of a cover to be the number of preimages of a non-singular point.
Proposition 13.3.4. If ˜O →O is a covering map with k sheets, then
χ( ˜O) = kχ(O).
Proof. It is easily veriﬁed that the number of sheets of a cover can be computed
by the ratio
# sheets =
X
˜x∋p(˜x)=x
( |Γx|
/ |Γ˜x| ),
where x is any point. The formula [???] for the Euler number of a cover follows
immediately.
□
As an example, a triangle orbifold ∆n1,n2,n3 has Euler number 1
2
 P(1/ni) −1

:
here +1 comes from the 2-cell, three −1
2’s from the edges, and 1/(2ni) from each
vertex.
13.20
Thus, ∆2,3,5 has Euler number +1/60. Its universal cover is S2, with deck trans-
formations the group of symmetries of the dodecahedron.
This group has order
120 = 2/(1/60). On the other hand, χ(∆2,3,6) = 0 and χ(∆2,3,7) = −1/84. These
orbifolds cannot be covered by S2.
The general formula for the Euler number of an orbifold O with k corner reﬂectors
of orders n1, . . . , nk and l elliptic points of orders m1, . . . , ml is
13.3.4.
χ(O) = χ(XO) −1
2
X
(1 −1/ni) −
X
(1 −1/mi).
Note in particular that χ(O) ≤χ(XO), with equality if and only if O is the surface
χO or if O = mχO.
Thurston — The Geometry and Topology of 3-Manifolds
311
13. ORBIFOLDS
If O is equipped with a metric coming from invariant Riemannian metrics on the
local models ˜U, then one may easily derive the Gauss-Bonnet theorem,
13.3.5.
Z
O
K dA = 2πχ(O).
One way to prove this is by excising small neighborhoods of the singular locus, and
applying the usual Gauss-Bonnet theorem for manifolds with boundary. For O to
have an elliptic, parabolic or hyperbolic structure, χ(O) must be respectively positive,
zero or negative. If O is elliptic or hyperbolic, then area (O) = 2π|χ(O)|.
Theorem 13.3.6. A closed two-dimensional orbifold has an elliptic, parabolic or
hyperbolic structure if and only if it is good. An orbifold O has a hyperbolic structure
if and only if χ(O) < 0, and a parabolic structure if and only if χ(O) = 0. An orbifold
13.21
is elliptic or bad if and only if χ(O) > 0.
All bad, elliptic and parabolic orbifolds are tabulated below, where
(n1, . . . , nk; m1, . . . , ml)
denotes an orbifold with elliptic points of orders n1, . . . , nk (in ascending order) and
corner reﬂectors of orders m1, . . . , ml (in ascending order). Orbifolds not listed are
hyperbolic.
• Bad orbifolds:
– XO = S2: (n), (n1, n2) with n1 < n2.
– XO = D2: ( ; n), ( ; n1, n2) with n1 < n2.
• Elliptic orbifolds:
– XO = S2: ( ), (n, n), (2, 2, n), (2, 3, 3), (2, 3, 4), (2, 3, 5).
– XO = D2: ( ; ), ( ; n, n), ( ; 2, 2, n), ( ; 2, 3, 3), ( ; 2, 3, 4), ( ; 2, 3, 5), (n; ),
(2; m), (3; 2).
– XO = P2: ( ), (n).
• Parabolic orbifolds:
– XO = S2: (2, 3, 6), (2, 4, 4), (3, 3, 3), (2, 2, 2, 2).
– XO = D2: ( ; 2, 3, 6), ( ; 2, 4, 4), ( ; 3, 3, 3), ( ; 2, 2, 2, 2), (2; 2, 2), (3; 3),
(4; 2), (2; 2; ).
– XO = P2: (2, 2).
– XO = T 2: ( )
– XO = Klein bottle: ( )
– XO = annulus: ( ; )
– XO = M¨obius band: ( ; )
13.21.a
The universal covering space of D2
(;4,4,4) and S2
(4,4,4) · π1(D2
(;4,4,4)) is generated by
reﬂections in the faces of one of the triangles. The full group of symmetries of this
tiling of H2 is π1(D2
(;2,3,8)).
312
Thurston — The Geometry and Topology of 3-Manifolds
13.3. TWO-DIMENSIONAL ORBIFOLDS.
This picture was drawn with a computer by Peter Oppenheimer.
Proof. It is routine to list all orbifolds with non-negative Euler number, as in
13.22
the table. We have already indicated an easy, direct argument to show the orbifolds
listed as bad are bad; here is another. First, by passing to covers, we only need
consider the case that the underlying space is S2, and that if there are two elliptic
Thurston — The Geometry and Topology of 3-Manifolds
313
13. ORBIFOLDS
points their orders are relatively prime. These orbifolds have Riemannian metrics of
curvature bounded above zero,
which implies (by elementary Riemannian geometry) that any surface covering them
must be compact. But the Euler number is either 1 + 1/n or 1/n1 + 1/n2, which is
a rational number with numerator > 2.
Since no connected surface has an Euler number greater than 2, these orbifolds
must be bad.
Question. What is the best pinching constant for Riemannian metrics on these
orbifolds?
All the orbifolds listed as elliptic and parabolic may be readily identiﬁed as the
quotient of S2 or E2 modulo a discrete group. The 17 parabolic orbifolds correspond
to the 17 “wallpaper groups.” The reader should unfold these orbifolds for himself,
13.23
to appreciate their beauty.
Another pleasant exercise is to identify the orbifolds
associated with some of Escher’s prints.
Hyperbolic structures can be found, and classiﬁed, for orbifolds with negative Eu-
ler characteristics by decomposing them into primitive pieces, in a manner analogous
to our analysis of Teichm¨uller space for a surface (§5.3). Given an orbifold O with
χ(O) < 0, we may repeatedly cut it along simple closed curves and then “mirror”
these curves (to remain in the class of closed orbifolds) until we are left with pieces
of the form below. (If the underlying surface is unoriented, then make the ﬁrst cut
so the result is oriented.)
314
Thurston — The Geometry and Topology of 3-Manifolds
13.3. TWO-DIMENSIONAL ORBIFOLDS.
13.24
The orbifolds mP, A(n ; ) and D(n1,n2 ; ) (except the degenerate case A(2,2; )) and
S2
(n1,n2,n3) have hyperbolic structures paremetrized by the lengths of their boundary
components. The proof is precisely analogous to the classiﬁcation of shapes of pants
in §5.3; one decomposes these orbifolds into two congruent “generalized triangles”
(see §2.6).
Thurston — The Geometry and Topology of 3-Manifolds
315
13. ORBIFOLDS
The orbifold D2
( ;m1,...,ml) also can be decomposed into “generalized triangles,”
for instance in the pattern above. One immediately sees that the orbifold has hy-
perbolic structures (provided χ < 0) parametrized by the lengths of the cuts; that
is, (R+)l−3. Special care must be taken when, say, m1 = m2 = 2. Then one of
13.25
the cuts must be omitted, and an edge length becomes a parameter. In general any
disjoint set of edges with ends on order 2 corner reﬂectors can be taken as positive
real parameters, with extra parameters coming from cuts not meeting these edges:
The annulus with more than one corner reﬂector on one boundary component
should be dissected, as below, into D( ; n1,...,nk) and an annulus with two order two
corner reﬂectors. D2
(n; m1,...,ml) is analogous.
316
Thurston — The Geometry and Topology of 3-Manifolds
13.3. TWO-DIMENSIONAL ORBIFOLDS.
13.26
Hyperbolic structures on an annulus with two order two corner reﬂectors on one
boundary component are parametrized by the length of the other boundary compo-
nent, and the length of one of the edges:
(The two all right pentagons agree on a and b, so they are congruent; thus they are
determined by their edges of length l1/2 and l2/2). Similarly, D2
(n; 2,2) is determined
by one edge length, provided n > 2. D2
(2; 2,2) is not hyperbolic. However, it has a
degenerate hyperbolic structure as an inﬁnitely thin rectangle, modulo a rotation of
order 2—or, an interval.
This is consistent with the way in which it arises in considering hyperbolic structures,
in the dissection of D2
(2;m1,...,ml). One can cut such an orbifold along the perpendicular
arc from the elliptic point to an edge, to obtain D2
( ; 2,2,m1,...,ml). In the case of an
annulus with only one corner reﬂector,
13.27
Thurston — The Geometry and Topology of 3-Manifolds
317
13. ORBIFOLDS
note ﬁrst that it is symmetric, since it can be dissected into an isosceles “triangle.”
Now, from a second dissection, we see hyperbolic structures are paremetrized by the
length of the boundary component without the reﬂector.
By the same argument, D2
(n;m) has a unique hyperbolic structure.
All these pieces can easily be reassembled to give a hyperbolic structure on O.
□
From the proof of 13.3.6 we derive
Corollary 13.3.7. The Teichm¨uller space T(O) of an orbifold O with χ(O) < 0
is homeomorphic to Euclidean space of dimension −3χ(XO) + 2k + l, where k is the
number of elliptic points and l is the number of corner reﬂectors.
Proof. O can be dissected into primitive pieces, as above, by cutting along dis-
joint closed geodesics and arcs perpendicular to ∂XO: i.e., one-dimensional hyperbolic
13.28
suborbifolds. The lengths of the arcs, and lengths and twist parameters for simple
closed curves form a set of parameters showing that T(O) is homeomorphic to Eu-
clidean space of some dimension. The formula for the dimension is veriﬁed directly
for the primitive pieces, and so for disjoint unions of primitive pieces. When two
circles are glued together, neither the formula nor the dimension of the Teichm¨uller
space changes—two length parameters are replaced by one length parameter and one
ﬁrst parameter. When two arcs are glued together, one length parameter is lost, and
the formula for the dimension decreases by one.
□
13.4. Fibrations.
There is a very natural way to deﬁne the tangent space T(O) of an orbifold O.
When the universal cover ˜O is a manifold, then the covering transformations act on
T( ˜O) by their derivatives. T(O) is then T( ˜O)/π1(O). In the general case, O is made
up of pieces covered by manifolds, and the tangent space of O is pieced together from
the tangent space of the pieces. Similarly, any natural ﬁbration over manifolds gives
rise to something over an orbifold.
Definition 13.4.1. A ﬁbration, E, with generic ﬁber F, over an orbifold O is an
orbifold with a projection
p : XE →XO
318
Thurston — The Geometry and Topology of 3-Manifolds
13.4. FIBRATIONS.
between the underlying spaces, such that each point x ∈O has a neighborhood
U = ˜U/Γ (with ˜U ⊂Rn) such that for some action of Γ on F, p−1(U) = ˜U × F/Γ
(where Γ acts by the diagonal action). The product structure should of course be
consistent with p: the diagram below must commute.
13.29
˜U × F
→
p−1(U)
˜U
❄
✲U
❄
With this deﬁnition, natural ﬁbrations over manifolds give rise to natural ﬁbra-
tions over orbifolds.
The tangent sphere bundle TS(M) is the ﬁbration over M with ﬁber the sphere
of rays through O in T(M). When M is Riemannian, this is identiﬁed with the unit
tangent bundle T1(M).
Proposition 13.4.2. Let O be a two-orbifold. If O is elliptic, then T1(O) is an
elliptic three-orbifold. If O is Euclidean, then T1(O) is Euclidean. If O is bad, then
TS(O) admits an elliptic structure.
Proof. The unit tangent bundle T1(S2) can be identiﬁed with the grup SO3 by
picking a “base” tangent vector VO and parametrizing an element g ∈SO3 by the
image vector Dg(VO). SO3 is homeomorphic to P3, and its universal covering group
os S3. This correspondence can be seen by regarding S3 as the multiplicative group
of unit quaternions, which acts as isometries on the subspace of purely imaginary
quaternions (spanned by i, j and k) by conjugation. The only elements acting trivially
are ±1. The action of SO3 on T1(S2) = SO3 corresponds to left translation so that
for an orientable O = S2/Γ, T1(O) = T1(S2/Γ) = Γ\SO3 = ˜Γ\S3 is clearly elliptic.
Here ˜Γ is the preimage of Γ in S3. (Whatever Γ stands for, ˜Γ is generally called “the
binary Γ”—e.g., the binary dodecahedral group, etc.)
When O is not oriented, then we use the model T1(S2) = O3/Z2, where Z2 is
generated by the reﬂection r through the geodesic determined by VO. Again, the
13.29
action of O3 on T1(S2) comes from left multiplication on O3/Z2. An element gr, with
g ∈SO3, thus takes g′VO to grg′rVO. But rg′r = sg′s, where s ∈SO3 is 180◦rotation
of the geodesic through VO, so the corresponding transformations of S3,
˜g 7→(˜g˜s) ˜g′ (˜s), are compositions of left and right multiplication, hence isometries.
Thurston — The Geometry and Topology of 3-Manifolds
319
13. ORBIFOLDS
For the case of a Euclidean orbifold O, note that T1E2 has a natural product
structure as E2 × S1. From this, a natural Euclidean structure is obtained on T1E2,
hence on T1(O).
The bad orbifolds are covered by orbifolds S2
(n) or S2
(n1,n2). Then TS(H), where
H is either hemisphere, is a solid torus, so the entire unit tangent space is a lens
space—hence it is elliptic. TS(D2
( ;n)), or TSD2
( ;n1,n2), is obtained as the quotient by
a Z2 action on these lens spaces.
□
As an example, T1(S2
(2,3,5)) is the Poincar´e dodecahedral space. This follows im-
mediately from one deﬁnition of the Poincar´e dodecahedral space as S3 modulo the
binary dodecahedral group. In general, observe that TS(O2) is always a manifold if
O2 is oriented; otherwise it has elliptic axes of order 2, lying above mirrors and con-
sisting of vectors tangent to the mirrors. In more classical terminology, the Poincar´e
dodecahedral space is a Seifert ﬁber space over S2 with three singular ﬁbers, of type
(2, 1), (3, 1) and (5, 1).
When O has the combinatorial type of a polygon, it turns out that XTS(O) is S3,
with singular locus a certain knot or two-component link. There is an a priori reason
to suspect that XTS(O) be S3, since π1O is generated by reﬂections. These reﬂections
13.31
have ﬁxed points when they act on TS( ˜O), so π1(XTS(O)) is the surjective image of
π1TS( ˜O). The image is trivial, since a reﬂection folds the ﬁbers above its axis in half.
Every easily producible simply connected closed three-manifold seems to be S3. We
can draw the picture of TS(O) by piecing.
Over the non-singular part of O, we have a solid torus. Over an edge, we have mI ×I,
with ﬁbers folded into mI; nearby ﬁgures go once around these mI’s. Above a corner
reﬂector of order n, the ﬁber is folded into mI. The ﬁbers above the nearby edges
weave up and down n times, and nearby circles wind around 2n times.
320
Thurston — The Geometry and Topology of 3-Manifolds
13.4. FIBRATIONS.
13.32
When the pieces are assembled, we obtain this knot or link:
When O is a Riemannian orbifold, this gives T1(O) a canonical ﬂow, the geodesic
ﬂow. For the Euclidean orbifolds with XO a polygon, this ﬂow is physically realized
(up to friction and spin) by the motion of a billiard ball. The ﬂow is tangent to the
singular locus. Thus, the phase space for the familiar rectangular billiard table is S3:
There are two invariant annuli, with boundary the singular locus, corresponding to
trajectories orthogonal to a side. The other trajectories group into invariant tori.
Note the two-fold symmetry in the tangent space of a billiard table, which in the
picture is 180◦rotation about the axis perpendicular to the paper. The quotient
orbifold is the same as example 13.1.5.
13.33
Thurston — The Geometry and Topology of 3-Manifolds
321
13. ORBIFOLDS
You can obtain many other examples via symmetries and covering spaces. For
instance, the Borromean rings above have a three-fold axis of symmetry, with quotient
orbifold:
We can pass to a two-fold cover, unwrapping around the Z3 elliptic axis, to obtain
the ﬁgure-eight knot as a Z3 elliptic axis.
This is a Euclidean orbifold, whose fundamental group is generated by order 3 rota-
tions in main diagonals of two adjacent cubes (regarded as fundamental domains for
example 13.1.5).
When O is elliptic, then all geodesics are closed, and the geodesic ﬂow comes from
a circle action. It follows that T1(O) is a ﬁbration in a second way, by projecting to
the quotient space by the geodesic ﬂow! For instance, the singular locus of T1(D2
(2,3,5))
is a torus knot of type (3, 5):
13.34
322
Thurston — The Geometry and Topology of 3-Manifolds
13.5. TETRAHEDRAL ORBIFOLDS.
Therefore, it also ﬁbers over S2
(2,3,5).
In general, an oriented three-orbifold which
ﬁbers over a two-orbifold, with general ﬁber a circle, is determined by three kinds of
information:
(a) The base orbifold.
(b) For each elliptic point or corner reﬂector of order n, an integer 0 ≤k < n
which speciﬁes the local structure. Above an elliptic point, the Zn action
on ˜U × S1 is generated by a 1/n rotation of the disk U and a k/n rotation
of the ﬁber S1. Above a corner reﬂector, the Dn action on ˜U × S1 (with
S1 taken as the unit circle in R2) is generated by reﬂections of ˜U in lines
making an angle of π/n and reﬂections of S1 in lines making an angle of
kπ/n.
(c) A rational-valued Euler number for the ﬁbration. This is deﬁned as the ob-
struction to a rational section—i.e., a multiple-valued section, with rational
weights for the sheets summing to one. (This is necessary, since there is not
usually even a local section near an elliptic point or corner reﬂector).
The Euler number for TS(O) equals χ(O). It can be shown that a ﬁbration of non-
13.35
zero Euler number over an elliptic or bad orbifold is elliptic, and a ﬁbration of zero
Euler number over a Euclidean orbifold is Euclidean.
13.5. Tetrahedral orbifolds.
The next project is to classify orbifolds whose underlying space is a three-manifold
with boundary, and whose singular locus is the boundary. In particular, the case
when XO is the three-disk is interesting—the fundamental group of such an orbifold
(if it is good) is called a reﬂection group. It turns out that the case when O has
Thurston — The Geometry and Topology of 3-Manifolds
323
13. ORBIFOLDS
the combinatorial type of a tetrahedron is quite diﬀerent from the general case.
Geometrically, the case of a tetrahedron is subtle, although there is a simple way
to classify such orbifolds with the aid of linear algebra.
The explanation for this distinction seems to come from the fact that orbifolds of
the type of a simplex are non-Haken. First, we deﬁne this terminology.
A closed three-orbifold is irreducible if it has no bad two-suborbifolds and if every
two-suborbifold with an elliptic structure bounds a three-suborbifold with an elliptic
structure. Here, an elliptic orbifold with boundary is meant to have totally geodesic
boundary—in other words, it must be D3/Γ, for some Γ ⊂O3. (For a non-oriented
three-manifold,this deﬁnition entails being irreducible and P2-irreducible, in the usual
terminology.) Observe that any three-dimensional orbifold with a bad suborbifold
must itself be bad—it is conjectured that this is a necessary and suﬃcient condition
for badness.
13.36
Frequently in three dimensions it is easy to see that certain orbifolds are good
but hard to prove much more about them. For instance, the orbifolds with singular
locus a knot or link in S3 are always good: they always have ﬁnite abelian covers by
manifolds.
Each elliptic two-orbifold is the boundary of exactly one elliptic three-orbifold,
which may be visualized as the cone on it.
An incompressible suborbifold of a three-orbifold O, when XO is oriented, is a
two-suborbifold O′ ⊂O with χ(O′) ≤0 such that every one-suborbifold O′′ ⊂O′
which bounds an elliptic suborbifold of O −O′ bounds an elliptic suborbifold of O′.
O is Haken if it is irreducible and contains an incompressible suborbifold.
Proposition 13.5.1. Suppose XO = D3, ΣO = ∂D3. Then O is irreducible if
and only if:
324
Thurston — The Geometry and Topology of 3-Manifolds
13.5. TETRAHEDRAL ORBIFOLDS.
(a) The one-dimensional singular locus Σ1
O cannot be disconnected by the removal
13.37
of zero, one, or two edges, and
(b) if the removal of γ1, γ2 and γ3 disconnects Σ1
O, then either they are incident
to a commen vertex or the orders n1, n2 and n3 satisfy
1/n1 + 1/n2 + 1/n3 ≤1.
Proof. For any bad or elliptic suborbifold O′ ⊂O, XO′ must be a disk meeting
Σ1
O in 1, 2 or 3 points. XO′ separates XO into two three-disks; one of these gives an
elliptic three-orbifold with boundary O′ if and only if it contains no one-dimensional
parts of ΣO other than the edges meeting ∂XO′. For any set E of edges disconnecting
Σ1
O there is a simple closed curve on ∂XO meeting only edges in E, meeting such an
edge at most once, and separating Σ1
O −E. Such a curve is the boundary of a disk in
XO, which determines a suborbifold. Any closed elliptic orbifold Sn/Γ of dimension
n ≥2 can be suspended to give an elliptic orbifold Sn+1/Γ of dimension n + 1, via
the canonical inclusion On+1 ⊂On+2.
□
Proposition 13.5.2. An orbifold O with XO = D3 and ΣO = ∂D3 is Haken if
and only if it is irreducible, it is not the suspension of an elliptic two-orbifold and it
does not have the type of a tetrahedron.
Proof. First, suppose that O satisﬁes the conditions. Let F be any face of O,
that is a component of ΣO minus its one dimensional part. The closure ¯F is a disk
or sphere, for otherwise O would not be irreducible. If F is the entire sphere, then
O is the suspension of D2
( ; ). Otherwise, consider a curve γ going around just outside
13.38
F, and meeting only edges of Σ1
O incident to ¯F.
If γ meets no edges, then Σ1
O = ∂F (since O is irreducible) and O is the suspension
of D2
( ;n,n). The next case is that γ meets two edges of order n; then they must really
be the same edge, and O is the suspension of an elliptic orbifold D2
( ;n,n1,n2). If γ
meets three edges, then γ determines a “triangle” suborbifold D2
( ;n1,n2,n3) of O. O′
cannot be elliptic, for then the three edges would meet at a point and O would have
the type of a tetrahedron. Since D2
( ;n1,n2,n3) has no non-trivial one-suborbifolds, it
is automatically incompressible, so O is Haken. If γ meets four or more edges, then
Thurston — The Geometry and Topology of 3-Manifolds
325
13. ORBIFOLDS
the two-suborbifold it determines is either incompressible or compressible. But if it
is compressible, then an automatically incompressible triangle suborbifold of O can
be constructed.
If α determines a “compression,” then β determines a triangle orbifold.
The converse assertion, that suspensions of elliptic orbifolds and tetrahedral orb-
ifolds are not Haken, is fairly simple to demonstrate. In general, for a curve γ on
13.39
∂XO to determine an incompressible suborbifold, it can never enter the same face
twice, and it can enter two faces which touch only along their common edge. Such a
curve is evidently impossible in the cases being considered.
□
There is a system of notation, called the Coxeter diagram, which is eﬃcient for
describing n-orbifolds of the type of a simplex. The Coxeter diagram is a graph,
whose vertices are in correspondence with the (n−1)-faces of the simplex. Each pair
of (n−1)-faces meet on an (n−2)-face which is a corner reﬂector of some order k. The
corresponding vertices of the Coxeter graph are joined by k−2 edges, or alternatively,
a single edge labelled with the integer k−2. The notation is eﬃcient because the most
commonly occurring corner reﬂector has order 2, and it is not mentioned. Sometimes
this notation is extended to describe more complicated orbifolds with XO = Dn and
ΣO ⊂∂Dn, by using dotted lines to denote the faces which are not incident. However,
for a complicated polyhedron—even the dodecahedron—this becomes quite unwieldy.
The condition for a graph with n + 1 vertices to determine an orbifold (of the
type of an n-simplex) is that each complete subgraph on n vertices is the Coxeter
diagram for an elliptic (n −1)-orbifold.
Here are the Coxeter diagrams for the elliptic triangle orbifolds:
326
Thurston — The Geometry and Topology of 3-Manifolds
13.5. TETRAHEDRAL ORBIFOLDS.
13.40
Theorem 13.5.3. Every n-orbifold of the type of a simplex has either an elliptic,
Euclidean or hyperbolic structure. The types in the three-dimensional case are listed
below:
This statement may be slightly generalized to include non-compact orbifolds of
the combinatorial type of a simplex with some vertices deleted.
Thurston — The Geometry and Topology of 3-Manifolds
327
13. ORBIFOLDS
Theorem 13.5.4. Every n-orbifold which has the combinatorial type of a simplex
with some deleted vertices, such that the “link” of each deleted vertex is a Euclidean
orbifold, and whose Coxeter diagram is connected, admits a complete hyperbolic struc-
13.41
ture of ﬁnite volume. The three-dimensional examples are listed below:
Proof of 13.5.3 and 13.5.4. The method is to describe a simplex in terms of
the quadratic form models. Thus, an n-simplex σn on Sn has n + 1 hyperfaces. Each
face is contained in the intersection of a codimension one subspace of En+1 with Sn.
Let VO, . . . , Vn be unit vectors orthogonal to these subspaces in the direction away
from σn. Clearly, the Vi are linearly indpendent. Note that Vi · Vi = 1, and when
i̸ = j, Vi · Vj = −cos αij, where αij is the angle between face i and face j. Similarly,
each face of an n-simplex in Hn contained in the intersection of a subspace of En,1
with the sphere of imaginary radius X2
1 + · · · + X2
n −X2
n+1 = −1 (with respect to the
standard inner product X · Y = Pn
i=1 Xi · Yi −Xn+1 · Yn+1 on En,1). Outward vectors
V0, . . . , Vn orthogonal to these subspaces have real length, so they can be normalized
to have length 1. Again, the Vi are linearly independent and Vi · Vj = −cos αij when
i̸ = j. For an n-simplex σn in Euclidean n-space, let VO, . . . , Vn be outward unit
13.42
vectors in directions orthogonal to the faces on σn. Once again, Vi · Vj = −cos αij.
Given a collection {αij} of angles, we now try to construct a simplex. For the
matrix M of presumed inner products, with l’s down the diagonal and −cos αij’s oﬀ
the diagonal. If the quadratic form represented by M is positive deﬁnite or of type
(n, 1), then we can ﬁnd an equivalence to En+1 or En,1, which sends the basis vectors
to vectors VO, . . . , Vn having the speciﬁed inner product matrix. The intersection
328
Thurston — The Geometry and Topology of 3-Manifolds
13.5. TETRAHEDRAL ORBIFOLDS.
of the half-spaces X · Vi ≤O is a cone, which must be non-empty since the {Vi}
are linearly independent. In the positive deﬁnite case the cone intersects Sn in a
simplex, whose dihedral angles βij satisfy cos βij = cos αij, hence βij = αij. In the
hyperbolic case, the cone determines a simplex in RPn, but the simplex may not be
contained in Hn ⊂RPn. To determine the positions of the vertices, observe that
each vertex vi determines a one-dimensional subspace, whose orthogonal subspace is
spanned by VO, . . . , ˆVi, . . . , Vn. The vertex vi is on Hn, on the sphere at inﬁnity, or
outside inﬁnity according to whether the quadratic form restricted to this subspace
is positive deﬁnite, degenerate, or of type (n −1, 1). Thus, the angles {αij} are the
angles of an ordinary hyperbolic simplex if and only if M has type (n, 1), and for
each i the submatrix obtained by deleting the ith row and the corresponding column
is positive deﬁnite. They are the angles of an ideal hyperbolic simplex (with vertices
in Hn or Sn−1
∞) if and only if all such submatrices are either positive deﬁnite, or have
rank n −1.
By similar considerations, the angles {αij} are the angles of a Euclidean n-simplex
if and only if M is positive semideﬁnite of rank n.
13.43
When the angles {αij} are derived from the Coxeter diagram of an orbifold,
then each submatrix of M obtained by deleting the i-th row and the i-th column
corresponds to an elliptic orbifold of dimension n −1, hence it is positive deﬁnite.
The full matrix must be either positive deﬁnite, of type (n, 1) or positive semideﬁnite
with rank n. It is routine to list the examples in any dimension. The sign of the
determinant of M is a practical invariant of the type. We have thus proven theorem
13.5.
In the Euclidean case, it is not hard to see that the subspace of vectors of zero
length with respect to M is spanned by (a0, . . . , an), where ai is the (n−1)-dimensional
area of the i-th face of σ.
To establish 13.5.4, ﬁrst consider any submatrix Mi of rank n−1 which is obtained
by deleting the i-th row and i-th column (so, the link of the i-th vertex is Euclidean).
Change basis so that Mi becomes


1
0
.
.
.
1
0
0


using (a0, . . . , ˆai, . . . , an) as the last basis vector. When the basis vector Vi is put
back, the quadratic form determined by M becomes
Thurston — The Geometry and Topology of 3-Manifolds
329
13. ORBIFOLDS
where −C = −P
j∋j̸=i ai cos αij is negative since the Coxeter diagram was supposed
to be connected. It follows that M has type (n, 1), which implies that the orbifold is
hyperbolic.
□
13.44
13.6. Andreev’s theorem and generalizations.
There is a remarkably clean statement, due to Andreev, describing hyperbolic
reﬂection groups whose fundamental domains are not tetrahedra.
Theorem 13.6.1 (Andreev, 1967).
(a) Let O be a Haken orbifold with
XO = D3,
Σ0 = ∂D3.
Then O has a hyperbolic structure if and only if O has no incompressible
Euclidean suborbifolds.
(b) If O is a Haken orbifold with XO = D3—(ﬁnitely many points) and ΣO =
∂XO, and if a neighborhood of each deleted point is the product of a Eu-
clidean orbifold with an open interval, (but O itself is not such a product)
then O has a complete hyperbolic structure with ﬁnite volume if and only
if each incompressible Euclidean suborbifold can be isotoped into one of the
product neighborhoods.
The proof of 13.6.1 will be given in §??.
Corollary 13.6.2. Let γ be any graph in R2, such that each edge has distinct
ends and no two vertices are joined by more than one edge. Then there is a packing of
circles in R2 whose nerve is isotopic to γ. If γ is the one-skeleton of a triangulation
of S2, then this circle packing is unique up to Moebius transformation.
A packing of circles means a collection of circles with disjoint interiors. The nerve
of a packing is then a graph, whose vertices correspond to circles, and whose edges
correspond to pairs of circles which intersect. This graph has a canonical embedding
in the plane, by mapping the vertices to the centers of the circles and the edges to
straight line segments which will pass through points of tangency of circles.
13.44a
330
Thurston — The Geometry and Topology of 3-Manifolds
13.6. ANDREEV’S THEOREM AND GENERALIZATIONS.
13.45
Proof of 13.6.2. We transfer the problem to S2 by stereographic projection.
Add an extra vertex in each non-triangular region of S2 −γ, and edges connecting
it to neighboring vertices, so that γ becomes the one-skeleton of a triangulation T of
S2.
Let P be the polyhedron obtained by cutting oﬀneighborhoods of the vertices of T,
down to the middle of each edge of T.
Thurston — The Geometry and Topology of 3-Manifolds
331
13. ORBIFOLDS
Let O be the orbifold with underlying space
XO = D3-vertices of P,
and
Σ1
O = edges of P,
each modelled on R3/D2. For any incompressible Euclidean suborbifold O′, ∂XO
must be a curve which circumnavigates a vertex. Thus, O satisﬁes the hypotheses of
13.6.1(b), and O has a hyperbolic structure. This means that P is realized as an ideal
polyhedron in H3, with all dihedral angles equal to 90◦. The planes of the new faces
of P (faces of P but not T) intersect S2
∞in circles. Two of the circles are tangent
whenever the two faces meet at an ideal vertex of P. This is the packing required
13.46
by 13.6.2. The uniqueness statement is a consequence of Mostow’s theorem, since
the polyhedron P may be reconstructed from the packing of circles on S2
∞. To make
the reconstruction, observe that any three pairwise tangent circles have a unique
common orthogonal circle. The set of planes determined by the packing of circles
on S2
∞, together with extra circles orthogonal to the triples of tangent circles coming
from vertices of the triangular regions of S2 −γ cut out a polyhedron of ﬁnite volume
combinatorially equivalent to P, which gives a hyperbolic structure for O.
□
332
Thurston — The Geometry and Topology of 3-Manifolds
13.6. ANDREEV’S THEOREM AND GENERALIZATIONS.
Remark. Andreev also gave a proof of uniqueness of a hyperbolic polyhedron
with assigned concave angles, so the reference to Mostow’s theorem is not essential.
Corollary 13.6.3. Let T be any triangulation of S2. Then there is a convex
polyhedron in R3, combinatorially equivalent to T whose one-skeleton is circumscribed
about the unit sphere (i.e., each edge of T is tangent to the unit sphere). Furthermore,
this polyhedron is unique up to a projective transformation of R3 ⊂P3 which preserves
the unit sphere.
Proof of 13.6.3. Construct the ideal polyhedron P, as in the proof of 13.6.2.
Embed H3 in P3, as the projective model. The old faces of P (coming from faces of
T) form a polyhedron in P3, combinatorially equivalent to T. Adjust by a projective
transformation if necessary so that this polyhedron is in R3. (To do this, transform
P so that the origin is in its interior.)
□
Remarks. Note that the dual cell-division T ∗to T is also a convex polyhedron
in R3, with one-skeleton of T ∗circumscribed about the unit sphere. The intersection
T ∩T ∗= P.
These three polyhedra may be projected to R2 ⊂P3, by stereogrpahic projection,
from the north pole of S2 ⊂P3. Stereographic projection is conformal on the tangent
space of S2, so the edges of T ∗project to tangents to these circles. It follows that the
vertices of T project to the centers of the circles. Thus, the image of the one-skeleton
of T is the geometric embedding in R2 of the nerve γ of the circle packing.
The existence of other geometric patterns of circles in R2 may also be deduced
from Andreev’s theorem. For instance, it gives necessary and suﬃcient condition for
the existence of a family of circles meeting only orthogonally in a certain pattern, or
13.48
meeting at 60◦angles.
One might also ask about the existence of packing circles on surfaces of constant
curvature other than S2. The answers are corollaries of the following theorems:
Thurston — The Geometry and Topology of 3-Manifolds
333
13. ORBIFOLDS
Theorem 13.6.4. Let O be an orbifold such that XO ≈T 2 × [0, ∞), (with some
vertices on T 2 × O having Euclidean links possibly deleted) and ΣO = ∂XO. Then O
admits a complete hyperbolic structure of ﬁnite volume if and only if it is irreducible,
and every incompressible complete, proper Euclidean suborbifold is homotopic to one
of the ends.
(Note that mS1×[0, ∞) is a complete Euclidean orbifold, so the hypothesis implies
that every non-trivial simple closed curve on ∂XO intersects Σ1
O.)
Theorem 13.6.5. Let M 2 be a closed surface, with χ(M 2) < 0.
An orbifold
O such that XO = M 2 × [0, 1] (with some vertices on M 2 × 0 having Euclidean
links possibly deleted), ΣO = ∂XO and Σ1
O ⊂M 2 × O. Then O has a hyperbolic
structure if and only if it is irreducible, and every incompressible Euclidean suborbifold
is homotopic to one of the ends.
By considering π1O, O as in 13.6.4, as a Kleinian group in upper half space with
T 2×∞at ∞, 13.6.4 may be translated into a statement about the existence of doubly
periodic families of circles in the plane, or
13.48.a
334
Thurston — The Geometry and Topology of 3-Manifolds
13.6. ANDREEV’S THEOREM AND GENERALIZATIONS.
13.48.b
Thurston — The Geometry and Topology of 3-Manifolds
335
13. ORBIFOLDS
13.49
families of circles on ﬂat toruses. Similarly, 13.6.5 is equivalent to a statement about
families of circles in hyperbolic structures for M 2; in fact, since M 2 × 1 has no one-
dimensional singularities, it must be totally geodesic in any hyperbolic structure, so
π1M 2 acts as a Fuchsian group. The face planes of M 2 × O give rise to a family of
circles in the northern hemisphere of S2
∞, invariant by this Fuchsian group, so each
face corresponds to a circle in the hyperbolic structure for M 2.
Theorems 13.6.1, 13.6.4 and 13.6.5 will be proved in the next section, by studying
patterns of circles on surfaces.
In example 13.1.5 we saw that the Borromean rings are the singular locus for
a Euclidean orbifold, in which they are elliptic axes of order 2.
With the aid of
Andreev’s theorem, we may ﬁnd all hyperbolic orbifolds which have the Borromean
rings as singular locus. The rings can be arranged so they are invariant by reﬂection
in three orthogonal great spheres in S3. (Compare p. 13.4.)
Thus, an orbifold O having the rings as elliptic axes of orders k, l and m is an
eight-fold covering space of another orbifold, which has the combinatorial type of a
cube.
13.50
By Andreev’s theorem, such an orbifold has a hyperbolic structure if and only if k,
l and m are all greater than 2. If k is 2, for example, then there is a sphere in
S3 separating the elliptic axes of orders l and m and intersecting the elliptic axis
of order 2 in four points. This forms an incompressible Euclidean suborbifold of O,
which breaks O into
336
Thurston — The Geometry and Topology of 3-Manifolds
13.7. CONSTRUCTING PATTERNS OF CIRCLES.
two halves, each ﬁbering over two-orbifolds with boundary, but in incompatible ways
(unless l or m is 2).
Base spaces of the ﬁbrations
When k = l = m = 4, the fundamental domain, as in example 13.1.5, for π1O
acting on H3 is a regular right-angled dodecahedron.
Any of the numbers k, l or m can be permitted to take the value ∞in this
discussion, to denote a parabolic cusp. When l = m = ∞, for instance, then O has
a k-fold cover which is the complement of the untwisted 2k-link chain D2k of 6.8.7.
13.51
13.7. Constructing patterns of circles.
We will formulate a precise statement about patterns of circles on surfaces of
non-positive Euler characteristic which gives theorems 13.6.4 and 13.6.5 as immediate
consequences.
Theorem 13.7.1. Let S be a closed surface with χ(S) ≤0. Let τ be a cell-division
of S into cells which are images of immersions of triangles and quadrangles which
lift to embeddings in ˜S. Let Θ : E →[0, π/2] (where E denotes the set of edges of τ)
be any function satisfying the conditions below:
(i) Θ(e) = π/2 if e is an edge of a quadrilateral of τ.
(ii) If e1, e2, e3 [ei ∈E] form a null-homotopic closed loop, and if P3
i=1 Θ(ei) ≥
π, then these three edges form the boundary of a triangle of τ.
Thurston — The Geometry and Topology of 3-Manifolds
337
13. ORBIFOLDS
(iii) If e1, e2, e3, e4 form a null-homotopic closed loop and if P4
i=1 Θ(ei) = 2π(⇔
Θ(ei) = π/2), then the ei form the boundary of a quadrilateral or of the
union of two adjacent triangles.
Then there is a metric of constant curvature on S, uniquely determined up to a
scalar multiple, a uniquely determined geometric cell-division of S isotopic to τ so
that the edges are geodesics, and a unique family of circles, one circle Cv for each
vertex v of τ, so that Cv1 and Cv2 intersect at a positive angle if and only if v1 and
v2 lie on a common edge. The angles in which Cv1 and Cv2 meet are determined by
the common edges: there is an intersection point of Cv1 and Cv2 in a two-cell σ if and
only if v1 and v2 are vertices of σ. If σ is a quadrangle and v1 and v2 are diagonally
opposite, then Cv1 is tangent to Cv2; otherwise, they meet at an angle of Θ(e), where
13.52
e is the edge joining them in σ.
Proof. First, observe that quadrangles can be eliminated by subdivision into
two triangles by a new edge e with Θ(e) = 0.
There is an extraneous tangency of circles here—in fact, all extraneous tangencies
come from this situation. Henceforth, we assume τ has no quadrangles. The idea
is to solve for the radii of the circles Cv1. Given an arbitrary set of radii, we shall
construct a Riemannian metric on S with cone type singularities at the vertices of
τ, which has a family of circles of the given radii meeting at the given angles. We
adjust the radii until S lies ﬂat at each vertex. Thus, the proof is closely analogous
to the idea that one can make a conformal change of any given Riemannian metric
on a surface until it has constant curvature. Observe that a conformal map is one
which takes inﬁnitesimal circles to inﬁnitesimal circles; the conformal factor is the
ratio of the radii of the target and source circles.
Lemma 13.7.2. For any three non-obtuse angles θ1, θ2 and θ3 ∈[0, π/2] and any
three positive numbers R1, R2, and R3, there is a conﬁguration of 3 circles in both hy-
perbolic and Euclidean geometry, unique up to isometry, having radii Ri and meeting
in angles θi.
338
Thurston — The Geometry and Topology of 3-Manifolds
13.7. CONSTRUCTING PATTERNS OF CIRCLES.
13.53
Proof of lemma. The length lk of a side of the hypothetical triangle of centers
of the circles is determined as the side opposite the obtuse angle π −θk in a triangle
whose other sides are Ri and Rj. Thus, sup(Ri, Rj) < lk ≤Ri + Rj. The three
numbers l1, l2 and l3 obtained in this way clearly satisfy the triangle inequalities
lk < li + lj.
Hence, one can construct the appropriate triangle, which gives the
desired circles.
□
Proof of 13.7.1, continued. Let V denote the set of vertices of τ. For every element
R ∈RV
+ (i.e., if we choose a radius for the circle about each vertex), there is a singular
Riemannian metric, which is pieced together from the triangles of centers of circles
with given radii and angles of intersetcion as in 13.7.2. The triangles are taken in
H2 or E2 depending on whether χ(S) < 0 or χ(S) = 0. The edge lengths of cells of
τ match whenever they are glued together, so we obtain a metric, with singularities
only at the vertices, and constant curvature 0 or −1 everywhere else.
The notion of curvature can easily be extended to Riemannian surfaces with
certain sorts of singularities. The curvature form Kda becomes a measure κ on such
13.54
a surface. Tailors are of necessity familiar with curvature as a measure. Thus, a seam
has curvature (k1 −k2) · µ, where µ is one-dimensional Lebesgue measure and k1 and
k2 are the geodesic curvatures of the two halves.
Thurston — The Geometry and Topology of 3-Manifolds
339
13. ORBIFOLDS
(The eﬀect of gathering is more subtle—it is obtained by putting two lines inﬁnitely
close together, one with positive curvature and one with balancing negative curvature.
Another instance of this is the boundary of a lens.)
More to the point for us is the curvature concentrated at the apex of a cone: it
is 2π −α, where α is the cone angle (computed by splitting the cone to the apex
and laying it ﬂat). It is easy to see that this is the unique value consistent with the
Gauss-Bonnet theorem.
Formally, we have a map
F : RV
+ →RV.
Given an element R ∈RV
+, we construct the singular Riemannian metric on S, as
above; F(R) describes the discrete part of the curvature measure κR on S, in other
13.55
words, F(R)(v) = κR(v). Our problem is to show that O is in the image of F, for
then we will have a non-singular metric with the desired pattern of circles built in.
When χ(S) = 0, then the shapes of the Euclidean triangles do not change when
we multiply R by a constant, so F(R) also does not change. Thus we may as well
normalize so that P
v∈VR(v) = 1. Let ∆⊂RV
+ be this locus—∆is the interior of
the standard |V| −1 simplex. Observe, by the Guass-Bonnet theorem, that
X
v∈V
κR(v) = 0.
Let Z ⊂RV be the locus deﬁned by this equation.
If χ(S) < 0, then changing R by a constant does make a diﬀerence in κ. In this
case, let ∆⊂RV
+ denote the set of R such that the associated metric on S has total
area 2π |χ(S)|. By the Gauss-Bonnet theorem, ∆= F −1(Z) (with Z as above). As
one can easily believe, ∆intersects each ray through O in a unique point, so ∆is a
simplex in this case also. This fact is easily deduced from the following lemma, which
will also prove the uniqueness part of 13.7.1:
Lemma 13.7.3. Let C1, C2 and C3 be circles of radii R1, R2 and R3 in hyperbolic
or Euclidean geometry, meeting pairwise in non-obtuse angles. If C2 and C3 are held
340
Thurston — The Geometry and Topology of 3-Manifolds
13.7. CONSTRUCTING PATTERNS OF CIRCLES.
constant but C1 is varied in such a way that the angles of intersection are constant
but R1 decreases, then the center of C1 moves toward the interior of the triangle of
centers.
13.56
Thus we have
∂α1
∂R1
< 0
,
∂α2
∂R1
> 0
,
∂α3
∂R1
> 0,
where the αi are the angles of the triangle of centers.
Proof of 13.7.3. Consider ﬁrst the Euclidean case. Let l1, l2 and l3 denote the
lengths of the sides of the triangle of centers. The partial derivatives ∂l2/∂R1 and
∂l3/∂R1 can be computed geometrically.
If v1 denotes the center of C1, then ∂v1/∂R1 is determined as the vector whose
orthogonal projections sides 2 and 3 are ∂l2/∂R1 and ∂l3/∂R1. Thus,
R1
∂v1
∂R1
is the vector from v1 to the intersection of the lines joining the pairs of intersection
points of two circles.
Thurston — The Geometry and Topology of 3-Manifolds
341
13. ORBIFOLDS
13.57
When all angles of intersection of circles are acute, no circle meets the opposite
side of the triangle of centers:
C3 meets v1v2
=⇒
C1 and C2 don’t meet.
It follows that ∂v1/∂R1 points to the interior of ∆v1v2v3.
The hyperbolic proof is similar, except that some of it takes place in the tangent
space to H2 at v1.
□
Continuation of proof of 13.7.1. From lemma 13.7.3 it follows that when all three
radii are increased, the new triangle of centers can be arranged to contain the old
one. Thus, the area of S is monotone, for each ray in RV
+. The area near 0 is near
0, and near ∞is near π × (# triangles + 2# quadrangles); thus the ray intersects
∆= F −1(Z) in a unique point.
It is now easy to prove that F is an embedding of ∆in Z. In fact, consider any two
distinct points R and R′ ∈∆. Let V−⊂V be the set of v where R′(v) < R(v). Clearly
V−is a proper subset. Let τV−be the subcomplex of τ spanned by V−. (τV−consists
of all cells whose vertices are contained in V−). Let SV−be a small neighborhood of
τV−. We compare the geodesic curvature of ∂SV−in the two metrics. To do this, we
342
Thurston — The Geometry and Topology of 3-Manifolds
13.7. CONSTRUCTING PATTERNS OF CIRCLES.
may arrange ∂SV−to be orthogonal to each edge it meets. Each arc of intersection
of ∂SV−with a triangle having one vertex in V−contributes approximately αi to the
13.58
total curvature, while each arc of intersection with a triangle having two vertices in
V−contributes approximately βi + γi −π.
In view of 13.7.3, an angle such as α1 increases in the R′ metric. The change in
β1 and γ1 is unpredictable. However, their sum must increase: ﬁrst, let R1 and R2
decrease; π −δ1 −(β1 + β2), which is the area of the triangle in the hyperbolic case,
decreases or remains constant but δ1 also decreases so β1 + γ1 must increase. Then
let R3 increase; by 13.7.3, β1 and γ1 both increase. Hence, the geodesic curvature of
∂SV−increases.
From the Gauss-Bonnet formula,
X
v∈V−
κ(v) =
Z
∂SV−
dg ds −
Z
SV−
K dA + 2πχ(SV′)
it follows that the total curvature at vertices in V−must decrease in the R′ metric.
(Note that the area of SV−decreases, so if k = −1, the second term on the right
decreases.) In particular, F(R)̸ = F(R′), which shows that F is an embedding of ∆.
13.59
The proof that O is in the image of F is based on the same principle as the
proof of uniqueness. We can extract information about the limiting behavior of F as
R approaches ∂∆by studying the total curvature of the subsurface SVO, where VO
consists of the vertices v such that R(v) is tending toward O. When a triangle of τ
has two vertices in VO and the third not in VO, then the sum of the two angles at
vertices in VO tends toward π.
Thurston — The Geometry and Topology of 3-Manifolds
343
13. ORBIFOLDS
344
Thurston — The Geometry and Topology of 3-Manifolds
13.7. CONSTRUCTING PATTERNS OF CIRCLES.
When a triangle of τ has only one vertex in VO, then the angle at that vertex tends
toward the value π −Θ(e), where e is the opposite edge. Thus, the total curvature
of ∂SVO tends toward the value
X
e∈L(τVO)
π −Θ(e)

,
where L(τVO) is the “link of τVO.”
The Gauss-Bonnet formula gives
13.60
Lim
X
v∈VO
κ(v) = −
X
e∈L(τVO)
π −Θ(e)

+ 2πχ(SVO) < 0.
(Note that area (SVO) →0.) To see that the right hand side is always negative, it
suﬃces to consider the case that τVO is connected. Unless τVO has Euler characteristic
one, both terms are non-positive, and the sum is negative. If L(τVO) has length 5 or
more, then
X
e∈L(τVO)
π −Θ(e) > eπ,
so the sum is negative. The cases when L(τVO) has length 3 or 4 are dealt with in
hypotheses (ii) and (iii) of theorem 13.7.1.
When V′ is any proper subset of VO and R ∈∆is an arbitrary point, we also
have an inequality
X
v∈V′
κR(v) > −
X
e∈L(τV′)
π −Θ(e)

+ 2πχ(SV′).
This may be deduced quickly by comparing the R metric with a metric R′ in which
R′(V′) is near 0. In other words, the image F(∆) is contained in the interior of the
polyhedron P ⊂Z deﬁned by the above inequalities. Since F(∆) is an open set
whose boundary is ∂P, F(∆) = interior (P). Since O ∈int(P), this completes the
proof of 13.7.1, and also that of 13.6.4, and 13.6.5.
□
Remarks. This proof was based on a practical algorithm for actually construct-
ing patterns of circles. The idea of the algorithm is to adjust, iteratively, the radii of
the circles. A change of any single radius aﬀects most strongly the curvature at that
vertex, so this proces converges reasonably well.
13.61
The patterns of circles on surfaces of constant curvature, with singularities at
the centers of the circles, have a three-dimensional interpretation. Because of the
inclusions isom(H2) ⊂isom(H3) and isom(E2) ⊂isom(H3), there is associated with
such a surface S a hyperbolic three-manifold MS, homeomorphic to S ×R, with cone
type singularities along (the singularities of S) × R. Each circle on S determines a
totally geodesic submanifold (a “plane”) in MS. These, together with the totally
Thurston — The Geometry and Topology of 3-Manifolds
345
13. ORBIFOLDS
geodesic surface isotopic to S when S is hyperbolic, cut out a submanifold of MS
with ﬁnite volume—it is an orbifold as in 13.6.4 or 13.6.5 but with singularities along
arcs or half-lines running from the top to the bottom.
Corollary 13.7.4. Theorems 13.6.4 and 13.6.5 hold when S is a Euclidean or
hyperbolic orbifold, instead of a surface. (The orbifold O is to have only singularities
as in 13.6.4 or 13.6.5, plus (singularities of S) × I or (singularities of S) × [0, ∞) .)
Proof. Solve for pattern of circles on S in a metric of constant curvature on S—
the underyling surface of S will have a Riemannian metric with cone type singularities
of curvature 2π(1/n −1) at elliptic points of S, and angles at corner reﬂectors of S.
An alternative proof is to ﬁnd a surface ˜S which is a ﬁnite covering space of the
orbifold S, and ﬁnd a hyperbolic structure for the corresponding covering space ˜O
of O. The existence of a hyperbolic structure for O follows from the uniqueness of
the hyperbolic structure on ˜O thence the invariance by deck transformations of ˜O
over O.
□
13.62
13.8. A geometric compactiﬁcation for the Teichm¨uller spaces of
polygonal orbifolds
We will construct hyperbolic structures for a much greater variety of orbifolds by
studying the quasi-isometric deformation spaces of orbifolds with boundary whose
underlying space is the three-disk. In order to do this, we need a description of the
limiting behavior of conformal structure on its boundary. We shall focus on the case
when the boundary is a disjoint union of polygonal orbifolds. For this, the greatest
clarity is attained by ﬁnding the right compactiﬁcations for these Teichm¨uller spaces.
When M is an orbifold, M[ǫ,∞) is deﬁned to consist of points x in M such that
the ball of radius ǫ/2 about x has a ﬁnite fundamental group. Equivalently, no loop
through x of length < ǫ has inﬁnite order in π1(M). M(0,ǫ] is deﬁned similarly. It does
not, in general, contain a neighborhood of the singular locus. With this deﬁnition, it
follows (as in §5) that each component of M(0,ǫ] is covered by a horoball or a uniform
neighborhood of an axis, and its fundamental group contains Z or Z ⊕Z with ﬁnite
index.
In §5 we deﬁned the geometric topology on sequences of hyperbolic three-mani-
folds of ﬁnite volume. For our present purpose, we want to modify this deﬁnition
slightly. First, deﬁne a hyperbolic structure with nodes on a two-dimensional orbifold
O to be a complete hyperbolic structure with ﬁnite volume on the complement of
some one-dimensional suborbifold, whose components are the nodes. This includes
the case when there are no nodes. A topology is deﬁned on the set of hyperbolic
structures with nodes, up to diﬀeomorphisms isotopic to the identity on a given
346
Thurston — The Geometry and Topology of 3-Manifolds
13.8. GEOMETRIC COMPACTIFICATION
surface, by saying that M1 and M2 have distance ≤ǫ if there is a diﬀeomorphism
of O [isotopic to the identity] whose restriction to M1[ǫ′,∞) is a (eǫ)-quasi-isometry to
M2[ǫ′,∞). Here, ǫ′ is some ﬁxed, small number.
13.63
Remark. The related topology on hyperbolic structures with nodes up to dif-
feomorphism on a given surface is always compact. (Compare Jørgensen’s theorem,
5.12, and Mumford’s theorem, 8.8.3.)
This gives a beautiful compactiﬁcation for
the modular space T(M)/ Diﬀ(M), which has been studied by Bers, Earle and Mar-
den and Abikoﬀ. What we shall do works because a polygonal orbifold has a ﬁnite
modular group.
For any two-dimensional orbifold O with χ(O) < 0, let N(O) be the space of all
hyperbolic structures with nodes (up to isotopy) on O.
Theorem 13.8.1. When P is an n-gonal orbifold, N(P) is homeomorphic to the
(closed) disk, Dn−3, with interior T(P). It has a natural cell-structure with open cells
parametrized by the set of nodes (up to isotopy).
Here are the three simplest examples.
If P is a quadrilateral, then T(P) is R. There are two possible nodes. N(P) looks
like this:
If there are two adjacent order 2 corner reﬂectors, the qualitative picture must be
modiﬁed appropriately. For instance,
When P is a pentagon, T(P) is R2. There are ﬁve possible nodes, and the cell-
structure is diagrammed below:
13.64
Thurston — The Geometry and Topology of 3-Manifolds
347
13. ORBIFOLDS
When there is only one node, the pentagon is pinched into a quadrilateral and a
triangle, so there is still one degree of freedom.
When P is a hexagon, there are 9 possible nodes.
Each single node pinches the hexagon into a pentagon and a triangle, or into two
quadrilaterals, so its associated 2-cell is a pentagon or a square. The cell division of
∂D3 is diagrammed below:
(The zero and one-dimensional cells are parametrized by the union of the nodes of
13.65
the incident 2-cells.)
Proof of 13.8.1. It is easy to see that N(P) is compact by familiar arguments,
as in 5.12 and 8.8.3, for instance. In fact, choose ǫ suﬃciently small so that P(0,ǫ]
is always a disjoint union of regular neighborhoods of short arcs. Given a sequence
{Pi}, we can pass to a subsequence so that the core one-orbifolds of the components
348
Thurston — The Geometry and Topology of 3-Manifolds
13.8. GEOMETRIC COMPACTIFICATION
of Pi(0,ǫ] are constant. Extend this system of arcs to a maximal system of disjoint
geodesic arcs {α1, . . . , αk}.
The lengths of all such arcs remain bounded in {Pi}
(this follows from area considerations), so there is a subsequence so that all lengths
converge—possibly to zero. But any set of {l(αi)|l(αi) ≥0} deﬁnes a hyperbolic
structure with nodes, so our sequence converges in N(P).
Furthermore, we have described a covering of N(P) by neighborhoods diﬀeomor-
phic to quadrants, so it has the structure of a manifold with corners. Change of
coordinates is obviously diﬀerentiable. Each stratum consists of hyperbolic struc-
tures with a prescribed set of nodes, so it is diﬀeomorphic to Euclidean space (this
also follows directly from the nature of our local coordinate systems.)
Theorem 13.8.1 follows from this information.
Here is a little overproof.
An
explicit homeomorphism to a disk can be constructed by observing that PL(P)‡ has
a natural triangulation, which is dual to the cell structure of ∂N(P). This arises
from the fact that any simple geodesic on P must be orthogonal to the mirrors, so
a geodesic lamination on P is ﬁnite. The simplices in PL(P) are measures on a
maximal family of geodesic one-orbifolds.
13.66
A projective structure for PL(P)—that is, a piecewise projective§ homeomor-
phism to a sphere—can be obtained as follows (compare Corollary 9.7.4). The set
of geodesic laminations on P is in one-to-one correspondence with the set of cell
divisions of P which have no added vertices.
Geometrically, in fact, a geometric
lamination extends in the projective (Klein) model to give a subdivision of the dual
polygon.
Take the model P now to be a regular polygon in R2 ⊂R3. Let V be the vertex
set. For any function f : V →R, let Cf be the convex hull of the set of points
‡For deﬁnition, and other information, see p. 8.58
§See remark 9.5.9.
Thurston — The Geometry and Topology of 3-Manifolds
349
13. ORBIFOLDS
obtained by moving each vertex v of P to a height f(v) (positive or negative along
the perpendicular to R2 through v).
The “top” of Cf gives a subdivision of P.
The nature of this subdivision is unchanged if a function which extends to an aﬃne
function from R2 to R is added to f. Thus, we have a map RV /R3 →GL(P). To lift
the map to measured laminations, take the directional derivative at O of the bending
measure for the top of the convex hull, in the direction f. The global description of
this map is that a function f is associated to the measure which assigns to each edge
e of the bending locus the change in slope of the intersection of the faces adjacent to
e with a plane perpendicular to e.
It is geometrically clear that we thus obtain a piecewise linear homeomorphism,
13.67
e : ML(P) ≈RV −3 −0.
The set of measures which assigns a maximal value of 1 to an edge gives a realization
of PL(P) as a convex polyhedral sphere Q in RV −3.
The dual polyhedron Q∗—
which is, by deﬁnition, the set of vectors X ∈RV −3 such that supy∈Q X · Y = 1—is
the boundary of a convex disk, combinatorially equal to N(P). This seems explicit
enough for now.
□
13.9. A geometric compactiﬁcation for the deformation spaces of certain
Kleinian groups.
Let O be an orbifold with underlying space XO = D3, ΣO ⊂∂D3, and ∂ΣO a
union of polygons.
We will use the terminology Kleinian structure on O to mean a diﬀeomorphism
of O to a Kleinian manifold B3 −LΓ/Γ, where Γ is a Kleinian group.
In order to describe the ways in which Kleinian structures on O can degenerate,
we will also deﬁne the notion of a Kleinian structure with nodes on O. The nodes
are meant to represent the limiting behavior as some one-dimensional suborbifold
S becomes shorter and shorter, ﬁnally becoming parabolic. We shall see that this
happens only when S is isotopic in one or more ways to ∂O; the geometry depends on
the set of suborbifolds on ∂O isotopic to S which are being pinched in the conformal
geometry of ∂O. To take care of the various possibilities, nodes are to be of one of
these three types:
(a) An incompressible one-suborbifold of ∂O.
(b) An incompressible two-dimensional suborbifold of O, with Euler character-
istic zero and non-empty boundary. In general, it would be one of these
ﬁve:
13.68
350
Thurston — The Geometry and Topology of 3-Manifolds
13.9. GEOMETRIC COMPACTIFICATION
but for the orbifolds we are considering only the last two can occur.
(c) An orbifold T modelled on P2k × R, k > 2 where P2k is a polygon with 2k
sides. The sides of P2k are to alternate being on ∂O and in the interior of
O. (Cases a and b could be subsumed under this case by thickening them
and regarding them as the cases k = 1 and k = 2.)
A Kleinian structure with nodes is now deﬁned to be a Kleinian structure in
the complement of a union of nodes of the above types, neighborhoods of the nodes
in being horoball neighborhoods of cusps in the Kleinian structures. Of course, if
O minus the nodes is not connected, each component is the quotient of a separate
Kleinian group (so our deﬁnition was not general enough for this case).
Let N(O) denote the set of all Kleinian structure with nodes on O, up to homeo-
morphisms isotopic to the identity. As for surfaces, we deﬁne a topology on N(O), by
saying that two structures K1 and K2 have distance ≤ǫ if there is a homeomorphism
between them which is an eǫ −quasi-isometry on K1[ǫ,∞) intersected with the convex
hull of K1.
Theorem 13.9.1. Let O be as above with O irreducible and ∂O incompressible. If
O has one non-elementary Kleinian structure, then N(O) is compact. The conformal
structure on ∂O is continuous, and it gives a homeomorphism to a disk,
N(O) ≈N(∂O).
Note: The necessary and suﬃciently conditions for existence of a Kleinian struc-
ture will be given in [???] or they can be deduced from Andreev’s theorem 13.6.1.
13.69
We will use 13.6.1 to prove existence.
Proof. We will study the convex hulls of the Kleinian structures with nodes on
O. (When the Kleinian structure is disconnected, this is the union of convex hulls of
the pieces.)
Lemma 13.9.2. There is a uniform upper bound for the volume of the convex hull,
H, of a Kleinian structure with nodes on O.
Proof of 13.9.2. The bending lamination for ∂O has a bounded number of
components. Therefore, H is (geometrically) a polyhedron with a bounded number
of faces, each with a bounded number of sides. Hence the area of the boundary of
Thurston — The Geometry and Topology of 3-Manifolds
351
13. ORBIFOLDS
the polyhedron is bounded. Its volume is also bounded, in view of the isoperimetric
inequality,
volume (S) ≤1/2 area(∂S)
for a set S ⊂H3. (cf. §5.11).
□
Theorem 13.9.1 can now be derived by an adaptation of the proof of Jørgensen’s
theorem (5.12) to the present situation. It can also be proved by a direct analysis
of the shape of H. We will carry through this latter course to make this proof more
concrete and self-contained.
The ﬁrst observation is that H can degenerate only when some edges of H become
very long. When a face of H has vertices at inﬁnity, “length” is measured here as
the distance between canonical neighborhoods of the vertices. In fact, if the edges
of H remain bounded in length, the faces remain bounded in shape by (§13.8, for
13.70
instance; the components of ∂H can be treated as single faces for this analysis). If we
view XH as a convex polyhedron in H3 then as long as a sequence {Hi} has all faces
remaining bounded in shape, there is a subsequence such that the polyhedra {XHi}
converge, in the sense that the maps of each face into H3 converge. One possibility is
that the limiting map of XH has a two-dimensional image: this happens in the case
of a sequence of quasi-Fuchsian groups converging to a Fuchsian group, and we do
not regard the limit as degenerate. The signiﬁcant point is that two silvered faces of
H (faces of H not on ∂H) which are not incident (along an edge or at a cusp) cannot
come close together unless their diameter goes to inﬁnity, because any points of close
approach are deep inside H(0,ǫ].
We can obtain a good picture of the degeneration which occurs as an edge becomes
very long by the following analysis. We will consider only edges which are not in the
interior of ∂H. Since the area of each face of H is bounded, any edge e of H which is
very long must be close and nearly parallel, for most of its length all but a bounded
part, of its length, on both sides, to other edges of its adjacent faces.
Similarly, these nearly parallel edges must be close and nearly parallel to still
more edges on the far side from e. How long does this continue? Remember that H
has an angle at each edge. In fact, if we ignore edges in the interior of ∂H, no angle
exceeds 90◦. Special note should be made here of the angles between ∂H and mirrors
13.71
352
Thurston — The Geometry and Topology of 3-Manifolds
13.9. GEOMETRIC COMPACTIFICATION
of H: the condition for convexity of H is that ∂H, together with its reﬂected image,
is convex, so these angles also are ≤90◦. (If they are strictly less, then that edge
of ∂H is part of the bending locus, and consequently it must have ends on order 2
corner reﬂectors.) Since H is geometrically a convex polyhedron, the only way that
it can be bent so much along such closely spaced lines is that it be very thin. In
other words, along most of the length of e, the planes perpendicular to e ⊂XH ⊂H3
intersect XH in a small polygon, which represents a suborbifold. It has 2, 3 or 4
intersections with edges of XH not interior to ∂H.
Thurston — The Geometry and Topology of 3-Manifolds
353
13. ORBIFOLDS
By area-angle considerations, this small suborbifold must have non-negative Euler
characteristic. We investigate the cases separately.
(a) χ = 0,
∂= ∅
(i)
3
3
3
This is automatically incompressible, and since it is closed,
it must be homotopic to a cusp. But this is supposed to be avoided by
keeping our investigations away from the vertices of faces of P.
(ii)
2
2
2
2
Either it is incompressible, and avoided as in (i), or com-
pressible, so it is homotopic to some edge of H.
But since it is small, it must be very close to that edge. This contradicts
the way it was chosen—or, in any case, it can account for only a small part
13.72
of the length of e.
(b) χ = 0,
∂̸ = ∅:
(i)
2
2
m
m
m
∂
(ii)
m
m
∂
∂
where m denotes a mirror.
These can occur either as small ∂-incompressible suborbifolds (repre-
senting incipient two-dimensional nodes) or as small ∂-compressible orb-
ifolds, representing the boundary of a neighborhood of an incipient one-
dimensional node.
(c) χ > 0. This can occur, since O is irreducible and ∂O incompressible.
We now can see that H is decomposed into reasonably wide convex pieces, joined
together along long thin spikes whose cross-sections are two-dimensional orbifolds
354
Thurston — The Geometry and Topology of 3-Manifolds
13.9. GEOMETRIC COMPACTIFICATION
with boundary. There also may be some long thin spikes representing neighborhoods
of short one-suborbifolds (arcs) of ∂O.
H(0,ǫ] contains all the long spikes. It may also intersect certain regions between
13.73
spikes, where two silvered faces of H come close together. If so, then H(0,ǫ] contains
the entire region, bounded by spikes (since each edge of the two nearby faces comes
to a spike within a bounded distance, as we have seen).
The fundamental group of that part of H must be elementary: in other words, all
faces represent reﬂections in planes perpendicular to or containing a single axis.
It should by now be clear that N(O) is compact. By [???], Kleinian structures with
nodes of a certain type on O are parametrized, if they exist, by conformal structures
with nodes of the appropriate type on ∂O. Given a Kleinian structure with nodes,
K, and a nearby element K′ in N(O), theer is a map with very small dilation from
all but a small neighborhood of the nodes in ∂K to ∂K′, covering all but a long thin
neck; this implies that ∂K′ is near ∂K in N(∂O). Therefore, the map from N(O) to
N(∂O) is continuous. Since N(O) is compact, the image is all of N(∂O). Since the
map is one-to-one, it is a homeomorphism.
□
To be continued. . . .
Thurston — The Geometry and Topology of 3-Manifolds
355
William P. Thurston
The Geometry and Topology of Three-Manifolds
Electronic version 1.1 - March 2002
http://www.msri.org/publications/books/gt3m/
This is an electronic edition of the 1980 notes distributed by Princeton University.
The text was typed in TEX by Sheila Newbery, who also scanned the ﬁgures. Typos
have been corrected (and probably others introduced), but otherwise no attempt has
