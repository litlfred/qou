---
doc_id: arxiv-1208.1586v4
doc_title: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS"
section_id: sec-011-37-birational-3d-k
section_title: "Birational 3D K"
section_number: 3.7
pages: 18-19
source_pdf: arxiv-1208.1586v4.pdf
source_sha256: 489a020274ec1316
toc_source: outline
doc_brief: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS — Soibelman’s theory of quantized function algebra Aq(SLn) provides a representation theoretical scheme to construct a"
---
X1(z) =


1 z 0 0
1 0 0
1 −z
1

 , X 2(z) =


1 0 0 0
1 2 z 0
1 0
1

 ,
Y1(z) =


1 z 0 0 0
1 0 0 0
1 0 0
1 −z
1


, Y 2(z) =


1 0 0 0 0
1 z −z2/2 0
1 −z 0
1 0
1


,
where blanks signify 0 and z is a parameter. The matrix Xi(z) is a generator of the unipotent
subgroup of Sp 4. Similarly Yi(z) is the one for SO 5. They are associated with two realizations
of the Lie group corresponding to Sp 4 ≃ SO5. The matrices X2(z) and Y1(z) correspond to
the long simple root, so the role of indices 1 and 2 are interchanged in t he two pictures. They
satisfy Xi(z)−1 = Xi(−z) and Yi(z)−1 = Yi(−z). By a direct calculation one can establish
Theorem 3.8. Given indeterminates (a, b, c, d), each of the two matrix equations
X2(a)X1(b)X2(c)X1(d) = X1(˜a)X2(˜b)X1(˜c)X2( ˜d), (3.38)
Y1(a)Y2(b)Y1(c)Y2(d) = Y2(˜a)Y1(˜b)Y2(˜c)Y1( ˜d) (3.39)
for (˜a, ˜b, ˜c, ˜d) has the unique solution
˜a = bcd
A , ˜b = A2
B , ˜c = B
A , ˜d = ab2c
B ,
A = ab + ad + cd, B = ab2 + 2abd + ad2 + cd2.
(3.40)
TETRAHEDRON AND 3D REFLECTION EQUATIONS 19
Deﬁne a map
K : (d, c, b, a) ↦→(˜a, ˜b, ˜c, ˜d) (3.41)
in terms of (3.40), where the reason for not ( a, b, c, d) but ( d, c, b, a) is to ﬁt K = Ψ P14P23 in
(3.21). It is easy to see K−1 = K, hence K is birational. We call K the birational 3D K.
The intertwining relation (3.19) is a quantization of (3.38). (For Sp 4, π3232 therein should read
π2121.) It satisﬁes the formally identical equation with (3.36):
R456R489K3579R269R258K1678K1234 = K1234K1678R258R269K3579R489R456. (3.42)
This is an equality of the birational maps on 9 variables which can be dire ctly checked. Alter-
natively it can also be derived following the argument similar to (2.44)–( 2.45).
The birational 3D K tends to the combinatorial 3D K via the ultradiscretization. In fact
by the tropical variable change αβ → α + β and α + β → min(α, β), the formulas (3.40)–(3.41)
exactly reproduce the piecewise-linear map K : (c, m, d, n) ↦→(c′, m′, d′, n′) in (3.31). Thus we
have realized the triad of 3D K’s in Table 1 all satisfying the 3D reﬂection equations (3.36),
(3.37) and (3.42).
