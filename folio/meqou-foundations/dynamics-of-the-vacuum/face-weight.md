Let $\mathbf{C}$ be a balanced :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} with [clock](#def:categorical-time) $T^{n}$. A **:defterm[face weight]{#face-weight}** is an automorphism $w$ of the identity functor of $\mathbf{C}$: one invertible map $w_X \colon X \to X$ for every object $X$, with $g \circ w_X = w_Y \circ g$ for every $g \colon X \to Y$. It is **:defterm[on the clock]{#on-the-clock}** if there is an integer $f$ with
$$
  w_X \;=\; T_X^{-f} \qquad \text{for every object } X .
$$

**What it says.** Read $w_X$ as the factor with which a face of a lattice carries $X$. On the clock, a face that carries $X$ costs $f$ turns of $X$, backwards. The clock belongs to the whole category, so there is one $f$ for all strands, whether they see each other or not. By [the time of a pair](#prop:categorical-time-calculus), $w_{X \otimes Y} = M_{X,Y}^{-f} \circ (w_X \otimes w_Y)$.

**What is not fixed.** The number $f$ and the direction are data, and the clock does not choose them. The weight gives the cost of $X$ and not the number of its states. For a strand with more than one letter, a sum over the objects on a face also needs their dimensions and characters. A category has no faces. Where they are is the lattice, and that is a separate assumption.
