Existence of the convolution comes from both traces having invertible constant terms. Infinite support comes from a division that leaves a remainder.

**The quaternion trace.** The product is $\bigl((1 + hi)(1 + hj)\bigr)^3 = (1 + hi + hj + h^2k)^3$. Put $v = hi + hj + h^2k$. A purely imaginary quaternion squares to minus its norm, so $v^2 = -(2h^2 + h^4)$, which is a scalar. The real part of $(1+v)^3 = 1 + 3v + 3v^2 + v^3$ is therefore $1 + 3v^2 = 1 - 6h^2 - 3h^4$, and the trace is twice that.

**The Markov trace.** The constant term of $h^2 + 4$ is $4 = 2^2$, a unit of $R$, so $h^2 + 4$ is invertible in $R[[h]]$ and the relation has exactly one solution $M$. Subtracting $h^2 + 4$ from both sides of the relation gives
$$
  (h^2 + 4)(M - 1) = -h^4(3 + h^2),
$$
so $M - 1$ is divisible by $h^4$. This gives the coefficients $1$ at $h^0$ and $0$ at $h^2$.

**It is not a polynomial.** If $M$ were a polynomial, the defining relation would say that $h^2 + 4$ divides $4 + h^2 - 3h^4 - h^6$ in $R[h]$. Division gives
$$
  4 + h^2 - 3h^4 - h^6 = (h^2 + 4)(-h^4 + h^2 - 3) + 16 ,
$$
so $h^2 + 4$ would divide the constant $16$. That constant is nonzero, because $2$ is a unit and $R \neq 0$, and a monic polynomial of degree $2$ divides no nonzero constant.

**The convolution.** The constant term of $A$ is $2$, a unit, so $A$ is invertible in $R[[h]]$. The only $f$ with $f \cdot A = M$ is $f = M A^{-1}$. Comparing coefficients of $h^n$ gives the stated sums.

**Its kernel is infinite.** If $f$ were a polynomial, then $M = f \cdot A$ would be a product of two polynomials, hence a polynomial, which has just been excluded. So $f$ has infinitely many nonzero coefficients. $\square$
