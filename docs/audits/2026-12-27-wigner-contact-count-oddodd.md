# The contact-counted Wigner energy does not give the T = 0 pn pair term (bean qou-8d6i)

Date 2026-12-27. Follow-on to `docs/audits/2026-12-19-np-pair-double-difference.md`. Scope (a). Nothing wired.

**Question.** The 2026-12-19 probe left one item open: a derived T = 0 pn pair term that falls with A. Does the exact
contact-counted Wigner energy of prop:wigner-coefficient-from-channel-split supply it?

**Method** (preregistered: `computations/probes/wigner_contact_count_oddodd/PREREGISTRATION.md`). In the double difference
D(Z) = B(Z,Z) − B(Z−1,Z) − B(Z,Z−1) + B(Z−1,Z−1):
* the two odd-A neighbours have D(λ) = 15 and S = T = 1/2, so their spin-isospin bracket is 0;
* the even-even term has D(λ) = 0 and S = T = 0;
* the SU(4) part is affine in A and cancels.

That leaves only the odd-odd shape (m+1, m+1, m, m), with D(λ) = 20, which gives

    D_W(A) = 6Aκ_W / (3A² + 12A − 20).

The shape counts and both cancellations are proved in Lean (`QOU/Nuclear/WignerOddOddDoubleDifference.lean`, sorry-free).

**Result.** κ_W = (32/3)(b_pair − b_like) = 5.15 MeV.
* D_W is positive (W1 held). It is 13 to 18 times below D_AME at all 13 nuclei, A = 10 to 58 (W2 failed).
* Its fall from A = 10 to 58 is a factor 4.64 against the measured 3.10 (W3 failed).
* The κ implied by the measurement is about 63 MeV (W4 failed).
Table in `computations/probes/wigner_contact_count_oddodd/RESULTS.md`.

**Reading.** Contact counting fixes the sign and the A-shape without a free parameter. But the edge-weight gap
b_pair − b_like = 0.48 MeV is about 12 times too small to be the T = 0 pair binding, and the shape is steeper than measured.
Both points are recorded as scope (a). They constrain this construction, not the ingredient. Not excluded:
* a larger pn/like edge-weight gap from a source other than the channel split;
* uneven contact counting (contacts concentrated on the odd pair rather than spread evenly);
* a term outside contact counting.

The post-hoc nearness of 63 MeV to [5]_q! m_e = 67.1 MeV (bean qou-wg3c) is noted only as a selection hazard.
