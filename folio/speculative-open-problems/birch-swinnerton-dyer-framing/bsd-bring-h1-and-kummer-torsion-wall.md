Two algebraic theorems pin down what the QOU tower proves at $s = 1$ and why arithmetic rank sits behind a distinct Galois-cohomological wall:

1. **Division-free commutative-ring rank-zero carrier.** Over an arbitrary commutative ring $R$ without field division, clearing the denominator $|\mathcal{E}_q(\mathbf{1})_{\mathrm{tors}}|_q^2 \cdot [r_q]_q!$ formulates the leading-coefficient identity as a polynomial relation in $R$:
$$
  |\mathcal{E}_q(\mathbf{1})_{\mathrm{tors}}|_q^2 \cdot L^{(r_q)}(\mathcal{E}_q, 1)
  \;=\;
  [r_q]_q! \cdot \Omega_q \cdot \mathrm{Reg}_q(\mathcal{E}_q) \cdot |\mathrm{Sha}_q(\mathcal{E}_q)| \cdot \prod_{\mathfrak{m}} c_{\mathfrak{m}}(q).
$$
On any Descartes QOU whose curve object $E_q$ carries categorical observability ($r_q = 0$, $[0]_q! = 1$, trivial invariant torsion, and empty-determinant regulator $\mathrm{Reg}_q = 1$), this cleared identity collapses over $R$ to the non-vanishing leading-value relation $L(\mathcal{E}_q, 1) = \Omega_q \cdot |\mathrm{Sha}_q(\mathcal{E}_q)| \cdot \prod_{\mathfrak{m}} c_{\mathfrak{m}}(q)$.
2. **Kummer torsion blindness to free Mordell--Weil generators.** Because the $n$-th Kummer obstruction class $\kappa_n \in H^2(\Sigma_4, \mu_n) \cong \mathbb{Z}/n\mathbb{Z}$ has finite additive order dividing $n$ ($n \cdot \kappa_n = 0$), every additive group homomorphism $\phi \colon \mathbb{Z}/n\mathbb{Z} \to M$ into a torsion-free abelian group $M \cong \mathbb{Z}^r$ satisfies $n \cdot \phi(\kappa_n) = \phi(n \cdot \kappa_n) = 0$ and hence $\phi \equiv 0$. Finite-level Kummer reductions ($-6 \bmod n$) are therefore algebraically incapable of detecting free Mordell--Weil rank $r = \mathrm{rank}\,E(\mathbb{Q})$.

Passing from representation-fibre invariants $\tau(E_q)^G = 0$ to arithmetic rational points $E(\mathbb{Q})$ requires replacing monoidal representation cohomology $H^1_\otimes(\mathbf{C}, E_q)$ by étale Galois cohomology $H^1(\mathrm{Gal}(\bar{\mathbb{Q}}/\mathbb{Q}), E[p^\infty])$ and bounding the arithmetic Selmer torsors \cite{tate1974}—an arithmetic input outside the categorical QOU axioms.
