Let $\iota$ be a finite state set equipped with a cost function $c \colon \iota \to \mathbb{R}$, linear observable vector $a \colon \iota \to \mathbb{R}^m$, and symmetric matrix observable $S \colon \iota \to \mathbb{R}^{k \times k}$ \cite{lasserre2001,laurent2003,simmons-duffin2015}.

Suppose a dual triple $(g, \mu, Y) \in \mathbb{R} \times \mathbb{R}_{\ge 0}^m \times \mathbb{R}^{k \times k}$ satisfies $Y \succeq 0$ (positive semidefinite) and

$$
  g + \sum_{i=1}^m \mu_i\, a(s)_i + \mathrm{tr}\bigl(Y\, S(s)\bigr) \;\le\; c(s)
  \qquad\text{for every } s \in \iota.
$$

Then for every primal mixture $w \colon \iota \to \mathbb{R}_{\ge 0}$ with $\sum_{s \in \iota} w(s) = 1$, $\sum_{s \in \iota} w(s)\, a(s)_i \ge 0$ for all $i$, and $\sum_{s \in \iota} w(s)\, S(s) \succeq 0$,

$$
  g \;\le\; \sum_{s \in \iota} w(s)\, c(s).
$$
