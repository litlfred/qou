---
doc_id: arxiv-0801.0129v3
doc_title: "Quantum geometry of 3-dimensional lattices"
section_id: sec-005-poisson-structure-of-circular-lattices
section_title: "Poisson structure of circular lattices"
section_number: null
pages: 9-11
source_pdf: arxiv-0801.0129v3.pdf
source_sha256: 9bfbc3fdc8c09cdc
toc_source: outline
doc_brief: "Quantum geometry of 3-dimensional lattices — We study geometric consistency relations between angles on 3-dime nsional (3D) circu- lar quadrilateral lattices — lattices whose faces are planar"
---
The 3D circular lattice [24,33,34] is a special 3D quadrilateral lattice where all f aces are circular
quadrilaterals (i.e., quadrilaterals which can be inscrib ed into a circle). The existence of these
lattices is established by the following beautiful geometr y theorem due to Miquel [42] (see Fig. 7)
Figure 7: Miquel conﬁguration of circles in 3D space, an elementary h exahedron and its circumsphere.
Miquel theorem. Consider four points x0, x1, x2, x3 in general position in RN , N ≥ 3. On
each of the three circles c(x0, xi, xj), 1 ≤ i < j ≤ 3 choose an additional new point xij. Then
there exist a unique point x123 which simultaneously belongs to the three circles c(x1, x12, x13),
c(x2, x12, x23) and c(x3, x13, x23).
It is easy to see that the above six circles lie on the same sphe re. It follows then that every
elementary “cube” on a circular lattice (whose vertices are at the circle intersection points) is
9
inscribable into a sphere, see Fig. 7. The general formulae o f the previous subsection can be
readily specialized for the circular lattices. A circular q uadrilateral has only two independent
angles. In the notation of Fig. 3 one has
γ = π − β, δ = π − α . (17)
Due to the Miquel theorem we can simply impose these restrict ions on all faces of the lattice
without running to any contradictions. The two by two matrix in (4) takes the form
X =
(
k a ∗
−a k
)
, det X = 1 , (18)
where we have introduced new variables
k = (csc α) sin β , a = (csc α) sin(α + β) , a ∗ = (csc α) sin(α − β), (19)
instead of the two angles {α, β}. Note that the new variables are constrained by the relation
aa∗ = 1 − k2 . (20)
Conversely, one has
cos α = a − a∗
2k , cos β = a + a∗
2 . (21)
Let the variables {kj , aj, a∗
j }, {k′
j , a′
j, a∗′
j }, j = 1, 2, 3, correspond to the front and back faces of
the cube. The map (3) then read explicitly
R123 :



(k2a∗
1)′ = k3a∗
1 − εk1a∗
2a3, (k2a1)′ = k3a1 − εk1a2a∗
3,
(a∗
2)′ = a∗
1a∗
3 + εk1k3a∗
2, (a2)′ = a1a3 + εk1k3a2,
(k2a∗
3)′ = k1a∗
3 − εk3a1a∗
2, (k2a3)′ = k1a3 − εk3a∗
1a2,
(22)
where ε = +1 and
k′
2 =
√
1 − a′
2a∗′
2 . (23)
At this point we note that exactly the same map together with t he corresponding equations
(9) and (13) were previously obtained in [21]. Moreover, it w as discovered that this map is a
canonical transformation preserving the Poisson algebra
{ai, a∗
j } = 2 δij k2
i , {ki, aj} = δij ki ai , {ki, a∗
j } = − δij ki a∗
i , i, j = 1, 2, 3 , (24)
where k2
i = 1 − aia∗
i . Note that variables k, a, a∗ on diﬀerent quadrilaterals are in involution.
The same Poisson algebra in terms of angle variables reads
{αi, βj} = δij , {αi, αj} = {βi, βj} = 0 . (25)
This “ultra-local” symplectic structure trivially extend s to any circular quad-surface of initial
data, discussed above. To resolve an apparent ambiguity in n aming of the angles, this surface
must be equipped with oriented rapidity lines, similar to th ose in Fig. 4 3. In addition, the angles
3We refer the reader to our previous paper [6] where the relati onship between the rapidity graphs and quadri-
lateral lattices is thoroughly discussed.
10
for each quadrilateral should be arranged as in Fig. 3. Then o ne can assume that the indices
i, j in (25) refer to all quadrilaterals on this surface.
Thus, the evolution deﬁned by the map (22) is a symplectic tra nsformation. The correspond-
ing equations of motion for the whole lattice (the analog of t he Hamilton-Jacobi equations) can
be written in a “covariant” form. For every cube deﬁne
A32 = a1, A 23 = a∗
1, A 31 = a′
2, A 13 = a
′∗
2 , A 21 = a3, A 12 = a∗
3 (26)
where Ajk stands for Ajk (m), where m is such that x(m) coincides with the coordinates of the
top front corner of the cube (vertex x0 in Fig.1). Let Tk be the shift operator Tk Aij(m) =
Aij(m + ek). Then
~TkAij = Aij − AikAkj
KikKkj
, K ij = Kji =
√
1 − AijAji , (27)
where ( i, j, k) is an arbitrary permutation of (1 , 2, 3) and
~T1 = T1 , ~T2 = T −1
2 , ~T3 = T3 . (28)
Note that Eq.(27) also imply
(~TkKij)Kkj = (~TiKkj )Kij . (29)
Remarks. The equations (27) have been previously obtained in [34], s ee Eq.(7.20) therein.
The quantites Aij in (27) should be identiﬁed with the rotation coeﬃcients denoted as ˜βij in [34].
The same equations (27) are discussed in §2.2 of [37], where one can also ﬁnd a detailed bibli-
ography on the circular lattices (we are indebted to A.I.Bob enko for these important remarks).
