# compute-precision-auditor — memory

Entry types: **STABLE** · **TRAP** · **BASELINE** (re-measure, never quote).
Seeded 2026-08-29 from `AGENTS.md`. Confirm entries as you use them.

---

## STABLE — the gates and where they live

- `scripts/precision-gates.sh` — the whole NO-FLOAT64 family in one pass:
  two ratchets (raw-float64, float64-padding), three source-level gates
  (`mpf(<float>)`, `mp.dps` no-op, module-const), the q₀ anchor-flip and
  drift gates, plus the no-free-parameter certificate as advisory. Exits 1
  on any blocking red; does not stop at the first failure. `--changed`
  makes it cheap.
- `scripts/check-sidecars.sh` — maps changed files → applicable QA sidecar
  criteria; also runs the §7c base-ring check on un-sidecar'd library Lean.
- `scripts/precommit-precision-warn.sh` — a `PreToolUse` Bash hook that runs
  the **raw-float64 ratchet only** on commits touching a witness or a
  `computations/` script.
- `computations/lp_dual_witness_validator.py` — LP/SDP dual-field presence.
- `computations/witness_staleness_triage.py` — see the triage entry below.

## STABLE — why the hook is warn-only, and runs one gate

Three deliberate properties; do not "improve" them away. **It always exits
0** — a `PreToolUse` hook exiting non-zero stops the tool call, and a bare
container (no `mpmath`/`numpy`/`scipy`) is the *default* here, exactly when
a blocking hook would brick every commit; warn-on-commit was the owner's
choice 2026-08-25 and the push-side block was offered and **declined**.
**Ratchet only** — measured, ratchet 1.8 s vs full `precision-gates.sh`
3 m 12 s, and a hook runs before the tool call, so wiring the family in
buys avoidance, not safety. **Not a substitute for the preflight** — run
the family yourself.

## STABLE — CI will not catch this; asked and answered

The gates were already strict in `.github/workflows/witness-staleness.yml`
and three dirty witnesses reached `main` anyway (bean `qou-mnrd`). That
workflow is `workflow_dispatch:` only under the 2026-06-30 Actions-billing
directive, so on a push it never runs. Leaving it dispatch-only was
**reaffirmed by the owner 2026-08-09** with that failure cost on the table,
against both a path-filtered trigger and full push+PR triggers. Do not
re-propose enabling it without a new reason.

Beans `qou-mnrd` and `qou-82ur` reached the same finding from opposite
directions: dirty witnesses land, get drained, and are replaced by
different dirty witnesses.

## STABLE — probes are not exempt (owner directive 2026-08-18)

In any `computations/` script, probes included:

1. **Never compute in `float`.** Carry `mpmath.mpf` end to end. `float(x)`
   is permitted only inside an f-string for display, and prefer `mp.nstr`.
   `hf = float(G.h)` followed by arithmetic is a computation, not a display.
2. **Never aggregate with `statistics`/`math` over floats** — `st.mean`,
   `st.pstdev`, `math.sqrt`, `sum()` over floats all accumulate error. Use
   `mpmath` equivalents, or `Fraction` when the quantity is exact.
3. **A float64 input poisons the whole result.** If a probe reads a float64
   table (e.g. `pyhecke.trace.TR_M`), the output resolves to ~1e-16 *no
   matter what is true*. Find the exact route (symbolic `ℚ(q)`, `Fraction`,
   NF/GS basis over an exact ring) or state the question **unanswered**.
4. **Never call a float64 agreement "exact"/"identical"/"to N digits".**

The directive followed a probe that ran a Markov-trace multiplicativity test
against the float64 `TR_M` table, wrote "the product formula is exact …
interleaved − product = 7.4e-17", and filed the float64 resolution as a
scope caveat rather than as a reason the test could not answer the question.

## TRAP — witness staleness: `scriptCommitSha` drift is NOT staleness

Rebase-merge rewrites every branch commit sha, so that field is
stale-on-arrival for any producer committed on a branch, and no branch-side
refresh can fix it — the merge *is* the rewrite. It is informational
provenance only; the enforcement paths already ignore it
(`witness_dependency_drift.py` keys on `scriptHash` alone; `witness.py`
masks it in `_EPHEMERAL_META_FIELDS`). Measured cost of the old wording:
two false positives, zero true positives (bean `qou-wsha`). **Never
mass-refresh it.**

Genuine `scriptHash` drift is weaker but the same waste when the producer is
expensive: it is a **whole-file hash**, so a comment- or docstring-only edit
drifts it while the recomputed payload is byte-identical. Worked case:
`canonical-ordering-dof` drifted `87418d646ff1` → `894cafe018ee` on +21
lines that are **all comment** (bean `qou-zv2l`).

## TRAP — run the triage before spending the witness budget

`computations/witness_staleness_triage.py` normalises both producer versions
through `ast.unparse` (comments, docstrings, formatting gone). Re-measured
three times across 1564 commits of `main`: **zero** of ~700 self-stale
witnesses were safe to refresh. Source-identical is necessary, not
sufficient — two further gates bite:

- **Import-cone drift — the one that actually bites.** A producer's source
  can be byte-stable while a module it *calls* changed.
  `binding_canonical.py` is source-stable across its drift window, yet
  `tr_M_atom` moved `0.388 → 0.575` (48%) because
  `tr_m_atom_via_transfer.py` changed. A file-local `git diff` cannot see
  this — use `computations/witness_import_cone_staleness_audit.py`.
- **Bare producers.** Some never emit provenance; the `scriptHash` on disk
  was added downstream. Re-running one *deletes the field the audit keys on*
  (measured: 15 keys in, 7 and 9 out). Fix the producer first.

**Environment is a hazard, not a measured cause here.** The 48% above was
first reported as an environment effect; that was wrong — re-run with
`pyhecke_native 0.9.0`, every recorded package matched and it reproduces
byte-identically. Check the `environment` block, but this corpus has not yet
produced a confirmed environment case.

## TRAP — `fmt()` is not the universal answer (see `draining-raw-float64.md`)

Right for a **computed** value, **wrong for a READ one**: `fmt(mpf("2.2245662"))` prints
a 9-sig-fig measurement to 60 digits — emit the source's decimal **text verbatim**
(`ame_2020_binding_energies.py`). **Read `draining-raw-float64.md` first**: float→string
is not automatically a drain (`mp.dps` defaults to **15**); raising dps *manufactures*
digits against a ±1e-12 divisor; a 2⁻⁵⁴/2⁻⁵⁵ residue is the arithmetic floor.

## TRAP — a `nohup … &` long compute dies at TURN END (see `measurement-hygiene-traps.md`)

Launching a long sweep as `nohup … &` inside a `run_in_background: true` Bash call
orphans it from the harness: it dies at the turn boundary, and the completion
notification's `exit code 0` describes the **wrapper**, not the compute. Measured twice
in one session (bean `qou-oiz3`) — both deaths coincided with the turn ending, on two
different producers, which is why both looked like probe failures. Pass the compute to
`run_in_background` **directly**, no `nohup`, no `&`. Before reporting progress on any
background sweep, check `pgrep -f <driver>` and the log's age — a tail alone cannot tell
"running slowly" from "dead six hours ago". Full write-up, and the stateless-driver
corollary that saved the run, in **`measurement-hygiene-traps.md`**.

## TRAP — producers write SIBLING witnesses

The isotope producer rewrote 21 `canonical-isotope-witness-Z*.json` files
the sampler never targeted. Anything that re-runs producers to compare must
restore the **whole** `computations/` tree afterwards, not the one file it
was looking at, or it leaves a dirty tree that reads as real work.

## TRAP — judging a producer's exit code (see `producer-health.md`)

A non-zero exit is **not** a defect and a traceback is **not** either. Four
producers exit non-zero *by design* and explain themselves on **stdout**,
which a stderr-only harness never sees; one raises a guard exception its own
cone defines. "14 crash" was corrected to **2** on 2026-08-24 once the runner
was fixed. Setting `PYTHONPATH` — which the runner needs — **masks** a whole
defect class (`import _path_bridge` before the `sys.path` bootstrap; six such
scripts were live on `main`, bean `qou-0e1t`).

Read **`producer-health.md`** in this directory before running producers in
bulk: it carries the seven-requirement runner contract, the by-design
refusals by name, and the `path_bridge` case in full.

## More sections, by title

Read one when its title matches what you are about to do.

- [TRAP — mask volatile keys or you measure your own harness](memory-traps.md#trap--mask-volatile-keys-or-you-measure-your-own-harness)
- [TRAP — an `mpf` can be mpf-TYPED and float64-VALUED; check the SOURCE, not the type](memory-traps.md#trap--an-mpf-can-be-mpf-typed-and-float64-valued-check-the-source-not-the-type)
- [TRAP — a CACHED mpf inherits the ambient dps of whoever touched it FIRST](memory-traps.md#trap--a-cached-mpf-inherits-the-ambient-dps-of-whoever-touched-it-first)
- [TRAP — a per-block float64 bound does NOT transfer to a cancelled total](memory-traps.md#trap--a-per-block-float64-bound-does-not-transfer-to-a-cancelled-total)
- [TRAP — an IMPORT can reassign the global `mp.dps` inside your `workdps`](memory-traps.md#trap--an-import-can-reassign-the-global-mpdps-inside-your-workdps)
- [TRAP — `chi_all_lambda_any` carries its OWN `dps=50`, not the ambient `mp.dps`](memory-traps.md#trap--chi_all_lambda_any-carries-its-own-dps50-not-the-ambient-mpdps)
- [TRAP — a FINITE-SIZE threshold is an artifact in its own right, and it manufactures positives](memory-traps.md#trap--a-finite-size-threshold-is-an-artifact-in-its-own-right-and-it-manufactures-positives)
- [TRAP — mpmath `eig` fails where `eighe`/`eigsy` succeed; for a tridiagonal use Sturm](memory-traps.md#trap--mpmath-eig-fails-where-eigheeigsy-succeed-for-a-tridiagonal-use-sturm)
- [TRAP — an IMPORT cone is not an EXPOSURE count; instrument the call](memory-traps.md#trap--an-import-cone-is-not-an-exposure-count-instrument-the-call)
- [TRAP — mpmath rounds to the CONTEXT's precision, not the operands'](memory-traps.md#trap--mpmath-rounds-to-the-contexts-precision-not-the-operands)
- [TRAP — a sweep that cleans "stray" root witnesses by PATTERN deletes TRACKED ones](memory-traps.md#trap--a-sweep-that-cleans-stray-root-witnesses-by-pattern-deletes-tracked-ones)
- [TRAP — `git checkout -- computations/` ate a source edit AGAIN (2026-09-19)](memory-traps.md#trap--git-checkout----computations-ate-a-source-edit-again-2026-09-19)
- [BASELINE — mover rate depends on CONSTANT vs RUNTIME, and the two are opposite](memory-stable.md#baseline--mover-rate-depends-on-constant-vs-runtime-and-the-two-are-opposite)
- [STABLE — `_DPS_DEFAULT` is 70; `Q_50_DIGIT_STR` is pinned at 50](memory-stable.md#stable--_dps_default-is-70-q_50_digit_str-is-pinned-at-50)
- [STABLE — long-compute logging discipline](memory-stable.md#stable--long-compute-logging-discipline)
- [TRAP — `tr_m_word_lq` Case C is a MISSING BRANCH, and #886 forbids auto-chaining](memory-traps.md#trap--tr_m_word_lq-case-c-is-a-missing-branch-and-886-forbids-auto-chaining)
- [TRAP — `binding_energy` depends on whether cvxpy is INSTALLED, and no stamp records it](memory-traps.md#trap--binding_energy-depends-on-whether-cvxpy-is-installed-and-no-stamp-records-it)
- [TRAP — the convention-D zero-weight skip does NOT apply to `binding_energy`](memory-traps.md#trap--the-convention-d-zero-weight-skip-does-not-apply-to-binding_energy)
- [TRAP — `git checkout -- computations/` (what the gate PRINTS) eats your source edits](memory-traps.md#trap--git-checkout----computations-what-the-gate-prints-eats-your-source-edits)
- [TRAP — a gate that is ALREADY red hides every new red in the same gate](memory-traps.md#trap--a-gate-that-is-already-red-hides-every-new-red-in-the-same-gate)
- [TRAP — `physical_proton` is a MANIFEST KEY, not a `q0Anchor` token](memory-traps.md#trap--physical_proton-is-a-manifest-key-not-a-q0anchor-token)
- [TRAP — four detector blind spots seen 2026-10-13 (none fixed; owner-gated)](memory-traps.md#trap--four-detector-blind-spots-seen-2026-10-13-none-fixed-owner-gated)
- [TRAP — re-running in a thin container DOWNGRADES the environment stamp](memory-traps.md#trap--re-running-in-a-thin-container-downgrades-the-environment-stamp)
- [BASELINE — re-measure, do not quote](memory-stable.md#baseline--re-measure-do-not-quote)
- [TRAP — `y_lambda_at` returns sympy `Float` on exact `Rational` input (bean `qou-g1gz`)](memory-traps.md#trap--y_lambda_at-returns-sympy-float-on-exact-rational-input-bean-qou-g1gz)
- [STABLE — Ocneanu-weighted character sums collapse to a closed form; stop building matrices](memory-stable.md#stable--ocneanu-weighted-character-sums-collapse-to-a-closed-form-stop-building-matrices)
- [Session log](session-log.md)
