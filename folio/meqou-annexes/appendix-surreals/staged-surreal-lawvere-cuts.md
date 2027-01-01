**What survives when continuum projection is withheld**

Projecting sequences to $\mathbb{R}$ through the standard-part map examined in [hyperreal limit transfer](#meqou-geometry-and-mass:thm:hyperreal-standard-part-transfer) collapses every finite nonzero scale onto a single Archimedean class of Conway order zero and discards the rate at which rational approximations tighten. Keeping the pre-limit structure inside Laurent polynomials and resource-graded rational cuts \cite{lawvere1973,conway1976} preserves three invariants that continuum projection erases: simultaneous pole and infinitesimal jet grades on the Pachner pentagon, morphism obstructions between torus-knot and hyperbolic-knot complexity classes, and exact integer Galois norms of Kashaev invariants.

*Let $R$ be a commutative ring. Then:*

1. ***Two-sided Conway pole-jet span on the cleared Pachner pentagon.*** *In the Laurent polynomial ring $R[T, T^{-1}]$ with Conway leader $T = \omega$ and infinitesimal $T^{-1} = \varepsilon$, substituting $y = 1 - T^{-1}$ into the cleared degree-$N$ five-term Pachner relation ($N \ge 1$) produces a Laurent polynomial supported strictly in grades $[-N, +N]$ whose extreme coefficients are*

$$
  \mathrm{coeff}_{+N} \;=\; p_N (x^N - 1)(1 - x)^N,
  \qquad
  \mathrm{coeff}_{-N} \;=\; (-1)^N p_N (1 - x^N),
$$

*where $p_N$ is the degree-$N$ jet coefficient. Over $\mathbb{Q}$ at $x = 2$, both extreme grades $+N$ and $-N$ are nonzero whenever $p_N \neq 0$, spanning $2N$ nontrivial Conway grades.*

2. ***Resource-graded staged rational Lawvere cuts and the $W_0$-to-$W_2$ obstruction.*** *Define a staged rational cut $S$ as a sequence of Lawvere cuts on $\mathbb{Q}$ equipped with monotone lower brackets $l_N \in \mathbb{Q}$, antitone upper brackets $u_N \in \mathbb{Q}$, width $w_N = u_N - l_N \ge 0$, birthday $b_N \in \mathbb{N}$, algebraic degree $d_N \in \mathbb{N}$, and logarithmic stage height $H_N \in \mathbb{N}$. Every pair of stages satisfies cross-stage soundness $l_M \le u_N$ without Dedekind completeness; any integer polynomial $P \in \mathbb{Z}[X]$ of degree $\le d$ with $P(l_N) \neq 0$, Lipschitz constant $L \ge 0$ on $[l_N, u_N]$, and denominator $q_N > 0$ for $l_N = p_N / q_N$ has no rational root in $[l_N, u_N]$ whenever $q_N^d L w_N < 1$; and in the category of staged cuts with monotone linear-distortion morphisms $(N \mapsto \rho(N) \le C N + D,\; H_N(T) \le K H_{\rho(N)}(S) + B,\; w_N(T) \le \lambda w_{\rho(N)}(S))$,*

$$
  \mathrm{Hom}(S, T) \;=\; \varnothing
$$

*whenever $S$ has sublinear $W_0$ torus-knot height ($\forall M,\,\exists m_0,\,\forall m \ge m_0,\; M(H_m(S) + 1) \le m$) and $T$ has linear $W_2$ hyperbolic-knot height ($\exists c \ge 1, N_0,\;\forall N \ge N_0,\; N \le c(H_N(T) + 1)$).*

3. ***Galois-conjugate positivity and exact integer norms of $J_N(4_1)$.*** *Over any strict ordered commutative ring, whenever the Dickson cosine traces $c_j \le 2$ represent $2\cos(2\pi r j / N)$ across $(r, N) = 1$, every Galois conjugate of the figure-eight Kashaev invariant satisfies $\sigma_r\bigl(J_N(4_1)\bigr) \ge 1$. Consequently, Mahler's $\max(1, \lvert\sigma_r\rvert)$ product \cite{mahler1960} equals the unweighted algebraic norm $\prod_{r \in (\mathbb{Z}/N\mathbb{Z})^\times/\{\pm 1\}}\sigma_r(J_N(4_1)) \in \mathbb{Z}_{>0}$ from $\mathbb{Q}(\zeta_N)^+$, one factor for each $r$ up to sign, taking the exact values $13$, $27$, $2096$, and $1332731$ at $N = 3, 4, 5, 7$.*

**Constructive cross-stage soundness and exponential Catalan cuts**

Cross-stage soundness $l_M \le u_N$ requires neither real limits nor non-constructive completeness: setting $K = \max(M, N)$ gives $l_M \le l_K$ by monotonicity of $l$, $l_K \le u_K$ by Lawvere's evaluation axiom inside stage $K$, and $u_K \le u_N$ by antitonicity of $u$. Applying this construction to the $X = 1/16$ Catalan series of [the Huygens–Abel–Catalan period bridge](#meqou-geometry-and-mass:thm:abel-catalan-ballot-period-bridge) produces rational staged cuts ($d_N = 1$ at every stage) for both $\pi$ and $\mathrm{Vol}(4_1)$ whose brackets tighten as $O(4^{-N})$: by stage $N = 133$ ($134$ Catalan summands), the certified rational interval width drops below $10^{-80}$, whereas Kashaev's root-of-unity sum with $O(N^{-1}\ln N)$ remainder requires $N$ of order $10^{80}$ to reach comparable resolution \cite{bettin-drappeau2019}.

**Why no linear-distortion morphism connects $W_0$ to $W_2$**

Suppose $f \colon S \to T$ were a staged-cut morphism from a $W_0$ cut $S$ (such as a torus knot, where cyclotomic values have bounded or $O(\ln N)$ logarithmic height) to a $W_2$ cut $T$ (such as $4_1$, where $H_N(T)$ grows linearly with $N$). Linear stage distortion bounds $\rho(N) \le C N + D$, while sublinearity of $S$ eventually forces $H_{\rho(N)}(S) + 1 \le \rho(N)/M$ for arbitrarily large $M$. Choosing $M > 2 c (K + 1)(C + 1)$ makes $c\bigl(K H_{\rho(N)}(S) + B + 1\bigr) < N$ for explicit large $N$, contradicting $N \le c(H_N(T) + 1)$. Collapsing both cuts to single real numbers erases the stage grading $(w_N, H_N)$ and destroys this invariant.

**Scope**

Enriched categories, bimodules (profunctors) and Cauchy completion are due to Lawvere \cite{lawvere1973}, surreal leaders and birthdays to Conway \cite{conway1976}, Mahler's measure and his root-separation bound to Mahler \cite{mahler1960,mahler1964}, with Liouville's inequality as presented by Bugeaud \cite{bugeaud2004}, and the Galois-orbit asymptotics of $J_N(4_1)$ to Bettin and Drappeau \cite{bettin-drappeau2019}. What is established here is the purely rational and ring-theoretic package: simultaneous $\pm N$ Laurent grades on the cleared Pachner relation, the staged Liouville exclusion criterion, the non-existence of staged morphisms from $W_0$ to $W_2$, and the identity $\max(1, \sigma_r(J_N(4_1))) = \sigma_r(J_N(4_1))$ across all Galois conjugates.

Notice what the staged Liouville inequality does and does not yield on its own: at fixed polynomial degree $d$, it constructively excludes rational roots whenever $q_N^d L w_N < 1$, whereas unconditional irrationality or transcendence of a limit period requires $q_N^d w_N \to 0$ — which fails for naive partial-sum denominators unless denominators are compressed below the naive least common multiple, just as Apéry's recurrence compresses denominators for $\zeta(3)$.
