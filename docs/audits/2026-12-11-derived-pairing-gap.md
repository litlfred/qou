# Derived pairing gap: what the model fixes and what it does not (2026-12-11)

Owner card 2026-12-11, verbatim: *"Derived pairing gap (Recommended)"*. Task: the
odd–even pairing term of the production arm `arm_4_combined_ln_shared_hf_pauli_y1` is not
derived from the model, and the ee/oo/odd-A splits in β⁻ and Q_α run through it. Derive the
gap Δ(A), shape and coefficient, from existing model structure, or say that it cannot be done
without fitting. Bean `qou-r6r0` (open since 2026-12-04).

**Verdict.** The *shape* is derived here, as a theorem: on one shell with Ω pair slots, the
pairing Hamiltonian's odd–even gap is Δ⁽³⁾ = G·Ω/2 at every filling, from the quasi-spin
relations alone (Lean `QOU.Nuclear.QuasiSpinSeniorityStaggering`). The *coefficient* G(A) is
**not derived**: no model structure in the corpus fixes the pair strength, and the one
corpus candidate that was tested (G·A = dim_q(27)·ε) comes out about a factor 1.8 short.
So no pairing arm is preregistered or run (no fitting; preamble rule 3 of the task).

## 1. Literature (comparison only)

- Racah 1943 (seniority); Kerman 1961 (quasi-spin SU(2) of pairs); Talmi, *Simple Models of
  Complex Nuclei* (1993), ch. 19–20: on a single j-shell with Ω = j + ½ and constant pair
  strength G, E(n, v) = −(G/4)(n − v)(2Ω − n − v + 2), so the odd–even gap is GΩ/2.
- Bohr–Mottelson–Pines 1958; Bohr–Mottelson vol. I (1969), 2-92: the empirical gap
  Δ ≈ 12/√A MeV (a fit, quoted, never used).
- Richardson 1963; Dukelsky–Pittel–Sierra, Rev. Mod. Phys. 76 (2004) 643: the constant-G
  pairing Hamiltonian on many levels is exactly solvable.
- Lipkin 1960; Nogami 1964; Pradhan–Nogami–Law 1973: particle-number projection (the λ₂
  correction used by arm_4).
- Satuła–Dobaczewski–Nazarewicz 1998; Bertsch et al. 2009: the three-point filter mixes pairing
  and mean-field level spacing, especially for A < 60.

## 2. Corpus grep (skills/local/corpus-grep-checklist.md)

`bun scripts/corpus-search.ts` for "seniority", "pairing gap", "quasi-spin", "odd-even
staggering", "Kramers scale"; `git grep` over folio/, computations/, docs/, the Lean tree and
the beans branch.

| What | Where | Status |
|---|---|---|
| arm_4 gap Δ̄(A; q₀) = (3/2)·w_tet(q₀)/√A, with w_tet = b_pair·ρ_{q1}² | `computations/nuclear/PREREGISTRATION_lipkin_nogami_shared_core_qbeta_qalpha.md` §2, `bcs_alpha_preformation_probe.py` l.166–172 | w_tet is model-built; the **1/√A shape and the 3/2 are not derived** (they reproduce the empirical 12/√A form) |
| Single-shell Racah recovery for Lipkin–Nogami | `QOU/Nuclear/LipkinNogamiIsobaricAndAlphaDifference.lean`, `lipkin_nogami_single_shell_racah_exact` | ring identities with Racah's formula **assumed**; the eigenvalue itself is not derived there |
| Pair closure G·A = dim_q(27)·ε | `computations/probes/pairing_strand_scale/PREREGISTRATION_{BCS,TOWER}.md` (class `PairClosure27`, no instance) | Conditional; prereg 10 (exact tower) median r = Δ_AME/Δ_model: t=0 3.80, t=1 2.24, t=2 1.84; P55 failed |
| Ten preregistered pairing probes | `computations/probes/pairing_strand_scale/` (pairing-scale, avg, shape, rep, jshell, orbit, isospin, shellsmooth, structure, bcs, tower) | all negative or diagnostic; bean `qou-r6r0` |
| T = 1 interface pair bonus P | `conj:t1-interface-pairing`, class `PairBonus` (#11746) | Conditional row; P is a Reading |
| Racah 6j (Schulten–Gordon) | `QOU/MassTheory/RacahSchultenGordon*.lean` | unrelated (recoupling, not seniority) |

No block, Lean module or audit derives the seniority eigenvalue from operator relations, and
none fixes G(A) from the model.

## 3. What is derived (new Lean, ring-first, 0 sorry)

`folio/quantum-observable-universe/lean/QOU/Nuclear/QuasiSpinSeniorityStaggering.lean`, over
any commutative ring R, with the operators in any R-algebra E (states are elements of E in the
left regular representation, so the module stays at pre-transcription stage T2), from only

- `[S₋, S₊] = Ω − N̂` and `[N̂, S₊] = 2 S₊`,
- a seniority-v state φ: `S₋ φ = 0`, `N̂ φ = v φ`:

| Lean | Statement |
|---|---|
| `number_iterate` | `N̂ S₊ᵏφ = (v + 2k) S₊ᵏφ` |
| `lower_iterate_succ` | `S₋ S₊ᵏ⁺¹φ = (k+1)(Ω − v − k) S₊ᵏφ` (induction on k: one commutator per step) |
| `pairing_eigen` | `−G S₊S₋ (S₊ᵏφ) = −G k(Ω − v − k + 1) · S₊ᵏφ` (Racah's seniority energy) |
| `pairing_staggering` | `E(m pairs, v=0) + E(m+1, 0) − 2E(m, 1) = −GΩ` for every m |
| `quasi_spin_pairing_gap_package` | the three eigen-statements and `2Δ⁽³⁾ = GΩ`, bundled |

Why the gap does not depend on filling: adding a pair to a seniority-0 state and adding the
odd nucleon both change the energy by terms linear in the number of pairs already present, and
these linear terms cancel in the second difference. What is left is the one pair slot the odd
nucleon blocks, which costs G per slot over Ω slots: GΩ in total, half of it per side.

`lean-verify` (lean-direct, shared cache, 1 thread): exit 0, sorry-free;
`lean-best-practices-lint --diff`: 0 findings.

## 4. What this fixes in Δ(A), and what it does not

On one shell, Δ(A) = G(A)·Ω_F(A)/2, where Ω_F is the pair capacity of the Fermi shell. The
corpus already has Ω_F: the oscillator shell (k+1)(k+2)/2 with k ∝ A^{1/3}
(`ClosedShellOscillatorIdentity`), so Ω_F ∝ A^{2/3}. The A-dependence of Δ is then fixed by
G(A):

- if G·A is a model constant (the `PairClosure27` reading), Δ ∝ A^{−1/3}; the AME three-point
  slope measured in #11277 is −0.22, and the empirical form is 12/√A;
- the coefficient of G is the open input. The only corpus candidate, dim_q(27)·ε ≈ 13.2/A MeV,
  gives a gap too small by r ≈ 1.8 on the exact five-orbit tower (prereg 10), and the tower
  has not converged (median change t=1→2 of 17 %).

**Not derived:** G(A), hence the coefficient of Δ(A). arm_4's (3/2)·w_tet/√A is a model
number on an empirical shape. Wiring the GΩ/2 shape with any G chosen to match staggering data
would be a fit (calibration-and-fitting), so no pairing arm is preregistered or run.

## 5. Card question (for the coordinator)

"The pairing gap's shape is now a theorem (Δ = GΩ/2 on a shell, every filling); its strength
G is not derived. What next?"

- **(A, Recommended)** Keep arm_4 as it is, and mark its pairing row in ACCURACY.md as
  "shape: theorem (GΩ/2); strength: Reading (3/2·w_tet/√A), not derived". Keep bean `qou-r6r0`
  open on G(A) alone.
- **(B)** Open a derivation of G·A from the model's like-pair edge class (the T = 1 two-row
  channel of H₂(q)), preregistered, before any arm.
- **(C)** Also put Δ⁽³⁾ = GΩ/2 into the paper as a proposition in nuclear-interactions, with
  this Lean as its proof (a math PR, needs your tap).
