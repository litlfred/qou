# compute-precision-auditor — memory stable

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## BASELINE — mover rate depends on CONSTANT vs RUNTIME, and the two are opposite

Both measured 2026-09-19, same harness, before arm baselined from a revision:

| arc | what changed | mover rate |
|---|---|---|
| `qou-oiz3` | a FUNCTION (`q_int`) most producers only touch at import | **1 / 18 = 5.6 %** |
| `qou-5eg1` | a CONSTANT family (`_MP`, `_DPS_DEFAULT` 50 → 70) | **8 / 9 = 88.9 %** |

The mechanism is the whole finding: every consumer of a truncated **constant** inherits the
truncation; only a runtime **caller** inherits a function's. Do not carry one arc's rate
into the other. Arc B's moves all sit at **1e-50 … 1e-52** — digits 51+.

## STABLE — `_DPS_DEFAULT` is 70; `Q_50_DIGIT_STR` is pinned at 50

`qou_substrate/constants.py`, since 2026-09-19. It was a survivor of the old serialization
floor (`precision.py:80-82` records the 2026-05-31 move to 60/70 and did not carry it), so
the whole `_MP` family ran 20 digits below what `COMPUTE_DPS` entitles a caller to assume.
`Q_50_DIGIT_STR` is deliberately NOT on `_DPS_DEFAULT` — its name is its specification, and
leaving it at 50 is what holds the blast radius at **116** committed witnesses rather than
**525**. That second 50-dps channel (`mpf(Q_50_DIGIT_STR)`, e.g.
`pyhecke.constants.alpha_em_inv_mp`) is **still open**.

Not an anchor change, and verify it the same way if you touch it:
`q_pinning_50_digit.py` passes the dps EXPLICITLY (`q_at(mp.dps)` at `:108`), so the
anchor-defining witness is a function of `COMPUTE_DPS`, never of `_DPS_DEFAULT` —
re-running it across the bump leaves `q0Value` byte-identical.

## STABLE — long-compute logging discipline

Any background Python expected to run > 5 min (mass table beyond ⁴He,
A-operator extracts at H_9+, joint-tower SDP, PSLQ basis > 30, anything
calling `markov_peel.tr_M_atomic` with A ≥ 4) launches as:

```sh
python3 -u script.py 2>&1 | tee /tmp/<script>.log
```

`-u` defeats stdout buffering. The script emits progress every ~10 s or ~5%
of work with wall elapsed + ETA. A silent end with 0-byte output inside the
expected window means it crashed — re-launch with stricter logging, do not
silently abandon. Report bottlenecks in the end-of-task summary.

## BASELINE — re-measure, do not quote

Everything here is a *method*, not an answer.

| what | command | last seen | when |
|---|---|---|---|
| `substantive` verdict over-flag rate | full producer sweep, baselined from `git show origin/main:<witness>` | 58% move / 128 completed — over-flags by ~41% | 2026-08 |
| producers that genuinely fail | the seven-requirement runner above | 2 (`su4_1111_markov_trace_probe`, `qbeta_habiro_element_probe`) | 2026-08-24 |
| missing-dual LP/SDP witnesses | `python3 computations/lp_dual_witness_validator.py` | run it — do not cite a dated baseline | — |
| `path_bridge` bootstrap defects | `python3 computations/audits/path_bridge_bootstrap_audit.py` | 6 | 2026-08-29 |
| `binding_energy(1,1)` cost | cProfile per term, proton pin, no cvxpy | **1052 s** clean: UIC 333 + Frobenius 719 (two kernel passes); **99.75 %** in `lp_accumulator_step_traces_mpfr`. After the kernel memo: ²H-with-cvxpy CPU 1267 → 628 s, ³H CPU 1654 → 1091 s. Cost ≈ 15.5 s × total chain letters (all partitions); full 16-bound-atom table ≈ 64 h → 38 h. | 2026-10-13 |
| `binding_energy(1,1)` wall cost | `hecke_core_legacy.binding_energy(1, 1)`, kernel live | **1233.9 s** (1278.5 s on `origin/main`) for the SMALLEST bound atom; A ≥ 3 strictly worse — `uic_binding_a_series_kernel_live_probe` exits 124 at 2400 s with no rows | 2026-09-12 (superseded row, kept for its method) |

**Read the over-flag row's history before quoting anything near it.** Two
earlier figures were wrong in opposite directions and both were an agent's
own: 39% came from PER-WITNESS sampling when 119 of 268 witnesses shared one
producer, so one "did not move" fact counted ~119 times; 73% came from the
contaminated baseline above. This is the single strongest argument in this
file for the BASELINE rule.

`hadron_knot_table` **does not crash — it is very slow.** The three A=1
atoms complete, then deuterium ran a full **50 minutes** and was killed by
its own timeout (`exit 124`) with zero tracebacks. "Does not crash" is
established by the *code* (an exact chain provably never reaches a scipy
call after `da645cf0f32`/`46dcfc62a57`); the run corroborates and does not
prove it. What the run establishes on its own is the **cost**: > 50 min for
one bound atom of nineteen. Do not expect the table to finish.

---

## STABLE — Ocneanu-weighted character sums collapse to a closed form; stop building matrices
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
