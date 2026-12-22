The whole argument is that $q + q^{-1} = \delta$, so $q + 2 + q^{-1} = \delta + 2$ and $q - 2 + q^{-1} = \delta - 2$. Multiplying through by $q$ removes the inverse: $(1 + q)^2 = 1 + 2q + q^2 = 1 + 2q + (\delta q - 1) = (\delta + 2) q$, and in the same way $(q - 1)^2 = (\delta - 2) q$. This is item 1.

For item 2, multiply item 1 by $b^2$: $\big(b(1 + q)\big)^2 = b^2(\delta + 2)\,q = q$, and the same with $q - 1$. The element $q$ is a unit of $k_q$, with inverse $\delta - q$, so any square root of $q$ is a unit too.

For item 3, every element of $k_q$ is $a + bq$ with $a, b \in k$, uniquely. Expanding, $(a + bq)^2 = a^2 + 2ab\,q + b^2 q^2$, and replacing $q^2$ by $\delta q - 1$ gives $(a^2 - b^2) + (2ab + \delta b^2)\,q$. Setting this equal to $q$ and comparing coordinates gives $a^2 = b^2$ and $2ab + \delta b^2 = 1$. In a domain, $a^2 = b^2$ means $a = b$ or $a = -b$. Substituting gives $b^2(\delta + 2) = 1$ or $b^2(\delta - 2) = 1$. These are exactly the two constructions of item 2, read backwards.

Item 4 is the expansion $-(A \mp A^{-1})^2 = -A^2 \pm 2 - A^{-2}$. The element $-A^2$ is a root of $x^2 - \delta x + 1$ because the two numbers $-A^2$ and $-A^{-2}$ have product $1$ and sum $\delta$.

For item 5, at $A = 2$ item 4 gives $\delta + 2 = -9/4$ and $\delta - 2 = -25/4$. Both are negative, and $b^2$ times a negative rational is never $1$, so item 3 rules out a square root of $q$. This is why the Kauffman model over an ordered field never supplies one: both $\delta + 2$ and $\delta - 2$ are minus a square.
