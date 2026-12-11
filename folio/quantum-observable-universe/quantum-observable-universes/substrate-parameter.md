Let $R$ be a commutative ring and let $\mathbf{C}$ be an [$R$-linear category](#def:rigid-monoidal-category). A *vertical splitting* of an object $Y$ is an idempotent $\pi_V \in \mathrm{End}(Y)$, $\pi_V \circ \pi_V = \pi_V$, with horizontal complement $\pi_H = \mathrm{id}_Y - \pi_V$. Given a morphism $d \colon X \to Y$ and a vertical splitting of $Y$, each unit $q$ of $R$ gives the first-order operator

$$
  d_q = q^{-1}d + (1 - q^{-1})\,\pi_V \circ d \colon X \to Y .
$$

The **:defterm[aether deformation parameter]{#aether-parameter}** is the unit $q \in R^{\times}$ indexing this family. The operator $d_q$ is the unique morphism that scales the horizontal component of $d$ by $q^{-1}$ and fixes the vertical one,

$$
  \pi_H \circ d_q = q^{-1}\,\pi_H \circ d, \qquad \pi_V \circ d_q = \pi_V \circ d ;
$$

it satisfies the fraction-free relation $q\,d_q = \pi_H \circ d + q\,\pi_V \circ d$, it equals $d$ at $q = 1$, and when $r\,(\pi_H \circ d) = 0$ forces $r = 0$ in $R$ it determines $q$. When $R$ is identified with $\mathrm{End}(\mathbf{1})$, the aether deformation parameter is a unit of $\mathrm{End}(\mathbf{1})$. The definition uses only the ring, the splitting and $d$: no Reeb generator, torus, transcription functor or ordering of $R$.
