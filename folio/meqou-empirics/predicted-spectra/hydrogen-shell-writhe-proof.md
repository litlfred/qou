**Idea.** The writhe of a positive braid word is its number of letters, so the proof is a count.

The writhe is the homomorphism $B_{n+2} \to \mathbb{Z}$ that sends every generator $\sigma_i$ to $1$; it exists because both sides of each braid relation have the same number of letters. The word $e_n$ has the three letters $\sigma_0, \sigma_1, \sigma_0$ and then one letter for each of $\sigma_2, \dots, \sigma_n$, which is $n - 1$ more. So $w(e_n) = 3 + (n - 1) = n + 2$. Solving for $n$ gives $n = w - 2$, and $n = 1$ gives $w = 3$. $\square$
