**Proof.** The braiding pair is an odd pair like any other, so its square is governed by [the square of the odd Dirac operator](#thm:odd-dirac-square-laplacian); what is special is that its Laplacians are monodromies, and that monodromies are controlled by the twist.

**The square.** By item 1 of the theorem, $D_\beta \circ D_\beta$ is block diagonal with blocks $x_- \circ x_+ = \beta_{Y,X} \circ \beta_{X,Y}$ on $X \otimes Y$ and $x_+ \circ x_- = \beta_{X,Y} \circ \beta_{Y,X}$ on $Y \otimes X$. Each block is a double braiding, the monodromy of one factor around the other. That is item 1.

**The twist defect.** The balancing axiom expresses $\theta_{X \otimes Y}$ as the monodromy $\beta_{Y,X} \circ \beta_{X,Y}$ applied after $\theta_X \otimes \theta_Y$. Since $\theta_X$ and $\theta_Y$ are isomorphisms, so is $\theta_X \otimes \theta_Y$, with inverse $\theta_X^{-1} \otimes \theta_Y^{-1}$ by functoriality of the tensor product. Composing the axiom on the right with this inverse isolates the monodromy:
$$
  \beta_{Y,X} \circ \beta_{X,Y} = \theta_{X \otimes Y} \circ (\theta_X^{-1} \otimes \theta_Y^{-1}).
$$
The same computation with the factors exchanged gives the second block. Substituting both into item 1 gives item 2. The right-hand side compares the twist of the product with the product of the twists, so it is the identity exactly where the twist is monoidal on the pair.

**Transparency.** If both monodromies are identities, item 1 reads $D_\beta \circ D_\beta = i_0 \circ p_0 + i_1 \circ p_1$. Conversely, suppose this equation holds. Composing both sides with $i_0$ on the right and $p_0$ on the left and using the biproduct relations, the left side becomes the block $\beta_{Y,X} \circ \beta_{X,Y}$ and the right side becomes $\mathrm{id}_{X \otimes Y}$; composing instead with $i_1$ and $p_1$ gives the other block. That is item 3. $\square$
