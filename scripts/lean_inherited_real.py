#!/usr/bin/env python3
"""Is every ℝ in a standalone Lean file forced by a declaration it imports?

`check-sidecars.sh` reads one file at a time, so a file whose ℝ comes from an
imported ℝ-only declaration was told to "generalize to {R}/[Field R]". That edit
cannot be made in the file: the ring is fixed upstream (bean qou-9e7p).

A file counts as inherited only when EVERY declaration in it that mentions ℝ
also names an ℝ-typed declaration of a directly imported repository module, or a
local declaration already shown to inherit. One ℝ declaration that does not is
enough to keep the warning, so importing an ℝ file is never a blanket excuse.

This is a textual reading of names, not elaboration. "Inherited" says where the
ring is fixed; it does not say that the upstream ℝ is needed.

Usage:  scripts/lean_inherited_real.py FILE.lean
Exit 0 and one line per source (`<module>.lean: <names>`) when inherited;
exit 1 with the first declaration that does not inherit; exit 2 on a read error.
"""
from __future__ import annotations

import re
import sys
from dataclasses import dataclass
from pathlib import Path

DECL = re.compile(
    r"^[ \t]*(?:@\[[^\]]*\][ \t\n]*)*"
    r"(?:(?:private|protected|noncomputable|nonrec|scoped|local)[ \t]+)*"
    r"(theorem|lemma|def|abbrev|instance|structure|class|inductive|example|variable)\b"
    r"[ \t]*([A-Za-z_][\w.'₀-₉]*)?",
    re.M,
)
# A top-level command that ends the declaration before it.
BOUNDARY = re.compile(
    r"^(?:end|namespace|section|open|noncomputable section|set_option|attribute|"
    r"@\[|#\w+|local|scoped|notation|omit|include)\b.*$|^@\[",
    re.M,
)
IDENT = re.compile(r"[A-Za-z_][\w.'₀-₉]*")
REAL = re.compile(r"ℝ|\bReal\.")
BINDER = re.compile(r"[({⦃]([^(){}:⦃⦄]+):[^(){}⦃⦄]*ℝ[^(){}⦃⦄]*[)}⦄]")


@dataclass
class Decl:
    kind: str
    name: str  # last component; empty when anonymous
    signature: str
    text: str
    line: int


def strip_comments(src: str) -> str:
    """Blank out nested block comments and line comments, keeping newlines."""
    out, depth, i = [], 0, 0
    while i < len(src):
        two = src[i : i + 2]
        if two == "/-":
            depth, i = depth + 1, i + 2
        elif two == "-/" and depth:
            depth, i = depth - 1, i + 2
        elif depth:
            out.append("\n" if src[i] == "\n" else "")
            i += 1
        elif two == "--":
            end = src.find("\n", i)
            i = len(src) if end < 0 else end
        else:
            out.append(src[i])
            i += 1
    return "".join(out)


def signature(text: str) -> str:
    """The part of a declaration before its body: up to a top-level `:=` or `where`."""
    depth = 0
    for i, c in enumerate(text):
        if c in "([{⦃⟨":
            depth += 1
        elif c in ")]}⦄⟩":
            depth -= 1
        elif depth == 0 and (text.startswith(":=", i) or re.match(r"\bwhere\b", text[i:])):
            return text[:i]
    return text


def declarations(code: str) -> list[Decl]:
    starts = list(DECL.finditer(code))
    cuts = sorted([m.start() for m in starts] + [m.start() for m in BOUNDARY.finditer(code)])
    out = []
    for m in starts:
        end = next((c for c in cuts if c >= m.end()), len(code))
        text = code[m.start() : end]
        name = (m.group(2) or "") if m.group(1) not in ("variable", "example") else ""
        out.append(
            Decl(m.group(1), name.split(".")[-1], signature(text), text,
                 code.count("\n", 0, m.start(1)) + 1)
        )
    return out


def idents(text: str) -> set[str]:
    return {part for tok in IDENT.findall(text) for part in (tok, tok.split(".")[-1])}


def real_variables(decls: list[Decl]) -> set[str]:
    """Names bound to an ℝ type by a `variable` command anywhere in the file."""
    return {
        n
        for d in decls
        if d.kind == "variable"
        for b in BINDER.findall(d.text)
        for n in b.split()
    }


def real_typed(decls: list[Decl]) -> set[str]:
    """Named declarations whose type mentions ℝ, directly or by a variable.

    Lean adds a `variable` to a theorem only when the signature names it, and to a
    definition also when the body does.
    """
    bound = real_variables(decls)
    return {
        d.name
        for d in decls
        if len(d.name) > 2
        and (
            REAL.search(d.signature)
            or bound & idents(d.signature if d.kind in ("theorem", "lemma") else d.text)
        )
    }


def imported_files(path: Path, code: str) -> list[Path]:
    parts = path.resolve().parts
    if "lean" not in parts:
        return []
    root = Path(*parts[: parts.index("lean") + 1])
    mods = re.findall(r"^(?:public\s+)?import\s+(\S+)", code, re.M)
    found = [root / (m.replace(".", "/") + ".lean") for m in mods]
    return [f for f in found if f.is_file()]


def analyse(path: Path) -> tuple[bool, list[str]]:
    code = strip_comments(path.read_text(encoding="utf-8"))
    decls = declarations(code)
    source: dict[str, str] = {}
    for f in imported_files(path, code):
        for n in real_typed(declarations(strip_comments(f.read_text(encoding="utf-8")))):
            source.setdefault(n, f.name)
    # A name declared here as well shadows the import, so it proves nothing.
    for d in decls:
        source.pop(d.name, None)

    bound = real_variables(decls)
    used: dict[str, set[str]] = {}
    inherited: set[str] = set()
    pending = [
        d
        for d in decls
        if d.kind != "variable" and (REAL.search(d.text) or bound & idents(d.text))
    ]
    if not pending:
        return False, ["no declaration mentions ℝ"]
    while pending:
        rest = []
        for d in pending:
            names = idents(d.text) - {d.name}
            hits = names & source.keys()
            if not hits and not names & inherited:
                rest.append(d)
                continue
            for n in hits:
                used.setdefault(source[n], set()).add(n)
            if len(d.name) > 2:
                inherited.add(d.name)
        if len(rest) == len(pending):
            d = rest[0]
            return False, [f"line {d.line}: {d.kind} {d.name or '(anonymous)'} has its own ℝ"]
        pending = rest
    return True, [f"{f}: {', '.join(sorted(ns)[:4])}" for f, ns in sorted(used.items())]


def main(argv: list[str]) -> int:
    if len(argv) != 2:
        print(__doc__, file=sys.stderr)
        return 2
    try:
        ok, lines = analyse(Path(argv[1]))
    except (OSError, UnicodeDecodeError) as e:
        print(f"{argv[1]}: {e}", file=sys.stderr)
        return 2
    print("\n".join(lines))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
