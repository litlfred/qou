Proposition \ref{prop:braid-stiffness-damping} says that the quadratic braid operations already carry the vocabulary of classical mechanics. This remark reads each piece in that vocabulary. Each reading is a name for a proved identity; none adds a hypothesis.

**Springs.** The single quantity behind every spring constant is $V(x) = (x - x^{-1})^{2} = 4\sinh^{2}(c\ln q)$ at $x = q^{c}$.

- At $c = \tfrac12$ it is $[2] - 2 = (q-1)^{2}/q$. This is the mass term $m^{2}$ of the colour ladder (Proposition \ref{prop:colour-ladder-massive-kenyon-chain}) and the gap of the Temperley–Lieb chain, which is the XXZ chain of Remark \ref{rem:tl-is-the-xxz-chain}.
- At $c = 1$ it is $h^{2}$, the stiffness of the pure-braid letter $\sigma_i^{2}$.
- For a Jucys–Murphy eigenvalue $x^{2}$, $L + L^{-1} - 2 = V(x)$. The rate of the $q$-heat kernel on a cell block is a sum of such terms, so that rate is a total spring energy.

Read as a chain $u_{n+1} + u_{n-1} - 2u_n = -k u_n$, the fusion step has $k = 2 - [2] < 0$ at real $q \ne 1$: the drive $[2]/2 = \cosh\ln q$ lies above the band $[-1, 1]$. The chain is a massive chain, and the mass is the spring.

**Damping and the direction of the clock.** The Hecke relation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ has the characteristic polynomial $s^{2} - h s - 1$ of an oscillator with damping $\gamma = -h$ and stiffness $-1$. Negative damping pumps energy; the bar involution $q \mapsto q^{-1}$ turns it into friction $\gamma = +h$. In the oscillator this is what running its time backwards does. In the braid it is the [clock](#def:categorical-time) that turns back: the bar involution reverses every crossing, which [inverts a full turn](#lem:full-turn-reversal), and keeps the order of the letters. Time reversal reverses that order instead and leaves the sign of the damping alone. The critical damping of a spring of stiffness $V(x)$ is $\gamma_c = 2(x - x^{-1})$, the classical $\gamma_c^{2} = 4k$.

**Resonance.** A drive at wavenumber $\theta$ meets the denominator $[2] - 2\cos\theta$. At real $q \ne 1$ this is never smaller than the gap, so the response is bounded by the inverse gap and there is no resonance. Resonance needs $[2] \in [-2, 2]$, which happens at $q = e^{i\varphi}$; at $q = e^{i\pi/m}$ the letter satisfies $\sigma_i^{2m} = 1$. This is the classical statement that an oscillator driven inside its stop band does not resonate.

**Friction and heat.** Under the $q$-heat flow $u' = -xu$ the energy $E = u^{2}$ decays at the rate $2xE$, and the total heat released is the initial energy. One implicit (resolvent) step $u \mapsto u/(1+x)$ releases the fraction $x(2+x)/(1+x)^{2}$, which is strictly less than one: no step overshoots.

**Orthogonal polynomials as spring chains.** A three-term recurrence is a spring chain whose constants are its recurrence coefficients, and Favard's positivity condition is the condition that every spring restores. For the continuous $q$-Hermite polynomials \cite{koekoek-lesky-swarttouw2010} the constants are $(1 - q^{n})/4$. At $q > 1$ they are negative, and the truncated Jacobi matrix has non-real eigenvalues; after $q \mapsto q^{-1}$ they are positive. The $q$-Jacobi polynomials and the zeros of the Hahn–Exton $q$-Bessel function are likewise stated for $0 < q < 1$ \cite{koekoek-lesky-swarttouw2010, koelink-swarttouw-1994, koelink1994}, so at an aether value $q > 1$ they enter through $q^{-1}$. The Chebyshev chain of the fusion step is the positive case.

**A Coulomb spring constant.** The annular holonomy factor $q^{-2}$ of [the Kashiwara crystal and Watson FCC Coulomb benchmark](#meqou-empirics:rem:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb-benchmark) enters as a conductance, that is, as a spring constant $\kappa = q^{2}$ in the resistance picture.

**Two readings that are not derivations.**

- *Equipartition.* For a system of springs on a graph at temperature $T$, $\operatorname{Var}(u_i - u_j) = T\,R_{\mathrm{eff}}(i, j)$. On the complete graph $K_4$ with all conductances $\kappa = q^{2}$ this gives $R_{\mathrm{eff}} = 1/(2q^{2})$. The temperature is a choice; nothing in the braid data fixes it.
- *Oscillator energy.* The scale law $E_{\mathrm{osc}}(q-1)^{2} = m_e$ can be rewritten with the XXZ gap $q(1 - q^{-1})^{2} = (q-1)^{2}/q$ as $E_{\mathrm{osc}} = m_e/(q \cdot \mathrm{gap})$. The extra factor $q$ is not forced by the chain, so this identifies a carrier but does not derive one.
