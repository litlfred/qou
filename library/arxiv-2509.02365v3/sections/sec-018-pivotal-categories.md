---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-018-pivotal-categories
section_title: "Pivotal categories"
section_number: null
pages: 24-25
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
We interpret the cups and caps of T as evaluation and coevaluation morphisms of our category
C, which in turn are speciﬁed by a pivotal structure.14 This is a standard deﬁnition in quantum
topology: see [Eti+15; GM26] for details.
Let C be a (strict) monoidal category. We will always assume that C is linear over C with
EndC(1) = C and 1 = C. Suppose that C has duals, so that each object V of C has a dual object
V ∗and there are maps
ev↑
V : V ∗⊗V →C
coev↑
V : C →V ⊗V ∗
Our names for these match our (slightly nonstandard) graphical conventions:
coev↑
V =
V
ev↑
V =
V
We want to interpret downward-oriented caps and cups consistently. To do this we need an
additional structure:
Deﬁnition 3.5. A pivotal structure on C is a natural family of isomorphisms πV : V →V ∗∗
compatible with the monoidal structure.
We can now deﬁne ev↓
V : V ⊗V ∗→1 by
ev↓
V := ev↑
V ∗(πV ⊗idV ∗)
and similarly
coev↓
V := (idV ∗⊗π−1
V ) coev↑
V ∗
Together the maps are
(3.1)
coev↑
V =
V
ev↑
V =
V
coev↓
V =
V
ev↓
V =
V
Example 3.6. Let Vect be the category of ﬁnite-dimensional vector spaces over C. The dual object
of V is the usual V ∗:= HomC(V, C), and the maps are
ev↑
V : f ⊗v 7→f(v)
coev↑
V : 1 7→
X
i
vi ⊗vi
