In each rule the left-hand side is the greatest word: the words on the right are shorter, or have the same length and a smaller first letter. So every leading coefficient is $1$, and the [composition--diamond lemma](#prop:gs-composition-diamond) applies. It lets us avoid the compositions: it is enough to find an algebra in which the rules hold and the normal-form words are linearly independent.

**The algebra.** The basis of normal words is known for a Hecke algebra whose quadratic relation is split, $\sigma_i^2 = (q - q')\,\sigma_i + q q'$. A general relation $\sigma_i^2 = s\,\sigma_i + t$ splits after a root is added. Let $R' = R[x]/(x^2 - s x - t)$, and put $q = x$ and $q' = x - s$. Then $q - q' = s$ and $q q' = x^2 - s x = t$. Let $H'$ be the Hecke algebra over $R'$ with these parameters. The rules (a) and (b) are relations of $H'$. For (c), the last $\sigma_i$ commutes with $\sigma_{i-2}, \dots, \sigma_j$, so

$$
  \sigma_i\sigma_{i-1}\sigma_{i-2}\cdots\sigma_j\,\sigma_i
  = \sigma_i\sigma_{i-1}\sigma_i\,\sigma_{i-2}\cdots\sigma_j
  = \sigma_{i-1}\sigma_i\sigma_{i-1}\,\sigma_{i-2}\cdots\sigma_j .
$$

**Part 1.** The words that contain no left-hand side of (a), (b), (c) are the normal words of the [normal form in the Hecke algebra](#meqou-standard-model:prop:shell-closure-normal-form), so their products are a basis of $H'$ over $R'$. The polynomial $x^2 - s x - t$ is monic of degree two, so no nonzero constant is a multiple of it and $R$ is a subring of $R'$. Products that are independent over $R'$ are independent over the subring $R$. So the criterion of the composition--diamond lemma holds with $A = H'$: the rules are a Gröbner--Shirshov basis over $R$. The other two claims of part 1 are the [diamond lemma](#prop:gs-diamond-lemma) and the [normal-form basis](#prop:gs-normal-form-basis).

**Part 2.** If $n \leq 3$ the only indices are $1$ and $2$, so the only rule (c) is the one with $i = 2$ and $j = 1$. Nothing has been left out, and part 1 applies.

Let $n \geq 4$. The word $\sigma_3\sigma_2\sigma_3\sigma_1$ can be rewritten in two ways: the Yang--Baxter rule on its first three letters gives $\sigma_2\sigma_3\sigma_2\sigma_1$, and the rule $\sigma_3\sigma_1 \to \sigma_1\sigma_3$ on its last two gives $\sigma_3\sigma_2\sigma_1\sigma_3$. So these two words are equal in the algebra. Neither contains a left-hand side of the remaining rules: no letter is repeated at once, no letter is followed by one smaller by two or more, and neither word has a subword $\sigma_{i}\sigma_{i-1}\sigma_{i}$. They are two different normal-form words with the same class, and since $R \neq 0$ the classes of the normal-form words are linearly dependent. By the composition--diamond lemma the remaining rules are not a Gröbner--Shirshov basis. $\square$
