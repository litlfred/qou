*This remark is a reading. Neither the potential $f$ on the shuffle algebra nor the descent from the categorical pentagon to a scalar relation is defined, so it is not a mathematical statement and nothing in it is proved.*

The reading is this. Fix the monoidal argument operations: the product $x, y \mapsto xy$, the complement $x \mapsto 1 - x$, and division. The morphism-level Mac Lane pentagon on the associator $\alpha_{X,Y,Z}$ of the rigid monoidal category $\mathbf{C}$ would reduce to the scalar five-term relation for a potential $f$ on the shuffle algebra $\mathcal{H}_q$,

$$
  f(y) + f(x) = f(xy) + f\!\left(\frac{x(1-y)}{1-xy}\right) + f\!\left(\frac{y(1-x)}{1-xy}\right),
$$

so that the rigid-monoidal axioms of $\mathbf{C}$ would force the potential to be the evaluation map of a $q$-dilogarithm datum with those arguments.

At the scalar level the correspondence is a matter of definition: a [$q$-dilogarithm](#def:q-dilogarithm) datum is a choice of argument operations, an evaluation potential, and the requirement that the potential satisfy the five-term relation for them, so a potential satisfies the pentagon exactly when it is the evaluation map of such a datum. The content of the reading is the descent from the categorical pentagon to the scalar one, which is not defined here. Together with the uniqueness of the level-2 primitive ([inhabitation of the $q$-dilogarithm structure](#prop:q-dilogarithm-exists)), it would make the pentagon axiom name $\mathrm{Li}_2^q$. The operator pentagon itself is due to \cite{faddeev_kashaev1994}, who prove it for a Weyl pair and recover Rogers' five-term identity as $q \to 1$; that paper does not treat associators or the shuffle algebra. Written for the operator $S_{1,2}$ on $V \otimes V$ built from the quantum dilogarithm, the pentagon reads $S_{2,3}S_{1,2} = S_{1,2}S_{1,3}S_{2,3}$; this form defines a $6j$ symbol and, read on tetrahedra, is the move that cuts a polytope into two tetrahedra or three \cite[§4, eq. (4.10); §6, eq. (6.7)]{1172-4}. That is the associativity of $6j$ symbols, the closest statement in the literature to the identification read here. The descent from the categorical pentagon to the scalar one, and the analytic five-term relation at $q \neq 1$, are neither defined nor proved here.

**Two guises of the one pentagon**

The same Mac Lane coherence appears in two guises, which the reading identifies as one law:

- **Cochain / 3-cocycle guise.** The additive twist associator $\alpha = dF$ satisfies the pentagon automatically because $d^2 = 0$.
- **Dilogarithm five-term guise.** The pentagon condition of the $q$-dilogarithm datum, whose operator form is the Faddeev–Kashaev pentagon $\Phi(\mathsf P)\Phi(\mathsf Q) = \Phi(\mathsf Q)\Phi(\mathsf P+\mathsf Q)\Phi(\mathsf P)$ ([the $q$-dilogarithm pentagon as the monoidal associator axiom](#rem:q-dilogarithm-pentagon-associator)).

A third, braided guise is in the literature at a root of unity. McPhail-Snyder and Reshetikhin show that the holonomy braiding of $U_\xi(\mathfrak{sl}_2)$ at a positive, non-pinched, log-colored crossing factors as $\tfrac1N Z_b(Z_r \otimes Z_l) Z_t$, each factor defined by a quantum dilogarithm \cite[§4.3, Thm. 4.5, eq. (4.19)]{mcphail-snyder-reshetikhin2025}, and that these braiding operators satisfy a holonomy Yang--Baxter equation for admissible colorings \cite[§4.4, Thm. 4.7]{mcphail-snyder-reshetikhin2025}. That is a statement about the braiding at a root of unity; it does not supply the categorical-to-scalar descent read here.
