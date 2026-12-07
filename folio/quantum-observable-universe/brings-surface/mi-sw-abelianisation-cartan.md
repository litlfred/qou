Let $\mathcal{S}_c \cong \mathbb{P}^1(\mathbb{C})$ be the :refterm[exceptional divisor]{#exceptional-divisor} at a branch point $z_c$ ([Bring's surface smoothness](#rem:brings-smoothness)). Let $\nabla_A$ be the $\mathrm{SU}(2)$-connection of the :refterm[mass identity]{#mass-identity} restricted to $\mathcal{S}_c$. Then:

1. The principal $\mathrm{SU}(2)$-bundle trivialises over $\mathcal{S}_c$ (because $\pi_1(\mathrm{SU}(2)) = 0$ classifies every $\mathrm{SU}(2)$-bundle over $S^2$). Thus $\nabla_A$ reduces to an $\mathfrak{su}(2)$-valued $1$-form $A|_{\mathcal{S}_c}$.
2. Under the weight-space decomposition ([weight space decomposition](#rem:weight-space-decomposition)), the restriction splits as

   $$
     A\big|_{\mathcal{S}_c}
       = A^0 \otimes H \;+\;
         A^+ \otimes E_+ \;+\;
         A^- \otimes E_-,
   $$

   with $H, E_\pm$ the standard generators of $\mathfrak{sl}_2(\mathbb{C}) = \mathfrak{su}(2) \otimes_{\mathbb{R}} \mathbb{C}$ (the decomposition uses the complexified form) and $A^0$ a $\mathrm{U}(1)$-valued $1$-form.
3. Suppose that, in the trivialising gauge of item 1, the off-diagonal components vanish, $A^\pm = 0$, and the Cartan component is given by the Higgs-field eigenvalue $X$ on one chosen sheet of the colour cubic over $\mathcal{S}_c$ (a relation between $\nabla_A$ and the Higgs field, such as a Hitchin-type equation, which this lemma does not derive). Then the Cartan component provides the Seiberg--Witten differential:

   $$
     A^0 = X\, dz = \lambda_{\mathrm{SW}}.
   $$

   Here $X$ is the color coordinate cut out as the Higgs-field eigenvalue on the chosen sheet of the spectral curve ([color bundles](#rem:color-bundles)); the cubic has three sheets over $\mathcal{S}_c$, and the choice is part of the hypothesis. The identity holds only in the trivialising gauge of item 1; the Cartan component of a connection form is not gauge-invariant.
