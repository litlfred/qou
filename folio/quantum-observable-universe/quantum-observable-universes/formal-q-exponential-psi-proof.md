Write $\psi_n = (-q)^n/(q^2;q^2)_n$ and $\psi^{\ast}_n = q^{n^2}/(q^2;q^2)_n$ for the coefficients, and note $(q^2;q^2)_{n+1} = (q^2;q^2)_n\,(1-q^{2(n+1)})$. Every part reduces to a one-step recursion between neighbouring coefficients, and the hypothesis that $1-q^{2k}$ is a unit, or at least cancellable, is exactly what lets that recursion be solved.

*Part 1.* The map $f(x) \mapsto f(cx)$ is a ring endomorphism of $A[\![x]\!]$ that fixes constants. Comparing coefficients of $x^{n+1}$, the equation $f(q^2x) = (1+qx)f(x)$ reads
$$
  q^{2(n+1)} f_{n+1} = f_{n+1} + q f_n, \qquad\text{that is}\qquad (1-q^{2(n+1)})\, f_{n+1} = -q\, f_n ,
$$
while the constant terms agree automatically. For $f = \Psi_q$ this is $(1-q^{2(n+1)})\psi_{n+1} = (-q)^{n+1}/(q^2;q^2)_n = -q\,\psi_n$, so $\Psi_q$ is a solution. If $f$ and $g$ are two solutions with $f_0 = g_0$, their difference $d$ is a solution with $d_0 = 0$, and induction on $n$ gives $(1-q^{2(n+1)})\, d_{n+1} = -q\, d_n = 0$, hence $d_{n+1} = 0$ as soon as $1-q^{2(n+1)}$ is a non-zero-divisor. Since $c\,\Psi_q$ is a solution for every constant $c$ (the rescaling fixes $c$), a solution $f$ equals $f(0)\,\Psi_q$; conversely every $f(0)\Psi_q$ is a solution.

*Part 2.* The same coefficient comparison shows $(1+qx)\,\Psi_q^{\ast}(q^2x) = \Psi_q^{\ast}(x)$: at $x^{n+1}$ it asks $(1-q^{2(n+1)})\psi^{\ast}_{n+1} = q^{2n+1}\psi^{\ast}_n$, which holds because $(n+1)^2 = n^2 + 2n + 1$. Multiplying this by part 1, the product $P = \Psi_q\Psi_q^{\ast}$ satisfies $P(q^2x) = P(x)$, so $(q^{2(n+1)} - 1) P_{n+1} = 0$ and $P_{n+1} = 0$ for all $n$. With $P_0 = 1$ this gives $P = 1$.

*Part 3.* The first identity is proved by induction on $N$, the case $N = 0$ being trivial. Rescaling the difference equation by $q^{2N}$ turns $1+qx$ into $1 + q^{2N+1}x$, so
$$
  \Psi_q(q^{2N+2}x) = (1+q^{2N+1}x)\,\Psi_q(q^{2N}x) = (1+q^{2N+1}x)\,P_N(x)\,\Psi_q(x) = P_{N+1}(x)\,\Psi_q(x).
$$
For the congruence, multiply the first identity by $\Psi_q^{\ast}$ and use part 2: $P_N - \Psi_q^{\ast} = \bigl(\Psi_q(q^{2N}x) - 1\bigr)\Psi_q^{\ast}$. The coefficient of $x^n$ in $\Psi_q(q^{2N}x) - 1$ is $0$ for $n = 0$ and $q^{2Nn}\psi_n$ for $n \ge 1$, so this series is $q^{2N}$ times a series in $A[\![x]\!]$, and so is its product with $\Psi_q^{\ast}$. In $A = R[\![q]\!]$ every $1-q^{2k}$ has constant term $1$ and is a unit, so the hypothesis holds; there, a multiple of $q^{2N}$ has no monomial $q^m$ with $m < 2N$ in any $x$-coefficient, which is the stated agreement of coefficients.

*Part 4.* If $q$ is a unit, $1 - q^{-2k} = -q^{-2k}(1 - q^{2k})$ is again a unit, so $\Psi_{q^{-1}}$ is defined, and
$$
  (q^{-2};q^{-2})_n = (-1)^n q^{-n(n+1)}\,(q^2;q^2)_n .
$$
Hence the coefficient of $x^n$ in $\Psi_{q^{-1}}$ is $(-1)^n q^{-n} \big/ \bigl((-1)^n q^{-n(n+1)} (q^2;q^2)_n\bigr) = q^{n^2}/(q^2;q^2)_n = \psi^{\ast}_n$, and part 2 identifies $\Psi_q^{\ast}$ with $\Psi_q^{-1}$. The Lean proof runs the same computation as an induction on $n$, one factor at a time. For the second identity, $q^k - q^{-k} = -q^{-k}(1-q^{2k})$, so $\prod_{k \le n}(q^k - q^{-k}) = (-1)^n q^{-n(n+1)/2} (q^2;q^2)_n$, and multiplying by $\psi_n$ leaves $q^{n - n(n+1)/2} = q^{-n(n-1)/2}$.

*Part 5.* Let $\theta = x\,\tfrac{d}{dx}$; it multiplies the coefficient of $x^n$ by $n$. So $\theta$ commutes with every rescaling $f(x) \mapsto f(cx)$, and it is a derivation. Put $u = (\theta\Psi_q)\,\Psi_q^{\ast}$, the candidate for $\theta\Psi_q/\Psi_q$. Applying $\theta$ to the difference equation gives $(\theta\Psi_q)(q^2x) = qx\,\Psi_q(x) + (1+qx)\,(\theta\Psi_q)(x)$. Multiply by $(1+qx)\,\Psi_q^{\ast}(q^2x)$ and use $(1+qx)\Psi_q^{\ast}(q^2x) = \Psi_q^{\ast}(x)$ from part 2 together with $\Psi_q\Psi_q^{\ast} = 1$:
$$
  (1+qx)\,\bigl(u(q^2x) - u(x)\bigr) = qx .
$$
The series $v = u(q^2x) - u(x)$ has $v_0 = 0$, and the last equation gives $v_1 = q$ and $v_{n+2} = -q\,v_{n+1}$, so $v_n = -(-q)^n$ for $n \ge 1$. On the other hand $v_n = (q^{2n}-1)\,u_n$, and $u_0 = 0$ because $\theta\Psi_q$ has no constant term. Cancelling the unit $1-q^{2n}$ gives $u_n = (-q)^n/(1-q^{2n})$, so $u = L_q$ and $\theta\Psi_q = u\,\Psi_q = \Psi_q L_q$.

For uniqueness, apply $\theta$ to $\Psi_q\Psi_q^{\ast} = 1$: $\Psi_q\bigl(L_q\Psi_q^{\ast} + \theta\Psi_q^{\ast}\bigr) = 0$, and multiplying by $\Psi_q^{\ast}$ gives $\theta\Psi_q^{\ast} = -L_q\Psi_q^{\ast}$. If $f(0) = 1$ and $\theta f = f L_q$, then $\theta(f\Psi_q^{\ast}) = fL_q\Psi_q^{\ast} - fL_q\Psi_q^{\ast} = 0$, so $n$ times the coefficient of $x^n$ in $f\Psi_q^{\ast}$ is $0$. Without additive torsion that coefficient is $0$ for $n \ge 1$, so $f\Psi_q^{\ast} = 1$ and $f = f\Psi_q^{\ast}\Psi_q = \Psi_q$. The torsion hypothesis cannot simply be dropped: over $A = \mathbb{F}_p[\![q]\!]$ one has $\theta(x^p) = p\,x^p = 0$, so $\Psi_q\,(1 + x^p)$ is a second series with constant term $1$ and the same logarithmic derivative.
