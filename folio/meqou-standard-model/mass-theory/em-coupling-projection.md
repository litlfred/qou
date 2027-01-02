**Setup.**
The categorical structure is defined over the commutative ring

$$
  R \;=\; \mathbb{Z}\bigl[s^{\pm 1},\, (q - q^{-1})^{-1}\bigr], \qquad s^2 = q.
$$

Both sides of the cleared relation below lie in $R$. Under a ring map $\iota \colon R \to k$ to a commutative ring $k$ it becomes the equation $\iota([9]_q[10]_q)\,a = \iota(q^{-1})$ for the coupling $a \in k$, which has exactly one solution whenever $\iota([9]_q[10]_q)$ is a unit of $k$. The coupling $\alpha_{\mathrm{EM}}$ itself lies in the fraction field $\mathrm{Frac}(R)$, since $[9]_q[10]_q$ is not a unit of $R$.

Let $(\mathbf{C}, A, \tau)$ be the Descartes universe over $R$ with :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$. Let $T_{2,9}$ (crossing number $c_s = 9$) and $T_{3,5}$ (crossing number $c_w = 10$) be [the two torus knots of genus $4$](#meqou-geometry-and-mass:prop:torus-knot-generators). That the two torus knots of genus $4$ set the electromagnetic coupling is a choice, and it is proved free: the other premises hold as well with $7, 8$ or $2, 3$ in place of $9, 10$, and in $\mathrm{Frac}(R)$ these three pairs give three different couplings. The electromagnetic fine structure constant is taken to be $q^{-1}$ divided by the product of the $q$-integers of these two crossing numbers. The numerator $q^{-1}$ is an assumption too; it is not derived from the braiding:

$$
  \alpha_{\mathrm{EM}}(q)
  = 
  \frac{q^{-1}}{[c_s]_q \cdot [c_w]_q}
  = 
  \frac{q^{-1}}{[9]_q \cdot [10]_q}
$$

where $[n]_q = (q^n - q^{-n})/(q - q^{-1})$ is the $q$-integer.

A cleared-denominator relation avoids division outside the integral Laurent subring $\mathbb{Z}[q, q^{-1}] \subset R$:

$$
  [9]_q \cdot [10]_q \cdot \alpha_{\mathrm{EM}} \;=\; q^{-1}.
$$

**What is assumed.** Given $q$, the numerator $q^{-1}$ and the integers $9$ and $10$, the cleared relation fixes $\alpha_{\mathrm{EM}}$ whenever $[9]_q[10]_q$ is invertible. The axioms produce neither the numerator nor the two integers; all three are chosen. The numerator would be the square of the crossing on the singlet if the crossing had the values $s$ and $-s^{-1}$ and the singlet were a copy of $\emptystrand$ through the volume pairing. These two rules cannot both hold. Write the crossing as $a\,\mathrm{id} + b\,P$, where $P$ is the cup after the cap. Sliding a strand past the cap gives $ab = 1$, and the loop is $-(a^2 + a^{-2})$. So the crossing is $a$ on the symmetric part and $-a^{-3}$ on the singlet. The values $s$ and $-s^{-1}$ then need $s^2 = 1$, that is $q = 1$ ([the singlet remark](#meqou-geometry-and-mass:rem:two-strand-singlet-unit-trace)). If the sliding rule is kept and $q$ is the [aether deformation parameter](#meqou-foundations:def:aether-parameter), the square of the crossing on the singlet is $q^{-3}$ at the scale $r^2 q = 1$, where the determinant is trivial. The only other scale is $r^2 q = -1$, and there the square is $-q^{-3}$. Here $r$ is the factor by which the crossing differs from one with the values $q$ and $-q^{-1}$. At the first scale the same quotient gives $1/\alpha_{\mathrm{EM}} = q^{3}\,[9]_q\,[10]_q$, which is $168.57$ at $q_0$. The value $q\,[9]_q\,[10]_q$ is kept here as a chosen form, not a derived one.
