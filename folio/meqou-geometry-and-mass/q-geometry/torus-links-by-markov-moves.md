The torus link $T(r, s)$ winds $r$ times around a torus in one direction and $s$ times in the other. If we exchange the two directions, we get $T(s, r)$. So the two links are the same. As closed braids they look different, because one has $r$ strands and the other has $s$. Here we connect the two braids by algebra alone.

*Notation.* Let $B_m$ be the braid group on $m \ge 1$ strands, with generators $\sigma_1, \dots, \sigma_{m-1}$. Let $\gamma_m = \sigma_1 \sigma_2 \cdots \sigma_{m-1}$, which is $1$ for $m = 1$. For $r, s \ge 1$ the closure of $\gamma_r^{\,s}$ is $T(r, s)$. The *Markov moves* are the conjugations in one $B_m$, and the stabilisations $\beta \leftrightarrow \beta\,\sigma_m^{\pm 1}$ between $B_m$ and $B_{m+1}$.

*Let $r, s \ge 1$. Then the braid $\gamma_r^{\,s}$ on $r$ strands and the braid $\gamma_s^{\,r}$ on $s$ strands are connected by Markov moves.*

So every function of braids that the Markov moves do not change has the same value at both braids. By the easy half of [Markov's theorem](#meqou-foundations:prop:markov-theorem) the closures are the same link.

*The number of moves.* Let $r \le s$. The proof starts with $\gamma_s^{\,r}$. It removes $s - r$ strands by $s - r$ inverse stabilisations, all with the sign $+$. The other moves are conjugations. So for a functional that is only multiplied by a constant at a stabilisation, we can follow the constant. Take a tower of algebras with elements $\sigma_1, \sigma_2, \dots$ that satisfy the braid relations, and write a braid also for its image. Let $\mathrm{tr}$ be a linear functional on the tower with $\mathrm{tr}(xy) = \mathrm{tr}(yx)$, and with $\mathrm{tr}(x\,\sigma_m) = \kappa\,\mathrm{tr}(x)$ for $x$ on $m$ strands. Then
$$
  \mathrm{tr}(\gamma_s^{\,r}) = \kappa^{\,s - r}\; \mathrm{tr}(\gamma_r^{\,s}) .
$$
For the trace of the Jones polynomial $\kappa = q^3/(q^2 + 1) = q^2/[2]$. So the sum in [the formula for torus links](#prop:torus-link-jones-polynomial) satisfies $[2]^{\,s}\,\mathrm{tr}(\gamma_s^{\,r}) = q^{2(s - r)}\, [2]^{\,r}\,\mathrm{tr}(\gamma_r^{\,s})$.

*Example.* Let $r = 2$ and $s = 3$. In $B_3$ we have $\gamma_3^{\,2} = \sigma_1 \sigma_2 \sigma_1 \sigma_2 = \sigma_1 \sigma_1 \sigma_2 \sigma_1$, which is conjugate to $\sigma_1^3\,\sigma_2$. One inverse stabilisation leads to $\sigma_1^3 = \gamma_2^{\,3}$. This is the trefoil.

**Earlier work.** The equality $T(r, s) = T(s, r)$ is classical. Birman and Kofman extend it to all Lorenz links \cite[Corollary 4]{birman-kofman2009}. They use the symmetry of the Lorenz template. Their Lemma 1 goes from a Lorenz braid on $r + s$ strands to a torus braid, by moves that each remove one strand. With the symmetry this already connects the two torus braids by Markov moves. The chain in our proof never has more than $\max(r, s)$ strands. We did not find it in this form in the literature, but each of its steps is standard.
