#!/usr/bin/env bash
# check-sidecars.sh — PRE-COMMIT preflight: map changed files → the QA sidecars /
# criteria that apply to them, so agents check the RELEVANT sidecars instead of
# relying on the reactive post-commit qa-sweep (which does not cover everything).
#
# Motivation (2026-06-25): a gratuitous `(q : ℝ)` / `SL₂(ℝ)` landed on a purely
# algebraic statement in a STANDALONE library Lean file. The §7c rule is documented
# and doubly-tooled (`q-usage-*`, `wall-side-correct`/`checkWallSide`), but both
# checkers run per content-block `<block>.qa.json` — a library file with no `.md`/`.ts`
# sibling has no sidecar and escapes the sweep. This script closes that gap: it tells
# you, for exactly the files you touched, which sidecar criteria apply and runs the
# §7c base-ring check on un-sidecar'd library Lean by hand.
#
# Usage:
#   scripts/check-sidecars.sh [file ...]     # explicit files
#   scripts/check-sidecars.sh                # default: staged + unstaged vs HEAD
#
# Exit code: 0 (advisory) EXCEPT the knowledge-graph node gate, which exits 1
# when a touched paper has a stale/missing <block>.jsonld or cannot be checked
# (owner, 2026-11-25). Look for ⚠ lines — they need agent action.

# Story C4 (#14507): a block's QA record may be the in-tree sidecar, the derived
# report qa-sweep writes, or (judgements only) the attestation store. Print the
# first that exists, else the sidecar path so the "no sidecar" branch still fires.
qa_record() {
  for c in "$1.qa.json" "test/results/block-qa/$1.qa.json" "test/attestations/block-qa/$1.attestations.json"; do
    [ -f "$c" ] && { echo "$c"; return; }
  done
  echo "$1.qa.json"
}

set -uo pipefail
ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not a git repo"; exit 0; }
cd "$ROOT"

# Shared changed-file collection. ONE definition, so the fifth gate script
# cannot repeat the defect the first four shared (bean qou-pt9b).
. "$ROOT/scripts/lib/changed-files.sh"

# Collect target files.
if [ "$#" -gt 0 ]; then
  files=("$@")
else
  # THE MERGE-BASE DIFF IS NOT OPTIONAL -- same defect as precision-gates.sh
  # --changed (bean qou-s2gm, defect 1), found here by running this script on
  # a branch with three commits and being told "no changed files".
  #
  # Both `git diff HEAD` and `--cached` see only UNCOMMITTED work, so once a
  # change is committed this exits 0 having examined nothing. It is worse here
  # than there: AGENTS.md names this script the pre-commit preflight AND the
  # merge-time verification gate for content blocks ("Content blocks changed ->
  # check-sidecars.sh clean"), and at merge time the changes are ALWAYS
  # committed -- so as the merge gate it has been reading an empty set and
  # reporting success.
  #
  # On `main` the merge-base IS HEAD, so this adds nothing on a clean checkout.
  mapfile -t files < <(changed_files)
fi
mapfile -t files < <(printf '%s\n' "${files[@]:-}" | sort -u | grep -v '^$' || true)
if [ "${#files[@]}" -eq 0 ]; then
  # A SKIP IS NOT A PASS (#5495, requested by the sibling on #5453). "0 files
  # considered" and "N considered, none relevant" were the same sentence, and
  # they are not the same fact: the first means this gate examined NOTHING.
  # The scope line says what was compared, so a caller can tell a genuine skip
  # from the merge-base half having been dropped.
  echo "check-sidecars: 0 changed file(s) — this check examined NOTHING."
  echo "  scope: $(changed_files_scope)"
  exit 0
fi

# Code-level archimedean markers (the §7c wall). Prose in /- -/ docstrings is ignored
# by stripping comment lines first; we scan the CODE body only.
# NOTE (bean qou-akb4, class 1): the former `ARCH` marker regex lived here and
# listed `\bnorm_num\b` as an archimedean marker.  It was wrong — `norm_num`
# discharges a concrete numeric goal over ANY semiring, and closing `2 + 2 = 4`
# in ℕ does not cross the substrate→archimedean wall, so it produced §7c
# advisories that were routinely dispositioned "not a defect".
#
# It was ALSO already dead: the §7c checks below use `JUST`, which correctly
# omits `norm_num`, and `ARCH` was referenced nowhere (verified: one occurrence
# in the file, its own definition, with no `eval`/indirect expansion).  Removed
# rather than repaired, so it cannot be wired back in and silently reintroduce
# the false positive.  `linarith`/`positivity`/`nlinarith` remain defensible
# markers in `JUST` — they want an order; `norm_num` alone does not.

action=0
echo "check-sidecars: ${#files[@]} changed file(s)"
echo

# §7c inherited ℝ (bean qou-9e7p, 2026-12-22). The base-ring-minimal verdict
# looks for an archimedean construct IN the file, so a file whose ℝ is forced by
# an IMPORTED archimedean construction read as "ℝ in type but NO archimedean
# construct -> generalize to {R}/[Field R]", an edit that cannot be made.
# Worked case: BraidKnotOctonion/HeckeProductSurjective.lean, whose every ℝ
# comes from `seminormalRep`, ℝ-only because `sq_geom_lt` is an inequality in an
# ordered field. Rule: follow the file's imports ONE hop inside the same Lake
# root (`folio/<paper>/lean/`), and when a directly imported module passes the
# same justified-ℝ test this checker applies to the file itself (a STRONG
# marker, or ℝ as a type with an ordered-field tactic or LinearOrdered) AND the
# file uses one of that module's declarations, print the module and the
# declaration and downgrade the flag to informational.
#
# Deliberately NOT a path rule: an import under QOU/Transcendental/ proves
# nothing by itself, because the transcendental-per-theorem audit exists
# precisely because algebraic lemmas live there too. Measured 2026-12-22 over
# the 11,307 .lean files of main's QOU paper: a path rule cleared 865 of the
# 918 base-ring-minimal flags inside Transcendental/, nearly all on that basis
# alone, so it was dropped. With the rule as written (archimedean import AND a
# declaration of it used in the file), the same 13,413-file run takes the
# base-ring-minimal flags from 1,068 to 813: 255 downgrade, each naming the
# module and the declaration; a sample of 8 read by hand were all genuine
# (Cl_2, metallic = (n + √(n²+4))/2, PL ball pushes, ideal-polyhedron data).
# One hop and no further, so a file that is ℝ only
# through a long chain is still flagged; the printed module name lets a
# reviewer check the inheritance is real.
inherited_archimedean() {
  local f="$1" root m p b
  case "$f" in */lean/*) root="${f%%/lean/*}/lean" ;; *) return 1 ;; esac
  for m in $(sed -nE 's/^import[[:space:]]+//p' "$f" | tr ' ' '\n' | grep -E '^[A-Z][A-Za-z0-9_]*(\.[A-Za-z0-9_]+)*$'); do
    case "$m" in Mathlib*|Init*|Std*|Lean*|Batteries*|Aesop*|Qq*) continue ;; esac
    p="$root/${m//.//}.lean"
    [ -f "$p" ] || continue
    b=$(sed -E 's@/-([^-]|-+[^-/])*-+/@@g' "$p" | sed '\#/-#,\#-/#d' | sed 's|--.*||')
    # The import must be archimedean: a STRONG marker, or ℝ as a type with an
    # ordered-field tactic or `LinearOrdered` (bare `0 <` / `≤` do not count:
    # they hold over ℕ and are what made the first draft over-forgive).
    if ! printf '%s\n' "$b" | grep -qE '(Real\.(sqrt|rpow|log|exp|cos|sin|pi|tan|arctan)|CODATA|MeV)' \
       && ! { printf '%s\n' "$b" | grep -qE '(:\s*ℝ|\(ℝ\)|→\s*ℝ|ℝ\s*\))' \
              && printf '%s\n' "$b" | grep -qE '(\blinarith\b|\bpositivity\b|\bnlinarith\b|LinearOrdered)'; }; then
      continue
    fi
    # ... and the file must USE it: some declaration the import makes (last
    # name component, 4+ characters) occurs as a word in the file's code.
    # Importing an archimedean module for an unrelated algebraic lemma does
    # not justify ℝ, so this is the check the bean's option 1 lacked.
    for d in $(printf '%s\n' "$b" \
        | grep -oE '^[[:space:]]*(private[[:space:]]+|protected[[:space:]]+)?(noncomputable[[:space:]]+)?(theorem|lemma|def|abbrev|structure|class|instance)[[:space:]]+[A-Za-z_][A-Za-z0-9_'"'"'.]*' \
        | awk '{print $NF}' | sed 's/.*\.//' | grep -E '^.{4,}$' | sort -u); do
      if printf '%s\n' "$body" | grep -qwF -- "$d"; then echo "$m ($d)"; return 0; fi
    done
  done
  return 1
}

for f in "${files[@]}"; do
  [ -f "$f" ] || continue
  case "$f" in
    # ANY .lean under folio/ — the branch below already distinguishes a
    # content-block sibling (has .md/.ts) from standalone library Lean, so
    # the path pattern must not pre-filter.
    #
    # It used to read `content/*/lean/*.lean|content/*lean*/*.lean`, which
    # requires the literal path component `lean/`. Content-block Lean does
    # NOT live under one — it sits beside its .md/.ts, e.g.
    # `folio/<paper>/braids-and-knots/bar-involution.lean`. Those matched
    # no branch at all (there is no default `*.lean` case), so a .lean-only
    # edit to a content block silently escaped the sidecar-staleness gate:
    # 941 sidecar-carrying blocks were invisible to it. Caught when a
    # 53-file swarm reported "0 blocks needing refresh" while every one of
    # those 53 sidecars was in fact stale on source_hashes.lean.
    #
    # 🛑 AND IT HAPPENED A SECOND TIME, 2026-10-10 — same gate, same shape, one
    # layer up. Every pattern here read `content/`, and the paper tree was
    # renamed `content/` -> `folio/` (#7485); `content/` does not exist on main
    # at all. So EVERY paper file fell through to no branch again. MEASURED on
    # `folio/.../braids-and-knots/braid-group.{lean,md}`: the gate printed
    # "2 changed file(s)", mapped **0** sidecar criteria, and exited 0 — a
    # silent pass, which is strictly worse than the error it replaced. After
    # the fix the same invocation maps **26** criteria per file.
    #
    # The migration of this file had been STARTED AND STOPPED: line ~293
    # already carried `folio/schema/*|folio/values/*` arms while the arm below
    # it and all six tail greps were still `content/`-only. A half-migrated
    # dispatch is the dangerous state, because the file LOOKS migrated.
    #
    # Lesson for the next widening: a `case` pattern here is not path-aware
    # (`*` crosses `/`), so the risk is never "too deep" — it is always the
    # PREFIX. When a tree moves, grep this file for the old prefix and expect
    # to find the tail greps as well as the case arms.
    folio/*.lean)
      base="${f%.lean}"
      if [ -f "$base.md" ] || [ -f "$base.ts" ]; then
        # Content-block Lean — has (or should have) a .qa.json sidecar.
        qa="$(qa_record "$base")"
        echo "▸ $f  [content-block Lean]"
        if [ -f "$qa" ]; then
          crits=$(grep -oE '"(q-usage-[a-z0-9-]+|wall-side-correct|[a-z-]+-statement-integrity|da-[a-z0-9-]+|one-voice-[a-z0-9-]+)"' "$qa" 2>/dev/null | tr -d '"' | sort -u | paste -sd', ' -)
          echo "    sidecar: $qa"
          echo "    criteria: ${crits:-<none cached>}"
        else
          echo "    ⚠ NO sidecar yet"; action=1
        fi
        echo "    → refresh: bun run cat-harness-tools/pipeline/qa-sweep.ts $base"
      else
        # STANDALONE library Lean — covered by the per-block checker ONLY if some content
        # block's `lean.ref` resolves here (candidate-2); a library file referenced by NO
        # block is an ORPHAN and escapes the block-driven sweep (the real §7c hole —
        # folio-assistant's q-usage-audit now sweeps orphans content-based). This authoring
        # gate mirrors that with CONTENT-BASED checks (NOT a path heuristic — a path heuristic
        # over-fires on catch-all dirs like BraidKnot/; see the audit). Strip /- -/ + -- first.
        # Comment stripping, in three passes. The FIRST pass is load-bearing and
        # was missing (bean qou-akb4, class 3 — the dominant defect):
        #
        # `sed '\#/-#,\#-/#d'` is a RANGE delete. Given a complete one-line
        # docstring `/-- Archimedean shim of markovZ. -/` it opens the range on
        # that line and then searches the FOLLOWING lines for `-/` — the closer
        # on the same line does not end it. So everything from a one-line
        # docstring to the next block-comment terminator was deleted AS IF IT
        # WERE COMMENT, including the declarations in between.
        #
        # Measured over the 3037 `.lean` files under `content/`: 1578 of them
        # (52%) lost at least one declaration, 5723 declarations and 54213 code
        # lines in total, invisible to every §7c check below. Worked case:
        # `BraidKnot/HoefsmitV21CosSymmetrization.lean` (329 lines -> 161) lost
        # `noncomputable def markovZ_real (q : ℝ) (_hq : 0 < q)`, so the file
        # read as archimedean-only and flagged §7c MIXED while in fact carrying
        # the prescribed generic + `_real` pair the branch below now recognises.
        #
        # Pass 1 removes complete one-line `/- ... -/` blocks; pass 2 is the
        # range delete, now seeing only genuinely multi-line comments; pass 3
        # takes `--` line comments. `@` is the delimiter because the pattern
        # contains `|`.
        body=$(sed -E 's@/-([^-]|-+[^-/])*-+/@@g' "$f" \
               | sed '\#/-#,\#-/#d' | sed 's|--.*||')
        # FOURTH false-positive class (2026-09-06). `\(R\s*:=` was in GEN, so a
        # file was counted as declaring a GENERIC result because it contained the
        # named-argument syntax `(R := ...)`. That is backwards twice over:
        #
        #  * `(R := ℝ)` is a USE site, not a binder. It is the exact spelling
        #    AGENTS.md §7c PRESCRIBES for the archimedean sibling -- "consumes the
        #    generic result via a `(R := ℝ)` instantiation" -- so a correctly-split
        #    file was told "§7c MIXED -> split into two files per §7c", which is
        #    the one edit that cannot help: there is nothing left to split.
        #  * `R` is just a parameter NAME. Of the 31 occurrences measured, 9 bind
        #    it to something that is not a ring at all -- a radius in
        #    `IdealTetEqChimney`/`BorelCaratheodory`/`C1ConnectionPoles`
        #    (`circleIntegrable_sub_zpow_iff (R := ρ)`), `ℂ` in
        #    `RootsOfUnityProduct`, and a WORD in UGB's `HeckeCompletion`.
        #
        # A generic declaration is announced by a BINDER, and all four binder
        # forms stay in GEN. Safety argument, matching the three fixes above: a
        # genuine §7c violation is a file that DECLARES something generic
        # alongside archimedean content, and declaring requires a binder, so the
        # narrowing cannot hide one.
        #
        # MEASURED before landing, over the 3666 non-`.lake` `.lean` under
        # content/ (script kept at
        # docs/audits/2026-09-06-check-sidecars-r-assign-false-positive.md):
        # 19 files have hasGen set SOLELY by `(R :=`; 15 change verdict, every
        # one MIXED(action) -> R-JUSTIFIED; and 0 of the 31 occurrences sit on a
        # declaration line. Zero false clears. Note check-sidecars scans only
        # CHANGED files, so these were never 15 live flags -- they were 15 files
        # primed to mis-fire the moment anyone edited one. Found by editing one.
        GEN='(\{R\s*:\s*Type|\[CommRing|\[Field\b|\[GroupWithZero)'
        RTYPE='(:\s*ℝ|\(ℝ\)|→\s*ℝ|ℝ\s*\))'      # ℝ used as a type
        # Archimedean justification, in two strengths.
        #
        # STRONG signals mean archimedean content wherever they appear: a
        # `Real.*` function, a tactic that needs an ordered field, an
        # explicit `LinearOrdered`, or a physical constant.
        #
        # WEAK signals are the bare relational operators. `0 < q` IS the §7c
        # tell when `q : ℝ` — the §7c table lists it — and means nothing at
        # all when there is no ℝ in the file, because `≤` on ℕ or ℤ is
        # ordinary. So they count only alongside RTYPE.
        #
        # Lumping them together over-fired on exactly the files that COMPLY:
        # `hasGen` is 1 only when a file uses the generic ring §7c asks for,
        # so any compliant file that also compared two naturals was reported
        # as "MIXED generic + archimedean" with no ℝ anywhere in it. Measured
        # over the 2063 library files: 258 MIXED, of which 129 contained no
        # ℝ at all. Splitting the strengths drops those 129 and changes no
        # other verdict — base-ring-minimal stays at 163, and every one of
        # the 129 has hasR=0 (bean qou-mr3q).
        #
        # MERGED 2026-08-23 with main's `_real`-pair detection (qou-akb4).
        # The two fixes are ORTHOGONAL and neither subsumes the other: the
        # strength split clears a compliant generic file that merely compares
        # two naturals, while the pair detection clears a file that genuinely
        # carries both a generic decl and its ℝ specialisation. Resolving this
        # conflict to either side alone would have silently dropped the other
        # half of the false-positive reduction.
        #
        # THIRD false-positive class (bean qou-aemx follow-on, 2026-08-29).
        # `linarith`, `positivity`, `nlinarith` and `LinearOrdered` were STRONG,
        # i.e. archimedean wherever they appear. All four work over ANY ordered
        # field -- including the generic `[LinearOrder R] [IsStrictOrderedRing R]`
        # that the §7c table itself offers as the alternative to ℝ ("Ordering
        # `0 < q` -> ℝ (or `[LinearOrderedField R]`)"). So a fully compliant
        # generic file that merely ran `positivity` was reported MIXED with no ℝ
        # in it -- and the fix suggested, "split into two files per §7c", is the
        # wrong edit to make on such a file.
        #
        # They are demoted to ORDERED, which counts only alongside RTYPE, exactly
        # as WEAK already does. Safety argument: a genuine §7c violation is a
        # GRATUITOUS ℝ, which by definition needs ℝ present (hasR=1), and when
        # hasR=1 an ORDERED hit still counts -- so the demotion cannot hide one.
        # Measured over the 2293 library files: MIXED 123 -> 79, clearing 44, and
        # every one of the 44 has hasR=0.
        #
        # Orthogonal to both earlier fixes, and neither subsumes it: qou-mr3q's
        # split cleared files whose only signal was a bare relational operator
        # (hasS=0 there), and qou-akb4's pair detection clears files that DO carry
        # ℝ. This class has hasS=1 and hasR=0, which neither reaches.
        STRONG='(Real\.(sqrt|rpow|log|exp|cos|sin|pi|tan|arctan)|CODATA|MeV)'
        ORDERED='(\blinarith\b|\bpositivity\b|\bnlinarith\b|LinearOrdered)'
        WEAK='(0\s*<|<\s*1|≤|≥)'
        # A comparison against a NON-INTEGER DECIMAL literal (added 2026-09-05).
        # `WEAK` deliberately matches only the two idioms `0 < x` and `x < 1`,
        # because a bare relational operator is NOT archimedean evidence — `a < b`
        # holds over any `LinearOrder`, ℕ included, and treating it as a signal is
        # exactly the over-flagging qou-mr3q removed. That reasoning does not
        # extend to a decimal literal: `1.82 < 2.30` cannot be read in ℕ or ℤ at
        # all, so an ordered comparison of decimals forces a linear ordered FIELD
        # and is genuine archimedean content, not a shape coincidence.
        #
        # Without this, a file whose entire purpose is to hold decimal empirical
        # records is told to "generalize to {R}/[Field R]" — which would be wrong,
        # since generic-`R` has no decimals to compare. Found on
        # `DepthStratifiedFrobeniusReciprocityVariance.lean`, whose own docstring
        # explains it sits on the archimedean side by construction.
        #
        # MEASURED before landing, over every non-`.lake` `.lean` under content/:
        # 362 files carry the `base-ring-minimal` flag; this clears 19 of them
        # (5%), and all 19 were read individually — CODATA comparisons, MeV
        # binding energies, the muon/electron ratio, proton mass, q₀ ≈ 1.1097
        # evaluations. Zero false clears. Gated on `hasR` like the other weak
        # signals, so it can only ever clear a file that already carries ℝ; the
        # MIXED branch is unaffected because it already required `hasR || hasJ`.
        DECCMP='([0-9]+\.[0-9]+[[:space:]]*[<>≤≥]|[<>≤≥][[:space:]]*\(?[[:space:]]*[0-9]+\.[0-9]+)'
        printf '%s\n' "$body" | grep -qE "$RTYPE"  && hasR=1  || hasR=0
        printf '%s\n' "$body" | grep -qE "$STRONG" && hasS=1  || hasS=0
        printf '%s\n' "$body" | grep -qE "$ORDERED" && hasO=1 || hasO=0
        printf '%s\n' "$body" | grep -qE "$WEAK"   && hasW=1  || hasW=0
        printf '%s\n' "$body" | grep -qE "$DECCMP" && hasD=1  || hasD=0
        printf '%s\n' "$body" | grep -qE "$GEN"    && hasGen=1 || hasGen=0
        # A weak operator justifies ℝ only when ℝ is there to justify.
        if [ "$hasS" = 1 ] || { [ "$hasO" = 1 ] && [ "$hasR" = 1 ]; } \
           || { [ "$hasW" = 1 ] && [ "$hasR" = 1 ]; } \
           || { [ "$hasD" = 1 ] && [ "$hasR" = 1 ]; }; then hasJ=1; else hasJ=0; fi
        # §7c `_real`-suffix convention (bean qou-akb4, class 2): a generic
        # declaration `foo` sitting beside its archimedean specialisation
        # `foo_real` is the PRESCRIBED §7c pattern — the generic result and the
        # ℝ-instantiation that consumes it — not a file that needs splitting.
        # Detect the pair and downgrade to informational.  The undiscriminated
        # MIXED flag stays for every other file: the discrimination is the
        # useful half, so this narrows the branch rather than silencing it.
        decls=$(printf '%s\n' "$body" \
          | grep -oE '^[[:space:]]*(noncomputable[[:space:]]+)?(theorem|lemma|def|abbrev|instance)[[:space:]]+[A-Za-z_][A-Za-z0-9_'"'"'.]*' \
          | awk '{print $NF}' | sort -u)
        pairedReal=0
        for d in $decls; do
          case "$d" in
            *_real)
              if printf '%s\n' "$decls" | grep -qx "${d%_real}"; then pairedReal=1; break; fi
              ;;
          esac
        done
        if [ "$hasGen" = 1 ] && { [ "$hasR" = 1 ] || [ "$hasJ" = 1 ]; } && [ "$pairedReal" = 1 ]; then
          echo "▸ $f  [§7c generic + _real specialisation — prescribed pattern, informational]"
        elif [ "$hasGen" = 1 ] && { [ "$hasR" = 1 ] || [ "$hasJ" = 1 ]; }; then
          echo "▸ $f  [⚠ §7c MIXED generic + archimedean → split into two files per §7c]"
          printf '%s\n' "$body" | grep -nE "$RTYPE|$STRONG" | head -6 | sed 's/^/         /'
          action=1
        elif [ "$hasR" = 1 ] && [ "$hasJ" = 0 ] \
             && inh=$(inherited_archimedean "$f") && [ -n "$inh" ]; then
          echo "▸ $f  [§7c ℝ inherited from \`$inh\` (an imported archimedean construction) — informational]"
        elif [ "$hasR" = 1 ] && [ "$hasJ" = 0 ]; then
          echo "▸ $f  [⚠ §7c base-ring-minimal: ℝ in type but NO archimedean construct → likely gratuitous; generalize to {R}/[Field R]]"
          printf '%s\n' "$body" | grep -nE "$RTYPE" | head -6 | sed 's/^/         ℝ: /'
          action=1
        elif [ "$hasR" = 1 ] || [ "$hasJ" = 1 ]; then
          echo "▸ $f  [library Lean — archimedean construct present, ℝ justified (no sidecar; confirm if referenced by a block)]"
        else
          echo "▸ $f  [library Lean — no ℝ, generic OK]"
        fi
      fi
      ;;
    # Pipeline / schema code under folio/ is not a content block — it has no
    # .md sibling and no sidecar, so the arm below would print a bogus
    # "(no sidecar yet)" and a qa-sweep line that cannot do anything.
    folio/pipeline/*|folio/schema/*|folio/values/*)
      echo "▸ $f  [content-tree code — not a block, no sidecar applies]"
      ;;
    folio/*.md|folio/*.ts)
      base="${f%.*}"
      qa="$(qa_record "$base")"
      # A chapter/paper MANIFEST is `<dir>/<dir>.ts` with no `.md` sibling — it
      # lists blocks, it is not one. 47 of them exist, and without this the arm
      # below reports "(no sidecar yet)" and prints a qa-sweep line that cannot
      # do anything. Same misclassification as the content-tree code arm above.
      if [ ! -f "$base.md" ] && [ "$(basename "$base")" = "$(basename "$(dirname "$base")")" ]; then
        echo "▸ $f  [chapter/paper manifest — lists blocks, is not one; no sidecar applies]"
        continue
      fi
      echo "▸ $f  [content block]"
      if [ -f "$qa" ]; then
        crits=$(grep -oE '"(q-usage-[a-z0-9-]+|wall-side-correct|one-voice-[a-z0-9-]+|da-[a-z0-9-]+|[a-z-]+-integrity|remark-[a-z-]+)"' "$qa" 2>/dev/null | tr -d '"' | sort -u | paste -sd', ' -)
        echo "    sidecar criteria: ${crits:-<none cached>}"
      else
        echo "    (no sidecar yet)"
      fi
      echo "    → bun run cat-harness-tools/pipeline/qa-sweep.ts $base   (refresh stale criteria)"
      ;;
    computations/*.py)
      echo "▸ $f  [compute producer]"
      echo "    → LP/SDP? run python computations/lp_dual_witness_validator.py ; re-run producer to refresh *.witness.json"
      # P30 raw-emit guard (bean cmiy): a producer that writes a *.witness.json via a
      # raw json.dump / write_text but never routes through WitnessBuilder emits a witness
      # with NO provenance (engine/scriptFile/commitSha) — it lands as PROV_MISSING in the
      # witness_provenance_audit and defeats staleness detection. Flag it so new raw emits
      # are caught at authoring time instead of being drained batch-by-batch after the fact.
      pybody=$(sed 's|#.*||' "$f")
      emits_witness=$(printf '%s\n' "$pybody" | grep -qE '(json\.dump[s]?\(|\.write_text\()' \
        && printf '%s\n' "$pybody" | grep -qE '\.witness\.json' && echo 1 || echo 0)
      uses_builder=$(printf '%s\n' "$pybody" | grep -qE '(WitnessBuilder|wrap_legacy|stamp_staleness_metadata|witness_base)' && echo 1 || echo 0)
      if [ "$emits_witness" = 1 ] && [ "$uses_builder" = 0 ]; then
        echo "    ⚠ P30: writes a *.witness.json via raw json.dump/write_text with NO WitnessBuilder →"
        echo "         emitted witness will be PROV_MISSING (no engine/scriptFile/commitSha)."
        echo "         Route through WitnessBuilder.wrap_legacy(...).save() (assertion-free payloads)"
        echo "         or WitnessBuilder.stamp_staleness_metadata(payload, script_path=__file__, engine=…)"
        echo "         (payloads carrying a flat 'assertions'/'allPassed'). See bean cmiy / AGENTS.md."
        action=1
      fi
      ;;
    computations/*.witness.json|*/*.witness.json)
      echo "▸ $f  [witness]"
      echo "    → check scriptHash drift (NOT scriptCommitSha — rebase-merge rewrites it; bean qou-wsha)"
      echo "      LP/SDP duals via lp_dual_witness_validator.py"
      ;;
    # The c_k/d_k registry is a TWINNED pair — an authoritative `.md` and a
    # machine-readable `.json` that its own meta says "MUST agree". Touching
    # either one is what makes them disagree, so the twin check runs on a
    # change to either.
    #
    # Wiring it here is the point, not a nicety. `ck_dk_registry_validate.py`
    # existed for months and was named in exactly one place — a prose link in
    # the very document it validates — so nothing ever ran it. The measured
    # cost: the `dc_3/dq ≈ 4.6e6 → 3.84e6` correction landed in the `.md` on
    # 2026-08-25 and the JSON still said 4.6e6 four days later, and the swing
    # figure drifted the OTHER way in the same table cell. Compare AGENTS.md
    # §"A GATE OUTSIDE THIS ARRAY IS A GATE NOBODY RUNS".
    # TWO registries are twinned against ck-dk-canonical-registry.md, and they
    # check DIFFERENT sections of it, so a change to the .md runs both:
    #
    #   ck_dk_registry_validate.py --twin   §3/§4/§6 vs ck-dk-registry.json
    #   kernel_constraints_registry_validate.py  §9 (KC rows) vs
    #                                       kernel-constraints-registry.json
    #
    # Neither was wired anywhere. The kernel one already had a twin-drift
    # check (R6, always-on, bean qou-ungx) and it was still reachable only by
    # someone typing its path — the same "gate nobody runs" half of the defect
    # that let the ck-dk twin sit stale for four days. Both are ~30 ms, so
    # there is no cost argument for leaving them out.
    #
    # NOT passing --lint-docs to the kernel validator: that mode rglobs every
    # docs/**/*.md and is a corpus-wide sweep, not a preflight for the file in
    # front of you. R6 twin-drift runs either way.
    docs/coordination/ck-dk-registry.json|docs/coordination/ck-dk-canonical-registry.md|docs/coordination/kernel-constraints-registry.json)
      echo "▸ $f  [twinned registry — .md + .json]"
      case "$f" in
        *ck-dk-registry.json) vals="ck_dk" ;;
        *kernel-constraints-registry.json) vals="kernel" ;;
        *) vals="ck_dk kernel" ;;   # the shared .md — both read it
      esac
      for v in $vals; do
        case "$v" in
          ck_dk)  cmd=("$ROOT/docs/coordination/ck_dk_registry_validate.py" --twin) ;;
          kernel) cmd=("$ROOT/docs/coordination/kernel_constraints_registry_validate.py") ;;
        esac
        if out=$(python3 "${cmd[@]}" 2>&1); then
          printf '%s\n' "$out" | sed 's/^/    /'
        else
          printf '%s\n' "$out" | sed 's/^/    /'
          echo "    ⚠ twin divergence — fix the file that is stale, not the checker"
          action=1
        fi
      done
      ;;
    *) : ;;  # no known sidecar axis
  esac
done

echo
# Author-note Lean-coverage freshness (drift gate; PR #3490 mechanism).
# The advertised proved-counts drift whenever a proof or conjecture
# lands; refresh-authors-note.ts --check recomputes from the live tree.
# Soft-skip when bun or the folio-assistant platform link is missing.
if command -v bun >/dev/null 2>&1 && [ -e "$(dirname "$0")/../folio-assistant" ]; then
  if ! bun run "$(dirname "$0")/refresh-authors-note.ts" --check >/dev/null 2>&1; then
    action=1
    echo "▸ authors-note Lean-coverage stats STALE (proved-counts drifted)"
    echo "    → bun run scripts/refresh-authors-note.ts   (rewrites note + lean-coverage.json; commit both)"
  fi
else
  echo "  (authors-note drift check skipped: bun or the root-mounted platform missing — scripts/mount-fsh-guts.sh)"
fi

echo
# The strict Lean ratchets (owner, 2026-12-03: "three should be LOTS of lean
# audits"; scripts/lean-qa.py --fast). Each is a drain-only baseline, so a red
# gate means this tree added something across a line that only drains:
#   transcendental-boundary  analysis only inside QOU/Transcendental/
#   divided-power            no factorial inverted before the archimedean layer;
#                            restate over a CommRing with `DividedPowers I`
#   base-ring                generic R, not ℝ, on the algebraic side (§7c)
#   mathlibext-namespace     MathlibExt files carry no QOU namespace
# Fix at the source; never widen a baseline. The full table (vacuity, axioms,
# conventions, ...) is `python3 scripts/lean-qa.py --all`, run on publish.
if command -v python3 >/dev/null 2>&1; then
  lq="$(dirname "$0")/lean-qa.py"
  if [ -f "$lq" ]; then
    lq_out=$(python3 "$lq" --fast 2>&1); lq_rc=$?
    if [ "$lq_rc" -ne 0 ]; then
      action=1
      echo "🛑 Lean ratchet gate (scripts/lean-qa.py --fast):"
      printf '%s\n' "$lq_out" | grep "^✗" | sed 's/^/    /'
      for g in $(printf '%s\n' "$lq_out" | awk '/^✗/{print $2}'); do
        python3 -c "import json,sys; print(json.load(open(sys.argv[1]))['output_head'])" \
          "$(dirname "$0")/../test/results/lean-qa/$g.json" 2>/dev/null | tail -6 | sed "s/^/      $g: /"
      done
    fi
  fi
fi

echo
# Recycle Bin rule (owner, 2026-12-03: "Fsh-guts =Recycle Bin, default for
# getting rid of old content.  do not delte." and "agent should not delte
# anything from a KG w/o epxliect conseng of user"). Every staged
# deletion vs HEAD must have a byte-identical copy on the fsh-guts branch or a
# consent entry in docs/coordination/deletion-consent.json.
# Move content with scripts/retire-to-fsh-guts.sh.
if command -v python3 >/dev/null 2>&1; then
  fg="$(dirname "$0")/fsh-guts-deletion-guard.py"
  if [ -f "$fg" ]; then
    fg_out=$(python3 "$fg" --staged 2>&1); fg_rc=$?
    if [ "$fg_rc" -eq 1 ]; then
      # Warn only (owner card 2026-12-03): report, do not set action.
      echo "  ⚠ Recycle Bin (scripts/fsh-guts-deletion-guard.py):"
      printf '%s\n' "$fg_out" | sed 's/^/    /'
    elif [ "$fg_rc" -eq 2 ]; then
      echo "  ⚠ Recycle Bin gate could not run (deletions UNCHECKED): $fg_out"
    fi
  fi
  # Auditable events (owner, 2026-12-03): every executed delete, supersession,
  # rename, merge ruling or promotion in docs/coordination/audit-events.jsonl
  # carries the steps its kind needs. Warn only, like the deletion guard.
  ae="$(dirname "$0")/audit-event.py"
  if [ -f "$ae" ]; then
    ae_out=$(python3 "$ae" check 2>&1); ae_rc=$?
    if [ "$ae_rc" -ne 0 ]; then
      echo "  ⚠ Auditable events (scripts/audit-event.py check):"
      printf '%s\n' "$ae_out" | sed 's/^/    /'
    fi
  fi
  # Literature first (owner, 2026-12-03): a new audit doc names what
  # literature it checked before deriving. Advisory here (new docs only).
  lf="$(dirname "$0")/literature-first-check.py"
  if [ -f "$lf" ]; then
    lf_out=$(python3 "$lf" --staged 2>&1); lf_rc=$?
    if [ "$lf_rc" -eq 1 ]; then
      echo "  ⚠ Literature-first (scripts/literature-first-check.py):"
      printf '%s\n' "$lf_out" | sed 's/^/    /'
    fi
  fi
  ch="$(dirname "$0")/chapter-intro-highlight-check.py"
  if [ -f "$ch" ]; then
    ch_out=$(python3 "$ch" 2>&1); ch_rc=$?
    if [ "$ch_rc" -eq 1 ]; then
      action=1
      echo "🛑 Chapter-intro highlight check (scripts/chapter-intro-highlight-check.py):"
      printf '%s\n' "$ch_out" | sed 's/^/    /'
    fi
  fi
fi

echo
# Soundness / vacuity of quantified statements (bean qou-7t1n).
#
# `#print axioms` reports which axioms a proof DEPENDS ON, not whether they
# are jointly SATISFIABLE — nothing else in this repo checks the latter. On
# 2026-08-08 that gap was hiding four axioms that each proved `False`
# (b1_hyperbolic_rows, schrijver_strong_duality,
# schrijver_complementary_slackness, dressed_mass_split_substrate_closed_form),
# every one behind clean-looking audits, in files whose citations were apt.
#
# Run here rather than only in CI because CI is workflow_dispatch-only
# (owner directive 2026-06-30), so a script nobody invokes catches nothing.
if command -v python3 >/dev/null 2>&1; then
  audit="$(dirname "$0")/lean-one-sided-binder-audit.py"
  if [ -f "$audit" ]; then
    audit_out=$(python3 "$audit" 2>/dev/null || true)
    # Print the whole report rather than a sed slice: the findings sit below
    # a blank line after each section header, so a `/^UNSOUND/,/^$/` range
    # shows the header and drops the actual file list — which is the only
    # part worth reading.
    if printf '%s\n' "$audit_out" | grep -qE "^(UNSOUND|ADVISORY)"; then
      action=1
      if printf '%s\n' "$audit_out" | grep -q "^UNSOUND"; then
        echo "🛑 UNSOUND quantified statement(s) — these prove False. Fix before commit."
      else
        echo "▸ soundness audit: unconditional claim(s) over an arbitrary structure."
        echo "  Fatal iff the related fields are independent — read the structure."
      fi
      printf '%s\n' "$audit_out" | sed 's/^/    /'
    fi
  fi
fi

# ── canonical-mass status guard ───────────────────────────────────────────────
# Runs when the change touches a surface the guard covers: production compute
# docstrings (computations/**.py), the authoritative paper (folio/**.md), or a
# live reference doc (docs/**.md).
#
# Hosted HERE rather than in CI on purpose. Every workflow in .github/workflows
# is `workflow_dispatch`-only (auto-triggers disabled repo-wide, 2026-06-30,
# Actions billing), so a CI job for this guard would never fire on a push and
# would only look like coverage. This script is the path agents actually walk
# before committing — AGENTS.md §"QA is agent-owned; CI is a backup".
#
# The guard is stdlib-only (ast/re/hashlib), so it adds no dependency to the
# preflight. Its two regression suites need mpmath and are NOT run here; run
# them directly when touching the guard itself:
#   python3 computations/canonical_mass_status_guard_test.py
#   python3 computations/canonical_mass_table_nucleon_rows_test.py
if printf '%s\n' "${files[@]}" | grep -qE '^(computations/.*\.py|(folio|docs)/.*\.md)$'; then
  guard="computations/canonical_mass_status_guard.py"
  if [ -f "$guard" ]; then
    if ! guard_out=$(python3 "$guard" --strict 2>&1); then
      action=1
      echo "⚠ canonical-mass status guard: a DEPRECATED absolute-mass figure is cited as live status."
      echo "  Live m_p is CODATA +1.35 ppb via the canonical_mass facade; 2.89%/966/406/−57% are the"
      echo "  Vol(𝓑₃)·ρ forms. See docs/canonical-mass-formula-guardrail.md."
      printf '%s\n' "$guard_out" | sed 's/^/    /'
    fi
  fi
fi

# Block-manifest load check (block-manifest-audit).
#
# `run-validate` walks the CHAPTER manifests' block lists, never the filesystem,
# so a `<block>.ts` that fails to import, exports no `default`, or carries a
# label the schema rejects is not a validation error — the block is simply
# invisible. It is absent from the rendered paper AND skipped by every
# per-block QA checker, with validation still green. Five blocks were in that
# state on 2026-08-15, three of them since June/July, each announced as landed
# by its commit message. This is the gate that catches the sixth.
if printf '%s\n' "${files[@]}" | grep -qE '^folio/.*\.(md|ts)$'; then
  mapfile -t blockfiles < <(printf '%s\n' "${files[@]}" | grep -E '^folio/.*\.(md|ts)$')
  if ! bma_out=$(bun run --preload "$ROOT/scripts/preload-registry.ts" \
        "$ROOT/folio/pipeline/block-manifest-audit.ts" --diff "${blockfiles[@]}" 2>&1); then
    action=1
    echo "⚠ block-manifest-audit: a changed block's manifest does not load."
    printf '%s\n' "$bma_out" | sed 's/^/    /'
  fi
fi

# ── computation.status vs. the witness it cites ──────────────────────────
# `ComputationStatus` is explicit: "verified" = witness matches expected values
# within tolerance; "failed" = it does not. NOTHING compared the two — no
# constraint, no sweep, no CI step — and 12 of 166 blocks marked `verified`
# cited a witness whose own `allPassed` was false, one of them contradicting a
# number the block states by a factor of three.
if printf '%s\n' "${files[@]}" | grep -qE '^folio/.*\.ts$'; then
  mapfile -t statusfiles < <(printf '%s\n' "${files[@]}" | grep -E '^folio/.*\.ts$')
  if ! st_out=$(python3 "$ROOT/scripts/check-computation-status.py" \
        --files "${statusfiles[@]}" --strict 2>&1); then
    action=1
    echo "⚠ computation.status disagrees with the cited witness:"
    printf '%s\n' "$st_out" | grep -E '✗|witness :|failing :' | sed 's/^/    /'
  fi
fi

# ── A content .md added without its .ts manifest ─────────────────────────
# NOTHING detects this. The platform's `orphan QA sidecar` error is a PROXY:
# it fires only once a file has happened to get QA-swept, so it caught 4 of
# the 9 manifests the 52c68267f2 bulk import dropped and was blind to the
# other 5 (bean `qou-cauj`). An unregistered .md is invisible to the rendered
# paper, to every per-block checker, and to validate.
# Restricted to CHAPTER dirs -- `*/audit/`, `lean/`, and paper-root notes are
# legitimately not blocks -- and to CHANGED files, so it flags what a commit
# adds rather than reprinting the standing backlog.
if printf '%s\n' "${files[@]}" | grep -qE '^folio/[^/]+/[^/]+/[^/]+\.md$'; then
  unreg=()
  while read -r m; do
    case "$m" in */audit/*|*/lean/*|*.qa.md) continue;; esac
    # `files` comes from `git diff --name-only`, which lists DELETIONS too. A
    # removed .md has no .ts either, so without this guard every deletion is
    # reported as unregistered. Caught by the gate flagging
    # ns-kummer-specialisation-divisibility.md, deleted long ago.
    [ -f "$m" ] || continue
    [ -f "${m%.md}.ts" ] || unreg+=("$m")
  done < <(printf '%s\n' "${files[@]}" | grep -E '^folio/[^/]+/[^/]+/[^/]+\.md$')
  if [ ${#unreg[@]} -gt 0 ]; then
    action=1
    echo "⚠ content .md with no .ts manifest — unregistered, so absent from the"
    echo "  rendered paper and from every per-block checker:"
    printf '    %s\n' "${unreg[@]}"
    echo "    → add the sibling .ts and list it in the chapter manifest,"
    echo "      or move the file to docs/audits/ if it is not a block."
  fi
fi

# ── Dangling citation keys in the files this commit touches ──────────────
# AGENTS.md §1: "A `sorry` without `-- Ref:` is always a review failure" and
# the key "must match an entry in folio/schema/references.ts exactly".
# NOTHING enforced that. `run-validate` prints
#   "no reference registry configured — cites-resolve did not run"
# and exits 0 over a corpus that carried 54 dangling sites; the platform's
# `cites-resolve` constraint is real but qou never calls
# `configureReferenceRegistry`, so it no-ops. Wiring it as-is is NOT the fix:
# measured, it flags `[manuscript]` — the sentinel AGENTS.md §1 sanctions — as
# an unresolved citation on two blocks. check-citation-keys.py knows all four
# live conventions (manuscript / cross-paper label / same-paper label /
# `[tag] <in-repo-path>`), so it is the gate.
# Scoped to CHANGED files on purpose: a standing backlog remains, and a gate
# that reprints all of it every commit is one that gets learned-ignored.
if printf '%s\n' "${files[@]}" | grep -qE '\.(ts|lean)$'; then
  mapfile -t citefiles < <(printf '%s\n' "${files[@]}" | grep -E '\.(ts|lean)$')
  if ! cite_out=$(python3 "$ROOT/scripts/check-citation-keys.py" \
        --files "${citefiles[@]}" --strict 2>&1); then
    action=1
    echo "⚠ dangling citation key(s) in files you changed — add the entry to"
    echo "  bibliography (folio/references/<key>.json + ORDER in folio/schema/references.ts),"
    echo "  or use a documented convention."
    printf '%s\n' "$cite_out" | grep -A1 -E '^\s+[0-9]+\s+(ts-cites|lean-ref|md-cite)' | sed 's/^/    /'
  fi
fi

# ── Data-source citations (issue #11025) ──
# A block naming CODATA, AME, PDG, NUBASE or ENSDF in prose must \cite the
# evaluation it means. Advisory: --fix inserts the citation.
mapfile -t dsblocks < <(printf '%s\n' "${files[@]}" | grep -E '^folio/.*\.(md|ts)$' || true)
if [ "${#dsblocks[@]}" -gt 0 ]; then
  echo
  if ! python3 "$ROOT/scripts/data-source-cite-audit.py" --check "${dsblocks[@]}"; then
    echo "⚠ uncited data-source mentions — run: python3 scripts/data-source-cite-audit.py --fix <files>"
    action=1
  fi
fi

# ── Knowledge-graph nodes (<block>.jsonld) for the papers this change touches ──
# BLOCKING (owner, 2026-11-25). The site build refuses a missing or stale
# block node, and nothing before merge checked them: the 2026-11-25 photon PRs
# left 11 stale, fixed after the fact by #9433. The wrapper refuses to run on
# the light platform (it would rewrite every node), so a refusal here is a
# setup problem, reported as such, not a pass.
kg_fail=0
mapfile -t kgpapers < <(printf '%s\n' "${files[@]}" \
  | sed -nE 's#^folio/([^/]+)/.*\.(ts|md|jsonld)$#\1#p' | sort -u \
  | while read -r p; do [ -f "folio/$p/$p.ts" ] && echo "$p"; done)
if [ "${#kgpapers[@]}" -gt 0 ]; then
  echo
  echo "KG nodes: gen-block-jsonld --check for: ${kgpapers[*]}"
  kgargs=(); for p in "${kgpapers[@]}"; do kgargs+=(--paper "$p"); done
  "$ROOT/scripts/gen-block-jsonld.sh" --check "${kgargs[@]}"
  kgrc=$?
  if [ "$kgrc" -ne 0 ]; then
    kg_fail=1
    if [ "$kgrc" -eq 3 ]; then
      echo "⚠ KG nodes NOT CHECKED: the root layer mounts are absent (see above)."
    else
      echo "⚠ KG nodes stale or missing — run: scripts/gen-block-jsonld.sh ${kgargs[*]}"
    fi
  fi
fi

echo
if [ "$kg_fail" -eq 1 ]; then
  echo "✖ check-sidecars: BLOCKING — knowledge-graph nodes are stale, missing or unchecked."
  exit 1
fi
if [ "$action" -eq 1 ]; then
  echo "⚠ check-sidecars: action needed above. Resolve §7c markers / refresh sidecars BEFORE commit."
else
  echo "check-sidecars: no un-sidecar'd §7c flags. Still run qa-sweep on any content blocks listed."
fi
exit 0
