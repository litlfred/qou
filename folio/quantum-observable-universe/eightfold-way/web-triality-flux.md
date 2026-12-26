*Model an $\mathfrak{sl}_3$ web as a finite oriented graph whose internal vertices are trivalent sources (three edges leave) or trivalent sinks (three edges arrive), with edge ends allowed on a boundary. Let $b_{\mathrm{in}}$ count edges with tail on the boundary and $b_{\mathrm{out}}$ edges with head on the boundary.*

1. *$b_{\mathrm{in}} - b_{\mathrm{out}} = 3(\#\mathrm{sinks} - \#\mathrm{sources})$ in $\mathbb Z$ (`TrivalentWeb.boundary_flux_eq`), so $b_{\mathrm{in}} \equiv b_{\mathrm{out}} \pmod 3$ (`TrivalentWeb.boundary_triality`).*
2. *If $c$ is an element of an additive commutative group with $b_{\mathrm{in}} \cdot c = b_{\mathrm{out}} \cdot c$ for every web, then $3c = 0$ (`conserved_charge_three_torsion`). In $\mathbb Z$, such a $c$ is $0$ (`no_integer_conserved_charge`).*

Item 1 uses no web relation, so it holds for every web, and both sides of a Kuperberg relation \cite{kuperberg1996} have the same boundary. Item 2 uses the single sink vertex, with $b_{\mathrm{in}} = 3$ and $b_{\mathrm{out}} = 0$. So boundary triality is what webs conserve, and an integer baryon number does not follow from web combinatorics alone. This matches the triality rule of [the selection proposition](#prop:colour-triality-selection).

> **Scope.** The graph model of a web is a definition. The statement is about counting edge ends; it does not use the spider relations or the representation theory of $U_q(\mathfrak{sl}_3)$. "Conserved by every web" is the definition $b_{\mathrm{in}} \cdot c = b_{\mathrm{out}} \cdot c$.
