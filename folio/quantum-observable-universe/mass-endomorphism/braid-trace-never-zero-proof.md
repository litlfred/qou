The idea is to look at $q = 1$. There a crossing forgets which strand passes over, so a braid acts only through the permutation of its strands, and the trace becomes a count that cannot be zero.

**The crossing at $q = 1$.** Let $V = R^{2}$ have basis $e_0, e_1$. The R-matrix $\check R$ multiplies $e_i \otimes e_i$ by $q$, exchanges $e_0 \otimes e_1$ and $e_1 \otimes e_0$, and adds the multiple $q - q^{-1}$ of the identity on one of these two vectors. At $q = 1$ the first factor is $1$ and the last term is $0$. So $\check R$ exchanges the two tensor factors. This exchange is its own inverse, and therefore a positive and a negative crossing act in the same way.

**A braid at $q = 1$.** Let $\beta$ be a braid on $n$ strands. It is a word in the crossings, so at $q = 1$ it acts on $V^{\otimes n}$ by a permutation $\sigma$ of the $n$ factors. A basis vector of $V^{\otimes n}$ is a colouring $f \colon \{1, \dots, n\} \to \{0, 1\}$ of the strands. The permutation sends basis vectors to basis vectors, so the trace of the operator is the number

$$
  N(\beta) = \#\{\, f : f = f \circ \sigma \,\}
$$

of colourings that $\sigma$ leaves unchanged. The colouring that gives every strand the colour $0$ is one of them. Hence $N(\beta) \geq 1$.

**The trace.** The normalised Markov trace weights the colour $0$ by $1$ and the colour $1$ by $q^{2}$, and divides by $(1 + q^{2})^{n}$. At $q = 1$ both weights are $1$ and the divisor is $2^{n}$. All operations in the trace are sums and products, so $\varphi$ passes through them, and

$$
  2^{n} \, \varphi(\mathrm{tr}_M(\beta)) = N(\beta) .
$$

If $\mathrm{tr}_M(\beta)$ were zero, the positive integer $N(\beta)$ would be zero in $S$. This is impossible in characteristic zero.

**The mass.** The mass of the class of $\beta$ is $\mathrm{tr}_M(\beta)$ multiplied by powers of $q$ and of $1 + q^{2}$. These are units of $R$, and multiplication by a unit does not turn a nonzero element into zero. So $\mathfrak{m}([\beta]) \neq 0$. $\square$
