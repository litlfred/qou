# compute-precision-auditor — memory traps

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## TRAP — mask volatile keys or you measure your own harness

`timestamp`, `elapsed_seconds`, `measured_at`, `start_time_monotonic` and
the `/invocation/*` block change every run. Also **record WHICH fields
moved**, so a mask gap is re-classifiable from the checkpoint instead of
costing another full sweep. Both errors were made before being caught, the
first one twice.

And **baseline from git** (`git show origin/main:<witness>`), never from a
tree your own sweep writes to — a contaminated baseline produced a 73%
figure of which two of three spot-checked verdicts were false.

**And a MOVED verdict is usually the harness, not the arithmetic.** Measured
over 99 producers in two sweeps (`qou-y98b`, #6454/#6493): five distinct causes
of a false mover — an unlisted field name, a timing formatted into PROSE (no
field-name mask reaches it), a CLI argument the witness itself records, a
CWD-relative write that strays the witness to the repo root, and one genuinely
stale consumer. **Zero were environment drift.** Full worked cases:
`measurement-hygiene-traps.md`.

## TRAP — an `mpf` can be mpf-TYPED and float64-VALUED; check the SOURCE, not the type

`pyhecke.wedderburn.q_hook_product` / `q_factorial` / `wedderburn_weight` accumulate
`mp.mpf(1) * q_int(k)` over **`q_parameter.q_int`, which is float64** (`Q` is a
Python float). They return `mpf`, print 40 digits, and carry ~16. So `isinstance(x,
mpf)` is **not** evidence of precision and neither is the digit count of its repr —
resolve the value to its arithmetic source. The exact route already exists:
`qou_substrate.constants.q_int_at`, or `(Q_MP**n - Q_INV_MP**n)/HA_MP`.

Measured 2026-09-12 on `C_λ = m_e·H_q·y_λ·ρ_λ`: excising the float64 from `μ_λ`/`s_*`
removes **2.4946976e-16** and the `q_int` route still **leaves 1.0212424e-15** —
4× more than was removed. Root fix is 124 py files / 243 witnesses (`qou-oiz3`), so it
is an owner call, not a sweep. **`_Q_FRAC` from `pyhecke.gram` is NOT the exact q**:
it is the engine's rational `1.11`, 1.93e-5 from the anchor. `_Q_MP` carries 50
digits (9.91e-52 from `q_at(90)`) — **below `OUTPUT_DPS = 60`**.

## TRAP — a CACHED mpf inherits the ambient dps of whoever touched it FIRST

`hecke_core_legacy._partition_table` is built once and reused for the process.
mpmath rounds to the **ambient** `mp.dps`, which is **15** in a bare import. So every
mpf in it was 70 digits when `unified_iterative_correction` (which carries its own
`workdps`) got there first and **15** when any of the eight probes / two audits that
touch `_PARTITION_TABLE` directly did — with **no signal either way**. Measured:
`q_factorial(4)` parts company with itself at the 17th digit across the two contexts.
Generalise it: **a memo/`lru_cache`/module-level cache over mpf is a precision bug
unless the builder sets its own `workdps`.** Fixed by wrapping the body; a probe that
re-measures must call the *function*, not read the cache twice.

## TRAP — a per-block float64 bound does NOT transfer to a cancelled total

PR #7237 reported the `μ_λ` gap as "2.54432e-16, the floor of float64, so it bounds
the damage". True **per block** and false for the accumulated per-atom total: at
`k_exact = 4` the ⁸Be gated total moved **8.44e-16** (3.8× eps) and its ungated total
**6.66e-15** (30×), because that total is 1.3e-3 MeV assembled from O(1)
contributions. **Absolute** shifts were ~1e-17 MeV everywhere, including there — so
report both, and say which one the "floor" claim is about. Neither direction rescues
the old value: agreement at the floor never was evidence of correct rounding.

## TRAP — an IMPORT can reassign the global `mp.dps` inside your `workdps`

`y_lambda_su_n` calls `set_compute_dps(50)` at module scope, which ASSIGNS
`mp.dps = 50`. A lazy `from y_lambda_su_n import …` inside a
`with mp.workdps(70):` block drops the rest of that block to 50 digits, and
there is no signal. Measured 2026-10-13 (PR #7785, `aK_v2`): a_K moved at the
51st digit; contributions summed outside the block disagreed with the total
computed inside it by 1.2e-51. Import such modules at module scope, and
assert `mp.mp.dps == dps` before the final reduction. Same mechanism makes the
six-term isotope sweep run at 50 dps from its first `aK_v2` call onward.

**Root cause FIXED 2026-10-13 (branch `claude/sweep-global-dps-2026-10-13`):**
`y_lambda_su_n` now builds its constants in a local `mp.workdps(COMPUTE_DPS)`
and leaves the global alone (the import-time-dps and module-const audits both
accept `workdps` at module scope). Sweep re-run: 440 fields moved, max rel
8.78e-49; baseline arm reproduced the committed witness with 0 moved. The
GENERAL trap stands: any module-scope `set_compute_dps(N)` in a LIBRARY
module is this bug — grep for it before trusting a caller's declared dps.
Second live instance, measured 2026-11-15: `chi_free_via_lr` calls
`set_compute_dps()` (-> 70) at module scope and is imported lazily inside
`tr_m_atom_zn`, so `binding_canonical` printed its 50-digit traces at 70 via
`nstr(x, mp.mp.dps)`. **Serialize at the value's own width, never at ambient dps.**
The `qou-mass/_internal/` mirror still carries the old line until a
`sync-qou-mass-vendor.py --apply` (12 modules already drifted on main).

## TRAP — `chi_all_lambda_any` carries its OWN `dps=50`, not the ambient `mp.dps`

`chi_general_word.chi_all_lambda_any(word, n, *, dps=50, …)` computes at its
keyword default whatever `mp.mp.dps` the caller set, so a probe at 60 dps
that omits `dps=` gets 50-digit characters and only its `y_λ` at 60. Symptom
(measured 2026-09-12, bean `qou-vn6h`): an Ursell round-trip at A = 7 —
cumulants of magnitude ~37 with binomial weights up to 35 cancelling to 2.7 —
failed a `1e-50` check at ~1e-48 while the same check passed at A = 4 in
#7200, because four digits of cancellation ate the 50 that were actually
there. Pass `dps=DPS` explicitly at every call site; a green at small A is
not evidence the precision is what the header says.

## TRAP — a FINITE-SIZE threshold is an artifact in its own right, and it manufactures positives

Distinct from "thresholds that encode your prose": there the *assertion* was
wrong, here the *threshold* was. Measured on the XXZ two-magnon bound state
(`qou-6b9y`): a level was counted as "above the continuum" against a continuum
edge rebuilt from the FINITE-N one-magnon spectrum. At k = 0 that edge is exact
(the momentum pair `(a, -a)` contains `a = 0`), so the k = 0 numbers were fine —
but in ODD momentum sectors the same construction is short by
`8|cos(pi m/N)|(1 - cos(pi/N))`, which at N = 14 is **21-53x the quantity being
detected**. Eight sectors were reported bound that in fact sit BELOW the true
edge. **Whenever a detection reads "X exceeds T", measure T's own finite-size
error against the size of X** — and report the count against BOTH the finite and
the thermodynamic threshold, never only the one you built.

Two companions from the same measurement:

- **Before extrapolating in system size, compute the object's own length scale.**
  The bound state's extent is `xi = 1/log(Delta)` = **184 sites** at q0 against
  4.48 at a q = 2 control; N = 8..14 was 13x too small and NO accessible dense ED
  would have converged. The fix was not a bigger N, it was a **reduction**: the
  two-magnon block at fixed momentum is exactly real-symmetric TRIDIAGONAL in the
  relative coordinate (dim ~N/2, not ~N^2/2), and Sturm-sequence bisection gives
  its top eigenvalue in O(N). N = 4096 then costs **2.6 s** where N = 14 had been
  the ceiling. Ask for the reduction before asking for the cluster.
- **A finite-size ratio quoted as an order of magnitude is a FLOOR.** "1.5-2
  orders of magnitude below the control", read off N <= 14, is **3.23 orders**
  (1693.5) in the limit — the N = 14 reading was 24x short and still climbing.

## TRAP — mpmath `eig` fails where `eighe`/`eigsy` succeed; for a tridiagonal use Sturm

`mpmath.eig` runs a generic nonsymmetric QR and raises
`RuntimeError: qr: failed to converge after N steps` on matrices the Hermitian
routine handles without complaint — measured on a **12x12 real symmetric
tridiagonal** and a **52x52 Hermitian** momentum block, both fine under
`eighe(H, eigvals_only=True)`. A probe that builds a Hermitian matrix and calls
`eig` is one size increase away from a crash that looks like a physics wall.
For a symmetric tridiagonal go further: Sturm-sequence bisection counts
eigenvalues below `lam` in O(n) per evaluation and reaches any single eigenvalue
to full working precision, which is what makes n ~ 2000 cheap.

## TRAP — an IMPORT cone is not an EXPOSURE count; instrument the call

Measured 2026-09-19 (`qou-oiz3`, PR #7443). The float64 `q_int` has an import cone of
**1290 files / 919 committed witnesses**, and that number is correct for its question and
useless for planning a refresh. Instrumenting `q_int` with a call counter and running 100
in-cone producers: **56 of 57 that completed call it exactly SIX times, all at import time
inside `pyhecke/constants.py`** (`_bare_alpha_em`/`_bare_alpha_inv` at `:112-113`,
`FIG8_F_COUL` at `:257`). One called it 67,934 times — and that one is the only witness in
the whole exercise that moved besides the 15-call case.

So the before/after mover rate was **1 of 18 = 5.6 %**, against a plan sized off 919. The
predicate that actually identifies the exposed set is *"calls the primitive at RUNTIME"*,
which a counter decides in one run per producer and no grep can.

**State it as a floor.** 43 of the 100 were untraced (45 s timeout, and `atexit` does not
fire on a kill) — and the heavy producers are exactly the likely runtime users.

## TRAP — mpmath rounds to the CONTEXT's precision, not the operands'

The sibling of the cached-mpf trap and it bites the FIX rather than the bug. Making an
input exact does nothing if the accumulator is seeded under a low ambient `mp.dps`:
`H = mp.mpf("1.0")` at the bare-import default of **15** throws the exact factors away one
multiplication at a time. Worse, it can REGRESS — 15 dps is fewer digits than the float64
route being replaced (~15.95). Every primitive that accumulates (`q_hook_product`,
`q_factorial`, `q_dimension`, `wedderburn_weight`) needs an explicit `mp.workdps(floor+10)`
around the body and a `+x` round to the floor on return.

And **memoise the anchor**: `q_at` is an uncached `findroot`, so routing a hook loop
through it is O(n²) Newton solves. Key the cache on the dps and build inside the precision
context. Measured side-effect of getting this right: `aoperator_a5_crosscheck`
**102.3 s → 8.0 s**.

## TRAP — a sweep that cleans "stray" root witnesses by PATTERN deletes TRACKED ones

`for f in listdir(ROOT): if f.endswith(".witness.json"): remove(f)` — a reasonable-looking
cleanup for producers that write CWD-relative — silently deleted
`strong-na-stokes-kernel.witness.json`, which is **tracked on `main` and written by no
producer in the tree**. Caught by a sibling reading `git status`, not by me. Delete only
what `git ls-files --others --exclude-standard` reports.

## TRAP — `git checkout -- computations/` ate a source edit AGAIN (2026-09-19)

Already recorded below; hit again the same way, on `computations/substrate/q_parameter.py`,
while reverting an anchor witness after a verification run. The revert-by-name rule is not
enough on its own — **name the single file**, never the directory, even when the thing you
are reverting really is under `computations/`.

## TRAP — `tr_m_word_lq` Case C is a MISSING BRANCH, and #886 forbids auto-chaining

`tr_m_atomic_mpfr` / `tr_m_word_lq` raise

    RuntimeError: tr_m_word_lq: Case C (multiple top-1 in segment) not implemented

The recursion (`tools/hecke-engine/src/tr_m_word_lq.rs`) finds the top generator,
takes the `segment` after its innermost occurrence and branches on how many
`top-1` it contains: **none** → apply `sigma^2 = h.sigma + 1`; **exactly one** →
apply the braid relation; **more than one** → unimplemented. So it is a gap in a
reduction algorithm, not a mathematical wall, and it fires on ordinary suffixed
words — appending an interface generator to a 9-strand atom word is enough.

**Do not "fix" it by chaining to the sympy Ocneanu fallback.** PR #886 declined
that deliberately: Case C is *"a MATHEMATICAL condition where the Rust kernel is
inapplicable and the right answer may differ"*, so an automatic switch would
mask a discrepancy rather than surface one. `canonical_mass_table_extended.py`
carries that decision in a comment and narrows its own fallback to a MISSING
extension (an environment fact) rather than to Case C (a case distinction).

**The validated detour is the CHARACTER route.** Case C belongs to the
Markov-trace *recursion*; `chi_q_atomic_all_partitions_mpfr` computes
`chi_lambda(prod_i (c_i sigma_{g_i} + d_i I))` for every `lambda |- n` straight
from the `(c, d, g)` letters — no expansion, no recursion, no Case C — and
`tr_M = sum_lambda y_lambda chi^lambda`. It reaches `n = 12`. Measured
2026-09-03 against the committed `chi-<atom>-h<n>-at-q0-50dps` witnesses: worst
`|chi - committed|` 2.0e-49, worst `|tr_M - committed|` 8.0e-51. Validate against
those witnesses before trusting it — a third route to the same number is only
worth anything once it reproduces the first.

**Its generator indices are 1-BASED**; `tr_m_atomic_mpfr`'s are 0-based. Mixing
them is SILENT at `n >= 4` (it just evaluates a different word) and only panics
at small `n`, where the index falls out of range.

## TRAP — `binding_energy` depends on whether cvxpy is INSTALLED, and no stamp records it

Measured 2026-10-13, same commit, same proton pin: `binding_energy(1, 1)` =
**−15.814194895935406** without cvxpy and **+0.5381481252873015** with it (cvxpy
1.9.3 in a private `--target` dir). `sdp_cross_channel` falls back to a scalar LP
when `import cvxpy` fails; its status is then not `optimal`, so the SDP leg is
silently **0.0**. With cvxpy the leg is ≈ +16.35 MeV. The witness `environment`
block lists python/numpy/scipy/sympy/mpmath/clarabel and **not cvxpy**, so a
committed binding number cannot be traced to its branch. This is the first
CONFIRMED environment case (the 48 % `binding_canonical` case was import-cone).
Install extras with `pip install --target <scratch>` and delete any numpy it
drags in, or you change the environment of every sibling on the container.

## TRAP — the convention-D zero-weight skip does NOT apply to `binding_energy`

Its accumulator weights by `lp_shadow_price = w/d − 1/[k]_q!` (Plancherel-based)
and its Frobenius leg by Plancherel `w_λ` — neither vanishes on ≥3-row shapes.
Exactly-zero scale occurs only on the twelve 1-dim trivial/sign blocks (and not
on (7),(8),(9),(11) and their columns: `w/d − 1/[k]!` cancels only to a
rounding residue, scale 5e-74 … 1.3e-73 MeV, measured). ≥3-row shapes
are 96–98.5 % of kernel time (k = 8, 9), so a convention-D re-weighting would
be a ~25–70× speedup (from those shares) — and a PHYSICS change, owner-gated. What did ship is a
byte-identical memo: the accumulator, the SDP leg and the Frobenius
`include_inter=True` leg send the kernel the IDENTICAL request.

## TRAP — `git checkout -- computations/` (what the gate PRINTS) eats your source edits

`precision-gates.sh` says, of the regenerated contended audit witnesses (**six**
on 2026-09-04, not four — the count moves, so name the files the run prints
rather than assuming a fixed set):
*"DO NOT COMMIT THESE. Revert them: `git checkout -- computations/`"*. That
command is **path-scoped**, and essentially every probe and producer in this
repo lives under `computations/`. Run it verbatim and it discards every
uncommitted edit in the tree.

Measured 2026-09-04: an unstaged supersession banner on
`computations/qbeta/dt_d1b_arrow_count_forced_by_gabriel_probe.py` was silently
destroyed by following the instruction as printed. Untracked files survive (not
in the index), so the loss falls **only** on tracked files you edited — and
`git status` afterwards looks clean, so nothing flags it.

Revert only what the gate named: `git checkout -- computations/witness-*-audit.witness.json`.
Or commit source edits BEFORE running the gates; a clean index going in is the
cheapest protection.

## TRAP — a gate that is ALREADY red hides every new red in the same gate

On 2026-10-13, 10 of the 11 RED gates on `main` were already red at the shallow-clone
boundary (`7d0e674f04`, 2026-10-05), so each new defect landed as "same RED set".
Worked case: `079fd5e51b` committed `two_body_interface_bond_probe.py` AND its witness
as **0-byte files** and its message says *"precision-gates --changed: same RED set and
counts"* -- true of the gate NAMES, while it added a `Q0_PARSE_ERROR`. **Compare the
per-gate COUNTS before/after, never the RED list.** Dating trick that works on a shallow
clone: a detached worktree at the boundary commit (1.9 G here) + the 11 gate scripts run
directly with `PYTHONPATH` set to that tree's substrate -- ~5 min, says "already red then".

## TRAP — `physical_proton` is a MANIFEST KEY, not a `q0Anchor` token

`q0_anchor_manifest.json` groups stems under `physical_proton` / `ideal_muon`; the
witness field takes `proton` / `muon` / `ambiguous` / `independent` / `comparison`.
Five probes wrote the key name and were filed `Q0_ANCHOR_UNRECOGNISED` (= "nothing
checked", and blocking under `--strict`). Watch for duplicate `q0AnchorReason` keys
when adding a reason to a dict literal that already has one -- Python keeps the LAST.

## TRAP — four detector blind spots seen 2026-10-13 (none fixed; owner-gated)

- `mpf_import_time_dps_audit`: a probe that `exec()`s another probe's prelude inherits
  its `mp.dps = 25`; the AST pass cannot see it (deltalambda `rev_e_infinity_xbot_*`).
- `codata_truncation_audit`: a literal split across two ADJACENT string literals is
  read as its first piece only -> a full 70-digit pin reported "TRUNCATED"
  (`intra_ordering_value_fingerprint_audit.py:87`).
- `codata_corpus_literal_scan` counts the literal TEXT of an f-string inside `print()`
  as a CODE site (e.g. `"CODATA 1/a = 137.035999084"`); its own footer says it is
  "NOT a gate by default", yet the runner passes `--strict`.
- raw-float64 timing carve-out is a substring test on `dur`/`elapsed`: `wall_seconds`
  is read as payload. Rename at the producer to a declared key (`elapsed_seconds`);
  do NOT widen the mask (`qou-ywee`).

## TRAP — re-running in a thin container DOWNGRADES the environment stamp

The masked diff hides it (`environment` is ephemeral). This container had mpmath 1.3.0
and no clarabel; 9 re-run witnesses silently recorded the weaker env (4 of them also mpmath 1.4.1 -> 1.3.0). Before re-running
any producer: `pip install mpmath==1.4.1 clarabel==0.11.1` (match what the witness
records), then diff `environment` against `origin/main` for every touched witness. If a
witness itself records 1.3.0, re-run under 1.3.0: mpmath renders `str(mpf('inf'))` as
`+inf` in 1.3.0 and `inf` in 1.4.1, which churns unrelated fields.

## TRAP — `y_lambda_at` returns sympy `Float` on exact `Rational` input (bean `qou-g1gz`)
`wedderburn_jones_markov.y_lambda_at(4, Rational(3,2))[(2,1,1)]` is `Float` `0.0`:
`sympy.simplify(v) == 0` is **False** and `sympy.nsimplify(v) == 0` is **True**.
Re-measured 2026-11-21 on main `2ae54ab4010` (sympy installed fresh): same result.
A zero test on this producer's output therefore depends on which normalisation
you pick; it flipped a structural verdict twice in one session (2026-08-22).
Never `== 0` it bare: rationalise first or state a tolerance, and say which. While
the producer returns floats on exact input, no probe over `y_lambda` can claim an
exact identity, only agreement to the arithmetic used. The exact path (hook-content
formula is rational in q) is the producer owner's fix, not done here.
