Item 1 comes from $q + q^{-1} = \delta$. Multiplying $q + 2 + q^{-1} = \delta + 2$ through by $q$ removes the inverse: $(1 + q)^2 = 1 + 2q + q^2 = 1 + 2q + (\delta q - 1) = (\delta + 2) q$, and in the same way $(q - 1)^2 = (\delta - 2) q$.

Item 2 uses the trace and norm of the rank-two extension. Every element of $k_q$ is $u = a + bq$ with $a, b \in k$, uniquely. The deck involution $q \mapsto \delta - q$ gives the trace $\operatorname{tr} u = 2a + \delta b$ and the norm $N(u) = a^2 + \delta ab + b^2$, and every $u$ satisfies $u^2 = (\operatorname{tr} u)\,u - N(u)$.

Suppose $u^2 = q$. Put $t = \operatorname{tr} u$ and $\varepsilon = N(u)$. The norm is multiplicative and $N(q) = q(\delta - q) = 1$, so $\varepsilon^2 = N(u^2) = 1$. From $u^2 = tu - \varepsilon$ it follows that $tu = q + \varepsilon$. Comparing the coefficients of $q$ gives $tb = 1$, so $t$ is a unit. Taking traces of $u^2 = tu - \varepsilon$ gives $\delta = \operatorname{tr} q = t^2 - 2\varepsilon$.

Conversely, given such $\varepsilon$ and $t$, put $u = t^{-1}(q + \varepsilon)$. Then $u^2 = t^{-2}(q^2 + 2\varepsilon q + \varepsilon^2) = t^{-2}(\delta q - 1 + 2\varepsilon q + 1) = t^{-2}(\delta + 2\varepsilon)\,q = q$. The element $q$ is a unit, with inverse $\delta - q$, so any square root of $q$ is a unit too.

For item 3, in a domain $\varepsilon^2 = 1$ means $(\varepsilon - 1)(\varepsilon + 1) = 0$, so $\varepsilon = \pm 1$. Then $b = t^{-1}$ gives $b^2(\delta \pm 2) = 1$, and $u = b(q \pm 1)$. Conversely $t = b(\delta \pm 2)$ is a unit with $t^2 = \delta \pm 2$.

Item 4 is the expansion $-(A \mp A^{-1})^2 = -A^2 \pm 2 - A^{-2}$. The element $-A^2$ is a root of $x^2 - \delta x + 1$ because $-A^2$ and $-A^{-2}$ have product $1$ and sum $\delta$.

For item 5, over $\mathbb{Q}$ the relation $\varepsilon^2 = 1$ gives $\varepsilon = \pm 1$, so $t^2 = \delta + 2\varepsilon \le -17/4 + 2 < 0$, which is impossible. This is why the Kauffman model over an ordered field never supplies a square root of the root $q = -A^2$ of item 4: both $\delta + 2$ and $\delta - 2$ are minus a square.
