The depth correspondence [GS-depth $\leftrightarrow$ Goncharov period-depth correspondence](#conj:gb-depth-period-correspondence) asserts an inclusion $\tau_{\mathrm{arch}}(G^{(n)}) \subseteq \mathcal{P}_n$ plus a sharpness condition. The sharpness condition admits two formulations:

| Version | Statement | What it says |
|---|---|---|
| **Soft sharpness** | $\tau_{\mathrm{arch}}(G^{(n)}\rvert_F) \neq 0$ in $\mathcal{P}_n / \mathcal{P}_{n-1}$ for each Bring-natural $F$ | image is non-trivial at depth $n$ |
| **Strong sharpness** | image equals $\mathcal{P}_n / \mathcal{P}_{n-1}$ | image generates the full period quotient |

Only part of the soft version is in reach: [Non-vanishing of the depth-2 Borel regulator for non-real shape parameters](#conj:b1-soft-sharpness-theorem) gives a non-zero depth-2 regulator $D(z_K)$ for non-real $z_K$, from Borel's theorem and the Bloch–Wigner dilogarithm, once the depth-2 identification is granted. Non-vanishing modulo $\mathcal{P}_{n-1}$ for $n \geq 3$, and the statement that a non-zero regulator value is not of lower period depth, remain conjectural, as does the strong version.

Soft sharpness, if established, would elevate the following consequences of the correspondence to theorems; the last column records what the depth-2 part gives:

| Claim | Status before | Status given this conjecture |
|---|---|---|
| Each Bring-natural row of the depth correspondence lands non-trivially at its depth | conjectural | conjectural |
| Per-knot $\mathrm{Vol}(K) \neq 0$ in $\mathcal{P}_2/\mathcal{P}_1$ for hyperbolic Bring-embeddable $K$ | conjectural (within the depth correspondence) | non-zero real regulator proved (Bloch–Wigner); non-membership in $\mathcal{P}_1$ conjectural |
| $\mathrm{Cl}_3(2\pi/5)$ lives non-trivially in $\mathcal{P}_3/\mathcal{P}_2$ | conjectural | conjectural |
| Each numerical witness in [Transcendental-accounting ledger: every period in the paper, indexed by Goncharov depth](#rem:transcendental-accounting) row lands at the predicted depth | partly conjectural | partly conjectural |

**Limitations of soft sharpness:**
Strong sharpness ($\tau_{\mathrm{arch}}(G^{(n)})$ equals all of $\mathcal{P}_n / \mathcal{P}_{n-1}$ over arbitrary $F$) remains Beilinson-conjectural. Soft sharpness permits additional periods in $\mathcal{P}_n / \mathcal{P}_{n-1}$ not coming from $\tau_{\mathrm{arch}}(G^{(n)})$. Strong sharpness denies this possibility.

For QOU's predictive use case, this distinction matters only when predicting that some specific period must equal a specific $G^{(n)}$ image. The framework's predictions concern non-trivial classes at specific depths, not exhausting the period quotient.

**Significance: Goncharov is bigger than QOU needs.**
Goncharov's full conjecture asserts $K_{2n-1}^{\mathrm{ind}}(F) \otimes \mathbb{Q} \cong \mathfrak{B}_n(F) \otimes \mathbb{Q}$ via the Goncharov regulator, for all $F$ and $n$. QOU requires only that each Bring-natural depth-$n$ grouplike value lands non-trivially in $\mathcal{P}_n / \mathcal{P}_{n-1}$. Of this, only the depth-2 non-vanishing of the regulator for non-real shape parameters is a theorem.

The soft version would ensure the framework's predictions are non-vacuous, and the strong version is required to claim the framework is complete. Beyond depth 2 both are conditional on transcendence statements of period-conjecture type.
