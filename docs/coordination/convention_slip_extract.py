#!/usr/bin/env python3
"""Convention-slip extractor: find R1/R2 defects in the prose (bean qou-ip2a).

`convention_slip_validate.py` checks the identities listed by hand in
`convention-slip-registry.json`. This script reads the identities themselves out
of the math in `folio/**/*.md`: every equality chain `A = B = C` whose two
neighbouring sides both parse in the grammar below is an identity the corpus
asserts, and is checked exactly.

  R1  both sides are functions of q alone: they must be equal.
  R2  a side contains braid generators sigma_i: both sides must be equal in
      H_3(q), tested in the direct sum of its three irreducible representations,
      which is faithful for generic q.

GRAMMAR. Integers, q, h = q - q^-1, hbar_q = 1 - q^-1, quantum integers [n]_q,
sigma_i^{+-1}, sums, products, \\frac, powers (integer; half-integer on q). Any
other symbol makes a side unreadable and the pair is skipped: silence about an
equation is not a verdict on it. Generators must be sigma_0, sigma_1 or
sigma_1, sigma_2 or sigma_i, sigma_{i+1}.

Everything is evaluated in exact rational arithmetic at q = 4 and q = 9 (squares,
so q^{1/2} is rational). Unequal values at either point refute the identity. A
pair equal at both is reported as agreeing, not as proved.

CONDITIONS. `q = 1`, `1 + q^2 + q^4 = 0` and `sigma_i^2 = 1` choose a value of q;
they are not identities. A mismatch where one side is a bare number or a bare q
is counted as a condition and hidden unless --conditions is given.

A mismatch is a READ, not a defect: the text may take the equation as a
hypothesis, or use the one-sided [n]_q = 1 + q + ... + q^(n-1), which is marked
`one-sided`. Mismatches already read are listed in `convention-slip-reads.json`
by file and equation, with a verdict: `hypothesis` (the text assumes or refutes
it), `local-convention` (the block defines the symbol differently) or `defect`.
Only defects and mismatches nobody has read yet are printed and fail the run.

Usage:
    python3 docs/coordination/convention_slip_extract.py [PATH ...] [--conditions]
Exit: 0 nothing open; 1 a defect or an unread mismatch, listed.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from collections import Counter
from fractions import Fraction as F
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
READS = Path(__file__).with_name("convention-slip-reads.json")
ROOTS_OF_Q = (F(2), F(3))  # t with q = t^2
GREEK_SIGMA = r"\\sigma_(?:\{([^{}]+)\}|(\w))"

Matrix = tuple  # a direct sum of blocks, each a tuple of rows


class Unreadable(Exception):
    """The side uses a symbol outside the grammar."""


# --- H_3(q) as a direct sum of its irreducible representations ---------------

def scalar(c: F) -> Matrix:
    return (((c,),), ((c,),), ((c, F(0)), (F(0), c)))


def mat(op, a: Matrix, b: Matrix) -> Matrix:
    return tuple(tuple(tuple(op(x, y) for x, y in zip(r, s)) for r, s in zip(A, B)) for A, B in zip(a, b))


def mul(a: Matrix, b: Matrix) -> Matrix:
    return tuple(
        tuple(tuple(sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B))) for i in range(len(A)))
        for A, B in zip(a, b))


def generator(i: int, q: F) -> Matrix:
    """sigma_i (i = 0, 1): eigenvalues q and -1/q on trivial, sign, and the 2-dim block."""
    low = -1 / q
    block = ((low, F(1)), (F(0), q)) if i == 0 else ((q, F(0)), (F(1), low))
    return (((q,),), ((low,),), block)


# --- parser -------------------------------------------------------------------

# `h(q)`, `h(q^{-1})` and `\sigma_c(q)` are function values, not products.
TOKEN = re.compile(
    r"\s*(?:(?P<sigma>\\sigma_(?:\{[^{}]+\}|[^\Wq])(?!\s*\(q))|(?P<hbar>\\hbar_(?:q|\{q\}))|(?P<frac>\\[dt]?frac)"
    r"|(?P<times>\\cdot|\\times)|(?P<int>\d+)|(?P<sym>q(?![A-Za-z_])|h(?![A-Za-z_]|\s*\(q))|(?P<punct>[-+/^{}()\[\]_]))")
SPACING = re.compile(r"\\(?:,|;|!|:|quad|qquad|left|right|bigl?|bigr?|Bigl?|Bigr?|displaystyle)(?![A-Za-z])")


def tokens(src: str) -> list[tuple[str, str]]:
    src, out, pos = SPACING.sub(" ", src).strip(), [], 0
    while pos < len(src):
        m = TOKEN.match(src, pos)
        if not m or m.end() == pos:
            raise Unreadable(src[pos:pos + 12])
        out.append((m.lastgroup, m.group(m.lastgroup)))
        pos = m.end()
    return out


class Side:
    """One side of an equation, evaluated at q = t^2 while it is parsed."""

    def __init__(self, src: str, t: F, base: str | None, one_sided: bool = False):
        self.toks, self.i, self.t, self.q, self.base = tokens(src), 0, t, t * t, base
        self.one_sided = one_sided

    def peek(self) -> tuple[str, str]:
        return self.toks[self.i] if self.i < len(self.toks) else ("end", "")

    def take(self, value: str | None = None) -> str:
        kind, text = self.peek()
        if kind == "end" or (value is not None and text != value):
            raise Unreadable(f"expected {value or 'more'}, got {text or 'end'}")
        self.i += 1
        return text

    def value(self) -> Matrix:
        out = self.sum()
        if self.peek()[0] != "end":
            raise Unreadable(self.peek()[1])
        return out

    def sum(self) -> Matrix:
        sign = -1 if self.peek()[1] == "-" else 1
        if self.peek()[1] in ("-", "+"):
            self.take()
        out = mul(scalar(F(sign)), self.product())
        while self.peek()[1] in ("+", "-"):
            sign = 1 if self.take() == "+" else -1
            out = mat(lambda x, y, s=sign: x + s * y, out, self.product())
        return out

    def product(self) -> Matrix:
        out = self.power()
        while True:
            kind, text = self.peek()
            if text == "/":
                self.take()
                out = mul(out, self.inverse(self.power()))
            elif kind == "times":
                self.take()
                out = mul(out, self.power())
            elif kind in ("sigma", "hbar", "frac", "int", "sym") or text in ("(", "["):
                out = mul(out, self.power())
            else:
                return out

    def inverse(self, m: Matrix) -> Matrix:
        c = m[0][0][0]
        if m != scalar(c) or c == 0:
            raise Unreadable("division by a non-scalar")
        return scalar(1 / c)

    def power(self) -> Matrix:
        is_q = self.peek()[1] == "q"
        gen = self.peek()[1] if self.peek()[0] == "sigma" else None
        base = self.atom()
        if self.peek()[1] != "^":
            return base
        self.take()
        e = self.exponent()
        if is_q:
            if (2 * e).denominator != 1:
                raise Unreadable("exponent of q")
            return scalar(self.t ** int(2 * e))
        if e.denominator != 1:
            raise Unreadable("fractional power")
        if e < 0:
            # sigma^-1 = sigma - (q - q^-1); anything else must be a scalar.
            h = scalar(-(self.q - 1 / self.q))
            base = mat(lambda x, y: x + y, base, h) if gen else self.inverse(base)
        out = scalar(F(1))
        for _ in range(abs(int(e))):
            out = mul(out, base)
        return out

    def exponent(self) -> F:
        kind, text = self.peek()
        if kind == "int":
            # `q^12` typesets as q^1 followed by 2.
            if len(text) > 1:
                raise Unreadable("unbraced exponent")
            return F(int(self.take()))
        self.take("{")
        sign = -1 if self.peek()[1] == "-" else 1
        if sign < 0:
            self.take()
        if self.peek()[0] == "frac":
            self.take()
            num, den = self.braced_int(), self.braced_int()
        else:
            num, den = self.integer(), 1
            if self.peek()[1] == "/":
                self.take()
                den = self.integer()
        self.take("}")
        if den == 0:
            raise Unreadable("zero denominator")
        return F(sign * num, den)

    def integer(self) -> int:
        if self.peek()[0] != "int":
            raise Unreadable(f"integer expected, got {self.peek()[1]}")
        return int(self.take())

    def braced_int(self) -> int:
        self.take("{")
        n = self.integer()
        self.take("}")
        return n

    def group(self, close: str) -> Matrix:
        out = self.sum()
        self.take(close)
        return out

    def atom(self) -> Matrix:
        kind, text = self.peek()
        self.take()
        q = self.q
        if kind == "int":
            return scalar(F(int(text)))
        if kind == "hbar":
            return scalar(1 - 1 / q)
        if kind == "sym":
            return scalar(q if text == "q" else q - 1 / q)
        if kind == "sigma":
            return generator(self.strand(text), q)
        if kind == "frac":
            self.take("{")
            num = self.group("}")
            self.take("{")
            return mul(num, self.inverse(self.group("}")))
        if text == "(":
            return self.group(")")
        if text == "{":
            return self.group("}")
        if text == "[":
            n = self.integer()
            self.take("]")
            self.take("_")
            if self.peek()[1] == "{":
                self.take("{")
                self.take("q")
                self.take("}")
            else:
                self.take("q")
            powers = range(n) if self.one_sided else range(n - 1, -n, -2)
            return scalar(sum((q ** k for k in powers), F(0)))
        raise Unreadable(text)

    def strand(self, text: str) -> int:
        index = text[len(r"\sigma_"):].strip("{}").replace(" ", "")
        for offset, names in enumerate(((self.base,), (f"{self.base}+1", successor(self.base)))):
            if index in names:
                return offset
        raise Unreadable(text)


def successor(index: str | None) -> str | None:
    return str(int(index) + 1) if index and index.isdigit() else None


def base_strand(equation: str) -> str | None:
    """The lowest generator index named, so that at most two neighbours are read."""
    found = {(a or b).replace(" ", "") for a, b in re.findall(GREEK_SIGMA, equation)}
    numeric = sorted(int(x) for x in found if x.isdigit())
    if numeric:
        return str(numeric[0])
    letters = sorted(x for x in found if "+" not in x and "-" not in x)
    return letters[0] if letters else None


# --- reading the prose --------------------------------------------------------

MATH = re.compile(r"\$\$(.+?)\$\$|(?<![\\$])\$([^$]+?)\$", re.S)


def equations(text: str):
    """(line number, equation) for each math span, split at rows and commas."""
    for m in MATH.finditer(text):
        line = text.count("\n", 0, m.start()) + 1
        # An alignment mark sits at a relation or opens a row; any other & separates
        # matrix or table entries, stays in the text, and makes its side unreadable.
        body = re.sub(r"&\s*(?==)|(?<==)\s*&|(?<=\\\\)\s*&|^\s*&", " ",
                      re.sub(r"\\(?:begin|end)\{(?:aligned|align|split|gather|gathered)\*?\}", " ",
                             m.group(1) or m.group(2)))
        for part in re.split(r"\\\\|(?<!\\),|\\q?quad|\\text\{[^{}]*\}", body):
            part = re.sub(r"\\,|\\;", " ", part).strip().rstrip(".,;")
            if "=" in part and not re.search(r"\\(?:ne|neq|not)\b|[<>:]|\\(?:le|ge|approx|equiv)", part):
                yield line, part


def values(side: str, base: str | None, one_sided: bool = False) -> list[Matrix] | None:
    """The side at each root of q, or None when it is outside the grammar."""
    try:
        return [Side(side, t, base, one_sided).value() for t in ROOTS_OF_Q]
    except Unreadable:
        return None


def is_condition(side: str) -> bool:
    """A bare number or a bare q: an equation with it chooses q."""
    return not re.search(r"q|h|\\sigma", side) or side == "q"


def check(equation: str) -> tuple[int, list[tuple[str, str, str]]]:
    """(pairs read, [(tag, left, right)] that differ) for one equality chain."""
    base = base_strand(equation)
    sides = [s.strip() for s in equation.split("=")]
    exact = [values(s, base) for s in sides]
    read, bad = 0, []
    for a, b, va, vb in zip(sides, sides[1:], exact, exact[1:]):
        if va is None or vb is None:
            continue
        read += 1
        if va == vb:
            continue
        if is_condition(a) or is_condition(b):
            tag = "condition"
        elif values(a, base, True) == values(b, base, True):
            tag = "one-sided"
        else:
            tag = "R2" if r"\sigma" in a + b else "R1"
        bad.append((tag, a, b))
    return read, bad


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("paths", nargs="*", type=Path, default=[REPO / "folio"], help="files or directories")
    ap.add_argument("--conditions", action="store_true", help="also list equations that choose q")
    args = ap.parse_args()
    files = sorted(f for p in args.paths for f in (p.rglob("*.md") if p.is_dir() else [p]))
    verdicts = {(r["file"], r["left"], r["right"]): r["verdict"]
                for r in json.loads(READS.read_text(encoding="utf-8"))["reads"]}
    total, tags = 0, Counter()
    for f in files:
        name = f.resolve().relative_to(REPO) if f.resolve().is_relative_to(REPO) else f
        for line, equation in equations(f.read_text(encoding="utf-8")):
            n, bad = check(equation)
            total += n
            for tag, a, b in bad:
                if tag in ("R1", "R2"):
                    verdict = verdicts.get((str(name), a, b), "unread")
                    if verdict not in ("defect", "unread"):
                        tag = "read"
                    else:
                        tag = f"{tag} {verdict}"
                tags[tag] += 1
                if tag not in ("condition", "read", "one-sided") or (args.conditions and tag == "condition"):
                    print(f"{tag} {name}:{line}  {a}  =/=  {b}")
    still_open = sum(n for tag, n in tags.items() if tag.startswith(("R1", "R2")))
    print(f"convention-slip extract: {len(files)} files, {total} equalities checked, {still_open} open, "
          f"{tags['read']} read and cleared, {tags['one-sided']} one-sided, {tags['condition']} condition(s)")
    return 1 if still_open else 0


if __name__ == "__main__":
    sys.exit(main())
