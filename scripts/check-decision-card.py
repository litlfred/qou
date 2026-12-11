#!/usr/bin/env python3
"""Check and render an author decision card (schema decision-card/v1).

A decision card is one decision put to the paper's author or editor. The skill
is skills/local/author-decision-card.md; the schema is
schemas/decision-card/decision-card.schema.json.

    python3 scripts/check-decision-card.py CARD.json            # check only
    python3 scripts/check-decision-card.py CARD.json --prose    # print the prose mirror (Markdown)
    python3 scripts/check-decision-card.py CARD.json --card     # print the tap-card payload (JSON)
    python3 scripts/check-decision-card.py CARD.json --ask-the-person
                                                    # print the cat-harness ask-the-person input
    python3 scripts/check-decision-card.py --selftest

Exit 0 when the card passes, 1 when any error is found. Warnings never fail.

Beyond the JSON schema, the check enforces what a schema cannot:
  * every asset is a live https link; GitHub file links use a commit sha and
    stay under 150 characters (longer ones arrive broken in PR bodies);
  * plain text: no bare file paths, bean ids, block labels, PR numbers or code
    identifiers in the prose fields unless the glossary or an asset label
    names them (the link carries the name, the prose carries the meaning);
  * labels: Conditional needs conditionalOn links, Derived and Negative need
    evidence; exactly one recommended option; the default names an option or
    says nothing changes; an irreversible step never takes a default;
  * card limits: label <= 40 bytes, card line <= 200 bytes, judgement <= 200
    bytes, question about twelve words with no Markdown;
  * selection (owner, 2026-12-06): the card says which options exclude each
    other; mode "single" means all options are pairwise exclusive, mode
    "multi" needs at least one combinable pair and is posted multi-select;
    the default on silence takes one option only; backupOrder names only
    options that exist and are not the recommendation.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCHEMA = ROOT / "schemas/decision-card/decision-card.schema.json"
EXAMPLE = ROOT / "schemas/decision-card/examples/koide.json"
ASK_SCHEMA_CANDIDATES = [
    ROOT / "cat-harness/schemas/skills/ask-the-person/input.schema.json",
    ROOT / "folio-assistant/cat-harness/schemas/skills/ask-the-person/input.schema.json",
    ROOT.parent / "folio-assistant-lite/cat-harness/schemas/skills/ask-the-person/input.schema.json",
    ROOT.parent / "folio-assistant/cat-harness/schemas/skills/ask-the-person/input.schema.json",
]

TEXT_FIELDS_TOP = ["decides", "context", "question"]
TEXT_FIELDS_OPTION = ["means", "gains", "costs", "risks", "commitsTo", "cardLine"]

JARGON = [
    (re.compile(r"(?:~/|\.{0,2}/)?\b[\w.-]+(?:/[\w.-]+)+\.(?:lean|md|ts|py|json|tex|bpmn)\b"), "file path"),
    (re.compile(r"~/[\w./-]+"), "file path"),
    (re.compile(r"\bqou-[a-z0-9]{4}\b"), "bean id"),
    (re.compile(r"\b(?:def|prop|thm|lem|lemma|conj|rem|cor|prose|ex|alg):[a-z0-9][a-z0-9-]*"), "block label"),
    (re.compile(r"(?<![\w&])#\d{3,}\b"), "PR or issue number"),
    (re.compile(r"\b[a-z][a-z0-9]*(?:_[a-z0-9]+){2,}\b"), "code identifier"),
    (re.compile(r"\b(?:[A-Z][a-z0-9]+){3,}\b"), "code identifier"),
]
SHA_BLOB = re.compile(r"^https://github\.com/[^/]+/[^/]+/(?:blob|tree)/([^/]+)/")
DERIVED_WORDS = re.compile(r"\b(?:is|are) (?:derived|proved|forced)\b|\bproves that\b", re.I)


def load_json(path: Path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def schema_errors(card: dict, schema: dict) -> list[str]:
    try:
        import jsonschema
    except ImportError:
        return ["jsonschema is not installed (pip install jsonschema); schema not checked"]
    v = jsonschema.Draft7Validator(schema)
    return [f"schema: {'/'.join(map(str, e.path)) or '(top)'}: {e.message}"
            for e in sorted(v.iter_errors(card), key=lambda e: list(map(str, e.path)))]


def iter_assets(card: dict):
    br = card.get("blastRadius", {})
    yield from br.get("assets", [])
    for op in card.get("options", []):
        yield from op.get("conditionalOn", []) or []
        yield from op.get("assets", []) or []
    for c in card.get("claims", []):
        if c.get("evidence"):
            yield c["evidence"]
        yield from c.get("conditionalOn", []) or []
    if card.get("askedFrom"):
        yield card["askedFrom"]


def check(card: dict, schema: dict) -> tuple[list[str], list[str]]:
    errors = schema_errors(card, schema)
    warnings: list[str] = []
    if errors:
        return errors, warnings  # the rules below assume the shape

    opts = card["options"]
    letters = [o["letter"] for o in opts]
    if len(set(letters)) != len(letters):
        errors.append(f"options: letters repeat: {letters}")
    if letters != sorted(letters):
        errors.append(f"options: letters out of order: {letters}")
    rec = card["recommendation"]["option"]
    if rec not in letters:
        errors.append(f"recommendation: option {rec} does not exist")
    default = card["ifUnanswered"].get("option")
    if default is not None and default not in letters:
        errors.append(f"ifUnanswered: option {default} does not exist")
    if not card["reversible"] and default is not None:
        errors.append("ifUnanswered: the step cannot be undone, so silence must not take an option; "
                      "set option to null and say the work waits")

    sel = card["selection"]
    pairs = {frozenset((a, b)) for g in sel["exclusive"] for a in g for b in g if a != b}
    for g in sel["exclusive"]:
        for x in g:
            if x not in letters:
                errors.append(f"selection: exclusive group names option {x}, which does not exist")
    allpairs = {frozenset((a, b)) for a in letters for b in letters if a < b}
    if sel["mode"] == "single" and pairs != allpairs:
        errors.append("selection: mode single needs every pair of options to be exclusive; "
                      "list them in 'exclusive', or set mode multi")
    if sel["mode"] == "multi" and pairs >= allpairs:
        errors.append("selection: mode multi but every pair is exclusive; set mode single")
    for x in sel.get("backupOrder", []):
        if x not in letters:
            errors.append(f"selection: backupOrder names option {x}, which does not exist")

    for o in opts:
        tag = f"option {o['letter']}"
        if len(o["label"].encode()) > 40:
            errors.append(f"{tag}: label is {len(o['label'].encode())} bytes, card limit 40")
        if len(o["cardLine"].encode()) > 200:
            errors.append(f"{tag}: cardLine is {len(o['cardLine'].encode())} bytes, card limit 200")
        if o["status"] == "Conditional" and not o.get("conditionalOn"):
            errors.append(f"{tag}: status Conditional needs conditionalOn links (what it is conditional on)")
        if o["status"] != "Derived" and DERIVED_WORDS.search(o["cardLine"]):
            warnings.append(f"{tag}: card line says derived/proved but the option's status is {o['status']}")
    if len(card["recommendation"]["judgement"].encode()) > 200:
        errors.append("recommendation: judgement over 200 bytes")

    for i, c in enumerate(card["claims"]):
        tag = f"claim {i + 1}"
        if c["status"] in ("Derived", "Negative") and not c.get("evidence"):
            errors.append(f"{tag}: status {c['status']} needs an evidence link")
        if c["status"] == "Conditional" and not c.get("conditionalOn"):
            errors.append(f"{tag}: status Conditional needs conditionalOn links")
        if c["status"] != "Derived" and DERIVED_WORDS.search(c["text"]):
            warnings.append(f"{tag}: text says derived/proved but its status is {c['status']}")

    q = card["question"]
    if len(q.split()) > 15:
        warnings.append(f"question: {len(q.split())} words, aim for about twelve")
    if re.search(r"[*`$_\[\]]", q):
        errors.append("question: plain text only on the card (no Markdown or LaTeX)")

    for a in iter_assets(card):
        url = a["url"]
        m = SHA_BLOB.match(url)
        if m:
            if len(url) >= 150:
                errors.append(f"link '{a['label']}': {len(url)} characters; GitHub mangles links of 150 or more, use a short sha")
            if not re.fullmatch(r"[0-9a-f]{7,40}", m.group(1)):
                warnings.append(f"link '{a['label']}': points at branch '{m.group(1)}'; prefer a commit sha (branch links move)")

    allowed = " ".join(list(card["glossary"]) + [a["label"] for a in iter_assets(card)])
    fields = [(f, card[f]) for f in TEXT_FIELDS_TOP]
    fields += [("blastRadius.summary", card["blastRadius"]["summary"]),
               ("blastRadius.numbersMove", card["blastRadius"]["numbersMove"]),
               ("ifUnanswered.text", card["ifUnanswered"]["text"]),
               ("recommendation.judgement", card["recommendation"]["judgement"])]
    fields += [(f"option {o['letter']}.{f}", o[f]) for o in opts for f in TEXT_FIELDS_OPTION]
    fields += [(f"claim {i + 1}", c["text"]) for i, c in enumerate(card["claims"])]
    for name, text in fields:
        for rx, kind in JARGON:
            for m in rx.finditer(text):
                tok = m.group(0)
                if tok in allowed:
                    continue
                errors.append(f"{name}: {kind} '{tok}' in the prose; describe it in words and put the "
                              f"link in an asset, or gloss it in 'glossary'")
    if not re.search(r"judgement", card["recommendation"]["judgement"], re.I):
        warnings.append("recommendation: mark the judgement as yours, e.g. start with 'My judgement:'")
    return errors, warnings


def ordered(card: dict) -> list[dict]:
    rec = card["recommendation"]["option"]
    return sorted(card["options"], key=lambda o: (o["letter"] != rec, o["letter"]))


def link(a: dict) -> str:
    return f"[{a['label']}]({a['url']})"


def branch_command(card: dict) -> str | None:
    b = card.get("branch")
    if not b:
        return None
    cmd = f"reset; cd ~/space_cats/{b['repo']} && git fetch && git switch {b['name']} && git pull"
    if b.get("then"):
        cmd += f" && {b['then']}"
    return cmd


def render_prose(card: dict) -> str:
    rec = card["recommendation"]["option"]
    default = card["ifUnanswered"].get("option")
    by = {o["letter"]: o for o in card["options"]}
    out = [f"### Decision: {card['title']}", "",
           f"**What is being decided.** {card['decides']}", "",
           f"**Context.** {card['context']}", "",
           f"**Blast radius.** {card['blastRadius']['summary']}"]
    for a in card["blastRadius"]["assets"]:
        out.append(f"- {link(a)}" + (f": {a['what']}" if a.get("what") else ""))
    sel = card["selection"]
    if sel["mode"] == "multi":
        out += ["", "**Selection: multi-select.** Tap every option you want. "
                + sel["text"] + " After you answer, the sibling does your picks, then tries the remaining "
                "options that your picks do not exclude as backups, in order "
                + ", ".join(sel.get("backupOrder") or [o["letter"] for o in ordered(card)])
                + ", and reports each result. Say so if you want a backup left out."]
    else:
        out += ["", "**Selection: pick one.** " + sel["text"] + " No backups are tried."]
    out += ["", f"**Numbers that move.** {card['blastRadius']['numbersMove']}", "",
            f"**Default if unanswered.** "
            + (f"Option {default} ({by[default]['label']}). " if default else "")
            + card["ifUnanswered"]["text"]
            + ("" if card["reversible"] else " This step cannot be undone, so nothing happens without your answer."),
            "",
            f"**Recommendation.** Option {rec} ({by[rec]['label']}). {card['recommendation']['judgement']}", ""]
    for o in ordered(card):
        marks = []
        if o["letter"] == rec:
            marks.append("Recommended")
        if o["letter"] == default:
            marks.append("default")
        head = f"**Option {o['letter']}: {o['label']}**" + (f" ({', '.join(marks)})" if marks else "")
        out += [head, "",
                f"- **What it means:** {o['means']}",
                f"- **What it gains:** {o['gains']}",
                f"- **What it costs:** {o['costs']}",
                f"- **What it risks:** {o['risks']}",
                f"- **What it commits to:** {o['commitsTo']}",
                f"- **Status afterwards:** {o['status']}"
                + (" on " + ", ".join(link(a) for a in o["conditionalOn"]) if o.get("conditionalOn") else "")]
        for a in o.get("assets", []) or []:
            out.append(f"- {link(a)}" + (f": {a['what']}" if a.get("what") else ""))
        out.append("")
    if card["claims"]:
        out += ["**What the card relies on.**", "", "| Statement | Status | Link |", "|---|---|---|"]
        for c in card["claims"]:
            refs = [c["evidence"]] if c.get("evidence") else []
            refs += c.get("conditionalOn", []) or []
            out.append(f"| {c['text']} | {c['status']} | {'; '.join(link(a) for a in refs) or 'none'} |")
        out.append("")
    if card["glossary"]:
        out += ["**Terms.**", ""] + [f"- **{k}**: {v}" for k, v in card["glossary"].items()] + [""]
    cmd = branch_command(card)
    if cmd:
        out += ["**To look at it:**", "", f"`{cmd}`", ""]
    if card.get("askedFrom"):
        out += [f"Asked from {link(card['askedFrom'])}.", ""]
    if card["othersPending"]:
        out += [f"{card['othersPending']} other decision(s) are waiting after this one.", ""]
    out.append(f"**Question:** {card['question']}")
    return "\n".join(out)


def render_card(card: dict) -> dict:
    default = card["ifUnanswered"].get("option")
    options = []
    for o in ordered(card):
        label, line = o["label"], o["cardLine"]
        if o["letter"] == default:
            if len((label + " (default)").encode()) <= 40:
                label += " (default)"
            elif len((line + " Default if no answer.").encode()) <= 200:
                line += " Default if no answer."
        options.append({"label": label, "consequence": line})
    sel = card["selection"]
    return {"question": card["question"], "options": options, "recommended": 0,
            "reason": card["recommendation"]["judgement"],
            "multiSelect": sel["mode"] == "multi",
            "exclusive": sel["exclusive"]}


def render_ask_the_person(card: dict) -> dict:
    ctx = card["context"] + " Touches: " + "; ".join(
        f"{a['label']} ({a['url']})" for a in card["blastRadius"]["assets"]) + "."
    rev = "Can be undone." if card["reversible"] else "Cannot be undone."
    return {
        "decides": card["decides"],
        "context": ctx,
        "glossary": card["glossary"],
        "options": [{"letter": o["letter"], "label": o["label"], "does": o["means"], "pro": o["gains"],
                     "con": o["costs"] + " Risk: " + o["risks"], "downstream": o["commitsTo"],
                     "reversibility": o.get("reversibility") or rev} for o in card["options"]],
        "recommends": card["recommendation"]["option"],
        "because": card["recommendation"]["judgement"],
        "ifSilent": card["ifUnanswered"]["text"],
        "question": card["question"],
        "othersPending": card["othersPending"],
        "reversible": card["reversible"],
    }


def check_ask_the_person(card: dict) -> list[str]:
    for p in ASK_SCHEMA_CANDIDATES:
        if p.exists():
            errs = schema_errors(render_ask_the_person(card), load_json(p))
            return [f"ask-the-person {e}" for e in errs]
    return []


def selftest() -> int:
    schema = load_json(SCHEMA)
    good = load_json(EXAMPLE)
    errs, _ = check(good, schema)
    errs += check_ask_the_person(good)
    ok = not errs
    print(("PASS" if ok else "FAIL") + f" worked example passes ({len(errs)} errors)")
    for e in errs:
        print("   ", e)
    bad = json.loads(json.dumps(good))
    bad["context"] += " See docs/audits/foo.md and bean qou-ab12 and conj:koide-thing."
    bad["options"][0]["conditionalOn"] = []
    bad["claims"][0].pop("evidence")
    bad["reversible"] = False
    errs_b, _ = check(bad, schema)
    want = ["file path", "bean id", "block label", "needs conditionalOn", "needs an evidence link",
            "cannot be undone"]
    missed = [w for w in want if not any(w in e for e in errs_b)]
    print(("PASS" if not missed else "FAIL") + f" broken card caught ({len(errs_b)} errors; missed: {missed or 'none'})")
    nodefault = json.loads(json.dumps(good))
    del nodefault["ifUnanswered"]
    errs_c, _ = check(nodefault, schema)
    caught = any("ifUnanswered" in e for e in errs_c)
    badsel = json.loads(json.dumps(good))
    badsel["selection"]["mode"] = "single"
    errs_s, _ = check(badsel, schema)
    print(("PASS" if any("mode single" in e for e in errs_s) else "FAIL") + " single with combinable options is caught")
    nosel = json.loads(json.dumps(good))
    del nosel["selection"]
    errs_n, _ = check(nosel, schema)
    print(("PASS" if any("selection" in e for e in errs_n) else "FAIL") + " missing selection is a schema error")
    print(("PASS" if caught else "FAIL") + " missing default is a schema error")
    return 0 if ok and not missed and caught else 1


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("card", nargs="?", type=Path)
    ap.add_argument("--prose", action="store_true")
    ap.add_argument("--card", dest="as_card", action="store_true")
    ap.add_argument("--ask-the-person", action="store_true")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    if not a.card:
        ap.error("give a card file, or --selftest")
    card = load_json(a.card)
    errors, warnings = check(card, load_json(SCHEMA))
    if not errors:
        errors += check_ask_the_person(card)
    for w in warnings:
        print(f"warning: {w}", file=sys.stderr)
    for e in errors:
        print(f"error: {e}", file=sys.stderr)
    if errors:
        print(f"{a.card}: {len(errors)} error(s)", file=sys.stderr)
        return 1
    if a.prose:
        print(render_prose(card))
    elif a.as_card:
        print(json.dumps(render_card(card), indent=2, ensure_ascii=False))
    elif a.ask_the_person:
        print(json.dumps(render_ask_the_person(card), indent=2, ensure_ascii=False))
    else:
        print(f"{a.card}: ok ({len(warnings)} warning(s))")
    return 0


if __name__ == "__main__":
    sys.exit(main())
