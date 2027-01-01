Let $\beta$ be an $n$-strand state of the [gauge action groupoid](#def:gauge-action-groupoid). A **:defterm[per-strand framing datum]{#per-strand-framing-datum}** on $\beta$ is a function

$$
  t \colon \{0, \dots, n - 1\} \longrightarrow \mathbb{Z}
$$

assigning to each strand an integer framing twist $t_i$, together with its **total twist** $T(t) = \sum_{i=0}^{n-1} t_i \in \mathbb{Z}$, its unordered **twist multiset** $\{t_0, \dots, t_{n-1}\}$, and its bar-conjugate datum $\bar t_i = -t_i$. The pair $(\beta, t)$ is a *framed state*: $t$ is an independent integer label attached alongside the [writhe character](#def:writhe-character) $w(\beta)$, not the intrinsic categorical ribbon twist already fixed by the braiding \cite{habiro2000, bilson-thompson2005, bilsonthompson2007, baez-huerta2010}.
