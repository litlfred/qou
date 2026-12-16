**Idea.** Every claim is a finite check once the right object is written down. The eleven rules lie in the kernel of $A_0$ because each one trades clusters of equal $(Z, N)$; each rule lowers the cost because its cost drop is a positive combination of the five facet gaps of the chamber; and the light-nuclide normal forms come from running the reduction to the end and checking that no rule fires.

**Kernel invariance and strict cost drop across $\mathcal{G}_{\mathrm{phys}}$**

Each of the eleven exponent vectors $g \in \mathcal{G}_{\mathrm{phys}}$ satisfies $A_0 g = 0$ by direct evaluation on the two rows of $A_0$, so adding any multiple of the rows of $A_0$ to the motif cost vector leaves $c \cdot g$ unchanged. Under the five chamber inequalities $0 < B_d$, $B_d < B_h$, $B_d < B_t$, $2 B_t < B_\alpha$, and $2 B_h < B_\alpha$, positivity of $B_t$ and $B_h$ follows by transitivity from $0 < B_d$. The eleven cost drops $c \cdot g$ then decompose as positive sums inside $R$:

- $B_d > 0$, $B_h - B_d > 0$, $B_t - B_d > 0$, $B_\alpha - 2 B_t > 0$, and $B_\alpha - 2 B_h > 0$ are the five facet generators directly;
- $B_\alpha - B_t = (B_\alpha - 2 B_t) + B_t > 0$ and $B_\alpha - B_h = (B_\alpha - 2 B_h) + B_h > 0$;
- $B_\alpha - 2 B_d > B_\alpha - 2 B_t > 0$, $B_\alpha - B_d - B_t > B_\alpha - 2 B_t > 0$, and $B_\alpha - B_d - B_h > B_\alpha - 2 B_h > 0$ follow from $B_d < B_t$ and $B_d < B_h$;
- for $x_t x_h \to x_d x_\alpha$, doubling the difference $B_\alpha - B_t - B_h$ yields $(B_\alpha - 2 B_t) + (B_\alpha - 2 B_h) > 0$, whence $B_\alpha - B_t - B_h > 0$ in the torsion-free ordered group $R$, and adding $B_d > 0$ gives $B_\alpha + B_d - B_t - B_h > 0$.


**Monomial normal forms, Hoyle orientation, and capacitated shells**

Reducing $x_p^2 x_n^3$ with the first applicable rule at each step fires $x_p x_n \to x_d$ twice, giving $x_n x_d^2$, then $x_n x_d \to x_t$, giving $x_d x_t$, then $x_d x_t \to x_n x_\alpha$, terminating at $x_\alpha x_n$; none of the eleven leading monomials divides $x_\alpha x_n$ because $x_\alpha$ appears in no leading monomial of $\mathcal{G}_{\mathrm{phys}}$. The normal forms of $x_p^6 x_n^6$, $x_p^7 x_n^7$, $x_p^4 x_n^5$, and $x_p^5 x_n^4$ follow by the same finite reduction, and each result is irreducible because every leading monomial contains $x_p$, $x_n$, $x_d$, $x_t$ or $x_h$ to a power the result does not carry.

On $A_{\mathrm{Hoyle}} = (4, 8, 12)$, the vectors $g_{{}^8\mathrm{Be}} = (-2, 1, 0)$ and $g_{\mathrm{Hoyle}} = (3, 0, -1)$ satisfy $4(-2) + 8(1) = 0$ and $4(3) - 12(1) = 0$, with cost drops $c_{{}^8\mathrm{Be}} - 2 c_\alpha > 0$ and $3 c_\alpha - c_{{}^{12}\mathrm{C}} > 0$. The prefix sums of the shell capacities $(2, 6, 12, 8, 22, 32, 44)$ are $2, 8, 20, 28, 50, 82, 126$, the magic closures. Finally, on any capacitated shell fiber $u_s + w_s = C_s$ with $C_s \ge 1$, vanishing of both $u_s$ and $w_s$ would contradict $C_s \ge 1$.
