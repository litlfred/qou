*Clauses 1 and 3 define beta-stability and double magicity of a :refterm[derived atom]{#derived-atom} $\mathcal{A}^{\mathrm{der}}(Z, N)$ through its demand and its Markov trace; clause 2 is the result, and it holds for any normal form over a finite basis. The derived atom $\mathcal{A}^{\mathrm{der}}(Z, N)$ is:*

1. ***Beta-stable**, by definition, when, for all single nucleon exchanges $\mathfrak{p} \leftrightarrow \mathfrak{n}$ at fixed $A = Z + N$:*

$$
  |\mathrm{dem}(\mathcal{A}^{\mathrm{der}}(Z, N))|
  \;\leq\;
  |\mathrm{dem}(\mathcal{A}^{\mathrm{der}}(Z \pm 1, N \mp 1))|.
$$

*The stable configuration minimizes the demand magnitude at fixed $A$.*

2. ***Shell-closed** if and only if $\mathrm{dem}(\mathcal{A}^{\mathrm{der}}) = \varnothing$, that is, if and only if all NF coefficients are non-negative, if and only if $|\mathrm{dem}(\mathcal{A}^{\mathrm{der}})| = 0$. More generally, for normal forms $c_{\mathfrak{p}}, c_{\mathfrak{n}}$ over a finite basis that are non-negative in every channel except one channel $e$, if $c_{\mathfrak{n}}(e) < c_{\mathfrak{p}}(e) \leq 0$ then $|\mathrm{dem}(c_{\mathfrak{p}})| < |\mathrm{dem}(c_{\mathfrak{n}})|$.*
3. ***Doubly magic**, by definition, when both the :refterm[nucleus]{#stable-nucleus} $\mathcal{N}(Z, N)$ and the atom $\mathcal{A}^{\mathrm{der}}(Z, N)$ have locally minimal Markov trace $\mathrm{tr}_M$ among neighboring $(Z, N)$.*

The demand-free ${}^3\mathrm{He}$ and the Markov-trace-minimal ${}^4\mathrm{He}$ represent two distinct stability mechanisms: shell closure (zero demand) and action minimization (lowest trace).

The reading of the $e^-$ channel as the balance of beta decay, the transfer-matrix identities behind the inductive normal-form computation, and the multiprecision $(Z, N)$ grid are in [Beta decay, inductive scaling and the nuclide grid](#rem:demand-stability-beta-scaling).
