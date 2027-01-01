*Let $R$ be a commutative ring and let $U_3(R)$ be the unipotent group of [the shaped-tetrahedra and non-abelian Stokes theorem](#thm:shaped-tetrahedra-qsc-and-nonabelian-stokes), with product $(x, y, w)(x', y', w') = (x + x',\, y + y',\, w + w' + x y')$ and central subgroup $E_{13}(w) = (0, 0, w)$. Orient each edge (from smaller to larger vertex on a simplex, and with the canonical edge orientation on the $\{5, 4\}$ Bring map). For edge $1$-cochains $a, b$ valued in $R$, assign $e(a, b) = (a, b, 0) \in U_3(R)$ along an edge's orientation and $e(a, b)^{-1} = (-a, -b, a b)$ against it. Call an edge $1$-cochain **flat** (closed) if its signed sum around every face vanishes. Then:*

1. ***One triangle.*** *For any $a_{01}, a_{12}, b_{01}, b_{12} \in R$ (so a flat triangle $012$ has $a_{02} = a_{01} + a_{12}$ and $b_{02} = b_{01} + b_{12}$), the triangular boundary holonomy is central and equals the cup product:*
   $$
     e(a_{01}, b_{01})\,e(a_{12}, b_{12})\,e(a_{01} + a_{12}, b_{01} + b_{12})^{-1} \;=\; E_{13}(a_{01} b_{12}).
   $$
2. ***One tetrahedron.*** *For any $a_{01}, a_{12}, b_{12}, b_{23} \in R$, the four-face tetrahedral boundary identity $f_{012}\,f_{023} = f_{123}^{(0)}\,f_{013}$ reduces for flat cochains ($a_{02} = a_{01} + a_{12}$, $b_{13} = b_{12} + b_{23}$) to the cup-product $2$-cocycle law:*
   $$
     E_{13}(a_{01} b_{12})\,E_{13}\bigl((a_{01} + a_{12}) b_{23}\bigr)
     \;=\;
     E_{13}(a_{12} b_{23})\,E_{13}\bigl(a_{01}(b_{12} + b_{23})\bigr).
   $$
3. ***Bring's surface.*** *Let $a, b \colon \mathrm{Fin}\,60 \to R$ be flat across all $24$ pentagonal faces of the regular map $\{5, 4\}$ on :refterm[Bring's surface]{#meqou-foundations:brings-surface}. Then the holonomy $F_f$ around each pentagon $f \in \mathrm{Fin}\,24$ lies in the centre, $F_f = E_{13}(w_f)$, and their central weights sum to the symplectic period pairing across the four handle loop pairs $(A_j, B_j)$ ($j \in \mathrm{Fin}\,4$) \cite{yekutieli2015}:*
   $$
     \sum_{f=1}^{24} w_f
     \;=\;
     \sum_{j=1}^{4} \Bigl( \oint_{A_j} a \oint_{B_j} b - \oint_{B_j} a \oint_{A_j} b \Bigr),
   $$
   *where $\oint_\gamma$ denotes the signed sum of an edge $1$-cochain along the oriented edge loop $\gamma$.*

> **Scope.** When $R = \mathbb{R}$ and $b$ comes from the Hodge dual of the complex conjugate of a closed differential $a$, the symplectic period pairing equals the Dirichlet area signed by the orientation of Bring's surface. This proposition locates that pairing in the central entry of the flat $U_3(R)$ cellular holonomy; whether any model coupling is read from it is a separate hypothesis not assumed here, and no empirical value enters.
