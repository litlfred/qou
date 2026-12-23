Let $A$ be the :refterm[Frobenius--Hopf aether]{#frobenius-hopf-aether} algebra and let $D(A)$ denote its :refterm[derived category]{#derived-category} of bimodules. A **:defterm[rigid dualizing complex]{#rigid-dualizing-complex}** for $A$ is a complex $\omega_A^\bullet$ of $A$-bimodules satisfying:

1. **Finite injective dimension:** The complex $\omega_A^\bullet$ has finite injective dimension as a left $A$-module and as a right $A$-module.
2. **Rigidifying isomorphism:** There exists an isomorphism $\omega_A^\bullet \simeq R\mathrm{Hom}_{A^e}(A, \omega_A^\bullet \otimes \omega_A^\bullet)$ in $D(A^e)$, where $A^e = A \otimes A^{\mathrm{op}}$ is the enveloping algebra \cite{yekutieli-zhang1999-auslander-dualizing}. A rigid dualizing complex, when it exists, is unique up to unique isomorphism. The complex $R\mathrm{Hom}_{A^e}(A, A^e)$ is a different object, the inverse dualizing complex; it is not the rigid dualizing complex.
3. **Dualizing property:** Right and left multiplication give isomorphisms $A \to R\mathrm{Hom}_A(\omega_A^\bullet, \omega_A^\bullet)$ and $A \to R\mathrm{Hom}_{A^{\mathrm{op}}}(\omega_A^\bullet, \omega_A^\bullet)$ in $D(A^e)$.

The rigidity condition ensures that the dualizing complex is intrinsic to $A$, independent of base ring or presentation. This is the categorical substitute for the canonical sheaf in the non-commutative setting.
