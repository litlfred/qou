The argument has a braid part and a twist part.

*Braid part.* Expanding each move $R$ with the hexagon axiom writes it as two adjacent crossings. After the associators that meet their inverses cancel, both the three-move composite and the composite "monodromy of $A$ with $B$, then monodromy of $A \otimes B$ with $C$" begin with the same crossing of $A$ and $B$. What remains on each side is one of the two ways of passing three strands through each other, and the two are equal by the Yang–Baxter equation. So $\Delta^2$ equals the monodromy $c_{C, A \otimes B}\, c_{A \otimes B, C}$ applied after $(c_{B,A} c_{A,B}) \otimes \mathrm{id}_C$.

*Twist part.* The balancing axiom says the twist of a tensor product is the product of twists followed by a monodromy. Applied to $(A \otimes B) \otimes C$ and then to $A \otimes B$, it writes $\theta_{(A\otimes B)\otimes C}$ as $(\theta_A \otimes \theta_B) \otimes \theta_C$ followed by exactly the two monodromies of the braid part. Precomposing with the inverse twists cancels the first factor, which gives the first formula.

*Action on morphisms.* Naturality of $\theta$ at $f$ is $f \circ \theta_{(A\otimes B)\otimes C} = \theta_D \circ f$; substituting into $f \circ \Delta^2$ gives the second formula.
