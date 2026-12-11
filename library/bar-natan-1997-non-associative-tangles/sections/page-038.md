---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-038
section_title: "Page 38"
section_number: null
pages: 38-38
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
38
DROR BAR-NATAN
Out[33]=
1+23 [1212]
24
−[121323]−1199 [12123434]
5760
+241 [12132434]
960
+1199 [12314234]
5760
Let us now observe that this paper does not prove the inconsistency of mathematics.
Recomputing the invariant of the trefoil, this time using the presentation in page 4,
we get the same answer as before:
In[34]:= ModDegree[5,AP2CD[{1,3,2,4}, PhiInverse[4]**Act[{1,2},3,4][Phi[4]]**
RInverse[4]**Act[3,4][RInverse[4]]**Act[2,1,{3,4}][Phi[4]]**
Act[1,4,3][PhiInverse[4]]**Act[1,4][R[4]]**Act[4,1,3][Phi[4]]]**
ZInfinityInverse[4]**ZInfinityInverse[4]]
Out[34]=
1+23 [1212]
24
−[121323]−1199 [12123434]
5760
+241 [12132434]
960
+1199 [12314234]
5760
Finally, typing ModDegree[8,{FormalLog[R[7]],FormalLog[Phi[7]]}], waiting
a long time and making some eﬀort to typeset the result in a reasonable form, we
ﬁnd that log R = t12
2 up to degree 7, and that up to the same degree,
log Φ =
Ã[ab]
48 −8[aaab] + [abab]
11520
+96[aaaaab] + 4[aaabab] + 65[aabbab] + 68[abaaab] + 4[ababab]
5806080
!
−(interchange a ↔b) ,
where [a1 . . . am] is a short for the iterated bracket [a1, [a2, . . . , [am−1, am] . . . ]], and
a = t12 =
;
b = t23 =
.
References
1. D. Altschuler and A. Coste, Quasi-quantum groups, knots, three-manifolds, and topological ﬁeld
theory, Commun. Math. Phys. 150 (1992) 83–107.
2. D. Bar-Natan, On the Vassiliev knot invariants, Topology 34 (1995) 423–472.
3.
, Vassiliev homotopy string link invariants, Jour. of Knot Theory and its ramiﬁcations
4 (1995) 13–32.
4.
, Computer data ﬁles, available via anonymous ﬁle transfer from ftp.math.harvard.edu,
user name ftp, subdirectory dror. Read the ﬁle README ﬁrst. For easier access, point your WWW
browser at http://www.math.harvard.edu/HTML/Individuals/Dror\_Bar-Natan.html.
5. N. Bergeron, What is new about Hochschild homology, Harvard Univ. preprint, November 1993.
6. J. S. Birman and X-S. Lin, Knot polynomials and Vassiliev’s invariants, Invent. Math. 111
(1993) 225–270.
7. P. Cartier, Construction combinatoire des invariants de Vassiliev-Kontsevich des nœuds,
C. R. Acad. Sci. Paris 316 S´erie I (1993) 1205–1210.
8. V. G. Drinfel’d, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990) 1419–1457.
9.
, On quasitriangular Quasi-Hopf algebras and a group closely connected with Gal(¯Q/Q),
Leningrad Math. J. 2 (1991) 829–860.
