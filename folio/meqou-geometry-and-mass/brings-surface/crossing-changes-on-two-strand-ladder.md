*Consider words in $\sigma_0^{\pm1}, \sigma_1^{\pm1}$. Call two words adjacent if one becomes the other by inserting or deleting pairs $\sigma\sigma^{-1}$ and $\sigma^{-1}\sigma$, replacing one letter by its inverse, and inserting or deleting such pairs again. Let $\beta_g = \sigma_0^{2g}\sigma_1^{-1}$ and $\kappa_g = \sigma_0^{2g+1}\sigma_1^{-1}$ for $g \geq 0$.*

1. *For $h \leq g$, $\beta_g$ is joined to $\beta_h$, and $\kappa_g$ to $\kappa_h$, by a chain of $g - h$ adjacent steps.*
2. *Every chain between $\beta_g$ and $\beta_h$, or between $\kappa_g$ and $\kappa_h$, has at least $g - h$ steps.*

3. *The closure of $\kappa_g$ is the torus knot $T(2, 2g+1)$ and the closure of $\beta_g$ is the torus link $T(2, 2g)$. In particular $\kappa_0$ closes to the unknot and $\beta_0$ to the unlink of two components.*
4. *For every number of strands, two braids are joined by a chain of crossing changes, each of which replaces one letter $\sigma_i^{\pm1}$ by its inverse in some word for the braid, exactly when they permute the strands in the same way. Every braid can be changed in this way into one whose closure is the unlink with as many components as the closure of the first braid.*
5. *For three strands, a word of length $\ell$ reaches one of the six words $1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0^{-1}$ in at most $\ell + 1$ crossing changes, when the braid relation is also allowed. Each of the six closes to the unlink with one component for each cycle of its permutation.*
6. *Every nonempty polygonal (tame) link in $\mathbb{R}^3$ becomes, after finitely many crossing changes, the unlink with the same number of components.*

The route in item 1 is explicit. For $g \leq 4$ it passes only through $T(2,1), T(2,3), \dots, T(2, 2g+1)$, which stay within the genus bound of Bring's surface. That crossing changes connect all knots is also part of [generation completeness](#thm:generation-completeness).

Item 2 bounds chains in the relation defined above, where words may be changed by free cancellation only. The braid relation and Markov moves are not allowed there, so item 2 is not by itself a statement about the unknotting or unlinking number. In that relation not every three-strand word can be joined to one fixed word: each step preserves the parity of the exponent sum of $\sigma_0$, and $\sigma_0$ and the empty word have different parity. Items 4 and 5 use the braid relation as well.
