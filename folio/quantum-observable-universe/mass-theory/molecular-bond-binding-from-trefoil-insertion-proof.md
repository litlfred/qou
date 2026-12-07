**Scope.** The displayed formula for $E_{\mathrm{bond}}$ is taken as the definition of the bond energy: the Wedderburn-channel sum of per-channel volume shifts $\Delta\Phi_\lambda$, weighted by $W_\lambda$ as in [confined-knot binding](#prop:confined-knot-binding), times the scale $E_{\mathrm{mol}}$. What is proved is the $1 : 2 : 3$ scaling, and it is proved *under the hypothesis* that each inserted inverse trefoil contributes the same shift in every channel, so that $n$ insertions give $n\,\Delta\Phi_\lambda$. That hypothesis is not derived here, and neither is the identification of a covalent bond with an inserted $T^{-1}$.

**Idea.** The bond energy is linear in the vector of channel shifts $(\Delta\Phi_{\mathrm{sym}}, \Delta\Phi_{\mathrm{std}}, \Delta\Phi_{\mathrm{alt}})$, with the weights and the energy scale held fixed. Anything that multiplies all three shifts by a common factor multiplies the energy by the same factor, so the bond-order ratios are inherited directly from the number of inserted trefoils.

**Step 1 — linearity.** Fix $W_{\mathrm{sym}}, W_{\mathrm{std}}, W_{\mathrm{alt}}$ and $E_{\mathrm{mol}}$ in a commutative ring. The map
$$
(\Delta\Phi_{\mathrm{sym}}, \Delta\Phi_{\mathrm{std}}, \Delta\Phi_{\mathrm{alt}}) \longmapsto \bigl(W_{\mathrm{sym}}\Delta\Phi_{\mathrm{sym}} + W_{\mathrm{std}}\Delta\Phi_{\mathrm{std}} + W_{\mathrm{alt}}\Delta\Phi_{\mathrm{alt}}\bigr) E_{\mathrm{mol}}
$$
is linear. In particular, replacing every $\Delta\Phi_\lambda$ by $n\,\Delta\Phi_\lambda$ gives, by distributivity and commutativity,
$$
\bigl(W_{\mathrm{sym}}\, n\Delta\Phi_{\mathrm{sym}} + W_{\mathrm{std}}\, n\Delta\Phi_{\mathrm{std}} + W_{\mathrm{alt}}\, n\Delta\Phi_{\mathrm{alt}}\bigr) E_{\mathrm{mol}} = n \cdot E_{\mathrm{bond}} .
$$
Nothing about the specific values of the weights is used: the identity holds for the Wedderburn weights $w_\lambda = d_q(\lambda)^2/[3]_q!$ and for any other choice.

**Step 2 — bond order.** Under the additivity hypothesis a bond of order $n$ (that is, $n$ inserted inverse trefoils) has channel shifts $n\,\Delta\Phi_\lambda$, where $\Delta\Phi_\lambda$ are the shifts of a single bond. By Step 1 its energy is $n\,E_{\mathrm{bond}}^{(1)}$, so single, double and triple bonds stand in the ratio $1 : 2 : 3$.

**Where the hypothesis has content.** In the two one-dimensional blocks $(3)$ and $(1,1,1)$ an inserted $T^{-1} = \sigma^{-3}$ acts by a scalar ($q^{-3}$ and $-q^{3}$ respectively), so if the shift in those channels is a function of the channel scalar that turns products into sums (such as $\log|\cdot|$), $n$ insertions raise the scalar to the $n$-th power and the shift is exactly additive. In the two-dimensional standard block the inserted element is a matrix, and the trace of an $n$-th power is not the $n$-th power of a trace; additivity there is exactly what the hypothesis asserts and what a derivation of the $1:2:3$ law from the braid would have to supply. ∎
