*Let $e^- = \sigma_0\sigma_1\sigma_0 \in B_3$ be the electron word ([electron knot](#meqou-standard-model:def:electron-knot)) and for $n \geq 1$ let*

$$
  e_n = \sigma_0\sigma_1\sigma_0\,\sigma_2\sigma_3\cdots\sigma_n \in B_{n+2},
  \qquad e_1 = e^-,
$$

*be the level-$n$ word, obtained from $e^-$ by $n - 1$ strand-adding curls. The writhe (exponent sum) of $e_n$ is $w = n + 2$. So the shell level is $n = w - 2$, with ground state $w = 3$ at $n = 1$.*

**The closure.** Each curl appends the next generator, which is a Markov stabilisation \cite{kassel2008}, and the closure of $e^-$ is the positive Hopf link $T(2,2)$. So the closure of every $e_n$ is the positive Hopf link, and the writhe, not the link type, tells the levels apart.

**Orbital counting.** With $\ell$ internal full twists added to $e_n$, the Seifert surface of the closure has first Betti number $2\ell + 1$, and $\sum_{\ell=0}^{n-1}(2\ell + 1) = n^2$ ([two-component Seifert surfaces](#meqou-standard-model:thm:two-component-seifert-orbital-and-spin-stats)).

**Not derived.** The energies $E_n = -E_{\mathrm{ion}}/n^2$ are not derived from the closure of $e_n$. The Seifert-surface-area argument of the single-component trefoil model does not apply, since this closure has two components.

**Single-component trefoil model.** In the alternative model where the shell-$n$ electron is the two-strand word $\sigma_0^{2n+1} \in B_2$ (closing to $T_{2,2n+1}$, with ground state $T_{2,3}$), the shell number is $n = (w - 1)/2$ with $w = 2n + 1$. The two models agree at the ground state $w = 3$, $n = 1$ and diverge for $n \geq 2$.

**Archimedean specialisation.** What follows evaluates generic $q$-deformation identities at the real-valued :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$. The categorical identities remain valid over any abstract coefficient ring.
