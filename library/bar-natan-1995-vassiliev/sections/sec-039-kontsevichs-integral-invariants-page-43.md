---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-039-kontsevichs-integral-invariants-page-43
section_title: "Kontsevich’s integral invariants (page 43)"
section_number: null
pages: 43-43
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
Notice that the exterior powers of the deﬁning representation of gl(N) generate its repre-
sentation ring, and thus we have eﬀective computation techniques for gl(N) in all of its
representations.
Exercise 6.37. Find the analogs of equations (29), (32) and (33) for the Lie algebra sp(N)
or read them in Bar-Natan, [5, 6]. Use straightforward (but rather tricky) combinatorics
to show that if D is a diagram with no univalent vertices but with an arbitrary number of
cycles of directed lines marked by the deﬁning representation, then
Tsp(N)(D) = Tso(−2N)(D)
(37)
where Tso(−2N) is deﬁned as in (33), only with (−2N) replacing N.
Problem 6.38. I learned about equation (37) from M. Kontsevich [25]. He claims that the
above result follows from studying the super Lie algebra Osp(m, n). I believe, but as of now
I can not reproduce his result.
Notice that the exterior powers of the deﬁning representation of sp(N) generate its rep-
resentation ring, and thus we have eﬀective computation techniques for sp(N) in all of its
representations.
Problem 6.39. The results of Kuperberg [27] can be used to derive an explicit algorithm
for computations using the rank 2 exceptional Lie algebra G2 (see also [35]). I do not know
whether the results are inside (Φ ◦¯σ)∗M∗.
6.4. Marked surfaces and the classical Lie algebras. In this section we will prove
theorem 11 and a few related results. We will do so by constructing a vector space L and a
pairing ⟨·, ·⟩: M ⊗L →F that has the following properties:
Proposition 6.40. (Proof on page 45) For an element L ∈L denote by Ψ(L) the pullback
to B∗via the map Φ of the linear functional (M 7→⟨M, L⟩) ∈M∗. Then for every list
of triples {(gi, Ri, mi)} where each gi is either an so or a gl algebra with R a single-valued
representation of the corresponding group there is a (non-unique) generator L ∈L for which
Ψ(L) = ¯χ∗Y
i
Wgi,Ri,mi.
(38)
Conversely, for every generator L ∈L there is a (canonically determined) list of triples
{(gi, Ri, mi)} for which (38) holds. (For the deﬁnition of the isomorphism ¯χ see page 29).
Proposition 6.41. (Follows from (37) and exercises 6.34 and 6.51) Let m be a non-negative
integer. If g is a symplectic or an Abelian algebra and R is a representation of g or if g is
in the family so and R is a spin representation, then Wg,R,m ∈(Φ ◦¯σ)∗M∗.
Proposition 6.42. (Proof on page 46) The pairing ⟨·, ·⟩is non-degenerate in the sense that
if ¯
M1 and ¯
M2 are linear combinations of normalized marked surfaces and ⟨¯
M1, L⟩= ⟨¯
M2, L⟩
for every L ∈L, then ¯
M1 = ¯
M2.
Clearly, these three propositions together with remark 6.12 imply theorem 11.
6.4.1. The pairing ⟨·, ·⟩. By a covering of the circle we will mean a not necessarily connected
oriented covering of the oriented circle, regarded up to an orientation preserving homeomor-
phism. Such coverings can be identiﬁed with non-empty ﬁnite sets14 of integers measuring
14In this section the word “set” means ‘an unordered collection with multiplicities’.
I.e., {2, 2, 1} =
{2, 1, 2} = {1, 22}̸ = {1, 2}. Notice that for a set {q, . . . , q} of size β we sometimes use the notation {qβ}.
43
