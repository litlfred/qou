Items 1 and 2 follow Mathas \cite[2.9, 2.11]{mathas1999}, adapted to a ring. Item 3 takes
a shorter route than \cite[Thm. 2.13]{mathas1999}: a simple module is mapped onto directly
from one cell module. The key identity is $x\, c^\lambda_{uv} = \langle x, c_u\rangle\,
c_v$ for $x \in C^\lambda$, so $\rho(y, z) = \sum_{s,t} y_s z_t\, c^\lambda_{st}$ acts by
$x \mapsto \langle x, y\rangle\, z$. The form is symmetric and $\langle x a, y\rangle =
\langle x, y a^*\rangle$ \cite[Prop. 2.7]{mathas1999}, so
$\operatorname{rad}_{\mathfrak m} C^\lambda$ is a submodule.

*Item 1.* If a submodule $N$ strictly containing the radical holds $x$ with $\langle x,
y\rangle \notin \mathfrak m$, write $r\langle x, y\rangle + m = 1$ with $m
\in \mathfrak m$. Then every $z = x\, \rho(r y, z) + m z$ lies in $N$. So the radical is a
maximal submodule.

*Item 2.* The $r \in R$ that kill $D^\lambda_{\mathfrak m}$ are those in $\mathfrak m$,
since an $r \notin \mathfrak m$ is invertible modulo $\mathfrak m$; so $\mathfrak m =
\mathfrak n$. Let $f : D^\lambda_{\mathfrak m} \to D^\mu_{\mathfrak m}$ be an isomorphism
and $\langle x, y\rangle \notin \mathfrak m$. Then $\langle x, y\rangle f(\bar z) =
f(\bar x)\, \rho(y, z)$ Here $\rho(y, z) \in A^\lambda$, the span of the $c^\nu_{uv}$ with
$\nu \ge \lambda$, and $A^\lambda$ kills $C^\mu$ unless $\lambda \le \mu$, since
$A^\lambda \cap A^\mu \subseteq A^{>\mu}$ when $\lambda \not\le \mu$. As $\langle x,
y\rangle$ does not kill $D^\mu_{\mathfrak m}$, $\lambda \le \mu$; by symmetry $\lambda =
\mu$.

*Item 3.* Let $E$ be simple. As $1 \in A$, some $c^\lambda_{st}$ acts nonzero on $E$; by
the chain condition take $\lambda$ maximal, and $n \in E$ with $n\, c^\lambda_{st} \ne 0$.
The cells above $\lambda$ kill $E$, so $\theta : C^\lambda \to E$, $c_v \mapsto n\,
c^\lambda_{sv}$, is a nonzero homomorphism, hence onto. Its annihilator $\mathfrak m =
\{r : r\,\theta = 0\}$ is maximal: for $r \notin \mathfrak m$, $C^\lambda = r C^\lambda +
\ker\theta$, and Nakayama's lemma gives $q$ with $(1 + rq)\,\theta = 0$. If $\theta(x) =
0$, then $\langle x, y\rangle\, \theta(z) = \theta(x)\, \rho(y, z) = 0$, so
$\ker\theta \subseteq \operatorname{rad}_{\mathfrak m} C^\lambda$. If $\theta(w) = n$,
then $0 \ne n\, c^\lambda_{st} = \langle w, c_s\rangle\, \theta(c_t)$, so the radical is
proper. Both are maximal, hence equal, and $E \cong D^\lambda_{\mathfrak m}$.
