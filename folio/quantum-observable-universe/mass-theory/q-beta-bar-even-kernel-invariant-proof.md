**Proof sketch.** The N=2 instance is the prototype. With $u = b \cdot \hbar_q^2$:

$$
1 \;-\; u^2
\;=\; 1 - (b \cdot \hbar_q^2)^2
\;=\; 1 - b^2 \cdot \hbar_q^4.
$$

This is a polynomial identity in any commutative ring containing $b$ and
$\hbar_q$. The factor $b^2(q) = [3]_q/[2]_q^2 = (q^4 + q^2 + 1)/(q^2 + 1)^2$
satisfies $b^2(q^{-1}) = b^2(q)$ exactly, because the symmetric
$q$-integers $[n]_q$ are invariant under $q \mapsto q^{-1}$. The factor
$\hbar_q^4$ is not: $\hbar_q(q^{-1}) = 1 - q = -q\,\hbar_q(q)$, so
$\hbar_q^4 \mapsto q^4 \hbar_q^4$ and the N=2 factor changes by
$b^2 \hbar_q^4 (q^4 - 1)$ under $q \mapsto q^{-1}$. Nor is it even in
$t = q - 1$: $\hbar_q = t - t^2 + O(t^3)$ gives
$\hbar_q^4 = t^4 - 4t^5 + O(t^6)$. The gap is therefore at the prototype
itself: the N=2 factor $1 - u^2$ is neither invariant under
$q \mapsto q^{-1}$ nor even in $t$, so it does not exhibit the bar-even
case of the criterion, and the equivalence with a clean integer-$u$
Taylor representation is not established by this computation.

## Contrast: α_EM template vs $\mathfrak{Q}_\beta$ trace-difference

| programme | kernel | bar-even? | scalar $c_k$ extraction |
|---|---|---|---|
| $\alpha_{\text{EM}}$ | $H(q) = [2]_q \cdot (1 - h^2 \alpha)$ | **yes** — $[2]_q = q + q^{-1}$ and $h^2 = (q - q^{-1})^2$ are manifest q-symmetric | **clean** |
| $\mathfrak{Q}_\beta$ | trace-difference $T_\beta$ on the operator level | **no** — archimedean trace mixes odd-in-$t$ content (closed operator-level framing) | **singular at $u = 0$** |

The bar-even discriminant explains the asymmetry structurally: $\alpha_{\text{EM}}$
admits a scalar Habiro element because its kernel is bar-even; $\mathfrak{Q}_\beta$ does
not, so its $c_k \ge 3$ requires the **operator-level grading**, which
remains open. $\blacksquare$
