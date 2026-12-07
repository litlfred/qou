---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-051-74-harnack-curves-and-characterization-of-spectr
section_title: "Harnack curves and characterization of spectral curves"
section_number: 7.4
pages: 63-64
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
curves
The Laurent polynomial P = det ∆ has the following properties:
1. P has real coeﬃcients.
2. P is symmetric: P (z1,z 2) = P (z−1
1 ,z −1
2 ).
3. P (1, 1) = 0.
4. {P = 0} is a Harnack curve.
What we call Harnack curves were studied by Harnack and called simp le
Harnack curves by Mikhalkin in [26]. The deﬁnition given by Mikhalkin in
[26] involves a topological condition on the real locus; in [27] a more c oncise
characterization was given: a curve is Harnack if it intersects each torus
{|z| = c1, |w| = c2} in at most two points (which are necessarily complex
conjugates if not real). In particular the map ( z,w ) ↦→(log |z|, log |w|) which
maps the curve into R2 is generically 2 to 1. The image of P = 0 under
63
/Minus6 /Minus4 /Minus2 0 2 4 6
/Minus6
/Minus4
/Minus2
0
2
4
6
Figure 24: The amoeba (shaded) of the curve of Figure 23 above. T he
boundary of the amoeba is the real locus of P = 0; a model of P = 0 can
be obtained by gluing two copies of the shaded region together along their
common boundary.
this map is the amoeba ofP . See Figure 24 for the amoeba of the example
above.
Remarkably, the four properties above characterize the characteristic poly-
nomials of networks on a torus:
Theorem 7.3. [15, 12] For any polynomial P satisfying the above properties
there is a network G whose characteristic polynomial is P . The set of minimal
networks with polynomial P , modulo electrical transformations, is a real torus
of dimension g/2, where g is the geometric genus (the number of real ovals
of the amoeba of P ).
