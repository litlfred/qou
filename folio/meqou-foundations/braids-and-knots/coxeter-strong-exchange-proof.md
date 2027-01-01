The difficulty is that a word can be far from reduced, so its letters say little directly about lengths. The proof replaces lengths by something a word does control: which reflections it "crosses", counted with parity. Each letter of a word crosses one reflection, its inversion entry, and deleting that letter is the same as multiplying by that reflection. So the claim becomes: if $t$ shortens $\pi(\omega)$, then $\omega$ crosses $t$ at least once. The plan is to show that the parity of the number of crossings depends only on the group element (Step 1), that this parity is $1$ exactly when $t$ shortens the element (Steps 2–3), and to conclude.

Write $\omega = (s_1, \dots, s_k)$ with $s_j := s_{i_j}$, and let $T$ be the set of reflections, the conjugates of elements of $S$. For $1 \le j \le k$ put $v_j := s_{j+1} \cdots s_k$ and

$$
t_j \;:=\; v_j^{-1}\, s_j\, v_j \in T .
$$

The list $(t_1, \dots, t_k)$ is the right inversion sequence of $\omega$. Deleting a letter is right multiplication by the matching entry:

$$
\pi(\omega)\, t_j = s_1 \cdots s_k \cdot s_k \cdots s_{j+1}\, s_j\, s_{j+1} \cdots s_k = \pi(\omega \setminus j).
$$

So it is enough to show that $t$ occurs in the inversion sequence. Let $n(\omega, t)$ be the number of indices $j$ with $t_j = t$.

*Step 1: the parity of $n(\omega, t)$ depends only on $\pi(\omega)$.* For $s \in S$ define $\varphi_s$ on $T \times \mathbb{Z}/2$ by $\varphi_s(t', \varepsilon) = (s t' s,\; \varepsilon + [t' = s])$. Following $(t, \varepsilon)$ through $\varphi_{s_k}, \varphi_{s_{k-1}}, \dots, \varphi_{s_1}$, the first coordinate before $\varphi_{s_j}$ is applied is $v_j t v_j^{-1}$, and $\varphi_{s_j}$ adds $1$ exactly when $s_j = v_j t v_j^{-1}$, that is, when $t_j = t$. Hence

$$
\varphi_{s_1} \circ \cdots \circ \varphi_{s_k}\,(t, \varepsilon) \;=\; \bigl(\pi(\omega)\, t\, \pi(\omega)^{-1},\; \varepsilon + n(\omega, t)\bigr).
$$

The $\varphi_s$ satisfy the Coxeter relations. First, $\varphi_s^2 = \mathrm{id}$, because $s t' s = s$ exactly when $t' = s$, so the two parity increments are equal. Second, let $m = m(s, s')$ be finite and let $\omega$ be the alternating word $s s' s s' \cdots$ of length $2m$, with letters $u_1, \dots, u_{2m}$. Its product is $1$, so $v_j = (u_1 \cdots u_j)^{-1}$ and $t_j = u_1 \cdots u_{j-1}\, u_j\, u_{j-1} \cdots u_1 = (s s')^{j-1} s$. Since $(s s')^m = 1$, this gives $t_{j+m} = t_j$. The inversion sequence is two equal halves, every $n(\omega, t')$ is even, and the composite above is the identity, that is, $(\varphi_s \varphi_{s'})^m = \mathrm{id}$. By the presentation of $W$, $s \mapsto \varphi_s$ extends to a homomorphism $W \to \mathrm{Perm}(T \times \mathbb{Z}/2)$. Two words with the same product therefore give the same permutation, and $\eta(w, t) := n(\omega, t) \bmod 2$ is well defined for $w = \pi(\omega)$.

*Step 2: $\eta(t, t) = 1$.* Write $t = u s u^{-1}$ with $s \in S$. The permutation of $t$ is $\varphi_u \varphi_s \varphi_u^{-1}$. Here $\varphi_u^{-1}$ sends $(t, \varepsilon)$ to $(s, \varepsilon + c)$ for some $c$, then $\varphi_s$ adds $1$, and $\varphi_u$ returns to $(t, \varepsilon + 1)$. So $\eta(t, t) = 1$.

*Step 3: a descent forces $\eta = 1$.* Concatenating words gives the cocycle rule $n(\omega_1 \omega_2, t) = n(\omega_1, v t v^{-1}) + n(\omega_2, t)$ with $v = \pi(\omega_2)$, so, taking $\omega_2$ a word for $t$ and using $t t t^{-1} = t$, the rule gives $\eta(w t, t) = \eta(w, t) + \eta(t, t) = \eta(w, t) + 1$. If $\omega' = (s_1, \dots, s_\ell)$ is a reduced word, its inversion entries are pairwise distinct. Suppose $t_i = t_j$ with $i < j$. The deletion formula gives $s_1 \cdots \widehat{s_i} \cdots s_\ell = s_1 \cdots \widehat{s_j} \cdots s_\ell$. Cancelling the common prefix and suffix gives $s_{i+1} \cdots s_j = s_i \cdots s_{j-1}$, so $s_i \cdots s_j = s_{i+1} \cdots s_{j-1}$, and $\pi(\omega')$ has a word of length $\ell - 2$, a contradiction. Hence $\eta(w, t) = 1$ exactly when $t$ occurs in the inversion sequence of a reduced word for $w$, and then $\ell(w t) < \ell(w)$ by the deletion formula. Conversely, if $\eta(w, t) = 0$ then $\eta(w t, t) = 1$, so $\ell(w) = \ell(w t \cdot t) < \ell(w t)$. Therefore $\ell(w t) < \ell(w)$ if and only if $\eta(w, t) = 1$.

*Conclusion.* The hypothesis $\ell(\pi(\omega)\, t) < \ell(\pi(\omega))$ gives $\eta(\pi(\omega), t) = 1$, so $n(\omega, t)$ is odd, in particular positive. Some entry $t_j$ equals $t$, and $\pi(\omega)\, t = \pi(\omega \setminus j)$. In zero-based indexing, $j < k$. The word $\omega$ was arbitrary: Step 1 never used reducedness. This is the argument of Anders Björner and Francesco Brenti \cite{bjorner-brenti2005}; see also James E. Humphreys \cite{humphreys1990}. $\square$
