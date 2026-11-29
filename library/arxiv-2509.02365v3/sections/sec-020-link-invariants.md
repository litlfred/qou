---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-020-link-invariants
section_title: "Link invariants"
section_number: null
pages: 27-29
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
For some models like the Chern-Simons invariant we can simply evaluate on a link diagram to
get link invariants. However, the value of Zψ
N on any link is 0 because of vanishing quantum
dimensions. (See Section 5.5 for a concrete explanation.) To extract nontrivial invariants we use a
standard trick.
Deﬁnition 3.16. Let L be a link with a distinguished component K. A cut presentation of (L, K)
is a tangle T with one incoming and outgoing component so that the closure of T is L and the
open component corresponds to K.
Deﬁnition 3.17 ([Bla+20, Section 4.1]). An object V of a pivotal category C deﬁned over C is
absolutely simple if the map C →EndC(V ), z 7→z idV is bijective. In particular, a simple object is
absolutely simple by Schur’s Lemma. For an endomorphism f of an absolutely simple object V we
write ⟨f⟩for the scalar with
f = ⟨f⟩idV .
A pre-model F of T valued in C is simple if the values of F on log-meridians of points are absolutely
simple objects.
3. Invariants from models of T
27
[Joh] T. Johnson-Freyd, Can distinct open knots
correspond to the same closed knot? MathOver-
ﬂow
Let (L, K) be a link with a distinguished component, ρ a decorated representation of ML, and
µ a log-decoration of ρ. Let ρ′ be any representation of ML gauge-equivalent to ρ. Choose a cut
presentation T of (L, K) and an admissibly colored diagram (D, ρ′, u, µ) of T. (It may be that ρ
is not admissible for any diagram D.) If F is simple, it makes sense to write
(3.5)
F(L, K; ρ, µ) := ⟨F(D, ρ′, u, µ)⟩
Theorem 3.18. Let F be a simple model of T in C. Then the scalar F(L, K; ρ, µ) deﬁned above is
independent of the choice of:
(a) cut presentation T and diagram D of T, and
(b) representative ρ′ of the gauge class of ρ and shadow coloring u.
⌟
Proof. (a) Let (D, ρ, u, µ) and (D′, ρ, u, µ) be colored diagrams of any two (potentially diﬀerent)
cut presentations of (L, K; ρ, u). Here saying they have the same shadow coloring means they
have the same shadow color of their topmost regions. By Lemma 3.19 below D and D′ are isotopic
as tangles, so by Corollary 3.14 F(D, ρ, u, µ) = F(D′, ρ, u, µ).
(b) Suppose D = (D, ρ, u, µ) is a diagram of a cut presentation of (L, K; ρ, µ) and D′ =
(D′, ρ′, u′, µ) is a gauge transformation of D. By deﬁnition F(L, K; ρ, µ) = ⟨F(D)⟩and we need
to show that
⟨F(D)⟩= ⟨F(D′)⟩.
Assume D′ is a type (A) gauge transformation of D as in Figure 8a; an identical argument works
for type (B) transformations. For some colors χ, ψ we have
⟨F(D)⟩idF(ψ) ⊗idF(χ) = F


D
χ
ψ


Isotopy invariance gives
F


D
χ
ψ

= F







D′
χ
ψ







= ⟨F(D′)⟩F







χ
ψ







= ⟨F(D′)⟩F


ψ
χ


= ⟨F(D′)⟩idF(ψ) ⊗idF(χ) .
Because F(ψ) and F(χ) are regular objects this implies
⟨F(D)⟩= ⟨F(D′)⟩.
3. Invariants from models of T
28
[GP17] N. Geer and B. Patureau-Mirand, “The
trace on projective representations of quantum
groups”. arXiv doi
16 Quandle cohomology was ﬁrst studied by
Carter, Jelsovsky, Kamada, Langford, and Saito
[Car+03]. Our cocycles are a variant of the
