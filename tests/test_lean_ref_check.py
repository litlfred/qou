"""lean-ref-check indexes universe-polymorphic and aliased declarations."""
from __future__ import annotations

import importlib.util
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("lean_ref_check", ROOT / "scripts/lean-ref-check.py")
lrc = importlib.util.module_from_spec(spec)
spec.loader.exec_module(lrc)


def names(line: str) -> str:
    m = lrc.DECL_RE.match(line)
    assert m, line
    return m.group(2).rstrip(".")


def test_universe_parameters_are_not_part_of_the_name():
    assert names("theorem foo_package.{u} :") == "foo_package"
    assert names("theorem foo_package.{u, v} {R : Type u}") == "foo_package"


def test_alias_is_a_declaration():
    assert names("alias prop_2_2_3 := PoissonAlgebra.skewedBracket_biderivation") == "prop_2_2_3"


def test_dotted_names_survive():
    assert names("theorem Foo.bar (x : R) :") == "Foo.bar"
