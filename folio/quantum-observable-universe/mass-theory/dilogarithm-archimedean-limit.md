*Under the joint Faddeev scaling $q \to 1$, $n \to \infty$, the rescaled logarithm of the $q$-Pochhammer partial product converges strictly to the classical dilogarithm:*

$$
  \lim_{\substack{q \to 1 \\ n \to \infty \\ n |1-q| \to \infty}}
  (1 - q) \cdot \log \Phi_n(x; q)
  \;=\;
  \mathrm{Li}_2(x).
$$

**Status:** Part A now PROVED. The elementary uniform convergence for $x \in (0, 1)$ holds strictly on the sub-unity limit. The substantive open content concerns the :refterm[aether]{#aether} continuation extending past the branch cut, demanding exact cancellation among algebraic poles before evaluating the principal branch.

**Above $x = 1$.** For $x > 1$ there is no uniform limit, for any target: the zeros $q = x^{-1/k}$ of the denominator $\prod_{k<n}(1 - x q^k)$ accumulate at $q = 1$, and near each of them $(1-q)\log\Phi_n(x;q)$ is unbounded (Lean: `no_uniformFaddeevLimit_of_one_lt`). What remains open there is the limit off these resonances: for every $\eta > 0$,

$$
  \lim (1 - q) \cdot \log \Phi_n(x; q) \;=\; \operatorname{Re}\mathrm{Li}_2(x) \;=\; \frac{\pi^2}{3} - \frac{\log^2 x}{2} - \mathrm{Li}_2\!\left(\frac{1}{x}\right)
$$

under the same scaling, restricted to $q$ with $|1 - x q^k| \ge \eta\,(1 - q)$ for all $k < n$ (Lean: `OffResonanceArchimedeanLimit`).

This conjecture supplies the required algebraic half of the overarching Kashaev–Murakami–Murakami volume conjecture, pairing with the Bloch-Wigner geometric half to construct the complete continuous volume.
