The proof has three steps, and each uses only that the standard part is a ring homomorphism on the [finite surreals](#rem:valuation-ring-finite-surreals).

*Step 1: polynomials.* The point $1 + \varepsilon$ is finite with standard part $1$. A real polynomial is built from sums and products, which the standard part respects on finite elements, so $f(1 + \varepsilon)$ is finite and $\mathrm{st}\, f(1+\varepsilon) = f(1)$ for every $f \in \mathbb{R}[q]$. This applies to $p$ and to $d$.

*Step 2: the quotient is finite.* By step 1, $d(1+\varepsilon)$ has standard part $d(1) \neq 0$. A finite element whose standard part is not zero is bounded away from zero by a positive real, so its inverse is finite. In particular $d(1+\varepsilon) \neq 0$, and $x = d(1+\varepsilon)^{-1}\, p(1+\varepsilon)$ is a product of two finite elements, hence finite. This is the step that uses $d(1) \neq 0$: at a pole the inverse is infinite and the statement fails.

*Step 3: take standard parts.* Both factors of $d(1+\varepsilon)\,x$ are finite, so the standard part of the product is the product of the standard parts. Applying it to $d(1+\varepsilon)\,x = p(1+\varepsilon)$ and using step 1 on each side gives $d(1)\,\mathrm{st}(x) = p(1)$.
