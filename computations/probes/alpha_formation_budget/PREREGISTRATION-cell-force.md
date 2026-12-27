# Preregistration: α formation with the pairing force that includes the surrounding nucleons

Bean `qou-o6v0`. Committed before the code and before the matrix was generated. **Conditional test.** The
candidate force comes from the pairing thread (`PREREGISTRATION-2-background.md` of its probe, commit
`cf25fa9bec`). It adds to the bond the triangles, tetrahedra and octahedra that a pair completes with its
neighbours. **It leaves out the cost of two nucleons on one site**, which in first order is about 40 times
larger and repulsive. If the attraction does not survive that cost, this test says nothing.

## Rule

Exactly the rule of `PREREGISTRATION-model-force.md`; only the matrix `M` changes, to the one that probe
calls "all cells" (its functions, unchanged, at `A = 208`). Nothing is chosen here.

## Predictions

* N1: `S(²¹²Po)` is larger than with the bond alone (0.0023).
* N2: `S(²¹²Po)` stays more than a factor 5 below 0.069, the needed value with the bond edge.
* N3: the ratio of ²¹²Po to ²¹⁰Po stays below 1 (needed 9.5).

Reason for N2 and N3, by hand: the matrix has a largest eigenvalue of about 0.6 MeV, while moving a pair to
the next orbit costs about 3 MeV, so the pairs stay mostly in one orbit.
