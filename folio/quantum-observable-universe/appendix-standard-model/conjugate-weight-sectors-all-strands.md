*Let $K$ be a commutative ring, $q \in K^\times$, $q' = q^{-1}$, $\delta = q + q'$. Let $\rho$ be the representation of $\mathrm{TL}_{N}(\delta)$ on functions of configurations $\tau \colon \{1, \dots, N\} \to \{0, 1\}$ in which $e_i$ acts on sites $i, i+1$ by $\begin{pmatrix} q & -1 \\ -1 & q' \end{pmatrix}$ on $|01\rangle, |10\rangle$ and by $0$ on $|00\rangle, |11\rangle$, so a crossing $q - e_i$ acts there by $\begin{pmatrix} 0 & 1 \\ 1 & q - q' \end{pmatrix}$. For an operator $F$ put $S_k(F) = \sum_{\#\{t:\tau_t = 1\} = k} \mathrm{wt}(\tau)\, F_{\tau\tau}$ with $\mathrm{wt}(\tau) = \prod_t g(\tau_t)$, $g(0) = q$, $g(1) = q'$. Then for every $x \in \mathrm{TL}_N(\delta)$ and $0 \le k \le N$,*

$$
S_k(\rho(x)) = q'^{\,2N}\, q^{4(N - k)}\, S_{N - k}(\rho(x)).
$$

In the weight $w = \#0 - \#1 = N - 2k$ this is $S_w = q^{2w} S_{-w}$, for every braid word, since each crossing is $q - e_i$.
