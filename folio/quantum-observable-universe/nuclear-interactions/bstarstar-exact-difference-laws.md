Let $R$ be a commutative ring, and let an orthogonal five-channel nuclear binding functional on $(Z, N) \in \mathbb{N} \times \mathbb{N}$ with mass number $A := Z + N$ and even-occupancy flags $p_Z := (Z \bmod 2 = 0)$, $p_N := (N \bmod 2 = 0)$ be given by
$$
B^{\star\star}(Z, N)
  \;:=\;
  B_{\mathrm{bulk}}(A)
  + B_{\mathrm{sym}}(Z, N)
  + \Delta B_{\mathrm{shell}}(Z, N)
  + \Delta B_{\mathrm{pair}}(A, p_Z, p_N)
  - E_{\mathrm{Coul}}(Z, A),
$$
where the components $B_{\mathrm{bulk}} : \mathbb{N} \to R$, $B_{\mathrm{sym}}, \Delta B_{\mathrm{shell}}, E_{\mathrm{Coul}} : \mathbb{N} \times \mathbb{N} \to R$, and $\Delta B_{\mathrm{pair}} : \mathbb{N} \times \{\mathrm{true}, \mathrm{false}\}^2 \to R$ satisfy charge symmetry $B_{\mathrm{sym}}(Z, N) = B_{\mathrm{sym}}(N, Z)$ and $\Delta B_{\mathrm{shell}}(Z, N) = \Delta B_{\mathrm{shell}}(N, Z)$ [cite:wigner1937,danielewicz-lee2009], Kramers parity symmetry $\Delta B_{\mathrm{pair}}(A, b_1, b_2) = \Delta B_{\mathrm{pair}}(A, b_2, b_1)$, and odd-$A$ vanishing $\Delta B_{\mathrm{pair}}(A, b, \neg b) = 0$ for all $A, Z, N \in \mathbb{N}$ and $b, b_1, b_2 \in \{\mathrm{true}, \mathrm{false}\}$. Then the following exact finite-difference identities hold.

1. **Mirror-nuclei Coulomb isolation.** For every pair $(Z, N) \in \mathbb{N}^2$, all four strong, shell, and pairing channels cancel identically under $(Z, N) \leftrightarrow (N, Z)$ [cite:nolen-schiffer1969]:
   $$
   B^{\star\star}(Z, N) - B^{\star\star}(N, Z)
     \;=\;
     E_{\mathrm{Coul}}(N, Z + N) - E_{\mathrm{Coul}}(Z, Z + N).
   $$
   In particular, on any isospin-$1/2$ mirror doublet $(Z, Z + 1)$ of mass number $A = 2Z + 1$ whose Coulomb channel obeys the cleared uniform site-pair relation $A(A - 1)\,E_{\mathrm{Coul}}(Z', A) = Z'(Z' - 1)\,S_A$ for $Z' \in \{Z, Z + 1\}$, the cleared mirror displacement equals $A(A - 1)\bigl(B^{\star\star}(Z, Z + 1) - B^{\star\star}(Z + 1, Z)\bigr) = 2 Z\,S_A$.

2. **Isobaric $\beta^-$ bulk cancellation and odd-$A$ pairing vanishing.** Across every isobaric $\beta^-$ step $(Z, N + 1) \to (Z + 1, N)$ at fixed mass number $A = Z + N + 1$, the bulk channel $B_{\mathrm{bulk}}(A)$ cancels identically:
   $$
   \begin{aligned}
   B^{\star\star}(Z + 1, N) - B^{\star\star}(Z, N + 1)
     &\;=\;
     \bigl(B_{\mathrm{sym}}(Z + 1, N) - B_{\mathrm{sym}}(Z, N + 1)\bigr)
     + \bigl(\Delta B_{\mathrm{shell}}(Z + 1, N) - \Delta B_{\mathrm{shell}}(Z, N + 1)\bigr) \\
     &\quad\;+ \bigl(\Delta B_{\mathrm{pair}}(A, p_{Z + 1}, p_N) - \Delta B_{\mathrm{pair}}(A, p_Z, p_{N + 1})\bigr)
     - \bigl(E_{\mathrm{Coul}}(Z + 1, A) - E_{\mathrm{Coul}}(Z, A)\bigr).
   \end{aligned}
   $$
   Whenever $p_N = p_Z$ (so $A = Z + N + 1$ is odd), the pairing channel vanishes at both endpoints and drops out of $B^{\star\star}(Z + 1, N) - B^{\star\star}(Z, N + 1)$ completely.

3. **Alpha-decay Kramers parity invariance, smooth pairing-envelope bound, and doubly-magic cliff jump.** Along every $\alpha$-step $(Z + 2, N + 2) \to (Z, N)$ [ref:thm:radial-star-self-consistent-qalpha-and-prolate-wkb], the parity flags satisfy $p_{Z + 2} = p_Z$ and $p_{N + 2} = p_N$:
   - Whenever $p_N = \neg p_Z$ (odd-$A$ chains), $\Delta B_{\mathrm{pair}}$ vanishes at both $(Z + 2, N + 2)$ and $(Z, N)$, yielding
     $$
     \begin{aligned}
     B^{\star\star}(Z + 2, N + 2) - B^{\star\star}(Z, N)
       &\;=\;
       \bigl(B_{\mathrm{bulk}}(A + 4) - B_{\mathrm{bulk}}(A)\bigr)
       + \bigl(B_{\mathrm{sym}}(Z + 2, N + 2) - B_{\mathrm{sym}}(Z, N)\bigr) \\
       &\quad\;+ \bigl(\Delta B_{\mathrm{shell}}(Z + 2, N + 2) - \Delta B_{\mathrm{shell}}(Z, N)\bigr)
       - \bigl(E_{\mathrm{Coul}}(Z + 2, A + 4) - E_{\mathrm{Coul}}(Z, A)\bigr).
     \end{aligned}
     $$
   - Over any strict linearly ordered commutative ring $K$, if $\Delta B_{\mathrm{pair}}(M, \mathrm{true}, \mathrm{true}) = \delta(M)$ and $\Delta B_{\mathrm{pair}}(M, \mathrm{false}, \mathrm{false}) = -\delta(M)$ satisfy $0 \le \delta(A) - \delta(A + 4) \le \varepsilon$, then for every $(Z, N) \in \mathbb{N}^2$ the $\alpha$-step pairing residual $\Delta_\alpha B_{\mathrm{pair}} := \Delta B_{\mathrm{pair}}(A + 4, p_{Z + 2}, p_{N + 2}) - \Delta B_{\mathrm{pair}}(A, p_Z, p_N)$ obeys $-\varepsilon \le \Delta_\alpha B_{\mathrm{pair}} \le \varepsilon$.
   - Over any commutative ring $R$, for any separable spin--orbit shell profile $\Delta B_{\mathrm{shell}}(Z, N) = s_Z(Z) + s_N(N)$ [cite:mayer1949,haxel-jensen-suess1949] satisfying pre-closure slopes $s_Z(Z_m) - s_Z(Z_m - 2) = S_Z - m_Z$, $s_N(N_m) - s_N(N_m - 2) = S_N - m_N$ and post-closure drops $s_Z(Z_m + 2) - s_Z(Z_m) = -S_Z - m_Z$, $s_N(N_m + 2) - s_N(N_m) = -S_N - m_N$ across a doubly-magic closure $(Z_m, N_m)$, the shell second difference across the closure equals
     $$
     \bigl((s_Z(Z_m) + s_N(N_m)) - (s_Z(Z_m + 2) + s_N(N_m + 2))\bigr)
       - \bigl((s_Z(Z_m - 2) + s_N(N_m - 2)) - (s_Z(Z_m) + s_N(N_m))\bigr)
       \;=\;
       2\,(S_Z + S_N).
     $$

4. **Pure-$A$ channel invariance, single-bulk uniqueness, and cleared Strutinsky zero-mean band sum.** For every pure mass-number channel $\Delta_A : \mathbb{N} \to R$, replacing $B_{\mathrm{bulk}}(A)$ by $B'_{\mathrm{bulk}}(A) := B_{\mathrm{bulk}}(A) + \Delta_A(A)$ defines an orthogonal five-channel functional $B^{\prime\star\star}$ whose mirror differences $B^{\prime\star\star}(Z, N) - B^{\prime\star\star}(N, Z)$ and isobaric $\beta^-$ differences $B^{\prime\star\star}(Z + 1, N) - B^{\prime\star\star}(Z, N + 1)$ coincide identically with those of $B^{\star\star}$, whereas $B^{\prime\star\star}(Z, N) = B^{\star\star}(Z, N)$ holds if and only if $\Delta_A(Z + N) = 0$. Furthermore, for every finite shell band $\mathcal{B} \subset \mathbb{N}$ and raw cumulative profile $S_{\mathrm{raw}} : \mathbb{N} \to R$, the cleared band-centred shell profile [cite:strutinsky1967] sums identically to zero across $\mathcal{B}$:
   $$
   \sum_{m \in \mathcal{B}}
     \Bigl(|\mathcal{B}|\,S_{\mathrm{raw}}(m) - \sum_{k \in \mathcal{B}} S_{\mathrm{raw}}(k)\Bigr)
     \;=\;
     0.
   $$
