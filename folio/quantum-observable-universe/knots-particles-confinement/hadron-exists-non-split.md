The composite $\mathfrak{H}_p$ of the [existence of hadrons](#prop:hadron-exists) is non-split, and so a :refterm[crossing-stable]{#crossing-stable-hadron} [hadron](#def:hadron). The classical argument below runs through the linking number; it is not formalised in Lean.

*The linking number is $-1$.* The closure of $\sigma_1^{-2} \in B_2$ has two components, one for each strand, because $\sigma_1^{-2}$ induces the identity permutation of the strands. Both crossings of the word are between the two strands, so between the two components, and both are negative. The linking number of two components is half the signed count of the crossings between them, here $(-1 - 1)/2 = -1$.

*A split link has linking number $0$.* If a $2$-sphere in the complement separates the two components, one component lies in the ball it bounds and the other outside. The component inside bounds an oriented surface inside the ball, which the other component does not meet, and the linking number is the signed count of the points where the other component crosses such a surface. So it is $0$.

Together these say that $\mathfrak{H}_p$ is non-split. The Lean statement of the proposition records only the two components of the closure, the crossing energies and the primeness of the constituents.
