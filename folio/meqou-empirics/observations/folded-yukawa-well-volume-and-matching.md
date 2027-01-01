*Fold a uniform ball of radius $\rho$ with a Yukawa kernel of range $a$, normalised to total weight one. Put $x = \rho/a$ and $u = r/a$, and let $f(u)$ be the resulting profile. It satisfies*

$$
  2u f(u) = 2u - (1 + x)e^{-x}(e^u - e^{-u}) \quad (u \leq x), \qquad
  2u f(u) = \bigl((x - 1)e^x + (x + 1)e^{-x}\bigr)e^{-u} \quad (u \geq x).
$$

1. *At $u = x$ the two expressions agree, and so do their first derivatives. With $L = \frac{d^2}{du^2} - 1$, the value of $L(2uf)$ jumps by $2x$ from inside to outside.*
2. *$3\int_0^\infty 2u^2 f(u)\,du = 2x^3$, the value for the unfolded ball.*
3. *If $x > 0$, then $0 < f(0) < 1$, where $f(0) = 1 - (1 + x)e^{-x}$.*
4. *The mean square radius is $\frac35\rho^2 + 6a^2$. The excess over the ball is four times smaller for range $a/2$ than for range $a$.*

This is the profile of the well in [the shell-term conjecture](#conj:folded-yukawa-shell-term). Folding makes its surface diffuse and leaves the volume of $f$ unchanged. If the depth of the well is prescribed at the centre, the well is $f/f(0)$, and its volume is larger than that of the ball by the factor $1/f(0)$, which tends to $1$ for large $x$ by item 3. Item 4 measures what the choice of a pair of strands, with range $\bar\lambda_\pi/2$, does compared with one strand, with range $\bar\lambda_\pi$.

*The smoothing.* The same conjecture subtracts a Strutinsky average \cite{strutinsky1967}. A standard choice, used in the computation for the conjecture, averages with the weight $\pi^{-1/2}e^{-u^2}$ times the polynomial $\frac{15}{8} - \frac52u^2 + \frac12u^4$. It integrates $1$ to $1$ and $u^2$ and $u^4$ to $0$, and $u^6$ to $\frac{15}{8}$. It therefore leaves every polynomial level density of degree at most five unchanged, and not every one of degree six (`strutinsky_laguerre2_moment_exactness_and_sharpness`).

> **Scope.** The proposition concerns the shape of the well only. The Yukawa range, the depth and the single shared well are premises of the conjecture, and so is the spin–orbit coupling $C = -(q - 1)$, which for $q > 1$ is negative and grows in size with $q$. If the shell energy $\delta B$ is added to a placement energy that already contains it, it is counted twice, which is why the conjecture uses radial placement.
