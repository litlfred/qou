# F12h pre-registration: is there a def-level reason for premise C (idempotent normalisation)?

Written 2026-12-01, before computing. Lead task. The owner chose option 3 on the slot card and
said *"Keep research all angles"*. F12g (#10582, merged) reduced the slot (a-0) to

> premise C: the j-cable weight in the slot is the idempotent normaliser 1/P_{S_j}(q²), not the
> Markov trace τ(P_j) = [j+1]/[2]^j.

Hypotheses, each with a fixed test:
- K1 (Karoubi envelope, categorical dimension). In the idempotent completion, the object
  (V^{⊗j}, e_j) has categorical dimension [j+1], with normalised value [j+1]/[2]^j = τ(P_j).
  If so, the categorical trace gives τ(P_j), and premise C is NOT supplied by that route.
- K2 (symmetric-algebra / Frobenius trace). The Hecke algebra H_j has the canonical
  symmetrising trace τ₀(T_w) = δ_{w,1}. Is τ₀(y_j/P_{S_j}(q²)) = 1/P_{S_j}(q²) exactly?
  And is τ₀ the Ocneanu/Markov trace at z = 0?
  If both hold, premise C ⟺ "the slot weighs cables with τ₀ (z = 0)".
- K3. Compare with the def's trace, convention D: z_D = q³/(q²+1).
  - The verdict is DERIVED only if the def already uses τ₀ (z = 0) for the slot.
  - Otherwise it is CHOSEN, with the exact reformulation "slot trace z = 0 vs mass trace z_D".

Checks: exact sympy in the regular representation of H_2, H_3 and H_4 (T_w basis); a Lean
identity for H_2.
