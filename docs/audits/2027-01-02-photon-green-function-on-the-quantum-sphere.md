# The Green function of E*E on the quantum sphere between two charges

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.

Reading under test (swarm manager #2, after the owner: "photon is an operator on QU"): the operator
belongs to the photon, a neutral field, so it acts on functions (weight 0). There E*E has levels
q[k][k+1] with the book's star (charged-Dirac note, §11). The charges sit at the two vertices, in front:
the exchange between A and B is Q_A Q_B times the inverse of E*E. The exchange must not pick a level.

## 1. Rules, fixed before computing

- **G1. Operator and functions.** The book's L on K[ζ], ζ = βγ, with levels lam(k) = [k]_{q⁻²}[k+1]_{q²}
  = q[k][k+1], and eigenpolynomials p_k (`OqSU2LittleQJacobiBasis.lean`: `lam`, `lapX`, `jacobiPoly`).
  These are the book's zonal functions (functions of the height only).
- **G2. Normalisation.** The book's Haar state, with moments qSqNum(m)·h(ζ^m) = (−q)^m
  (`haarState_moment`), and the Haar norm h(p_k²) (`haarState_jacobiPoly_sq_eq`). The weight of level k
  between places x and y is p_k(x)p_k(y)/h(p_k²).
- **G3. Level 0.** Removed, because L kills constants: the Green function is taken on the complement of
  the constants, which is total charge zero on a closed sphere.
- **G4. Places.** The Haar state is carried by points of the spectrum of ζ. I find them from the
  moments, not by assumption. I compute G(x, y) = Σ_{k≥1} p_k(x)p_k(y)/(h(p_k²)·lam(k)) at the
  classical point (ζ = 0, the one character) and at the largest point of the support, for the
  three pairs: same classical point, same other point, and one of each.
- **G5.** Report convergence for q > 1, a closed form if it telescopes, and which levels dominate.
  Only after that, compare with the swarm manager's numbers for plain values. No comparison with α is
  made.
