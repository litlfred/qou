# Preregistration: dn2m stage 2, C1's `Q_α` arm on the converged deformed-oscillator shell correction (`qou-dn2m`)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/dn2m-deformed-oscillator-2026-12-11` (draft PR #13543).
- **Owner card:** *"Preregister and run dn2m stage 2, scoring the converged spectrum against arm_4?"*. Option taken: *"Prereg + run stage 2"* (recommended). Closed under the owner's standing rule "take the recommended option" (relayed by the project coordinator, 2026-12-11 18:02Z). It is not a personal tap. Promotion still needs the owner's own tap.
- **Built on:** production arm_4 and C1 (#13422), **exactly**: the same `E_def` (C1 prereg §1), the same 174-point grid and tie rule (§2), the same scope `S` (277 emitters with `180 ≤ A ≤ 209` and their α-daughters, 333 nuclides), and the same arms c1a (primary) and c1b (diagnostic) (§3). **The only change is the shell correction `δe(M; g)`.** It comes from stage 1′ (`PREREGISTRATION_dn2m_stage1prime_ladder_y40_convergence.md`, which passed):
  - the full deformed oscillator with κ = 1, volume conserving, with `C_K` and `D = 11/500`;
  - every `ρ²Y₂μ` coupling, and `ρ²Y₄₀` restricted to `|ΔN| ≤ 2`;
  - `N_max = 24` (`N* + 1`, written in the stage-1′ results before any scoring);
  - Strutinsky order 6 at width `γ_s = 1.20 ħω₀`; odd `M` singly occupies the last doublet.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. AME2020 enters only in the comparison, after every prediction is fixed.

## 1. What is scored (fixed)

As in C1 §4, per arm (arm_4 reference recomputed, c1a, c1b):
- `Q_α` median % on all 1,051, on `A ≥ 150`, on 150–209 and on **180–209** (the target);
- the signed median on 180–209 and on 150–209;
- 180–209 split by parent class;
- the binding median % over 2,548.

`Q_β⁻` (1,009) is unchanged by construction, because arm_4's isobaric operator does not read the binding map. It is reported, not re-scored. Per nuclide: `β₂*, β₄*, γ*`, `E_def`, and `δe` at the spherical point and at `β*`.

## 2. Outcome (written before any run)

- **Refuted (reported as a negative result, not tuned) if:** (i) the 180–209 median in c1a is not below arm_4's (32.470 %); or (ii) more than half of the deformed `S` nuclides sit on a grid boundary (`β₂* = 0.35` or `β₄* ∈ {−0.08, 0.12}`). This is runaway: the quadratic drop does not hold the shape.
- C1's refutation (iii) (truncation) is replaced by the stage-1′ certificate. The witness reports `max |δe(24) − δe(23)|` over the grid and `S`'s particle numbers, in keV at `ħω₀(176)`. This number is known to be ≤ 0.65 keV.
- **Expected (estimate only).** With κ = 1 the same `β` is a quarter of C1's effective deformation. So the shell gain at a given grid point is smaller than in C1, and `β*` is pushed further out. More nuclides may sit at `β₂* = 0.35` than in C1 (37 of 289 there). That would fire (ii); it is not repaired by widening the grid after the fact. The gain in the 180–209 band is expected to be smaller than C1's (32.47 → 22.73 %), possibly none.
- Either way nothing is promoted. If (i) and (ii) both pass, the owner is asked "promote to production?" on a card.

## 3. Precision (declared deviation)

Stage 1 §1 said stage 2 would refine the eigenvalues to 95 digits. It does not. Each spectrum has 1,500 to 1,700 states per block, and refining all eigenvalues at 95 digits is out of reach on this host. Instead:
- the binary64 spectrum is used with its a-posteriori bound (≤ 10⁻¹⁰ ħω₀ ≈ 10⁻⁶ keV);
- every `δe` is converted exactly (`mp.mpf(repr)`) into C1's 95-digit pipeline.

The basis truncation (≤ 0.65 keV) bounds the shell correction's error far above the rounding, and no higher-precision arithmetic can reduce it. Everything downstream of `δe` is C1's 95 / 85-digit code, unchanged.

## 4. Run

The producer is a copy of C1's, with section 6's table built by `deformed_oscillator_dn2.py`. The δe table is checkpointed. `nice -n 19`. Witness: `dn2m-stage2-qalpha-converged-shell.witness.json`.

## 5. Literature

As C1 §6 and stage 1 §7: Strutinsky 1967; Brack et al., RMP 44 (1972) 320; Bengtsson & Ragnarsson, NPA 436 (1985) 14; Bohr & Mottelson vol. II (1975).
