# Confinement gap map (S6, epic `qou-f2xg`), 2026-12-18

Scope beans re-measured on `cat/cat-harness/beans` (2026-12-18): `qou-qpj9`, `qou-886m`,
`qou-k4l2`, `qou-5lct`, `qou-1puy`, `qou-jsx5` and `qou-1jqd` are all `completed`. Nothing
in scope was left open. The epic stays open for the items below.

## Literature

- A. A. Migdal, "Recursion equations in gauge field theories", Sov. Phys. JETP 42 (1975) 413.
  The 2D lattice gauge theory is exactly solvable by character expansion; gluing is the product
  of class functions.
- E. Witten, "On quantum gauge theories in two dimensions", Commun. Math. Phys. 141 (1991)
  153–209. Area law with Casimir string tension, exact in 2D.
- B. Rusakov, "Loop averages and partition functions in U(N) gauge theory on two-dimensional
  manifolds", Mod. Phys. Lett. A 5 (1990) 693.
- E. Buffenoir, Ph. Roche, "Two-dimensional lattice gauge theory based on a quantum group",
  Commun. Math. Phys. 170 (1995) 669–698, arXiv:hep-th/9405126. The quantum-group lattice version.
- M. Aganagic, H. Ooguri, N. Saulina, C. Vafa, "Black holes, q-deformed 2d Yang–Mills, and
  non-perturbative topological strings", Nucl. Phys. B 715 (2005) 304–348, arXiv:hep-th/0411280.
  The twist (`q^{C₂/2}`) plaquette weight.
- G. 't Hooft, "On the phase transition towards permanent quark confinement", Nucl. Phys. B 138
  (1978) 1–25. N-ality and centre symmetry.
- J. Greensite, *An Introduction to the Confinement Problem*, Lecture Notes in Physics 821,
  Springer (2011). Screening of adjoint loops, N-ality dependence of string tension.
- K. G. Wilson, "Confinement of quarks", Phys. Rev. D 10 (1974) 2445–2459. Strong-coupling
  area law.
- D. Kazhdan, H. Wenzl, "Reconstructing monoidal categories", Adv. Soviet Math. 16 (1993) 111–136.
  The `ℤ/3` twist ambiguity once `W` exists.

## Map

| Item | Status | Where |
|---|---|---|
| Sewing rule (cross channels vanish when two plaquettes share a link) | **proved** from orthogonal central idempotents (was assumed in `qou-1jqd`) | `QOU/StandardModel/ColourWilsonLoopAreaLaw.lean`: `diag_mul`, `plaquetteWeight_pow` |
| Wilson-loop area law `⟨W_ρ⟩(A) = d_ρ (c_ρ̄)^A`, no perimeter term (2D surface state sum) | **proved**, tier standard | `wilson_area_law`, `wilson_agrees_with_plaquette_tiling` |
| Creutz ratio equals the dual-channel weight exactly | **proved**, tier standard | `wilson_creutz_ratio` |
| Strict decay for twist weight `c = s^k`, `0 < s < 1`, `k ≠ 0` | **proved** | `wilson_strict_area_decay` |
| Only the singlet has trivial twist, so every non-singlet loop confines | **proved** for SU(3)_q exponents | `twistExp3_eq_zero_iff`, `twistExp3_values` |
| Casimir scaling `σ_adj/σ_fund = 9/4` | **proved** (algebraic identity `(c_fund)^18 = (c_adj)^8`) | `casimir_scaling_fund_adj` |
| `ℤ/3` twist ambiguity touches only triality-non-zero loops | **proved** (`3 ∣ k ↔ a ≡ b mod 3`) | `three_dvd_twistExp3_iff` |
| Colour category with centre data (the colour `W`, `Λ³W ≅ 𝟙`) | **named hypothesis** (Carl, Dec 4; S3 PR #11305) | not constructed here |
| Twist plaquette weight `c_λ = θ_λ⁻¹` | **modelling choice** (q-deformed 2D YM), recorded | docstring of the Lean file |
| Vacuity at a root of unity (convention D radical, S3 lead iii) | **guarded**: ordered results assume `0 < d`; `wilson_vacuous_of_dim_zero` shows the trap | Lean file |
| Triality is a fusion invariant; gluons carry triality 0 | **proved** (root-lattice condition) | `QOU/StandardModel/ColourScreeningTriality.lean`: `triality_fusion`, `triality_gluonDressed` |
| Fundamental string cannot be broken by gluons; its string tension survives any gluon dressing (`⟨W⟩ ≤ (Σm)(s⁸)^A`) | **proved**, tier standard | `fundamental_never_screened`, `fundamental_string_tension_survives_gluons` |
| Adjoint string breaks (singlet in adj ⊗ adj; one gluon reaches it); a screened loop has no area law (`⟨W⟩ ≥ m_singlet`) | **proved**, tier standard | `adjoint_screened_by_one_gluon`, `screened_no_area_law` |
| Twist gap: every non-singlet channel has exponent ≥ 8 | **proved** | `eight_le_twistExp3` |
| Leading strong-coupling area law in 3D/4D (`u^{A_min}` divides ⟨W⟩; leading coefficient = d · #minimal surfaces) | **proved** for any finite surface sum | `strongCoupling_leading_term` |
| 4D area law beyond strong coupling (roughening, continuum limit) | **open** (this is the Millennium-type question; not attempted) | — |
| Littlewood–Richardson multiplicities of the channels | **not claimed**: only the root-lattice necessary condition is used | — |
| Physical string tension in MeV/fm | **open, not derivable here**: needs a length scale; `PhysicalStringTensionScalePremise` stays zero-instance | — |

## Proposed follow-up beans (under `qou-f2xg`)

1. Wire `CentralIdempotents` to the actual centre of the colour category once `W` is instantiated
   (depends on the colour `W` epic).
2. Count minimal surfaces for a planar rectangle in the hypercubic lattice (expect exactly one),
   so the 4D leading term is `d · u^{Rt·Rx}`.
3. 4D: lift the surface law to the NA-Stokes state sum on a 3-manifold (Turaev–Viro).
