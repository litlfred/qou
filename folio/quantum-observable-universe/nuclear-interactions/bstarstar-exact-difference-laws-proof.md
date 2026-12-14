Decomposing total nuclear binding into a pure mass-number bulk channel, charge-symmetric isospin and spin--orbit shell channels, a mass-number-indexed Kramers parity channel vanishing on odd-$A$ nuclides, and an asymmetric proton Coulomb channel turns each physical decay or mirror comparison into an exact algebraic projection in $R$: mirror reflection $(Z, N) \leftrightarrow (N, Z)$ kills every charge-symmetric channel and isolates Coulomb repulsion; isobaric $\beta^-$ decay preserves $A$ and kills every pure mass-number channel; and $\alpha$-emission shifts $(Z, N)$ by $(-2, -2)$, preserving modulo-$2$ parity flags while exposing magic-shell kinks as second finite differences.

**Proof of Item 1.** Since $N + Z = Z + N$ in $\mathbb{N}$, one has $B_{\mathrm{bulk}}(N + Z) = B_{\mathrm{bulk}}(Z + N)$ and $E_{\mathrm{Coul}}(Z, N + Z) = E_{\mathrm{Coul}}(Z, Z + N)$. By hypothesis, $B_{\mathrm{sym}}(Z, N) = B_{\mathrm{sym}}(N, Z)$, $\Delta B_{\mathrm{shell}}(Z, N) = \Delta B_{\mathrm{shell}}(N, Z)$, and $\Delta B_{\mathrm{pair}}(Z + N, p_Z, p_N) = \Delta B_{\mathrm{pair}}(N + Z, p_N, p_Z)$. Subtracting $B^{\star\star}(N, Z)$ from $B^{\star\star}(Z, N)$ in the commutative ring $R$ cancels all four strong, shell, and pairing summands identically and leaves $-E_{\mathrm{Coul}}(Z, Z + N) - \bigl(-E_{\mathrm{Coul}}(N, Z + N)\bigr) = E_{\mathrm{Coul}}(N, Z + N) - E_{\mathrm{Coul}}(Z, Z + N)$. Setting $N = Z + 1$ gives $A = 2Z + 1$ with $A(A - 1) = (2Z + 1)(2Z)$; multiplying by $A(A - 1)$ and substituting the cleared site-pair relations $A(A - 1)\,E_{\mathrm{Coul}}(Z + 1, A) = (Z + 1)Z\,S_A$ and $A(A - 1)\,E_{\mathrm{Coul}}(Z, A) = Z(Z - 1)\,S_A$ yields $\bigl((Z + 1)Z - Z(Z - 1)\bigr)S_A = 2Z\,S_A$.

**Proof of Item 2.** Both the daughter $(Z + 1, N)$ and the parent $(Z, N + 1)$ have mass number $(Z + 1) + N = Z + (N + 1) = Z + N + 1 = A$. Consequently $B_{\mathrm{bulk}}((Z + 1) + N) - B_{\mathrm{bulk}}(Z + (N + 1)) = B_{\mathrm{bulk}}(A) - B_{\mathrm{bulk}}(A) = 0$ in $R$, giving the four-channel isobaric difference identity directly by rearranging terms in $R$. Next, for every $n \in \mathbb{N}$, euclidean division modulo $2$ gives $n \bmod 2 \in \{0, 1\}$, whence $((n + 1) \bmod 2 = 0) = \neg(n \bmod 2 = 0)$, i.e., $p_{n + 1} = \neg p_n$. When $p_N = p_Z$, we have $(p_{Z + 1}, p_N) = (\neg p_Z, p_Z)$ and $(p_Z, p_{N + 1}) = (p_Z, \neg p_Z)$. The odd-$A$ hypothesis together with parity symmetry gives $\Delta B_{\mathrm{pair}}(A, p_Z, \neg p_Z) = 0$ and $\Delta B_{\mathrm{pair}}(A, \neg p_Z, p_Z) = \Delta B_{\mathrm{pair}}(A, p_Z, \neg p_Z) = 0$, so both pairing terms vanish identically.

**Proof of Item 3.** Along an $\alpha$-step $(Z + 2, N + 2) \to (Z, N)$, one has $(Z + 2) + (N + 2) = Z + N + 4 = A + 4$, while $(Z + 2) \bmod 2 = Z \bmod 2$ and $(N + 2) \bmod 2 = N \bmod 2$ hold unconditionally in $\mathbb{N}$, so $p_{Z + 2} = p_Z$ and $p_{N + 2} = p_N$.
- If $p_N = \neg p_Z$, then $\Delta B_{\mathrm{pair}}(A + 4, p_Z, \neg p_Z) = 0$ and $\Delta B_{\mathrm{pair}}(A, p_Z, \neg p_Z) = 0$, eliminating the pairing difference identically.
- Over a strict linearly ordered commutative ring $K$, transitivity of $0 \le \delta(A) - \delta(A + 4) \le \varepsilon$ gives $0 \le \varepsilon$. Case-splitting on $(p_Z, p_N) \in \{\mathrm{true}, \mathrm{false}\}^2$ after rewriting $(p_{Z + 2}, p_{N + 2}) = (p_Z, p_N)$ yields four cases: for $(\mathrm{true}, \mathrm{true})$, $\Delta_\alpha B_{\mathrm{pair}} = \delta(A + 4) - \delta(A) = -\bigl(\delta(A) - \delta(A + 4)\bigr) \in [-\varepsilon, 0] \subseteq [-\varepsilon, \varepsilon]$; for $(\mathrm{false}, \mathrm{false})$, $\Delta_\alpha B_{\mathrm{pair}} = -\delta(A + 4) - (-\delta(A)) = \delta(A) - \delta(A + 4) \in [0, \varepsilon] \subseteq [-\varepsilon, \varepsilon]$; and for $(\mathrm{true}, \mathrm{false})$ or $(\mathrm{false}, \mathrm{true})$, $\Delta_\alpha B_{\mathrm{pair}} = 0 - 0 = 0 \in [-\varepsilon, \varepsilon]$ since $0 \le \varepsilon$.
- For the separable shell profile $\Delta B_{\mathrm{shell}}(Z, N) = s_Z(Z) + s_N(N)$, regrouping the second difference in $R$ gives
  $$
  \begin{aligned}
  &\bigl((s_Z(Z_m) + s_N(N_m)) - (s_Z(Z_m + 2) + s_N(N_m + 2))\bigr)
    - \bigl((s_Z(Z_m - 2) + s_N(N_m - 2)) - (s_Z(Z_m) + s_N(N_m))\bigr) \\
  &\qquad=\;
  \bigl(s_Z(Z_m) - s_Z(Z_m - 2)\bigr) - \bigl(s_Z(Z_m + 2) - s_Z(Z_m)\bigr)
    + \bigl(s_N(N_m) - s_N(N_m - 2)\bigr) - \bigl(s_N(N_m + 2) - s_N(N_m)\bigr) \\
  &\qquad=\;
  (S_Z - m_Z) - (-S_Z - m_Z) + (S_N - m_N) - (-S_N - m_N)
    \;=\; 2\,(S_Z + S_N),
  \end{aligned}
  $$
  where the smooth linear background slopes $m_Z$ and $m_N$ cancel identically.

**Proof of Item 4.** Replacing $B_{\mathrm{bulk}}(A)$ by $B_{\mathrm{bulk}}(A) + \Delta_A(A)$ leaves $B_{\mathrm{sym}}$, $\Delta B_{\mathrm{shell}}$, $\Delta B_{\mathrm{pair}}$, and $E_{\mathrm{Coul}}$ untouched, so all four symmetry and odd-$A$ axioms are inherited immediately and $B^{\prime\star\star}(Z, N) = B^{\star\star}(Z, N) + \Delta_A(Z + N)$. Under mirror reflection, $\Delta_A(Z + N) - \Delta_A(N + Z) = 0$; under an isobaric $\beta^-$ step, $\Delta_A((Z + 1) + N) - \Delta_A(Z + (N + 1)) = \Delta_A(Z + N + 1) - \Delta_A(Z + N + 1) = 0$; and in the additive group of $R$, $B^{\star\star}(Z, N) + \Delta_A(Z + N) = B^{\star\star}(Z, N)$ holds if and only if $\Delta_A(Z + N) = 0$. Finally, for any finite set $\mathcal{B} \subset \mathbb{N}$, linearity of finite summation in $R$ yields
$$
\sum_{m \in \mathcal{B}}
  \Bigl(|\mathcal{B}|\,S_{\mathrm{raw}}(m) - \sum_{k \in \mathcal{B}} S_{\mathrm{raw}}(k)\Bigr)
  \;=\;
  |\mathcal{B}|\sum_{m \in \mathcal{B}} S_{\mathrm{raw}}(m)
  - |\mathcal{B}|\sum_{k \in \mathcal{B}} S_{\mathrm{raw}}(k)
  \;=\;
  0,
$$
completing the proof.
