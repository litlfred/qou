In the braid group $B_3$ with generators $\sigma_0, \sigma_1$, put
$$
  V = \sigma_0\sigma_1^{-1}, \qquad w = \sigma_0^2\sigma_1, \qquad g = \mu\,e^{-1}, \quad \text{where } e = \sigma_0\sigma_1\sigma_0,\ \mu = \sigma_0^4\sigma_1^{-1} .
$$
Here $V$ is the braid of the fourth term $\varphi_{01}\,\sigma_0\sigma_1^{-1}$ of the [photon](#def:photon)'s standard representative, $e$ and $\mu$ are the [electron](#def:electron-knot) and [muon](#def:muon) words, and $g = \mu e^{-1}$ is the muon connector of Proposition \ref{prop:lepton-connector-monodromy} (item 3).

1. *Reversibility.* In $B_3$,
$$
  w\,V\,w^{-1} = V^{-1} = \sigma_1\sigma_0^{-1} .
$$
Hence $V^n$ is conjugate to $V^{-n}$ for every $n \ge 0$, and $g$ is conjugate to $g^{-1}$.
2. *Vanishing.* Let $A$ be a torsion-free abelian group, and let $\phi \colon B_3 \to A$ be a function that is invariant under conjugation, $\phi(cxc^{-1}) = \phi(x)$ for all $c, x \in B_3$, and homogeneous, $\phi(x^n) = n\,\phi(x)$ for all $x \in B_3$ and $n \in \mathbb{Z}$. Then
$$
  \phi(V^n) = 0 \quad \text{for every } n \ge 0, \qquad \phi(g) = 0 .
$$
3. *Homomorphisms.* Let $\varepsilon \colon B_3 \to \mathbb{Z}$ be the exponent sum, $\varepsilon(\sigma_0) = \varepsilon(\sigma_1) = 1$. Every homomorphism $\psi$ from $B_3$ to a commutative group satisfies $\psi(x) = \psi(\sigma_0)^{\varepsilon(x)}$ for all $x$. Since $\varepsilon(g) = 0$, every such $\psi$ has $\psi(g) = 1$.

Because part 1 is an identity in $B_3$ itself, it holds in every representation of $B_3$, with no faithfulness hypothesis. Under the map $\rho$ of Proposition \ref{prop:lepton-connector-monodromy}, for example, it says that the cat map $\rho(V) = RL$ is conjugate to its inverse in $\mathrm{SL}_2(\mathbb{Z})$. Part 2 applies in particular to homogeneous quasimorphisms that are conjugation-invariant; the bound on the defect is not used. The proof uses torsion-freeness of $A$ only in the form $2a = 0 \Rightarrow a = 0$. For $n = 2$ and $n = 3$, the closures of $V^n = (\sigma_0\sigma_1^{-1})^n$ are the figure-eight knot and the Borromean rings; this is background and is not used.
