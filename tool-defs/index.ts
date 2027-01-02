/**
 * qou's Tool nodes: one per computation script that a content block wires to a
 * witness. Each Tool's output is that witness, a `computation-witness` node.
 *
 * Story TOOLS T5 (bean `qou-a3l1`) and the owner's ruling of 2026-10-04:
 * *"all witnesses tools will need to go into the KG"*.
 *
 * ## Why this directory is `tool-defs/`, not `tools/`
 *
 * qou's `tools/` holds its Rust and Python packages (`pyhecke`,
 * `qou-substrate`, `hecke-engine`, …), and renaming it would touch 601 files,
 * including paper content and every producer's script hash. The owner ruled on
 * 2026-10-05 (option A on bean `qou-kbqy`) to declare the Tool graph at a new
 * path instead; `qou.json` declares this directory with the `tools` graph kind.
 *
 * ## Generated, never hand-listed
 *
 * The producers come from `producers.json`, which `scripts/gen-producer-tools.ts`
 * writes from the block manifests' `computation: { script, witness }` fields.
 * A producer whose script is not in the tree, or that names no witness, gets no
 * Tool; the generator reports both counts as findings.
 *
 * A Tool here only DECLARES how to run a producer; nothing runs at load. To
 * check that running one still reproduces its witness, use the platform's
 * `witness-parity` Tool.
 */
import { readFileSync } from "node:fs";
import { join } from "node:path";
import { defineTool, type ToolDefinition } from "@litlfred/cat-harness-tools/schemas/tools/tool.js";
import { toolsFromFolders } from "@litlfred/cat-harness-tools/schemas/tools/tool-folders.js";
import { toolTypeIri } from "@litlfred/cat-harness-tools/schemas/tools/tool-types.js";

interface Producer {
  script: string;
  witnesses: string[];
  blocks: string[];
  scriptExists: boolean;
}

/** `computations/qbeta/foo_bar.py` → `produce-qbeta-foo-bar`. */
export function toolId(script: string): string {
  const stem = script.replace(/^computations\//, "").replace(/\.py$/, "");
  return `produce-${stem.replace(/[^A-Za-z0-9]+/g, "-").replace(/^-|-$/g, "").toLowerCase()}`;
}

export function producers(): Producer[] {
  const raw = JSON.parse(readFileSync(join(import.meta.dir, "producers.json"), "utf8")) as { producers: Producer[] };
  return raw.producers.filter((p) => p.scriptExists && p.witnesses.length > 0);
}

/**
 * The first step of `processes/content/witness-refresh.bpmn`: list the
 * producers a refresh would run, writing nothing. It wraps the existing
 * `computations/run_pipeline.py --dry-run --content-only` rather than
 * re-deriving the list, so the plan and the runner cannot disagree.
 */
export function refreshPlanTool(baseUrl?: string): ToolDefinition {
  return defineTool({
    id: "witness-refresh-plan",
    title: "Plan a witness refresh",
    description:
      "List the content-wired computation scripts a witness refresh would run, without running any of them or writing a witness. " +
      "Wraps `computations/run_pipeline.py --dry-run --content-only`. The first activity of `processes/content/witness-refresh.bpmn`; " +
      "the refresh itself waits on the owner's approval in that process.",
    install: { none: true },
    invoke: { shell: "python3 computations/run_pipeline.py --dry-run --content-only" },
    io: { inputs: [], outputs: [] },
    satisfies: ["compute-audit"],
    requires: { runtime: ["python3"], network: false },
  });
}

/**
 * The check of `processes/content/lean-regenerate-and-diff.bpmn` (TOOLS T9):
 * regenerate the machine-written Lean in memory and diff it against the
 * committed files. Exit 0 identical, 1 drift, 2 unknown (a generator could
 * not run); it writes nothing.
 */
export function leanRegenCheckTool(baseUrl?: string): ToolDefinition {
  return defineTool({
    id: "lean-regenerate-check",
    title: "Check the generated Lean is in sync",
    description:
      "Regenerate the machine-written Lean in memory with `scripts/gen-gluing-lean.py` (every knot block of " +
      "`QOU/Knot/GeneratedGluing.lean`) and `scripts/gen-hecke-corner-column.py 3` (`BokutShiaoCornerDepth3` in " +
      "`QOU/GrobnerShirshov/HeckeCompletion.lean`), and diff each against the committed text. Exit 0 identical, " +
      "1 drift (with a unified diff), 2 unknown when a generator cannot run — never reported as a pass. Writes nothing.",
    install: { none: true },
    invoke: { shell: "python3 scripts/check-generated-lean.py" },
    io: { inputs: [], outputs: [] },
    satisfies: ["lean-generation"],
    requires: { runtime: ["python3"], network: false },
  });
}

/**
 * TOOLS T14 (bean `qou-ll3i`): the generator that keeps `qou-mass`'s vendored
 * `_internal/` modules equal to their `computations/` sources.
 *
 * `downstream`, not `maintains`: `maintains` names a PUBLISHED artefact that
 * `check:maintained-artefacts` looks for in `_site/`, and `_internal/` is a
 * committed package directory the site never carries (schemas/tool.ts,
 * "Why this is not `maintains`"). The drift gate is the compute-QA gate
 * `qou-mass-vendor-drift`, which runs `--check` and writes nothing. Running
 * this Tool regenerates the copies, which waits on the owner (TOOLS report
 * §5.7), so it is declared here and is not part of any automatic process.
 */
export function qouMassVendorSyncTool(): ToolDefinition {
  return defineTool({
    id: "qou-mass-vendor-sync",
    title: "Regenerate qou-mass's vendored modules",
    description:
      "Regenerate `qou-mass/src/qou_mass/_internal/` from the `computations/` modules it vendors, flattening the " +
      "directory layout and dropping `import _path_bridge`; nothing else is rewritten. `--check` (exit 1 on drift) is " +
      "the compute-QA gate `qou-mass-vendor-drift`; this Tool is the `--apply` that fixes the drift, and it needs " +
      "the owner's approval because it rewrites the vendored copies.",
    install: { none: true },
    invoke: { shell: "python3 scripts/sync-qou-mass-vendor.py --apply" },
    io: { inputs: [], outputs: [] },
    satisfies: ["compute-audit"],
    requires: { runtime: ["python3"], network: false },
    downstream: {
      output: "qou-mass/src/qou_mass/_internal",
      inputs: ["scripts/sync-qou-mass-vendor.py", "computations"],
      judgedAt: "checkout",
    },
  });
}

/**
 * `Process_PrecommitContentLint` (`processes/tools/precommit-content-lint.bpmn`,
 * activity `Task_TsManifests`; owner directive 2026-12-30 12:27-12:28Z, issue
 * #21695): check `folio/<paper>/<chapter>/<block>.ts` block-manifest string
 * literals for invalid JSON escapes (`\mathrm`, `\alpha`, `\{`) that crash
 * `lean-kg-ingest.ts` `JSON.parse` or drop backslashes, and for silent JS
 * control-character LaTeX collisions (`\tau`, `\nu`, `\frac`, `\rho`, `\beta`,
 * `\varphi`). Read-only.
 */
export function tsStringEscapesCheckTool(): ToolDefinition {
  return defineTool({
    id: "ts-string-escapes-check",
    title: "Check folio/**/*.ts string literals for unescaped LaTeX backslashes",
    description:
      "Scan string literals across `folio/**/*.ts` block manifests for invalid JSON escapes (`\\mathrm`, `\\alpha`, `\\{`) " +
      "that crash `site-publish.yml` (`lean-kg-ingest.ts:307` `JSON.parse`, issue #21695) or drop backslashes, and for " +
      "silent JS control-character LaTeX collisions (`\\tau`->TAB, `\\nu`->LF, `\\frac`->FF, `\\rho`->CR, `\\beta`->BS, `\\varphi`->VT). " +
      "Activity `Task_TsManifests` of `processes/tools/precommit-content-lint.bpmn`. Exit 0 when no critical `title:` escapes exist; writes nothing.",
    install: { none: true },
    invoke: { shell: "python3 scripts/check-ts-string-escapes.py --all" },
    io: { inputs: [], outputs: [] },
    satisfies: ["precommit-content-lint"],
    requires: { runtime: ["python3"], network: false },
  });
}

/**
 * C9 story B2 (issue #7528): is the committed `references.bib` what the
 * CSL-JSON bibliography generates? Regenerates into a temp file and compares,
 * ignoring only the `% Generated:` timestamp. Writes nothing in the tree.
 */
export function referencesBibCheckTool(): ToolDefinition {
  return defineTool({
    id: "references-bib-check",
    title: "Check references.bib against the bibliography",
    description:
      "Regenerate `references.bib` from the bibliography (`folio/references/`, loaded by `folio/schema/references.ts`) with the platform's `export-bibtex.ts` into a temp " +
      "file and compare it with the committed copy, ignoring the `% Generated:` timestamp line. Exit 0 current, 1 drift " +
      "(with the first differing line), 2 could not run. Writes nothing in the tree; regenerating the committed file is " +
      "a separate, deliberate step.",
    install: { none: true },
    invoke: { shell: "bun run scripts/check-references-bib.ts" },
    io: { inputs: [], outputs: [] },
    satisfies: ["bib-qa"],
    requires: { runtime: ["bun"], network: false },
  });
}

/**
 * C9 story B5 (issue #7528): qou's bibliography scripts as Tool nodes. Only the
 * modes that write nothing are declared — a check, a proposal, a dry run — so
 * no Tool here can change `references.ts`, a `library/` entry or a source file.
 * The writing modes (`--apply`, the backfill, the metadata refresh) wait on the
 * owner, as the plan records, and stay undeclared until a process gates them.
 */
const BIB_TOOLS: Array<{ id: string; title: string; shell: string; what: string; runtime: string }> = [
  { id: "references-pdf-check", title: "Check every reference's PDF path resolves",
    shell: "python3 scripts/check-reference-pdfs.py", runtime: "python3",
    what: "Check that every `library.pdf` path in `folio/references/<id>.json` resolves on disk, and the reverse: a `library/<doc-id>/` holding more than one PDF. Read-only." },
  { id: "references-library-sync-check", title: "Check the bibliography is in sync with the library",
    shell: "python3 scripts/sync-references-library.py --check", runtime: "python3",
    what: "Exit 1 when the generated `library` blocks in `folio/references/<id>.json` are out of date with `library/`. Read-only; the fix, `--apply`, rewrites those files and waits on the owner." },
  { id: "references-propose-from-library", title: "Propose bibliography entries for uncited library documents",
    shell: "python3 scripts/library-propose-references.py --band high", runtime: "python3",
    what: "List candidate CSL entries for library documents no reference points at, at the high-confidence band. Writes nothing into the bibliography." },
  { id: "reference-literals-dry-run", title: "Preview replacing hand-typed constants with CODATA symbols",
    shell: "python3 scripts/drain-reference-literals.py --dry-run", runtime: "python3",
    what: "Print the diff that would rewrite hand-typed CODATA/AME literals named by the audit witness into `codata_constants` symbols. `--dry-run` writes nothing; the real run is a sweep and needs the owner." },
];

export function bibTools(): ToolDefinition[] {
  return BIB_TOOLS.map((b) =>
    defineTool({
      id: b.id,
      title: b.title,
      description: b.what,
      install: { none: true },
      invoke: { shell: b.shell },
      io: { inputs: [], outputs: [] },
      satisfies: ["bib-qa"],
      requires: { runtime: [b.runtime], network: false },
    }),
  );
}

interface ComputeQaGate {
  id: string;
  node: string;
  title: string;
  mode: "strict" | "warn" | "advisory";
  diff: boolean;
  setup: string | null;
  command: string;
}

/**
 * One Tool per compute-QA gate (TOOLS T7, bean `qou-4dj1`), from
 * `compute-qa-gates.json`, which `scripts/compute-qa.py --write-tool-defs`
 * generates from the runner's own table. The activity each gate belongs to is
 * named in `processes/tools/compute-qa.bpmn`.
 */
export function computeQaTools(): ToolDefinition[] {
  const raw = JSON.parse(readFileSync(join(import.meta.dir, "compute-qa-gates.json"), "utf8")) as { gates: ComputeQaGate[] };
  return raw.gates.map((g) =>
    defineTool({
      id: `compute-qa-${g.id}`,
      title: `compute-QA: ${g.title}`,
      description:
        `Run the compute-QA gate \`${g.id}\` (${g.mode}), activity \`${g.node}\` of processes/tools/compute-qa.bpmn: ` +
        `\`${g.command}${g.diff ? " <changed .py files>" : ""}\`. ` +
        "Writes its verdict to test/results/compute-qa/ (gitignored; published with qa:publish). " +
        (g.setup ? `Needs setup first: ${g.setup}.` : "Needs no setup."),
      install: { none: true },
      invoke: { shell: `python3 scripts/compute-qa.py --gate ${g.id}${g.diff ? " --base origin/main" : ""}` },
      io: { inputs: [], outputs: [] },
      satisfies: ["compute-audit"],
      requires: { runtime: g.command.startsWith("bun ") ? ["python3", "bun"] : ["python3"], network: false },
    }),
  );
}

/**
 * One `tool-definition/v1` folder per top-level Rust crate under `crates/`
 * (`tool-defs/crate-<id>/crate-<id>.json`, generated by `scripts/gen-crate-tools.ts`),
 * plus `crate-tools-sync-check` (Owner ruling A2, 2026-11-28, bean `qou-crwk`).
 */
export function crateTools(baseUrl?: string): ToolDefinition[] {
  return toolsFromFolders(import.meta.dir, baseUrl ?? "");
}

interface ContentAudit {
  /** `folio/pipeline/<script>.ts`; the Tool id is `content-audit-<script>`. */
  script: string;
  title: string;
  what: string;
  /** Arguments of the declared mode, which writes no tracked file. */
  args?: string;
  skill: string;
}

/**
 * The checks in `folio/pipeline/` as Tool nodes (story CONTENT C8, bean
 * `qou-p2jv`). Each is declared in a mode that writes no tracked file; the
 * writing modes (`--apply`, `--fix`, `--shrink`, `--init`, `--write-sidecars`)
 * stay undeclared. `content-audits.test.ts` fails when a script there has no
 * entry here. `braid-alexander.ts` has none: it is a module of exact
 * functions to call on a word you name, with nothing to run.
 */
export const CONTENT_AUDITS: readonly ContentAudit[] = [
  { script: "arity-conflation-candidates", title: "List arity-conflation candidates", args: "folio/quantum-observable-universe --quiet", skill: "content-validation",
    what: "List paragraphs that may confuse a predicate that varies over states, levels or instances with the truth value of its universal closure. A candidate lister, not a gate." },
  { script: "block-manifest-audit", title: "Find blocks the pipeline cannot load", args: "--quiet", skill: "content-validation",
    what: "Find content blocks whose `.ts` manifest does not import, has no default export or carries a label the schema rejects, so that they never enter the paper." },
  { script: "braid-word-closure-check", title: "Check braid words against their table columns", skill: "content-validation",
    what: "Compare each braid word in a content table with the crossing number, component count and T(p,q) symbol beside it. Rows that give a stabilised word for a torus link are reported and need reading." },
  { script: "circular-anchor-audit", title: "Find probes whose confirmation is a round trip", args: "--quiet --check-ledger", skill: "compute-audit",
    what: "Find computations that derive a value by inverting a relation at a fixed constant and then report the constant as recovered. Exit 1 when a flagged probe is missing from the review ledger." },
  { script: "definition-clarity-audit", title: "Audit definitions for clarity", args: "--quiet", skill: "definition-clarity-audit",
    what: "Report definitions whose defined term is not emphasised, that open with motivation, or that define several things in one block." },
  { script: "ega-sga-remarks-audit", title: "Audit the spine, exercises and remarks of pure-mathematics chapters", args: "--quiet", skill: "one-voice-style-guide",
    what: "Check each pure-mathematics chapter against its three-part order and the committed baseline of blocks still to move." },
  { script: "fence-close-check", title: "Find fenced blocks that are never closed", skill: "markdown-render-check",
    what: "Find a code or TeX fence that has no closing fence, which makes the rest of the file raw text and stops the LaTeX build." },
  { script: "glued-macro-scan", title: "Find LaTeX commands glued to the next letter", skill: "markdown-render-check",
    what: "Find control sequences such as `\\pic` for `\\pi c`, which print the wrong mathematics when the glued name happens to be defined. Candidates, not verdicts." },
  { script: "lean-orphan-audit", title: "List Lean modules outside the umbrella import", args: "--quiet", skill: "lean-completeness-audit",
    what: "List the `.lean` modules of the QOU library that nothing imports. It does not measure build coverage, which the lakefile globs give." },
  { script: "lean-vacuity-axiom-audit", title: "Find vacuous Lean proofs and provable axioms", args: "folio --quiet --check-ledger", skill: "lean-proof-vacuity-audit",
    what: "Find Lean declarations that assume their conclusion, conclude a tautology or rest on an impossible premise. Candidates for the agent-checked criterion; exit 1 when the ledger lacks one. Naming the root keeps it from rewriting the committed report." },
  { script: "negative-voice-audience-audit", title: "Find internal discussion in paper prose", args: "--quiet", skill: "one-voice-audit",
    what: "Find agent-to-author discussion, audit notes and prose that does not address the chapter's reader, in every narrative block." },
  { script: "paper-commentary-audit", title: "Find audit commentary in paper prose", args: "--quiet", skill: "one-voice-audit",
    what: "Find formalisation bookkeeping, ledger remarks and session commentary in the paper's `.md` files." },
  { script: "prefixless-ref-audit", title: "Resolve references that have no kind prefix", skill: "content-validation",
    what: "Say for each reference without a kind prefix whether it is legitimate, breaks the convention or points at nothing." },
  { script: "qa-agent-entry", title: "Record an agent's QA verdict on a block", args: "--block <block.md> --criterion <id> --result <pass|fail|warn|n/a>", skill: "integration-audit",
    what: "Append one reviewer verdict to a block's QA record, with qou's Lean packages installed first so that the verdict carries the Lean hash. The one entry here that writes: the attestation it is given." },
  { script: "qa-content-audit", title: "Hold the content-QA counts to their baseline", args: "--ratchet", skill: "one-voice-audit",
    what: "Count agent-voiced titles, gaps stated in prose, off-vocabulary status words and the two other content criteria, and exit 1 when a count grows past the baseline." },
  { script: "qa-evidence-audit", title: "Find QA verdicts that cite no evidence", skill: "integration-audit",
    what: "Report agent `fail` and `warn` verdicts whose evidence field is empty." },
  { script: "qa-evidence-migrate", title: "Preview moving misfiled verdict reasons", skill: "integration-audit",
    what: "List the verdicts whose reason was filed under another key and would be copied into `evidence`. A dry run; `--apply` writes and is not declared." },
  { script: "qa-flag-preservation-audit", title: "Find QA flags cleared without a reason", skill: "integration-audit",
    what: "Find a `fail` or `warn` that a later `n/a` discarded only because the earlier verdict was distrusted. Exit 1 on a finding." },
  { script: "superseded-block-lean-audit", title: "Find Lean that still states a superseded form", skill: "proof-narrative-lean-equivalence",
    what: "Find blocks whose prose says it replaced an earlier formula while the Lean sibling may still state the old one. A lower bound: a silent correction is not seen." },
  { script: "trace-convention-audit", title: "Find trace values that name no convention", args: "--quiet", skill: "compute-audit",
    what: "Find quoted Markov-trace values, and comparisons between them, that do not name a convention from the trace-convention registry." },
  { script: "voice-leak-audit", title: "Find formalisation talk and names in prose", args: "--quiet", skill: "one-voice-audit",
    what: "Find the leak classes the commentary audit does not see: talk about Lean, Lean identifiers and people's names in the prose." },
  { script: "voice-leak-diff", title: "List the voice leaks a branch adds", args: "--base origin/main", skill: "one-voice-audit",
    what: "Compare the leak counts of the prose files a branch changes with the merge base. A warning for the merge queue, never a block." },
  { script: "voice-leak-ratchet", title: "Hold the voice-leak counts to their baseline", skill: "one-voice-audit",
    what: "Compare the live leak counts per file with the committed baseline, and exit 1 when one grows." },
  { script: "witness-substitution-audit", title: "Trace quoted numbers to a producer", skill: "witnessed-values",
    what: "Say for each number quoted in a block with a computation whether its witness, a citation or nothing accounts for it. Takes about two minutes on the whole paper." },
];

export function contentAuditTools(): ToolDefinition[] {
  return CONTENT_AUDITS.map((a) =>
    defineTool({
      id: `content-audit-${a.script}`,
      title: a.title,
      description: `${a.what} Source: \`folio/pipeline/${a.script}.ts\`.`,
      install: { none: true },
      invoke: { shell: `bun run --preload ./scripts/preload-registry.ts folio/pipeline/${a.script}.ts${a.args ? ` ${a.args}` : ""}` },
      io: { inputs: [], outputs: [] },
      satisfies: [a.skill],
      requires: { runtime: ["bun"], network: false },
    }),
  );
}

export function tools(baseUrl?: string): ToolDefinition[] {
  return [
    refreshPlanTool(baseUrl),
    leanRegenCheckTool(baseUrl),
    qouMassVendorSyncTool(),
    tsStringEscapesCheckTool(),
    referencesBibCheckTool(),
    ...bibTools(),
    ...contentAuditTools(),
    ...computeQaTools(),
    ...crateTools(baseUrl),
    ...producerTools(baseUrl),
  ];
}

function producerTools(baseUrl?: string): ToolDefinition[] {
  const B = baseUrl ?? "";
  const t = (n: Parameters<typeof toolTypeIri>[1]): string => toolTypeIri(B, n);
  const all = producers();
  const witnessSigCounts = new Map<string, number>();
  for (const p of all) {
    const sig = [...p.witnesses].sort().join("\0");
    witnessSigCounts.set(sig, (witnessSigCounts.get(sig) ?? 0) + 1);
  }
  return all.map((p) => {
    const sig = [...p.witnesses].sort().join("\0");
    const hasAlternative = (witnessSigCounts.get(sig) ?? 0) > 1;
    return defineTool({
      id: toolId(p.script),
      title: `Produce ${p.witnesses.length === 1 ? p.witnesses[0]!.replace(/^.*\//, "") : `${p.witnesses.length} witnesses`}`,
      description:
        `Run the computation \`${p.script}\`, which writes ${p.witnesses.map((w) => `\`${w}\``).join(", ")}. ` +
        `Wired from ${p.blocks.length} content block(s): ${p.blocks.map((b) => `\`${b}\``).join(", ")}. ` +
        "Declared from the block manifests by scripts/gen-producer-tools.ts; check that a run reproduces the committed witness with the platform's `witness-parity` Tool.",
      install: { none: true },
      invoke: { shell: `python3 -u ${p.script}` },
      io: {
        inputs: [],
        outputs: p.witnesses.map((w) => ({
          name: w.replace(/^.*\//, "").replace(/\.witness\.json$/, ""),
          schema: t("RepoPath"),
          description: `\`${w}\`, a computation-witness node.`,
        })),
      },
      satisfies: ["compute-integration-watcher"],
      ...(hasAlternative
        ? {
            selection: {
              when: `Refreshing or parity-checking \`${p.witnesses.join(", ")}\` via \`${p.script}\` (wired from ${p.blocks.map((b) => `\`${b}\``).join(", ")}).`,
              limits: "Writes to a shared witness path also referenced by a companion script; run only the approved producer for the target block.",
              cost: "Single Python producer run (`python3 -u`).",
            },
          }
        : {}),
      requires: { runtime: ["python3"], network: false },
      downstream: { output: p.witnesses[0]!, inputs: [p.script], judgedAt: "checkout" },
    });
  });
}
