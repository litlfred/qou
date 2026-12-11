---
doc_id: arxiv-0706.0137v1
doc_title: "Resurgent functions and splitting problems"
section_id: sec-005-12-linear-and-nonlinear-diﬀerence-equations
section_title: "Linear and nonlinear diﬀerence equations"
section_number: 1.2
pages: 6-6
source_pdf: 0706.0137v1.pdf
source_sha256: 8cc1fa123896c2c9
toc_source: inferred
doc_brief: "Resurgent functions and splitting problems — The present text is an introduction to ´Ecalle’s theory of resurgent functions and alien calculus, in connection with problems of exponentially small"
---
Linear and nonlinear diﬀerence equations
We shall be interested in formal series ˜ϕ solutions of certain equations involving the ﬁrst-order
diﬀerence operator ˜ϕ(z) 7→˜ϕ(z + 1) −˜ϕ(z) (or second-order diﬀerences). This operator is well
deﬁned in C[[z−1]], e.g. by way of the Taylor formula
˜ϕ(z + 1) −˜ϕ(z) = ∂˜ϕ(z) + 1
2!∂2 ˜ϕ(z) + 1
3!∂3 ˜ϕ(z) + · · · ,
(4)
where ∂=
d
dz and the series is formally convergent because of increasing valuations (we say that
the series P 1
r!∂r ˜ϕ is formally convergent because the right-hand side of (4) is a well-deﬁned
formal series, each coeﬃcient of which is given by a ﬁnite sum of terms; this is the notion of
sequential convergence associated with the so-called Krull topology).
It is elementary to compute the counterpart of the diﬀerential and diﬀerence operators by B:
B : ∂˜ϕ(z) 7→−ζ ˆϕ(ζ),
˜ϕ(z + 1) 7→e−ζ ˆϕ(ζ).
When ˜ϕ(z) is obtained by solving an equation, a natural strategy is thus to study ˆϕ(ζ) as solution
of a transformed equation. If a Laplace transform Lθ can be applied to ˆϕ, one then recovers
an analytic solution of the original equation, because Lθ ◦B commutes with the diﬀerential and
diﬀerence operators.
