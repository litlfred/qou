**Conjecture.** At $q > 1$ the electromagnetic coupling $\alpha > 0$ satisfies the two-loop Bring–Schwinger fixed-point equation
$$\frac1\alpha = q[9]_q[10]_q + \frac{2g}{\mathrm{Area}} + \alpha H_q\bigl(1 - h^2\alpha\bigr) + c_2\,\alpha^2,\qquad c_2 = \frac{(q+q^{-1})\,\Delta_{B_3}(q)}{64\pi^2},$$
on the Bring surface of genus $g = 4$, with $h = q - q^{-1}$, $H_q$ the Habiro norm, and $\Delta_{B_3}(q) = \zeta(3) - \mathrm{Li}_3(q^{-2}) \ge 0$ the weight-three Bloch defect.

Under the conjecture $\alpha$ is a root of the two-loop Bring cubic. The tree term, the zero mode $2/(3\pi)$ and the one-loop factor are the pieces used by the Form B row; the hypothesis added here is that the two-loop term is this Bloch defect with this tiling measure.

The agreement with experiment holds at the proton-pinned $q_0$ only. Evaluated at the muon-pinned $q_0$ the one-loop form gives $\alpha^{-1} \approx 137.0360100$, about $+79\,\mathrm{ppb}$ from the measured value. The conjecture also rests on chosen data: the index $9$ and the prefactor $q$ (the same parabolic family that gives the meson index $3$, with neither index derived), the zero-mode $2/(3\pi)$, the Habiro normalisation $H_q$, and the integer $12$ in the $q_0$ calibration ([proton assembly](#conj:proton-borromean-assembly)).

Lean: `FormCPinned` (the class `AlphaEmTwoLoopBlochSchwingerClass` with the defect fixed to $\zeta(3) - \mathrm{Li}_3(q^{-2})$) in [`AlphaEmFormCConditionalContent.lean`](../lean/QOU/Transcendental/MassTheory/AlphaEmFormCConditionalContent.lean); it excludes the [Form B assembly](#conj:em-coupling-form-b-additive) (`formB_formC_exclusive` in [`AlphaEmFormBFormCExclusive.lean`](../lean/QOU/Transcendental/StandardModel/AlphaEmFormBFormCExclusive.lean)).
