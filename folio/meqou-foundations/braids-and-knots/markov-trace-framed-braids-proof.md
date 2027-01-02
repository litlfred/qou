*The algebra over the smaller one.* Let $n \ge 1$. The $d\,(n+1)$ elements
$$
  g_p\,g_{p+1} \cdots g_n\,t_{n+1}^{\,k} \quad (1 \le p \le n) \qquad \text{and} \qquad t_{n+1}^{\,k} , \qquad 0 \le k < d ,
$$
are a basis of $Y_{n+1}$ as a right $Y_n$-module. To see this, one writes down how the generators multiply these elements, and checks that the same formulas define an action of $Y_{n+1}$ on a free $Y_n$-module. So $Y_n \to Y_{n+1}$ is injective. The element $t_{n+1}$ commutes with $Y_n$. Because of $g_n\,t_{n+1} = t_n\,g_n$,
$$
  Y_{n+1} = \sum_{k=0}^{d-1} Y_n\,t_{n+1}^{\,k} + Y_n\,g_n\,Y_n . \tag{1}
$$
For $n = 0$ the elements $t_1^{\,k}$ are a basis of $Y_1$ over $Y_0 = R$, so (1) holds without the last term.

*Existence.* We may replace $R$ by $K$: the $R$-algebra $Y$ maps to the same algebra over $K$, and the conditions are kept. So let $z, x_k \in R$, put $x_0 = 1$, and read the index of $x_k$ modulo $d$. Let $\mathcal{E}_n : Y_{n+1} \to Y_n$ be the map of right $Y_n$-modules with
$$
  \mathcal{E}_n(t_{n+1}^{\,k}) = x_k , \qquad
  \mathcal{E}_n(g_p \cdots g_{n-1}\,g_n\,t_{n+1}^{\,k}) = z\;g_p \cdots g_{n-1}\,t_n^{\,k} .
$$
A check on the basis shows that it is also a map of left $Y_n$-modules. Let $\tau = \mathcal{E}_0 \mathcal{E}_1 \cdots \mathcal{E}_{n-1}$ on $Y_n$. These maps are compatible with the inclusions, and the values at $1$, $u g_n$ and $u t_{n+1}^{\,k}$ are the right ones.

We show that $\tau$ is a trace on $Y_{n+1}$ if it is one on $Y_n$. First, for $v \in Y_n$ and $n \ge 1$,
$$
  \mathcal{E}_n(g_n\,v\,g_n) = b\,\mathcal{E}_{n-1}(v) + c z \sum_{s=0}^{d-1} t_n^{\,s}\,v\,t_n^{\,-s} . \tag{2}
$$
By (1) we need two kinds of $v$, with $u, u' \in Y_{n-1}$.

- Let $v = u\,t_n^{\,k}$. Then $g_n v g_n = u\,t_{n+1}^{\,k}\,g_n^2$. The term with $b$ gives $b\,x_k u$. In the other term $t_{n+1}^{\,k}\,t_n^{\,s}\,t_{n+1}^{\,-s} g_n = t_n^{\,s}\,g_n\,t_n^{\,k-s}$ has the value $z\,t_n^{\,k}$. The sum is $b x_k u + c z d\,u\,t_n^{\,k}$, and this is the right side, because $t_n$ commutes with $v$.
- Let $v = u\,g_{n-1} u'$. Then $g_n v g_n = u\,g_{n-1} g_n g_{n-1} u'$ has the value $z\,u\,g_{n-1}^2 u' = b z\,u u' + c z\,u\,e_{n-1}\,g_{n-1} u'$. On the right side $\mathcal{E}_{n-1}(v) = z\,u u'$ and $t_n^{\,s}\,v\,t_n^{\,-s} = u\,t_n^{\,s}\,t_{n-1}^{\,-s}\,g_{n-1} u'$. The sum over $s$ is $u\,e_{n-1}\,g_{n-1} u'$.

Since $\mathcal{E}_n$ is a map of bimodules, $\tau(x h) = \tau(h x)$ for $h \in Y_n$ and $x \in Y_{n+1}$. So we only need $\tau(t_{n+1} x) = \tau(x\,t_{n+1})$ and $\tau(g_n x) = \tau(x g_n)$ for the $x$ in (1). Let $u, v \in Y_n$.

- $t_{n+1}$ commutes with $u\,t_{n+1}^{\,k}$. For $x = u g_n v$ we have $t_{n+1} x = u g_n t_n v$ and $x\,t_{n+1} = u\,t_n g_n v$. Both have the value $z\,\tau(u t_n v)$.
- For $x = u\,t_{n+1}^{\,k}$ we have $g_n x = t_n^{\,k} g_n u$ and $x g_n = u\,g_n t_n^{\,k}$, with the values $z\,\tau(t_n^{\,k} u)$ and $z\,\tau(u\,t_n^{\,k})$.
- For $x = u g_n v$ the two values are, by (2),
$$
  b\,\tau(\mathcal{E}_{n-1}(u)\,v) + c z \sum_s \tau(t_n^{\,s} u\,t_n^{\,-s} v) \quad \text{and} \quad
  b\,\tau(u\,\mathcal{E}_{n-1}(v)) + c z \sum_s \tau(u\,t_n^{\,s} v\,t_n^{\,-s}) .
$$
The first terms are both $b\,\tau(\mathcal{E}_{n-1}(u)\,\mathcal{E}_{n-1}(v))$. The sums are equal, if $s$ is replaced by $-s$ in one of them and the trace property on $Y_n$ is used.

For $n = 0$ the algebra $Y_1$ is commutative.

*Uniqueness.* On $Y_0 = R$ the map is given by $\tau(1) = 1$. If $\tau$ is known on $Y_n$, then it is known on $u\,t_{n+1}^{\,k}$ by the third condition and $\tau(1 \cdot u) = \tau(u)$ for $k = 0$. On $u\,g_n v$ with $u, v \in Y_n$ the value is $\tau(v u\,g_n) = z\,\tau(v u)$. By (1) it is known on $Y_{n+1}$. $\blacksquare$
