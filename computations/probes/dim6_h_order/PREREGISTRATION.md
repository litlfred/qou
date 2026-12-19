# Preregistration: h-order of vertex words and of dimension-6 operator classes

Written 2026-12-13 before any code in this directory was run. Bean `qou-ase8`.
Scope (a): exact arithmetic over Z[h], no measured value, nothing wired, no Derived claim.

## Definitions (fixed before running)

* H_n over Z[h], generators T_i with T_i^2 = 1 + h T_i (repo convention sigma^2 = (q - q^-1) sigma + 1), so T_i^-1 = T_i - h.
* Positive (Matsumoto) section: pi -> T_pi, well defined because of the braid relations alone.
  Negative section: pi -> (T_{pi^-1})^-1.
* ord+(w) = h-adic valuation of D+(w) = w - T_{pi(w)}; ord-(w) likewise with the negative section.
  For a linear combination (photon word) the section is applied term by term.
  infinity means w equals its section exactly.
* Connected part of an ordered product of generators g_1..g_k: C = D(g_1)...D(g_k)
  (inclusion-exclusion over which factors are replaced by their sections; it equals the product of departures).
  Connected order = val_h(C). Leading symbol L_j = coefficient of h^{v_j} in D(g_j), an element of Z[S_n].

## Claims tested

1. val_h(C) >= sum_j ord(g_j) always; equality iff prod_j L_j != 0 in Z[S_n]. (Pass: holds on every product below.)
2. Plain ord of a product is NOT additive: ord(xy) >= min(ord x, ord y, 1). (Pass: at least one product with plain ord 1 and k >= 2.)
3. For each dimension-6 Warsaw class (Grzadkowski et al. 2010): a tree topology from the
   Arzt-Einhorn-Wudka classification is mapped to a product of corpus generator words
   (a Reading, stated per row), and its connected order is reported. Classes whose
   generators include a covariant derivative D or a Yukawa vertex word have no corpus word
   and are reported as GAPS, not as suppressed.

Words: sigma0, sigma0^-1, V = sigma0 sigma1^-1, V^2, V^3, electron e = sigma0 sigma1 sigma0,
W = sigma0^4, Z-word sigma0^6, H-word sigma0^8, photon word (phi symbolic, linear),
products on shared strands (H_3) and disjoint strands (H_4 / H_6).

Negatives are reported as they come. No threshold is tuned after seeing output.
