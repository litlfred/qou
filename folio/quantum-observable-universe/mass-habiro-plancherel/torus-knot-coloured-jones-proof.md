**Proof.** The braid $\beta_{p,t}$ is a root of a central braid: $\beta_{p,t}^{\,p} = (\Delta^2)^t$, where the full twist $\Delta^2 = (\sigma_1 \cdots \sigma_{p-1})^p$ turns all strands once around. The representation is decomposed over the field $\mathbb{Q}(u)$. A central element acts by a number on each irreducible summand, so $\beta_{p,t}$ acts there as an operator with a scalar $p$-th power, and the trace of such an operator is almost determined. What is left is a constant that can be read off at $u = 1$, where the braiding is the exchange of factors and the closed braid only counts vectors.

Let $V$ be the irreducible representation of dimension $N$, $d = N - 1$ its highest weight, and $C(c) = c(c+2)$.

*The full twist is a number on each summand.* Two strands turned once around each other act on a highest weight vector of weight $c$ in a product of representations with highest weights $a$ and $b$ by $u^{C(c) - C(a) - C(b)}$. The full twist of $p$ strands is made of such turns, by induction on $p$: turn the first $p - 1$ strands around each other, then turn them, as one cable, around the last strand. The numbers multiply and the intermediate weights cancel. So $\Delta^2$ acts on the highest weight vectors of weight $c$ in $V^{\otimes p}$ by $u^{C(c) - p\,C(d)}$.

*The trace on the highest weight vectors.* Let $M_c$ be the space of highest weight vectors of weight $c$ in $V^{\otimes p}$, and $B$ the action of $\beta_{p,t}$ on it. Then $B^p = u^{t(C(c) - pC(d))}$. Adjoin a $p$-th root $w$ of $u$. Every eigenvalue of $B$ is $w^{t(C(c) - pC(d))}$ times a $p$-th root of unity, so

$$
  \operatorname{tr}(B \mid M_c) \;=\; a_c\, w^{\,t(C(c) - p\,C(d))},
$$

where $a_c$ is a sum of $p$-th roots of unity, hence a constant. The left side is also the trace on the vectors of weight $c$ minus the trace on those of weight $c + 2$, because each irreducible summand contributes one vector to each of its weights. These two traces are Laurent polynomials in $u$, so $a_c$ is their difference at $u = 1$.

*Counting at $u = 1$.* There $\beta_{p,t}$ permutes the factors of $V^{\otimes p}$ by a power of a $p$-cycle, which is again a $p$-cycle because $t$ is prime to $p$. A basis vector $v_{i_1} \otimes \cdots \otimes v_{i_p}$ contributes to the trace only if it is fixed, that is, if all $i_k$ are equal. So the trace on the vectors of weight $c$ is the number $n_c$ of weights $y$ of $V$ with $py = c$. Hence $a_c = n_c - n_{c+2}$.

*Collecting.* The trace over the closed braid gives the summand of highest weight $c$ its quantum dimension $[c+1] = (u^{2(c+1)} - u^{-2(c+1)})/(u^2 - u^{-2})$. The closed diagram has $t(p-1)$ positive crossings, and the correction for its framing is $u^{-t(p-1)C(d)}$. Together with the factor $w^{-tpC(d)} = u^{-tC(d)}$ this is $u^{-ptC(d)} = u^{-pt(N^2-1)}$. So $(u^{2N} - u^{-2N})J_N$ is $u^{-pt(N^2-1)}$ times

$$
  \sum_{c \ge 0} (n_c - n_{c+2})\, w^{tC(c)} \bigl(u^{2(c+1)} - u^{-2(c+1)}\bigr).
$$

In the terms with $n_{c+2}$ put $c + 2 = py$: here $C(c) = py(py-2)$ and $c + 1 = py - 1$, which gives the term of $y > 0$ in the theorem. In the terms with $n_c$ put $c = -py$ with $y \le 0$: now $C(c) = py(py - 2)$ again and $c + 1 = -(py - 1)$, which gives the terms of $y \le 0$ with the same sign. The powers of $w$ are powers of $u$, because $py(py-2)/p = y(py-2)$. This proves formula 1.

*Morton's formula.* Take $p = s$ in formula 1 and complete the square: with $\kappa = -(s^2 + t^2)/(st)$,

$$
  t y(sy - 2) + 2 - 2sy = \frac{(sty - s - t)^2}{st} + \kappa, \qquad
  t y(sy - 2) + 2sy - 2 = \frac{(sty + s - t)^2}{st} + \kappa .
$$

Exchanging $s$ and $t$ does not change the first square, and it changes the second into its value at $-y$. The sum over all weights is therefore symmetric in $s$ and $t$, so the braids $\beta_{s,t}$ and $\beta_{t,s}$ have the same polynomials. Substituting $y = N - 1 - 2j$ and multiplying by $u^{2N}$ turns the exponents into $4e_1(j)$ and $4e_2(j)$, which is formula 2.

*The trefoil.* For $p = 2$ the exponent $t y(2y - 2)$ is the same at $y$ and at $1 - y$, while the bracket changes sign. The weights $N-1, N-3, \dots, 1-N$ pair up in this way with those of colour $N - 1$, and an induction on $N$ leaves one term for each $0 \le j \le N-1$, with alternating signs:

$$
  \bigl(u^{2N} - u^{-2N}\bigr) J_N(\sigma_1^t) = u^{-2t(N^2-1)} \sum_{j=0}^{N-1} (-1)^{N-1-j}\, u^{2tj(j+1)} \bigl(u^{2(2j+1)} - u^{-2(2j+1)}\bigr).
$$

For $t = 3$ the right side is the left side of part 1 of [the cyclotomic expansion of the trefoil](#prop:habiro-trefoil-cyclotomic-expansion). In $\mathbb{Z}[u^{\pm 1}]$ the factor $u^{2N} - u^{-2N}$ can be cancelled, which gives Habiro's sum, and evaluation at a unit gives item 3. $\square$
