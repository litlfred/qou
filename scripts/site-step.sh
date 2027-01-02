#!/usr/bin/env bash
# site-step.sh — qou's own steps in the platform's site build.
#
#   bash scripts/site-step.sh <step> <dir>
#
# qou is a platform layer (owner ruling 2026-11-24, "1 qou is platform
# later"), and its site is built as the dth-hrh folio's is: cat-harness-tools'
# build-instance-site.ts runs the recipe in index.config.json (`site.build`),
# each entry a package script from package.json. The `site:<step>` scripts
# call this file. A SOURCE step gets the Jekyll source directory; a SITE step
# gets the built site (see build-instance-site.ts). Every step says what it
# skipped and why; none is silently empty.
#
# Steps:
#   document   (source) the Documents landing and one interactive page per
#              paper at en/<slug>/ (folio-assistant-core build-document-site.ts).
#              Stages the Lean sub-KGs first (below) and passes them as
#              --lean-docs-index, so each block's ∀ panel links into its own
#              paper's sub-KG.
#   landing    (source) the rest of the root landing: the declared pages
#              (Accuracy, QA, Work plan, Lean), CONTRIBUTING, LICENSE, source,
#              appended under the Documents list site:document writes.
#   export     (site) each paper's exports at en/<slug>/export/, under the
#              platform's stable names (document-export.ts `latestNames`):
#              the LaTeX PDF (scripts/build-paper-pdf.sh; pandoc PDF is not
#              used for this paper, see that script's header) and the Word
#              .docx (document-export.ts docx), plus an index.html listing them.
#              scripts/site-pdf-prebuild.sh builds them, reusing a paper's last
#              build when its inputs are unchanged; build-site.sh starts it
#              concurrently with the render, so this usually only waits and copies.
#   accuracy   (site) the 80-dps accuracy scorecard QA gate + HTML, /en/accuracy/
#              (no redirect from /accuracy/: owner, 2026-11-28, a clean break).
#   beans      (site) the work plan, /en/beans/ (no redirect from /beans/: owner,
#              2026-12-01, clean break; cat-harness-tools beans-board.ts), and
#              assets/work-items/blocks.json, the open work items per content
#              block that the block panel's 🐞 Bugs pane reads (owner, 2026-12-27).
#   qa         (site) the integrated QA panel, /en/qa/ (no redirect from /qa/:
#              owner, 2026-12-01, clean break; qa-page-standalone.ts).
#   lean       (site) the Lean library render, one sub-KG per Lake package
#              (owner, 2026-11-24, "separate qou, UGB and Leitner2005 into own
#              lean sub-KGs"): /en/lean/qou/, /en/lean/ugb/, /en/lean/leitner2005/,
#              and /en/lean/ a page listing them, under the language prefix
#              like the papers (owner, 2026-11-28: "should be localized under
#              en/"). The old /lean/ addresses are gone, with no redirect
#              (owner, 2026-11-28: "Breaking changes are okay. Clean
#              break"). Each declaration links back to the blocks it
#              formalizes in the rendered paper (--content-root, --paper-base). Each is folio-assistant-sci
#              lean-kg-publish --from-kg over the Lean store mounted at lean/
#              (qou.json `lean-docs`), so the site never builds Lean. With
#              QOU_LEAN_RENDERER=verso, the Verso tool once it exists (owner
#              ruling 2026-11-24, "2 verso"; route verso/<package>/).
#              Also /en/lean/without-blocks/: the modules no content block names,
#              by subject (owner, 2026-12-22, DR-1177;
#              scripts/build-lean-unlisted-pages.py).
#   realisations (site) each library entry's cited results beside their L2 and
#              L3 forms, assets/library/realisations/<doc-id>.json, which the
#              library entry pages and the bibliography read (folio-assistant-sci
#              cited-result-audit.py --realisations; skill realisation-layers in
#              folio-assistant-core). Routes match this site: a block at
#              en/<paper>/#<label>, a Lean declaration at
#              en/lean/<package>/#/m/<module>/<name>. Each quoted statement
#              also gets a PNG snapshot, cropped from its source page (a held
#              PDF, else the open arXiv copy). Skipped, and said, when
#              the mounted folio-assistant-sci has no --realisations.
#   papers     (site) /papers/<slug>/ -> the paper's page en/<slug>/, keeping
#              ?query#fragment. Files already on gh-pages under papers/ are
#              not this build's to touch: papers/ is in site.build.keep
#              (index.config.json), because paper-pdf.yml publishes the PDF
#              there. So these redirects reach gh-pages only for a paper whose
#              papers/<slug>/ is not there yet.
#   relink     (site) the papers' own links the page cannot serve: a block's
#              .md -> its anchor, an image or simulator copied in, any other
#              repository file -> GitHub at this commit (site-extras.py --relink).
#              Then the figure pictures and the simulators' side panel (--figures).
#   simulations (site) the double-slit simulation, /en/simulations/double-slit/:
#              a page plus facts.json, the values it needs read from the
#              library entry's tables (scripts/build-double-slit-sim.py); and
#              the photon double-slit simulator, /en/simulations/photon-double-slit/;
#              and every simulator page at /simulators/, listed on /simulators/.
#   rust-api   (site) the Rust API, /en/rust-api/: rustdoc's pages for every
#              library crate among the workspace's default members (cargo doc
#              --no-deps --lib), and a hub listing every crate the tools graph
#              registers (tool-defs/crates.json), each linked to its pages or
#              with the reason it has none (scripts/build-rust-api-site.py).
#              The landing links it because qou.json declares it as the crates
#              directory's visualiser. Skipped, and said, without cargo.
#   python-api (site) the Python API, /en/python-api/: pdoc's pages for every
#              Python package the tools graph registers
#              (tool-defs/python-packages.json, from scripts/gen-python-package-tools.py),
#              and the rows of the API hub's "Python packages" table, which the
#              rust-api step adds to the same hub (scripts/build-python-api-site.py).
#              Runs before rust-api. Installs pdoc if absent. Issue #11252.
#   repo-files (site) CONTRIBUTING (/contributing/) and LICENSE (/LICENSE.txt).
#   deploy-exclude (final) the paths scripts/site-deploy-exclude.txt lists,
#              removed from the built site before it is published (GitHub
#              Pages' 1 GB limit; owner, 2026-12-13), and the excluded locales'
#              entries from the whole search index. A final step, so the CI
#              publish (stage-local) applies it too: until 2026-12-15 only
#              build-site.sh did, and every CI deploy shipped them.
#              On a preview it also leaves out the whole-site data the branch
#              did not change (scripts/site-preview-trim.py; #17614).
#   qa-fetch   (pre) the derived QA corpus from the cat/cat-harness/qa-reports
#              branch into test/results/ (qa-store fetch --ref main), so the
#              QA pages report the published results instead of "QA: not
#              published ... was not fetched" (owner, 2026-11-28: "no QA??????").
#              Never overwrites a committed file; a miss is said, not fatal.
#              As the first step, it also frees disk on a GitHub-hosted runner.
set -euo pipefail
STEP=${1:?step}
if [ "$STEP" = qa-fetch ]; then
  ROOT=$(git rev-parse --show-toplevel); cd "$ROOT"
  # Room for the publish, on a GitHub-hosted runner only. The publisher holds
  # three copies of a 2.7 GB site at once. With the disk full its `git add`
  # fails, and it then reports "branch already current" and a green run that
  # published nothing (four main runs, 2027-01-01 to 01-02). These are image
  # toolchains that no site step uses; the runner is thrown away afterwards.
  if [ "${GITHUB_ACTIONS:-}" = true ] && [ "${RUNNER_ENVIRONMENT:-}" = github-hosted ]; then
    before=$(df -Pm / | awk 'NR==2 {print $4}')
    sudo rm -rf /usr/local/lib/android /usr/share/dotnet /opt/ghc /usr/local/.ghcup /opt/hostedtoolcache/CodeQL /usr/share/swift \
      || echo "::warning::site-step qa-fetch: some image toolchains could not be removed"
    echo "== site-step qa-fetch: free disk ${before} MB -> $(df -Pm / | awk 'NR==2 {print $4}') MB"
  fi
  # publish-main-local.sh fetches once BEFORE it starts the QA writers beside
  # the site build, so the fetch never races the writers over test/results.
  if [ "${QOU_QA_FETCHED:-0}" = 1 ]; then echo "== site-step qa-fetch: already fetched before the QA writers started"; exit 0; fi
  . scripts/lib/platform-root.sh
  PLAT=$(qou_platform_root "$ROOT") || { echo "::warning::site-step qa-fetch: no platform mounted; QA pages will say not published"; exit 0; }
  TMP=$(mktemp -d)
  if bun "$PLAT/cat-harness-tools/scripts/qa-store.ts" fetch --ref main --into "$TMP"; then
    # The entries name the instance (qou/test/results/**) or not (test/results/**).
    src="$TMP/qou/test/results"; [ -d "$src" ] || src="$TMP/test/results"
    if [ -d "$src" ]; then
      mkdir -p test/results
      cp -rn "$src/." test/results/ 2>/dev/null || true
      echo "== site-step qa-fetch: $(find "$src" -type f | wc -l) QA result file(s) from qa-reports into test/results/ (committed files kept)"
    else
      echo "::warning::site-step qa-fetch: the qa-reports entry holds no test/results/; QA pages will say not published"
    fi
  else
    echo "::warning::site-step qa-fetch: qa-store fetch --ref main did not hit; QA pages will say not published"
  fi
  rm -rf "$TMP"
  exit 0
fi
DIR=${2:?site or source dir}
ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"
. scripts/lib/platform-root.sh
PLAT=$(qou_platform_root "$ROOT") || { echo "site-step: no platform (mount the layers: bash .github/mount-from-lock.sh)" >&2; exit 2; }
TOOLS="$PLAT/cat-harness-tools/scripts"
mkdir -p "$DIR"
DIR=$(cd "$DIR" && pwd)
# One Lean sub-KG per Lake package. With folio-assistant-sci's lean-subkgs on the
# pinned platform, the list is READ (root lakefile requires joined to qou.json's
# `lean` directories), so a paper that gains Lean gains its viewer and a package
# with no declared viewer fails here (owner, 2026-12-04: "make sure each paper in
# a repo/folio gets its lean visualiser"; litlfred/folio-assistant-sci#268). On an
# older pin it falls back to the hand list below.
SUBKGS="$PLAT/folio-assistant-sci/adapters/paper/lean/lean-subkgs.ts"
if [ -f "$SUBKGS" ]; then
  bun run "$SUBKGS" --instance qou.json --lakefile lakefile.toml --check >/dev/null \
    || { echo "site-step: a Lean package has no sub-KG viewer declared in qou.json (lean-subkgs --check)" >&2; exit 1; }
  LEAN_PACKAGES=$(bun run "$SUBKGS" --instance qou.json --lakefile lakefile.toml --list | sed -E 's#^([^\t]+)\tfolio/([^/]+)/lean/\t.*#\1:\2#' | paste -sd' ')
else
  LEAN_PACKAGES="qou:quantum-observable-universe ugb:unital-groebner-bases leitner2005:leitner2005-formal-groups"
fi

# Stage the Lean sub-KGs under $1/en/lean/<package>/ from the mounted Lean store.
# Returns 1 (and says so) when the store is not mounted.
lean_subkgs() {
  local dest=$1 kg="$PLAT/folio-assistant-sci/adapters/paper/lean/lean-kg-publish.ts"
  [ -f lean/data/index.json ] || bun "$TOOLS/state-mount.ts" >/dev/null 2>&1 || true
  if [ ! -f lean/data/index.json ]; then
    echo "== site-step: Lean sub-KGs SKIPPED: the Lean store is not mounted at lean/ (state-mount)"
    return 1
  fi
  grep -q -- '--from-kg' "$kg" || { echo "site-step: $kg has no --from-kg (re-pin folio-assistant-sci)" >&2; exit 2; }
  grep -q -- '--paper-base' "$kg" || { echo "site-step: $kg has no --paper-base (re-pin folio-assistant-sci)" >&2; exit 2; }
  # Cited-result links into the library paper pages, once the pinned publisher knows the flag.
  local lib=()
  grep -q -- '--library-base' "$kg" && lib=(--library-base ../../cat-harness/library/qou/)
  # The one archimedean step lives in QOU/Transcendental/ (strangler rule): flag its
  # declarations on their Lean cards, once the pinned publisher knows the flag (qou-uiln).
  grep -q -- '--boundary-modules' "$kg" && lib+=(--boundary-modules QOU.Transcendental)
  local repo ref pkg paper o roots sib
  repo=$(python3 -I -c 'import json;print(json.load(open("qou.json"))["repository"])')
  # The commit each declaration page names as built: the one the store was compiled
  # from, which the store records. The site's own commit would be wrong there, and
  # would change all ~9,400 pages on every build, so every preview stored ~69 MB of
  # them (2027-01-02, run 53332154682) beside a live site that differs only in it.
  ref=$(python3 -I -c 'import json,re
r = str(json.load(open("lean/config.json")).get("ref", ""))
print(r if re.fullmatch("[0-9a-f]{40}", r) else "")' 2>/dev/null || true)
  ref=${ref:-${SITE_COMMIT:-$(git rev-parse HEAD)}}
  if [ -f "$SUBKGS" ]; then
    bun run "$SUBKGS" --instance qou.json --lakefile lakefile.toml --store lean --site "$dest" -- \
      --repo "$repo" --ref "$ref" --content-prefix folio/ --content-root folio --paper-base ../../ "${lib[@]}" --no-rail | grep -v 'NOT railed' || true
    for pair in $LEAN_PACKAGES; do
      [ -f "$dest/en/lean/${pair%%:*}/index.html" ] || { echo "site-step: the ${pair%%:*} sub-KG was not written" >&2; exit 1; }
    done
    return 0
  fi
  for pair in $LEAN_PACKAGES; do
    pkg=${pair%%:*}; paper=${pair#*:}
    roots=$(python3 -I scripts/site-extras.py --lean-roots "folio/$paper/lean/lakefile.toml")
    sib=()
    for other in $LEAN_PACKAGES; do
      o=${other%%:*}; [ "$o" = "$pkg" ] && continue
      sib+=(--sibling "$(python3 -I scripts/site-extras.py --lean-roots "folio/${other#*:}/lean/lakefile.toml" | tr , '\n' | sed "s#^#$o/#" | paste -sd,)")
    done
    bun run "$kg" --from-kg lean --site "$dest" --route "en/lean/$pkg" --modules "$roots" "${sib[@]}" \
      --repo "$repo" --ref "$ref" --content-prefix folio/ --content-root folio --paper-base ../../ "${lib[@]}" --no-rail | grep -v 'NOT railed' || true
    [ -f "$dest/en/lean/$pkg/data/index.json" ] || { echo "site-step: the $pkg sub-KG was not written" >&2; exit 1; }
  done
}

pages_pdf() {  # pages_pdf <slug> <dest>: the paper PDF paper-pdf.yml published on GitHub Pages
  local repo owner name
  repo=$(git config --get remote.origin.url | sed -E 's#^.*github\.com[:/]##; s#\.git$##')
  owner=${repo%%/*}; name=${repo#*/}
  [ -n "$owner" ] && [ -n "$name" ] || return 1
  curl -fsSL --max-time 300 -o "$2" "https://$owner.github.io/$name/papers/$1/$1.pdf" 2>/dev/null \
    && head -c 5 "$2" | grep -q '%PDF-' || { rm -f "$2"; return 1; }
}
papers() {  # every document the site builds: folio/<slug>/<slug>.ts
  for d in folio/*/; do s=$(basename "$d"); [ -f "folio/$s/$s.ts" ] && echo "$s"; done
}

case "$STEP" in
document)
  # The sub-KGs are staged beside the Jekyll source (never in it: Jekyll would
  # copy 225 MB of JSON), read here for the ∀ links, and moved into the site by
  # the lean step.
  STAGE="$(dirname "$DIR")/lean-subkg"
  rm -rf "$STAGE"
  LEAN_INDEX=()
  if lean_subkgs "$STAGE"; then LEAN_INDEX=(--lean-docs-index "$STAGE"); fi
  # Each \cite links to its reference's own page, which the bibliography step
  # publishes at en/folio-assistant-core/bibliography/references/<key>/; a
  # paper's page is en/<slug>/, so the base is one level up. Without the flag
  # every citation was plain author-year text (owner, 2026-11-29: "lots of
  # ugly unlinked citatiosn").
  # The back-matter indices, listed after the figures and tables in each
  # paper's Contents card and in the left navbar (owner, 2026-12-15: "need
  # indices like bibliography, glossary in the TOC and LHS nanvbar"). The
  # bibliography is its own page; the glossary, the notation register and the
  # index of definitions are sections of Annex F (notation/notation.ts), and a
  # paper that holds no such section gets no row for it.
  INDICES=(
    --index "Bibliography=../folio-assistant-core/bibliography/references/"
    --index "Glossary=#sec:glossary-monoidal"
    --index "Notation register=#sec:notation-register-section"
    --index "Index of definitions=#sec:definition-index"
    --index "How to build & verify=../../how-to-build/"
  )
  # The platform renderer resolves `:val[…]` only through a value registry the
  # content repository configures (scripts/preload-registry.ts). Without the
  # preload every `:val` reached the page raw: italic letters inside math, or a
  # red KaTeX error (owner, 2026-12-15: "need QA to check for these rendering
  # errros"; QA criterion render-value-resolves).
  bun --smol run --preload ./scripts/preload-registry.ts "$PLAT/folio-assistant-core/scripts/build-document-site.ts" --landing-layout default --document-layout default --downloads --lazy-chapters --bibliography-url ../folio-assistant-core/bibliography/references/ "${INDICES[@]}" "${LEAN_INDEX[@]}" --out "$DIR"
  ;;
landing)
  python3 -I scripts/site-extras.py --landing-source "$DIR"
  ;;
export)
  PDFDIR=${QOU_PDF_DIR:-$ROOT/build/site-pdf}
  for s in $(papers); do
    out="$DIR/en/$s/export"; mkdir -p "$out"
    pdf="$s-public-comment-latest.pdf"; docx="$s-public-comment-latest.docx"
    # A missing export is a QA finding, never a refused publish (owner ruling
    # 2026-11-27: the only pre-publish red gate is the KG JSON-LD check).
    # scripts/site-pdf-prebuild.sh builds both files, reusing a paper's last
    # build when its inputs did not change. build-site.sh starts it before the
    # render (QOU_PDF_PREBUILT=1) and it holds <slug>.pending while it works on
    # this paper, so wait for it; otherwise run it here for this paper. With no
    # LaTeX here the PDF is the copy paper-pdf.yml published on GitHub Pages
    # (papers/<slug>/<slug>.pdf).
    mkdir -p "$PDFDIR"
    if [ "${QOU_PDF_PREBUILT:-0}" = 1 ]; then
      waited=0
      while [ -f "$PDFDIR/$s.pending" ] && [ "$waited" -lt "${QOU_PDF_WAIT:-7200}" ]; do sleep 10; waited=$((waited + 10)); done
      [ "$waited" -gt 0 ] && echo "== site-step export: waited ${waited}s for the concurrent PDF build of $s"
    else
      echo "== site-step export: PDF and Word for $s"
      bash scripts/site-pdf-prebuild.sh --paper "$s" | sed 's/^/  /'
    fi
    if [ ! -f "$PDFDIR/$s.pdf" ] && pages_pdf "$s" "$PDFDIR/$s.pdf"; then
      echo "== site-step export: PDF for $s from GitHub Pages (papers/$s/$s.pdf)"
    fi
    if [ -f "$PDFDIR/$s.pdf" ]; then
      cp "$PDFDIR/$s.pdf" "$out/$pdf"
      # What this PDF was built from, so the next build, even in a fresh
      # container, can reuse it when nothing changed (build-paper-pdf.sh, "Reuse").
      r="$PDFDIR/$s/reuse"
      if [ -s "$r/key" ] && cmp -s "$r/main.pdf" "$PDFDIR/$s.pdf"; then
        mkdir -p "$out/reuse"; cp "$r/key" "$r/built-at" "$out/reuse/" 2>/dev/null
        gzip -9c "$r/main.log" > "$out/reuse/main.log.gz"
      fi
    else
      echo "::warning::site-step export: no PDF for $s (no LaTeX here and none on GitHub Pages); the export page lists the Word file only"
    fi
    # The Word file is document-export's editing copy (`docx`; Track Changes on, one
    # bookmark per block).
    if [ -f "$PDFDIR/docx-$s/$s-offline-latest.docx" ]; then
      cp "$PDFDIR/docx-$s/$s-offline-latest.docx" "$out/$docx"
    else
      echo "::warning::site-step export: no Word file for $s; see $PDFDIR/$s.docx.log"
      tail -n 5 "$PDFDIR/$s.docx.log" 2>/dev/null | sed 's/^/  /'
    fi
    python3 -I scripts/site-extras.py --export-index "$out" --paper "$s"
  done
  ;;
accuracy)
  # The scorecard refuses qou_substrate's float64 fallback (exit 2) unless the whole
  # exact stack imports: mpmath, python-flint and scipy (generate-accuracy-scorecard.py).
  python3 -c "import mpmath, flint, scipy" >/dev/null 2>&1 \
    || python3 -m pip install --quiet mpmath python-flint scipy
  # Owner ruling 2026-11-27: no red gates except JSON-LD KG publication. The page is
  # rendered from the current witnesses; the strict --check (ACCURACY.md drift,
  # stale witnesses) is reported to QA and never stops the publish.
  # Under en/ like every other page of the site (owner, 2026-11-28: "accuracy/
  # should also have an en/ version an be properly harnessed"). No redirect from
  # the old /accuracy/ (owner, 2026-11-28: "Breaking changes are okay. Clean break").
  python3 scripts/generate-accuracy-scorecard.py --html-out "$DIR/en/accuracy/index.html"
  python3 -I - "$DIR/en/accuracy/index.html" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1])
if p.is_file():
    s = p.read_text(encoding="utf-8")
    note = '<p>Reproduce every witness, Lean 4 proof, and typeset PDF from scratch (no AI tooling required): <a href="../../how-to-build/">How to build &amp; verify locally</a> · <a href="https://github.com/litlfred/qou/blob/main/docs/HOW-TO-BUILD.md">docs/HOW-TO-BUILD.md</a>.</p>\n'
    if "how-to-build/" not in s and "</h1>" in s:
        p.write_text(s.replace("</h1>", "</h1>\n" + note, 1), encoding="utf-8")
PY
  python3 scripts/generate-accuracy-scorecard.py --check --qa-report \
    || echo "::warning::site-step accuracy: --check failed (reported, not gated; see test/results/compute-qa/accuracy-scorecard.json)"
  ;;
beans)
  BOARD="$TOOLS/beans-board.ts"
  if [ ! -f "$BOARD" ]; then
    echo "== site-step beans SKIPPED: the mounted cat-harness-tools has no scripts/beans-board.ts (cat-harness-tools#2511; re-pin), so the site has no en/beans/."
    exit 0
  fi
  [ -d beans/defs ] || bun "$TOOLS/branch-store.ts" mount --id beans >/dev/null 2>&1 || bun "$TOOLS/state-mount.ts" >/dev/null || true
  # --blocks-out: the open work items about each content block, for the block
  # panel's 🐞 Bugs pane and badge (owner, 2026-12-27; cat-harness-tools#2747).
  # The site chrome names this path in <meta name="fa-block-work-src">.
  set +e; bun run "$BOARD" --repo . --out "$DIR/en/beans" --title "Work plan" \
    --blocks-out "$DIR/assets/work-items/blocks.json"; rc=$?; set -e
  [ "$rc" = 3 ] && { echo "== site-step beans SKIPPED: no bean store is mounted."; exit 0; }
  python3 -I - "$DIR/en/beans/index.html" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1])
if p.is_file():
    s = p.read_text(encoding="utf-8")
    note = '<p>Reproduce every witness, Lean 4 proof, and typeset PDF from scratch (no AI tooling required): <a href="../../how-to-build/">How to build &amp; verify locally</a> · <a href="https://litlfred.github.io/mathlib4/how-to-build/">MathlibContrib build guide</a>.</p>\n'
    if "how-to-build/" not in s and "</h1>" in s:
        p.write_text(s.replace("</h1>", "</h1>\n" + note, 1), encoding="utf-8")
PY
  exit "$rc"
  ;;
qa)
  QAPAGE="$TOOLS/qa-page-standalone.ts"
  if [ ! -f "$QAPAGE" ]; then
    echo "== site-step qa SKIPPED: the mounted cat-harness-tools has no scripts/qa-page-standalone.ts (cat-harness-tools#2512; re-pin), so the site has no en/qa/."
    exit 0
  fi
  bun run "$QAPAGE" --repo . --out "$DIR/en/qa"
  python3 -I - "$DIR/en/qa/index.html" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1])
if p.is_file():
    s = p.read_text(encoding="utf-8")
    note = '<p class="sv-sub">Reproduce every QA check, Lean 4 proof, 80-dps witness, and typeset PDF locally (no AI tooling required): <a href="../../how-to-build/">How to build &amp; verify locally</a> · <a href="https://litlfred.github.io/mathlib4/how-to-build/">MathlibContrib build guide</a>.</p>\n'
    if "how-to-build/" not in s and "</h1>" in s:
        p.write_text(s.replace("</h1>", "</h1>\n" + note, 1), encoding="utf-8")
PY
  ;;
lean)
  case "${QOU_LEAN_RENDERER:-store}" in
  store)
    # The sub-KGs site:document staged; staged here when it did not run.
    STAGE="$(dirname "$DIR")/lean-subkg"
    if [ ! -f "$STAGE/en/lean/qou/data/index.json" ]; then
      rm -rf "$STAGE"
      lean_subkgs "$STAGE" || { echo "== site-step lean SKIPPED: no sub-KGs"; exit 0; }
    fi
    mkdir -p "$DIR/en/lean"
    LIST=""
    for pair in $LEAN_PACKAGES; do
      pkg=${pair%%:*}; paper=${pair#*:}
      rm -rf "$DIR/en/lean/$pkg"; mv "$STAGE/en/lean/$pkg" "$DIR/en/lean/$pkg"
      python3 -I - "$DIR/en/lean/$pkg/index.html" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1])
if p.is_file():
    s = p.read_text(encoding="utf-8")
    link = '  <a class="lkg-howto" href="../../../how-to-build/" style="font-size:.85rem;white-space:nowrap">How to build &amp; verify</a>\n'
    anchor = '  <form id="search"'
    if "how-to-build/" not in s and anchor in s:
        p.write_text(s.replace(anchor, link + anchor, 1), encoding="utf-8")
PY
      if [ -f "$DIR/en/lean/$pkg/data/index.json" ]; then
        n=$(python3 -I -c 'import json,sys;t=json.load(open(sys.argv[1]))["totals"];print("{:,} modules, {:,} declarations".format(t["modules"],t["decls"]))' "$DIR/en/lean/$pkg/data/index.json")
      else
        n="not yet in the Lean store"
      fi
      title=$(python3 -I -c 'import json,sys;d=json.load(open("qou.json"));print(next((x["coverage"]["visualiser"][0]["title"] for x in d["directories"] if x["path"]==f"folio/{sys.argv[1]}/lean/"),sys.argv[1]))' "$paper")
      if [ -f "folio/$paper/$paper.ts" ]; then
        paper_links=", <a href=\"../$paper/\">its paper</a>"
      elif [ "$paper" = "quantum-observable-universe" ]; then
        vol_links=""
        for vp in \
          "meqou-foundations:Foundations" \
          "meqou-geometry-and-mass:Geometry &amp; Mass" \
          "meqou-standard-model:Standard Model" \
          "meqou-empirics:Empirics" \
          "meqou-annexes:Annexes"; do
          vs=${vp%%:*}; vl=${vp#*:}
          if [ -f "folio/$vs/$vs.ts" ]; then
            [ -n "$vol_links" ] && vol_links="$vol_links, "
            vol_links="${vol_links}<a href=\"../$vs/\">$vl</a>"
          fi
        done
        paper_links=${vol_links:+, papers: $vol_links}
      else
        paper_links=""
      fi
      LIST="$LIST<li><a href=\"$pkg/\">$title</a> — Lake package <code>$pkg</code>${paper_links}; $n</li>"
      echo "== site-step lean: sub-KG $pkg -> /en/lean/$pkg/ ($n)"
    done
    rm -rf "$STAGE"
    cat > "$DIR/en/lean/index.html" <<HTML
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Lean | Quantum Observable Universe</title></head>
<body><main class="fa-page-main"><h1>Lean</h1>
<p>One Lean knowledge graph per Lake package. A declaration one package uses from another links to that package's graph, and a declaration that formalizes a content block links to that block in its paper.</p>
<ul>$LIST</ul>
<p>Some modules are not named by any block of a paper: <a href="without-blocks/">the list, by subject</a>.</p>
<p>Reproduce and kernel-check every proof from scratch (no AI tooling required): <a href="../../how-to-build/">How to build &amp; verify locally</a> · <a href="https://litlfred.github.io/mathlib4/how-to-build/">MathlibContrib web build guide</a> · <a href="https://github.com/litlfred/mathlib4/blob/main/docs/HOW-TO-BUILD.md">MathlibContrib GitHub guide</a>.</p></main></body></html>
HTML
    python3 -I scripts/build-lean-unlisted-pages.py --out "$DIR/en/lean/without-blocks" \
      --lean-site "$DIR/en/lean" --ref "${SITE_COMMIT:-$(git rev-parse HEAD)}"
    ;;
  verso)
    VERSO="$PLAT/folio-assistant-sci/tools/verso-render/verso-render.ts"
    [ -f "$VERSO" ] || { echo "site-step lean: QOU_LEAN_RENDERER=verso but $VERSO is not on the mounted folio-assistant-sci (re-pin)" >&2; exit 2; }
    bun run "$VERSO" --repo . --site "$DIR" --route lean
    ;;
  *) echo "site-step lean: unknown QOU_LEAN_RENDERER=$QOU_LEAN_RENDERER (store|verso)" >&2; exit 2 ;;
  esac
  ;;
realisations)
  AUDIT="$PLAT/folio-assistant-sci/scripts/cited-result-audit.py"
  if [ ! -f "$AUDIT" ] || ! grep -q -- '--realisations' "$AUDIT"; then
    echo "== site-step realisations SKIPPED: the mounted folio-assistant-sci has no cited-result-audit.py --realisations (folio-assistant-sci#242; re-pin), so library pages show no Lean forms."
    exit 0
  fi
  OUT="$DIR/assets/library/realisations"
  mkdir -p "$OUT"
  # Each quoted statement as printed, a PNG cropped from its source page, when
  # the mounted audit can (--snapshots): from a PDF the library holds, else the
  # entry's open arXiv copy, fetched once into build/library-pdf/.
  SNAP=(); grep -q -- '--snapshots' "$AUDIT" && SNAP=(--snapshots --fetch-open "$ROOT/build/library-pdf")
  # Every entry's results with their Lean status, not only the realised ones,
  # once the mounted audit can (--overview; owner 2026-12-04, bean qou-uipl):
  # the library page's "This paper's Lean" overview. Citing files link to GitHub at this commit.
  OV=(); grep -q -- '--overview' "$AUDIT" && OV=(--overview --source-base "https://github.com/$(python3 -I -c 'import json;print(json.load(open("qou.json"))["repository"])')/tree/${SITE_COMMIT:-$(git rev-parse HEAD)}")
  python3 -I "$AUDIT" --root . --realisations "$OUT" --block-page 'en/{document}/#{label}' --lean-page 'en/lean/{package}/#/m/{module}/{name}' "${SNAP[@]}" "${OV[@]}" >/dev/null
  echo "== site-step realisations: $(find "$OUT" -name '*.json' | wc -l) realisation file(s) -> assets/library/realisations/"
  ;;
papers)
  python3 -I scripts/site-extras.py --redirects "$DIR"
  ;;
relink)
  python3 -I scripts/site-extras.py --relink "$DIR"
  # The pictures of the figure blocks, and the simulators in a side panel
  # (owner, 2026-12-27, issue #20815).
  python3 -I scripts/site-extras.py --figures "$DIR"
  ;;
rust-api)
  # Owner, 2026-12-03: the Rust library's API rendered and linked from the
  # landing as a generated page, found from what the KG declares (qou.json
  # `crates` -> coverage.visualiser), not a hand-kept link.
  if ! command -v cargo >/dev/null 2>&1; then
    echo "== site-step rust-api SKIPPED: no cargo on PATH, so the site has no en/rust-api/ pages (the landing link will not resolve)."
    exit 0
  fi
  TGT=${CARGO_TARGET_DIR:-/tmp/qou-shared-cargo-target}
  rm -rf "$TGT/doc"
  set +e
  # Every crate gets pages (owner, 2026-12-04: "why not all crates linked?"):
  # the whole workspace, libraries and binaries, then each crate the workspace
  # excludes (a binding built for its own target), documented on the host from
  # its own manifest into the same doc tree, so one search covers them all. A
  # crate whose rustdoc fails is still listed by the hub, with that reason.
  docrun() {
    CARGO_TARGET_DIR="$TGT" CARGO_BUILD_JOBS=${CARGO_BUILD_JOBS:-2} nice -n 15 cargo doc --no-deps --keep-going "$@" 2>&1 \
      | grep -E '^(warning: `[^`]+` \((lib|bin "[^"]+") doc\) generated|error|\s*Finished|\s*Generated)'
    return "${PIPESTATUS[0]}"
  }
  docrun --workspace
  rc=$?
  [ "$rc" = 0 ] || echo "::warning::site-step rust-api: cargo doc --workspace exited $rc; the hub lists every crate and links only the pages that were written"
  for m in crates/*/Cargo.toml; do
    d=${m%/Cargo.toml}
    grep -q "\"$d\"" Cargo.toml && ! sed -n '/^exclude/,/\]/p' Cargo.toml | grep -q "\"$d\"" && continue
    docrun --manifest-path "$m"
    rc=$?
    [ "$rc" = 0 ] || echo "::warning::site-step rust-api: cargo doc for $d (outside the workspace) exited $rc"
  done
  set -e
  # The functions and schema fields tied to Lean (issue #11069), from the
  # lean-ref check's own report, linked into the site's Lean render.
  python3 -I scripts/lean-ref-check.py --out "$TGT/lean-ref-check.json" >/dev/null \
    || echo "::warning::site-step rust-api: lean-ref-check failed; the hub has no Lean table"
  PYHUB="${TMPDIR:-/tmp}/qou-python-api-hub.json"
  python3 -I scripts/build-rust-api-site.py --out "$DIR/en/rust-api" --doc "$TGT/doc" \
    --lean-refs "$TGT/lean-ref-check.json" --lean-site "$DIR/en/lean" \
    $( [ -f "$PYHUB" ] && printf -- '--python-packages %s' "$PYHUB" )
  ;;
python-api)
  # Owner, 2026-12-04: the Python API rendered like the Rust API and listed
  # on the same hub (issue #11252).
  python3 -c "import pdoc" >/dev/null 2>&1 || python3 -m pip install --quiet pdoc
  python3 -c "import mpmath" >/dev/null 2>&1 || python3 -m pip install --quiet mpmath
  # Source-link chips on the pages (issue #11069), from the lean-ref check's report.
  LRC="${TMPDIR:-/tmp}/qou-python-lean-ref-check.json"
  python3 -I scripts/lean-ref-check.py --out "$LRC" >/dev/null \
    || echo "::warning::site-step python-api: lean-ref-check failed; the pages have no source-link chips"
  python3 scripts/build-python-api-site.py --out "$DIR/en/python-api" \
    --hub-json "${TMPDIR:-/tmp}/qou-python-api-hub.json" \
    $( [ -f "$LRC" ] && printf -- '--lean-refs %s --lean-site %s' "$LRC" "$DIR/en/lean" ) \
    || echo "::warning::site-step python-api: the builder failed; the hub has no Python table"
  ;;
repo-files)
  mkdir -p "$DIR/contributing" "$DIR/how-to-build"
  cp LICENSE "$DIR/LICENSE.txt"
  python3 -I scripts/site-extras.py --contributing CONTRIBUTING.md --out "$DIR/contributing/index.html"
  python3 -I scripts/site-extras.py --contributing docs/HOW-TO-BUILD.md \
    --title "How to build and verify | Quantum Observable Universe" \
    --out "$DIR/how-to-build/index.html"
  ;;
simulations)
  # The double-slit simulation, /en/simulations/double-slit/ (owner, 2026-11-28:
  # "i only want sumulation ... we should not represent the paper - only what we
  # need from the KG of ingested paper"). The page reads facts.json, which holds
  # only the values the model needs, each with its row in the library entry's
  # tables (library/arxiv-1210.6243v1/tables/). No paper page is built for it.
  # Owner, later the same day: "Reference the buck paper and show the extracted
  # figures side by side with predicted figures", so the page also carries the
  # citation, the entry's extracted figures and a measured-vs-predicted table.
  python3 -I scripts/build-double-slit-sim.py --out "$DIR/en/simulations/double-slit"
  # The photon double-slit simulator (owner, 2026-11-28: "I want the the double
  # slit quantum photon simulator"), sim:double-slit-analytical, copied as is.
  mkdir -p "$DIR/en/simulations/photon-double-slit"
  cp simulators/double_slit_simulator.html "$DIR/en/simulations/photon-double-slit/index.html"
  # Every simulator page, with the files beside it (the ./pkg/ WebAssembly the
  # visualizers load), at /simulators/, and a page listing them that the
  # landing links (issue #11098 Stage 0 follow-up).
  python3 -I scripts/site-extras.py --simulators "$DIR"
  ;;
deploy-exclude)
  while IFS= read -r pat; do
    case "$pat" in ''|'#'*) continue;; esac
    # shellcheck disable=SC2086
    ( cd "$DIR" && rm -rf $pat ) || true
  done < scripts/site-deploy-exclude.txt
  echo "== site-step deploy-exclude: exclusions applied ($(du -sm "$DIR" | cut -f1) MB left)"
  # The same ruling for the whole search index: drop the excluded locales'
  # entries, so the file stays under GitHub's 100 MiB limit (GH001, 2026-12-15).
  python3 scripts/site-search-data-trim.py --site "$DIR" --exclude scripts/site-deploy-exclude.txt
  # A preview leaves out the whole-site data its branch did not change; the live
  # site serves it (200 MB cap on a preview). A no-op for the main site.
  python3 -I scripts/site-preview-trim.py --site "$DIR"
  ;;
*) echo "site-step: unknown step $STEP" >&2; exit 2 ;;
esac
