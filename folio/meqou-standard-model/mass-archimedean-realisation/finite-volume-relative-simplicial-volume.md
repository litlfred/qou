The [theorem on cycles of ideal tetrahedra](#meqou-geometry-and-mass:thm:cusped-ideal-simplicial-norm) takes a system of disjoint horoballs as given. Here the horoballs are constructed, from finite volume alone, and the norm is that of singular chains. So the result applies to every hyperbolic link complement, without a triangulation.

Let $\Gamma$ be a group with a homomorphism to $\mathrm{SL}_2(\mathbb{C})$, acting freely on $\mathbb{H}^3$ through it. Let $\mathbb{H}^3 \to M$ be a covering onto a Hausdorff space whose fibres are the orbits of $\Gamma$. Suppose that $M$ is not compact, and that its volume is finite: some measurable set of finite volume in $\mathbb{H}^3$ meets every orbit. Let $\operatorname{Vol}(M)$ be the hyperbolic volume of $M$, with the orientation of $\mathbb{H}^3$. Then the following hold.

1. *Cusps.* There is a nonempty family of open horoballs in $\mathbb{H}^3$, pairwise disjoint and permuted by $\Gamma$, such that the image $M_0 \subset M$ of the complement of their union is compact.
2. *Volume.* For each such family,
$$
\operatorname{Vol}(M) \;=\; v_3 \, \lVert M, M \setminus M_0 \rVert , \qquad v_3 = \operatorname{Cl}_2(\pi/3) .
$$

Here $v_3$ is the volume of the regular ideal tetrahedron. The *relative simplicial volume* $\lVert M, M \setminus M_0 \rVert$ is the infimum of $\sum_\sigma \lvert a_\sigma \rvert$ over all real singular chains $\sum_\sigma a_\sigma \sigma$ of $M$ that represent the fundamental class in $H_3(M, M \setminus M_0; \mathbb{R})$, the class that restricts to the orientation at each point of $M_0$ \cite{gromov1982, thurston1978}.

Every complete orientable hyperbolic 3-manifold has the form $\Gamma \backslash \mathbb{H}^3$ above, because its fundamental group, a discrete subgroup of $\mathrm{PSL}_2(\mathbb{C})$ without torsion, lifts to $\mathrm{SL}_2(\mathbb{C})$ \cite{culler1986}.
