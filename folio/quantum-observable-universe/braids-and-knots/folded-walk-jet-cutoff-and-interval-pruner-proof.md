**Clause 1.** Suppose $\ell(s_i w) < \ell(w)$, and set $u := s_i w$. Since $s_i(u) = s_i(s_i w) = w$, $\ell(u) < \ell(s_i u)$, so the lengthening hypothesis gives $\sigma_i T_u = T_w$. Multiplying on the left by $\sigma_i$ and applying $\sigma_i^2 = h_A \sigma_i + 1$ yields
$$
  \sigma_i T_w
  = \sigma_i^2 T_u
  = (h_A \sigma_i + 1) T_u
  = h_A (\sigma_i T_u) + T_u
  = T_{s_i w} + h_A T_w.
$$
Substituting $\sigma_i^{-1} = \sigma_i - h_A$ then gives $\sigma_i^{-1} T_w = (T_{s_i w} + h_A T_w) - h_A T_w = T_{s_i w}$ when $\ell(s_i w) < \ell(w)$, and $\sigma_i^{-1} T_w = \sigma_i T_w - h_A T_w = T_{s_i w} - h_A T_w$ when $\ell(w) < \ell(s_i w)$.

**Clause 2.** Proceed by induction on the length $L$ of a positive word $W_+$. For $L = 0$, the initial trajectory $(e, 0)$ with coefficient $1 \ge 0$ satisfies $\ell(e) + 0 = 0 \le 0$. Assuming every trajectory $(w, m)$ of a length-$k$ positive word has $c \ge 0$, $\ell(w) + m \le k$, and $(m \ge 1 \implies m + 1 \le k)$, applying a positive generator $\sigma_i$ either lengthens $\ell(s_i w) = \ell(w) + 1$ to $(s_i w, m)$ with coefficient $c \ge 0$ and $\ell(s_i w) + m = \ell(w) + m + 1 \le k + 1$, or shortens $\ell(w) = \ell(s_i w) + 1$ (so $\ell(w) \ge 1$) into $(s_i w, m)$ and $(w, m + 1)$, both with coefficient $c \ge 0$, satisfying $\ell(s_i w) + m < k + 1$, $\ell(w) + (m + 1) \le k + 1$, and $(m + 1) + 1 \le \ell(w) + m + 1 \le k + 1$.

**Clause 3.** Because $q \cdot q^{-1} = 1$, $(q - 1)(1 + q^{-1}) = q + q \cdot q^{-1} - 1 - q^{-1} = q - q^{-1} = h_A$. Raising to the power $N + 1$ in the commutative ring $R$ gives $h_A^{N+1} = (q - 1)^{N+1} (1 + q^{-1})^{N+1} = 0$, hence $h_A^m = h_A^{N+1} h_A^{m - N - 1} = 0$ for every $m \ge N + 1$. Since each single-crossing step never decreases the fold count ($m \le m'$), discarding branches with $m' > N$ at every step leaves the exact subset of full trajectories with $m \le N$, while every omitted trajectory has $m \ge N + 1$ and contributes $c \cdot h_A^m T_w = 0$ in $A$.

**Clause 4.** Using $q \cdot q^{-1} = 1$ and $h_A = q - q^{-1}$ directly in $R$,
$$
  h_A \cdot q^{-1} = (q - q^{-1}) q^{-1} = q \cdot q^{-1} - (q^{-1})^2 = 1 - (q^{-1})^2,
$$
and similarly $q\bigl(1 - (q^{-1})^2\bigr) = q - (q \cdot q^{-1}) q^{-1} = q - q^{-1} = h_A$. For $m \le L$, writing $L = (L - m) + m$ gives
$$
  q^L \bigl(1 - (q^{-1})^2\bigr)^m
  = q^{L - m} q^m \bigl(1 - (q^{-1})^2\bigr)^m
  = q^{L - m} \Bigl(q\bigl(1 - (q^{-1})^2\bigr)\Bigr)^m
  = q^{L - m} h_A^m.
$$

**Clause 5.** Partitioning $\{0, \dots, L_{\mathrm{fold}}\}$ at $N$ leaves $T - T_{\le N} = \sum_{m = N + 1}^{L_{\mathrm{fold}}} S_m h_A^m$. By the triangle inequality in the ordered ring $R$, non-negativity $h_A^m \ge 0$, the slice hypothesis $|S_m| \le \binom{L_{\mathrm{fold}}}{m} q^{L - m}$, and Clause 4 applied for each $m \le L_{\mathrm{fold}} \le L$,
$$
  \bigl|T - T_{\le N}\bigr|
  \le \sum_{m = N + 1}^{L_{\mathrm{fold}}} |S_m| h_A^m
  \le \sum_{m = N + 1}^{L_{\mathrm{fold}}} \binom{L_{\mathrm{fold}}}{m} q^{L - m} h_A^m
  = q^L \sum_{m = N + 1}^{L_{\mathrm{fold}}} \binom{L_{\mathrm{fold}}}{m} \bigl(1 - (q^{-1})^2\bigr)^m.
$$
At $n = 12$ and $q = 11/10$, clearing the common denominator $10^{78} \cdot 11^{12}$ across $Z_{12}(q) = \sum_{k=0}^6 \bigl(\binom{12}{k} - \binom{12}{k-1}\bigr)[13 - 2k]_q$ and $[13]_q q^{66}$ yields an exact integer inequality $2 Z_{12}(11/10) < [13]_{11/10} (11/10)^{66}$. Finally, if a non-negative multiplicity function vanishes outside the integer-linear Weyl-chamber cone, failure of the decidable integer conjunction contradicts positive multiplicity and forces the multiplicity to equal zero.
