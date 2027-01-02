Let $\mathbf{C}$ be a ribbon category that is linear over a commutative ring $R$ with a chosen unit $q$. Let $Y$ be an object on which the [Hecke algebra](#meqou-foundations:rem:hecke-algebra-from-braiding) $H_3(R, q)$ acts, so that the representative

$$
  \gamma \;=\; \mathbf{1} + \varphi_0\,\sigma_0 + \varphi_1\,\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}
$$

of the [photon](#def:photon) with colour weights $\varphi$ is a process on $Y$. For a process $P \colon X \to X$, the :defterm[observation by a photon]{#photon-observation} is the [pairing](#meqou-foundations:def:categorical-pairing)

$$
  \langle P \mid \gamma \rangle \;=\; \mathrm{cap}_Y \circ (P \otimes \gamma) \circ D_\beta^2 \circ \mathrm{cup}_Y \;\colon\; X \longrightarrow X .
$$

Its *reading* is $\operatorname{tr} \langle P \mid \gamma \rangle \in \mathrm{End}_{\mathbf{C}}(\mathbf{1})$.
