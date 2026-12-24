**Scope.** The theorem is conditional on [the aether flavor split identification](#ident:flavor-split-aether-mass), read, as in the [derivation of the splitting](#prop:flavor-dressed-mass-from-aether-split), at leading order as the exact equality $m_{\mathfrak{n}}-m_{\mathfrak{p}}=M_N(q-1)^2(1-q^{-4})/3$. Under that reading the $O\bigl((\Delta m/M_N)^2\bigr)$ term is absent and the proof below is complete. No value of $q$ and no measured mass is used; only $q>1$.

**Step 1: the closed form.** By the [derivation of the splitting](#prop:flavor-dressed-mass-from-aether-split), under the identification,
$$
\mu_{\mathfrak{d}}-\mu_{\mathfrak{u}}=M_N\,s(q),\qquad s(q)=\frac{(q-1)^2(1-q^{-4})}{3}\cdot\frac{1}{\kappa},\qquad \kappa=\frac{q^4+1}{q(q^2+1)} .
$$

**Step 2: $M_N>0$.** By the [pair Skein mass formula](#lem:pair-skein-mass-formula) a pair mass is $\mathcal{S}_{ab}=\mu_az+\mu_b(z-h)$ with $z=q^3/(q^2+1)$ and $h=q-q^{-1}$. Here $z>0$ and $z-h=\dfrac{q^4-(q^4-1)}{q(q^2+1)}=\dfrac{1}{q(q^2+1)}>0$, and the dressed masses $\mu_a$ are positive, so every pair mass is positive. By the [nucleon map](#prop:terminal-resolution) the nucleon masses are sums of pair masses, so $M_N=(m_{\mathfrak{p}}+m_{\mathfrak{n}})/2>0$.

**Step 3: lower bound.** For $q>1$: $(q-1)^2>0$, $1-q^{-4}>0$ because $q^4>1$, and $\kappa>0$. So $s(q)>0$ and, with Step 2, $\mu_{\mathfrak{d}}-\mu_{\mathfrak{u}}=M_N s(q)>0$.

**Step 4: the bound factor.** With $\hbar_q=(q-1)/q$, $h_q=q-q^{-1}$ and $[2]_q=q+q^{-1}$,
$$
\hbar_q^2\,h_q\,[2]_q=\frac{(q-1)^2}{q^2}\,(q^2-q^{-2})=(q-1)^2(1-q^{-4}),
$$
so $s(q)=\tfrac13\,\hbar_q^2h_q[2]_q\cdot\kappa^{-1}$.

**Step 5: upper bounds.** For $q>0$,
$$
(q^4+1)-q(q^2+1)=(q-1)(q^3-1)=(q-1)^2(q^2+q+1)\ge0,
$$
so $\kappa^{-1}=q(q^2+1)/(q^4+1)\le1$. Multiplying by the positive number $\tfrac13M_N\hbar_q^2h_q[2]_q$ (positive by Steps 2 and 3) gives $\mu_{\mathfrak{d}}-\mu_{\mathfrak{u}}\le\tfrac13M_N\hbar_q^2h_q[2]_q$, and $\tfrac13X<X$ for $X>0$ gives the last strict inequality. $\square$

**Tightness.** At $q>1$ the middle inequality is strict, since $(q-1)^2(q^2+q+1)>0$: the splitting is exactly $\kappa^{-1}<1$ times the middle bound. The factor $\tfrac13$ separating the middle and right bounds comes from the aether formula of [the aether flavor split](flavor-split-substrate.md); tightening the right bound would need either a finer aether factor that absorbs the $\tfrac13$, or a different categorical bound, for instance [the Hecke convergence bound](hecke-convergence-bound.md) applied to the splitting word.

**Lean.** `QOU.FlavorDressing.flavor_mass_splitting_bound_of_split` proves Steps 3 to 5 from the closed form of Step 1 (hypothesis `h_derive`) and $M_N>0$. `flavor_mass_splitting_bound` is the conditional statement: the identification is the instance `FlavorSplitSubstrateMass`, Step 1 is `dressed_mass_from_substrate_split`, and $M_N>0$ is taken from the instance field `M_N_pos` rather than derived as in Step 2.
