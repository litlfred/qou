# Plan: a deformed-shape shell energy in place of exp(−θ²)

Thread "Pinpoint outstanding decay, binding and mass errors", 2026-12-14. Owner card tap 16:26Z: "Start deformed shell derivation". This is a plan. Nothing here is wired, and no math PR is opened without asking.

## Why

Production `arm_4` writes the shell term as sh_d = (sh(Z) + sh(N))·exp(−θ²). Here sh is the triangular closure table with amplitudes ∝ E_td, and θ is the FCC-polarisation deformation. The diagnosis on PR #14257 found:
- **T7.** The N-profile of the Z = 82 excess, which drives the Pb Q_α failure, *is* the exp(−θ²) damping of Hg and Po (r = 0.991).
- **T12.** The damping exponent is pulled two ways. Less damping helps binding (0.556 → 0.511 %), the Pb Q_α (−3.4 → −1.3 MeV) and the actinides. More damping helps the decay medians (Q_α 18.4 vs 20.3 %, Q_β 9.6 vs 10.5 %). So no single exponent fits both, and tuning one would be a fit.

The physical answer in the literature is to evaluate the shell correction **at the deformed shape**, not to damp the spherical one.

## Literature

- Strutinsky, Nucl. Phys. A95 (1967) 420, `[strutinsky1967]`: E = Ẽ + δE_shell, with δE from a smoothed level density.
- Brack, Damgaard, Jensen, Pauli, Strutinsky, Wong, Rev. Mod. Phys. 44 (1972) 320: equilibrium deformation from δE_shell(β) on a macroscopic energy.
- Nilsson, Mat. Fys. Medd. 29 no. 16 (1955), `[nilsson1955]`: axial splitting of j levels into Ω doublets.
- Bohr–Wheeler, Phys. Rev. 56 (1939) 426: liquid-drop stiffness.
- Möller–Nix–Myers–Swiatecki, ADNDT 59 (1995) 185 (FRDM): the shell correction at the deformed ground-state shape is standard.

In none of these is the shell energy an exponential damping of the spherical one.

## What the corpus already has (most of the machinery exists)

| Item | Status |
|---|---|
| `conj:folded-yukawa-shell-term`, `computations/nuclear_shell_term.py` | A spherical folded-Yukawa well (range λ̄_π/2, spin–orbit C = −(q₀ − 1)) with a Kruppa–Strutinsky shell energy. Owner card 2026-12-04: a Conditional production row for the radial-placement arm. Lean `FoldedYukawaShellTerm.lean` (class, no sorry). |
| **D18**, `computations/probes/shell_coulomb_attribution/deformed_well_probe.py` | **The same well deformed**: R(θ) = R′(1 + βY₂₀), with the quadrupole part of the Yukawa fold, diagonalised per Ω. It gives δE_Z(β) + δE_N(β) on a β grid from −0.30 to 0.45. It reproduces D12a at β = 0 to 10⁻¹¹ MeV. P29–P31 held: magic nuclei select β* = 0, and the rare-earth median β* is 0.35. P32 failed: heavy rms 10.08 vs 9.73 MeV on the radial baseline. |
| Lean `DeformedShellQuadrupole.lean` | Proved, no sorry: Bohr–Wheeler stiffness positivity; zero inner gaps of a spherical j level; positive gaps of a split level; under `DeformedShellSelectionHypothesis`, shell gain above stiffness forces a deformed shape. |
| Lean `NilssonDeformedShellAndOddOddPairing.lean` | Nilsson quadrupole trace zero at a closed j-subshell (no first-order gain), and strictly negative partial sums in open shells. 1 sorry in the file; to be checked. |
| `observations/strutinsky-from-graded-trace` | Identifies δE_shell with the Gröbner–Shirshov residue Res_GB of the graded-trace split. This is an observation, not a theorem, and has no deformed version. |

**The inconsistency to note first.** `arm_4` and the radial-placement arm use **two different shell models**: arm_4's triangular E_td closure table versus the folded-Yukawa Strutinsky well. Any deformed-shell term has to say which spherical baseline it deforms.

## Steps

1. **T13 probe (comparison; preregistered before running).** Evaluate the D18 δE(β) at arm_4's own β₂^eff for each nuclide (interpolating on the D18 grid), in two arms:
   - **R (ratio):** sh_d = (sh(Z) + sh(N))·R(β), with R(β) = [δE_Z(β) + δE_N(β)]/[δE_Z(0) + δE_N(0)]. This keeps arm_4's spherical amplitudes and replaces only the exp(−θ²) shape.
   - **F (full):** sh_d = −[δE_Z(β) + δE_N(β)], the D12a/D18 shell energy itself.

   Score both the same way as T12: binding median, Q_α, Q_β, the Pb Q_α (N 108–122), the Z = 82 spike, and rare earths and actinides. The prediction to fix: a deformed-shape term should keep Pb near T12's D2 (undamped) while matching D0 on the decay medians.
   - **Caveats:** the ratio arm is ill-defined where δE(0) ≈ 0, and those nuclides are reported. D18 runs in floating point (1/12 fm grid), so the result is diagnostic only; production would need the ≤ 1 ppQ precision rule.
2. **Two deformation sources.** Compare arm_4's β₂ (FCC polarisation) with D18's shell-selected β* for every nuclide, as a diagnostic. If they disagree in Hg and Po, that is the θ² question of the earlier card.
3. **Lean.** Extend `DeformedShellQuadrupole.lean` with a Conditional class whose shell term is δE(β) at the production shape. Prove that exp(−θ²) is not implied by it. The closed-subshell trace-zero theorem already gives zero first-order gain at Pb, which is consistent with T7. Check and discharge the one `sorry` in `NilssonDeformedShellAndOddOddPairing.lean` if it bears on this.
4. **Algebraic route (open, not promised).** A deformed version of Res_GB in the graded-trace split: what replaces Y₂₀ deformation for the atomic braid. Literature first, then a formalize-first conjecture with tracking beans.
5. **Owner cards.** These are needed before any wiring. The first is which spherical baseline (E_td table or folded Yukawa) the deformed term rests on. Any change to content needs a math PR offered on a card.

## Downstream impact if a deformed term were ever wired

- arm_4 binding, Q_α, Q_β and WKB benchmark witnesses;
- the `lipkin-nogami-shared-core-qbeta-qalpha` comparison block;
- ACCURACY §1c production cells;
- `conj:folded-yukawa-shell-term` (if the full arm F is chosen), and its Lean class.

T12 shows the decay medians are sensitive, so any wiring needs the Q_α and Q_β columns alongside binding.
