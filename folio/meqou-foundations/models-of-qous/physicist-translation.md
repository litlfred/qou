In the archimedean realization where $\mathbf{C} = \mathbf{Vect}_{\mathbb{R}}$, $A = C^{\infty}(M)$ for a Riemannian manifold $M$, and $\nabla$ is an Ehresmann connection on a principal $G$-bundle $P \to M$, the three constituents of the :refterm[categorical action]{#categorical-action} acquire their classical meanings:

1. The *categorical trace* $\mathrm{tr} = \mathrm{ev}_A \circ (\mathrm{id}_{A^\vee} \otimes {-}) \circ \mathrm{coev}_A$ becomes integration against the volume form: $\mathrm{tr}(\cdot) \to \int_M (\cdot)\mathrm{dvol}$.
2. The *Lagrangian endomorphism* $\Phi_q = \mathcal{L}_q$ becomes the Lagrangian density $\mathscr{L}(x)$, a section of the density bundle.
3. The *:refterm[categorical Dirac operator]{#categorical-dirac-operator}* $\mathcal{D}_\nabla$ reduces to the gauge-covariant Dirac operator $D\!\!\!\!/ = \gamma^\mu D_\mu$.

The decomposition then reads

$$
  \mathfrak{S}_q
   \longrightarrow 
  \frac{1}{16\pi G}\!\int_M R\mathrm{dvol}
  + 
  \int_M \bar\psi D\!\!\!\!/\psi\mathrm{dvol},
$$

the Einstein–Hilbert + Dirac action, with $q \to 1$; this is a reading of the two terms, not a proved limit. $\mathfrak{S}_q$ has no term quadratic in the curvature. A Yang–Mills term $-\frac{1}{4g^2}\int_M \mathrm{Tr}(F \wedge \star F)$ appears in the spectral action of the finite spectral triple ([completeness theorem](#thm:generic-qou-completeness), item 5), where its coefficient carries a moment of the cutoff function that the book does not fix; so $g$ is not fixed by $\mathfrak{S}_q$. The constant $G$ comes from the normalization of the Frobenius form $\int_A$ through the gravity summand (named choice :refterm[N28]{#named-choice-n28}).
