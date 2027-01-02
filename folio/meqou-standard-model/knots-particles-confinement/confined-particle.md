*A **:defterm[confined particle]{#confined-particle}** is a tuple*

$$
  P \;=\; (\mathrm{name},\ \ell,\ [K]_M,\ n_0)
$$

*where:*

1. *$\mathrm{name}$ is a symbol drawn from a fixed registry of particle shortcuts.*
2. *$\ell \in \mathbb{Z}_{\ge 0}$ is the **:refterm[confinement level]{#meqou-geometry-and-mass:confinement-level}** (quark = 0, nucleon = 1, atom = 2, molecule/compound = 3, $\ldots$).*
3. *$[K]_M$ is the **Markov-equivalence class** of a closed braid $K$. It is represented canonically by the Gröbner--Shirshov normal form $\mathrm{GS}(P)$ of its associated Hecke element $T_w \in H_{n_0}(q)$.*
4. *$n_0$ is the **coarse strand count** at level $\ell$: the number of strands of the braid word taken for $K$ at its own level. It is part of the data and can exceed the least number of strands on which the closure can be written: the electron has $n_0 = 3$, although its closure, the Hopf link, is also the closure of a two-strand braid. The neutrino has $n_0 = 1$, although its framed unknot is also the closure of $\sigma_0 \in B_2$.*

*The class $[K]_M$ is not intrinsically confined at every value of the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$. Confinement is a two-layer $q$-indexed predicate $\mathrm{confined}(P, q)$ requiring both topological-algebraic indecomposability and active Wedderburn block-character positivity:*

1. ***Topological and algebraic layer ($q$-independent).** The closed braid $[K]_M$ is a **Brunnian link** of $c \ge 3$ components — nontrivial in $S^3$, with every proper sublink unlinked ([Brunnian property](#meqou-geometry-and-mass:prop:borromean-brunnian-unlinking); \cite{kawauchi1996}) — together with the explicit **$c = 2$ Hopf-closure fallback** for valence-$2$ two-component closures (mesons $\sigma_0^{\pm 2} \in B_2$ and the primary three-strand lepton closures, whose proper one-component sublinks are unknots); and its canonical normal form $\mathrm{GS}(P)$ under the completed Kang--Lee--Lee--Oh Gröbner--Shirshov rewriting system for $H_{n_0}(q)$ \cite{kangleeleeoh2002} (the Coxeter-group case is Bokut--Shiao \cite{bokut2001}) is **bridge-indecomposable** across strand windows (it does not factor into commuting words on disjoint sub-registers).*
2. ***Quantum-regime block-character layer ($q$-dependent).** Across every active Wedderburn block $\lambda \vdash n_0$ carrying positive Markov weight $y_\lambda(q) > 0$, the irreducible block character is non-negative,*

$$
  \chi_\lambda\bigl(\mathrm{GS}(P);\, q\bigr) \;\ge\; 0 .
$$

*A confined particle sits on the **zero-character boundary** when an active block character vanishes identically in $q$, and is **strictly interior at $q$** when $\chi_\lambda(\mathrm{GS}(P); q) > 0$ on every active block; thermodynamic stability among confined states at fixed $(Z, N)$ is governed separately by decay-channel kinematics.*

**Regime contrast in $H_3(q)$ and high-$q$ deconfinement windows.**
With two-sided step $h = q - q^{-1}$ (:refterm[$q$-steps]{#meqou-foundations:q-step}), the active two-row blocks of $H_3(q)$ are $(3)$ (dimension $1$) and $(2,1)$ (dimension $2$):

- **Lepton zero-character boundary.** The :refterm[electron]{#electron-knot} word $\Delta_3 = \sigma_0\sigma_1\sigma_0 \in B_3$ (Hopf-link closure, $c = 2$) satisfies $\chi_{(3)}(\Delta_3; q) = q^3 > 0$ and $\chi_{(2,1)}(\Delta_3; q) = 0$ identically over every commutative ring. Sitting on the exact $q$-invariant boundary $\chi_{(2,1)} = 0$, the electron **never deconfines at any $q > 0$**.
- **Unconfined strong-exchange steps.** A single :refterm[Coxeter step]{#coxeter-step} $L_+ = \sigma_0\sigma_1$ or $L_- = \sigma_1\sigma_0$ has unknot closure ($c = 1$) and $\chi_{(2,1)}(L_\pm; q) = -1 < 0$, while a single :refterm[Borromean step]{#borromean-step} $V_0 = \sigma_0\sigma_1^{-1}$ has $\chi_{(2,1)}(V_0; q) = -(1 + h^2) < 0$; neither elementary step is confined alone at any real $q$.
- **Baryon core and multi-nucleon deconfinement.** Cubing the Borromean step closes the Brunnian :refterm[Borromean baryon]{#borromean-baryon} core $\mathcal{B}_3 = V_0^3$ ($c = 3$), with $\chi_{(3)}(V_0^3; q) = 1$ and

$$
  \chi_{(2,1)}(V_0^3;\, q) \;=\; -(1 + h^2)\bigl((1 + h^2)^2 - 3\bigr) \;=\; 2 - 3h^4 - h^6 .
$$

Consequently $\mathrm{confined}(\mathcal{B}_3, q)$ holds for $q > 1$ if and only if $(1 + h^2)^2 \le 3$, i.e. $h^2 \le \sqrt{3} - 1$ ($1 < q \le q_N = \tfrac{1}{2}(\sqrt{\sqrt{3} - 1} + \sqrt{\sqrt{3} + 3}) \approx 1.51546$), whereas a two-nucleon bonded pair in $H_6(q)$ deconfines earlier at $q_D \approx 1.49375 < q_N$. Different quantum regimes $q$ therefore admit distinct confined particle spectra: above $q_D$ composite nuclei dissociate into isolated nucleons, and above $q_N$ baryons themselves deconfine while the electron ($\chi_{(2,1)} = 0$) persists at every $q$ (the muon and tau words have $\chi_{(2,1)} < 0$ for $q > 1$).

**Koszul-determinant equivalence and consolidated four-level confinement ladder.**
Over any strictly ordered commutative ring with $qp = 1$, $[2]_q = q + p$, photon-twisted Koszul determinant $\det_{(2,1)}(I - V_\gamma) = [3]_q = q^2 + 1 + p^2 = 3 + h^2$, and self-dual $W \otimes W^*$ Koszul shift-Laplacian $K_{W,W^*} = [2]_q - 2$ (satisfying $h^2 = K_{W,W^*}([2]_q + 2)$ and $1 + h^2 = [3]_q - 2 > 0$), the baryon character factors identically as

$$
  \chi_{(2,1)}(V_0^3;\, q) \;=\; ([3]_q - 2)\Bigl(3 - ([3]_q - 2)^2\Bigr) \;\ge\; 0
  \;\Longleftrightarrow\;
  ([3]_q - 2)^2 \;\le\; 3
  \;\Longleftrightarrow\;
  \det_{(2,1)}(I - V_\gamma) = [3]_q \;\le\; 2 + \sqrt{3} ,
$$

which holds strictly throughout the algebraic interior window $1 < q \le \tfrac{5}{4}$ containing $q_0$. Meanwhile leptons sit on $\chi_{(2,1)}(\Delta_3) = 0$ with strictly positive chiral Koszul factor $(1 - p)^2 > 0$ for all $q > 1$, and a single Borromean step has $\chi_{(2,1)}(V_0) = -([3]_q - 2) < 0$ (an always-unconfined odd-degree Koszul cocycle). All four confinement levels ($\ell = 0, 1, 2, 3$) instantiate the same pair $(K_{W,W^*}, [3]_q)$ and the same coupled Koszul augmentation sequence $0 \to \ker(\varepsilon) \to \mathcal{B}_{\mathrm{bulk}} \to \mathcal{Z}_{\mathrm{core}} \to 0$:

| Level $\ell$ | Physical objects | Gröbner–Shirshov / Anick regime | Coupled Koszul & $(K_{W,W^*}, [3]_q)$ instantiation |
| :---: | :--- | :--- | :--- |
| $0$ | Quarks, gluons, single step $V_0$ | Unconfined ($\chi_{(2,1)}(V_0) = -([3]_q - 2) < 0$) | Odd-degree Koszul cocycle; colour rank $r_W \in \{0, 3\}$ |
| $1$ | Leptons ($V$), mesons ($W \otimes W^*$), baryons ($\mathcal{B}_3 = V_0^3$) | Leptons/mesons: quadratic Koszul; baryons: cubic braid (off-diagonal Anick chains) | Lepton $(1 - p)^2$; meson $[3]_q(m_\rho^2 - m_\pi^2) = [2]_q m_p^2$; baryon $\ker(\varepsilon_0)$ subtraction $-12$ and $[3]_q \le 2 + \sqrt{3}$; Higgs lift $[3]_q^2 - 9 = K_{W,W^*}([2]_q + 2)([3]_q + 3)$ |
| $2$ | Nuclei ($\Lambda_{\mathrm{FCC}}$, $K_4$ clusters) and atoms | Cubic braid locks overlap $\cos^2\theta = 1/[2]_q^2 = s_4^2$ | Tetrahedral hinge share $s_4 = 1/[2]_q$ and Gamow–Teller / $1u$ quenching $Q_1 = 1 - s_4^2 = [3]_q/[2]_q^2$; high-$q$ dissociation threshold $q_D < q_N$ |
| $3$ | Molecules (main-group hydrides, $\mathrm{H_2O}$ networks) | Core–valence Pauli quotient | $0 \to \ker(\varepsilon_{\mathrm{core}}) \to \Lambda_q(V_{\mathrm{core}} \oplus V_{\mathrm{val}}) \to \Lambda_q(V_{\mathrm{core}}) \to 0$ with Kutzelnigg stiffness $\kappa_p(n) = (n - 2)[3]_q$ and $K_4$ cooperativity $1 + K_{W,W^*} = [2]_q - 1$ |

**Canonical representative.**
*Among all closed-braid words in $[K]_M$, one chooses the one with the shortlex-minimal Gröbner--Shirshov normal form as the canonical representative $\mathrm{GS}(P)$. One computes the witness data $k_{\max}(P, q)$ on this representative. Two particles are equal if and only if their names are equal, which occurs if and only if $\mathrm{GS}(P_1) = \mathrm{GS}(P_2)$.*
