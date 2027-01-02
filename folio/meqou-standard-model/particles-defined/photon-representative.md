The group $B$ of [the chart of the photon](#def:photon-chart) is the image of the braid group $B_3$ in $H_3(R,q)^\times$, and

$$
  [\gamma(\varphi)] \;=\; \{\, u\,\gamma(\varphi)\,u^{-1} \;:\; u \in B \,\}.
$$

**The scale.** In $\gamma(\varphi)$ the coefficient of $\mathbf{1}$ is $1$. Conjugation by a braid does not change that coefficient, so two such elements that differ by a braid and a unit [differ by the braid alone](#prop:photon-chart-coordinates). So two elements $\gamma(\varphi)$ and $\gamma(\varphi')$ represent the same [photon](#def:photon) in $H_3(R,q)$ exactly when $[\gamma(\varphi)] = [\gamma(\varphi')]$, and a cyclic trace takes one value on $[\gamma(\varphi)]$. On a particle where the four operators of the chart are linearly dependent, different classes can give the same photon.

**The standard representative.** The representative $\gamma(\varphi)$ has three parameters and four terms. Its fourth term is the chiral pair-production vertex $V = \sigma_0\sigma_1^{-1}$. The weight $\varphi_{01}$ is the vertex weight. With $h = q - q^{-1}$ the Hecke relation gives $\sigma_1^{-1} = \sigma_1 - h\mathbf{1}$, so $V = L_+ - h\sigma_0$ with $L_+ = \sigma_0\sigma_1$, and

$$
  \gamma(\varphi_0, \varphi_1, \varphi_{01}) \;=\; \mathbf{1} + (\varphi_0 - h\varphi_{01})\,\sigma_0 + \varphi_1\,\sigma_1 + \varphi_{01}\,L_+ .
$$

In the normal-form basis of $H_3(R,q)$ the support of $\gamma(\varphi)$ is therefore contained in $\{\mathbf{1}, \sigma_0, \sigma_1, L_+\}$.

**How the chart is used.**

1. A single positive crossing $\sigma_i$ has coefficient $0$ on $\mathbf{1}$, so over a nonzero ring it is not $\gamma(\varphi)$ for any $\varphi$, nor a unit multiple of one. It is the $\sigma_i$-term of the support of $\gamma(\varphi)$. The inverse crossing is $\sigma_i^{-1} = \sigma_i - h\mathbf{1}$, so when $h$ is a unit it is the unit multiple $-h\,(\mathbf{1} - h^{-1}\sigma_i)$ of an element of the chart.
2. The form $\mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1$ is the specialisation $\varphi_{01} = 0$, not a second definition.
3. $L_- = \sigma_1\sigma_0$ and $e^- = \sigma_0\sigma_1\sigma_0$ are not in the normal-form support of $\gamma(\varphi)$.
