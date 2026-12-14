---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-010-chunks-51-55
section_title: "chunk of 120 liness 51-55"
pages: 51-55
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
that there are forms ω
p
, p = m, . . ., m fulfilling
sωp + dωp−1 = 0 for p = m + 1, . . ., m , sωm = 0 (9.4)
with m ∈ {0, . . ., m}. Eqs. (9.4) are called the descent equations. We call the forms
ω
p
, p = m, . . ., m − 1 descendants of ω
m, and ωm the bottom form of the descent
equations.
Furthermore we have seen that ω
m and its descendants are determined only up
to coboundaries of H(s|d). In fact, for given cohomology class H∗,m(s|d) represented
by ω
m, this is the only ambiguity in the solution of the descent equations, modulo
constant forms at form-degree 0. This is so because a trivial solution of the consistency
condition can only have trivial descendants, except that ω
0
can contain a constant.
Indeed, assume that ω
p
is trivial, ω
p = sηp +dηp−1
. Inserting this in sωp +dωp−1 = 0
gives d(ω
p−1 − sηp−1
) = 0 and thus, by (9.1), ω
p−1 = sηp−1 + dηp−2 + δ
p−1
0 α where
α ∈ R can occur only when p − 1 = 0. Hence, when ω
p
is trivial, its first descendant
ω
p−1
is necessarily trivial too, except for a possible pure number when p = 1. By
induction this applies to all further descendants too.
Shortest descents. The ambiguity in the solution of the descent equations implies
in particular that all nonvanishing forms which appear in the descent equations can
be chosen such that none of them is trivial in H(s|d) because otherwise we can
“shorten” the descent equations. In particular, there is thus a “shortest descent” (i.e.,
a maximal value of m) for every nontrivial cohomology class H∗,m(s|d). A shortest
descent is realized precisely when all the forms in the descent equations are nontrivial.
An equivalent characterization of a shortest descent is that the bottom form ω
m is
nontrivial in H∗,m(s|d) if m > 0, respectively that it is nontrivial in H∗,0(s|d) even
up to a constant if m = 0 (i.e., that ω
m 6= sηm + dηm−1 + δ
m−1
0 α, α ∈ R). The
latter statement holds because the triviality of any nonvanishing form in the descent
equations implies necessarily that all its descendants, and thus in particular ω
m, are
trivial too except for a number that can contribute to ω
0
. Of course, the shortest
descent is not unique since one may still make trivial redefinitions which do not
change the length of a descent.
9.3 Lifts and obstructions
We have seen that the bottoms ω
m of the descent equations associated with solutions
ω
m of the consistency conditions sωm + dωm−1 = 0 are cocycles of s, sωm = 0, which
are non trivial in H∗,0(s|d) (even up to a constant if m = 0). In particular, they are
non trivial in H(s).
One can conversely ask the following questions. Given a non trivial cocycle of
H(s): (i) Is it trivial in H(s|d)?; (ii) Can it be viewed as bottom of a non trivial
descent? These questions were raised for the first time in [96, 97] and turn out to
contain the key to the calculation of H(s|d) in theories of the Yang-Mills type.
72

We say that an s-cocycle ω
p
can be “lifted” k times if there are forms
ω
p+1, . . ., ωp+k
such that dωp + sωp+1 = 0, . . . , dωp+k−1 + sωp+k = 0. Contrary
to the descent, which is never obstructed, the lift of an element of H(s) can be obstructed because the cohomology of s is non trivial. Let a be an s-cocycle and let
us try to construct an element “above it”. To that end, one must compute da and
see whether it is s-exact. It is clear that da is s-closed; the obstructions to it being
s-exact are thus in H(s). Two things can happen. Either da is not s-exact,
da = m (9.5)
with m a non trivial cocycle of H(s). Or da is s-exact, in which case one has
da + sb = 0 (9.6)
for some b. Of course, b is defined up to a cocycle of s.
In the first case, it is clear that “the obstruction” m to lifting a, although non
trivial in H(s) is trivial in H(s|d). Furthermore a itself cannot be trivial in H(s|d)
since trivial elements a = su + dv can always be lifted (da = s(−du)).
In the second case, one may try to lift a once more. Thus one computes db. Again,
it is easy to verify that db is an s-cocycle. Therefore, either db is not s-exact,
db + sc = n “Case A” (9.7)
for some non trivial cocycle n of H(s) (we allow here for the presence of the exact term
sc - which can be absorbed in n - because usually, one has natural representatives
of the classes of H(s), and db may differ from such a representative n by an s-exact
term). Or db is s-exact,
db + sc = 0 “Case B” (9.8)
for some c.
Note that in case A, b is defined up to the addition of an s-cocycle, so the “obstruction” n to lifting a a second time is really present only if n cannot be written as
dt+sq where t is an s-cocycle, i.e., if n is not in fact the obstruction to the first lift of
some s-cocycle. The obstructions to second lifts are therefore in the space H(s)/Im d
of the cohomology of s quotientized by the space of obstructions to first lifts. If the
obstruction to lifting a a second time is really present, then a is clearly non trivial in
H(s|d). And in any case, n is trivial in H(s|d).
In case B, one can continue and try to lift a a third time. This means computing
dc. The analysis proceeds as above and is covered by the results of the next subsection.
9.4 Length of chains and structure of H(s|d)
By following the above procedure, one can construct a basis of H(s) which displays
explicitly the lift structure and the obstructions.
73

Theorem 9.1 If Hp
(d, Ω) = δ
p
0R for p = 0, . . ., n − 1 and the equations of motions
are consistent, there exists a basis
{[1], [h
0
ir
], [hˆ
ir
], [e
0
αs
]} (9.9)
of H(s) such that the representatives fulfill
shr+1
ir + dhr
ir = hˆ
ir
,
shr
ir + dhr−1
ir = 0,
.
.
. (9.10)
sh1
ir + dh0ir = 0,
sh0
ir = 0
and
form degree e
s
αs = n,
ses
αs + des−1αs = 0,
.
.
. (9.11)
se1
αs + de0αs = 0,
se0
αs = 0,
for some forms h
q
ir
, q = 1, . . ., r + 1 and e
p
αs
, p = 1, . . ., s. Here, [a] denotes the class
of the s-cocycle a in H(s).
We recall that a set {fA} of s-cocycles is such that the set {[fA]} forms a basis
of H(s) if and only if the following two properties hold: (i) any s-cocycle is a linear
combination of the fA’s, up to an s-exact term; and (ii) if λ
AfA = sg, then the
coefficients λ
A all vanish.
The elements of the basis (9.9) have the following properties: The h
0
ir
can be
lifted r times, until one hits an obstruction given by hˆ
ir
. By contrast, the e
0
αs
can be
lifted up to maximum degree without meeting any obstruction. We stress that the
superscripts of h
q
ir
and e
p
αs
in the above theorem do not indicate the form-degree but
the increase of the form-degree relative to h
0
ir
and e
0
αs
respectively. The form-degree
of h
0
ir
is not determined by the above formulae except that it is smaller than n − r.
e
0
αs
has form-degree n − s.
We shall directly construct bases with such properties in the Yang-Mills setting,
for various (sub)algebras fulfilling (9.1), thereby proving explicitly their existence in
the concrete cases relevant for our purposes. The proof of the theorem in the general
case is given in appendix 9.A following [142]. We refer the interested reader to the
pioneering work of [96, 97, 98] for a proof involving more powerful homological tools
(“exact couples”).
For a basis of H(s) with the above properties, the eqs (9.10) provide optimum
lifts of the h
0
ir
. The hˆ
ir
represent true obstructions; by using the ambiguities in the
successive lifts of h
0
ir
, one cannot lift h
0
ir more than r times. This is seen by using
74

a recursive argument. It is clear that the h
0
i0
cannot be lifted at all since the hˆ
i0
are independent in H(s). Consider next h
0
i1
and the corresponding chain, sh0
i1 = 0,
dh0
i1 + sh1
i1 = 0, dh1
i1 + sh2
i1 = hˆ
i1
. Suppose that the linear combination α
i1h
0
i1
could
be lifted more than once, which would occur if and only if α
i1 hˆ
i1 was the obstruction
to the single lift of an s-cocycle, i.e., α
i1hˆ
i1 = da + sb, sa = 0. Since (9.9) provides a
basis of H(s), one could expand a in terms of {1, h0
ir
,
ˆhir
, e0
αs
} (up to an s-exact term),
a = α
i0 h0
i0 + · · ·. Computing da using (9.10) and (9.11), and inserting the resulting
expression into hˆ
i1 = da + sb, one gets hˆi1 = α
i0 hˆ
i0 + s(·), leading to a contradiction
since the hˆ
i1 and hˆi0 are independent in cohomology. The argument can be repeated
in the same way for bottoms leading to longer lifts and is left to the reader.
It follows from this analysis that the h
0
ir
are s-cocycles that are non-trivial in
H(s|d) - while, of course, the hˆ
ir are trivial. In fact, the advantage of a basis of the
type of (9.9) for H(s) is that it gives immediately the cohomology of H(s|d).
Theorem 9.2 If {[1], [h
0
ir
], [hˆ
ir
], [e
0
αs
]} is a basis of H(s) with the properties of theorem 9.1, then an associated basis of H(s|d) is given by
{[1], [h
q
ir
], [e
p
αs
] : q = 0, . . ., r, p = 0, . . ., s} (9.12)
where in this last list, [ ] denotes the class in H(s|d).
Proof: The proof is given in the appendix 9.B.
The theorem shows in particular that the e
0
αs
, just like the h
0
ir
, are non trivial
s-cocycles that remain non trivial in H(s|d). This property holds even though they
can be lifted all the way to maximum form-degree n (while the lifts of the h
0
ir
are
obstructed before). The basis of H(s|d) is given by the non trivial bottoms h
0
ir
, e
0
αs
and all the terms in the descent above them (up to the obstructions in the case of
h
0
ir
).
9.5 Descent equations with weaker assumptions on H(d)
So far we have assumed that (9.1) holds. We shall now briefly discuss the modifications when (9.1) is replaced by an appropriate weaker prerequisite. Applications of
these modifications are described below.
Let {α
p
ip
} be a set of p-forms representing Hp(d) (hence, the superscript of the
α’s indicates the form-degree, the subscript ip labels the inequivalent α’s for fixed
p). That is, any d-closed p-form is a linear combination of the α
p
ip with constant
coefficients λ
ip
, modulo a d-exact form,
dωp = 0 ⇔ ω
p = λip α
p
ip + dηp−1
, dαp
ip = 0, (9.13)
and no nonvanishing linear combination of the α
p
ip
is d-exact.
Now, in order to derive the descent equations, it is quite crucial that the equality
d(sωp) = 0 implies sωp + dωp−1 = 0. However, if Hp(d) is non trivial, we must allow
for a combination of the α
p
ip
on the right hand side, and this spoils the descent. This
75

phenomenon cannot occur if no α
p
ip
is s-exact modulo d. Thus, in order to be able to
use the tools provided by the descent equations, we shall assume that the forms non
trivial in Hp(d) remain non trivial in H(s|d) for p < n. More precisely, it is assumed
that the α
p
ip with p < n have the property that no nonvanishing linear combination
of them is trivial in H(s|d),
p < n : λ
ip α
p
ip = sηp + dηp−1 ⇒ λ
ip = 0 ∀ ip . (9.14)
This clearly implies the central property of the descent,
p < n : d(sωp) = 0 ⇔ ∃ ω
p−1
: sωp + dωp−1 = 0. (9.15)
Indeed, by (9.13), d(sωp) = 0 implies sωp + dωp−1 = λ
ip α
p
ip
for some ω
p−1 and λip
.
(9.14) implies now λ
ip = 0 whenever p < n.
When (9.14) holds, the discussion of the descent equations proceeds as before.
The only new feature is the fact that the α
p
ip
yield additional nontrivial classes of
H(s|d) and H(s). Indeed, dαp
ip = 0 implies d(sα
p
ip
) = 0 and thus, due to (9.15),
sα
p
ip + dαp−1ip = 0 for some α
p−1
ip
(which may vanish). Hence, the α
p
ip
are cocycles of
H(s|d) and they are nontrivial by (9.14). In particular, some of the α
p
ip may have a
nontrivial descent. Theorems (9.1) and (9.2) get modified because the α
p
ip
and their
nontrivial descendants (if any) represent classes of H(s|d) in addition to the [h
q
ir
] and
[e
p
αs
] (q = 0, . . ., r, p = 0, . . ., s), while H(s) receives additional classes represented
by nontrivial bottom forms corresponding to the α
p
ip
.
Applications. 1. The above discussion is important to cover the space of local
forms which are not allowed to depend explicitly on the x
µ
. Indeed, in that space
Hp(d) is represented for p < n by the constant forms cµ1...µp dxµ1. . .dxµp (theorem
4.3). Now, the equations of motion may be such that some of the constant forms
become trivial in H(s|d). We know that this cannot happen in form-degree zero, but
nothing prevents it from happening in higher form-degrees. For instance, for a single
abelian gauge field with Lagrangian L = (−1/4)F
µνFµν +kµAµ with constant kµ
, the
equations of motion read ∂νF
νµ + kµ = 0 and imply that the constant (n − 1)-form
⋆k =
1
(n−1)!dxµ1
. . .dxµn−1 ǫµ1...µn k
µn is trivial in H(s|d), s ⋆ A∗ + d ⋆ F + (−)n ⋆ k = 0.
Hence, for this Lagrangian (9.14) is not fulfilled. Of course, the example is academic
and the Lagrangian is not Lorentz-invariant. The triviality of ⋆k in H(s|d) is a
consequence of the linear term in the Lagrangian.
(9.14) is fulfilled in the space of x-independent local forms for Lagrangians having
no linear part in the fields, for which the equations of motion reduce identically to
0 = 0 when the fields are set to zero. It is also fulfilled if one restricts one’s attention
to the space of Poincar´e invariant local forms. [And it is also trivially fulfilled in
the space of all local forms with a possible explicit x-dependence, as we have seen].
For this reason, (9.14) does not appear to be a drastic restriction in the space of
x-independent local forms.
Note that the classification of the elements (and the number of these elements)
in a basis of H(s) having the properties of theorem 9.1 depends on the context.
76

For instance, for a single abelian gauge field with ghost C, dxµC is non trivial in the
algebra of local forms with no explicit x-dependence, and so can be taken as a h
0
i1
; but
it becomes trivial if one allows for an explicit x-dependence, dxµC = d(x
µC)+s(xµA),
and so can be regarded in that case as a hˆ
i0
.
2. Another instance where the descent equations with the above assumption on
H(d) play a rˆole is the cohomology H(δ|d, Iχ), where Iχ is the space of G-invariant
local forms depending only on the variables χ
u
∆ defined in section 8.1 and on the x
µ
and dxµ. Hp(d, Iχ) is represented for p < n by the “characteristic classes”, i.e., by Ginvariant polynomials P(F) in the curvature 2-forms F
I
[62, 101] (these polynomials
are d-exact in the space of all local forms, but they are not d-exact in Iχ). Using this
result on Hp(d, Iχ), one proves straightforwardly by means of the descent equations
that H(δ|d, Iχ) is isomorphic to the characteristic cohomology in the space of gauge
invariant local forms (“equivariant characteristic cohomology”) which will play an
important rˆole in the analysis of the consistency condition performed in section 11.
3. Finally we mention that the above discussion was used within the computation
of the local BRST cohomology in Einstein-Yang-Mills theory [25]. In that case Hp(d)
is nontrivial in certain form-degrees p < n due to the nontrivial De Rham cohomology
of the manifold in which the vielbein fields take their values. The corresponding α
p
ip
fulfill (9.14) and have a nontrivial descent (in contrast, the constant forms and the
characteristic classes met in the two instances discussed before do not descend).
9.6 Cohomology of s + d
The descent equations establish a useful relation between H∗,n(s|d), H(d) and the
cohomology of the differential ˜s that combines s and d,
s˜ = s + d. (9.16)
Note that ˜s squares to zero thanks to s
2 = sd + ds = d2 = 0 and defines thus a
cohomology H(˜s) in the space of formal sums of forms with various degrees,
ω˜ =
X
p
ω
p
.
We call such sums total forms. Cocycles of H(˜s) are defined through
s˜ω˜ = 0, (9.17)
while coboundaries take the form ˜ω = ˜sη˜. Consider now a cocycle ˜ω =
Pm
p=m ω
p of
H(˜s). The cocycle condition (9.17) decomposes into
dωm = 0, sωm + dωm−1 = 0, . . . , sωm = 0.
These are the descent equations with top-form ω
m and the supplementary condition
dωm = 0. The extra condition is of course automatically fulfilled if m = n. Hence,
assuming that Eq. (9.14) holds, every cohomology class of H∗,n(s|d) gives rise to a
cohomology class of H(˜s). Evidently, this cohomology class of H(˜s) is nontrivial if
77

its counterpart in H∗,n(s|d) is nontrivial (since ˜ω = ˜sη˜ implies ω
n = sηn +dηn−1
). All
additional cohomology classes of H(˜s) (i.e. those without counterpart in H∗,n(s|d))
correspond precisely to the cohomology classes of H(d) in form degrees < n and
thus to the α
p
ip with p < n in the notation used above. Indeed, dωm = 0 implies
ω
m = λimαm
im + dηm−1 by (9.13). Furthermore, as shown above, each α
m
im
gives rise
to a solution of the descent equations and thus to a representative of H(˜s). These
representatives are nontrivial and inequivalent because of (9.14). This yields the
following isomorphism whenever (9.14) holds:
H(˜s) ≃ H
∗,n(s|d) ⊕ Hn−1
(d) ⊕ · · · ⊕ H
0
(d). (9.18)
This isomorphism can be used, in particular, to determine H∗,n(s|d) by computing
H(˜s). The cohomology of s modulo d in lower form degrees is however not given by
H(˜s).
9.7 Appendix 9.A: Proof of theorem 9.1
In order to prove the existence of (9.9), we note first that the space Ω of local forms
admits the decomposition Ω = E0 ⊕ G ⊕ sG for some space E0 ≃ H(s, Ω) and some
space G.
Following [97, 197, 142], we define recursively differentials dr : H(dr−1) −→
H(dr−1) for r = 0, . . ., n, with d−1 ≡ s as follows: the space H(dr−1) is given by
equivalence classes [X]r−1 of elements X ∈ Ω such that there exist c1, . . ., cr satisfying sX = 0, dX + sc1 = 0, . . ., dcr−1 + scr = 0 (i.e., X can be lifted at least r
times). We define c0 ≡ X. The equivalence relation [ ]r−1 is defined by X ∼r−1 Y iff
X − Y = sZ + d(v
0
0 + . . . + v
r−1
r−1
) where sv
j
j + dvj−1j = 0, . . ., sv0j = 0. dr is defined
by dr[X]r−1 = [dcr]r−1. Let us check that this definition makes sense. Applying d to
dcr−1 + scr = 0 gives sdcr = 0, so that [dcr]r−1 ∈ H(dr−1) (one can simply choose
the required c
′
1
, . . ., c′
r
to be zero because of d(dcr) = 0). Furthermore, [dcr]r−1 does
not depend on the ambiguity in the definition of X, c1, . . ., cr. Indeed, the ambiguity
in the definition of X is sZ + d(v
0
0 + . . . + v
r−1
r−1
), the ambiguity in the definition of
c1 is dZ + m0
r−1
, where sm0
r−1 = 0, dm0r−1 + sm1r−1 = 0, . . ., dmr−2r−1 + smr−1r−1 = 0.
Similarly, the ambiguity in c2 is m1
r−1 + m0
r−2
, where sm0
r−2 = 0, dm0
r−2 + sm1
r−2 =
0, . . ., dmr−3
r−2 + smr−2r−2 = 0. Going on in the same way, one finds that the ambiguity
in cr is mr−1
r−1 + . . . + m0
0
, where sm
j
j + dmj−1j = 0. This means that the ambiguity
in dcr is d(mr−1
r−1 + . . . + m00
), which is zero in H(dr−1). (For r = 0, the ambiguity in
dc0 ≡ dX is −sdZ, which is zero in H(s).) Finally, d
2
r = 0 follows from d
2 = 0.
The cocycle condition dr[X]r−1 = 0 reads explicitly dcr = sW +d(w
0
0+. . .+w
r−1
r−1
),
where sw
j
j +dwj−1j = 0, . . ., sw0
j = 0. This means that sX = 0, dX +s(c1−w
0
r−1
) = 0,
d(c1 − w
0
