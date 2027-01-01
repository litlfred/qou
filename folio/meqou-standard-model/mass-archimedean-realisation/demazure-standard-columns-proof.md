A Demazure operator does not respect products, so $\pi_w$ of a long product looks hard to control. The proof removes one factor
$x_1 \cdots x_k$ at a time. The operator then splits into Demazure operators on what is left, one for each value $C$ that
$\tau(\{1, \dots, k\})$ takes for $\tau \leq w$.

**The key formula.** *For given $w$ and $C$, the set of the $\tau \leq w$ with $\tau(\{1,\dots,k\}) = C$ is empty or has a greatest element
$m_C$. For every polynomial $g$,*
$$
  \pi_w(x_1 \cdots x_k\; g) = \sum_{C} x^C\, \pi_{m_C}(g), \tag{$*$}
$$
*summed over the $C$ for which the set is not empty.*

*Two facts on the Bruhat order.* Let $r_u(p, m)$ be the number of $x \leq p$ with $u(x) \leq m$. Then $u \leq v$ exactly when
$r_v \leq r_u$ everywhere \cite{bjorner-brenti2005}. For $s = s_i$ let $u^{\ast}$ be the longer and $u_{\ast}$ the shorter of $u$ and $su$. The ranks of $u^\ast$ and $u_\ast$
agree with those of $u$ except at $m = i$, where
$$
  r_{u^\ast}(p, i) = \max\bigl(r_u(p, i-1),\ r_u(p, i+1) - 1\bigr), \qquad
  r_{u_\ast}(p, i) = \min\bigl(r_u(p, i-1) + 1,\ r_u(p, i+1)\bigr).
$$
Both expressions are monotone in $r_u$. So $u \leq v$ implies $u^\ast \leq v^\ast$ and $u_\ast \leq v_\ast$.

*Induction.* Only $\tau = 1$ is $\leq 1$, so $(*)$ holds for $w = 1$. Let it hold for $w$, and let $s = s_i$ with $sw > w$, so that
$\pi_{sw} = \pi_i \pi_w$. If $\tau \leq sw$, then $\tau_\ast \leq (sw)_\ast = w$. Sort the sets $C$ by how they meet $\{i, i+1\}$, and let $sC$ be
$C$ with $i$ and $i+1$ exchanged. If $\tau(\{1,\dots,k\}) = C$, then:

- if $C$ contains both or neither of $i$, $i+1$, then $\tau_\ast$ has the same $C$, so $\tau_\ast \leq m_C$ and $\tau \leq \tau^\ast \leq m_C^\ast$. The new
  greatest element is $m_C^\ast$;
- if $i \in C$ and $i + 1 \notin C$, then the value $i$ stands before the value $i+1$ in the sequence $\tau(1), \dots, \tau(n)$, so $\tau = \tau_\ast \leq w$. The greatest element is still $m_C$;
- if $i \notin C$ and $i+1 \in C$, then $\tau_\ast = s\tau$ belongs to $sC$, a set of the second kind. The new greatest element is $m_{sC}^\ast$.

Now apply $\pi_i$ to $(*)$. Note that $\pi_i \pi_u = \pi_{u^\ast}$ for every $u$. For the three kinds of $C$, with $G = \pi_{m_C}(g)$, the
definition of $\pi_i$ gives
$$
  \pi_i(x^C G) = x^C\, \pi_i G, \qquad
  \pi_i(x^C G) = x^C G + x^{sC}\, \pi_i G, \qquad
  \pi_i(x^C G) = 0 .
$$
In the third case $m_C^\ast = m_C$, so $G = \pi_i G$ is symmetric in $x_i$ and $x_{i+1}$; this is why the term vanishes. The sum of these
terms is the right side of $(*)$ for $sw$, with the greatest elements just found.

*Item 1.* Use induction on $r$. By $(*)$ the left side is $\sum_{C} x^C\, \pi_{m_C}(g)$, where $g$ is the product of the other factors and $C$
is the first set of the sequence. By induction $\pi_{m_C}(g)$ is the sum over the sequences $(C_2, \dots, C_r)$ that are standard below $m_C$. As $m_C$ is
the greatest choice for $\tau_1$, these are exactly the sequences for which $(C, C_2, \dots, C_r)$ is standard below $w$. If the $k_j$ are the
column lengths of $\lambda$, the exponent of $x_i$ in the product is the number of columns of length at least $i$, which is $\lambda_i$.

*Item 2.* A chain below $u$ is a chain below $w$ if $u \leq w$. For the sets $\{1, \dots, k_j\}$ take every $\tau_j = 1$.

*Item 3.* All $x^T$ are positive, so $B_u \subseteq B_w$ gives $D_u(\lambda)(x) \leq D_w(\lambda)(x)$. The least case is $D_1(\lambda) = x^\lambda$. With
$w \leq w_0$ this gives $0 < D_w(\lambda)(x) \leq D_{w_0}(\lambda)(x)$, and the bounds on $t$ follow.

*Item 4.* At $x = 1$ every $x^T$ is $1$. For $w_0$, compare with
[the tableau expansion of $D_{w_0}(\lambda)$](#meqou-foundations:prop:demazure-fiber-principal-specialisation) at $x = 1$. $\square$
