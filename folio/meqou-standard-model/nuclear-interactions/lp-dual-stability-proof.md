Both parts are facts about finite-dimensional linear programs, and neither uses any property of the Hecke algebra beyond the fact that $G$ is a real $6 \times 6$ matrix and $t$ a real vector. Part 1 says that the optimum satisfies the constraints that define the program, and part 2 says that the optimal value is recorded by the shadow price of the one equality constraint. The two parts are proved in that order.

**Part 1: stability is feasibility.** The program imposes $Gx \geq 0$ as a constraint, and an optimum is in particular a feasible point. So $Gx^* \geq 0$ in every channel, which is [LP-stability](#def:lp-stable) [read on the six channels](#prop:stability-matrix-form). The second clause concerns directions the program cannot see: if $v \in \ker G$ then, by linearity, $G(x^* + c\,v) = Gx^* + c\,Gv = Gx^*$ for every real $c$. Moving $x^*$ along the kernel of the Gram form therefore leaves every channel pairing unchanged, so LP-stability is a property of the class of $x^*$ modulo $\ker G$. At $z = q^3/(q^2+1)$ that kernel is the trace radical, which is why stability can be read on the quotient.

**Part 2: strong duality.** Write the program in standard form by adding a slack variable $s_i \geq 0$ for each channel, so that the constraints become

$$
  Gx - s = 0, \qquad \textstyle\sum_i x_i = n_{\mathrm{target}}, \qquad x \geq 0,\; s \geq 0,
$$

with objective $t^\top x$ and no cost on $s$. The dual program has one multiplier $y_i$ for each channel row and one multiplier $y_0$ for the count row. Its objective is the right-hand side paired with the multipliers. The channel rows have right-hand side $0$ and the count row has right-hand side $n_{\mathrm{target}}$, so the dual objective is $n_{\mathrm{target}}\,y_0$.

The [strong duality theorem of linear programming](#meqou-foundations:thm:lp-duality-ordered-ring) states that when the primal program has an optimum, the dual program has one too and the two optimal values coincide. This is the exact tool here because it needs nothing beyond finite dimension and attainment of the primal optimum, both of which hold by hypothesis; it follows from [Farkas' lemma](#meqou-foundations:prop:ordered-ring-farkas). Applied here it gives a dual optimum $y^*$ with

$$
  \mathrm{tr}_M(x^*) = t^\top x^* = n_{\mathrm{target}}\,y_0^* ,
$$

where the first equality is linearity of the trace, $\mathrm{tr}_M\bigl(\sum_i x_i b_i\bigr) = \sum_i x_i\,\mathrm{tr}_M(b_i)$.

**What the two parts say together.** At the optimum the categorical action $\mathrm{tr}_M(x^*)$ is the price of one unit of net demand times the demand, and the channels carry no further contribution because their constraints have zero right-hand side. Neither part depends on the particular values of $G$ or $t$, so the conclusion holds for every Gram matrix and trace vector, at every value of $q$ and $z$ at which the program has an optimum.
