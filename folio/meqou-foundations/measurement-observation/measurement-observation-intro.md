This chapter treats measurement as an operation inside the state bundle rather than a postulate added from outside. The familiar picture is an observer who projects a quantum state and reads off one definite outcome. In the QOU framework the projection is carried by the fibre functor $\tau : \mathbf{C} \to \mathrm{Vect}_{\mathbb{C}}$, which extracts a complex vector space from the categorical state, and an [observation](#def:observation) acts on the braid that the state bundle carries over the :refterm[brane]{#meqou-annexes:brane}.

The chapter does not derive decoherence, the Born rule or the von Neumann measurement model. Its main results are narrower and concrete:

1. A :refterm[Hecke]{#meqou-annexes:hecke-algebra} generator splits a pair of strands into two eigenspaces, with eigenvalue gap $q + q^{-1}$. Sorting a permutation needs as many crossings as it has inversions, so with this gap as the cost of a crossing the total cost is fixed ([sorting energy](#prop:sorting-color-energy)).
2. An observation run over a finite window of discrete steps has an error that splits in two: a dynamical switching residual, which smoothing reduces, and a Berry holonomy floor, which it cannot ([the observational uncertainty split](#thm:adiabatic-boundary-observational-uncertainty)).
3. The curvature of a face is its holonomy minus one ([twisted face](#prop:twisted-plaquette-curvature)), and the phase difference of two paths with the same ends does not depend on the gauge ([two paths](#prop:double-slit-aharonov-bohm)).
4. No assignment of fixed values $\pm 1$ can reproduce the products that the quantum operators give ([three-party and contextuality laws](#thm:ghz-peres-mermin-and-su2-braid)).
5. Every observable on finite clusters has exactly one expansion into cell terms ([cell expansion](#thm:cell-expansion-exhaustive)). For an observable that adds over separate parts, only connected clusters contribute ([separable observables](#thm:cell-expansion-connected)).

The remaining blocks are definitions, readings and steps toward these results.
