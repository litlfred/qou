# Stability Bean Drain Audit: `qou-7fi2`, `12zf`, and `s8ho` (2026-11-28)

Audit and formalisation record under epic `qou-s028` closing the remaining Lean,
precision, and one-voice exposition items across `qou-7fi2`, `12zf`, and `s8ho`.

---

## 1. Bean `qou-7fi2` — Crow (1970) Dispersion Relation, Ordered-Field Lean Bridge, and 140-dps Probe

### Findings on `origin/main` before this change
1. `computations/qns_crow_efolds_probe.py` failed `scripts/probe-float64-guard.py --diff`
   with **5 `float64` violations** (`import math`, binary64 literals in arithmetic),
   emitted **29 raw `float64` scalars** into `computations/qns-crow-efolds-probe.witness.json`
   (tracked in `witness-raw-float64-audit`), lacked a `q0Anchor` declaration
   (tracked in `q0-anchor-missing-baseline.json`), and evaluated only constant-$s^*$
   quadrature without computing Crow's dispersion relation $s(\beta)^2$.
2. `folio/quantum-observable-universe/fluid-dynamics/crow-approach-amplification.ts`
   wired neither `computation` nor `lean`.

### Resolution
1. **Lean 4 formalisation (`folio/quantum-observable-universe/lean/QOU/FluidDynamics/CrowInstabilityDispersion.lean`, `0 sorry`, `0` `Real.*`):**
   - Over any `[CommRing R]`: defines `crowMatrix aMut bMut = !![0, aMut; bMut, 0]`
     and proves `crowMatrix_trace_eq_zero`, `crowMatrix_det_eq_neg_growthSq`,
     `crowMatrix_sq_eq_growthSq_smul`, division-free eigenvector theorem
     `crowMatrix_eigenmode_vec`, and long-wavelength neutral-mode vanishing
     `crow_longwave_neutral_mode`.
   - Over any `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`: proves
     `crow_unstable_iff_same_sign`, modal inclination identity
     `crow_inclination_tan_sq`, circulation-free strain-race cube-square conversion
     `strain_overlap_ratio_cubed_eq_core_ratio_sq` and `crow_strain_power_law_sixth_pow`,
     and bridges `QOU.FluidDynamics.PairViscousRace` via `shrinkRatio_viscous_cap`
     (`d0sq / d2Engage ≤ (r + 4ν) / (4ν)` uniformly across all `d2Strain` and
     `0 ≤ a0sq < d0sq`), bundled in `crow_band_and_engage_summary`.
2. **140-dps `mpmath` probe (`computations/qns_crow_efolds_probe.py` + witness):**
   - Certifies Crow's (1970, Eqs. 24–29; Saffman 1992, §11.3) symmetric-mode
     dispersion relation $s(\beta)^2 = A_{\mathrm{mut}}(\beta)\,B_{\mathrm{mut}}(\beta)$
     with Rankine-matched cutoff $\delta/a = \tfrac{1}{2}e^{1/4}$ across
     $a/d \in \{0.05, 0.098, 0.1, 0.15, 0.2, 0.3\}$ (at $a/d = 0.1$:
     $\beta^* = 0.73819823\ldots$, $s^* = 0.82695240\ldots$, $\theta^* = 47.6660\ldots^\circ$),
     verifies $\beta \to 0^+$ $\ln(2/\beta)$ cancellation (`< 1e-18`), and verifies
     phase-1 e-fold closed forms against 140-dps Gauss–Legendre quadrature (`< 1e-100`
     relative error), serialized as 85-digit strings (`0` raw `float64`,
     `q0Anchor = "independent"`).
3. **Manifest & prose (`crow-approach-amplification.{ts,md,jsonld}`):**
   - Wired `lean` (`leanok`) and `computation` (`verified`) in `crow-approach-amplification.ts`
     and added the explicit Bessel dispersion formula and viscous cap $(1 + \Gamma/(4\pi\nu))^{s^*/2}$
     to `crow-approach-amplification.md`.

---

## 2. Bean `12zf` — `ShellClosureStability.lean` De-Vacuification and `shell-closure-stability*` Prose/QA Cleanup

### Findings on `origin/main` before this change
1. `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/ShellClosureStability.lean`
   had `shellClosureMonotone_refl` taking the impossible premise
   `h : isOneStepDressing D D` (`Z = Z + 1` in `ℕ`) and `shell_closure_monotone`
   flagged by `lean-vacuity-axiom-audit.ts` (`proof-no-self-assuming-projection`)
   for returning a conclusion-identical field `hi.monotone`.
2. `nuclear-interactions/shell-closure-stability.ts` still marked `validation: "not_checked"`,
   while `shell-closure-stability.md` and `shell-closure-stability-proof.md` used
   unexpanded `SDP` / `TL` acronyms on first occurrence.

### Resolution
1. **`QOU/BraidsAndKnots/ShellClosureStability.lean` (`0 sorry`, `0` vacuity/projection hits):**
   - Proved `isOneStepDressing_irrefl` and `isOneStepDressing_cabling_succ`
     (`D.shell.nStrandsTotal = D_prev.shell.nStrandsTotal + 1`).
   - Proved ordered-group Step 1 scope lemmas `dualLift_zero_multiplier_iff` and
     `dualLift_positive_multiplier_tightens`.
   - Replaced the self-assuming projection in `ShellClosureMonotone` with the explicit
     dual-lift factorisation `(nTarget, u0Prev, u0Next)` (`0 ≤ nTarget`,
     `σ_F = nTarget * u₀*`, `u0Prev ≤ u0Next`), deriving `shell_closure_monotone`,
     `marginalStabilityGain_nonneg`, `shell_closure_two_step_chain`,
     `marginalPeak_compatible_with_monotone`, and `shell_closure_terminality_barrier`
     (`emScale < (μ : ℝ) * ΔE_shell` whenever `μ ≥ 2` and `emScale < 2 * ΔE_shell`).
2. **Manifest & prose (`shell-closure-stability.{ts,md,jsonld}`, `shell-closure-stability-proof.{md,jsonld}`):**
   - Updated `validation: "leanok"` on `prop:shell-closure-stability` (`shell_closure_terminality`)
     and expanded `semidefinite program` / `Temperley–Lieb quotient` cleanly in Milnor voice.

---

## 3. Bean `s8ho` — Final `origin/main` Audit and Closure of Ledger §8 (`authorNotes` Migrations)

- Audited all **82 surviving §8 candidate `.md` files** on `origin/main`:
  * `81/82` already passed `paper-commentary-audit.ts` and `voice-leak-audit.ts`
    (with `mass-tower-deeper-fillers` relocated to `appendix-formalisation-notes/`
    and `q-beta-c3-continuum-geometry.ts` restored by `qou-cauj`).
  * Drained the final four residual prose/currency blemishes in the §8 A2/A3/B193 cluster:
    1. `mass-theory/binding-alpha-shift-extension.{md,ts}`: relocated editorial
       `> **Status: retired...**` banner framing to `.ts` `authorNotes` and converted
       code-backticked mathematical expressions to LaTeX math;
    2. `mass-theory/binding-alpha-shift-extension-context.md`: removed stale pre-`2026-11-28`
       `τ k=7` torus-knot assertion (`owner-rulings.md` rows 22, 24–27);
    3. `mass-theory/a8-partition-function-identity.{md,ts}`: relocated Python flag
       ``(`include_inter=True`)`` to `.ts` `authorNotes` and fixed broken cross-ref bullet;
    4. `mass-theory/q-beta-c3-continuum-geometry.md`: removed internal registry tags
       `KC10/KC20` and `CAL-2` from paper prose (already recorded in `.ts` `authorNotes`).
  * Recorded final §8 closure in `docs/audits/2026-07-12-exposition-drain-needs-owner-ledger.md`.
