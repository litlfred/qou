Let $K = \mathbb{Q}(q)$ and let $K[[z]]$ be the ring of formal power series. The **Jackson integral** is the $K$-linear map $J \colon K[[z]] \to K[[z]]$ with

```tex
\[
  J(z^m) \;=\; \frac{z^{m+1}}{[m+1]_q}, \qquad [m]_q = \frac{1 - q^m}{1 - q} = 1 + q + \dots + q^{m-1},
\]
```

which is $\int_0^z t^m\, d_q t$ written without analysis. Put $J_1 f = J\bigl(f/(1-z)\bigr)$, and $J_0 f = J(f/z)$ for $f$ with zero constant term. For a word $w = a_1 a_2 \cdots a_k$ in the letters $\{0, 1\}$ with $a_k = 1$, put $J_w = J_{a_1} \circ \cdots \circ J_{a_k}(1)$; its **weight** is $k$ and its **depth** is the number of letters $1$. The empty word gives $J_\varnothing = 1$.

The **:defterm[Jackson depth filtration]{#jackson-depth-filtration}** is

```tex
\[
  G^{(n)} \;=\; \mathrm{span}_K \{ J_w : \text{depth}(w) \le n \} \;\subseteq\; K[[z]], \qquad G^{(0)} \subseteq G^{(1)} \subseteq \cdots .
\]
```

The depth-one words $0^{n-1}1$ give the $q$-polylogarithms $J_{0^{n-1}1} = \mathrm{Li}^q_n(z) = \sum_{m \ge 1} z^m/[m]_q^n$. The **bar involution** on $K[[z]]$ applies $q \mapsto q^{-1}$ to every coefficient; it is a ring automorphism of order two.
