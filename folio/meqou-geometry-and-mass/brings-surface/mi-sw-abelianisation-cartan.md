Let $\mathcal{S}_c \cong \mathbb{P}^1(\mathbb{C})$ be the :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor} at a branch point $z_c$ ([Bring's surface smoothness](#rem:brings-smoothness)). Let $\nabla_A$ be the $\mathrm{SU}(2)$-connection of the :refterm[mass identity]{#mass-identity} restricted to $\mathcal{S}_c$, and fix a smooth trivialisation of the principal $\mathrm{SU}(2)$-bundle over $\mathcal{S}_c$, which exists because [every smooth principal $\mathrm{SU}(2)$-bundle over the sphere is smoothly trivial](#prop:su2-bundle-sphere-trivial). Then:

1. $\nabla_A$ is given by a single $\mathfrak{su}(2)$-valued $1$-form $A|_{\mathcal{S}_c}$ on $\mathcal{S}_c$, determined by the trivialisation, and every $\mathfrak{su}(2)$-valued $1$-form on $\mathcal{S}_c$ is given by exactly one connection. The bundle is smooth, and the form is smooth if and only if the connection is; for a bundle and a trivialisation of class $C^n$ the same holds with class $C^m$ in place of smooth, for every $m \leq n - 1$. With $\mathrm{SU}(2)$ acting on the left, another trivialisation, which differs from the first by a smooth map $g \colon \mathcal{S}_c \to \mathrm{SU}(2)$, changes $A$ to $g A g^{-1} + dg\, g^{-1}$.
2. Under the weight-space decomposition ([weight space decomposition](#meqou-foundations:rem:weight-space-decomposition)), the restriction splits uniquely as

   $$
     A\big|_{\mathcal{S}_c}
       = A^0 \otimes H \;+\;
         A^+ \otimes E_+ \;+\;
         A^- \otimes E_-,
   $$

   with $H, E_\pm$ the standard generators of $\mathfrak{sl}_2(\mathbb{C}) = \mathfrak{su}(2) \otimes_{\mathbb{R}} \mathbb{C}$ (the decomposition uses the complexified form) and complex-valued $1$-forms $A^0, A^\pm$. Because $A$ takes values in $\mathfrak{su}(2)$, $A^0$ is purely imaginary, a $\mathfrak{u}(1)$-valued $1$-form, and $A^- = -\overline{A^+}$. The three forms are smooth when $A$ is.

The Seiberg--Witten differential can be the Cartan component only of a complexified, $\mathfrak{sl}_2(\mathbb{C})$-valued connection, under a further hypothesis, since $A^0$ itself is purely imaginary. This is discussed in [the Cartan reduction remark](#rem:mi-sw-cartan-seiberg-witten).
