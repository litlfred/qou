On $(0,1)$ the two sides agree by definition. Outside it, one functional equation of $\mathrm{Li}_2$ carries $x$ to a point $u$ of $(0,1)$: Landen's identity for $x < 0$ and inversion for $x > 1$. Each equation contains a squared logarithm, and the products $\tfrac12\log x\,\log(1-x)$ and $\tfrac12\log u\,\log(1-u)$ together cancel it.

*The interval $(0,1)$.* Both logarithms are real and the integral is the series $\sum_k x^k/k^2$, so the two sides are the same expression.

*Negative $x$.* Put $u = x/(x-1)$, which lies in $(0,1)$, and $a = \log|x|$, $b = \log(1-x)$. The real part of $\log x$ is $a$, while $\log u = a - b$ and $\log(1-u) = -b$. Landen's identity is $\mathrm{Li}_2(x) + \mathrm{Li}_2(u) = -\tfrac12 b^2$ \cite{lewin1981}. The right side at $x$ plus $L(u)$ is therefore
$$
-\tfrac12 b^2 + \tfrac12 ab - \tfrac12 (a-b)\,b = 0 ,
$$
so the right side at $x$ equals $-L(u)$, which is the definition of $L(x)$.

*The range $x > 1$.* Now $1 - x$ is negative and $\mathrm{Li}_2(x)$ is a value on the cut. The integral that defines it still converges, because its integrand has only a logarithmic singularity, at $s = 1/x$. Only real parts are needed. Put $a = \log x$ and $b = \log(x-1)$, the real part of $\log(1-x)$. For $u = 1/x$ we have $\log u = -a$ and $\log(1-u) = b - a$. The inversion identity on the cut is $\mathrm{Re}\,\mathrm{Li}_2(x) + \mathrm{Li}_2(u) = \tfrac{\pi^2}{3} - \tfrac12 a^2$ \cite{lewin1981}. The right side at $x$ plus $L(u)$ is
$$
\tfrac{\pi^2}{3} - \tfrac12 a^2 + \tfrac12 ab - \tfrac12 a\,(b-a) = \tfrac{\pi^2}{3} ,
$$
so the right side at $x$ equals $\tfrac{\pi^2}{3} - L(1/x)$, which is again the definition of $L(x)$. $\square$
