The idea is to turn the Markov axioms at level $3$ into a small system of polynomial equations for the weights and the parameter. A cyclic functional on $H_3$ is just a choice of one weight per irreducible character, so the axioms M1 and M3, evaluated on three representative braids, become three equations in four unknowns. The fibre then supplies two more facts, one vanishing weight and one nonvanishing weight, and with them the system has exactly one admissible solution, the Jones parameter $z = q^{3}/(q^{2}+1)$.

Throughout, $R$ is a field containing $\mathbb{Q}(q)$ and $q$ is
generic: no quantum integer
$[k]_q = (q^k - q^{-k})/(q - q^{-1})$ vanishes for $k \geq 1$. (Because $z = q^{3}/(q^{2}+1)$ is rational in $q$, nothing below requires adjoining a square root of $q$ or leaving
$\mathbb{Q}(q)$.) Write
$z$ for the Markov parameter of the framework normalisation
$\mathrm{tr}_M(\sigma_i) = z$, left undetermined
here because Step 2 derives it rather than stipulating it, and a
*Markov trace* means a compatible family of linear functionals
$\tau \colon H_n(R, q) \to R$, one for each level $n$ of the tower
$H_1 \subset H_2 \subset \cdots$, satisfying

1. **(M1, normalisation)** $\tau(1) = 1$;
2. **(M2, cyclicity)** $\tau(xy) = \tau(yx)$;
3. **(M3, Markov peel)** $\tau(x \sigma_{n-1}) = z \cdot \tau(x)$ for
   all $x \in H_{n-1}(R, q)$.

**Step 1: trace functionals on a split semisimple algebra.**
At generic $q$ the Iwahori–Hecke algebra is split semisimple, with
Wedderburn–Artin decomposition

$$
  H_n(R, q) \;\cong\; \bigoplus_{\lambda \vdash n} M_{d_\lambda}(R),
$$

one matrix block per partition $\lambda \vdash n$, where $d_\lambda$
is the number of standard Young tableaux of shape $\lambda$ (Wenzl
\cite{wenzl1988}). The irreducible characters
$\chi_\lambda$ form a basis of the space of cyclic functionals on a
split semisimple algebra, so every functional $\tau$ satisfying M2
admits a unique expansion

$$
  \tau \;=\; \sum_{\lambda \vdash n} w_\lambda \, \chi_\lambda,
  \qquad w_\lambda \in R.
$$

Only M2 is used here: it is what lets $\tau$ be read through its weights. M1 and M3 enter in Step 2.

**Step 2: the parameter and the weights.**
The framework does not get to choose $z$: it is forced by the mass
fibre. Write $y_\lambda$ for the
level-$3$ weights $w_\lambda$ of Step 1. Expanding
$\tau = \sum_{\lambda \vdash 3} y_\lambda \chi^\lambda$ against the
$H_3(q)$ $q$-character table on the class representatives
$1$, $\sigma_0$, $\sigma_0\sigma_1$ turns M1 and M3 into three
polynomial equations in $(y_{(3)}, y_{(2,1)}, y_{(1^3)}, z)$,

$$
  y_{(3)} + 2 y_{(2,1)} + y_{(1^3)} \;=\; 1,
$$

$$
  q \, y_{(3)} + (q - q^{-1}) \, y_{(2,1)} - q^{-1} y_{(1^3)} \;=\; z,
$$

$$
  q^{2} y_{(3)} - y_{(2,1)} + q^{-2} y_{(1^3)} \;=\; z^{2}.
$$

Adjoin the row cap $y_{(1^3)} = 0$ (the fibre is two-dimensional, so
the alternating channel is absent from $V^{\otimes 3}$) and
faithfulness $y_{(2,1)} \neq 0$ (a channel the fibre supplies is
genuinely carried). Eliminating gives $y_{(3)} = 1 - 2 y_{(2,1)}$,
then $z = q - [2]_q \, y_{(2,1)}$, then
$y_{(2,1)} \bigl([2]_q^{2} y_{(2,1)}\bigr) = y_{(2,1)}$; cancelling
the nonzero $y_{(2,1)}$, which is the one place faithfulness is used and
the step that removes the spurious branch, yields

$$
  [2]_q^{2} \, y_{(2,1)} \;=\; 1,
  \qquad
  y_{(3)} \;=\; 1 - 2 y_{(2,1)},
  \qquad
  z \, [2]_q \;=\; q^{2},
$$

that is, $y = \bigl([4]_q/[2]_q^{3}, \ 1/[2]_q^{2}, \ 0\bigr)$ and
$z = q^{3}/(q^{2}+1)$. Without faithfulness the
system also admits $y = (1, 0, 0)$ at $z = q$. This is the trivial
character, which annihilates the two-row block as well and gives
$z [2]_q = q^{2}+1$, so the hypothesis is load-bearing and its
omission makes the conclusion false rather than unprovable.

Level $3$ is the first level at which this argument can run: at
$n \leq 2$ the row cap is vacuous, and M1 together with M3 leaves one
free parameter, so $z$ is genuinely undetermined there. $\blacksquare$
