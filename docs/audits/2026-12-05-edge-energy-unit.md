# The edge-energy unit k_N of the orbit–spin Dirac edge

Date: 2026-12-05. Bean `qou-frso` (stays open). Follows
`docs/audits/2026-12-04-spin-orbit-strength-from-twist.md` part 2 (PR #11272).
Preregistration: `computations/probes/edge_energy_unit/PREREGISTRATION.md` (commit 98f3d1b2f,
pushed before the run). Probe `edge_energy_unit_probe.py`, witness `edge-energy-unit.witness.json`.
**Nothing is wired; no content block or number changes.**

## Question

Part 2 read the orbit–spin edge (Reading R-D, ξ-abs, word σ²) as E_j = −ln d_j "in units of the
edge energy". It gave C = −τ(2 + 2τ), D = −τ², μ = 0.0945, and the gap test reached 6/7 only for
k_N ∈ [0.075, 0.085]. With the edge energy equal to ħω, k_N = τ(1 + τ) = 0.1152, 4/7. What sets
the unit?

## Literature

- Nilsson (1955), Bohr–Mottelson vol. I §2-4: κħω̊ with κ ≈ 0.05–0.08 fitted; the Thomas term is
  far too small.
- Relativistic mean field (Serot–Walecka 1986; Sulaksono, Mart, Bahri, nucl-th/0502014): the
  strength comes from the Dirac scalar and vector potentials, a scale separate from ħω.
- Dirac oscillator (Moshinsky & Szczepaniak 1989): one Dirac operator gives both the oscillator
  and l·s in one unit ħω, with l·s coefficient −2ħω, far too strong.
- Raychev et al. (1998): the u_q(3) oscillator energy is ħω times q-forms. Part 1's Test A
  (sympy, passes): its rotational term at O(τ) is ħω·(−ln θ_l).

## Result

The corpus already fixes one log-to-energy unit: by Test A, the orbital ribbon twist enters the
q-oscillator as ħω·(−ln θ_l). Under the named premise **U-uniform** (one unit for every log
ribbon or Dirac eigenvalue on the strand system) the edge unit is ħω and k_N is not free.

| scheme (q = q₀, exact q-forms) | closures (7 largest gaps, cum ≤ 184) | hits / FP |
|---|---|---|
| S1: undeformed oscillator + exact Dirac edge | 2, 6, 8, 28, 32, 50, 90 | 4 / 3 |
| S2: u_q(3) oscillator + exact Dirac edge | 2, 14, 28, 70, 106, 148, 178 | 2 / 5 |
| MHO ²⁰⁸Pb literature point (machinery check, fitted) | 2, 8, 20, 28, 50, 82, 126 | 7 / 0 |

Symbolic (S2, to O(τ²)): C = −2τ(1 + τ), D = −τ(1 + 2τ), so μ = D/(C/2) = 1 + τ + O(τ²),
μ → 1 as τ → 0 (1.094 at q₀).

- **P-U1 held:** S1 reaches 4/7.
- **P-U2 held:** S2's μ is 1 at leading order and S2 reaches 2/7.

## What it means

1. **The unit is not a free knob under one log-energy unit.** k_N = τ(1 + τ) at O(τ²). The 6/7
   window would need the edge measured in a second unit 0.65–0.74 ħω. No corpus object was
   searched for that ratio, and picking one inside the window would be selection against the
   target, so none is proposed.
2. **Adding the edge to the corpus q-oscillator restores the excluded ratio.** The oscillator's
   orbit-orbit term (−τ) dominates the Dirac D term (−τ²), and C/2 = −τ(1 + τ) matches it, so
   μ = 1 + O(τ): the R-J ratio that part 1 showed fails at every scale. So the low μ of part 2
   needs the **undeformed** oscillator, and then the strength is 1.4–1.5× the window.
3. Scope (a): one Reading (R-D), the minimal even word, and the crude gap criterion. It does not
   exclude a second, relativistic-type source of l·s strength (the RMF route), which the
   literature says is where nuclear spin-orbit comes from. A Clifford/spin action on the Dirac
   operator (absent from `def:categorical-dirac-operator`) is the corpus place such a source
   could enter.

## Next

- Build the Clifford action on the categorical Dirac operator and see whether D² (Lichnerowicz
  form) gives an l·s term with its own scale, rather than a log twist in ħω.
- Do not adopt any k_N inside the window.
