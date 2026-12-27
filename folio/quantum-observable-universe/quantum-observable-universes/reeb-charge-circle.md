Let $A = \bigoplus_{n \in \mathbb{Z}} A_n$ be the grading by the right weight $r$ of the :refterm[maximal torus]{#maximal-torus} alone, $n = r$, and let $\varphi_u$ be its Reeb step, which multiplies $A_n$ by $u^n$. This is the circle action whose quotient is the Hopf fibration. The [thermal circle](#def:reeb-thermal-circle) uses a different grading, $(\ell + r)/2$ with $\ell$ the left weight.

The **:defterm[charge circle]{#reeb-charge-circle}** of the Reeb grading is the cyclic group of **charge steps**

$$
  \chi_\zeta \;=\; \varphi_\zeta, \qquad \chi_\zeta(a) = \zeta^{n}\,a \quad (a \in A_n),
$$

for a unit $\zeta$ of finite order $\Omega$, $\zeta^{\Omega} = 1$. Then $\chi_\zeta^{\Omega} = \mathrm{id}_A$, and the **charge** of a nonzero $a \in A_n$ is its weight $n$, the eigenvalue of the weight derivation $\xi$; it does not depend on $\zeta$.

Conversely, if some charge-type step $\varphi_u$ returns a nonzero $a \in A_n$ to itself after $\Omega$ applications, then $(u^{\Omega})^{n} = 1$, so periodicity on a charged element forces finite order.

**Reading.** In physical language this is the electromagnetic $U(1)$, and the charge is the momentum along it. That identification and the length of the circle are not derived here.

**Relation to the thermal circle.** Charge steps and the thermal step commute, because the left and right torus actions do. They belong to independent gradings: the charge is $r$, and the thermal step reads $(\ell + r)/2$. On $\mathcal{O}_q(\mathrm{SU}(2))$ the generators $\beta$ and $\gamma$ have charge $-1$ and $1$ but thermal weight $0$, so the thermal step fixes them, while $\alpha\beta$ has charge $0$ and thermal weight $1$. Neither weight is a function of the other, and the left weight is the second grading that separates temperature from charge.
