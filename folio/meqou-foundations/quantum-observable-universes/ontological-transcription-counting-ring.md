In a [quantum universe](#def:quantum-universe), physical systems and interactions reside in an :refterm[aether]{#meqou-annexes:aether} category $\mathbf{C}$ whose intrinsic nature is not assumed in advance to be a manifold or a continuum of real numbers; mathematics enters through the transcription functor $\tau \colon \mathbf{C} \to R\text{-}\mathbf{Mod}$ and the vacuum isomorphism $R \xrightarrow{\sim} \mathrm{End}_{\mathcal{D}_R}(\mathbf{1}_R)$ into an undetermined commutative counting ring $R$, specialized along outward ring homomorphisms as in the [$q$-generic ground ring](#rem:q-generic-ground-ring) around the [aether deformation parameter](#def:aether-parameter).

Fix a set $\mathcal{A}$ of aether processes equipped with a pairing $(w, x) \mapsto w \circ x$, a vacuum probe $e \in \mathcal{A}$ satisfying $e \circ x = x$ for all $x \in \mathcal{A}$, and a universal combinatorial invariant $\tau_{\mathcal{U}} \colon \mathcal{A} \to \mathcal{U}$ into a commutative ring $\mathcal{U}$. Each commutative **counting ring** $R$ equipped with a ring homomorphism $\rho_R \colon \mathcal{U} \to R$ induces an **$R$-transcription** $\tau_R = \rho_R \circ \tau_{\mathcal{U}} \colon \mathcal{A} \to R$, an **observational indistinguishability** relation

$$
  x \sim_R y \quad \Longleftrightarrow \quad \forall w \in \mathcal{A},\;\; \tau_R(w \circ x) = \tau_R(w \circ y),
$$

and a **physical quotient model** $\mathcal{M}_R = \mathcal{A} / {\sim_R}$ carrying the descended evaluation $\bar{\tau}_R \colon \mathcal{M}_R \to R$. Then the following four properties hold:

1. **Base-change naturality and vacuum faithfulness.** For every commutative ring homomorphism $f \colon R' \to R$ satisfying $f \circ \rho_{R'} = \rho_R$ and every $x \in \mathcal{A}$, the transcriptions satisfy $f(\tau_{R'}(x)) = \tau_R(x)$ and descend to a canonical surjection $\mathcal{M}_{R'} \twoheadrightarrow \mathcal{M}_R$. For the closed vacuum processes $\mathcal{A} = \mathrm{End}_{\mathcal{D}_R}(\mathbf{1}_R)$ of any [quantum universe](#def:quantum-universe) over $R$ (and hence of any [Quantum Observable Universe](#def:quantum-observable-universe) over $R$), the tautological transcription into $R$ has trivial kernel: $g_1 \sim_R g_2$ if and only if $g_1 = g_2$.
2. **Characteristic and jet blindness versus finer resolution.** Coarse counting rings collapse distinct processes that finer counting rings separate:
   - *Modular finite-bit counting:* For $\mathcal{A} = \mathcal{U} = \mathbb{Z}$ under multiplication, every bit depth $k \geq 0$, and every $x \in \mathbb{Z}$, the counts $x$ and $x + 2^k$ satisfy $x \sim_{\mathbb{Z}/2^k\mathbb{Z}} x + 2^k$, whereas $x \not\sim_{\mathbb{Z}/2^{k+1}\mathbb{Z}} x + 2^k$ and $x \not\sim_{\mathbb{Z}} x + 2^k$.
   - *Truncated jet counting:* Over any commutative ring $R_0$, in the truncated polynomial ring $J_N(R_0) = R_0[\varepsilon]/(\varepsilon^{N+1})$ for $N \geq 0$, every polynomial $p \in R_0[\varepsilon]$ and every non-zero coefficient $c \in R_0 \setminus \{0\}$ satisfy $p \sim_{J_N(R_0)} p + c\varepsilon^{N+1}$ and $p \not\sim_{J_{N+1}(R_0)} p + c\varepsilon^{N+1}$.
3. **Constructive counting towers and permanent separation.** Let

$$
  \cdots \longrightarrow R_{N+1} \xrightarrow{\;\pi_N\;} R_N \longrightarrow \cdots \xrightarrow{\;\pi_0\;} R_0
$$

   be a projective tower of commutative counting rings equipped with coherent specializations $\rho_N \colon \mathcal{U} \to R_N$ satisfying $\pi_N \circ \rho_{N+1} = \rho_N$ for all $N \geq 0$. Whenever $M \leq N$, observational indistinguishability contracts monotonically,

$$
  x \sim_{R_N} y \;\Longrightarrow\; x \sim_{R_M} y,
$$

   so any separation $x \not\sim_{R_M} y$ witnessed at a finite counting stage $M$ persists permanently at every higher stage $N \geq M$. Moreover, the canonical coarse-graining map $\Pi_{N,M} \colon \mathcal{M}_{R_N} \twoheadrightarrow \mathcal{M}_{R_M}$ is surjective, satisfies $\Pi_{M,K} \circ \Pi_{N,M} = \Pi_{N,K}$ for $K \leq M \leq N$, and fails to be injective whenever stage $N$ resolves at least one pair blind at stage $M$ — in particular at every step $N \to N + 1$ of both $\{\mathbb{Z}/2^N\mathbb{Z}\}_{N \geq 0}$ and $\{R_0[\varepsilon]/(\varepsilon^{N+1})\}_{N \geq 0}$ for nontrivial $R_0$.
4. **Monotonic rational interval accuracy without completed reals.** Suppose a constructive counting tower equips each $x \in \mathcal{A}$ and stage $N \geq 0$ with rational lower and upper bounds $l_N(x) \leq u_N(x)$ in $\mathbb{Q}$ that refine monotonically ($l_M(x) \leq l_N(x)$ and $u_N(x) \leq u_M(x)$ for $M \leq N$) and depend only on the stage-$N$ class $[x]_{R_N} \in \mathcal{M}_{R_N}$. Then the certified resolution width $w_N(x) = u_N(x) - l_N(x) \geq 0$ is non-increasing in $N$; any rational benchmark $r_{\mathrm{exp}} \in \mathbb{Q}$ lying outside $[l_M(x), u_M(x)]$ at stage $M$ remains permanently outside $[l_N(x), u_N(x)]$ for all $N \geq M$; and any two processes $x, y \in \mathcal{A}$ with disjoint rational brackets at stage $M$ maintain strictly disjoint brackets and satisfy $[x]_{R_N} \neq [y]_{R_N}$ in $\mathcal{M}_{R_N}$ for all $N \geq M$.
