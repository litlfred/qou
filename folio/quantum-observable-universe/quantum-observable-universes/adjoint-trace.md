The :refterm[Frobenius pairing]{#frobenius-pairing} and the fibre-adjoint involution together equip every hom-space $\mathrm{Hom}_{\mathbf{C}}(X, Y)$ with a canonical sesquilinear form. The adjoint trace on endomorphisms of $V$ is defined by

$$
  \mathrm{tr}_{\mathrm{Ad}}(f)
  = 
  \int_A \!\circ \mu \circ (f \otimes \mathrm{id}_{V^{\vee}})
    \circ \mathrm{coev}_V
   \in 
  \mathrm{Hom}(\mathbf{1}, \mathbf{1}) \cong R,
$$

where $\mathrm{coev}_V \colon \mathbf{1} \to V \otimes V^{\vee}$ is the coevaluation map and $\mu$ is the Frobenius multiplication.

This trace is cyclic, $\mathrm{tr}_{\mathrm{Ad}}(f \circ g) = \mathrm{tr}_{\mathrm{Ad}}(g \circ f)$, inherited directly from the Frobenius relation. It is also non-degenerate, as the induced pairing $\langle f, g \rangle_{\mathrm{Ad}} = \mathrm{tr}_{\mathrm{Ad}}(f^{\dagger} \circ g)$ inherits non-degeneracy from the Frobenius integral and positivity from the dagger structure. In the archimedean limit $G = \mathrm{SU}(2)$, the adjoint trace recovers the Killing form on $\mathfrak{su}(2)$: $\mathrm{tr}_{\mathrm{Ad}}(f) = \mathrm{tr}(\mathrm{ad}(f)) = -2\mathrm{tr}_{\mathbb{C}^2}(f)$.
