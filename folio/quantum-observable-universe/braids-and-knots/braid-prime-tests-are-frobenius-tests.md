*Let $f(x) = x^2 - 7x + 8$, of discriminant $17$, and let $N$ be an odd integer prime to $2 \cdot 17$.*

1. *(Frobenius pseudoprimes.) For $N = 5461 = 43 \cdot 127$ and $N = 8321 = 53 \cdot 157$, the Jacobi symbol $(17/N)$ equals $+1$, and*
   $$
   x^{N-1} = 1 \quad \text{in } (\mathbb{Z}/N)[x]/(f), \qquad 2^{N-1} \equiv 1 \pmod N .
   $$
   *So both composites pass the Frobenius test for $f$ and the base-$2$ Fermat test. The same holds for every integer $2 \times 2$ matrix $M$ with characteristic polynomial $f$: $M^{N-1} \equiv I \pmod N$.*

2. *(Equal length does not give equal closure.) The Stern–Brocot words of $37/10 = [3; 1, 2, 3]$ and $41/24 = [1; 1, 2, 2, 3]$, read as the braids $\sigma_1^{3}\sigma_2^{-1}\sigma_1^{2}\sigma_2^{-3}$ and $\sigma_1\sigma_2^{-1}\sigma_1^{2}\sigma_2^{-2}\sigma_1^{3}$ in $B_3$, both have length $9$ (the sum of the partial quotients), but their images under the representation $B_3 \to \mathrm{SL}_2(\mathbb{Z})$, $\sigma_1 \mapsto \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$, $\sigma_2 \mapsto \begin{pmatrix} 1 & 0 \\ -1 & 1 \end{pmatrix}$, have traces $40$ and $36$. The two braids are therefore not conjugate in $B_3$.*

**Proof.** Part (1) is a pair of finite computations joined by one algebraic step, and part (2) is a computation joined to the fact that a trace cannot tell conjugate matrices apart.

*The Jacobi symbol.* The integer $17$ is a square modulo each prime factor: $19^2 \equiv 17 \pmod{43}$, $12^2 \equiv 17 \pmod{127}$, $21^2 \equiv 17 \pmod{53}$, $71^2 \equiv 17 \pmod{157}$. The Jacobi symbol is the product of the Legendre symbols over the prime factors, so $(17/N) = (+1)(+1) = +1$ in both cases; the formal proof evaluates Mathlib's Jacobi symbol directly. Both $N$ are odd and prime to $17$.

*The Frobenius condition.* In $(\mathbb{Z}/N)[x]/(f)$ every element is $a + bx$, and multiplication by $x$ sends $a + bx$ to $-8b + (a + 7b)x$, because $x^2 = 7x - 8$. Iterating this map $N - 1$ times from $1$ is an exact computation modulo $N$, which the Lean kernel carries out and finds to end at $1$. The base-$2$ Fermat test $2^{N-1} \bmod N = 1$ is a kernel computation of the same kind.

*From the polynomial to every matrix.* Let $M$ be an integer $2\times 2$ matrix of trace $7$ and determinant $8$, and $A$ its reduction modulo $N$. The Cayley–Hamilton theorem for $2 \times 2$ matrices, $A^2 = (\operatorname{tr}A)A - (\det A)I$, gives $A^2 = 7A - 8I$. So $A$ obeys the same rule as $x$, and by induction on $e$, $A^e = u_e I + v_e A$ where $u_e + v_e x$ is $x^e$ in $(\mathbb{Z}/N)[x]/(f)$: each step multiplies by $A$ and rewrites $A^2$ exactly as multiplication by $x$ rewrites $x^2$. At $e = N - 1$ the coordinates are $(1, 0)$, so $A^{N-1} = I$.

*Part (2).* Multiplying out the images of the two braids gives $\begin{pmatrix} 37 & 11 \\ 10 & 3 \end{pmatrix}$ and $\begin{pmatrix} 12 & 41 \\ 7 & 24 \end{pmatrix}$, of traces $40$ and $36$. If $c\,\beta\,c^{-1} = \beta'$ in $B_3$, applying the representation gives $C B C^{-1} = B'$ in $\mathrm{SL}_2(\mathbb{Z})$, and $\operatorname{tr}(CBC^{-1}) = \operatorname{tr}(C^{-1}CB) = \operatorname{tr}B$ by cyclicity of the trace. Since $40 \neq 36$, no such $c$ exists. $\square$
