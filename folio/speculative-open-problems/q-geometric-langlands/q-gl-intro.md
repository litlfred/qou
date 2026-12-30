This section uses the chapter [*Lifting and Descent*](#meqou-foundations:chap:torsion) of the monograph \cite{leitner2026}.

The aether deformation parameter $q \in \mathbb{G}_m^{\mathrm{nt}}(k) = k^\times \setminus \mu_\infty$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)) endows the differential calculus of a [quantum observable universe](#meqou-foundations:def:quantum-observable-universe) with a one-parameter deformation. Two consequences govern this chapter:

1. The $q$-deformed exterior derivative satisfies $d_q^2 \neq 0$ ([non-vanishing of $d_q^2$](#meqou-foundations:prop:categorical-dq-squared)). This non-vanishing canonically obstructs the flatness of $q$-connections.
2. The obstruction classes $\kappa_n \in H^2(\mathcal{S}, \mathbb{G}_m)$ ([quantum characteristic classes](#meqou-foundations:def:quantum-characteristic-classes)) control the lifting of Frobenius--Hopf objects through the [brane](#meqou-annexes:rem:glossary-brane) tower. Their Kummer filtration ([Kummer filtration](#meqou-foundations:rem:kummer-filtration-obstruction)) isolates the arithmetic locus where $q$-flatness holds.

These structures assemble into a $q$-deformed Geometric Langlands correspondence. The proposed equivalence is a $\mathbb{G}_m$-family of functors. The automorphic side consists of $q$-$\mathcal{D}$-modules on the moduli of $G_q$-bundles. The spectral side consists of quasi-coherent sheaves on the moduli of $q$-local systems for the Langlands dual $\check{G}_q$. The rigid fibre functor $\tau$ ([fibre-functor rigidity](#meqou-foundations:rem:fibre-functor-rigidity)) mediates the equivalence via Tannaka--Krein reconstruction. This family is well-defined on the non-torsion locus $\mathbb{G}_m^{\mathrm{nt}}$ but degenerates at roots of unity where $[n]_q = 0$. The perpetual obstruction ([Kummer filtration](#meqou-foundations:rem:kummer-filtration-obstruction)) ensures the correspondence remains intrinsically non-torsion.

**Relation to the established correspondence.** Apart from the correspondence for a [torus](#thm:q-gl-betti-torus), which is elementary, nothing in this chapter is a proved Langlands result, and its main statement differs from the established theory in three places:

- The quasi-coherent form of the spectral side is false already at $q = 1$: the correct target is ind-coherent sheaves with nilpotent singular support \cite{arinkin-gaitsgory2015}, and in that form the geometric Langlands conjecture has been proved (in the series beginning with \cite{gaitsgory-raskin2024-glc1}).
- $q \mapsto q^{-1}$ is not the duality of quantum geometric Langlands, since $U_q(\mathfrak{g}) \cong U_{q^{-1}}(\mathfrak{g})$; there the level $\kappa$ is exchanged with a shifted inverse level \cite{frenkel2007}, and in the formulation of \cite{aganagic2018} two parameters are exchanged.
- There is no moduli stack of bundles for a quantum group; in every established quantum version the group stays classical and the $\mathcal{D}$-modules are twisted.

The constructions below should be read as a dictionary proposal, not as definitions of the objects they name.
