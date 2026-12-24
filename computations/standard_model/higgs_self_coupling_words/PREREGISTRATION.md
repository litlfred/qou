# Preregistration: Higgs self-coupling and Higgs–gauge vertex words (bean qou-6pq2)

Written and committed before `probe.py` runs. Thread "Derive Higgs prefactor and weak-scale integer",
issue #14072 follow-up, epic `qou-4iop`. Scope (a): exact construction plus Readings. No Derived claim,
nothing wired, no measured value enters any word or Lean statement.

## Objects (corpus, not chosen here)
- Hecke algebra H_n over Z[q, q^-1], sigma_i^2 = 1 + h sigma_i, h = q - q^-1 (exact integer Laurent arithmetic).
- Leg words from the triplet postulate (N12, class EWHiggsTorusLinkTriplet): H = sigma^8 (T(2,8)),
  W = sigma^4 (T(2,4)), Z = sigma^6 (T(2,6)). All three are pure braids: classical image 1.
- Grammar of PR #14068 / #14082: plain order and connected order = (q-1)-valuation of the element minus
  its classical image, resp. of the connected (inclusion–exclusion) part.

## Choice made here (a Reading, candidate N-table row)
A k-leg vertex is the chain of its k leg words on consecutive crossings of H_{k+1}:
  V(l_0,...,l_{k-1}) = l_0(sigma_0) l_1(sigma_1) ... l_{k-1}(sigma_{k-1}).
Second ordering, also computed: even crossings first, then odd (sigma_0, sigma_2, ..., sigma_1, sigma_3, ...).
Words: HHH = (H,H,H), HHHH = (H,H,H,H), HWW = (W,H,W), HZZ = (Z,H,Z), HHWW = (W,H,H,W), HHZZ = (Z,H,H,Z).

## Questions and decision rules (fixed now)
Q1. Plain order and connected order of each word, both orderings. Expectation (stated before running):
    plain order 1, connected order = number of legs; leading connected symbol = (prod k_i) * s_0 s_1 ... with
    sigma^(2k) = 1 + k h sigma + O(h^2). Report whatever comes out.
Q2. Universality: is the leading-symbol factor for adding one Higgs leg the same for H, W and Z vertices
    (HHHH/HHH, HHWW/HWW, HHZZ/HZZ)? The SM has one universal factor 1/v (all from one potential).
Q3. Comparison only (never in a proof): the Reading "vertex strength proportional to the leading
    connected coefficient" predicts g_HWW/g_HZZ = (2*2)/(3*3) = 4/9. The SM Feynman-rule ratio is
    g m_W / (g m_Z / cos theta_W) = m_W^2/m_Z^2 (on-shell). Decision: within 1 % = consistent; otherwise a
    scope-(a) negative for this Reading. Also report the alternative "coupling proportional to sqrt of
    leading coefficient" (2/3) with the same rule; that alternative is named now, before the run.
Q4. Ordering: do the two orderings give the same orders and leading coefficients?

No other comparisons. Any Lean added states only exact algebra (leading-order expansions), sorry-free.
