*Model a :refterm[covalent bond]{#covalent-bond-types} of order $n \ge 1$ as $n$ inverse trefoils $T^{-1}$ inserted between two atomic braids $\mathcal{A}$ and $\mathcal{B}$. Let $W_{\mathrm{sym}}, W_{\mathrm{std}}, W_{\mathrm{alt}}$ be the Wedderburn weights of [confined-knot binding](#prop:confined-knot-binding), let $E_{\mathrm{mol}}$ be a fixed energy scale, and let $\Delta\Phi^{(n)}_\lambda$ be the per-channel volume shift that the $n$ insertions produce in the Wedderburn channel $\lambda \in \{\mathrm{sym}, \mathrm{std}, \mathrm{alt}\}$, all in a commutative ring $R$. Define the bond energy as the weighted channel sum*

$$
  E^{(n)}_{\mathrm{bond}}
  = \bigl(
      W_{\mathrm{sym}} \cdot \Delta\Phi^{(n)}_{\mathrm{sym}}
    + W_{\mathrm{std}} \cdot \Delta\Phi^{(n)}_{\mathrm{std}}
    + W_{\mathrm{alt}} \cdot \Delta\Phi^{(n)}_{\mathrm{alt}}
    \bigr) \times E_{\mathrm{mol}}.
$$

*If each inserted inverse trefoil adds the same shift in every channel, $\Delta\Phi^{(n)}_\lambda = n\,\Delta\Phi^{(1)}_\lambda$ for each $\lambda$, then $E^{(n)}_{\mathrm{bond}} = n\,E^{(1)}_{\mathrm{bond}}$; in particular single, double and triple bonds have energies in the ratio $1 : 2 : 3$.*

In physical units the scale is the Hartree energy, $E_{\mathrm{mol}} = m_e \alpha^2 / 2$. Additivity of the shift is automatic in the two one-dimensional channels when the shift is a logarithm of the channel scalar; in the two-dimensional standard channel it is the content of the hypothesis.
