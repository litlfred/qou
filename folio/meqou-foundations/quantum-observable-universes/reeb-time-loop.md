Let $A = \bigoplus_{n \in \mathbb{Z}} A_n$ be the grading by the right weight $r$ of the :refterm[maximal torus]{#maximal-torus} alone, $n = r$, and let $\varphi_u$ be its Reeb step, which multiplies $A_n$ by $u^n$. This is the circle action whose quotient is the Hopf fibration. The [thermal circle](#def:reeb-thermal-circle) uses a different grading, $(\ell + r)/2$ with $\ell$ the left weight.

The **:defterm[time loop]{#reeb-time-loop}** of the Reeb grading is the cyclic group of **loop steps**

$$
  \chi_\zeta \;=\; \varphi_\zeta, \qquad \chi_\zeta(a) = \zeta^{n}\,a \quad (a \in A_n),
$$

for a unit $\zeta$ of finite order $\Omega$, $\zeta^{\Omega} = 1$. Then $\chi_\zeta^{\Omega} = \mathrm{id}_A$, and the **loop weight** of a nonzero $a \in A_n$ is $n$, the eigenvalue of the weight derivation $\xi$; it does not depend on $\zeta$.

Conversely, if some step $\varphi_u$ returns a nonzero $a \in A_n$ to itself after $\Omega$ applications, then $(u^{\Omega})^{n} = 1$, so periodicity on an element of loop weight $1$ forces finite order.

**Reading.** The loop is the shadow of time after transcription. Time itself is the time operator $T$, the [clock](#def:categorical-time) of the category, which needs no fibre. The fibre functor turns objects into spaces, and the diagonal $U(1)$ that acts along the Hopf fibre is what is then seen of the clock. This identification and the length of the loop are not derived here. The loop weight is not read as electric charge; which part of the structure carries charge is open.

**Relation to the thermal circle.** Loop steps and the thermal step commute, because the left and right torus actions do. They belong to independent gradings: the loop weight is $r$, and the thermal step reads $(\ell + r)/2$. On $\mathcal{O}_q(\mathrm{SU}(2))$ the generators $\beta$ and $\gamma$ have loop weight $-1$ and $1$ but thermal weight $0$, so the thermal step fixes them, while $\alpha\beta$ has loop weight $0$ and thermal weight $1$. Neither weight is a function of the other, and the left weight is the second grading that separates temperature from the loop.
