**Problem.** On the three-site crystal of [the electron problem](#ex:electron-crystal-pressure), with the same relational pressure $Q(M) = M\mathbf{1} - c(M)\,\mathbf{1}$, let the :refterm[electron]{#meqou-standard-model:electron-knot} $e^-$ meet one :refterm[photon]{#meqou-standard-model:photon} $\gamma = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}$. How does the electron act on the photon, what is the pressure of the pair, and when does the order of the two matter?

**Solution.** *Step 1: both have $v$ as eigenvector.* By [the crystal invariant](#meqou-standard-model:prop:crystal-photon-collision-invariant), $\gamma v = c(\gamma)\,v$ with $c(\gamma) = 1 + q\varphi_0 + q\varphi_1 + \varphi_{01}$, and $e^- v = q^3 v$. So $\gamma e^-$ and $e^-\gamma$ both have eigenvalue $c(\gamma)\,q^3$.

*Step 2: the pressure is a cocycle.* For any operators $A, B$ with eigenvalues $a, b$ on $v$,
$$
  Q(AB) = (AB)\mathbf{1} - ab\,\mathbf{1} = A\bigl(B\mathbf{1} - b\,\mathbf{1}\bigr) + b\,\bigl(A\mathbf{1} - a\,\mathbf{1}\bigr) = A\,Q(B) + b\,Q(A).
$$
The pressure of the pair is the pressure of the second factor, carried by the first, plus the pressure of the first, weighted by the eigenvalue of the second: $Q(\gamma e^-) = \gamma\,Q(e^-) + q^3\,Q(\gamma)$ and $Q(e^-\gamma) = e^- Q(\gamma) + c(\gamma)\,Q(e^-)$.

*Step 3: the electron swaps the polarisations.* The electron is the half twist, so $e^-\sigma_0 = \sigma_1 e^-$ and $e^-\sigma_1 = \sigma_0 e^-$ by the braid relation, as in [the gauge-blind readout](#meqou-standard-model:prop:photon-gauge-blind-readout). Hence
$$
  e^-\,\gamma(\varphi_0, \varphi_1, \varphi_{01}) = \bigl(\mathbf{1} + \varphi_1\sigma_0 + \varphi_0\sigma_1 + \varphi_{01}\,\sigma_1\sigma_0^{-1}\bigr)\,e^- .
$$
Passing the electron exchanges $\varphi_0$ and $\varphi_1$ and turns the vertex $\sigma_0\sigma_1^{-1}$ into $\sigma_1\sigma_0^{-1} = L_- - h\sigma_1$, whose normal form contains $L_- = \sigma_1\sigma_0$. A photon with $\varphi_{01} \neq 0$ is therefore carried outside the photon support $\{\mathbf{1}, \sigma_0, \sigma_1, L_+\}$ of [the photon](#meqou-standard-model:def:photon).

*Step 4: the order of the pair.* The eigenvalue terms cancel, so $Q(\gamma e^-) - Q(e^-\gamma) = (\gamma e^- - e^-\gamma)\mathbf{1}$. With Step 3 this is $(\gamma - \gamma')\,e^-\mathbf{1}$, and multiplying out,
$$
  Q(\gamma e^-) - Q(e^-\gamma) = \hbar_q\,X\,\bigl(-1,\; (q + 1)\,q^{-1},\; -q^{-1}\bigr), \qquad X = q\varphi_1 - q\varphi_0 + (q^2 - q - 1)\,\varphi_{01},
$$
with $\hbar_q = 1 - q^{-1}$. The three components sum to $q\,q^{-1} - 1 = 0$.

**Reading.** The total pressure of an electron and a photon does not depend on their order; only its distribution over the three sites does, and that redistribution is first order in $\hbar_q$ and proportional to $X$. When $\varphi_{01} = 0$, $X = q(\varphi_1 - \varphi_0)$: a linearly polarised photon with $\varphi_0 \neq \varphi_1$ is felt differently before and after the electron, because the electron exchanges its two polarisations, and a photon with $\varphi_0 = \varphi_1$ and no vertex weight commutes with the electron outright. A vertex weight $\varphi_{01}$ shifts the balance point to $q(\varphi_0 - \varphi_1) = (q^2 - q - 1)\,\varphi_{01}$. At $q = 1$ the redistribution vanishes for every photon.
