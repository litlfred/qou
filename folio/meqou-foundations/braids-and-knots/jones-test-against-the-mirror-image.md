Let $L$ be the closure of a braid word on $n$ strands with $b_+$ letters $\sigma_i$ and $b_-$ letters $\sigma_i^{-1}$. Its mirror image is the closure of the word with every letter replaced by its inverse.

*Write the [Jones polynomial](#prop:jones-polynomial-of-a-knot-near-one) $V_L$ in powers of $s$, with $t = s^2$. Only powers $s^{\,j}$ with*
$$
  b_+ - 3b_- - (n - 1) \;\le\; j \;\le\; 3b_+ - b_- + (n - 1)
$$
*occur in it. So if*
$$
  b_+ - 3b_- > n - 1 ,
$$
*then $L$ is different from its mirror image, and $L$ is not the unknot.*

This is Theorem 5 of \cite{jones1985}. In particular it holds for a word without inverses that has at least $n$ letters. If $b_- - 3b_+ > n - 1$, the same holds, by exchanging $L$ and its mirror image.

*Examples.* The trefoil as the closure of $\sigma_1^3$ has $b_+ = 3$, $b_- = 0$ and $n = 2$, so it is not its mirror image. The lowest power in $V = t + t^3 - t^4$ is $t = s^2$, and the bound $3 - 1 = 2$ is reached. The figure-eight knot is the closure of $\sigma_1\sigma_2^{-1}\sigma_1\sigma_2^{-1}$, with $b_+ = b_- = 2$ and $n = 3$. Here the condition fails, as it must, because this knot is its own mirror image.

The condition is sufficient and not necessary. The word $\sigma_1^3\sigma_2^{-1}$ on three strands also gives the trefoil, and there $3 - 3 = 0$ is not larger than $2$.
