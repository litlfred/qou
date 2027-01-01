> *General Volume 0 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-foundations:prop:hecke-one-dimensional-exchange-channels](#meqou-foundations:prop:hecke-one-dimensional-exchange-channels); here we record its Standard Model reading.

Let $R$ be an integral domain, $q \in R$ a unit and $n \ge 2$. The Hecke algebra $H_n(q)$ has generators $\sigma_1, \dots, \sigma_{n-1}$ with the braid relations and $\sigma_i^2 = (q - q^{-1})\,\sigma_i + 1$. At $q = 1$ the map $\sigma_i \mapsto s_i$ is an isomorphism $H_n(1) \cong R[S_n]$, by [the Kazhdan–Lusztig basis proposition](#prop:lusztig-canonical-basis-q-eq-1), where $s_i$ exchanges $i$ and $i+1$.

1. *$\sigma_i^2 = 1$ if and only if $q = q^{-1}$, that is, $q = 1$ or $q = -1$.*
2. *There are at most two algebra maps $H_n(q) \to R$, namely $\sigma_i \mapsto q$ for all $i$ and $\sigma_i \mapsto -q^{-1}$ for all $i$. Both exist.*
3. *At $q = 1$ the first is the trivial character of $S_n$, $w \mapsto 1$, and the second is the sign character, $w \mapsto \operatorname{sgn}(w)$.*
4. *Placing a braid on $m$ strands beside a braid on $n$ strands gives an algebra map $H_m(q) \otimes H_n(q) \to H_{m+n}(q)$. At $q = 1$ it is the map $R[S_m] \otimes R[S_n] \to R[S_{m+n}]$ given by the inclusion $S_m \times S_n \subset S_{m+n}$.*

**What this says about statistics.** For $q \neq \pm 1$ a double exchange is not the identity, so exchanging two strands remembers the braid. At $q = 1$ only the permutation is left, and a one-dimensional state space has two possibilities: every exchange acts by $+1$ (Bose) or every exchange acts by $-1$ (Fermi). They are the values at $q = 1$ of $q$ and $-q^{-1}$, the two roots of $x^2 = (q - q^{-1})\,x + 1$. [The Hecke sign channel](#meqou-annexes:prop:hecke-sign-channel-is-fermi) describes the pair states with the second root. Bose statistics began with the 1924 derivation of Planck's law by Satyendra Nath Bose, then Reader in physics at Dacca \cite{bose1924}.

**What it does not say.** For $n \ge 3$ the group $S_n$ also has irreducible representations of larger dimension, in which an exchange is not a sign. The proposition does not exclude them for particles, and it does not say which of the two signs a given particle has.
