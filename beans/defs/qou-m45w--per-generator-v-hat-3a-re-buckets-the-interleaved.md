---
# qou-m45w
$schema: bean/1.0.0
title: per_generator_V_hat_3A re-buckets the interleaved nucleon word by generator; v_p = V0·V1 is the grouped-word trace
status: in-progress
type: bug
priority: high
tags:
    - compute-accuracy
created_at: 2026-11-27T20:31:47Z
updated_at: 2026-12-24T01:27:01Z
parent: qou-myts
---

## Finding (2026-11-27, PR #9670)

`computations/mass_at_3A_proper.py::per_generator_V_hat_3A` buckets each word's
factors by generator (`word_by_gen[g].append((c, d))`) and then multiplies each
bucket into a single `α_i σ_i + β_i`. So `V̂_i` is computed on the **grouped** word.
`binding_block_multiplicative.py` then uses `v_p = V^p_0 · V^p_1` and
`v_n = V^n_0 · V^n_1`.

Under convention D, `V̂_i = α_i z + β_i`. Lean (`QOU.BraidKnot.tr_block_word`, PR
#9670) proves that `V̂_0 V̂_1` is the Markov trace of the **ascending regrouped**
block word `W_0 W_1`, not of the interleaved word. The interleaving matters:
`tr(σ₁σ₂σ₁σ₂) − tr(σ₁²σ₂²) = z² − hz − 1 = −(q⁴+q²+1)/(q²+1)²`, which is never zero.
The intra-nucleon word was fixed to be built interleaved in `nucleon_word_letters`
(bean `qou-hu1f`, 2026-09-05; the comment there gives 82 % at q₀ for `σ₀³σ₁⁻³`
against `(σ₀σ₁⁻¹)³`). The per-generator V̂ path re-buckets that interleaved word,
which undoes the fix on this path. This is the same kind of artifact that
`qou-4383` hunted, at a site that audit's fingerprints do not cover.

## Fix (derived, no fitting)

Replace `v = V̂_0 V̂_1` by the Markov trace of the block's interleaved word,
`tr(wordVal 0 w)` (Lean `tr_blockProd_pn`: the vacuum trace is
`tr(w_p)^Z · tr(w_n)^N` with each block read at offset 0). Then re-run
`binding_block_multiplicative.py`, `binding_via_interface_knot.py` and the
witnesses downstream, and report how far the numbers move.

Measure first: compute `tr(w_p)` exactly (sympy ℚ(q), or mpf at q₀) against the
grouped `V̂_0 V̂_1`. A difference of zero would mean the words commute
generator-wise. That is not expected.

## 2026-11-27 — fixed in PR #9694 (head 10a20aeed52)

`binding_block_multiplicative.py` v_p, v_n are now the convention-D trace of the block word as laid down (exact TL sweep): 0.629328402202921918 / 0.475133517155682213. These equal the Lean trP / trN. They were 0.7084 / 0.6004 (grouped word, normalized Plancherel). New witness checks: trP, trN, and the whole free deuteron trace equals v_p·v_n (tr_blockProd_pn at Z = N = 1), tolerance 1e-40.

Before → after, B (T1+T2+T3, MeV): ²H 3.146 → 3.047, ³H 7.650 → 7.561, ⁴He 14.117 → 14.046, ¹²C 135.994 → 135.990, ⁵⁶Fe unchanged. T1 moves a lot (²H 0.425 → 0.299), but B is dominated by the T2/T3 dilogarithm terms.

Still open: T2/T3 read per-generator V̂ under weight_scheme="normalized_plancherel", which is not a Markov trace, so T1 (convention D) and T2/T3 (Plancherel) now use different traces. Not changed here.

2026-11-28 (merge-steward): PR #10004 (`AlphaSeniorityPreformation.lean` 0 sorry + 3 two-step SHA-stamped 80-dps proton-pinned witnesses, 19/19 passed) landed on `origin/main` (`ef0b7571363f020ecc4cb69a0c66b14e42c96c88`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-19 — claimed (thread "Write contact weight as a Turaev–Viro trace", branch claude/project-thread-vzhv64)
Step: measure how far T2/T3 move when the per-generator V̂ under normalized_plancherel is replaced by the convention-D Markov trace of the block word (same trace as T1). Measure first; no production change without an owner card.

## 2026-12-19 measurement (thread "Write contact weight as a Turaev-Viro trace")
T1 already uses the convention-D block word traces (v_p=0.629328, v_n=0.475134). T2/T3 still read the witness interface factors. Swapping in `load_interleaved_convention_d_factors` (same file) at q0, full_pairs T3:
- interfaces: V_pp 0.10453 -> 0.61269 (= z_D), V_nn 0.10453 -> 0.40363, V_pn 0 -> 0.50823; intra-block split (0.671, 1.055)/(0.552, 1.088) -> sqrt split 0.7933/0.6893.
- B_MeV witness -> convD (AME is a reference column only, nothing fitted): D 3.047 -> 1.641 (2.225); T 7.561 -> 4.162 (8.482); 3He 7.552 -> 3.733 (7.718); 4He 14.05 -> 7.33 (28.30); 6Li 32.90 -> 17.19 (31.99); 12C 136.0 -> 71.3 (92.2); 16O 243.4 -> 127.7 (127.6); 56Fe 3022 -> 1594 (492).
- T2 falls about 35-40 percent and T3 roughly halves at every A.
- Second inconsistency: `predict_binding` hardcodes T1_atom = 0 because the witness V_pn = 0. Under convention D V_pn = 0.508 is nonzero, so that structural zero no longer holds.
Measured only; production unchanged pending an owner card. Script: /mnt/project-files/handoff/m45w-t2t3-convD-compare-2026-12-19.py



## 2026-12-24 01:27Z owner answer, claimed
litlfred chose "Interleaved everywhere" on the card in 'Derive the strong binding terms', and that thread is doing the work. Do not reassign.
