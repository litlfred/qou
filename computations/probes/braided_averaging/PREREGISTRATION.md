# Relabelling-averaged connected channel (bean qou-3q7t), preregistration

Written 2026-12-05 ~10:58Z, before any number below was computed. Thread "Explore braided averaging for
constants"; owner tapped "Yes, preregister and probe" (10:53Z). Owner idea: braided-monoidal averaging with
divided powers when several outcomes must be braided together.

## Why only the projection is averaged
The Ocneanu trace is a trace, so conjugating the channel word W by any invertible T_v leaves tr_D(W)
unchanged: averaging the whole word over conjugates does nothing. The one step of the #11772 rule that is
NOT conjugation-invariant is the connected projection P_conn (keep T_w with full standard support), because
"standard support" depends on the order in which the A identical nucleon strands are labelled. The outcomes
to be braided together are the A! labellings.

## Rule (fixed now)
For W in H_A(q) (s² = h s + 1, h = q − 1/q), and v in S_A with reduced word T_v:

  C̄_A(W) = Σ_v μ(v) · tr_D( P_conn( T_v W T_v⁻¹ ) ) / tr_D(T_c),

* primary weight μ(v) = q^{2ℓ(v)} / Σ_u q^{2ℓ(u)} (Poincaré/Mallows weight; Σ_u q^{2ℓ(u)} = [A]_{q²}!,
  the q-divided-power denominator; it is the weight in the q-symmetriser Σ q^{ℓ(v)}T_v whose square norm
  is Σ q^{2ℓ});
* arm (u): uniform μ(v) = 1/A! (classical average, labelled);
* tr_D Ocneanu, z_D = q³/(q²+1); P_conn and tr_D(T_c) exactly as #11772; B = E⁺(A)·C̄_A with the same
  E⁺(A) = m_e [3A/2][3A/2+1]/3. Nothing new in the energy.
* Words: primary W = c^(A+1) (preregistered in #11772); word-sensitivity set Δ²σ₁ and the chain
  σ₁³σ₂³⋯ (all three equal σ³ at A = 2). A = 2..6.

## Predictions (stated before computing)
P0. A = 2 is unchanged (the only nontrivial relabelling conjugates σ³ by σ, which commutes): C̄_2 = 1 + h².
P1. Averaging reduces the spread between the three words at A = 3 and 4 (ratio max/min of B smaller than
    in #11772: 7.427/2.764 at A = 3, 28.19/9.43 at A = 4).
P2. The runaway at A = 5, 6 persists for c^(A+1) (averaging a projection of a word whose full trace grows
    like the Jones polynomial of T(A, A+1) is not expected to saturate). If P2 holds: scope-(a) negative.
P3. Primary and uniform arms differ by less than 10 % at q₀ (q₀ near 1).

## Labels
Measured AME values enter only the comparison column. No result is scored or wired. Any variant after
the first run is labelled post hoc.
