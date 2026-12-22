# Preregistration 2: nucleus-level quantum averages for the asymmetry A-law (2026-12-13)

Follow-up to `../qhaar_edge_asymmetry/` (PR #14131), owner "keep exploring". Bean `qou-o16c`, issue #14127.
Committed before any number below is computed.

## Why the nucleus level, and what it can change
Edge-level averages are A-independent constants (PR #14131, P2). An A-law needs an object that sees the nucleus.

* **S (structural, stated before running).** The q-Haar invariant state averages an operator over an
  irrep of U_q(sl₂). For an invariant (central) operator the average is its eigenvalue, whatever the
  weighting (Schur's lemma; Woronowicz 1987 orthogonality). So "taking the unpolarised mean over the
  isobaric multiplet with the Haar state" adds nothing beyond choosing which central element represents
  the isospin energy. The only freedom is that choice.
* Choices already tested: q-Casimir [T][T+1] (two-coupling audit Addendum 3: spread 11.2, overshoots);
  dim_q(0,T,0) (Addendum 4(2): spread 1962).
* **C1 (new, the corpus's own algebra).** The corpus works in the Hecke algebra H_A(q), so the natural
  q-analogue of Dirac's pair sum Σ t_ij is the sum of Jucys–Murphy elements, eigenvalue
  J_q = Σ_boxes q^c [c]_q on the two-row isospin shape (A/2+T, A/2−T); J_1 = Σ c. Unlike the U_q
  Casimir it depends on A as well as T. Effective coupling factor
  f(A,T) = (J_q(A,T) − J_q(A,0)) / (J_1(A,T) − J_1(A,0)), at q = q₀, band medians A = 28, 65, 120, 200 and
  T = 2.6, 4.643, 9.5, 18.5 (as in Addendum 4(2)).

## Prediction and decision rule
* **P1.** f grows roughly like q^{A/2}: at A = 200 it is above 100, so g_needed/f has spread ≫ 1.3 (overshoot,
  like Addendum 3). Expected: fail.
* Pass only if spread(g_needed/f) ≤ 1.3 with g_needed = 85.4, 80.2, 55.0, 32.3 E₀ (#13724, comparison only).
* No new parameter, no fractional power of q (that would be selection). Nothing wired either way.
