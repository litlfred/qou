---
# qou-bi43
$schema: bean/1.0.0
title: 'PORT PLAN: mu_p-isotypic chi block-decomposition to hecke-engine (derived-chi catalogue phase 2)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T18:30:53Z
updated_at: 2026-12-27T14:20:00Z
parent: qou-5vkl
---

## Context

Follow-up to the Rust-GP port on branch
`claude/rust-port-chi-catalogue-2026-08-02` (commits aec7f04b, 5aafbc85).
That port moved the **total-character** `direct` reference in
`computations/derived_chi_catalogue_matrix_m.py` Tests 5/6/7 to the Rust
Geck–Pfeiffer engine via the new `chi_lambda_via_rust_gp` wrapper
(existing `pyhecke_native.chi_q_via_gp`). End-to-end wall 28.96s -> 12.62s
(2.3x).

**Remaining symbolic cost = the mu_p-isotypic block decomposition**
`chi_lambda_mu_p_contributions` (cProfile: ~24.9s cumulative on the
pre-port sweep). This has **no Rust equivalent**: `chi_q_via_gp` returns
the *total* character, not the per-mu_p contributions
`Tr[B_p[mu_p] · M_pp[mu_p] · B_n[mu_p]]`. It stays pure-sympy (Hoefsmit
seminormal matrices, sub-block `.extract`, per-block `sp.cancel`).

## Exact function to port

`chi_lambda_mu_p_contributions(shape, word_left, bridge_sign, word_right,
k_split, q)` in `computations/derived_chi_catalogue_matrix_m.py`
(lines ~437-501). It:
1. builds the seminormal generators `seminormal_matrices_qrat(shape, q)`,
2. forms `B_p = word_to_matrix(word_left)`, `M = get_sigma(k_split,...)`,
   `B_n = word_to_matrix(word_right)` (all dim×dim, sp.cancel per multiply),
3. groups SYTs by `mu_p = syt_first_k_shape(T, k_split)`
   (`group_syts_by_mu_p`),
4. for each mu_p: `Tr[ B_p.extract(idxs,idxs) · M.extract · B_n.extract ]`.

## hecke-engine entry point to ADD

`tools/hecke-engine/src/seminormal.rs` (or a new `chi_mu_p.rs`):

```
pub fn chi_mu_p_contributions_gp(
    shape: &[usize],
    word_left:  &[(i32, usize)],   // (sign, gen_1based)
    bridge_sign: i32,
    word_right: &[(i32, usize)],
    k_split: usize,
) -> Vec<(Vec<usize>, Vec<(i32, String)>)>   // (mu_p, Laurent coeffs)
```

- Reuse the existing seminormal-block machinery already backing
  `chi_q_via_gp` / `chi_via_gp_hoefsmit` (Hoefsmit natural form, exact
  `BigRational` entries; the total character is already exact-integer, so
  each mu_p block-trace is an exact Laurent poly too).
- Enumerate SYTs and their `first_k_shape` in Rust (there is already SYT
  enumeration behind `chi_q_via_gp`); build the sub-block trace with
  `num_rational::BigRational`, collect the integer Laurent poly per mu_p.
- **One FFI call per (shape, split-word)** — whole-compute granularity
  (compute-author §2.1). Do NOT cross the boundary per mu_p or per entry.

## pyhecke-native FFI signature (§2.3)

`tools/pyhecke-native/src/lib.rs`, mirroring `chi_q_via_gp`:

```
#[pyfunction]
fn chi_mu_p_contributions_gp(
    shape: Vec<usize>,
    word_left: Vec<(i32, usize)>,
    bridge_sign: i32,
    word_right: Vec<(i32, usize)>,
    k_split: usize,
) -> PyResult<Vec<(Vec<usize>, Vec<(i32, String)>)>>
```

Returns `[(mu_p_partition, [(half_exp_key, coeff_str), ...]), ...]`.
Python reassembles each mu_p Laurent list to a sympy Expr exactly as
`chi_rust_at_qval` does (half-exponent key convention: math q-exp =
d_int/2). Minor version bump on pyhecke-native (new public API).
Build: `maturin build --release` + `pip install` the wheel (§4.3;
`cargo`/`maturin` ship in the sandbox — do NOT `lake build`).

## Cross-check harness (mandatory, 40+ digits)

Extend `computations/derived_chi_catalogue_rust_gp_crosscheck.py`:
for each (shape, split-word), assert the Rust per-mu_p contributions
equal the pure-Python `chi_lambda_mu_p_contributions` dict —
`sp.cancel(py[mu_p] - rust[mu_p]) == 0` per mu_p — AND the summed
character matches `chi_q_via_gp`. Both exact-integer => exact agreement
(digits=inf); the 40-digit q0 floor is the compute-author bar. This is a
§3 algebraic preflight on the block-trace identity before shipping.

## Why >1 session

Requires new Rust: SYT-restriction/first_k_shape enumeration + per-mu_p
BigRational sub-block trace inside hecke-engine, a new pyhecke-native
binding, a wheel rebuild, and the extended cross-check. The total-character
port (this branch) was fast only because `chi_q_via_gp` already existed;
the mu_p variant does not, so it is genuinely new kernel work.

## Cheaper alternative (record, do not silently adopt)

The decomposition IDENTITY (direct == factored) could instead be validated
at enough EXACT-RATIONAL q sample points (q0 + a few integer probes >
Laurent degree) rather than symbolically — Test 8 already shows numerical-q
mu_p is ~17-27x faster and consistent. A Laurent-poly identity holding at >
(deg+1) distinct exact-rational points IS a proof. This needs NO Rust but
is a numerical-sampling change, not a Rust port; note it as an option, keep
the Rust kernel as the canonical route.

In-progress in Round 101 PR litlfred/qou#8450.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.

## 2026-12-27 15:30Z released (thread "Drain stability beans, slice 2 of 5")
Not worked: a math derivation (mu-p isotypic chi-block port) on a theme card; out of scope for a chore drain. Claim released.

## 2026-12-27 14:55Z re-claimed (thread "Drain stability beans, slice 2 of 5", coordinator ask)
Plan: exact-rational-q Rust kernel chi_mu_p_contributions_exact in hecke-engine/seminormal_exact.rs (one FFI call per shape+word), pyhecke-native binding, cross-check vs the sympy dict at several rational q.

## 2026-12-27 17:00Z (thread "Drain stability beans, slice 2 of 5")
Kernel done: hecke-engine seminormal_exact::chi_mu_p_contributions_exact + pyhecke-native 0.10.0 binding + probe derived_chi_catalogue_mu_p_rust_crosscheck.py (60/60 exact per-mu_p matches vs sympy at q0, 3/2, 7/5; sympy 5.8 s vs Rust 0.31 s). Commit a14ea315e8 in PR #20817. Left: wire Test 5-8 of derived_chi_catalogue_matrix_m.py onto the kernel (numerical-q route) after merge; symbolic Laurent output not provided (exact rational q only).
