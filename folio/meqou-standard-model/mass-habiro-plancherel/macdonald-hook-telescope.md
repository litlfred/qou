*Let $K$ be a commutative ring, $n \ge 0$, and $Q, X \in K$ with $1 - Q^h$ a unit for $1 \le h \le n$. Let $s_{\mu, X}(Q) = Q^{n(\mu)} \prod_{x \in \mu} (1 - X Q^{c(x)})/(1 - Q^{h(x)})$ be the hook-content product. The box in row $i$ and column $j$ contributes $Q^{i-1}(1 - X Q^{j-i}) = Q^{i-1} - X Q^{j-1}$ to its numerator, so $Q$ need not be a unit. Let $f^\mu$ be the number of standard tableaux of shape $\mu$. The normalisation $Z_n = \sum_{\mu \vdash n} f^\mu s_{\mu, X}(Q)$ telescopes identically to a geometric ratio:*

$$
  \boxed{\;
    Z_n \;=\; \left(\frac{1 - X}{1 - Q}\right)^n.
  \;}
$$

*Now let $Q = q^2$ with $q$ and every $1 - q^m$, $m \neq 0$, units, and let $X\,(1 - Q + q z) = q z$. Then there is a Jones-Markov trace with parameter $z$, it is the sum $\sum_\lambda y_\lambda \chi_\lambda$ over the characters of the seminormal representations, and every coefficient has a single-product closed form:*

$$
  \boxed{\;
    y_\lambda \;=\; Q^{n(\lambda)}
      \cdot \frac{(1 - Q)^n}{(1 - X)^n}
      \cdot \prod_{x \in \lambda}
        \frac{1 - X \cdot Q^{c(x)}}{1 - Q^{h(x)}}.
  \;}
$$

The sum in the denominator of the [closed form for $y_\lambda$](#prop:y-lambda-closed-form-wenzl-bridge) is gone. The cost of one coefficient falls from a sum over all partitions of $n$ to a single $O(n)$ product over the boxes of $\lambda$.
