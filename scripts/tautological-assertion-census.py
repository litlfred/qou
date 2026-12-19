"""Exact count of tautological witness assertions: computed and expected are
the SAME expression, so the assertion holds by construction.

Test fixtures are counted **separately**, not silently dropped. A file like
`tools/qou-substrate/tests/test_declared_tolerance_literal.py` exists to feed
`computed="1", expected="1"` to the code under test — there the shape is the
point, and `drain-tautological-assertions.py` already refuses to rewrite it
(its `EXCLUDE`, learned by mangling that file). Folding them into one headline
made the corpus figure overstate the backlog by whatever the fixtures happen
to hold; reporting both keeps the number meaning what it says without hiding
anything.

    python3 scripts/tautological-assertion-census.py [--json PATH]
    python3 scripts/tautological-assertion-census.py --max N   # ratchet: exit 1 above N
    python3 scripts/tautological-assertion-census.py --self-test

RATCHET (bean qou-26f2). The 2026-08-30 drain took the count to 0, and with
nothing gating it the shape grew back: 38 on main bef0c2941d (2026-12-14).
`scripts/precision-gates.sh` now runs this with `--max`, at the count measured
on main, so a NEW tautological assertion fails the preflight. Drain one, lower
`--max` there in the same commit; the bound only falls.
"""
import argparse
import ast
import json
import pathlib
import warnings

# ast.parse re-reports every producer's invalid string escapes as a
# SyntaxWarning; they are not this audit's finding and they buried its count.
warnings.simplefilter("ignore", SyntaxWarning)

# Same exclusion as `drain-tautological-assertions.py`, deliberately kept
# identical: a site the drain will never rewrite should not sit in the count
# that the drain's progress is measured against.
EXCLUDE = ("/tests/", "/test_", "conftest", "/fixtures/")


def is_fixture(path: str) -> bool:
    p = path.replace("\\", "/")
    return any(tok in p for tok in EXCLUDE)


def tautological_calls(tree: ast.AST) -> tuple[int, list[tuple[int, str]]]:
    """(add_assertion calls, [(line, expr)] whose computed and expected are the
    same expression)."""
    total, hits = 0, []
    for node in ast.walk(tree):
        if not isinstance(node, ast.Call):
            continue
        fn = node.func
        name = (fn.attr if isinstance(fn, ast.Attribute)
                else (fn.id if isinstance(fn, ast.Name) else None))
        if name != "add_assertion":
            continue
        total += 1
        kw = {k.arg: k.value for k in node.keywords if k.arg}
        c, e = kw.get("computed"), kw.get("expected")
        if c is None or e is None:
            # positional form — compare 2nd and 3rd positional args
            if len(node.args) >= 3:
                c, e = node.args[1], node.args[2]
            else:
                continue
        if ast.dump(c) == ast.dump(e):
            hits.append((node.lineno, ast.unparse(c)[:60]))
    return total, hits


def self_test() -> int:
    """The detector fires on both call forms and stays quiet on a real check."""
    cases = [
        ('w.add_assertion("a", computed=x, expected=x)', 1),
        ('w.add_assertion("a", x, x)', 1),
        ('add_assertion("a", computed=f(q), expected=f(q))', 1),
        ('w.add_assertion("a", computed=x, expected=y)', 0),
        ('w.add_assertion("a", x, y)', 0),
        ('w.other("a", computed=x, expected=x)', 0),
    ]
    bad = 0
    for src, want in cases:
        got = len(tautological_calls(ast.parse(src))[1])
        ok = got == want
        bad += not ok
        print(f"  {'ok ' if ok else 'BAD'} {got} (want {want})  {src}")
    print(f"self-test: {len(cases) - bad}/{len(cases)}")
    return 1 if bad else 0


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--json", metavar="PATH",
                    help="also write the full site list here")
    ap.add_argument("--max", type=int, metavar="N",
                    help="ratchet: exit 1 when more than N non-fixture "
                         "tautological assertions are found")
    ap.add_argument("--self-test", "--selftest", dest="self_test",
                    action="store_true", help="run the detector's self-test")
    args = ap.parse_args()
    if args.self_test:
        return self_test()

    roots = [pathlib.Path("computations"), pathlib.Path("scripts"),
             pathlib.Path("tools")]
    files, parsed, failed = [], 0, 0
    for r in roots:
        if r.exists():
            files += list(r.rglob("*.py"))

    taut, fixture_taut, total_calls, by_file = [], [], 0, {}
    for p in files:
        if ("_deprecated" in p.parts or "fsh-guts" in p.parts):
            continue
        try:
            tree = ast.parse(p.read_text(encoding="utf-8", errors="replace"))
            parsed += 1
        except Exception:
            failed += 1
            continue
        n, hits = tautological_calls(tree)
        total_calls += n
        for lineno, expr in hits:
            site = (str(p), lineno, expr)
            if is_fixture(str(p)):
                fixture_taut.append(site)
            else:
                taut.append(site)
                by_file[str(p)] = by_file.get(str(p), 0) + 1

    print(f"files parsed {parsed} (unparseable {failed}); "
          f"add_assertion calls {total_calls}")
    print(f"TAUTOLOGICAL: {len(taut)}  "
          f"({100 * len(taut) / max(total_calls, 1):.1f}% of all assertions)")
    print(f"across {len(by_file)} files")
    print(f"  (+ {len(fixture_taut)} in test fixtures, excluded — the shape is "
          f"deliberate there and the drain tool will not rewrite them)\n")
    print("top files:")
    for f, n in sorted(by_file.items(), key=lambda x: -x[1])[:10]:
        print(f"  {n:3d}  {f}")

    if args.json:
        pathlib.Path(args.json).write_text(json.dumps(
            {"taut": taut, "fixture_taut": fixture_taut,
             "total": total_calls}, indent=2))
    if args.max is not None and len(taut) > args.max:
        print(f"\nRATCHET RED: {len(taut)} tautological assertions, bound "
              f"{args.max}. A new one landed; make its computed and expected "
              f"independent (bean qou-26f2).")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
