*This definition records a choice of the model, not a derived statement.*

**Form B.** Form B is the [two-loop Bloch–Schwinger fixed point](#conj:alpha-em-two-loop-bloch-schwinger) with the $\alpha^2$ term set to zero, that is, with $c_2 = 0$:
$$1/\alpha = q[9]_q[10]_q + b_1(\mathrm{Bring})/\mathrm{Area}(\mathrm{Bring}) + c_0\alpha + c_1\alpha^2,$$
with the Form-B ladder coefficients $c_0, c_1$ and the one-loop measure fixed by the period share $2\mu_1 = a_0$, $a_0 = 1/(4\pi)$.

**Why it is a choice.** The two-loop conjecture and Form B differ in exactly one premise, the $\alpha^2$ term. Form B sets it to zero; the conjecture sets it to the Bloch defect coefficient $c_2$. Nothing on main selects $c_2 = 0$, and the coefficient $c_2$ is independent of the other terms (Lean `QOU.Transcendental.MassTheory.FormCTwoLoopIndependence`), so the truncation is a named choice.

**What is proved about it.** The zero-mode term $2/(3\pi)$ is proved from the Bring tiling and Gauss–Bonnet, and the vertex-pair scalar $-h^2$ from the four-topology fermion loop. The one-loop measure $\mu_1$, the index $9$ and the additive assembly are part of the choice. [Form B and the two-loop conjecture have no common solution](#prop:form-b-two-loop-exclusive) for $q > 1$. The two-loop conjecture is the canonical form; Form B is stated beside it as the zero-defect truncation. The Rydberg row computed with this $\alpha$ is not an independent test.
