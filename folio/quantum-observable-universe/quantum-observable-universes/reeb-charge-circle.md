Let $A = \bigoplus_{n \in \mathbb{Z}} A_n$ and $\varphi_u$ be as in the [thermal circle](#def:reeb-thermal-circle).

The **:defterm[charge circle]{#reeb-charge-circle}** of the Reeb grading is the cyclic group of **charge steps**

$$
  \chi_\zeta \;=\; \varphi_\zeta, \qquad \chi_\zeta(a) = \zeta^{n}\,a \quad (a \in A_n),
$$

for a unit $\zeta$ of finite order $\Omega$, $\zeta^{\Omega} = 1$. Then $\chi_\zeta^{\Omega} = \mathrm{id}_A$, and the **charge** of a nonzero $a \in A_n$ is its weight $n$, the eigenvalue of the weight derivation $\xi$; it does not depend on $\zeta$.

Conversely, if some charge-type step $\varphi_u$ returns a nonzero $a \in A_n$ to itself after $\Omega$ applications, then $(u^{\Omega})^{n} = 1$ (`QOU.Core.ReebStepReadings.zpow_eq_one_of_step_periodic`), so periodicity on a charged element forces finite order.

**Reading.** In physical language this is the electromagnetic $U(1)$, and the charge is the momentum along it. That identification and the length of the circle are not derived here.

**Relation to the thermal circle.** Charge steps and the thermal step commute (`QOU.Core.ReebStepReadings.step_comm`) and act on the same weights. With a single grading there is one generator $\xi$, so the modular operator and the charge operator are both functions of $\xi$; separating temperature from charge as independent directions would need a second, independent grading.
