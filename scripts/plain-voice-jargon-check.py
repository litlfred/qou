#!/usr/bin/env python3
"""Plain-voice jargon-density check (skill: skills/local/plain-voice.md).

Input:  one or more content-block .md paths (default: every block whose .ts
        sibling carries the tag "plain-voice").
Output: findings on stdout, one per line, each naming the paragraph, the
        sentence, what is wrong and the fix; with --json, a list of
        {file, para, sentence, criterion, severity, message} objects.
Exit:   0 always unless --strict, then 1 when any finding is reported.

Criteria (all mechanical; the judgement of tone stays with the agent):
  plain-gloss       a jargon term (scripts/data/plain-voice-jargon.json) is used
                    for the first time without a plain explanation next to it
  plain-density     more than DENSITY unexplained jargon terms per 100 words
  plain-sentence    a sentence longer than MAXLEN words
  plain-symbol-lead a sentence that starts with a math symbol
Liquid {{ ... }} and $...$ math count as one word each; links count by their text.
"""
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
_DATA = json.loads((ROOT / "scripts/data/plain-voice-jargon.json").read_text())
TERMS = _DATA["terms"]
WAIVERS = _DATA.get("waivers", {})   # {repo-relative .md: [{term, reason}]}
MAXLEN, DENSITY = 35, 2.0
GLOSS = re.compile(r"^\W{0,3}(\(|:|—|–|,? (which|that is|meaning|i\.e\.)|, (a|an|the) )")


def normalise(text):
    text = re.sub(r"\{\{.*?\}\}", "N", text)
    text = re.sub(r"\$\$.*?\$\$", "M", text, flags=re.S)
    text = re.sub(r"\$[^$]*\$", "M", text)
    # A linked term is explained by its target block: mark it so it is skipped.
    return re.sub(r"\[([^\]]*)\]\([^)]*\)", lambda m: "\u00ab" + m.group(1) + "\u00bb", text)


def explained(s, start, end):
    """A first use counts as explained when the reader is given its meaning next to it."""
    if s.rfind("\u00ab", 0, start) > s.rfind("\u00bb", 0, start):
        return True                      # inside link text
    if s.rfind("(", 0, start) > s.rfind(")", 0, start):
        return True                      # inside a parenthesis: it is the gloss's name
    head = " ".join(s[end:].split()[:4])
    return bool(GLOSS.match(s[end:]) or re.search(r"[(:\u2014\u2013]", head)
                or re.match(r"^\W*\w*\W*\w*,", s[end:]))


def sentences(par):
    return [s for s in re.split(r"(?<=[.;!?])\s+(?=[A-Z*(])", par) if s.strip()]


def check(path):
    out, seen = [], set()
    rel = str(Path(path).resolve().relative_to(ROOT)) if str(Path(path).resolve()).startswith(str(ROOT)) else str(path)
    waived = {w["term"].lower() for w in WAIVERS.get(rel, [])}
    raw = Path(path).read_text()
    for pi, par in enumerate([p for p in raw.split("\n\n") if p.strip()], 1):
        plain = normalise(par)
        words = len(plain.split())
        unexplained = 0
        for si, s in enumerate(sentences(plain), 1):
            n = len(s.split())
            if n > MAXLEN:
                out.append((pi, si, "plain-sentence", "minor",
                            f"{n} words; split it so each sentence makes one point (limit {MAXLEN})."))
            if re.match(r"^\W*(\d+\.\s*)?M\b", s):
                out.append((pi, si, "plain-symbol-lead", "minor",
                            "starts with a symbol; open with a word that says what the symbol is."))
            low = s.lower()
            for t in TERMS:
                for m in re.finditer(r"\b" + re.escape(t.lower()) + r"\w*", low):
                    if t.lower() in seen:
                        break
                    seen.add(t.lower())
                    if explained(s, m.start(), m.end()) or t.lower() in waived:
                        continue
                    unexplained += 1
                    out.append((pi, si, "plain-gloss", "major",
                                f"'{t}' is used for the first time without a plain explanation; "
                                f"add a short gloss right after it, e.g. '{t} (…)', or say what it does first."))
        if words and 100.0 * unexplained / words > DENSITY:
            out.append((pi, 0, "plain-density", "major",
                        f"{unexplained} unexplained terms in {words} words "
                        f"({100.0 * unexplained / words:.1f} per 100, limit {DENSITY}); explain or cut some."))
    return [dict(file=str(path), para=p, sentence=s, criterion=c, severity=v, message=m)
            for p, s, c, v, m in out]


def tagged_blocks():
    for ts in (ROOT / "folio").rglob("*.ts"):
        if '"plain-voice"' in ts.read_text(errors="ignore"):
            md = ts.with_suffix(".md")
            if md.exists():
                yield md


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    paths = [Path(a) for a in args] or list(tagged_blocks())
    findings = [f for p in paths for f in check(p)]
    if "--json" in sys.argv:
        print(json.dumps(findings, indent=1))
    else:
        for f in findings:
            loc = f"para {f['para']}" + (f", sentence {f['sentence']}" if f["sentence"] else "")
            print(f"{f['file']}: {loc}: [{f['criterion']}/{f['severity']}] {f['message']}")
        print(f"{len(findings)} finding(s) in {len(paths)} block(s)")
    sys.exit(1 if "--strict" in sys.argv and findings else 0)


if __name__ == "__main__":
    main()
