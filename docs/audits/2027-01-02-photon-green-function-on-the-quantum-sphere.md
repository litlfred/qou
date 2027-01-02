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

## 2. Results

Script `scripts/photon_green_function_check.py`: exact rationals, the book's definitions, q = 3/2 and
q = 11/10.

- **Support of the Haar state (G4).** The book's moments are reproduced by the points
  ζ_n = −q⁻¹q^(−2n), n = 0, 1, 2, …, with weights (1 − q⁻²)q^(−2n); checked for m ≤ 5. They
  accumulate at ζ = 0, the classical point (the one character). The other end of the support is ζ₀ = −1/q: the opposite pole at q = 1, where the classical value is −1. The
  script also checks that each p_k is an eigenvector of L with level lam(k) = q[k][k+1].
- **Same classical point, G(0, 0): diverges.** The level-k term tends to a constant, 1 − q⁻² (0.5556…
  at q = 3/2). So the sum grows linearly in the number of levels. This is the coincident-point
  divergence of a Green function, here linear. No level is picked; it needs a cut-off.
- **One charge at each place, G(0, ζ₀) = −q⁻² (numerically exact).** The partial sums converge
  superexponentially, with alternating signs. At q = 3/2 the sum differs from −q⁻² by 8e−17 after 8
  levels and by 5e−33 after 12. At q = 11/10 it differs by 4e−5 after 8 and by 6e−9 after 12. Proof not
  written; candidate for Lean. The level-1 term alone is −0.505 of the total −0.444 (q = 3/2), and the
  level-9 term is −8e−17.
- **Same other end, G(ζ₀, ζ₀):** converges to 0.230329147048646… (q = 3/2) and 1.2513233… (q = 11/10).
  Closed form in §4.

## 3. Reading

- **Low levels dominate, the more so the larger q.** At q = 3/2 level 9 contributes below 1e−16 to the
  mixed sum. At q = 11/10 it still contributes −4.6e−5, and level 4 gives 8 %. **Level 9 has no reason
  here** in either case. The one divergent case is carried by the top levels and picks none.
- **Comparison with the swarm manager's plain numbers, made only now.** With plain values (no place
  weight) the sum is Σ 1/(q[k][k+1]) = q⁻². The true zonal values give, for one charge at each place,
  exactly −q⁻²: the same size with the opposite sign. For the same place the true values confirm the
  linear divergence, with term 1 − q⁻². The alternating guess with [2k+1] does not occur: the true
  mixed sum converges.
- **What this leaves.** The photon-operator reading supplies the charges in front, as Q_A Q_B, and the
  factor q in the levels. Its values are of order 1. **But −q⁻² alone is not yet the energy of two
  charges.** G is fixed only after level 0 is removed, which is a choice of constant. Only for charges
  that add up to zero is the sum of all four terms free of that constant, and that sum contains G(0, 0),
  which diverges.
  If 1/α is to appear, its size must come from the normalisation of the charge or of the vertex, not
  from the spectrum. So the only open question is: **what fixes the normalisation of a charge at a
  vertex?** This note does not answer it.

## 4. Proof and closed forms (checker, 2027-01-02; identity re-checked here)

Put r = q⁻². At the support points z_n = −rⁿ/q, with weights w_n = (1 − r)rⁿ, L is a nearest-neighbour
operator:

  w_n (Lf)(z_n) = c_n (f_n − f_{n+1}) + c_{n−1} (f_n − f_{n−1}),   c_n = (1 − r^{n+1})/(1 − r),   c_{−1} = 0.

I re-checked this identity symbolically, in q and t = rⁿ, for f = X^m with m = 1, …, 5, using the book's
lam and subd. c_{−1} = 0 comes out by itself at n = 0.

*Proof for every m, by hand.* The book's entries are lam(m) = q[m][m+1] and
subd(m − 1) = [m]_{q⁻²}·q·[m]_{q²} (unnormalised sums) = q[m]². Take f = ζ^m and z = z_n = −t/q with t = rⁿ.
Then f_{n±1} = r^{±m} z^m, and L ζ^m = q[m]² ζ^{m−1} + q[m][m+1] ζ^m. Divide both sides by z^m and
multiply by (1 − r). The left side becomes (1 − r)²(−q·q[m]² + t·q[m][m+1]). The right side becomes
(1 − r^m) + (1 − r^{−m}) − t(r − r^{m+1} + 1 − r^{−m}). Compare the two coefficients, using
(1 − r)² = q⁻²(q − q⁻¹)²:
- constant: −(q − q⁻¹)²[m]² = −(q^m − q^{−m})² = 2 − r^m − r^{−m};
- coefficient of t: q⁻¹(q^m − q^{−m})(q^{m+1} − q^{−m−1}) = q⁻¹(q^{2m+1} + q^{−2m−1} − q − q⁻¹)
  = q^{2m} + q^{−2m−2} − 1 − q^{−2} = −(r − r^{m+1} + 1 − r^{−m}).
Both agree, so the identity holds for every m, and by linearity for every polynomial. The inverse of
a nearest-neighbour operator on a line, on functions of mean 0, is the standard sum over links (the
effective-resistance formula), which gives the three values below. That step is by hand, not in Lean. On a line of places, the inverse on functions of mean 0 is a sum over the links, with
W_j = r^{j+1} the Haar weight beyond link j:

- **Opposite ends:** G(0, ζ₀) = −Σ_j W_j(1 − W_j)/c_j = −(1 − r)Σ_j r^{j+1} = −r = **−q⁻²**, exactly.
- **Same end ζ₀:** G(ζ₀, ζ₀) = Σ_j W_j²/c_j = (1 − r) Σ_{j≥1} r^{2j}/(1 − r^j). This gives 0.230329147048646
  at q = 3/2 and 1.251323306 at q = 11/10 (re-computed with mpmath), as in §2.
- **Same classical point:** G(0, 0) = (1 − r) Σ_j (1 − r^{j+1}) diverges; each link adds 1 − r in the
  limit, which is the term 1 − q⁻² of §2.

So −q⁻² is proved by hand **up to one exchange of limits** (checker). The sum over links is the inverse
operator. The sum over levels equals it because the polynomials are dense, the places being bounded. But
the place 0 is a limit of places and carries no weight, so one also needs the level sum to converge there
uniformly enough to pass to the limit. The numbers show fast alternating convergence (§2). A written proof
must add that step. A Lean target: the identity above is a ring identity per m, with [m] as sums.
