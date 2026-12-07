# F8l pre-registration: the half-crossing reading of the tree prefactor q

Written 2026-12-01, before any formalisation. The lead chose option 1 of the F8h card (#10586,
merged): pursue the half-crossing reading. The owner rule of 2026-12-01 (owner-rulings #10604,
verbatim: "formalize first.... only reduce fittings from here on out.. do not add") applies. The
route must derive the prefactor q or report failure. Any added choice is reported, not adopted.

Question: is there one mechanism that produces the bar-odd prefactor q in both trees?
- EW: q·([2]/2)[4][6][8]
- EM: q[9][10]
Both have the bar defect T(q)/T(q⁻¹) = q² (corpus `EwVevGaps.ewTreeF_bar`, `emTreeF_bar`). F8h
showed q² = (z_D/z̄_D)^{1/2}, i.e. half of one crossing's Markov bar defect.

Fixed now:
- Mechanism tested: framing. In convention D, the loop-normalised curl on a fundamental strand is
  θ = [2]·z_D. Its bar image is [2]·z̄_D, with z̄_D = z_D − h.
- What a derivation must give: an exponent n, computed from the sector's own data with no
  per-sector choice, such that the framing factor θ^{n/2} equals q, i.e. n = 1, in both sectors.
- Candidate counts, each read off the carrier data already in the corpus:
  - EW carriers: T(2,4), T(2,6), T(2,8).
  - EM carriers: T(2,9), T(3,5).
  - Counts: number of carriers; carrier pairs (the lead's "one half-twist per carrier pair");
    link components; total crossings (= writhe of the positive braid words); total Seifert genus.
- Integrality: a closed framed link has integer framings, so framing contributes θ^m with m ∈ ℤ.

Decision rule:
- If some listed count is 1 in both sectors, or framing can produce q¹: DERIVED via that count.
- Otherwise: REPORT FAILURE. Name the obstruction. Record that "one half-twist per sector" would
  be a new selection, which the owner rule forbids adopting.
- v_weak and α_EM residuals are diagnostics only and are not used.
- Option 3 of F8h (bar-even loop h²) is a content change and needs an owner ruling. It is noted,
  not applied.
