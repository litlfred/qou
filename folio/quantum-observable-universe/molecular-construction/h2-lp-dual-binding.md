*Let $q > 1$. In the four-strand word of the $H_2$ :refterm[molecular braid]{#benzene-molecular-braid}, give the letter between an electron and the proton of the other atom the operator $\sigma$, and the letter inside an atom the operator $\sigma^5$. Let $v_1$ and $v_5$ be their normalised Markov traces,*

$$
  v_1 = \frac{q^3}{q^2+1}, \qquad
  v_5 = \frac{q^{10}(q^4+q^2+1) - q^2}{q^5\,(q^2+1)^2},
$$

*and let $\Phi_1$ of an ordering be the sum of the logarithms of its three letter values.*

*Among the orderings of $\mathfrak{p}_1, e_1, \mathfrak{p}_2, e_2$ in which some :refterm[electron]{#electron-knot} has a :refterm[proton]{#categorical-proton} on each side (the covalent constraint), the interleaved ordering $[\mathfrak{p}_1, e_2, \mathfrak{p}_2, e_1]$ has the least $\Phi_1$, namely*

$$
  \Phi_1^{H_2} = 2\ln v_1 + \ln v_5 .
$$

*Two separate atoms have $\Phi_1^{\mathrm{sep}} = 2\ln v_5$, and the shadow price of the covalent constraint is*

$$
  y_{\mathrm{cov}}^* = \Phi_1^{\mathrm{sep}} - \Phi_1^{H_2} = \ln v_5 - 2\ln v_1 > 0 .
$$

*The constraint is needed: when the letter between the two protons is $\sigma$, the ordering $[e_1, \mathfrak{p}_2, \mathfrak{p}_1, e_2]$, which breaks it, lies lower.*

**What is chosen.** The two letters are choices of the model. The attraction is written here with $\sigma$. The [crossing table](#rem:molecular-crossing-table) writes it with $\sigma^{-1}$, and the sign matters: with the letters $\sigma^{-1}$ and $\sigma^{-5}$, two atoms side by side, $[\mathfrak{p}_1, e_1, \mathfrak{p}_2, e_2]$, lie below the interleaved ordering wherever the trace of $\sigma^{-5}$ is positive.

**Numerical evaluation.** At $q_0 \approx 1.110$ the traces are $v_1 \approx 0.613$ and $v_5 \approx 1.121$. This gives $\Phi_1^{\mathrm{sep}} \approx 0.229$, $\Phi_1^{H_2} \approx -0.865$ and $y_{\mathrm{cov}}^* \approx 1.094$.
