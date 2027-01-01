This example follows the morphism from a Descartes universe $(\mathbf{C}, A, \tau)$ in $\mathbf{C}_{-6}$ to Bring's QOU $(\mathbf{C}_{\mathcal{B}}, A_{\mathcal{B}}, \tau_{\mathcal{B}})$. By [the Descartes theorem](#thm:descartes) it is unique up to gauge equivalence. Here $R$ is a nonzero Noetherian ring in which $q$ is a square and every $q^n - 1$ is a unit, so that Bring's QOU is an object of $\mathbf{C}_{-6}$ ([Bring's surface as a QOU](#rem:brings-is-qou-passage)).

**Step 1: Fix the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter}.** 
Objects of $\mathbf{C}_{-6}$ are taken at a fixed value of the aether deformation parameter $q$: each carries a specialisation $\iota \colon \mathbb{Z}[q, q^{-1}] \to k$, and morphisms commute with these specialisations. The :refterm[Descartes condition]{#archimedean-condition} $\chi_{\mathrm{eu}}(M_0) = -6$ constrains the base curve, not $q$; $q$ ranges over its admissible values, and the local value $q_0$ is one of them. For source and target in $\mathbf{C}_{-6}$ the specialisations $\iota, \iota_B$ therefore agree, which gives an isomorphism of base rings. Define $\phi_0 \colon k \to k$ as the identity. The terminality below is a statement for each value of $q$.

**Step 2: The map of base curves.**
The base curve of the source is a genus-$4$ curve with a faithful $S_5$-action, so it has exactly one $S_5$-equivariant isomorphism $f$ to $\Sigma_4$, and every non-constant equivariant map to $\Sigma_4$ is $f$.

**Step 3: The algebra map.**
Both Hopf algebras are $\mathcal{O}_q(\mathrm{SU}(2))$ at the same $q$. The map
$$
  \phi(\alpha_A) = \alpha_{\mathcal{B}}, \quad
  \phi(\beta_A) = \beta_{\mathcal{B}}, \quad
  \phi(\gamma_A) = \gamma_{\mathcal{B}}, \quad
  \phi(\delta_A) = \delta_{\mathcal{B}}
$$
is an isomorphism of Hopf algebras. It preserves the fundamental object, its volume form and the Haar functional, and $(f, \phi)$ is a morphism to Bring's QOU.

**Step 4: The other morphisms.**
For a unit $a \in R^{\times}$ the map
$$
  \phi_a(\alpha_A) = \alpha_{\mathcal{B}}, \quad
  \phi_a(\beta_A) = a^2\beta_{\mathcal{B}}, \quad
  \phi_a(\gamma_A) = a^{-2}\gamma_{\mathcal{B}}, \quad
  \phi_a(\delta_A) = \delta_{\mathcal{B}}
$$
has all the properties of $\phi$, so $(f, \phi_a)$ is also a morphism, and it differs from $(f, \phi)$ when $a^2 \neq 1$. Preserving the Haar functional does not exclude it, because the Haar functional vanishes on every monomial that is not of weight zero. These are all the morphisms. Each $\phi_a$ is $\phi$ followed by conjugation by the diagonal point $\mathrm{diag}(a, a^{-1})$ of the quantum group, so the morphisms $(f, \phi_a)$ form one gauge class.
