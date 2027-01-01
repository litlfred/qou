Let $R$ be a commutative ring with an ideal $\mathfrak{a}$, and let $\mathcal{O}$ be a presheaf of commutative $R$-algebras on a space $X$. A *deformation* of $\mathcal{O}$ over an open set $V$ is a presheaf $\mathcal{A}$ of $R$-algebras on $V$, not necessarily commutative, that is flat and $\mathfrak{a}$-adically complete and reduces to $\mathcal{O}$ modulo $\mathfrak{a}$. Its *gauge group* consists of the units $u \equiv 1 \pmod{\mathfrak{a}}$. A *twisted deformation* on an open cover $(U_i)$, in the sense of the [twisted associative deformation](#def:twisted-associative-deformation), consists of:

- local deformations $\mathcal{A}_i$ on $U_i$;
- algebra isomorphisms $\psi_{ij} \colon \mathcal{A}_j \to \mathcal{A}_i$ on double overlaps, each the identity modulo $\mathfrak{a}$;
- gauge elements $g_{ijk}$ on triple overlaps, with $\psi_{ij}\psi_{jk} = \mathrm{Ad}(g_{ijk})\,\psi_{ik}$ and the tetrahedron identity on quadruple overlaps.

It is *untwisted* when every $g_{ijk} = 1$. Assume that, for every $n \ge 0$, the augmented Čech complex on the cover of the sheaf $(\mathfrak{a}^{n+1}/\mathfrak{a}^{n+2}) \otimes \mathcal{O}$ is contractible. Then:

1. Every twisted deformation is twisted gauge equivalent to an untwisted one. The local algebras of the untwisted one glue to a presheaf of algebras on $X$. That presheaf is a sheaf when the local algebras are sheaves, and inside each $U_k$ it is the $k$-th local algebra, compatibly with restriction and with the gluing maps.
2. Two untwisted deformations that are twisted gauge equivalent are gauge equivalent.
3. On a fixed cover, twisted gauge equivalence is an equivalence relation. A refinement of the cover pulls back twisted deformations and their equivalences.

$R$ is not assumed Noetherian or local. For the smooth functions on a Hausdorff $\sigma$-compact manifold, partitions of unity make every layer contractible, and this gives [global gluing via twisted quantization](#prop:global-gluing).
