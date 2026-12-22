# N32 via the antipode and the Haar twist, 2026-12-21: negative

Owner card tap 2026-12-21 23:32:21Z, option verbatim *"N32 via antipode and Haar twist"* on "Which open N-table row should I attack next?". Count unchanged (14); no row text changed.

## The hypothesis tested

The SU_q(2) Haar state is antipode-invariant but not tracial: moving a factor around it costs one modular (thermal) step, and S² is that step. If the electron's CP mismatch `q⁶` were three such steps, the `q⁻¹` reading of N32 would be forced.

## Why it fails

1. The mass is a Markov trace on the Hecke algebra, which is tracial; the Haar state does not enter it.
2. The antipode `g ↦ g⁻¹` of the braid group carries `H_n(q)` onto `H_n(q⁻¹)` on the same algebra: the mirror generator `σ⁻¹ = σ − h` satisfies the Hecke relation at `q⁻¹` (`mirror_isHecke`), and its Markov parameter is the parameter at `q⁻¹`, `z(q) − h = z(q⁻¹)` (`markov_param_mirror`). One trace, read through `σ` or `σ⁻¹`. So `𝔪(β̄)(q) = 𝔪(β)(q⁻¹)` is an identity and no twist is hidden in it.
3. A modular twist acts on a homogeneous element by a power of `q`. The muon and tau CP mismatches are not powers of `q` (`def:antiparticle-mass-readout`), so no single twist supplies them; `q⁶` for the electron is a coincidence of its word being one weight.

What stays chosen is the evaluation root: a CP image is evaluated at `q₀⁻¹`, the other root of `x² − δx + 1`. That is N32 as written.

Lean: `QOU/PreTranscription/T2N32MarkovMirror.lean` (ring-first, sorry-free; axioms propext, Quot.sound).

## Literature

- Haar state on `SU_q(2)`: invariant under the antipode, KMS for the modular group: Woronowicz, *Comm. Math. Phys.* 111 (1987); Klimyk–Schmüdgen (1997) §4.3, §11.3.
- Markov trace on Hecke algebras and the mirror: Jones, *Ann. Math.* 126 (1987).
