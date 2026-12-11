# F18b pre-registration: braid relations ↔ dilog identities (quasi-R-matrix test)

Committed before any F18b computation. Owner, verbatim (relayed by the lead): *"in any case, there are
some rules on polylog vars / coefficients? do we see in braid relations?"*; owner rule (#10604):
*"formalize first.... only reduce fittings from here on out.. do not add"*. Lean before numerics; no new
fitted or selected quantity.

## Hypothesis H (fixed here)

Our slot series E(x) = Σ_j (x/h)^j / P_{S_j}(q²), P_{S_j}(q²) = q^{j(j−1)/2}[j]!, is Lusztig's
quasi-R-matrix of U_q(sl₂), Θ = Σ_n (−1)^n q^{−n(n−1)/2} (q − q⁻¹)^n/[n]! · Fⁿ ⊗ Eⁿ, coefficient by
coefficient under x ↦ −h²·(F ⊗ E). The R-matrix is R = q^{H⊗H/2}·(quasi-R factor), Ř = P∘R.

## Tests

- B1 (Lean, finite): on V = ℂ² the corpus generator, diagonal q on v₊v₊ and v₋v₋ and block
  [[0,1],[1,h]] on (v₊v₋, v₋v₊), equals q^{1/2}·P∘q^{H⊗H/2}(1 + h E⊗F) entrywise, and satisfies
  σ² = hσ + 1.
- B2 (Lean, finite): that 4×4 Ř satisfies the braid relation on V^{⊗3} (8×8).
- B3 (sympy, exact): on V₁ ⊗ V₁ (spin 1 = the symmetric 2-cable), take Ř with a free second
  coefficient c₂ in 1 + c₁ E⊗F + c₂ (E⊗F)², c₁ = h. Prediction: the braid relation on V₁^{⊗3} holds
  iff c₂ = q^{−1}h²/[2]! (the quasi-R value), i.e. the braid relation FORCES the 2-cable coefficient, which
  is 1/P_{S₂}(q²) up to the h² fugacity and the bar map.
- B4 (sympy): same at spin 3/2 (3-cable), c₃ forced. Report if infeasible.
- B5: the q-commutation of the arguments used in the proof of (Δ⊗1)Θ = Θ₁₃Θ₂₃-type factorisation:
  U = F⊗K⊗E-type pieces with UV = q^{±2}VU, forced by KEK⁻¹ = q²E. State it; check numerically in V^{⊗3}.

## Decision rules

- If B3 forces c₂ to the quasi-R value: the cable coefficients of E are DERIVED from the braid relation
  (given c₁ from the 2-dim Hecke block). Premise C's numbers are then braid-forced. Whether the
  slot's SCALAR evaluation (the character x on F⊗E) is forced is a separate question and is reported
  as CHOSEN unless a rule fixes it.
- If B3 leaves c₂ free or forces another value: REFUTED.
- The per-level product is the q-exponential's product formula (F18 P1); report its link to the
  ribbon twist (F12g) without re-deriving.
