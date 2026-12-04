"""The public API of qou_substrate: `__all__` and `__version__` stay true.

Each module declares its public names in `__all__`, which is what
`from qou_substrate.<module> import *` exports and what the Python API pages
document. These tests fail when a public name is added to a module without
being listed, when a listed name no longer exists, and when `__version__`
drifts from pyproject.toml.
"""
from __future__ import annotations

import ast
import importlib
import inspect
import re
from pathlib import Path

import pytest

import qou_substrate

MODULES = ["codata", "constants", "divided_power", "divided_powers", "library", "precision", "witness"]
PYPROJECT = Path(__file__).resolve().parent.parent / "pyproject.toml"


def _top_level_names(body: list[ast.stmt], out: list[str]) -> None:
    """Names bound at module level, including inside top-level if/try blocks."""
    for node in body:
        if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
            out.append(node.name)
        elif isinstance(node, ast.Assign):
            for target in node.targets:
                out.extend(n.id for n in ast.walk(target) if isinstance(n, ast.Name))
        elif isinstance(node, ast.AnnAssign) and isinstance(node.target, ast.Name):
            out.append(node.target.id)
        elif isinstance(node, (ast.If, ast.Try)):
            _top_level_names(node.body, out)
            _top_level_names(getattr(node, "orelse", []) or [], out)
            for handler in getattr(node, "handlers", []):
                _top_level_names(handler.body, out)
            _top_level_names(getattr(node, "finalbody", []), out)


def _source_files(module) -> list[Path]:
    """The module's file, plus the private ``_<name>_*.py`` modules it re-exports.

    ``constants`` and ``witness`` are facades over private sibling modules
    (#11252, PR 4b); their public names must still be listed in the facade's
    ``__all__``.
    """
    path = Path(module.__file__)
    stem = module.__name__.rsplit(".", 1)[-1]
    return [path, *sorted(path.parent.glob(f"_{stem}_*.py"))]


def _public_defined(module) -> set[str]:
    names: list[str] = []
    for path in _source_files(module):
        _top_level_names(ast.parse(path.read_text(encoding="utf-8")).body, names)
    return {
        n for n in names
        if not n.startswith("_") and n in vars(module) and not inspect.ismodule(vars(module)[n])
    }


@pytest.mark.parametrize("name", MODULES)
def test_all_lists_exactly_the_public_names(name: str) -> None:
    module = importlib.import_module(f"qou_substrate.{name}")
    declared = list(module.__all__)
    assert len(declared) == len(set(declared)), f"{name}.__all__ has duplicates"
    missing = sorted(n for n in declared if not hasattr(module, n))
    assert not missing, f"{name}.__all__ lists names the module does not define: {missing}"
    unlisted = sorted(_public_defined(module) - set(declared))
    assert not unlisted, (
        f"{name} defines public names not in __all__: {unlisted}. "
        f"Add them to __all__ in qou_substrate/{name}.py, or rename them with a leading underscore if private."
    )


def test_version_matches_pyproject() -> None:
    m = re.search(r'^version\s*=\s*"([^"]+)"', PYPROJECT.read_text(encoding="utf-8"), re.M)
    assert m, "no version in pyproject.toml"
    assert qou_substrate.__version__ == m.group(1), (
        f"qou_substrate.__version__ is {qou_substrate.__version__}, pyproject.toml says {m.group(1)}: "
        "set __version__ in qou_substrate/__init__.py to match."
    )
