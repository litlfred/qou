Let $k$ be a field, $q \in k$ with $q \neq 0$, and let $e$ be the least $m \geq 1$ with $1 + q + \cdots + q^{m-1} = 0$, or $\infty$ if there is none. Let $H_n = H_n(k, q)$ be the Hecke algebra with generators $T_i$ and $(T_i - q)(T_i + 1) = 0$, with its simple modules $D^\lambda$, one for each $e$-restricted partition $\lambda$ of $n$, as in [the classification](#prop:hecke-simple-modules-restricted). Put $H_0 = k$ and $D^\varnothing = k$. For an integer $z$ let $[z]$ be the quantum integer, given by $[0] = 0$ and $[z + 1] = 1 + q\,[z]$. Two quantum integers $[z]$ and $[z']$ are equal exactly when $z \equiv z'$ modulo $e$ (when $z = z'$ if $e = \infty$), so $[i]$ is defined for a residue $i$. For generators with $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ put $T_i = q\sigma_i$; the parameter is then $q^2$.

The *Jucys–Murphy elements* of $H_n$ are $L_1 = 0$ and $L_{l+1} = q^{-1}(T_l L_l T_l + T_l)$. The last one, $L_n$, commutes with $H_{n-1}$. For $n \geq 1$, a finite-dimensional $H_n$-module $M$ and a residue $i$, the *$i$-restriction* of $M$ is therefore an $H_{n-1}$-module:
$$e_i M = \{ v \in M : (L_n - [i])^N v = 0 \text{ for some } N \} .$$

Let $\lambda$ be an $e$-restricted partition of $n \geq 1$ and $i$ a residue, and let $\tilde e_i$ be the operator that removes the good node, as in [the crystal of the restricted partitions](#prop:restricted-partitions-crystal).

1. If $\tilde e_i \lambda$ is defined, then $e_i D^\lambda$ has exactly one simple submodule, and this submodule is isomorphic to $D^{\tilde e_i \lambda}$.
2. If $\tilde e_i \lambda$ is not defined, then $e_i D^\lambda = 0$.

So for $e$-restricted partitions $\mu$ of $n - 1$ and $\lambda$ of $n$, the module $D^\mu$ embeds into $e_i D^\lambda$ exactly when $\mu = \tilde e_i \lambda$. The arrows of the crystal can be read off from the modules.

For $e = 2$ and $\lambda = (2,1)$ both removable nodes have the residue $1$, and no node of residue $1$ can be added. The good node is the one in the first row, so $\tilde e_1 (2,1) = (1,1)$, while $\tilde e_0 (2,1)$ is not defined. Indeed $D^{(2,1)}$ has dimension $2$. Its restriction to $H_2$ is all of $e_1 D^{(2,1)}$, and it has one simple submodule, of dimension $1$, although it is not simple.

The rule is due to Kleshchev for the symmetric groups and to Grojnowski for the affine Hecke algebras \cite{grojnowski1999}. The survey \cite{ariki2007finite} compares the labels.
