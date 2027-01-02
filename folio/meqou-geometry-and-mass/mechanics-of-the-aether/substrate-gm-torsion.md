The [aether deformation parameter](#meqou-foundations:def:aether-parameter) is an element of $\mathrm{End}(\emptystrand) \cong k^\times$, giving the fibre coordinate on a $\mathbb{G}_m$-family, and lies outside the torsion subgroup of $\mathbb{G}_m$.

**The multiplicative group scheme.**
The aether deformation parameter is a section $q \colon M \to \mathbb{G}_m(k)$ where $\mathbb{G}_m(k) = k^\times$. The $\mathbb{G}_m$-family of operators

$$
  d_q = q^{-1}d + (1 - q^{-1})\pi_V \circ d
$$

defines a universal deformation scaling under the tautological coordinate on $\mathbb{G}_m = \mathrm{Spec}\mathbb{Z}[q, q^{-1}]$. A base change along a ring homomorphism $\iota \colon \mathbb{Z}[q, q^{-1}] \to k$ specialises this family to the :refterm[quantum group]{#meqou-foundations:quantum-su2} at $q_0 = \iota(q)$.

**Torsion points of the multiplicative group.**
Roots of unity form the torsion subgroup:

$$
  \mathbb{G}_m[n] = \mu_n = \{\zeta \in k^\times : \zeta^n = 1\},
  \qquad
  \mathbb{G}_m[\mathrm{tors}] = \mu_\infty = \bigcup_{n \geq 1} \mu_n.
$$

The axiom on the [aether deformation parameter](#meqou-foundations:def:aether-parameter) requires:

$$
  q(p) \notin \mu_\infty(k)
  \qquad\text{for all } p \in M.
$$

The section $q$ takes values in the non-torsion locus $\mathbb{G}_m \setminus \mu_\infty$.

**Necessity of torsion avoidance.**
At a torsion point $q_0 = e^{2\pi i m/n}$:

1. The quantum dimension $[n]_{q_0} = 0$ vanishes.
2. The :refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing} degenerates on $V_{(n-1)/2}$.
3. The QOU non-degeneracy axiom fails.
4. The representation category truncates to a modular tensor category (as in Chern--Simons TQFT).

The point $q_0 = 1$ is the **universal torsion point**: although the quantum integers $[k]_1 = k$ are nonzero, the comultiplication becomes cocommutative and the braiding reduces to the symmetric swap.

**The projective compactification.**
Embedding $\mathbb{G}_m \hookrightarrow \mathbb{P}^1$ adjoins two boundary points. At $q = 0$, the operator $d_q$ has a $q^{-1}$ pole and the horizontal differential diverges. At $q = \infty$, $d_q \to \pi_V \circ d$ and the horizontal differential vanishes, leaving the vertical Reeb component. Over $\mathbb{C}$, torsion points are dense in $\mathbb{G}_m$; over $\mathbb{R}$, the torsion subgroup is $\{1, -1\}$, and the physical :refterm[aether]{#meqou-annexes:aether} $q > 1$ lies in the torsion-free ray $(1, \infty)$.

**The $q = 1$ limit as torsion specialisation.**
The [NS regularity problem](#def:ns-regular-qou) asks whether a non-torsion section $q \colon M \to \mathbb{G}_m^{\mathrm{nt}}$ extends across the universal torsion point $q = 1$. In the Néron-model picture, because the Frobenius--Hopf datum forms a parameterised family of Hopf algebras over $\mathbb{G}_m$ rather than a trivial $\mathbb{G}_m$-torsor, the degeneration class lies in the special fibre:

$$
  \mathrm{obs}(q \to 1)
   \in 
  \Phi_{q=1}(\mathbb{G}_m).
$$

**Connection to the :refterm[NS obstruction]{#ns-obstruction}.**
The [obstruction class](#meqou-foundations:def:quantum-characteristic-classes) $\kappa_n \in H^2(\mathcal{S}, \mathcal{B})$ is bound to the banding sheaf $\mathcal{B} = \mathcal{O}_M^\times$. Consequently,

$$
  \kappa_n \in H^2(\mathcal{S}, \mathbb{G}_m).
$$

The specialisation $q \to 1$ acts by pullback:

$$
  \kappa_n\big|_{q=1}
   \in 
  H^2(\mathcal{S}, \mathbb{G}_m)
  \xrightarrow{ \mathrm{sp}_{q=1}}
  H^2(\mathcal{S}, \mu_\infty).
$$

The specialisation map factors through the Kummer sequence, so the obstruction persists if and only if $\kappa_n$ is **not** divisible by $n$ in $H^2(\mathcal{S}, \mathbb{G}_m)$ for a given finite $n$.

On the Descartes universe ($\chi_{\mathrm{eu}}(M_0) = -6$), item 3 of the [structural properties of a QOU](#meqou-foundations:thm:qu-to-qou) says that, when the Reeb bundle is the unit tangent bundle, the Kummer reduction is non-zero at every level $n \nmid 6$ (in particular whenever $\gcd(n, 6) = 1$).

*Scope.* On a closed surface $H^2(\mathcal{S}, \mathbb{G}_m) = 0$, so the class cannot live there. The Kummer obstruction is the image of the :refterm[Reeb bundle]{#meqou-foundations:reeb-bundle}'s class $[\xi] \in H^1(\mathcal{S}, \mathbb{G}_m)$ under the connecting map to $H^2(\mathcal{S}, \mu_n) \cong \mathbb{Z}/n$, namely its Euler number modulo $n$ ([structural properties of a QOU](#meqou-foundations:thm:qu-to-qou), item 3). When $\xi$ is the unit tangent bundle, this is $\chi(A) \bmod n$. For $\chi(A) = -6$ it is non-zero for $n \nmid 6$. It is a global surface class and does not by itself determine classical Navier--Stokes regularity.
