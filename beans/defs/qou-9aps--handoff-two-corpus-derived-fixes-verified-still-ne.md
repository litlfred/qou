---
# qou-9aps
$schema: bean/1.0.0
title: 'HANDOFF: two corpus-derived fixes verified still-needed on main but UNPUSHED — the force-with-lease push was denied; patches inline'
status: completed
type: task
priority: normal
created_at: 2026-12-04T17:45:49Z
updated_at: 2026-12-04T21:30:00Z
---

Written at session close. Both fixes were **made, committed and re-verified as still
needed on `main` `001b11413d5`** (2026-12-04T17:45:49Z), and both are **unlanded**, because the push that
would carry them was denied. The container dies with the session, so the patches are
inline below — do not go looking for the branch.

## Why they are unpushed, and it is not a defect to re-litigate

The session's assigned branch `claude/l2-1-ppq-gaps-c9zuwt` has a **merged** PR (#7159).
Its own work was fully absorbed into main (its last commit's audit doc,
`docs/audits/2026-09-08-l2-1ppq-research-program-gaps.md`, is byte-identical to main's
copy), so it held only already-merged history and the branch-restart rule permits a
`--force-with-lease` push. **The harness denied that push as destructive** — reasonably,
since it rewrites a merged ref. I did not route around it. Whoever picks this up should
apply the patches on a **fresh branch** instead; there is nothing to preserve on the old
one.

## Fix 1 — `.gitignore` is missing `tools/*/target/` (351 MB untracked)

`.gitignore` ignores `/target/` (:333) and `crates/*/target/` (:334) but **not** the
per-package crates under `tools/`. `maturin build --release` from `tools/pyhecke-native/`
is the documented way to build the PyO3 extension — that package is not on PyPI, so a
container without it is the *default* — and it writes `tools/pyhecke-native/target/`:
**measured 351 MB** of `target/release`, `target/wheels` and `.rustc_info.json`.

Consequence, observed in this session: every agent following the documented build leaves
351 MB untracked, and the repo's **stop hook then asks for it to be committed**, against
the file-hygiene rule "never commit `.lake/`, `lake-packages/`, or `build/`"
(`skills/local/qou-lean-rules.md`; AGENTS.md §8 before #10342). Untracked count 1 -> 0
with the rule.

Still open on `main` `001b11413d5`: confirmed, only the two older rules are present.

```diff
diff --git a/.gitignore b/.gitignore
index e7fa1f9e279..36013ab5d51 100644
--- a/.gitignore
+++ b/.gitignore
@@ -332,3 +332,12 @@ docs/_data/
 # Rust Cargo workspace build outputs (top-level Cargo.toml + crates/*)
 /target/
 crates/*/target/
+# ... and the per-package crates under tools/ (pyhecke-native, hecke-engine and the
+# hecke-engine-* bindings). `maturin build --release` from tools/pyhecke-native/ is the
+# documented way to build the PyO3 extension (that package is not on PyPI, so a
+# container without it is the default), and it writes tools/pyhecke-native/target/ --
+# measured 351 MB of release objects and wheels. Without this rule that lands as
+# untracked output and the repo's stop hook asks for it to be committed, against the
+# file-hygiene rule "never commit .lake/, lake-packages/, or build/"
+# (skills/local/qou-lean-rules.md; was AGENTS.md section 8 before #10342 split it).
+tools/*/target/
```

## Fix 2 — `WtraceRadicalSemisimple.lean` names a blocker its own corpus has closed

The module docstring calls the hook length formula **"the real gap"** blocking
`finrank_traceQuot = catalan (n+1)` — absent from Mathlib, proved in-corpus only for
`n <= 4` (`shapesLE4`, by `decide`) plus `n = 5`. True of the **general-shape**
Frame-Robinson-Thrall theorem, which is still open — but **this chain never quantifies
over general shapes.** `finrank_traceQuot` sums over `TwoRowIdx n`, so it needs the
identification only on **two-row** shapes, and that is proved at general `(m, k)`,
sorry-free:

    QOU.SchurWeyl.TwoRowSYTBallot.numSYT_twoRow_eq_dimHLF (m k : N) (h : k <= m) :
      (numStandardYoungTableaux (twoRow m k h) : Z) = ((dimHLF [m, k] : N) : Z)

(`TwoRowSYTBallot.lean:229`), via `numSYT_twoRow_eq_ballot` after
`dimHLF_two_row_eq_ballot`. No `decide`, no shape enumeration, no hypothesis confining
`n`. **So the `n <= 4` / `n = 5` figures are not the state of this bridge.**

What remains is bridge 2 only: reindexing `TwoRowIdx n` by second-row length to meet
`dimHLF_two_row_sq_sum`'s `range (n / 2 + 1)` — bounded finite combinatorics, mechanical.
Recorded on bean `qou-7vht`, left `todo` for exactly that reason.

The patch also drops the `TwoRowDimCatalan` over-claim flag this docstring carried: that
module now cites `numSYT_twoRow_eq_dimHLF` directly (`TwoRowDimCatalan.lean:32`), so its
"actual standard-Young-tableau counts" reading is true on two-row shapes.

Still open on `main` `001b11413d5`: confirmed, 3 lines still match `the real gap` / `n <= 4`.

```diff
diff --git a/folio/quantum-observable-universe/lean/BraidKnotOctonion/WtraceRadicalSemisimple.lean b/folio/quantum-observable-universe/lean/BraidKnotOctonion/WtraceRadicalSemisimple.lean
index 75c5021e937..1f4062ddef4 100644
--- a/folio/quantum-observable-universe/lean/BraidKnotOctonion/WtraceRadicalSemisimple.lean
+++ b/folio/quantum-observable-universe/lean/BraidKnotOctonion/WtraceRadicalSemisimple.lean
@@ -59,26 +59,35 @@ sum-of-squares identity is proved **at general `n`, sorry-free**:
 `QOU.Mathlib.ballot_sq_sum_catalan` (reflection + Vandermonde — no induction, no tableau) and
 `QOU.Mathlib.dimHLF_two_row_sq_sum`.  Bean `qou-7wf6`, PR #5360.
 
-So what blocks `finrank_traceQuot = catalan (n+1)` is **neither** of those, but the two bridges
-between them:
-
-* **The hook length formula, and this is the real gap.**  `dimHLF l := (sz l).factorial /
-  prodHooks l` is the hook-length *formula*, while `finrank_traceQuot` counts
-  `Fintype.card (StandardYoungTableau …)`.  Identifying them is the Frame–Robinson–Thrall
-  theorem, which is **absent from Mathlib** (`Mathlib/Combinatorics/Young/` carries no such
-  result and not even `numStandardYoungTableaux`) and is proved in this corpus only for
-  `n ≤ 4` — `QOU.Mathlib.SYTEnum.numStandardYoungTableaux_eq_dimHLF_le4`, whose hypothesis is
-  literally `hmem : l ∈ shapesLE4`, discharged by `decide` — plus `n = 5` in
-  `QOU.Mathlib.SYTFrobeniusDim`.
-* **A reindexing** of `TwoRowIdx n` by second-row length, to meet
-  `dimHLF_two_row_sq_sum`'s `∑ k ∈ Finset.range (n / 2 + 1)`.  Bounded finite combinatorics.
-
-Consequence worth stating plainly: `QOU.Mathlib.TwoRowDimCatalan`'s own module docstring
-describes `dimHLF_two_row_sq_sum` as *"a statement about actual standard-Young-tableau counts,
-not about binomial coefficients"*.  Under `dimHLF`'s definition that is an **over-claim at
-general `n`** — it is a statement about hook-length-formula values, and their identification
-with actual counts is exactly the `n ≤ 4` bridge above.  Flagged, not edited: that file is not
-in this tranche.
+So what blocks `finrank_traceQuot = catalan (n+1)` is **neither** of those, but the bridges
+between them.
+
+### 🟩 CORRECTED AGAIN — the hook-length bridge is SUPPLIED on the shapes this chain uses
+
+This docstring previously named the hook length formula as *"the real gap"*, **absent from
+Mathlib** and proved in this corpus *"only for `n ≤ 4` … plus `n = 5`"*.  That described the
+general-shape FRT theorem, and the general-shape statement is indeed still open — but **this
+chain never quantifies over general shapes.**  `finrank_traceQuot` sums over `TwoRowIdx n`, so
+the only identification it needs is on **two-row** shapes, and that is proved at general
+`(m, k)`, sorry-free:
+
+* `QOU.SchurWeyl.TwoRowSYTBallot.numSYT_twoRow_eq_dimHLF (m k : ℕ) (h : k ≤ m)` —
+  `numStandardYoungTableaux (twoRow m k h) = dimHLF [m, k]`, via the ballot-number route
+  (`numSYT_twoRow_eq_ballot` ∘ `dimHLF_two_row_eq_ballot`).  No `decide`, no shape enumeration,
+  no hypothesis confining `n`.
+
+So the `n ≤ 4` / `n = 5` figures above are **not the state of this bridge** and must not be
+quoted as such.  `shapesLE4` and `SYTFrobeniusDim` remain the only general-shape coverage, which
+is a different and still-open claim.
+
+* **The one bridge that remains** is the **reindexing** of `TwoRowIdx n` by second-row length,
+  to meet `dimHLF_two_row_sq_sum`'s `∑ k ∈ Finset.range (n / 2 + 1)`.  Bounded finite
+  combinatorics — mechanical, not research-grade.
+
+And the `TwoRowDimCatalan` over-claim this docstring flagged is **repaired**: that module now
+cites `numSYT_twoRow_eq_dimHLF` directly (`TwoRowDimCatalan.lean:32`), so its
+"actual standard-Young-tableau counts" reading is now *true on two-row shapes* rather than an
+over-claim.  Do not re-flag it.
 
 ## The Mathlib position, measured
 
```

## Verification status — read before landing

**Fix 2 is NOT machine-validated, and cannot be here.** It is comment-only, and **no
`lake-cache/*` branch exists on the remote any more** (`git ls-remote --heads origin
'refs/heads/lake-cache/*'` returns **0**), so the documented lean-direct restore route is
gone and a real check would need a full Mathlib build. The structural argument is
complete and is all I claim: the `/-!` block closes at line 108, the edit sits at 58-92,
it contains no `-/`, and the file's comment delimiters balance 8/8.

**That missing cache is itself worth someone's attention** — the restore recipe in
`skills/local/lean-environment-setup.md` and the `qou-environment` skill both assume
`lake-cache/qou-<toolchain-slug>`, and the branch-naming rule says branches are never
deleted. Either the orphan branches went in the reorg or they were renamed; either way
every agent following the documented recipe now fails at `fatal: couldn't find remote
ref`. Not beaned separately; flagged here.

Fix 1 needs no Lean check.

## Both are corpus-derived, so neither needs owner scoping

Under `skills/local/ask-owner-before-changing.md` exemption 2: fix 1's convention is
declared two lines above it in the same file and in the Lean file-hygiene rule, and
violated by the path the documented build command writes; fix 2's deciding artifact is a
sorry-free theorem in this corpus that a reviewer can check without reconstructing my
session. That is why they were made without asking.

## Recommendation (agent judgement, not a finding)

Apply both on one fresh branch, `git apply` from this bean, in one PR. Fix 1 is a one-line
hygiene rule with a comment; fix 2 is comment-only. Neither moves a number, so the whole
PR is reviewable by reading it.

2026-12-04 (thread "Fix repo hygiene beans from watch batch 1"): Both patches applied verbatim on a fresh branch: PR #11434. Close when it merges.
PR #11434 merged into main 2026-12-04. Closed.
