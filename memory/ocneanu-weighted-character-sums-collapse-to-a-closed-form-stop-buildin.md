---
$schema: folio-memory/v1
id: ocneanu-weighted-character-sums-collapse-to-a-closed-form-stop-buildin
label: stable
summary: "Ocneanu-weighted character sums collapse to a closed form; stop building matrices"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Under `jones_wenzl` weights (Σ w_λ d_λ = 1, Σ w_λ χ_λ(σ) = z = q³/(q²+1)), any weighted
character sum of a per-generator element α·σ_i + β is exactly α·z + β. Checked at 90 dps for
n = 3A, A = 1..12 with χ_λ(σ) = q f^{λ/(2)} − q⁻¹ f^{λ/(1,1)} (skew SYT counts; matches the
float64 seminormal traces at n = 3, 6, 9). `mass_at_3A_proper.per_generator_V_hat_3A` now uses it
(2026-11-30, `claude/mtower-precision-fix`): ¹²C in 7 s where the numpy path OOMs at ⁴He in a
small container. Pre-fix B moved only at the float64 floor (²H 8.5e-17, ⁴He 1.4e-16 rel).
- 2026-11-30 (M_tower precision, qou-mtwr): gates full family both arms, logs byte-identical
  (6 RED, all pre-existing; my file in 0 lines). TRAP: the prompt's "MEMORY.md is 237 lines"
  was stale (834). TRAP: a "before" arm that OOMs writes nothing, so the diff you read is
  after-vs-after; check the producer exit code before trusting a 0-move diff.

- [LP-dual validator flags](lp-dual-validator-flags.md) — TRAP: the 6 linprog-flagged witnesses are NOT re-routable to lp_dual_solver (different LP form)
- 2026-12-11 (qou-lpdr, LP/SDP drain): `pyhecke.exact_simplex.simplex_lp` (exact Bland simplex,
  KKT certified in Q) now backs `lp_dual_solver`'s non-clarabel paths and `exact_lp`. Two TRAPs:
  * **An argmin / dual of a DEGENERATE LP is not an invariant.** Swapping HiGHS for an exact
    solver moved the reported vertex or dual point in 4 of 7 producers with the optimum unchanged
    (pn_alpha L+ <-> L-, compound_shift_nf T active set {..4} -> {..5}, k_versus_selected x*,
    phase_b y0 = 0 vs not). Before calling an active set "discrete / robust", check uniqueness.
  * **Read a float64 the way the canonical path reads it.** clarabel ships `repr(float(x))`, so
    an exact solve on the binary value answers a different LP (1e-17 apart) and a derived rhs
    (n = sum u/G) must be built from the SAME rationals or the system is exactly inconsistent.
  Also: venv2's `pyhecke`/`qou_substrate` editable installs point at /home/user/qou, not the
  worktree; put the worktree's `tools/*/python` first on PYTHONPATH (memory 2026-10-13 again).

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-stable.md` (owner card "Traps and stable facts only")._
