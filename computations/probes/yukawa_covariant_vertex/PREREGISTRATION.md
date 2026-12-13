# Preregistration: candidate vertex words for the Yukawa vertex f f H and the covariant derivative D

Written and committed before any computation. Thread "Build Yukawa and covariant-derivative vertex words",
2026-12-13. Follows the definitions of PR #14068 (`computations/probes/dim6_h_order/PREREGISTRATION.md`).

## Question

PR #14068 found four of the eight dimension-6 Warsaw classes unrealised (psi^2 H^3, psi^2 X H need a
Yukawa vertex word; H^4 D^2, psi^2 H^2 D need a covariant-derivative word). Build candidates from corpus
objects only, compute their h-order exactly, and say which classes they then realise, at which order.

## Ring and measures (fixed now)

* Hecke algebra H_n over Z[q, q^-1], sigma_i^2 = 1 + h sigma_i, h = q - q^-1 (repo convention).
  Exact integer Laurent polynomials. No floating point, no measured value anywhere.
* Classical image cl(x): replace every coefficient by its value at q = 1, keep the positive section
  T_pi. Departure D(x) = x - cl(x). Order ord(x) = (q-1)-adic valuation of D(x).
  Since h = (q-1)(q+1)/q, the h-valuation equals the (q-1)-valuation; the h-leading symbol is the
  (q-1)-leading symbol divided by 2^ord. Both reported. For a braid word this agrees with ord+ of #14068.
* Connected part of a product g_1...g_k: prod_j D(g_j); connected order = its valuation. Leading symbol
  product in Z[S_n] tested for zero (zero divisor = the class vanishes, not suppressed).
* Projectors are used unnormalised: Pi_R(s_i) = q - sigma_i = [2] P_R, Pi_L(s_i) = sigma_i + q^-1 = [2] P_L.
  [2] = 2 at q = 1, so valuations are unchanged.

## Candidates (Readings; corpus source in brackets)

Yukawa f f H:
* Y1 = Pi_L(s0) Pi_R(s1) on H_3: the matter strand meets the Higgs strand at crossing 0 on its left line
  and at crossing 1 on its right line (chirality flip). [P_L, P_R: `Confinement/RightHandedSingletChannel.lean`,
  `LeftLineDefinition.lean`; NCG reading: Yukawa = finite Dirac operator between the L and R sheets.]
* Y2 = sigma0^8 * J2, J2 = sigma1 sigma0^2 sigma1, on H_3: the fermion strand (strand 2) encircles the Higgs
  pair whose word is the T(2,8) word sigma0^8. Owner idea "braid as a graph; tower when it goes through a
  particle interaction": J2 is the Jucys-Murphy element of the tower step H_2 in H_3.
* Y3 = Pi_L(s0) sigma1^8 Pi_R(s0) on H_3: left line in, Higgs knot word on strands (1,2), right line out.

Covariant derivative D:
* D1 = J2 - 1 (Jucys-Murphy / KZ holonomy of the new strand around the tower H_2 in H_3).
  Expected classical shadow of (J2-1)/h: the classical JM element (0 2) + (1 2).
* D2 = sigma0^2 - 1 = h sigma0 (one pure-braid generator; Drinfeld-Kohno infinitesimal holonomy).
* D3 = ad_V(x) = Vx - xV, V = sigma0 sigma1^-1 the chiral letter, applied to the electron word
  e = sigma0 sigma1 sigma0 and to the photon's chiral letter itself (control: ad_V(V) = 0).

## Class Readings (my choice, from tree/loop topology; vertex count is built in)

| class | Reading |
|---|---|
| psi^2 H^3 | Y1 * sigma1^8 * sigma0^8 ; also Y2, Y3 in place of Y1 |
| psi^2 X H | Y1 * V * V ; also Y2, Y3 |
| H^4 D^2 | D1 * D1 * sigma0^8 |
| psi^2 H^2 D | D1 * sigma0^8 * V |

## What counts as a result

* For each candidate: ord, leading symbol, and whether it is zero. A candidate whose departure is zero
  (ord = infinity) is reported as "classical, not a vertex at any order".
* For each class: connected order and whether the leading-symbol product is zero. Prediction from #14068's
  inequality: connected order = sum of factor orders unless the leading symbols multiply to zero.
* Positive or negative, the result is reported. Nothing is wired; no Lean class is claimed by this probe.
