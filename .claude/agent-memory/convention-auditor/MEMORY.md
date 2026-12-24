# convention-auditor — memory

Entry types: **STABLE** · **TRAP** · **BASELINE** (re-measure, never quote).
Seeded 2026-08-29 from `AGENTS.md`; confirm entries as you use them.

**The rule governing this whole file: cite the rule, re-measure the instance.**
Named instances in `AGENTS.md`'s convention section go stale between being
written and being read — four so far.

---

## STABLE — the rulings

- **R1 (2026-08-15).** Convention **D** (`z = q³/(q²+1)`) canonical;
  **C** (`z = √q/(q+1)`) excised. Largely a re-affirmation of 2026-08-09;
  R1's new work was the `qbeta-decay` channel registered `disputed`
  (PR #5111) and the registry's one `owner_decision_required`. It removes
  the *convention* question from `tools/pyhecke/gram.py::z` but **not** the
  Gram singularity under D — that is a numerical blocker, bean `qou-cds2`.
- **R2.** **Proton pin canonical** for all compute. The ideal CAL-2
  definition is untouched.
- **R3.** **`bring_color_weighted`** canonical as the p/n convention.
  Six live non-comparison files were still off-canon (bean `qou-cds4`).

At `q₀`: `z_C = 0.49932…`, `z_D = 0.61268…`. Same name, opposite values.

## STABLE — the detectors, and what each can and cannot see

| script | sees | blind to |
|---|---|---|
| `scripts/convention-c-producer-audit.py` | `.py` **shapes** — assignment targets and (since 2026-08-16) return forms | `.lean` entirely (four `rglob("*.py")` walks, no Lean path); sqrt-variable spellings |
| `scripts/convention-c-value-audit.py` | `.py` **values** — evaluates each binding at two sample points | nothing shape-based, but it is per-binding |
| `scripts/lean-markov-convention-audit.py` | `.lean` defs, C vs D, actionable vs deliberate | non-Lean |

**Quote `defs`, not total sites** for the Lean audit: a `q³/(q²+1)` inside a
proof *mentions* a convention; one inside a `def` body *defines* it.
Conflating them inflates the count several-fold (150 sites vs 14 defs).

## TRAP — a clean detector run is never an all-clear

The producer audit once reported **0 actionable** C producers. Real but
narrow: it keyed on *assignment targets*, so a C value **returned from a
function** was structurally invisible. Seven files returned
`1/(√q + 1/√q)`, which is `√q/(q+1) = z_C` exactly.

`docs/audits/2026-08-15-detector-blindness-taxonomy.md` catalogues **sixteen**
distinct detector-blind spellings — several found *by* detectors written to
catch the previous blind spot. Closing one shape does not close the class.

## TRAP — value-blindness hides BOTH buckets at once

The shape audit reports `computations/` at single digits actionable. Measured
by **value**, `computations/` holds **85** confirmed C bindings, of which
**21 are reported by the shape audit NOWHERE** — not actionable, not
deliberate, not at all. All 21 use the sqrt-variable spelling
(`1/(sq + 1/sq)` or `u/(u²+1)` with the variable equal to `√q`).

Confirmed from the other side: five such sites were registered in
`blocked_on_rederivation` and the shape audit's printed count did **not**
move, because it never counted them. So draining the shape audit to zero
would not end the excision. Bean `qou-t9r1`; the four sites that cannot be
migrated by substituting `z_D` at all are `qou-pmkh`.

## TRAP — the name, the docstring and the body can all three disagree

`qou-961o` (`ae8098c3`) made bare `markovZ` mean convention D uniformly. But
the rename left a case-only twin, and under it a worse defect:

`markovZc`'s docstring read *"z = 1 / (√q + 1/√q)"* — C, `0.4993203342` —
above a body computing `q³/(q²+1)`, D, `0.6126880371`. The **name** said C
(lowercase twin of `markovZC`, which really is C); the **docstring** said C;
only the **body** said D. A reader checking name against docstring gets
agreement and is still wrong by 0.113.

Fixed 2026-08-29 (#6015): renamed to bare `markovZ`, docstring corrected to
the body. `markovZC` now has no case twin.

**The generalisable rule: agreement between two labels is not evidence about
the third thing.** Only the body is evidence — the `Λ`/`Cl₂` failure below,
one level deeper, because here the prose agreed with the wrong name.

## TRAP — the C surface that GROWS is the `qou-cds1` arc; the drain is adjudication, not migration

Measured 2026-09-06 (`qou-htsi`): the value audit went 0 → 26 BLOCKING in a
week with no producer regressing. All 26 were sibling research probes — 14 the
convention-C `c_k` ladder investigated *in its own frame*, 12 two-arm C-vs-D
comparisons — and **0 of 26** was a live Markov-trace computation a `z_D`
substitution would validly migrate. Swapping `z` in any of them makes the probe
report a fact about a premise it no longer has. The honest drain is a ledger
entry each (`comparison` / `deliberate-c-frame`), never a rename (that is
AGENTS.md §1a audit-dodging) and never a z-swap. Expect the count to climb
again as `qou-cds1` lands; read each site, do not sweep.

**The `--propose-ledger` stubs cover under half.** 11 of 26 were not proposed,
for four reasons: the D arm is a *call* (`hs.z_markov`), the D arm is spelled
via a helper (`q**2/sym_int(2)`), the two arms are separate `def` scopes, or
there is no D arm because the file IS the C ladder. A drain that took only the
stubs would have stopped at 15 and read as finished. Compute the key yourself
with the audit's `_site_hash` (whitespace-normalised source line).

## TRAP — detector rows 37-38: a Lean FALSE positive, and two value-audit invisibles

- **Lean `RE_C_SQRTVAR` matched `coneRow5Numerator q / (q ^ 2 + 1) ^ 2`** —
  the applied argument `q` taken as the numerator, `^ 2` on the denominator
  ignored. A convention-D rational function reported as C-actionable. The
  mirror of every spelling row: shape-matching errs in *both* directions, and
  the false-positive direction costs an agent a "fix" of something right.
  Guarded (`_sqrtvar_hit`); selftest still finds the 18 recorded C sites.
- **`z_old = 1.0/(q0**0.5 + qi0**0.5)`** (`nucleon-lp-convention-probe.py:87`)
  is `z_C` exactly and the value audit lists it **nowhere** — `**0.5` is not the
  `sqrt` call its resolver keys on and `qi0` is an imported inverse. The shape
  audit sees it but files it "probes / exploratory" because it is named
  `z_old`. Neither detector describes a labelled 3-convention comparison.
- **`Q0`** was not in the value audit's `_Q_VARS`, so `1/(Q0 + 1/Q0)` (= `1/[2]_q`,
  NOT C) sat UNRESOLVED — the bucket invisible in both directions. Added; the
  principled fix (resolve every variable at its binding) is still not done.
- Diffing the shape audit's `--list` against the value audit's `--all` on one
  tree is the cheap way to find the next one: a site in exactly one of them is
  a blind spot in the other.

## STABLE — verdict survey method (2026-09-06)

A verdict-word grep of `docs/audits` + `.beans` returns 366 files ("closed"
matches "closed form"). Go **from the C surface outward** instead: for each
file with a confirmed C binding, find the docs/beans naming its stem, count
strong verdicts, check for C-scoping words — 43 strong pairs, read at the
citing line. Result: outside the `c_k` ladder arc the corpus's refutations bind
both conventions or rest on D; inside it they are C-conditional and the
individual docs do not say so (AGENTS.md's `c_k` banner and `qou-cds1` carry the
scoping). List and classes in
`docs/audits/2026-09-06-convention-c-excision-and-c-conditional-gates.md` §4.

## STABLE — the counter-move: test the ANSWER, not the source

When the result is exact and symbolic, the algebraic form of the result keys
on what it *is* rather than how it was written. The Markov peel's deuteron
denominator factors as `192·q²³·(q²+1)³` — one `(q²+1)` per peel, because
`z = q³/(q²+1)`. Convention C leaves half-integer powers and cannot produce
it. So *"`(q²+1)` divides the denominator"* is a complete convention test
needing no source, no `z` grep and no anchor
(`computations/markov/peel_anchor_identification_probe.py`, #5190).

A value cannot be stale, mislabelled, re-spelled, or inherited from a stale
record and still factor correctly. Reach for this first.

## TRAP — the `Λ` vs `Cl₂` naming guard is NOT clear, and is a different defect

`Λ(θ) = Cl₂(2θ)/2`. One regular ideal tetrahedron is `Cl₂(π/3) ≈ 1.01494`;
the figure-eight complement is `Vol(4₁) = 2·Cl₂(π/3) = 6Λ(π/3) ≈ 2.0299`.
`2Λ(π/3) ≈ 0.6766` and `3·Cl₂(π/3) ≈ 3.0448` are **both wrong** — each keeps
one function's coefficient with the other's name.

The 2026-08-10 drain swept `content/` only; re-measured 2026-08-15, **54 sites
across 35 files** remained (5 `content/`, 28 `computations/`, 21 `docs/`; 0 in
`.lean`/`.ts`). Bean `qou-zdz5`. Most survivors compute the RIGHT value under
the WRONG name — `VOL41 = 2*mp.clsin(2, mp.pi/3)` is 2.0299 ✓ annotated
`# Vol(4₁) = 2Λ(π/3)` ✗ — so **a grep for the bad name does not imply a bad
number**; check the arithmetic beside it before "fixing" a value. And do not
borrow this guard's "0 in `.lean`" as a convention-C all-clear: the two were
conflated once, by shape rather than subject.

## More sections, by title

Read one when its title matches what you are about to do.

- [STABLE — the two q₀ layers, and the straddle hazard](memory-stable.md#stable--the-two-q₀-layers-and-the-straddle-hazard)
- [TRAP — `y_lambda_at` is anchor-NEUTRAL; do not "fix" call sites](memory-traps.md#trap--y_lambda_at-is-anchor-neutral-do-not-fix-call-sites)
- [STABLE — the re-pin migration is authorised, with four bought constraints](memory-stable.md#stable--the-re-pin-migration-is-authorised-with-four-bought-constraints)
- [BASELINE — re-measure, do not quote](memory-stable.md#baseline--re-measure-do-not-quote)
- [Session log](session-log.md)
