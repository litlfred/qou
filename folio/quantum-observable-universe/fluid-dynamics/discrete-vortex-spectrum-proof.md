The $q$-Casimir element commutes with $F$, so its value on a whole string $F^l w$ is fixed by its value on the top vector $w$, where the term $FE$ drops out and only $K$ is left to evaluate.

**Clearing the denominator.** Put $C = (q - q^{-1})^2 FE + qK + q^{-1}K^{-1}$. By definition the $q$-rotor satisfies

$$
  (q - q^{-1})^2 H_q = \frac{\hbar_q}{2I_q}\bigl(C - q - q^{-1}\bigr),
$$

so it is enough to know $C$ on the string.

**The top vector.** Since $Ew = 0$ and $K^{\pm1} w = q^{\pm 2j} w$, one gets $C w = (q^{2j+1} + q^{-2j-1})\, w$.

**The string.** $C$ commutes with $F$: moving $F$ past $FE$ produces $F(K - K^{-1})/(q - q^{-1})$, and this cancels the change of $qK + q^{-1}K^{-1}$, because $KF = q^{-2}FK$. Hence $C F^l w = F^l C w = (q^{2j+1} + q^{-2j-1})\, F^l w$ for every $l$.

**Factoring (item 1).** Multiplying out,

$$
  (q^{j} - q^{-j})(q^{j+1} - q^{-j-1}) = q^{2j+1} + q^{-2j-1} - q - q^{-1},
$$

because the two cross terms are $q^{j}q^{-j-1} = q^{-1}$ and $q^{-j}q^{j+1} = q$. The left side is $(q - q^{-1})^2 [j]_q[j+1]_q$. So $(q - q^{-1})^2$ times the difference of $H_q F^l w$ and $\frac{\hbar_q}{2I_q}[j]_q[j+1]_q F^l w$ is $0$, and since $q - q^{-1}$ is not a zero divisor the difference is $0$.

**Neighbouring levels (item 2).** The two levels share the factor $[j+1]_q$:

$$
  E_{j+1}^{(q)} - E_j^{(q)} = \frac{\hbar_q}{2I_q}\,[j+1]_q\bigl([j+2]_q - [j]_q\bigr).
$$

Now $q^{j+2} - q^{-j-2} - q^{j} + q^{-j} = (q - q^{-1})(q^{j+1} + q^{-j-1})$, so the bracket is $q^{j+1} + q^{-(j+1)}$. Multiplying by $q^{j+1} - q^{-(j+1)}$ gives the difference of squares $q^{2j+2} - q^{-2j-2}$, and therefore $[j+1]_q\,(q^{j+1} + q^{-(j+1)}) = [2j+2]_q$.
