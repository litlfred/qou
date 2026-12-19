Let $\varrho$ denote a stable vortex filament of length $L$ in the :refterm[brane]{#brane} fluid with [aether deformation parameter](#def:aether-parameter) $q > 1$. Let $\Delta_q$ denote the $q$-Laplacian acting on sections of the normal bundle $N_\varrho$.

Then:

1. The eigenvalues of $\Delta_q$ restricted to $\varrho$ form a discrete spectrum $\{\lambda_k^{(q)}\}_{k \geq 1}$ scaling as

   $$
     \lambda_k^{(q)} = 
     [k]_q^2 \cdot \frac{\hbar_q}{L_q^2},
   $$

   where $[k]_q = (q^k - q^{-k})/(q - q^{-1})$ is the $q$-integer and $L_q$ is the $q$-deformed filament length.

2. The spin label $j \in \frac{1}{2}\mathbb{Z}_{\geq 0}$ of the $\mathrm{SU}_q(2)$ representation carried by the holonomy around $\varrho$ indexes the **intensity levels** of the vortex. The vortex energy at level $j$ equals

   $$
     E_j^{(q)} = 
     \frac{\hbar_q}{2I_q}[j]_q[j+1]_q,
   $$

   where $I_q$ represents the $q$-deformed moment of inertia of the filament cross-section.

3. Transitions between neighbouring intensity levels, $j \to j'$ with $|j - j'| = 1$, exchange the energy difference of the two levels. The selection rule is part of the vortex model; it is not produced by the ladder operators $E_\pm$, which change the weight $m$ within a fixed spin $j$. The energy exchanged evaluates to

   $$
     \Delta E_{j \to j'} = 
     \frac{\hbar_q}{2I_q}
     \bigl([j']_q[j'+1]_q - [j]_q[j+1]_q\bigr).
   $$

4. In the :refterm[classical limit]{#classical-limit-functor} $q \to 1$:
   - $[k]_q \to k$, returning the classical Kelvin-wave spectrum.
   - $[j]_q[j+1]_q \to j(j+1)$, reducing the energy levels to the rigid-rotor spectrum of standard angular momentum.
   - The selection rule $\Delta j = \pm 1$ has the form of the classical dipole selection rule.

The first two limits in item 4 hold independently of items 1–3, which are the conjectural part: they are properties of the $q$-number alone. Writing $[k]_q = q^{k-1} + q^{k-3} + \cdots + q^{-(k-1)}$, a sum of $k$ powers of $q$, each term equals $1$ at $q = 1$, so $[k]_1 = k$, and since $[k]_q$ is a Laurent polynomial in $q$ this value is also its limit as $q \to 1$; applied to the factors of $[n]_q[n+1]_q$ for integer $n$ this gives the rigid-rotor values $n(n+1)$.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall: it invokes real- or complex-analytic constructs — real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the aether deformation parameter $q_0$. Any generic categorical / $q$-deformation identities it draws on remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
