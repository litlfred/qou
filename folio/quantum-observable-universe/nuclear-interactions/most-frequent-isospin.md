*For integers $b, t \ge 0$ and $n = 2b + t$ let*
$$
  f_n(T) = \binom{n}{b}\,\frac{t+1}{b+t+1}, \qquad T = \tfrac{t}{2},
$$
*be the number of standard tableaux of the shape $(b+t, b)$. For $b \ge 1$,*
$$
  f_n(T+1)\,(t+1)(b+t+2) = f_n(T)\,b\,(t+3), \qquad\text{and}\qquad f_n(T+1) > f_n(T) \iff (2T+2)^2 < n + 2 .
$$

The number $f_n(T)$ says how often the isospin $T$ occurs in $(\mathbb{C}^2)^{\otimes n}$, that is, among $n$ nucleons when only their isospin is counted, and not their positions, their spins or the Pauli principle. It is the ballot number $\binom{n}{b} - \binom{n}{b-1}$ of [the count of two-row blocks](#prop:level-3a-two-row-isobaric-parabola). Each occurrence contains exactly one state for each allowed value of $T_z = (N - Z)/2$, up to the choice of sign. So among the states of this space with given $N$ and $Z$, $f_n(T)$ is the number of states of isospin $T$, for every $T \ge |T_z|$ with $T \le n/2$ and $n/2 - T$ an integer.

By the criterion $f_n(T)$ rises with $T$ as long as $2T + 2 < \sqrt{n+2}$ and does not rise after that. The most frequent isospin is therefore above the lowest one exactly if $(|N - Z| + 2)^2 < n + 2$. For $N = Z$ and $n > 2$ this count always has more states with $T = 1$ than with $T = 0$. The lowest isospin $T = |T_z|$, which is the usual one in the ground state of a nucleus, is then not explained by this count. Two things that are left out here can prefer it. One is the Pauli principle in a finite shell, which changes the numbers. The other is an energy that rises with $T(T+1)$, as the scalar of [the full twist](#prop:full-twist-two-row-isospin) does for $q > 1$. The proposition does not derive such an energy.
