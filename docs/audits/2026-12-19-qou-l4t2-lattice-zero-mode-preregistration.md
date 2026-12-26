# Preregistration: does a lattice zero-mode line still give Δ_B₃? (bean qou-l4t2)

**Date:** 2026-12-19. **Status:** preregistered. Nothing has been run. This file is committed before the probe exists. The probe may change nothing below except by a dated amendment at the end.

## 1. The question and where it comes from

The Form C audit on PR 14088 (`docs/audits/2026-12-13-formc-two-loop-coefficient.md`, addendum 2) derives the two-loop slot δ = Δ_B₃(q) = ζ(3) − Li₃(q⁻²) as the KMS-shifted Bose sum of a zero-mode line of the corpus Dirac operator. Lean: `deltaB3_eq_diracLine`. The sum is

  S(x) = Σ_{N≥1} (1/N) · w² ∫_{ℝ²} (e^{−N E(p)} − e^{−N(E(p)+x)}) d²p,  E(p) = w|p|,  x = 2 log q,

and S(x) = 2π Δ_B₃ for every w > 0.

That audit lists one premise as **untested**: *"on the discrete aether, the zero mode of a lattice first-order operator has a periodic symbol (E = w|sin k|-type), which is not linear at large k and doubles the zero modes. The Bose sum is then not Li₃ beyond the continuum limit … untested numerically here."*

This note tests exactly that and nothing else. It does not touch the other two open premises: the H-rate/H-fact identification, and Bose statistics.

## 2. Literature first

- **Nielsen–Ninomiya 1981.** A local, translation-invariant lattice operator that is first order in the hopping has a periodic symbol whose zeros come in pairs. The naive first difference sin(k) vanishes at k = 0 and k = π, which gives 2^d species in d dimensions. The corpus already records this as N66: the naive term z − z⁻¹ vanishes at the 2^d corners.
- **Wilson 1974/77.** Adding the second-order term r(1 − cos k) lifts the doublers and leaves one zero at k = 0. This is a jet-order-2 term at scale a, which is exactly what the frame-coaction argument of addendum 3 excludes at the continuum level.
- **Kaplan 1992, Ginsparg–Wilson 1982.** These are the domain-wall and chirally improved routes. The corpus's root-weighted hopping S(q, z) = qz − q⁻¹z⁻¹ (N66, Lean `DomainWallZeroMode`, `DeckInvolution.sym_deck`) has |S|² = h² + 4 sin² k on the unit circle (h = q − q⁻¹). So the bulk is **gapped**, with gap set by h, and only a boundary carries a zero mode.
- **Hegde–Karsch–Laermann–Shcheredin, arXiv:0801.4883 (EPJC 55 (2008) 423).** For free lattice fields, bulk thermodynamics reaches its continuum (Stefan–Boltzmann) value with cut-off corrections fixed by the dispersion relation. Improving rotational invariance of the propagator to O(aⁿ) removes the corrections to that order. This is the literature form of hypothesis L2's rate.
- **Kapusta–Gale ch. 2** (already cited in the Form C audit). The 2D massless Bose gas gives Li₃.
- **N64** (corpus). There is no a → 0 limit at the local patch. The lattice is read at fixed a, with q = e^{a/ξ}. So "continuum limit" below is a statement about the family, not a claim that the corpus takes it.

**Not found.** I found no published computation of this specific KMS-shifted plane sum on a lattice. The search covered the Form C audit and the corpus N64/N66 rows, plus the papers above.

## 3. Objects (fixed now)

Work in units where the Reeb thermal time is 1, as in the Lean. Write s = w/a, where a is the lattice spacing. Lattice momenta are u = a p ∈ [−π, π]², and the measure is w² d²p = s² d²u. Then

  S_L(x; s) = Σ_{N≥1} (1/N)(1 − e^{−Nx}) · s² J_L(N s),  J_L(t) = ∫_{[−π,π]²} e^{−t g_L(u)} d²u,

with three symbols g_L, so that E = s · g_L(u):

| label | g_L(u) | zeros |
|---|---|---|
| naive | √(sin² u₁ + sin² u₂) | 4 (the corners) |
| Wilson, r = 1 | √(sin² u₁ + sin² u₂ + (2 − cos u₁ − cos u₂)²) | 1 |
| root | √(sin² u₁ + sin² u₂ + h²/2), h = q − q⁻¹ = 2 sinh(x/2) | none (gap h/√2) |

The root row is ½ √(|S(q, e^{iu₁})|² + |S(q, e^{iu₂})|²). Putting the same hopping in both plane directions is a choice made here and recorded as such.

The continuum value is S_c(x) = 2π Δ_B₃ = 2π (ζ(3) − Li₃(e^{−x})).

**Grid (fixed now).**
- s ∈ {2, 4, 8, 16, 32}.
- x ∈ {1, 1/4, 1/16, 1/64}.
- Also the proton q₀, where x₀ = 2 log q₀.

**Tail (fixed now).** For t ≥ t_* = 400 the quadrature is replaced by the analytic large-t expansion J ≈ n_z (2π/t² + c₄/t⁴), where n_z is the number of zeros and c₄ comes from the r⁴ term of g² at each zero. The probe derives c₄ symbolically and checks it against quadrature at t = 100 and t = 400. The root row has no tail expansion: its terms decay as e^{−t h/√2}, and the sum is cut where the next term is below 10⁻³⁰ relative.

**Arithmetic.** mpmath at 30 dps for the quadratures and 80 dps for the polylogs. No float64.

## 4. Hypotheses and decision rules

- **L1 (doubling).** S_naive(x; s) / S_c(x) → 4 as s → ∞, at every grid x.
  - Decided by the s = 32 ratio being within 10⁻³ of 4 and moving monotonically towards it over the s grid.
  - The rate (power of 1/s) is reported.
- **L2 (Wilson recovers Δ_B₃).** S_Wilson(x; s) / S_c(x) → 1, with the same rule.
  - Report the rate. Literature predicts it is set by the first rotation-breaking term of the dispersion.
- **L3 (the germ obstruction survives at fixed spacing).** For naive and Wilson at each fixed s, the Lean second difference D(x) = 3S(2x) − 2S(x) − S(4x), divided by x², grows without bound as x → 0.
  - Decided on x = 2⁻ᵏ for k = 4..14. Growth like c·log(1/x) with c > 0 means yes. A bounded ratio means no.
  - Expected: yes. The large-N terms, which decide x → 0, see only the linear neighbourhood of the zeros. If yes, a lattice route is no more able than the continuum to give Δ_B₃ from finitely many analytic terms.
- **L4 (root-weighted bulk).** Report S_root(x; s) / S_c(x) on the grid and the L3 test for the root row.
  - Here the gap h/√2 ≈ x/√2 shrinks with x, so the germ question is not decided by the gap alone. The probe also evaluates the IR closed form 2π[Li₃(e^{−μ}) − Li₃(e^{−μ−x}) + μ(Li₂(e^{−μ}) − Li₂(e^{−μ−x}))], with μ = s h/√2, and reports its agreement with the full sum.
  - No outcome is expected or preferred.

## 5. What this does not do

- No measured value is used: no α, no CODATA, no comparison of any S with experiment. F_required, Form C's 1/α and the backup slots are not computed.
- Nothing is selected. The three symbols are reported side by side, and no lattice is ranked by how close it comes to Δ_B₃.
- Negatives are scope (a) (these symbols, this grid) unless a proved invariant gives (b). For the doubling count that invariant is Nielsen–Ninomiya / the zero count of sin, and it will be named.
- Lean only if the run produces an exact identity worth stating, with no `sorry`. The IR closed form for a gapped line, ∫_{ℝ²} e^{−t√(|p|²+m²)} d²p = 2π e^{−tm}(1 + tm)/t², is the first candidate.

## 6. Outputs (named now)

- **Probe:** `computations/probes/formc_lattice_zero_mode/lattice_zero_mode_probe.py`.
- **Witness:** `lattice-zero-mode.witness.json`. It records the proton q₀ anchor and every S_L.
- **Results note:** `docs/audits/2026-12-19-qou-l4t2-lattice-zero-mode-results.md`. It answers L1–L4 in order.

## Amendments

**A1 (2026-12-19, before any run; found while timing the quadrature).**
- The root row has **four gapped minima**, at the corners, not "none". sin² u vanishes at 0 and π, and |S(q, e^{ik})|² = h² + 4 sin² k is minimal at both. So the root hopping gaps the doublers but does not remove them. The IR closed form in L4 is per minimum. The probe reports 4× it.
- **Quadrature method.** For naive and root, J is computed with the exact subordination identity e^{−t√X} = (t/2√π)∫₀^∞ σ^{−3/2} e^{−t²/(4σ)} e^{−σX} dσ. With X separable, the plane integral is [2π e^{−σ/2} I₀(σ/2)]² · e^{−σh²/2}. This makes J a 1D integral. Timed at t = 2, 50, 400, it agrees with the 2D quadrature to about 10⁻²⁸.
- **Wilson** is not separable and keeps the 2D quadrature.
- **Tail.** The large-t expansion carries the gap m: J ≈ n_z [2π e^{−tm}(1 + tm)/t² − π t B̄ e^{−tm}(8m²/t³ + 24m/t⁴ + 24/t⁵)]. Here B̄ is the angular mean of the r⁴ coefficient of g². This reduces to the m = 0 form above. The tail sum is then exact in polylogarithms. No decision rule changes.

**A2 (2026-12-19, after the A1 run, before any run on the new grid).**
- **Why.** At s = 32 the naive ratio was 4.0097 at x = 1, outside the L1 band (within 10⁻³ of 4), so L1 came out undecided. That is a statement about the grid, not about the symbol.
- **What is added.** The naive row only, at s ∈ {64, 128, 256}, with the same x grid (1, 1/4, 1/16, 1/64, x₀), the same t_* = 400, the same subordination quadrature and the same tail. Wilson, root and L3 are not re-run.
- **Decision rule (unchanged in form, moved in place).** L1 holds if the ratio at the largest s run is within 10⁻³ of 4 at every grid x, and the ratios are monotone in s over the full grid {2, …, 256}. The rate is fitted on s = 32, 64, 128, 256 only and reported; it does not enter the decision.
- **If the rule still fails at s = 256,** L1 is reported as undecided again, with the measured rate, and no further grid is added in this tranche.
- **Outputs.** A companion script `computations/probes/formc_lattice_zero_mode/a2_naive_extension.py`, which imports the A1 probe's functions unchanged, and a witness `lattice-zero-mode-a2.witness.json`. The results note gains a section "A2".
