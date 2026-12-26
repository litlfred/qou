The whole proposition comes from how signs behave under $q \mapsto q^{-1}$. The generator changes sign, $q^{-1} - (q^{-1})^{-1} = q^{-1} - q = -(q - q^{-1})$, so it is bar-odd, and signs multiply. The only delicate points are the two fixed points of the bar, $q = \pm 1$, where the generator is $0$ and cannot be divided out; there the hypothesis $2 \neq 0$ does the work.

*Grading.* For $q \neq 0$, evaluating a product at $q^{-1}$ evaluates each factor there, and each factor contributes a sign $+1$ (bar-even) or $-1$ (bar-odd). The signs multiply: $(+1)(+1) = +1$, $(+1)(-1) = -1$ and $(-1)(-1) = +1$. For a quotient of two bar-odd functions, $f(q^{-1})/g(q^{-1}) = (-f(q))/(-g(q)) = f(q)/g(q)$. This also holds where $g(q) = 0$: then $g(q^{-1}) = -g(q) = 0$ as well, and both sides are $0$ by the reading of the quotient.

*Fixed points.* $q - q^{-1} = 0$ is the same equation as $q^{-1} = q$. If $f$ is bar-odd and $q^{-1} = q$, then $f(q) = f(q^{-1}) = -f(q)$, so $2 f(q) = 0$, and $f(q) = 0$ because $2 \neq 0$ in the field $K$.

*Bar-odd functions.* Suppose first that $f(q) = (q - q^{-1})\,g(q)$ for $q \neq 0$ with $g$ bar-even. For $q \neq 0$ also $q^{-1} \neq 0$, so the factorisation can be used at $q^{-1}$:
$$
  f(q^{-1}) = (q^{-1} - q)\,g(q^{-1}) = -(q - q^{-1})\,g(q) = -f(q),
$$
and $f$ is bar-odd. Conversely, let $f$ be bar-odd, and define $g(q) = f(q)/(q - q^{-1})$, read as $0$ where the denominator vanishes. By the quotient rule of part 2, applied to $f$ and the bar-odd generator, $g$ is bar-even. At a point $q \neq 0$ with $q - q^{-1} \neq 0$, multiplying back gives $(q - q^{-1})\,g(q) = f(q)$. At a point with $q - q^{-1} = 0$ the right-hand side $(q - q^{-1})\,g(q)$ is $0$, and by part 3 so is $f(q)$. So the factorisation holds at every $q \neq 0$. Only this last step uses $2 \neq 0$.

*Example.* At $q^{-1}$ the function $q^n - q^{-n}$ takes the value $q^{-n} - q^n = -(q^n - q^{-n})$, so it is bar-odd, and part 1 applies. For $n = 1$ it is $q - q^{-1}$ itself. $\square$
