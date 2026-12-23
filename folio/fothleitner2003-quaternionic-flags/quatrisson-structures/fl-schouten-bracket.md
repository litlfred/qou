One can define a standard Poisson structure on a manifold by giving a bi-vector field whose Schouten bracket with itself is zero. However, in order to reflect the geometry of our situation we will make use of 4-vector fields, for which we recall the following \cite{vaisman1994}:

**Proposition 3.2.** *Denoting $\bigwedge^i\chi(M)$ the space of $i$-vector fields on $M$, there exists a unique bracket, called the* Schouten bracket:

$$
[\cdot,\cdot]\colon\textstyle\bigwedge^p\chi(M)\times\bigwedge^q\chi(M)\to\bigwedge^{p+q-1}\chi(M)
$$

*which extends the usual Lie bracket of vector fields and is an $\mathbb{R}$-linear operation satisfying the following identities:*

1. *(Anti-Symmetry)* $[P,Q]=(-1)^{pq}[Q,P]$;
2. *(Leibniz)* $[P,Q\wedge R]=[P,Q]\wedge R+(-1)^{pq+q}Q\wedge[P,R]$;
3. *(Jacobi)* $(-1)^{p(r-1)}[P,[Q,R]]+(-1)^{q(p-1)}[Q,[R,P]]+(-1)^{r(q-1)}[R,[P,Q]]=0$.

The paper recalls this result from \cite{vaisman1994} and gives no proof.

For left-invariant multivector fields on a Lie group, that is, on the exterior algebra of a finite-dimensional Lie algebra, existence, uniqueness and the three identities are proved in Lean (`FothLeitner2003.SchoutenLie.prop_3_2`). Uniqueness uses only the bracket on vectors, anti-symmetry and the Leibniz rule. The Jacobi identity follows: by the Leibniz rule both of its sides are determined by their values on vectors, and there it is the Jacobi identity of the Lie algebra.
