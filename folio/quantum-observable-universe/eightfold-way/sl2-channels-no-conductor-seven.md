*Let $R$ be a commutative ring with $2 \ne 0$, let $x \in R$ and $n \ge 0$, and let $\lambda_0, \lambda_1, \lambda_2 \in R$
with $\lambda_0$ a unit, $\lambda_1 = -x^n\lambda_0$ and $\lambda_2 = -x^{n+1}\lambda_1$. Then $\lambda_1^7 = \lambda_0^7$
and $\lambda_2^7 = \lambda_0^7$ do not both hold.*

This ring statement is what Lean checks. Its application to hom spaces uses a classical formula that is cited, not
formalised.

*Application.* Let $X = V_a$ be the spin $a$ object of $U_q(\mathfrak{sl}_2)$ at generic $q$, or the simple object of
spin $a \le k/2$ of the semisimple truncated category $SU(2)_k$ at a root of unity, and let $Y$ be a simple object with
$\dim \mathrm{Hom}(Y, X^{\otimes 3}) = 3$. In the basis of channels $V_j \subset X \otimes X$ the first crossing acts
diagonally. The channels that occur are three consecutive integer spins $j, j+1, j+2$, because the conditions
$|a - b| \le j \le a + b$ and $0 \le j \le 2a$ (and in $SU(2)_k$ also $j \le k - 2a$, $j \le k - a - b$, where $Y = V_b$)
cut out an interval. On $V_j$ the crossing acts by $(-1)^{2a-j}q^{j(j+1) - 2a(a+1)}$, so the eigenvalue ratio between
channels $i+1$ and $i$ is $-x^{i+1}$ with $x = q^2$, in the convention where the twist of $V_j$ is $q^{2j(j+1)}$ (the sign
because symmetric and antisymmetric channels alternate, the power because the squared ratio is the twist ratio); see \cite{kassel1995} and \cite{bakalovkirillov2001}.
With $n = j + 1$ the ring statement shows that the two ratios are never both seventh roots of
unity. The crossing spectrum that [the twist-spectrum proposition](#prop:conductor-seven-twist-spectrum) forces on a
conductor-seven representation, $\mu\varepsilon$, $\mu\varepsilon^2$, $\mu\varepsilon^4$ with $\varepsilon^7 = 1$, has every
ratio a seventh root, in whichever order its three values are assigned to the channels. So no such hom space of any spin,
at generic $q$ or in any $SU(2)_k$, is a conductor-seven representation of $B_3$.

The statement asks nothing of $x$, so it covers $q$ a root of unity of every order, including the $SO(3)_5$ value. The match
recorded under the twist-spectrum proposition is between the forced crossing eigenvalues and the object twists
$1, \zeta^2, \zeta^6$ of $SO(3)_5$, which are different numbers from the crossing eigenvalues on its hom spaces, so this does
not contradict it.
