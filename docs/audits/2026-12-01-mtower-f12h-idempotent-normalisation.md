# M_tower F12h: premise C is the canonical symmetrising trace τ₀, i.e. the Markov trace at z = 0, which the def does not use. CHOSEN

2026-12-01. Lead task (option 3 of the F12g slot card). Owner: *"Keep research all angles"*.
Pre-registered in `computations/probes/mtower/f12h_preregistration.md`.
- Probe: `f12h_trace_probe.py`, 9/9 PASS. Exact sympy in the regular representation of H₂, H₃
  and H₄, T_w basis, balanced normalisation T_s² = 1 + hT_s.
- Lean: `f12h_trace_h2.lean`, lean-direct exit 0, standard axioms only, no sorry.

Premise C (F12g, #10582): the j-cable weight in the slot is 1/P_{S_j}(q²), not τ(P_j).

## K1. Karoubi envelope / categorical dimension: does NOT supply C

In the idempotent completion the symmetric cable is the object (V^{⊗j}, e_j). Its categorical
(quantum) dimension is [j+1]. Normalised by [2]^j, as the def's trace is, this is
τ(P_j) = [j+1]/[2]^j (F12c), not 1/P_{S_j}(q²). The ribbon-categorical weight of the object is
the Markov value.

## K2. The canonical symmetrising (Frobenius) trace DOES give C, exactly

The Hecke algebra is a symmetric algebra, with canonical trace τ₀(T_w) = δ_{w,1}.
- For the symmetriser y_j = Σ_w q^{ℓ(w)} T_w: y_j² = P_{S_j}(q²)·y_j, and
  **τ₀(y_j / P_{S_j}(q²)) = 1/P_{S_j}(q²)**. Verified exactly for j = 2, 3, 4.
- τ₀ is the Ocneanu/Markov trace at **z = 0**. For x ∈ H_{n−1}, x·T_{s_{n−1}} expands in T_w
  with w ≠ 1, so τ₀(x T_{s_{n−1}}) = 0 = z·τ₀(x) at z = 0.
- On H₂ (Lean): tr_z(e₂) = (1 + qz)/(1 + q²).
  - It equals 1/P_{S₂}(q²) **iff z = 0** (`trz_e_eq_iff`).
  - At convention D, z_D = q³/(q²+1), it equals (q⁴ + q² + 1)/(q² + 1)² = τ(P₂)
    (`trz_e_D`).

So premise C ⟺ **"the slot weighs symmetric cables with the canonical trace τ₀, the Markov
trace at z = 0"**. The mass and binding channels use z_D, convention D, which is canonical by
ruling. In `docs/coordination/trace-convention-registry.json` no channel uses z = 0.

## Verdict: CHOSEN, with an exact reformulation

No route the def already takes gives C:
- the categorical dimension gives τ(P_j);
- the def's trace (z_D) gives τ(P_j).
C holds exactly under the Hecke algebra's own Frobenius form τ₀. So C is equivalent to letting
the slot use a second trace (z = 0) beside the mass trace (z_D). That is a definite, checkable
choice, and it touches the convention-D ruling. If the owner wants (a-0) to become a theorem,
the cleanest premise is:

> **"The slot's colour/cable weight is the symmetric-algebra (Frobenius) trace τ₀ of H_j."**

Under that premise, E(x) = Σ_j (x/h)^j τ₀(e_j) follows exactly from F12g's identities.
