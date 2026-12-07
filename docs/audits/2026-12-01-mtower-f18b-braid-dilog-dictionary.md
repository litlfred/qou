# M_tower F18b: the braid relation forces the polylog's cable coefficients — the slot series is the quasi-R-matrix

2026-12-01. Owner, verbatim (relayed): *"in any case, there are some rules on polylog vars / coefficients?
do we see in braid relations?"*. Owner rule (#10604): *"formalize first.... only reduce fittings from here on
out.. do not add"*. Pre-registered in `computations/probes/mtower/f18b_preregistration.md` (committed first).
- Lean: `computations/probes/mtower/f18b_braid_dilog.lean` (spin ½; see the PR for the lean-direct result).
- Probe: `f18b_cable_forcing_probe.py`, 12/12 PASS, exact sympy (symbolic q, or exact rational q), no floats.

Probe only; no paper or production change. Nothing fitted, nothing selected.

## Result

Our slot series E(x) = Σ_j (x/h)^j / P_{S_j}(q²) is, coefficient by coefficient, the bar image of the
quasi-R-matrix of U_q(sl₂), R = q^{H⊗H/2} · Σ_n c_n Eⁿ ⊗ Fⁿ:

    c̄_n = (−1)ⁿ h²ⁿ · [xⁿ]E(x),     c_n = q^{n(n−1)/2} hⁿ/[n]!.

**The braid relation forces every coefficient.**

1. **Spin ½, Lean (`f18b_braid_dilog.lean`).**
   - The corpus generator (q on v₊v₊ and v₋v₋, block [[0,1],[1,h]]) equals s·P∘q^{H⊗H/2}(1 + hE⊗F)
     with s² = q (`S_eq_quasiR`).
   - The Hecke relation σ² = hσ + 1 holds given hq = q² − 1 (`S_hecke`).
   - The braid relation on V^{⊗3} holds given hq = q² − 1 (`braid_rel`), and it forces
     h(hq − q² + 1) = 0 (`braid_rel_needs`).
   - So on the fundamental block the braid relation and the Hecke relation impose the same condition:
     c₁ ∈ {0, q − q⁻¹}. The sympy probe confirms the solution set {0, h} with c₁ free (B4′).
2. **Spin 1, the symmetric 2-cable (B3).**
   - The braid relation on V₁^{⊗3} (27-dimensional, symbolic q) has the unique solution
     c₂ = q h²/[2], which is the quasi-R value.
   - Its bar image is h⁴ × [x²]E(x) = h⁴/(h² P_{S₂}(q²)).
3. **Spin 3/2, the 3-cable (B4).**
   - With c₂ and c₃ both free, at exact q = 2, the solve gives (c₂, c₃) = (9/5, 72/35). Both are the
     quasi-R values, and the solution is unique.
   - With c₂ held at its forced value, c₃ = q³h³/[3]! is forced uniquely at q = 2, 3/2 and 5/3.

So the j-cable coefficient 1/P_{S_j}(q²) of premise C is **forced by the braid relation on the j-cable**.
It is not a ruling, given:
- c₁ = h, the nonzero root, fixed by the 2-dimensional Hecke block;
- the Cartan factor q^{H⊗H/2}.

## Dictionary: braid relation ↔ dilog identity

| Braid-side relation | Dilog-side rule it forces | Status | Evidence |
|---|---|---|---|
| Braid relation on V^{⊗3}, spin ½ | order-1 coefficient c₁ ∈ {0, q − q⁻¹} | DERIVED, Lean | `braid_rel`, `braid_rel_needs` |
| Hecke quadratic σ² = hσ + 1 | the same condition h = q − q⁻¹ | DERIVED, Lean | `S_hecke` |
| Braid relation on the j-cable (spin j/2) | cable coefficient c_j, i.e. 1/P_{S_j}(q²) up to h²ʲ and bar | DERIVED, exact for j = 2 (symbolic q), j = 3 (three exact q) | B3, B4 |
| Quasi-triangularity (Δ⊗1)R = R₁₃R₂₃ | the arguments of the q-exponential q-commute: (E⊗K)(1⊗E) = q²(1⊗E)(E⊗K), from KEK⁻¹ = q²E; then E(U+V) = E(U)E(V) | DERIVED (standard; B5 checked) | B5; F18 P1 |
| Quantum-exponential law E(U+V) = E(U)E(V) | all c_n from c₁, and the level product of E; the order of the pair = the polylog sign | DERIVED | F18 P1 |
| Hecke symmetriser y_j² = P_{S_j}(q²) y_j | the normaliser 1/P_{S_j}(q²) is the idempotent constant | known (F12g, F12h) | `symmetriser_two`, `f12h_trace_h2.lean` |
| Markov stabilisation, ribbon twist | the levels q^{−(2m+1)} = q⁻¹ θ_{m−1}/θ_m | already proved (F12g) | `level_twist_ratio` |
| Pentagon → Markov II | none (stabilisation is a property of the trace) | REFUTED as a route | F18 P2 |

## What this changes

- **Premise C (a-0)** splits into two parts.
  - Its **numbers** are DERIVED from the braid relation: the j-cable weights are the quasi-R
    coefficients, unique given c₁ = h.
  - Its **evaluation** is still CHOSEN. Two choices remain:
    - reading those operator coefficients as a scalar generating function in a fugacity x, which means
      a character sending −h²F⊗E to x;
    - the bar map.
  - F12h's τ₀ fits this reading: τ₀(T_w) = δ_{w,1} is the coefficient-extraction functional, and the
    quasi-R coefficients are what it reads.
- **Per-level additivity** is DERIVED. The level product is the product formula of the q-exponential
  that quasi-triangularity forces, and the levels are the ribbon twist ratios already proved in F12g.
- **The polylog sign** (−Li₂^q(−x) vs Li₂^q(x)) is an ordering choice: R versus R₂₁⁻¹, which are the two
  quasi-triangular structures.

## Not done

- No general-n proof. Spin ≤ 3/2 is checked exactly. The general statement is standard: the
  universal R-matrix is unique up to the choice of quasi-triangular structure. It is cited here, not
  formalised.
- The spin-1 and spin-3/2 identities are not in Lean: they involve 27- and 64-dimensional matrices.
  They are exact sympy checks.
