*Let $K$ be a field of characteristic $0$ and let $q \in K^\times$ be either $1$ or not a root of unity, so that the Iwahori--Hecke algebras $H_{n_1}(q)$, $H_{n_2}(q)$, and $H_{n_1+n_2}(q)$ are semisimple ([semisimplicity criterion](#prop:hecke-semisimple-criterion)) and the left and right inclusions $H_{n_1}(q), H_{n_2}(q) \hookrightarrow H_{n_1+n_2}(q)$ commute. Let $\mu \vdash n_1$, $\nu \vdash n_2$, and $\lambda \vdash n_1 + n_2$ be partitions. Then the restriction of the irreducible $H_{n_1+n_2}(q)$-module $V_\lambda$ to $H_{n_1}(q) \otimes_K H_{n_2}(q)$ decomposes as*

$$
  V_\lambda \downarrow_{H_{n_1}(q) \otimes H_{n_2}(q)}
  = \bigoplus_{\substack{\mu \vdash n_1 \\ \nu \vdash n_2}} c^\lambda_{\mu\nu} \cdot (V_\mu \boxtimes V_\nu),
$$

*where the Littlewood--Richardson coefficient $c^\lambda_{\mu\nu} = |\mathrm{LR}(\lambda/\mu, \nu)| \in \mathbb{Z}_{\ge 0}$ counts the semistandard skew tableaux of shape $\lambda/\mu$ and content $\nu$ whose reverse-reading word is Yamanouchi (every prefix has $\#i \ge \#(i+1)$). In particular, $c^\lambda_{\mu\nu} = 0$ whenever $\mu \not\subseteq \lambda$ or $|\lambda| - |\mu| \neq |\nu|$, and $c^\mu_{\mu\varnothing} = 1$.*

At roots of unity of small order where $H_n(q)$ is not semisimple, the restriction is no longer a direct sum of irreducibles and the multiplicities must be read in the Grothendieck group.
