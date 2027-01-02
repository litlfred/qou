#!/usr/bin/env python3
"""Glossary coverage QA: every mathematical term a paper uses has a glossary
entry, and every glossary entry links a Lean definition.

For each paper under folio/ that has content blocks, the check reads every
block's .md, finds the mathematical terms it uses, and classifies each one:

  linked     the term has a glossary entry whose definition links a Lean
             declaration (a qou `lean.ref`, or a Mathlib declaration recorded
             in the paper's glossary-lean-links.json);
  no-lean    the term has a glossary entry, but the entry links no Lean
             declaration;
  missing    the term has no glossary entry.

Model terms are the names of the paper's physical constructions (photon,
electron, proton, ...), listed under `modelTerms` in glossary-lean-links.json.
Owner, 2026-12-03: *"note by glossary rules, we need things like photon,
electron. etc to be defined in lean and index."* Each names, in `definedBy`,
the definition block that constructs it. A model term is

  linked        its definition block links a Lean declaration, is listed in
                the paper's index of definitions, and defines the word (the
                slug in `defines`, or the word in a `:defterm[...]`, whatever
                its slug);
  unregistered  the block is Lean-linked and indexed but does not define the
                word itself;
  not-indexed   the block links Lean but is missing from the index;
  no-lean       the block links no Lean declaration, or is not a definition;
  missing       no definition block constructs it.

A model term names a mathematical construction. Its definition states the
construction only; a physical claim about it is a reading, in a remark, and no
measured value enters the definition.

The term lexicon has two parts: the paper's own glossary (glossary.json, built
from every block's `defines`) and the standard terms in
folio/meqou-foundations/glossary-lean-links.json (commutative ring,
category, Hopf algebra, braid group, ...), each with the Mathlib declaration a
glossary entry for it should link. A term is found in prose, in `:refterm[...]`
and `:defterm[...]` directives, and outside math, code and link targets.

The check is advisory (owner ruling 2026-11-27: only the KG JSON-LD check
blocks publish). A block reads `pass` when every term it uses is linked, `warn`
when any is not, and `n/a` when it uses none. It never edits a block.

Usage:
  python3 scripts/glossary-coverage-qa.py              # write test/results/glossary-coverage/
  python3 scripts/glossary-coverage-qa.py --summary    # print the coverage numbers only
  python3 scripts/glossary-coverage-qa.py --report F   # also write a Markdown report to F
  python3 scripts/glossary-coverage-qa.py --block F.md # the terms one block uses (authoring)
"""
from __future__ import annotations

import argparse
import collections
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FOLIO = ROOT / "folio"
OUT = ROOT / "test" / "results" / "glossary-coverage"
DEFAULT_LINKS = (
    FOLIO / "meqou-foundations" / "glossary-lean-links.json"
    if (FOLIO / "meqou-foundations" / "glossary-lean-links.json").exists()
    else FOLIO / "quantum-observable-universe" / "glossary-lean-links.json"
)
CRITERION = "glossary-term-coverage"

DIRECTIVE = re.compile(r":(?:ref|def)term\[([^\]]*)\](?:\{#([^}]+)\})?")
STRIP = [
    re.compile(r"^---\n.*?\n---\n", re.S),        # front matter
    re.compile(r"```.*?```", re.S),                 # fenced code / tex
    re.compile(r"\$\$.*?\$\$", re.S),               # display math
    re.compile(r"\\\[.*?\\\]", re.S),
    re.compile(r"(?<!\\)\$[^$\n]+?(?<!\\)\$"),      # inline math
    re.compile(r"`[^`\n]*`"),                        # inline code
    re.compile(r"<!--.*?-->", re.S),
    re.compile(r"\]\([^)]*\)"),                     # link targets (keep the text)
    re.compile(r"\{#[^}]*\}"),
]


def slugify(s: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", s.lower()).strip("-")


def load_json(p: Path) -> dict:
    try:
        return json.loads(p.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError):
        return {}


class Lexicon:
    """Surface form -> slug, plus the glossary and Lean-link facts per slug."""

    def __init__(self, paper: Path, links_file: Path):
        g = load_json(paper / "glossary.json")
        self.glossary = {e["slug"]: e for e in g.get("entries", [])}
        self.label_info: dict[str, dict] = {}
        self.defined_in: dict[str, list[str]] = {}
        idx = next(iter(sorted(paper.rglob("definition-index.md"))), None)
        self.index_text = idx.read_text(encoding="utf-8", errors="replace") if idx else ""
        # glossary.json is a build output and can lag the blocks, so read every
        # block's `defines` too: the source of truth build-glossary.ts reads.
        for ts in paper.rglob("*.ts"):
            if "lean" in ts.relative_to(paper).parts[:1]:
                continue
            src = ts.read_text(encoding="utf-8", errors="replace")
            m = re.search(r"\bdefines:\s*\[([^\]]*)\]", src)
            lab = re.search(r'\blabel:\s*"([^"]+)"', src)
            ref = re.search(r'\blean:\s*\{\s*ref:\s*"([^"]+)"', src)
            kind = re.search(r"^export default (\w+)\(", src, re.M)
            if lab:
                self.label_info[lab.group(1)] = {
                    "kind": kind.group(1) if kind else None,
                    "lean": ref.group(1) if ref else None,
                    "defines": re.findall(r'"([^"]+)"', m.group(1)) if m else [],
                    # The words the block's .md marks with :defterm, whatever slug
                    # they carry: `:defterm[electron]{#electron-knot}` defines
                    # the word "electron".
                    "defterms": {x.lower() for x in re.findall(
                        r":defterm\[([^\]]*)\]", ts.with_suffix(".md").read_text(encoding="utf-8", errors="replace")
                        if ts.with_suffix(".md").exists() else "")},
                }
            if not m:
                continue
            for slug in re.findall(r'"([^"]+)"', m.group(1)):
                self.defined_in.setdefault(slug, []).append(lab.group(1) if lab else str(ts.relative_to(ROOT)))
                e = self.glossary.setdefault(slug, {"slug": slug})
                e.setdefault("block", lab.group(1) if lab else str(ts.relative_to(ROOT)))
                if ref and not e.get("lean"):
                    e["lean"] = ref.group(1)
        own = paper / "glossary-lean-links.json"
        lk = load_json(own if own.exists() else links_file)
        self.sources = lk.get("sources", {})
        self.links = lk.get("links", {})
        self.terms = {t["slug"]: t for t in lk.get("terms", [])}
        # Model terms name this paper's own constructions, so they come only
        # from the paper's own links file, never the shared default.
        self.model = {t["slug"]: t for t in lk.get("modelTerms", [])} if own.exists() else {}
        surf: dict[str, str] = {}
        for s in self.glossary:
            surf.setdefault(s.replace("-", " "), s)
        for t in [*self.terms.values(), *self.model.values()]:
            for form in [t["term"], *t.get("aliases", [])]:
                surf[form.lower()] = t["slug"]
        # Longest surface first, so "commutative ring" is matched before "ring".
        self.surfaces = sorted(surf.items(), key=lambda kv: -len(kv[0]))
        self.by_form = dict(self.surfaces)
        alt = "|".join(re.escape(f).replace(r"\ ", r"[\s-]+") for f, _ in self.surfaces)
        self.rx = re.compile(r"(?<![\w-])(" + alt + r")(?:s|es)?(?![\w-])", re.I)

    def model_block(self, slug: str) -> tuple[str | None, dict]:
        """The definition block a model term names, and what is known of it."""
        lab = (self.model.get(slug) or {}).get("definedBy")
        if not lab:
            e = self.glossary.get(slug) or {}
            lab = e.get("block") if str(e.get("block", "")).startswith("def:") else None
        return lab, (self.label_info.get(lab, {}) if lab else {})

    def lean(self, slug: str) -> tuple[str | None, str | None]:
        """(source, declaration) of the Lean link for a glossary slug, if any."""
        if slug in self.model:
            ref = self.model_block(slug)[1].get("lean")
            if ref:
                pkg, _, decl = ref.partition(":")
                return pkg, decl
            return None, None
        e = self.glossary.get(slug)
        if e and e.get("lean"):
            pkg, _, decl = e["lean"].partition(":")
            return pkg, decl
        link = self.links.get(slug) or {}
        if link.get("decl"):
            return link.get("source", "mathlib"), link["decl"]
        return None, None

    def status(self, slug: str) -> str:
        if slug in self.model:
            lab, info = self.model_block(slug)
            if not lab or not info:
                return "missing"
            if info.get("kind") != "definition" or not info.get("lean"):
                return "no-lean"
            if f"[{lab}]" not in self.index_text:
                return "not-indexed"
            t = self.model[slug]
            words = {w.lower() for w in [t["term"], *t.get("aliases", [])]}
            words |= {w + "s" for w in words}
            named = slug in info.get("defines", []) or bool(words & info.get("defterms", set()))
            return "linked" if named else "unregistered"
        if slug not in self.glossary:
            return "missing"
        return "linked" if self.lean(slug)[0] else "no-lean"

    def suggestion(self, slug: str) -> str | None:
        t = self.terms.get(slug)
        if t and t.get("mathlib"):
            return t["mathlib"]
        link = self.links.get(slug) or {}
        return link.get("decl")

    def doc_url(self, source: str, decl: str) -> str | None:
        src = self.sources.get(source) or {}
        tpl = src.get("docs")
        return tpl.replace("{decl}", decl) if tpl and "{decl}" in tpl else None


def terms_in(md: str, lex: Lexicon) -> collections.Counter:
    found: collections.Counter = collections.Counter()
    for m in DIRECTIVE.finditer(md):
        found[m.group(2) or slugify(m.group(1))] += 1
    text = DIRECTIVE.sub(" ", md)
    for rx in STRIP:
        text = rx.sub(" ", text)
    for m in lex.rx.finditer(text):
        slug = lex.by_form.get(re.sub(r"[\s-]+", " ", m.group(1).lower()))
        if slug:
            found[slug] += 1
    return found


def block_label(md: Path) -> str:
    ts = md.with_suffix(".ts")
    if ts.exists():
        m = re.search(r'\blabel:\s*"([^"]+)"', ts.read_text(encoding="utf-8", errors="replace"))
        if m:
            return m.group(1)
    return str(md.relative_to(ROOT))


def papers() -> list[Path]:
    return sorted(p for p in FOLIO.iterdir()
                  if p.is_dir() and (p / f"{p.name}.ts").exists())


def scan(paper: Path, lex: Lexicon) -> dict:
    blocks = {}
    for md in sorted(paper.rglob("*.md")):
        rel = md.relative_to(paper)
        if rel.parts[0] in ("lean", "latex", "computations") or not md.with_suffix(".ts").exists():
            continue
        found = terms_in(md.read_text(encoding="utf-8", errors="replace"), lex)
        rows = {s: {"count": n, "status": lex.status(s)} for s, n in sorted(found.items())}
        gaps = [s for s, r in rows.items() if r["status"] != "linked"]
        result = "n/a" if not rows else ("warn" if gaps else "pass")
        blocks[block_label(md)] = {"md": str(md.relative_to(ROOT)), "result": result,
                                   "terms": rows, "gaps": gaps}
    return blocks


LEAN_DECL = re.compile(
    r"^[ \t]*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*"
    r"(?:def|theorem|lemma|structure|class|abbrev|inductive|instance|opaque|axiom|alias)\s+([^\s:({\[]+)", re.M)
_lean_names: set[str] | None = None


def lean_names() -> set[str]:
    """Last component of every declaration in the repository's Lean sources."""
    global _lean_names
    if _lean_names is None:
        _lean_names = set()
        for f in (ROOT / "folio").rglob("*.lean"):
            if ".lake" in f.parts:
                continue
            # A lean.ref may name a module (QOU.Confinement.TLIsXXZChain): the file counts.
            _lean_names.add(f.stem)
            src = f.read_text(encoding="utf-8", errors="replace")
            for n in LEAN_DECL.findall(src):
                _lean_names.add(n.rstrip(".").split(".")[-1])  # `foo.{u}` -> foo
            # Structure and class fields (`  spectral_decomposition :`) are declarations too.
            _lean_names.update(re.findall(r"^[ \t]+([A-Za-z_][\w']*)\s*:", src, re.M))
    return _lean_names


def _word(label: str) -> str | None:
    """A :defterm label as a term: lower case, no trailing plural; None for a sentence."""
    w = re.sub(r"[\s\u2013\u2014-]+", " ", label.lower()).strip(" .,;:*")
    if not w or len(w.split()) > 5 or "$" in w:
        return None
    return w[:-1] if w.endswith("s") and not w.endswith("ss") else w


def drift(lex: Lexicon) -> list[dict]:
    """Definition drift: one term defined in several blocks, or a Lean link that has moved.

    Kinds:
      slug-defined-twice   one slug in the `defines` of more than one block
      word-defined-twice   one word marked :defterm in more than one block
      lean-ref-missing     a block's lean.ref names a declaration no Lean file declares
      two-lean-links       a slug has both a block lean.ref and a links-file decl, and they differ
    """
    out: list[dict] = []
    for slug, labs in sorted(lex.defined_in.items()):
        if len(set(labs)) > 1:
            out.append({"kind": "slug-defined-twice", "term": slug, "blocks": sorted(set(labs))})
    words: dict[str, set[str]] = {}
    for lab, info in lex.label_info.items():
        for d in info.get("defterms", ()):
            w = _word(d)
            if w:
                words.setdefault(w, set()).add(lab)
    for w, labs in sorted(words.items()):
        if len(labs) > 1:
            out.append({"kind": "word-defined-twice", "term": w, "blocks": sorted(labs)})
    names = lean_names()
    for lab, info in sorted(lex.label_info.items()):
        ref = info.get("lean")
        if ref and ":" in ref and ref.split(":", 1)[1].split(".")[-1] not in names:
            out.append({"kind": "lean-ref-missing", "term": ", ".join(info["defines"]) or lab,
                        "blocks": [lab], "decl": ref})
    for slug, l in sorted(lex.links.items()):
        decl = l.get("decl") if isinstance(l, dict) else None
        if not decl:
            continue
        e = lex.glossary.get(slug) or {}
        bref = e.get("lean")
        if bref and bref.split(":", 1)[-1] != decl:
            out.append({"kind": "two-lean-links", "term": slug, "blocks": [e.get("block", "?")],
                        "decl": f"block {bref}; links {l.get('source')}:{decl}"})
    return out


def summarise(paper: Path, lex: Lexicon, blocks: dict) -> dict:
    per_term: dict[str, dict] = {}
    for label, b in blocks.items():
        for s, r in b["terms"].items():
            t = per_term.setdefault(s, {"status": r["status"], "blocks": 0, "occurrences": 0})
            t["blocks"] += 1
            t["occurrences"] += r["count"]
    for s, t in per_term.items():
        src, decl = lex.lean(s)
        if decl:
            t["lean"] = {"source": src, "decl": decl}
            url = lex.doc_url(src, decl)
            if url:
                t["lean"]["url"] = url
        elif lex.suggestion(s):
            t["suggest_mathlib"] = lex.suggestion(s)
        if s in lex.terms:
            t["term"] = lex.terms[s]["term"]
    st = collections.Counter(t["status"] for t in per_term.values())
    model = {}
    for s, t in sorted(lex.model.items()):
        lab, _ = lex.model_block(s)
        used = per_term.get(s, {})
        model[s] = {"term": t["term"], "definedBy": lab, "status": lex.status(s),
                    "blocks": used.get("blocks", 0), "lean": "%s:%s" % lex.lean(s) if lex.lean(s)[0] else None}
    unlinked_entries = sorted(s for s in lex.glossary if not lex.lean(s)[0])
    res = collections.Counter(b["result"] for b in blocks.values())
    return {
        "paper": paper.name,
        "terms_found": len(per_term),
        "glossary_hits": st["linked"] + st["no-lean"],
        "lean_linked": st["linked"],
        "missing_from_glossary": st["missing"],
        "glossary_entries": len(lex.glossary),
        "glossary_entries_lean_linked": len(lex.glossary) - len(unlinked_entries),
        "glossary_entries_without_lean": unlinked_entries,
        "blocks_scanned": len(blocks),
        "counts": {"pass": res["pass"], "warn": res["warn"], "fail": 0, "unknown": 0},
        "n/a": res["n/a"],
        "model_terms": model,
        "drift": drift(lex),
        "terms": dict(sorted(per_term.items(), key=lambda kv: (-kv[1]["blocks"], kv[0]))),
    }


def report_md(summaries: list[dict], sha: str) -> str:
    out = [f"# Glossary coverage QA\n\nCommit `{sha[:12]}`. Advisory: a gap is a warning, never a publish block.\n"]
    for s in summaries:
        out.append(f"## {s['paper']}\n")
        out.append("| Measure | Count |\n|---|---:|")
        for k, v in (("Distinct terms found in prose", s["terms_found"]),
                     ("... with a glossary entry", s["glossary_hits"]),
                     ("... whose entry links Lean", s["lean_linked"]),
                     ("... with no glossary entry", s["missing_from_glossary"]),
                     ("Glossary entries", s["glossary_entries"]),
                     ("... linking a Lean declaration", s["glossary_entries_lean_linked"]),
                     ("Blocks scanned", s["blocks_scanned"]),
                     ("Blocks with every term linked (pass)", s["counts"]["pass"]),
                     ("Blocks with a gap (warn)", s["counts"]["warn"]),
                     ("Blocks using no listed term (n/a)", s["n/a"])):
            out.append(f"| {k} | {v} |")
        mt = s.get("model_terms") or {}
        if mt:
            out.append("\n### Model terms (physical names): defined in Lean and indexed\n\n"
                       "| Term | Blocks using it | Definition | Lean | Status |\n|---|---:|---|---|---|")
            for k, t in sorted(mt.items(), key=lambda kv: (kv[1]["status"] == "linked", -kv[1]["blocks"])):
                out.append(f"| {t['term']} | {t['blocks']} | {('`' + t['definedBy'] + '`') if t['definedBy'] else 'none'} | "
                           f"{('`' + t['lean'] + '`') if t['lean'] else 'none'} | {t['status']} |")
        miss = [(k, t) for k, t in s["terms"].items() if t["status"] == "missing" and k not in mt]
        if miss:
            out.append("\n### Terms with no glossary entry (most-used first)\n\n| Term | Blocks | Mathlib declaration to link |\n|---|---:|---|")
            for k, t in miss[:60]:
                out.append(f"| {t.get('term', k)} | {t['blocks']} | {('`' + t['suggest_mathlib'] + '`') if t.get('suggest_mathlib') else 'none in Mathlib: needs a qou definition'} |")
        dr = s.get("drift") or []
        if dr:
            kc = collections.Counter(d["kind"] for d in dr)
            out.append("\n### Definition drift\n\n" + ", ".join(f"{k}: {v}" for k, v in sorted(kc.items()))
                       + "\n\n| Kind | Term | Blocks | Lean |\n|---|---|---|---|")
            for d in dr:
                out.append(f"| {d['kind']} | {d['term']} | {', '.join('`' + b + '`' for b in d['blocks'])} | "
                           f"{('`' + d['decl'] + '`') if d.get('decl') else ''} |")
        nolean = s["glossary_entries_without_lean"]
        if nolean:
            out.append("\n### Glossary entries with no Lean link\n\n" + ", ".join(f"`{x}`" for x in nolean))
        out.append("")
    return "\n".join(out) + "\n"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--summary", action="store_true")
    ap.add_argument("--report", type=Path)
    ap.add_argument("--block", type=Path)
    ap.add_argument("--links", type=Path, default=DEFAULT_LINKS)
    a = ap.parse_args()
    if a.block:
        md = a.block.resolve()
        paper = next(p for p in papers() if p in md.parents)
        lex = Lexicon(paper, a.links)
        for s, n in sorted(terms_in(md.read_text(encoding="utf-8"), lex).items()):
            src, decl = lex.lean(s)
            hint = f"{src}:{decl}" if decl else (f"link Mathlib {lex.suggestion(s)}" if lex.suggestion(s) else "")
            print(f"{lex.status(s):8} {s:40} x{n}  {hint}")
        return 0
    sha = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True, text=True).stdout.strip()
    summaries, all_blocks = [], {}
    for paper in papers():
        lex = Lexicon(paper, a.links)
        blocks = scan(paper, lex)
        if not blocks:
            continue
        summaries.append(summarise(paper, lex, blocks))
        all_blocks.update(blocks)
    for s in summaries:
        print(f"{s['paper']}: {s['terms_found']} terms found, {s['glossary_hits']} in the glossary, "
              f"{s['lean_linked']} Lean-linked, {s['missing_from_glossary']} missing; glossary "
              f"{s['glossary_entries_lean_linked']}/{s['glossary_entries']} entries Lean-linked; "
              f"blocks pass {s['counts']['pass']}, warn {s['counts']['warn']}, n/a {s['n/a']}; "
              f"drift {len(s['drift'])}")
    if a.summary:
        return 0
    OUT.mkdir(parents=True, exist_ok=True)
    tot = collections.Counter()
    for s in summaries:
        tot.update(s["counts"])
    (OUT / "index.json").write_text(json.dumps({
        "$schema": "qou-glossary-coverage/v1", "criterion": CRITERION, "commit": sha,
        "advisory": True, "counts": {k: tot[k] for k in ("pass", "warn", "fail", "unknown")},
        "papers": summaries}, ensure_ascii=False, indent=1) + "\n")
    (OUT / "blocks.json").write_text(json.dumps({
        "$schema": "qou-glossary-coverage-blocks/v1", "commit": sha, "blocks": all_blocks},
        ensure_ascii=False, separators=(",", ":")) + "\n")
    if a.report:
        a.report.write_text(report_md(summaries, sha), encoding="utf-8")
    print(f"glossary-coverage: {len(all_blocks)} blocks -> {OUT.relative_to(ROOT)}/")
    return 0


if __name__ == "__main__":
    sys.exit(main())
