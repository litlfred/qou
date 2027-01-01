A Markov trace treats the last generator as a scalar and does not see the order of two factors. The first property computes the trace of an ordered word one generator at a time, and the two together are the algebraic form of the two Markov moves. Markov's theorem then turns invariance under the moves into dependence on the link only.

**Part 1.** Let $x = X_0 \cdots X_{k-2}$. It involves only $\sigma_0, \dots, \sigma_{k-2}$, so $\sigma_{k-1}$ is a new generator for it, and the Markov property gives

$$
  \mathrm{tr}_M\bigl(x\,(a_{k-1}\sigma_{k-1} + b_{k-1})\bigr) = (z\,a_{k-1} + b_{k-1})\,\mathrm{tr}_M(x).
$$

Repeating this for $k - 1, k - 2, \dots, 0$ and using $\mathrm{tr}_M(1) = 1$ gives the product. A cyclic rotation of the word has the form $vu$, where $uv$ is the word itself, and $\mathrm{tr}_M(vu) = \mathrm{tr}_M(uv)$.

**Part 2.** Since $\rho$ respects products, $\rho(\gamma\beta\gamma^{-1}) = \rho(\gamma)\rho(\beta)\rho(\gamma)^{-1}$, and $\mathrm{tr}_M(uv) = \mathrm{tr}_M(vu)$ removes $\rho(\gamma)$.

**Part 3.** First, $\widehat{\mathrm{tr}}_M$ is unchanged by each Markov move.

- *Conjugation* changes neither $N$ nor $e$, and by part 2 it does not change the trace.
- *Positive stabilisation* $\beta \mapsto \beta\sigma_{N-1}$, from $B_N$ to $B_{N+1}$, multiplies the trace by $z = s^2$. It raises $N$ and $e$ by one, so $N - 1 + e$ grows by $2$ and $N - 1 - e$ stays the same. The normalising factor changes by $s^{-2}$, which cancels $z$.
- *Negative stabilisation* $\beta \mapsto \beta\sigma_{N-1}^{-1}$ multiplies the trace by $z_- = t^2$. It raises $N$ by one and lowers $e$ by one, so $N - 1 + e$ stays the same and $N - 1 - e$ grows by $2$. The normalising factor changes by $t^{-2}$, which cancels $z_-$.

This is why the exponents $N - 1 \pm e$ are used: each of them records one of the two stabilisations and ignores the other. For the Hecke tower the same computation is [the writhe-normalised Markov invariance](#prop:writhe-normalised-markov-invariance).

Now let two braids have closures of the same link type. By [Markov's theorem](#meqou-foundations:prop:markov-theorem) a finite sequence of these moves and their inverses leads from one to the other, so their normalised traces are equal. By [Alexander's theorem](#meqou-foundations:prop:alexander-theorem) every link type is the closure of some braid. So $F(\hat\beta) = \widehat{\mathrm{tr}}_M(\beta)$ defines $F$ on every link type, the value does not depend on the braid chosen, and no other function has these values. $\square$
