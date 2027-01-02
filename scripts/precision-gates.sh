#!/usr/bin/env bash
# precision-gates.sh — run the whole NO-FLOAT64 gate family as ONE preflight.
#
# WHY THIS EXISTS
# ---------------
# Every gate below was already written, already strict, and already wired into
# `.github/workflows/witness-staleness.yml`. Three dirty witnesses still reached
# `origin/main` (bean qou-mnrd). The reason is not a missing gate — it is that
# the workflow carrying them is `workflow_dispatch:` only, per the owner's
# 2026-06-30 Actions-billing directive. Nothing runs them on a push, so nothing
# ran them at all.
#
# Turning the trigger back on is an owner decision about money, not an agent
# decision. What IS an agent decision is AGENTS.md §"QA is agent-owned; CI is a
# backup": run the checks that apply to your own change, by hand, before
# committing. This script is that preflight for the precision family, in the
# same idiom as scripts/check-sidecars.sh.
#
# USAGE
#   scripts/precision-gates.sh              # run every gate (~40s)
#   scripts/precision-gates.sh --changed    # no-op unless this change touches
#                                           # a witness or a computations/ script
#   scripts/precision-gates.sh --list       # print the gate list and exit
#
# EXIT CODE
#   0  every blocking gate green
#   1  at least one blocking gate red  (the run does NOT stop at the first
#      failure — a preflight that hides four reds behind one is worse than none)
#
# ADVISORY, NOT BLOCKING
#   `no_free_parameter_certificate.py` is red BY DESIGN on A_omega = 3 and is
#   declared fail-open in the workflow for a documented reason (an open research
#   question, qou-qnnq). It is run and reported here, and never gates.
#
# DO NOT MAKE A RED RUN GREEN BY WIDENING A BASELINE.
#   Each gate says so in its own output. Fix at the producer: carry the value as
#   mpmath.mpf from its source and serialize with _precision.fmt. Adding a file
#   to raw-float64-baseline.json or mpf-import-time-dps-baseline.json, or
#   --rebaseline'ing to go green, defeats the mechanism the gate exists to
#   provide. Baselines drain, never grow.
#
# A GATE OUTSIDE THIS ARRAY IS A GATE NOBODY RUNS. (2026-08-10, bean qou-j6gb)
#   `mpf_import_time_dps_audit.py` was written 2026-08-07, worked from the start,
#   and was in no array — not here, so nothing ran it. Its defect class then
#   landed five more times, each caught instead by a different gate reacting to a
#   downstream symptom. It was added here as a ratchet (baseline 91 files / 185
#   proven-lossy / 103 position-risky) rather than pass/fail, because a gate that
#   is red on arrival gets skipped, which is how a checker goes quiet. When you
#   write a detector, wiring it here is the half that makes it a gate.
set -uo pipefail

ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not a git repo"; exit 0; }
cd "$ROOT"

# Shared changed-file collection. ONE definition, so the fifth gate script
# cannot repeat the defect the first four shared (bean qou-pt9b).
. "$ROOT/scripts/lib/changed-files.sh"

# name|script|args|self-test?|blocking?
GATES=(
  "q0-anchor flip|computations/audits/q0_anchor_consistency_audit.py|--strict|no|yes"
  # The gate above fires on CONTRADICTIONS (Q0_FLIP) only — its --strict
  # ignores the 1678 witnesses carrying no q0Anchor at all, which its own
  # header calls "pre-backfill; not a failure". Correct for a contradiction
  # detector, but it left the INFLOW ungated: measured on witness files newly
  # added to main, ~50% arrive unstamped (60/101, 20/44, 16/31 over the last
  # 500/250/100 commits), so the population refills as fast as it drains.
  # This ratchet tolerates the backlog and blocks NEW arrivals. Blocking is
  # safe: it is green at its own baseline, so it can only ever fire on a new
  # regression. Bean qou-y98b.
  "q0-anchor refill ratchet|computations/audits/q0_anchor_ratchet.py|--strict|yes|yes"
  # The q0 DATAFLOW ratchet: a witness whose value was computed from a
  # muon-anchored input but carries no anchor stamp is invisible to the two
  # gates above. The detector shipped with --strict and a 12-entry baseline
  # (q0-dataflow-unstamped-baseline.json) and its bean called the class GATED,
  # but it was in no array, so nothing ran it (bean qou-zk51; the qou-j6gb
  # lesson again). Green at its baseline on main 84c93f9fc (2026-11-29).
  "q0 dataflow unstamped ratchet|computations/audits/muon_anchor_reader_invisible_staleness_audit.py|--strict|no|yes"
  "mpf(<float>) source|computations/mpf_float_source_audit.py|--strict|yes|yes"
  "import-time dps ratchet|computations/mpf_import_time_dps_audit.py|--strict|yes|yes"
  "never-raises-dps ratchet|computations/never_raises_dps_audit.py|--strict|yes|yes"
  "float64-padding ratchet|computations/witness_float64_padding_audit.py|--strict|yes|yes"
  "mp.dps no-op|computations/mpf_context_dps_audit.py|--strict|yes|yes"
  "module-const precision|computations/module_const_precision_audit.py|--strict|yes|yes"
  "raw-float64 ratchet|computations/witness_raw_float64_audit.py|--strict|yes|yes"
  # The value-CORRECTNESS gate, as opposed to the value-CARRIAGE gates above.
  # Every other member of this family asks how a number is carried and
  # serialized; none asks whether it was RIGHT WHEN TYPED. A hand-copied
  # CODATA or AME2020 constant that is a short prefix of -- or worse, quietly
  # disagrees with -- the registry it came from passes all of them, and
  # wrapping it in mpf() to clear the float64 gate preserves the error while
  # reading as a fix.
  #
  # It was written 2026-08-10 (PR #4960, bean qou-46ke), worked from the start,
  # and was in NO array -- not here, not in .github/ -- so nothing ran it for
  # three weeks. That is verbatim the qou-j6gb lesson recorded at the head of
  # this file, repeated on the very next gate: "a gate outside this array is a
  # gate nobody runs."
  #
  # Ratchet, not --strict: the backlog is 970 findings across ~500 files
  # (qou-psjm), so a blocking --strict would be red on arrival and get
  # skipped. --baseline blocks every NEW arrival. The baseline DRAINS.
  "reference-literal ratchet|computations/codata_truncation_audit.py|--baseline|yes|yes"
  # The sibling of the gate above, for values with no published registry to
  # check against. A producer computes a number into its witness; a second
  # script types that number in rather than reading it. The copy is short (it
  # loses digits) and, worse, it goes STALE the moment the producer is re-run
  # -- and nothing in the tree compares a source literal against a witness.
  #
  # Confirmed instance that motivated it: 8.481798 / 7.718043 / 28.295673 all
  # sit in the RETIRED _deprecated/ame-2020-binding-energies.witness.json,
  # the hand-maintained file codata_constants.py says "had drifted".
  #
  # Ratchet on the NARROW class only (a literal in <=3 witnesses is one
  # producer's output; one in dozens is a shared reference constant the gate
  # above owns). Blocks NEW copies; the 264 existing await a hand pass,
  # because some are deliberate freezes. Bean qou-psjm.
  "witness-value copy ratchet|computations/audits/witness_value_copy_audit.py|--baseline|yes|yes"
  # The Rust half of the two ratchets above (issue #11247). Every CODATA/AME
  # value a crate uses must come from qou-constants, generated from
  # library/codata-* and library/ame-2020; q0 must be solved, never typed. The
  # check keys a finding by (file, kind, literal), not by line, so moving a
  # line is not "new". Ratchet, not --strict: 45 findings (39 keys) sit in the
  # f64 hecke-engine bins and qou-gg-eval at arrival, so --strict would be red
  # on arrival. The baseline drains only; --write-baseline refuses to grow it.
  "rust constant provenance|scripts/rust-constant-provenance-check.py|--baseline|yes|yes"
  # The OTHER HALF of the ratchet above, split from it on 2026-08-24 (bean
  # qou-xt5l). The ratchet asks "did a value lose digits a double cannot
  # hold?"; an integral float answers no, because integers are exact in
  # binary64. It counted them anyway, and the cost was measured: re-running
  # eight producers flipped 82 fields int->float, the ratchet called all 82 a
  # REGRESSION, and every pair was VALUE UNCHANGED (80 equal, 0 changed).
  #
  # But `54.0` for a Specht dimension IS wrong -- a different wrongness, asked
  # here. Intent is DECLARED in computations/witness-integer-fields.json, never
  # inferred: 225,385 integral floats live in this corpus and 218,697 are
  # exactly 0.0, mostly matrix_im, where 0.0 is the CORRECT encoding. Inferring
  # from values would be wrong ~99% of the time, and wrong in both directions
  # (matrix_im is always-integral yet real; word_cd looks like a braid word yet
  # has 83 fractional entries).
  #
  # It lives in this family despite not being a precision gate because the two
  # are one split, and a gate wired nowhere is a gate nobody runs -- the exact
  # failure this script's own header was written about. BLOCKING because it is
  # green on arrival, which this file says is when that is safe.
  "integer-field typing|computations/witness_integer_field_audit.py|--strict|yes|yes"
  # Paired with the ratchet above and deliberately independent of it: the
  # ratchet counts raw floats, so a GUTTED witness scores zero and reads as a
  # perfect drain. This one asks the orthogonal question — did the witness lose
  # content? — by diffing shape against HEAD. Bean qou-h4xk; measured twice on
  # rho-k-co-casimir-extended, where a partial write showed 4 -> 0 raw floats
  # with durationMs 2,552,837 -> 519. Neither gate subsumes the other.
  "witness shape guard|computations/witness_shape_guard.py||yes|yes"
  "q0-value drift ratchet|computations/q0_value_drift_audit.py|--strict|no|yes"
  # BLOCKING and green on arrival (CODE sites 0, measured on main at
  # 74c00bb0). Guards the queue #5439 drained from 61 to 0: an executable
  # literal that is NEAR a NIST CODATA-2022 table value but not equal to it
  # -- the signature of a stale edition.
  #
  # This is the file's own "A GATE OUTSIDE THIS ARRAY IS A GATE NOBODY RUNS"
  # rule applied to a second detector. The scan was written 2026-08-19,
  # worked from the start, drained 61 sites, and was in no array -- so the
  # day after the drain, nothing stopped site 62 from landing.
  #
  # COST, MEASURED TWICE. It arrived as the slowest gate in the array (~86s
  # against ~40s for all the others combined) and was accepted rather than
  # trimmed, because the alternative on offer was leaving it unwired. It is
  # now ~19s (bean qou-d51g): the read+regex floor is 15.2s and the rest was
  # per-literal mpmath -- one mp.log10 each, then ~17 mpf subtractions
  # against every table row sharing the exponent. A digit-prefix prefilter
  # computed from the literal's characters drops both for everything that
  # cannot be near a table value; output is byte-identical over the corpus.
  #
  # Only CODE gates. Prose, adjudicated (`noqa: P31`) and record sites are
  # counted and reported but never fail the run -- see the scan's own
  # docstring for why prose RISING is the metric working correctly.
  "CODATA stale-edition|computations/codata_corpus_literal_scan.py|--strict --quiet --no-witness|yes|yes"
  # BLOCKING, and green on arrival because the 111-witness backlog is
  # baselined. The mirror of `witness_hollowness_audit` (which catches
  # `allPassed: true` with `assertions: []` — green with nothing behind it):
  # this catches a witness committed with its failure RECORDED INSIDE IT.
  #
  # A recorded-but-unread failure is strictly worse than no check, because the
  # check's existence is what stops anyone looking. Motivating case, bean
  # qou-4e5k: `tr-m-algebraic-q.witness.json` carried
  # `symbolic_delta_matches_li2q computed=1.338e-06 tol=1e-12 passed=false`
  # from 2026-08-09 — naming a real δ defect numerically — and was
  # rediscovered twelve days later by hand-measuring a deuteron trace.
  #
  # Baselined at 111 witnesses / 137 assertions rather than run red, because
  # this file's own comments (see the provenance entry below) record that a
  # gate red on arrival gets skipped, which is how a checker goes quiet.
  # Counts shrink, never grow. Drain triage is bean qou-ad4t; the category to
  # identify first is the probe that records an EXPECTED negative, since every
  # such witness teaches readers that red is normal.
  #
  # ADVISORY ON ARRIVAL, AND THIS IS THE FLIP-TO-BLOCKING NOTE.
  # ----------------------------------------------------------
  # FLIP TO BLOCKING WHEN THE NEW-OFFENDER COUNT REACHES 0 — i.e. when a plain
  # run reports no witness outside the baseline. Same terms as the
  # audits-tree entry above, and the same precedent this file set for its
  # red-on-arrival provenance gate.
  #
  # It was authored BLOCKING and green at 111. Between authoring and merge,
  # `main` gained a 112th (`computations/probes/qbeta-habiro-residual.witness.json`,
  # `Q_A_witness_matches_live_single_wrap computed=29.959 expected=0.0
  # tolerance=1.0`, landed by ae571e445d). Shipping it blocking would therefore
  # have made THIS SCRIPT exit 1 on `main` for every other agent — over a
  # witness that has nothing to do with the branch introducing the gate.
  #
  # That is the failure this gate exists to prevent, arriving one level up: a
  # preflight that is red for reasons you did not cause is a preflight you
  # learn to skip. Advisory keeps the signal and costs nobody a red run.
  #
  # The two shortcuts were BOTH refused, and neither should be taken later:
  #   * do NOT add the offender to the baseline — the ratchet drains and never
  #     grows (AGENTS.md), and a baseline that absorbs each new arrival is not
  #     a ratchet;
  #   * do NOT "fix" qbeta-habiro-residual to clear this — it is a 30x
  #     residual, not a tolerance nudge, and it belongs to the live qbeta
  #     proton re-pin arc (#5386). Editing it steps on a sibling mid-flight.
  # Drain owners: bean qou-6ort (the dps defect) and the qbeta re-pin arc.
  "witness failed-assertion ratchet|computations/witness_failed_assertion_audit.py|--strict|yes|no"
  # Tautological assertions: computed and expected are the same expression, so
  # the assertion passes by construction (bean qou-26f2). Drained to 0 on
  # 2026-08-30 with nothing gating it, and it grew back to 38 by 2026-12-14
  # (main bef0c2941d). BLOCKING as a draining ratchet at the count measured on
  # main, so it is green on arrival and a NEW one fails. Lower --max here in
  # the commit that drains one; it never rises.
  "tautological assertion ratchet|scripts/tautological-assertion-census.py|--max 1|yes|yes"
  # Vacuous-green witnesses: `allPassed: true` with no assertion at all (bean
  # qou-srvu). The audit and its baseline landed 2026-08-30 but were in no
  # array, so nothing ran them; on main bef0c2941d it reads 395 live, 65 NEW
  # against the 336-entry baseline, 6 drained. ADVISORY, not blocking: it is red
  # on arrival, and widening the baseline to make it green would need a reason
  # per file. Flip to blocking once the 65 are drained or dispositioned.
  "vacuous-green witness ratchet (advisory)|computations/audits/vacuous_green_witness_audit.py||yes|no"
  # Atom-length braid words with non-decreasing generators are the grouped
  # (pre-2026-09-05) ordering. The detector landed on main as fe830d7abe and
  # was in no array, so nothing ran it; the class drained 28 -> 3 by hand
  # (bean qou-36i2). Advisory: a probe may keep the historical word as a
  # control, so a hit is a candidate, not a verdict.
  "grouped braid-word ordering (advisory)|computations/audits/witness_braid_word_ordering_audit.py||yes|no"
  # ADVISORY, red on arrival at 20 — same terms as the entry above, and
  # deliberately NOT blocking here because the blocking enforcement is
  # diff-scoped in `.github/workflows/word-provenance-gate.yml`. This entry
  # exists to keep the backlog visible, not to stop a PR.
  #
  # It asks the question no other gate asks: is this hardcoded braid word what
  # the producer actually emits, or did someone read the producer's source?
  # Three instances in two days on bean `qou-hu1f`; the third was green in CI
  # for a day and is why the 5.045e-4 A=1 residual was mis-attributed to the
  # word ordering when it was ordering and electron nearly cancelling.
  #
  # The 20 are essentially all legitimate first-principles constructions
  # (`(s0 s1^-1)^3` and friends) needing a one-line `# word-literal-ok:`
  # annotation. They are NOT bulk-annotatable by a passing agent: writing
  # "trustworthy because ..." for a file you have not read is the same defect
  # the gate catches. Drain per file, by whoever owns it.
  "hardcoded braid word|scripts/word-provenance-gate.py|--strict|yes|no"
  # Blocking, and GREEN as of the commit that added it (0 candidates across
  # 273 numpy-importing files) — which is exactly when a gate is safe to make
  # blocking, because it can then only ever fire on a NEW regression.
  # Guards the mpmath/float64 boundary: an mpf reaching a numpy array demotes
  # it to dtype=object, silently leaving BLAS. Measured at ~4000x on
  # chi_numpy, invisible to compute_audit_scan, and misdiagnosed as slow
  # hardware for six hours. Bean qou-5qwb.
  "numpy/mpmath dtype leak|computations/numpy_mpmath_dtype_leak_audit.py||yes|yes"
  # Blocking, GREEN on arrival (0 calls). Every mirror_displacement_mev call must name
  # cell=: the default flipped from c = 1 to c = q0^2 (owner 2026-12-04) and four probes
  # kept dividing by their own c, so their committed witnesses were wrong by q0^2 (bean
  # qou-cdrf, PR 13991). Same shape as the other gates: green now, so it only fires on
  # a NEW regression.
  "mirror cell= explicit|scripts/mirror-cell-explicit-guard.py||yes|no"
  # BLOCKING as of 2026-12-02 (beans qou-d8gq -> qou-f64g).
  # Drained live actionable F64_ENGINE_ENTRY sites 10 -> 0 (0 propagating, 0
  # terminal), held LAUNDERED at 0, drained pure-mpmath/sympy F64_CAST modules
  # onto Q_MP / Q_50_DIGIT_STR / HA_MP / MPFR, and established the draining
  # ratchet computations/f64-cast-baseline.json for the remaining legitimate
  # numpy/Clarabel/SDP float64-engine modules (supporting inline
  # `# float64-ok: <reason>` with mandatory reason).
  "f64-into-mpmath|computations/f64_into_mpmath_audit.py|--strict|yes|yes"
  # BLOCKING as of 2026-12-02 (bean qou-lz8f).
  # Catches producers that hold mpmath.mpf values while calling bare
  # `json.dump` / `json.dumps` without `default=` / `cls=` / `_ser` — which
  # raises TypeError AFTER `open(out_path, "w")` has already truncated the
  # witness on disk (measured on binding_ladder_catalog.py: 7352 -> 491 bytes).
  # Hard-blocks PROVEN_RAW_MPF_DUMP at 0 and ratchets static candidates against
  # computations/audits/mpf-json-encoder-baseline.json. Canonical safe writer:
  # `qou_substrate.witness.atomic_write_json` / `WitnessBuilder.save()`.
  "mpf json encoder ratchet|computations/audits/mpf_json_encoder_audit.py|--strict|yes|yes"
  # BLOCKING as of 2026-12-07 (bean qou-oyde). The sibling class of the gate
  # above: an import inside a truncating `with open(path, "w")` destroys the
  # witness when the import raises, because open(..., "w") truncates before the
  # body runs. Fired on main once (qbeta-chain-closed-form 6018 -> 0 bytes,
  # 36501d7b01). 257 producers carried the provenance-stamp template; 256 were
  # moved to atomic_write_json, and the one left (in an open PR) is baselined.
  # Green at its baseline, so it can only fire on a new case.
  "truncating-open import ratchet|computations/audits/truncating_open_import_audit.py|--strict|yes|yes"
  # Re-derived c_3 witnesses (CODATA 2022) may not carry superseded 2018/AME-2020 era
  # figures in their prose. Scope is the four witnesses it names, never dated audit docs.
  "c_3 superseded-literal guard|computations/audits/c3_superseded_literal_audit.py||yes|yes"
  # No-growth ratchet on short decimals published at 60-70 dps (owner card
  # 2026-12-15, "Fix at the record, plus a ratchet", bean qou-rj7d). A field
  # that records an input constant is written with fmt_datum(value, digits);
  # the baseline (729 fields / 116 witnesses) only drains.
  "short-decimal padding ratchet|computations/audits/short_decimal_padding_audit.py|--strict|yes|yes"
  # ADVISORY, red on arrival, and never wired in at all until now.
  #
  # Catches a dependency renaming or removing a module-level name while the
  # consumer's import is never updated. The consumer's OWN file hash does not
  # change, so every scriptHash-keyed staleness path reports it healthy while
  # the script cannot be imported. Worked case: snappy_cusp_seeding.py sat
  # scriptHash-IN-SYNC with its witness for three weeks while un-importable,
  # because q_pochhammer_seed.IM_PERTURBATION had become IM_PERTURBATION_STR
  # in the NO-FLOAT64 migration. Bean qou-2cz1.
  #
  # This is AGENTS.md's import-cone drift class one step worse: there, a
  # byte-stable producer's NUMBER moves because a numeric module in its cone
  # changed; here the cone change stops the producer running at all, which no
  # staleness metric can express. witness_import_cone_staleness_audit.py ranks
  # by "a cone module changed more recently than the witness" -- a recency
  # heuristic -- and never asks whether the import resolves.
  #
  # FLIP TO BLOCKING WHEN THE UNRESOLVED COUNT REACHES 0. It is pure AST, so
  # nothing is imported or executed and no producer writes a sibling witness
  # while it runs; --selftest is calibrated on a synthetic fixture rather than
  # on a live defect, and mutation-tested four ways. Advisory only because a
  # gate that is red on arrival gets muted rather than fixed, which is the
  # failure this script's own header is about.
  #
  # Count as measured on main 2ab87236c9: 3. A sibling branch (qou-2cz1) has
  # since dispositioned all three -- one was corpus-decided and is fixed (the
  # absent hook_length_dim_lambda is specht_dim), and the other two are a
  # SUPERSEDED ALGORITHM rather than missing names, so there is no candidate of
  # any name to import. Re-measure before quoting either number; do not read
  # "2 remain" as "2 renames pending".
  #
  # 🛑 AND THAT IS A STATEMENT ABOUT A BRANCH, NOT ABOUT THE TREE YOU ARE ON.
  # Measured 2026-10-10 at the same hour, same audit, varying only the checkout:
  #
  #     claude/qou2cz1-unresolved-imports-2026-10-10  ->  UNRESOLVED 0
  #     claude/qou3kni-docstrings-and-import-gate-...  ->  UNRESOLVED 3
  #     origin/main                                    ->  UNRESOLVED 3
  #
  # `ac520bba3b` ("UNRESOLVED 2 -> 0") is NOT an ancestor of origin/main, so
  # the drain exists only on the branch that did it. This entry was one edit
  # away from being flipped to blocking on the strength of the 0 -- which would
  # have shipped a gate RED ON ARRIVAL at 3 on main, the exact failure this
  # file's header says gets a gate muted rather than fixed.
  #
  # FLIP TO BLOCKING ONLY FROM A TREE WHERE IT MEASURES 0, i.e. after the
  # qou-2cz1 fixes land on main -- and re-measure there, because a count read
  # on a feature branch is a property of that branch.
  "local import resolution (advisory)|computations/audits/local_import_resolution_audit.py||yes|no"
  # BLOCKING as a DRAINING RATCHET (--max 26), not at zero. The surface was
  # UNMEASURED until now (bean qou-3kni item 3: "the population is unmeasured").
  #
  # A corpus label cited in a producer DOCSTRING that resolves to no block.
  # `uses-resolve` reads MANIFEST uses[], so a label in a docstring is not a
  # manifest edge and no existing gate sees it: a reader following one lands on
  # nothing. Measured on main: 487 distinct labels across 860 files, 25 dead,
  # 57 citations pointing at nothing. The bean's sample was "three dead labels
  # in two files"; the worst single label is cited by NINE files, among them
  # the load-bearing computations/_li_2_q_util.py.
  #
  # 🛑 ZERO IS THE WRONG TRIGGER, and this entry said otherwise until
  # 2026-10-10 ("FLIP TO BLOCKING WHEN THE DEAD COUNT REACHES 0"). The audit
  # cannot distinguish CITING a dead label from DOCUMENTING that one is dead,
  # so a producer that explains a retired label in prose RAISES the count:
  # redirecting prop:per-partition-k-lambda-rule's two citations to the audit
  # doc holding its record moved the count 25 -> 26, because the explanatory
  # note has to name the label in order to say it is gone. A zero-threshold
  # gate punishes exactly the fix it is meant to reward.
  #
  # So the bound is a ratchet: 26 today, and it may only fall. A new dead
  # citation fails the gate; draining one lowers --max HERE, in the same
  # commit that drains it, where a reviewer sees the number next to the gate.
  # Same discipline as raw-float64-baseline.json -- baselines drain, never
  # grow. Owner ruling "c1", relayed 2026-10-10: the gate "blocks only when
  # the count INCREASES, not at 0".
  #
  # The count is also PINNED TO THE REPO ROOT as of the same ruling: git
  # ls-files and git grep resolve pathspecs relative to the cwd, so the same
  # tree at the same commit read 26 from the root and 400 from computations/.
  # The gate harness happens to run from the root, so the gate read the right
  # number while a human running it beside the files it scans read the wrong
  # one. A gate whose count depends on its cwd has no threshold at all.
  #
  # BOUND 26 -> 10 -> 0 on 2026-10-11. THE SURFACE IS DRAINED: all 26 labels and
  # all 58 citations are gone, so the gate now blocks any NEW dead citation from
  # zero.
  #
  # 🛑 AND THE THRESHOLD WAS NEVER THE THING TO CHANGE -- the CONVENTION was.
  # The comment block above argued that 0 is unreachable "while any producer
  # explains a retired label in prose". That followed only because the
  # explanations were written in LABEL SYNTAX. Drop the `prop:`/`conj:` prefix --
  # say "the retired `constit-factor-tau-M-proton-identity` proposition" and
  # point at docs/audits/2026-10-11-retired-label-records.md, which carries the
  # label, the retiring commit and the recovery command -- and the prose keeps
  # every pointer a reader needs while this detector stops counting it. The
  # record doc is in docs/, which the audit does not scan.
  #
  # Drained in three groups, read PER LABEL and not per group: C (never existed,
  # 7), B (deleted outright, 9), A (demoted to _deprecated/, 10, 40 citations).
  # Every one of the 39 group-A files is byte-identical in CODE -- verified by
  # comparing each AST with docstrings stripped -- because two of the 58 sites
  # were code, not docstrings, and one of those writes a committed witness.
  # --selftest asserts no
  # truncation plus two known-live and two known-dead labels; mutation-tested
  # four ways. The truncation assertion is not decoration: the first version
  # used [a-z0-9-] for the stem and silently clipped
  # prop:constit-factor-tau-M-proton-identity at the uppercase M, then reported
  # the fragment as dead -- the label's own character class was the blind spot.
  "docstring label carriers|computations/audits/docstring_label_carrier_audit.py|--max 0|yes|yes"
  # BLOCKING as of 2026-08-19, and green on arrival. Bean qou-irzg.
  #
  # It ran ADVISORY because the ratchet had no MEMORY for this tree, not
  # because the tree was dirty: the baseline's 1572 entries are all
  # computations/ paths, so every witness under docs/audits/scripts/ was
  # reported NEW on every run, forever. A ratchet with no memory is red on
  # arrival, and a gate that is red on arrival gets skipped — the rule this
  # file states at the top.
  #
  # That is the `_output_name` defect (qou-pgdw) one step removed. The OUTPUT
  # name was scoped to the scan root when that was fixed; the BASELINE was left
  # global. `_baseline_path` now derives it the same way, so this tree has its
  # own drains-only baseline and the corpus one is untouched — establishing
  # coverage where there was none, which is a different act from silencing a
  # regression in a tree that already has it.
  #
  # Why it was worth flipping rather than waiting for the drain: the count grew
  # 5 -> 6 while it was advisory (wlambda_normalisation_census). Advisory
  # REPORTS a gap; it does not HOLD one. Verified before flipping — green at
  # exit 0, exit 1 naming a planted dirty witness, green again once removed.
  #
  # WIDENED to all of docs/audits on 2026-08-21, superseding the
  # docs/audits/scripts root. The scripts subtree was the smaller half by an
  # order of magnitude: 6 files / 26 fields against 32 files / 1,275 fields for
  # the tree containing it. Gating the subtree alone left the bulk of the
  # audits tree in the same ungated state the flip was meant to end.
  #
  # The 26 fields the old baseline tolerated are now 0 — all six producers were
  # fixed at source (max_loss_digits, c_ratios, Z_at_q0, sum_classical), so the
  # wider baseline records those files at nothing and the subtree's floor is
  # preserved exactly: new dirt there is still NEW, still blocking. The
  # subtree baseline is deleted rather than kept beside this one, because two
  # baselines over nested roots is two things to keep true.
  #
  # The 32 files / 1,275 fields now recorded are a TOLERATED backlog belonging
  # to the arcs that own those probes, not to this one. The ratchet holds the
  # line; it does not drain it. 32 of those fields are LP-dual carve-outs in a
  # single witness and are excused by name, not by baseline.
  # ADVISORY, baseline 28 — the leak BETWEEN the two layers above. The
  # padding ratchet works on values and is blind once a float64 is multiplied
  # by anything exact (measured: fmt(mpf(f64)) caught, fmt(exact*mpf(f64)) not);
  # the mpf(<float>) gate works on construction sites and is blind because this
  # defect involves no mpf() call at all. Motivating case: pre-fix
  # h6_deuteron_free_word_chi_lambda_probe.py published a 50-digit q0 beside a
  # payload good to ~1e-15, with both gates green throughout. Advisory rather
  # than blocking because the inference is high-recall (a stale `-> float`
  # annotation already produced one measured false positive, since fixed);
  # flip to blocking once the 28 rows carry agent verdicts. Bean qou-gqt5.
  "mixed mpf/f64 -> serializer|computations/mpf_mixed_arithmetic_audit.py|--strict|yes|yes"
  "audits-tree raw-float64|computations/witness_raw_float64_audit.py|--scan-root docs/audits --strict|no|yes"
  # BLOCKING, green on arrival. Bean qou-ishr.
  #
  # THIS IS COVERAGE, NOT LAUNDERING — read before objecting to the number.
  # The baseline is 129 files / 44,937 fields, which is large, and this file's
  # own rule is "never make a red run green by widening a baseline". That rule
  # is about SILENCING AN EXISTING GATE. There was no gate here: the ratchet's
  # default root is computations/, so qou-mass/src had never been scanned by
  # anything, and 44,937 float64 fields shipped unobserved. Establishing a
  # ratchet where none existed is the opposite act — from here the count can
  # only shrink, and any new float64 entering the package is NEW and blocking.
  #
  # It is not a 45k-field sweep. Measured by producer:
  #     43,901  canonical_isotope_witness.py   <- 97.7%
  #        277  adjacent_vs_full_probe.py
  #        273  canonical_tower.py
  #        208  mass_tower_operator_valued.py
  #        ...  long tail
  # One producer is 97.7% of it, and the SAME 43,901 fields sit in the 119
  # computations/canonical-isotope-witness-Z*.json it also writes. So the drain
  # is one producer fixed at source (carry mpmath.mpf, serialize with
  # _precision.fmt), which drains BOTH trees: computations/ directly, and this
  # package automatically on the next `sync-qou-mass-vendor.py --apply`, now
  # that the sync covers the package data (PR #5431). Before that PR a corpus
  # drain would have left the package stale.
  #
  # Why the count is large in the first place: #5431 re-synced 122 witnesses
  # that had been frozen since 2026-05-19, and the current sources are BIGGER
  # than the three-month-old copies were, so syncing to truth took the field
  # count 32,883 -> 44,937. The copies were smaller only because they were
  # stale, and were also missing the q0 anchor (8 -> 128 of 140 recorded).
  "qou-mass raw-float64|computations/witness_raw_float64_audit.py|--scan-root qou-mass/src --strict|no|yes"
  # BLOCKING, green on arrival (0 defects across 128 .py files in tools/ + qou-mass/).
  # Closes bean qou-4w77 without dirtying contended computations/ audit witnesses.
  "tools/qou-mass precision|computations/audits/tools_qou_mass_precision_audit.py|--strict --no-witness|yes|yes"
  # ADVISORY, and it starts red on purpose — same terms as the audits-tree
  # entry above. `witness_provenance_audit.py` was written, works (27/27
  # self-test), ships --strict/--list, and was in NO array, so nothing ran it.
  # That is the second instance of the qou-j6gb pattern this file already
  # warns about at the top; wiring it here is the half that makes it a gate.
  #
  # It asks the question no other gate asks: does a witness's `scriptFile`
  # actually WRITE that witness? `scriptFile` is treated everywhere as "the
  # producer" — run_pipeline regenerates through it — and nothing checked it.
  # Confirms the class by finding the bug #5170 fixed BY HAND: a producer
  # whose output path had drifted from the witness naming it.
  #
  # Red on arrival at 7: 2 NOT_A_PRODUCER (psl27-irrep-verification,
  # sigma-all-evaluator — both named scripts contain "witness" zero times, so
  # they provably cannot write them) and 5 SCRIPT_MISSING, of which at least 2
  # are false positives naming legitimate non-Python producers (a .lean and
  # joint_tower_sdp.rs). It ran advisory rather than blocking because a gate
  # that is red on arrival gets skipped, which is how a checker goes quiet.
  #
  # BLOCKING as of 2026-08-16 — the stated flip condition is met, all seven
  # drained (bean qou-w9s3, then qou-zdz5):
  #   - .lean/.rs false-positive class handled: a non-Python producer found in
  #     the tree now scores UNCONFIRMED, not SCRIPT_MISSING. 5 -> 3.
  #   - the 3 real SCRIPT_MISSING reconstructed. Two producers existed on
  #     branches that never merged (one an exact scriptHash match); the third
  #     was never committed at all and rebuilt from its recorded values, which
  #     it reproduces to every digit. 3 -> 0.
  #   - both NOT_A_PRODUCER wired to emit the witness naming them
  #     (psl27 in #5179, sigma-all here). 2 -> 0.
  # --strict exits 0 and the self-test is 27/27. UNCONFIRMED (31) is not a
  # failure class: it means the audit cannot statically prove the write, which
  # is the honest verdict for a non-Python producer or a dynamic output path.
  "witness scriptFile provenance|computations/witness_provenance_audit.py|--strict|yes|yes"
  "no-free-parameter cert|computations/no_free_parameter_certificate.py|--strict|yes|no"
  # ADVISORY, and RED ON ARRIVAL — same terms as the `audits-tree
  # raw-float64` entry above, and NOT blocking, because this file's own header
  # says a gate that is red on arrival gets skipped, which is how a checker goes
  # quiet. Flip to blocking when PROV_MISSING reaches 0.
  #
  # THIRD instance of the qou-j6gb pattern this file warns about at the top.
  # `computations/audits/witness_provenance_audit.py` was written, works, ships
  # --strict, and was in NO array — so nothing ran it. The cost is measured: its
  # committed witness dated 2026-08-01 at `total_scanned 2296 / prov_missing 10`;
  # a fresh run reads 2717 / 63. The class grew 10 -> 63, and 421 new witnesses
  # landed, with nothing observing either.
  #
  # DO NOT QUOTE AN ABSOLUTE COUNT HERE. Re-measured three times during one
  # rebase, PROV_MISSING read 63, then 74, then 77 as main landed witnesses --
  # any number written into this comment is stale within the hour. PR #5373
  # was authored against a base 1206 commits behind and recorded 2682 / 55
  # draining to 52; shipping that would have put a two-day-old figure into a
  # live gate comment.
  #
  # The DURABLE claim is the delta: this drain removes exactly 3 (the three
  # probes/ producers it routes through WitnessBuilder), measured main 77 ->
  # branch 74 at rebase time. The gate reads the live count itself; it does not
  # depend on the number in this comment.
  #
  # 🛑 NOT the same audit as `computations/witness_provenance_audit.py` five
  # lines above, which shares its FILENAME and is wired blocking. They are not
  # forks (292 vs 529 lines) and they ask different questions:
  #   audits/ (this one) — does a witness DECLARE engine/scriptFile/commitSha?
  #   top-level          — does a witness's scriptFile actually WRITE it?
  # Be certain which one you are editing.
  #
  # Triage (PR #5373, re-measured) — a count is not a work plan:
  #   9  near-miss: 2 of the 3 fields present. Six are the heavily-read chi-*
  #      caches (13-46 py mentions each), missing only `scriptFile`.
  #   18 alternate convention: carry `producer` + `scriptHash`/`scriptCommitSha`
  #      instead of the required triple. Provenance exists under other keys.
  #   11 declare `audit_only`/`auditOnly` as a FIELD, which the filename-glob
  #      exemption (`*-audit`/`*-scan`/`*-compliance`) cannot see. NOT exempted
  #      here: qou-w9s3 faced this exact question on the sibling audit and
  #      recorded "I did NOT make the audit skip auditOnly witnesses — that
  #      would suppress a true finding by widening the checker". Same call.
  #   17 genuinely bare. Three of these were drained in #5373 (55 -> 52) by
  #      wiring their producers through WitnessBuilder.wrap_legacy.
  #
  # No --self-test (like q0-anchor flip, q0-value drift, audits-tree
  # raw-float64 and the no-free-parameter cert). Verified by hand instead:
  # --strict exits 1 at 52 from repo root, and 0 is reachable — the count moved
  # 55 -> 52 under the drain, so the detector demonstrably tracks the tree.
  "witness provenance completeness (advisory)|computations/audits/witness_provenance_audit.py|--strict|no|no"
  # The BLOCKING half of the line above (bean qou-7aum, 2026-12-19). --strict
  # stays advisory because it is red while any backlog exists; --ratchet
  # tolerates computations/audits/provenance-missing-baseline.json and fails
  # only on a PROV_MISSING witness NOT in it, so it is green at its own
  # baseline and can only fire on a new gap. The baseline drains, never grows
  # (--rebaseline refuses an addition). It writes no witness. To clear a red:
  # route the named producer through WitnessBuilder and re-run it; do NOT add
  # the witness to the baseline.
  "witness provenance completeness ratchet|computations/audits/witness_provenance_audit.py|--ratchet|yes|yes"

  # NOT a precision gate — a SEMANTICS one, in the same idiom as "hardcoded
  # braid word" and "witness shape guard" above. AGENTS.md forbids conflating
  # the three partition-weight families y_λ / w_λ / w̃_λ, which are distinct at
  # q ≠ 1, and until 2026-09-13 that rule lived only in prose. It was broken in
  # four probes at once: the Magnus Ω₂ sign probes aggregated with the quantum
  # Plancherel measure d_q(λ)²/[n]_q! while calling it y_λ in every docstring,
  # every witness `pairing` field, and every `per_partition[].y_lambda` column.
  #
  # NOT COSMETIC, which is why it blocks. Re-weighting those probes' own
  # committed traces with the real Wenzl bridge FLIPS the sign of P_total at
  # A=3 and A=4 (Plancherel −,+,+ over A=2,3,4; Wenzl −,−,−), so the
  # programme's target A-dependent sign change is present under one name and
  # absent under the other. A mislabelled weight was a mislabelled result.
  #
  # Checks A/B/C block and stand at ZERO after the qou-za3q / qou-q2q7 fixes,
  # so they can only fire on a regression. Check D (a witness y_lambda column
  # with no `weight_family` beside it) is a RATCHET against
  # computations/audits/y-lambda-undeclared-column-baseline.json, because 55
  # such columns already exist and this file's own header says a gate that is
  # red on arrival gets skipped. THE BASELINE DRAINS, NEVER GROWS.
  "y_lambda conflation|computations/audits/y_lambda_conflation_audit.py||yes|yes"

  # ALSO A SEMANTICS GATE, and the structural counterpart to the value
  # fingerprint above. `_PROTON_G0`/`_PROTON_G1` are the canonical letters
  # bucketed by generator and "cannot express the interleaving"
  # (mass_at_3A_proper, where it imports them), so a caller that writes all of
  # g0 then all of g1 has transcribed `nucleon_word_letters`'
  # `intra_order="grouped"` branch — a defect in the SHAPE of the code that no
  # value check can reach. The fingerprint gate matches committed numbers and
  # is therefore blind to symbolic producers, ones too slow to re-run, and
  # witnesses recording a ratio rather than a trace; this one reads the AST.
  # It found 18 sites in 18 files, three of them qbeta probes previously
  # mis-triaged (by me, under qou-4383) as hardcoded grouped VALUES.
  #
  # A/B are RATCHETS against
  # computations/audits/intra-ordering-structural-assembly-baseline.json — 18
  # on arrival, and this file's header says a gate that is red on arrival gets
  # skipped. C and D block at zero: C is a file that stamps
  # `intra_ordering_frame` while hand-building the grouped word, which defeats
  # `canonical_trm_reference`'s ordering guard with a correct-LOOKING field; D
  # requires the matcher to still fire on atom.py's own grouped branch, so a
  # rewrite there cannot retire this gate silently. THE BASELINE DRAINS, NEVER
  # GROWS: fix by calling `nucleon_word_letters`, or ask for the legacy word by
  # name (`intra_order="grouped"` is deliberately not flagged).
  "intra-order assembly|computations/audits/intra_ordering_structural_assembly_audit.py||yes|yes"

  # CODATA-2022 m_e = 0.51099895069(16) MeV carries 11 significant digits
  # (~9.50 effective decimal digits; PlancherelNormalisationAndScaleBounds),
  # capping every m_e-calibrated dimensional eV/keV/MeV/GeV claim at <= 11
  # significant digits. Green on arrival after fixing 10 12-digit cells in
  # ACCURACY.md Table 3.1a (bean qou-zufe).
  "m_e 11-digit MeV ceiling|scripts/me-mev-precision-ceiling-audit.py|--check|yes|yes"

  # Keeps ACCURACY.md, folio/meqou-foundations/introduction/accuracy-dashboard.*,
  # and computations/accuracy/accuracy-headlines.witness.json byte-identical to
  # upstream witnesses and templates, with zero hygiene leaks.
  "accuracy scorecard sync|scripts/generate-accuracy-scorecard.py|--check|yes|yes"

  # Blocks QA sidecar verdicts grounded on reviewer-environment toolchain
  # errors (foreign checkout paths, missing .oleans, statement-extractor parse
  # errors) rather than repository facts. Green on arrival (0 live across 3,900+
  # folio/**/*.qa.json sidecars; bean qou-zkia).
  "QA evidence provenance|scripts/qa-evidence-provenance-gate.py|--strict|yes|yes"

  # ADVISORY. Provenance DELETION by a producer re-run: a changed witness that
  # lost scriptFile / commitSha / engine / auditOnly present at HEAD or at the
  # merge-base. The provenance audits above count over witnesses that HAVE the
  # fields, so a deletion shrinks their denominator instead of failing; the
  # in-writer guard is bypassed by producers that json.dump directly. Keys on
  # the file, so it is free when no witness changed. Bean qou-4un2. Advisory
  # under the 2026-11-27 no-red-gates ruling.
  "witness provenance drop|scripts/witness-provenance-drop-check.py||yes|no"
)

if [ "${1:-}" = "--list" ]; then
  printf '%-26s %-52s %s\n' "GATE" "SCRIPT" "BLOCKING"
  for g in "${GATES[@]}"; do
    IFS='|' read -r name script _args _st blocking <<<"$g"
    printf '%-26s %-52s %s\n' "$name" "$script" "$blocking"
  done
  exit 0
fi

if [ "${1:-}" = "--changed" ]; then
  # Cheap short-circuit. The ratchets are corpus-wide, not per-file, so there is
  # nothing to scope down — but if this change cannot have moved any of them,
  # skip the run entirely.
  #
  # 🛑 THAT PATTERN WAS `content/` AND WENT DEAD ON THE TREE RENAME (2026-10-10).
  # The paper tree moved `content/` -> `folio/` (#7485) and `content/` does not
  # exist on main at all, so the third alternative matched NOTHING: a Lean-only
  # or .ts-only commit skipped this entire suite and printed
  # "0 relevant of N changed file(s) — skipped". The "A SKIP IS NOT A PASS"
  # note below is what makes that legible rather than silent — it was doing its
  # job, and the fact it reported was wrong.
  #
  # MEASURED, same six-file sample through the old and new predicate:
  #   old (^content/): 2 relevant   — the two computations/ files only
  #   new (^folio/):   5 relevant   — plus the paper .lean, the block .ts, and
  #                                   folio/values/registry.ts
  # That last one is cited BY NAME in codata_corpus_literal_scan.py's own
  # docstring as a CODATA value site (`folio/values/registry.ts:647`), so the
  # predicate was skipping a file the gate it was widened for documents.
  #
  # The gate itself was never stale: codata_corpus_literal_scan.py walks
  # `REPO.rglob("*")`, and a live run reports 63 `folio/` hits against 315
  # `computations/` and 139 `docs/`. Only the short-circuit was wrong, which is
  # the worse place for it to be — a blind gate still runs and still reports.
  #
  # `content/**/*.{lean,ts}` was ADDED to this predicate on 2026-08-22, with
  # the CODATA stale-edition gate. Every other gate here examines witnesses
  # and `computations/` Python, so the old two-pattern predicate was exactly
  # right for them. The CODATA gate is the first with a wider domain: of the
  # 30 executable sites remaining when #5439 reached its last tranche, TWENTY
  # were `.lean`. Leaving the predicate alone would have shipped a gate that
  # short-circuits precisely on the file type carrying two thirds of its
  # defect class -- wired, and still never run.
  #
  # The cost was real and fell on other agents: a Lean-only commit ran the
  # full preflight where it previously ran nothing. PAID DOWN rather than
  # narrowed -- the CODATA scan itself went 86s -> 19s (digit-prefix
  # prefilter + lazy span computation, byte-identical output, bean qou-d51g),
  # so the predicate stays wide and the hole stays closed.
  #
  # THE MERGE-BASE DIFF IS NOT OPTIONAL (bean qou-s2gm, defect 1). The three
  # working-tree sources below see only UNCOMMITTED work, so once a change is
  # committed the set goes empty and this prints "nothing touched -- skipped"
  # and exits 0: a false all-clear, indistinguishable from a real pass. That
  # matters because AGENTS.md tells every agent to commit early and commit
  # often, so verifying AFTER committing is the natural order and the one the
  # microcommit rule encourages. Measured on PR #5241: an edit to
  # computations/wedderburn_jones_markov.py had just been committed and
  # --changed reported nothing relevant. Diffing the merge-base makes the
  # answer independent of whether the agent has committed yet.
  #
  # On `main` the merge-base IS HEAD, so this contributes nothing there and
  # cannot make a clean checkout run the suite for no reason.
  considered=$(changed_files)
  relevant=$(printf '%s\n' "$considered" \
             | grep -E '(\.witness\.json$|^computations/.*\.py$|^folio/.*\.(lean|ts|md|qa\.json)$|^ACCURACY\.md$|^scripts/generate-accuracy-scorecard\.py$|^scripts/templates/accuracy-)' || true)
  # A SKIP IS NOT A PASS (#5495, requested by the sibling on #5453). "0 files
  # considered" and "N considered, none relevant" were the same sentence, and
  # they are not the same fact: the first means this gate examined NOTHING.
  # The scope line says what was compared, so a caller can tell a genuine skip
  # from the merge-base half having been dropped.
  if [ -z "$relevant" ]; then
    echo "precision-gates: 0 relevant of $(printf '%s\n' "$considered" | grep -c .) changed file(s) — skipped."
    echo "  scope: $(changed_files_scope)"
    exit 0
  fi
  echo "precision-gates: $(printf '%s\n' "$relevant" | wc -l) relevant file(s) changed — running."
  echo
fi

# ---------------------------------------------------------------------------
# Preflight: an unimportable dependency is NOT a red gate.
#
# Every gate runs `python3 <script>`, and a missing module makes that exit
# non-zero. The loop below cannot tell that apart from a detector that genuinely
# fired, so it lands in the same RED list.
#
# Measured, 2026-08-09, on a tree with `mpmath` absent:
#
#   RED: q0-anchor flip  mpf(<float>) source (self-test)
#        float64-padding ratchet (self-test)  raw-float64 ratchet
#        q0-value drift ratchet
#
# Five blocking failures. Four of them vanished the moment `mpmath` was
# installed — q0-anchor flip went green with 573 Q0_OK — and only raw-float64
# was real (and inherited from main). An agent following prepare-merge §4b would
# have treated four phantoms as merge blockers, or "fixed" them at a producer
# that was never wrong.
#
# The self-test mechanism exists on exactly this principle: "a detector that
# cannot be shown to fire is a no-op." The same applies in the other direction —
# a gate that reports failure without examining anything is not a gate either.
# So: check the imports up front, and exit 2 with a different message, so
# "cannot evaluate" can never be read as "found a defect".
#
# MEASURED AGAIN 2026-08-30, and the list above was INCOMPLETE — which cost
# exactly what this block exists to prevent. On a container with `mpmath`
# present but `qou_substrate` absent, the preflight passed and the run reported
#
#   RED: q0-anchor flip  q0-anchor refill ratchet  mpf(<float>) source
#        float64-padding ratchet  raw-float64 ratchet  q0-value drift ratchet
#        mixed mpf/f64 -> serializer  witness scriptFile provenance
#
# Eight blocking failures. Installing `qou_substrate` alone took it to SIX:
# `mpf(<float>) source` and `mixed mpf/f64 -> serializer` were phantoms, dying
# on `ModuleNotFoundError: No module named 'qou_substrate'` before examining
# anything. The remaining six are real and each names a specific witness
# (diagnosed in bean qou-hah0).
#
# The second half of the trap: `qou_substrate` is NOT on PyPI (AGENTS.md
# §Project structure — it 404s, as do pyhecke, pyhecke-native and qou-mass), so
# the old `pip install $missing` hint would itself have failed with a confusing
# not-found. An in-repo package needs an editable install of its source tree,
# so the hint is now per-module.
missing=$(python3 - <<'PREFLIGHT_PY'
import importlib.util
# Modules the gate scripts import that are NOT in the standard library and NOT
# in-repo siblings resolved by a sys.path bootstrap. Measured by an AST walk
# over every gate script and its import cone, not guessed. Extend when a gate
# gains a dep — and give it the command that actually installs it.
NEED = {
    "mpmath": "pip install mpmath",
    # In-repo package, NOT on PyPI: only an editable install of the source tree
    # works. Consumed by mpf_float_source_audit, witness_float64_padding_audit,
    # q0_value_drift_audit and mpf_mixed_arithmetic_audit, among others.
    "qou_substrate": "pip install -e tools/qou-substrate",
}
for mod, how in NEED.items():
    try:
        found = importlib.util.find_spec(mod) is not None
    except Exception:
        found = False          # a broken partial install is also unusable
    if not found:
        print(f"{mod}\t{how}")
PREFLIGHT_PY
)
if [ -n "$missing" ]; then
  echo "PREFLIGHT FAILED — the precision gates could not be evaluated."
  echo
  printf '%s\n' "$missing" | while IFS=$'\t' read -r mod how; do
    echo "  missing: $mod"
    echo "      $how"
  done
  echo
  echo "  This is NOT a gate failure. Nothing was examined, so nothing is known"
  echo "  about the tree's precision hygiene. Do not report it as red, and do"
  echo "  not go looking for a producer to fix."
  exit 2
fi

# Witnesses that are dirty BEFORE the run are the agent's own work; witnesses
# that the run itself dirties are audits whose committed output is stale. The
# two are different findings and are reported separately.
before=$(git status --porcelain 2>/dev/null | sort)

blocking_failed=()
advisory_failed=()

for g in "${GATES[@]}"; do
  IFS='|' read -r name script args selftest blocking <<<"$g"
  printf '\n\033[1m▸ %s\033[0m  (%s)\n' "$name" "$script"
  if [ ! -f "$script" ]; then
    echo "  MISSING: $script — the gate list is out of date with the tree."
    blocking_failed+=("$name (script missing)")
    continue
  fi
  if [ "$selftest" = "yes" ]; then
    # A gate that spells the flag differently is NOT a gate whose self-test
    # failed, and reporting it as one accuses a sound detector of being a
    # no-op. Measured 2026-09-07: 19 of 20 self-testing gates take
    # --self-test; word-provenance-gate.py took only --selftest, and this
    # runner called its passing 9/9 self-test a failure. Exit code cannot
    # discriminate -- that gate returns 2 for a REAL failure too, the same
    # code argparse uses for a usage error -- so key on argparse's message
    # and retry the other spelling.
    st_out=$(python3 "$script" --self-test 2>&1); st_rc=$?
    if [ $st_rc -ne 0 ] && printf '%s' "$st_out" | grep -q 'unrecognized arguments'; then
      st_out=$(python3 "$script" --selftest 2>&1); st_rc=$?
    fi
    if [ $st_rc -ne 0 ]; then
      echo "  SELF-TEST FAILED — a detector that cannot be shown to fire is a no-op."
      printf '%s\n' "$st_out" | sed 's/^/    /' | head -6
      blocking_failed+=("$name (self-test)")
      continue
    fi
  fi
  out=$(python3 "$script" $args 2>&1); rc=$?
  printf '%s\n' "$out" | sed 's/^/  /' | head -18
  if [ $rc -ne 0 ]; then
    if [ "$blocking" = "yes" ]; then
      blocking_failed+=("$name")
    else
      advisory_failed+=("$name")
    fi
  fi
done

after=$(git status --porcelain 2>/dev/null | sort)
# Restrict to what the audits can actually write. A bare before/after diff
# misattributes any concurrent edit to the run — it flagged a bean file that was
# being appended to in another shell on its first outing.
newly_dirty=$(comm -13 <(printf '%s\n' "$before") <(printf '%s\n' "$after") \
              | grep -E 'computations/.*\.witness\.json$' || true)

echo
echo "======================================================================"
if [ -n "$newly_dirty" ]; then
  # CLASSIFY, DON'T DELEGATE (bean qou-s2gm defect 2). This block used to
  # print the list and ask the agent to decide "drift or count?" by eye. That
  # is a decision a script can make, and asking a human to make it every run
  # is how the wrong answer gets committed: the ONE witness that carries an
  # `environment` stamp is rewritten with the RUNNER's installed library
  # versions on every full run, so accepting it degrades the recorded
  # toolchain provenance (measured: scipy + clarabel dropped, mpmath
  # downgraded 1.4.1 -> 1.3.0, purely because of where the gate ran).
  #
  # THE BEAN'S PROPOSED FIX WAS ALREADY IN PLACE AND IS NOT THE CAUSE.
  # `environment` is already in qou_substrate.witness._EPHEMERAL_META_FIELDS,
  # so `save()` already masks it. The field that actually forces the rewrite
  # is `invocation` (argv + reproduce), which is NOT masked: the committed
  # copy was produced by a bare `python3 -u <script>` and the gate runs it
  # with `--strict`, so the witnesses are unequal on argv alone and the
  # env stamp rides along on the resulting write.
  #
  # Masked here rather than in witness.py because `invocation` is genuine
  # provenance -- it tells a reader how to reproduce the number -- and 309
  # in-repo importers depend on that module's comparison semantics. Widening
  # the shared mask to fix one gate's churn is the wrong blast radius.
  drift_only=""; content_moved=""
  while IFS= read -r line; do
    [ -n "$line" ] || continue
    # `git status --porcelain` emits `XY<space>PATH`, so the entries carry a
    # two-column status prefix. Strip it: the old block only PRINTED this
    # list, where the prefix was cosmetic; parsing it without stripping hands
    # the classifier " M computations/..." as a path, `git show HEAD:<that>`
    # fails, and every witness classifies as substantive -- failing toward
    # "leave it for a human", which is the safe direction but silently
    # disables the classification. Caught by running it.
    w="${line:3}"
    [ -f "$w" ] || continue
    if python3 - "$w" <<'MASKED_PY'
import json, subprocess, sys
# The ephemeral set, plus `invocation` — see the note above.
EPH = {"commitSha", "scriptCommitSha", "computedAt", "durationMs",
       "durationSeconds", "duration_sec", "environment",
       "elapsed_seconds", "elapsed_sec", "invocation"}
def strip(d):
    if isinstance(d, dict):
        return {k: strip(v) for k, v in d.items() if k not in EPH}
    if isinstance(d, list):
        return [strip(x) for x in d]
    return d
path = sys.argv[1]
head = subprocess.run(["git", "show", f"HEAD:{path}"],
                      capture_output=True, text=True)
if head.returncode != 0:
    sys.exit(1)                      # untracked/new: never auto-revert
try:
    a, b = json.loads(head.stdout), json.load(open(path))
except (json.JSONDecodeError, OSError):
    sys.exit(1)                      # unparseable: leave it for a human
sys.exit(0 if strip(a) == strip(b) else 1)
MASKED_PY
    then
      git checkout -- "$w" 2>/dev/null && drift_only="$drift_only  $w"$'\n'
    else
      content_moved="$content_moved  $w"$'\n'
    fi
  done <<<"$newly_dirty"

  if [ -n "$drift_only" ]; then
    echo "DRIFT ONLY — reverted automatically (no substantive field moved):"
    printf '%s' "$drift_only"
    echo "  Ephemeral fields only (computedAt / commitSha / durationMs /"
    echo "  environment / invocation). Reverting protects the committed"
    echo "  environment stamp from being replaced by this runner's versions."
    echo
  fi
  if [ -n "$content_moved" ]; then
    # These are TREE-MEASURING audit witnesses: they count things across the
    # whole working tree, so main regenerates them on its own cadence. That
    # makes them CONTENDED files, and the instruction this banner used to print
    # ("commit the regenerated one") is wrong from a feature branch for two
    # independent reasons, both measured — see bean qou-v0t8:
    #
    #   1. A branch BEHIND main measures a tree missing main's newer commits,
    #      so the regenerated count is right for the branch and wrong for main.
    #      Committing it walks a drain-only ratchet BACKWARDS while reporting
    #      green (measured: drained_files 913 -> 888, 25 files recorded as
    #      re-dirtied when nothing was).
    #   2. Even from a CURRENT tree with the movement correctly attributed to
    #      main, committing one acquires a conflict with main — and it recurs
    #      on every subsequent main landing until the branch merges (measured:
    #      PR #5805 went mergeable_state dirty within twenty minutes, on
    #      exactly that file).
    #
    # So reason 1's "is your tree behind?" test is INSUFFICIENT: reason 2 bites
    # a tree that is 0 behind. The branch check below is the discriminator that
    # covers both, which is why it is not conditioned on the behind-count.
    _branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo HEAD)
    _behind=$(git rev-list --count "HEAD..origin/main" 2>/dev/null || echo "?")
    echo "TREE-MEASURING AUDIT WITNESSES MOVED — a substantive field changed:"
    printf '%s' "$content_moved"
    if [ "$_branch" = "main" ]; then
      echo "  On main: the committed copy was stale. Commit the regenerated one"
      echo "  AND say which count changed — and check whether the movement is"
      echo "  yours or an earlier landing's (git log the newly-listed entries)."
    else
      echo "  On branch '$_branch' ($_behind behind origin/main)."
      echo "  DO NOT COMMIT THESE. Revert them:  git checkout -- computations/"
      echo "  They are contended files that main regenerates on its own cadence,"
      echo "  so committing one from a feature branch either walks a drain-only"
      echo "  ratchet backwards (if this tree is behind main) or acquires a"
      echo "  conflict that recurs until the branch merges (even at 0 behind)."
      echo "  Both failure modes are measured; see bean qou-v0t8."
      echo "  The diff is still worth READING — if the movement is your own"
      echo "  producer's, that is a real finding about your change. It is the"
      echo "  COMMIT that is wrong here, not the measurement."
    fi
    echo
  fi
fi
if [ ${#advisory_failed[@]} -gt 0 ]; then
  echo "ADVISORY (not gating): ${advisory_failed[*]}"
fi
if [ ${#blocking_failed[@]} -gt 0 ]; then
  echo "RED: ${blocking_failed[*]}"
  echo
  echo "Fix AT THE PRODUCER. Do not add a file to a baseline, do not"
  echo "--rebaseline, and do not hand-edit a number, to make this green."
  exit 1
fi
echo "All blocking precision gates green."
