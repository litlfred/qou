A row $i$ of length $L$ contributes $\sum_{j=0}^{L-1}(j - i) = \tfrac12 L(L-1) - iL$. All shapes compared have the same number of cells. So the part of $\kappa$ that is linear in the $L$ and independent of $i$ cancels in each difference, and
$$
  \kappa(\lambda) - \kappa(\mu) = \tfrac12\sum_i(\lambda_i^2 - \mu_i^2) - \sum_i i\,(\lambda_i - \mu_i).
$$

*(a)* Put $D = N - Z$, so $3N = 3k + \tfrac32 D$ and $3Z = 3k - \tfrac32 D$. The squares give $\tfrac12\cdot 2\cdot\tfrac94D^2 = \tfrac94D^2$. The second sum is $1\cdot(-\tfrac32D)$, so it adds $\tfrac32D$.

*(b)* Here $n = m + \tfrac14 D$ and $z = m - \tfrac14 D$. For rows $(n, n, z, z)$ the squares give $\tfrac12\cdot4\cdot\tfrac1{16}D^2 = \tfrac18D^2$. The second sum is $(0 + 1)\tfrac14D - (2 + 3)\tfrac14D = -D$, so it adds $D$. For rows three times as long, the first term is multiplied by $9$ and the second by $3$. $\square$
