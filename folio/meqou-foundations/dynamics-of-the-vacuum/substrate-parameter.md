Let $k = \mathrm{End}_{\mathbf{C}}(\emptystrand)$ be the commutative [vacuum ring](#cor:vacuum-ring) of a preadditive [rigid](#def:rigid-monoidal-category) :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} $\mathbf{C}$, and let $\delta = \operatorname{tr}(\mathrm{id}_V) \in k$ be the [categorical dimension](#def:categorical-trace) (closed-loop value) of a distinguished object $V$ (compare the [universal Temperley--Lieb category](#ex:universal-temperley-lieb-vacuum-ring)). Nothing below uses observability or a transcription functor; in a quantum observable universe equipped with a [fundamental strand](#def:fundamental-object) of degree two, $V$ is that fundamental strand.

1. **Aether ring.** The **:defterm[aether ring]{#aether-ring}** of $(k, \delta)$ is the quadratic extension of the vacuum ring
   $$
     k_q \;:=\; k[x] / (x^2 - \delta x + 1).
   $$
2. **Aether deformation parameter and chirality.** The **:defterm[aether deformation parameter]{#aether-parameter}** is the chosen root $q := [x] \in k_q$ of $x^2 - \delta x + 1 = 0$. Since $q(\delta - q) = 1$ in $k_q$, $q$ is a unit of $k_q$ with inverse $q^{-1} = \delta - q$, satisfying
   $$
     q + q^{-1} = \delta, \qquad 1 + q^2 = q(q + q^{-1}) = q\delta.
   $$
   The $k$-algebra bar-involution $x \mapsto \delta - x$ exchanges the two roots $q \leftrightarrow q^{-1}$ while fixing $k$ pointwise; distinguishing $q$ from $q^{-1}$ is the categorical choice of chirality.
3. **Aether algebras.** An **:defterm[aether algebra]{#aether-algebra}** over $(k, \delta)$ is a commutative $k_q$-algebra $R$, carrying the image of $q$ as a distinguished unit $q \in R^{\times}$ with $q + q^{-1} = \delta \cdot 1_R$ (cf. \cite{lusztig1993, turaev1994}). Over the universal loop ring $k_{\mathrm{univ}} = \mathbb{Z}[\delta]$, the universal aether ring $\mathbb{Z}[\delta, x]/(x^2 - \delta x + 1) \cong \mathbb{Z}[q, q^{-1}]$ is the Laurent polynomial ring: equipping an arbitrary commutative ring $R$ with a unit $q \in R^{\times}$ is canonically equivalent to giving a ring homomorphism $\mathbb{Z}[\delta, x]/(x^2 - \delta x + 1) \to R$, $\delta \mapsto q + q^{-1}$, $x \mapsto q$.
