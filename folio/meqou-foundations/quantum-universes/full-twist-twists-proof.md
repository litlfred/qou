The argument has a braid part and a time operator part.

*Braid part.* Expanding each move $R$ with the hexagon axiom writes it as two adjacent crossings. After the associators that meet their inverses cancel, both the three-move composite and the composite "monodromy of $A$ with $B$, then monodromy of $A \otimes B$ with $C$" begin with the same crossing of $A$ and $B$. What remains on each side is one of the two ways of passing three strands through each other, and the two are equal by the Yang–Baxter equation. So $\Delta^2$ equals the monodromy $c_{C, A \otimes B}\, c_{A \otimes B, C}$ applied after $(c_{B,A} c_{A,B}) \otimes \mathrm{id}_C$.

*Time operator part.* The balancing axiom says the time operator of a tensor product is the product of time operators followed by a monodromy. Applied to $(A \otimes B) \otimes C$ and then to $A \otimes B$, it writes $T_{(A\otimes B)\otimes C}$ as $(T_A \otimes T_B) \otimes T_C$ followed by exactly the two monodromies of the braid part. Precomposing with the inverse time operators cancels the first factor, which gives the first formula.

*Action on morphisms.* Naturality of $T$ at $f$ is $f \circ T_{(A\otimes B)\otimes C} = T_D \circ f$; substituting into $f \circ \Delta^2$ gives the second formula.
