*Let $f(x) = x^2 - 7x + 8$, of discriminant $17$. For $N = 5461 = 43 \cdot 127$ and $N = 8321 = 53 \cdot 157$, $N$ is prime to $2 \cdot 17$, the Jacobi symbol $(17/N)$ equals $+1$, and*
$$
x^{N-1} = 1 \quad \text{in } (\mathbb{Z}/N)[x]/(f), \qquad 2^{N-1} \equiv 1 \pmod N .
$$
*So both composites pass the Frobenius test for $f$ and the base-$2$ Fermat test. The same holds for every root of $f$: if $A$ is an element of a $\mathbb{Z}/N$-algebra with $A^2 = 7A - 8$, then $A^{N-1} = 1$.*

What this says about braid tests in general is in [the interpretation remark](#rem:braid-prime-tests-interpretation); the specialisation to integer braid matrices, and two braids of equal length that are not conjugate, are :ref[prop:braid-prime-matrix-specialisation-and-b3-nonconjugacy].

**Proof.** The statement is a pair of finite computations joined by one algebraic step.

*The Jacobi symbol.* The integer $17$ is a square modulo each prime factor: $19^2 \equiv 17 \pmod{43}$, $12^2 \equiv 17 \pmod{127}$, $21^2 \equiv 17 \pmod{53}$, $71^2 \equiv 17 \pmod{157}$. The Jacobi symbol is the product of the Legendre symbols over the prime factors, so $(17/N) = (+1)(+1) = +1$ in both cases; the formal proof evaluates Mathlib's Jacobi symbol directly. Both $N$ are odd and prime to $17$.

*The Frobenius condition.* In $(\mathbb{Z}/N)[x]/(f)$ every element is $a + bx$, and multiplication by $x$ sends $a + bx$ to $-8b + (a + 7b)x$, because $x^2 = 7x - 8$. Computing $x^{N-1}$ in this ring is an exact computation modulo $N$, which the Lean kernel carries out (it computes $x^{(N-1)/2}$, already $1$, and squares it). The base-$2$ Fermat test $2^{N-1} \bmod N = 1$ is a kernel computation of the same kind.

*From the polynomial to every root.* Let $A$ be an element of a $\mathbb{Z}/N$-algebra with $A^2 = 7A - 8$. Then $A$ obeys the same rule as $x$, and by induction on $e$, $A^e = u_e + v_e A$, where $u_e + v_e x$ is $x^e$ in $(\mathbb{Z}/N)[x]/(f)$: each step multiplies by $A$ and rewrites $A^2$ exactly as multiplication by $x$ rewrites $x^2$. At $e = N - 1$ the coordinates are $(1, 0)$, so $A^{N-1} = 1$. $\square$
