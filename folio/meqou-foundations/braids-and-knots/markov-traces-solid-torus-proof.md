*The algebra over the smaller one.* Let $n \ge 1$ and let $J_n = g_n \cdots g_1\,t\,g_1 \cdots g_n$, and $J_0 = t$. Take the $2n + 2$ elements
$$
  1, \quad g_n, \quad g_{n-1} g_n, \ \dots, \quad g_1 \cdots g_n, \quad t g_1 \cdots g_n, \quad g_1 t g_1 \cdots g_n, \ \dots, \quad J_n .
$$
They are a basis of $H_{n+1}$ as a right $H_n$-module, and $1, t$ are a basis of $H_1$. To see this, one writes down how the generators multiply these elements, and checks that the same formulas define an action of $H_{n+1}$ on a free $H_n$-module with $2n + 2$ basis elements. In particular $H_n \to H_{n+1}$ is injective. The element $J_n$ commutes with $H_n$. Each of the other elements except $1$ is $w\,g_n$ with $w \in H_n$. So for $n \ge 1$
$$
  H_{n+1} = H_n + H_n\,g_n\,H_n + J_n H_n . \tag{1}
$$
For $n = 0$ we have $H_1 = H_0 + J_0 H_0$. So (1) holds there without the middle term, and the cases with $g_0$ below do not occur.

*Existence, for $y_k = y^k$.* Let $y \in R$. We define elements $r_n \in H_n$ by $r_0 = y$ and $r_n = b\,r_{n-1} + a z\,J_{n-1}$. They commute with $H_n$. For $n = 1$ this is clear. For $n \ge 2$ they commute with $H_{n-1}$ by induction, and it remains to take $g_{n-1}$. Write $g = g_{n-1}$ and $[u, v] = u v - v u$. From $J_{n-1} = g J_{n-2}\,g$ and $g^2 = a g + b$ we get $[g, J_{n-1}] = -b\,[g, J_{n-2}]$. As $r_{n-2}$ commutes with $g$, we have $[g, r_{n-1}] = a z\,[g, J_{n-2}]$, and so $[g, r_n] = 0$. Let $\mathcal{E}_n : H_{n+1} \to H_n$ be the map of right $H_n$-modules with
$$
  \mathcal{E}_n(1) = 1 , \qquad \mathcal{E}_n(w\,g_n) = z\,w , \qquad \mathcal{E}_n(J_n) = r_n
$$
on the basis. A check on the basis shows that it is also a map of left $H_n$-modules. Let $\tau = \mathcal{E}_0 \mathcal{E}_1 \cdots \mathcal{E}_{n-1}$ on $H_n$. These maps are compatible with the inclusions, $\tau(1) = 1$, and $\tau(h g_n) = \tau(\mathcal{E}_n(h g_n)) = z\,\tau(h)$.

We show that $\tau$ is a trace on $H_{n+1}$ if it is one on $H_n$. First, for $x \in H_n$ and $n \ge 1$,
$$
  \mathcal{E}_n(g_n\,x\,g_n) = b\,\mathcal{E}_{n-1}(x) + a z\,x . \tag{2}
$$
By (1) it is enough to take three kinds of $x$, with $u, v \in H_{n-1}$. For $x = u$ the left side is $\mathcal{E}_n(u g_n^2) = a z\,u + b\,u$. For $x = u g_{n-1} v$ we have $g_n x g_n = u\,g_{n-1} g_n g_{n-1}\,v$, and the left side is $z\,u g_{n-1}^2 v = a z\,x + b z\,u v$. For $x = J_{n-1} u$ it is $\mathcal{E}_n(J_n) u = r_n u$, and $\mathcal{E}_{n-1}(x) = r_{n-1} u$. In each case this is the right side.

Since $\mathcal{E}_n$ is a map of bimodules, $\tau(x h) = \tau(h x)$ for $h \in H_n$ and $x \in H_{n+1}$. So we only need $\tau(g_n x) = \tau(x g_n)$ for the $x$ in (1). (For $n = 0$ the algebra $H_1$ is commutative.)

- For $x \in H_n$ both sides are $z\,\tau(x)$.
- For $x = u\,g_n v$ with $u, v \in H_n$, by (2) the two sides are
$$
  b\,\tau(\mathcal{E}_{n-1}(u)\,v) + a z\,\tau(u v) \quad \text{and} \quad b\,\tau(u\,\mathcal{E}_{n-1}(v)) + a z\,\tau(u v) ,
$$
and both first terms are $b\,\tau(\mathcal{E}_{n-1}(u)\,\mathcal{E}_{n-1}(v))$.
- For $x = J_n u$ with $u \in H_n$ we use $g_n J_n = a J_n + b\,J_{n-1} g_n$ and $J_n g_n = a J_n + b\,g_n J_{n-1}$. As $J_n$ commutes with $u$, the two sides are $a\,\tau(J_n u) + b z\,\tau(J_{n-1} u)$ and $a\,\tau(u J_n) + b z\,\tau(u J_{n-1})$, which are equal.

So $\tau$ is a Markov trace on $H$. From $g_n^{-1} = b^{-1}(g_n - a)$ and (2) we get, by induction on $n$,
$$
  \mathcal{E}_n(t_n) = b^{-1} \bigl( b\,\mathcal{E}_{n-1}(t_{n-1}) + a z\,t_{n-1} - a z\,t_{n-1} \bigr) = \mathcal{E}_{n-1}(t_{n-1}) = y .
$$
So $\tau(h\,t_n) = y\,\tau(h)$ for $h \in H_n$, and $\tau(t_0 \cdots t_{k-1}) = y^k$.

*Existence, for all sequences.* Take the trace just constructed over the polynomial ring $R[X]$, with $y = X$, and restrict it to $H$ over $R$. This gives an $R$-linear map $\tau_X : H \to R[X]$ with $\tau_X(t_0 \cdots t_{k-1}) = X^k$. Let $\varphi : R[X] \to R$ be the $R$-linear map with $\varphi(1) = 1$ and $\varphi(X^k) = y_k$. Then $\varphi \circ \tau_X$ is a Markov trace with the parameter $z$ and the values $y_k$. Indeed $\varphi(\tau_X(1)) = \varphi(1) = 1$, the other conditions on a Markov trace are linear in $\tau$ over $R$, and $z \in R$. No product of values of $\tau$ occurs in them, so it does not matter that $\varphi$ is not a homomorphism of rings.

*Uniqueness.* Let $\Delta$ be the difference of two Markov traces with the same $z$ and the same $y_k$. Then $\Delta(x y) = \Delta(y x)$, $\Delta(h g_n) = z\,\Delta(h)$ for $h \in H_n$, and $\Delta$ is zero on $1$ and on all $t_0 \cdots t_{k-1}$. We show $\Delta = 0$ on $H_n$ by induction on $n$. It holds for $n = 0$. Let it hold for $n$, and write $\Pi(j, m) = t_j t_{j+1} \cdots t_{j+m-1}$ and $M_j = H_j + H_j\,g_j\,H_j$, with $M_0 = R$.

(i) *Shift.* Let $j + m = n$ and $h \in H_j$. Then
$$
  \Delta(h\,\Pi(j+1, m)) = 0 \quad \text{and, for } j \ge 1, \quad \Delta(h\,g_j\,\Pi(j+1, m)) = 0 .
$$
The element $t_i$ commutes with $g_l$, $l \ge 1$, for $l \ne i, i+1$. So with $C = g_{j+1} g_{j+2} \cdots g_{j+m}$ we have $C\,\Pi(j, m)\,C^{-1} = \Pi(j+1, m)$, and $C$ commutes with $H_j$. This gives $\Delta(h\,\Pi(j+1, m)) = \Delta(h\,\Pi(j, m))$, which is zero, since $h\,\Pi(j,m) \in H_n$. For the second claim we use
$$
  C^{-1} g_j\,C = F\,g_n\,F^{-1} , \qquad F = g_j g_{j+1} \cdots g_{n-1} ,
$$
which follows from $g_{l+1}^{-1} g_l\,g_{l+1} = g_l\,g_{l+1}\,g_l^{-1}$. So the value is $\Delta(h F g_n F^{-1} \Pi(j, m)) = z\,\Delta(F^{-1}\,\Pi(j, m)\,h F)$, and this is zero by induction. For $m = 0$ we have $j = n$, and the claims are $\Delta(h) = 0$ and $\Delta(h g_n) = z\,\Delta(h) = 0$.

(ii) *The commutator.* For $v \in H_j$ we have $v\,t_j - t_j\,v \in M_j$. To see this, we show $t_j \in b^{-j} J_j + M_j$ by induction. It is clear for $j = 0$. For $j \ge 1$ we have $t_j = b^{-1} g_j t_{j-1}\,(g_j - a)$, and $g_j t_{j-1} \in M_j$. Also $g_j\,M_{j-1}\,g_j \subseteq M_j$, by $g_j^2 = a g_j + b$ and the braid relation. So $t_j \in b^{-1} g_j\,b^{-(j-1)} J_{j-1}\,g_j + M_j = b^{-j} J_j + M_j$. As $J_j$ commutes with $H_j$ and $M_j$ is an $H_j$-bimodule, the claim follows. We also see from (1) that
$$
  H_{j+1} = M_j + H_j\,t_j . \tag{3}
$$

(iii) *Cyclic.* Let $j + m = n + 1$. We show by induction on $m$ that
$$
  \Delta(u v\,\Pi(j, m)) = \Delta(v u\,\Pi(j, m)) \quad \text{for } u, v \in H_j , \qquad
  \Delta(x\,\Pi(j, m)) = 0 \quad \text{for } x \in M_{j-1} ,\ j \ge 1 .
$$
The second claim follows from the first for the same $j$ and $m$: for $x = h$ and $x = h g_{j-1} h'$ with $h, h' \in H_{j-1}$, the first claim allows us to move $h'$ to the front, and then (i) applies. For $m = 0$ the first claim holds since $\Delta$ is a trace. Let $m \ge 1$, and write $\Pi = \Pi(j+1, m-1)$, so that $\Pi(j, m) = t_j \Pi$. By (ii) $u v t_j = u t_j v + x$ with $x \in M_j$, and $\Delta(x \Pi) = 0$ by the second claim for $m - 1$. By the first claim for $m - 1$, with $u t_j$ and $v$ in $H_{j+1}$, we get $\Delta(u t_j v\,\Pi) = \Delta(v u t_j\,\Pi)$. This is the first claim for $m$.

(iv) *The end.* We show $\Delta(h\,\Pi(j, m)) = 0$ for $h \in H_j$ and $j + m = n + 1$, by induction on $j$. For $j = 0$ this is $\Delta(t_0 \cdots t_n) = 0$. For the step let $h \in H_{j+1}$. By (3) $h = x + h' t_j$ with $x \in M_j$ and $h' \in H_j$. Then $\Delta(x\,\Pi(j+1, m-1)) = 0$ by (iii), and $\Delta(h' t_j\,\Pi(j+1, m-1)) = \Delta(h'\,\Pi(j, m)) = 0$. For $j = n + 1$ we get $\Delta = 0$ on $H_{n+1}$. $\blacksquare$
