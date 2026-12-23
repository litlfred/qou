The braid relation is the Yang–Baxter equation with the strands relabelled, and the Yang–Baxter equation is forced by how $\mathcal{R}$ interacts with the coproduct. The proof therefore has three steps: derive Yang–Baxter from the quasitriangularity axioms; translate it into the braid relation by composing with flips; and identify the eigenvalues of $\check R$ on $V \otimes V$, which is where the Hecke algebra appears. The argument rests on one cited input, Drinfeld's construction of the universal $R$-matrix with the three axioms below. On finite-dimensional modules of type $1$ the action of $\mathcal{R}$ is a finite sum. These actions form a compatible family, an element of the completion of the tensor square over such modules. When $q - q^{-1}$ and all the quantum factorials are invertible, this element satisfies the same three axioms, so it can be used below in place of the $h$-adic $\mathcal{R}$.

The universal $R$-matrix of $\mathcal{U}_q(\mathfrak{su}(2))$, constructed by Vladimir Drinfeld \cite{drinfeld1985} in the completed tensor square of the $h$-adic algebra (see also Christian Kassel \cite{kassel1995}), is invertible and satisfies the three quasitriangularity axioms:

$$
\Delta^{\mathrm{op}}(x) = \mathcal{R}\, \Delta(x)\, \mathcal{R}^{-1}, \qquad (\Delta \otimes \mathrm{id})(\mathcal{R}) = \mathcal{R}_{13} \mathcal{R}_{23}, \qquad (\mathrm{id} \otimes \Delta)(\mathcal{R}) = \mathcal{R}_{13} \mathcal{R}_{12}.
$$

*Yang–Baxter.* Apply the first axiom in the first two tensor factors, leg by leg, and use the second axiom twice:

$$
\mathcal{R}_{12}\mathcal{R}_{13}\mathcal{R}_{23} = \mathcal{R}_{12}\,(\Delta \otimes \mathrm{id})(\mathcal{R}) = (\Delta^{\mathrm{op}} \otimes \mathrm{id})(\mathcal{R})\,\mathcal{R}_{12} = \tau_{12}\bigl(\mathcal{R}_{13}\mathcal{R}_{23}\bigr)\mathcal{R}_{12} = \mathcal{R}_{23}\mathcal{R}_{13}\mathcal{R}_{12},
$$

where $\tau_{12}$ swaps the first two tensor factors.

*Braid group.* On a finite-dimensional module of type $1$, $E$ and $F$ act nilpotently, so $\mathcal{R}$ acts on $V \otimes W$ through a finite sum and $\check R_{V,W} = P \circ \mathcal{R}$ is an invertible module map $V \otimes W \to W \otimes V$. Take $n$ copies of one module $V$ and set $\rho(\sigma_i) = \mathrm{id}^{\otimes(i-1)} \otimes \check R_{V,V} \otimes \mathrm{id}^{\otimes(n-i-1)}$. Generators with $|i - k| \ge 2$ act on disjoint tensor factors, so they commute. Writing $\check R = P \circ \mathcal{R}$ on $V \otimes V$ and moving the factor swaps to the left, the Yang–Baxter equation on $V^{\otimes 3}$ becomes

$$
(\check R \otimes \mathrm{id})(\mathrm{id} \otimes \check R)(\check R \otimes \mathrm{id}) = (\mathrm{id} \otimes \check R)(\check R \otimes \mathrm{id})(\mathrm{id} \otimes \check R),
$$

which is the braid relation $\rho(\sigma_i)\rho(\sigma_{i+1})\rho(\sigma_i) = \rho(\sigma_{i+1})\rho(\sigma_i)\rho(\sigma_{i+1})$. So $\rho$ is a representation of $B_n$ on $V^{\otimes n}$; this is the instance of the [categorical braid action](#prop:braid-action-tensor) for the braiding $\check R$. For different modules $V_1, \dots, V_n$ the same formulas give an action of the braid groupoid, where $\sigma_i$ swaps the factors $V_i$ and $V_{i+1}$.

*The two channels.* On $V \otimes V$ for the fundamental $V$, $\check R$ commutes with the action of $\mathcal{U}_q(\mathfrak{su}(2))$. So it is a scalar on each of the two simple summands, spin $1$ and spin $0$, and the two scalars have ratio $-q^{2}$. Normalised so that $\check R^2 = (q - q^{-1})\check R + 1$, the eigenvalues are the two roots $q$ and $-q^{-1}$ of $x^2 - (q - q^{-1})x - 1$, the Hecke channels of the statement. Michio Jimbo gives this computation \cite{jimbo1986}. $\square$
