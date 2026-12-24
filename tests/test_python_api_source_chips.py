"""scripts/build-python-api-site.py: source-link chips on the Python API pages (#11069)."""
from __future__ import annotations

import ast
import importlib.util
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
_spec = importlib.util.spec_from_file_location("build_python_api_site", ROOT / "scripts" / "build-python-api-site.py")
bpa = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(bpa)

SRC = '''"""Module.

cite: jones1983
"""


# lean-ref: QOU.MathlibExt.MarkovBondRule.markovZ (computes)
def markov_z(q):
    return q


class Ring:
    def mul(self, a, b):
        """Product.

        defined-in: def:mass-identity
        """
        return a * b
'''


def test_tag_owner_is_innermost_item():
    tree = ast.parse(SRC)
    assert bpa.owner_of(tree, 3) == ""             # module docstring
    assert bpa.owner_of(tree, 7) == "markov_z"      # comment just above the def
    assert bpa.owner_of(tree, 16) == "Ring.mul"     # method docstring


def test_chips_land_under_module_title_and_item(tmp_path, monkeypatch):
    pkg = tmp_path / "src" / "demo"
    pkg.mkdir(parents=True)
    (pkg / "__init__.py").write_text("", encoding="utf-8")
    (pkg / "m.py").write_text(SRC, encoding="utf-8")
    out = tmp_path / "site"
    (out / "demo").mkdir(parents=True)
    page = out / "demo" / "m.html"
    page.write_text('<h1 class="modulename">demo.m</h1><section id="markov_z">x</section>'
                    '<section id="Ring.mul">y</section>', encoding="utf-8")
    monkeypatch.setattr(bpa, "ROOT", tmp_path)
    (tmp_path / "qou.json").write_text('{"repository": "o/r"}', encoding="utf-8")
    report = tmp_path / "lrc.json"
    report.write_text(json.dumps({"references": [
        {"kind": "cite", "where": "src/demo/m.py:3", "ref": "jones1983", "resolves": "bib", "target": "references.bib:1"},
        {"kind": "tag", "where": "src/demo/m.py:7", "ref": "qou:QOU.MathlibExt.MarkovBondRule.markovZ",
         "role": "computes", "resolves": "decl"},
        {"kind": "defined-in", "where": "src/demo/m.py:16", "ref": "def:mass-identity", "resolves": "missing"},
    ]}), encoding="utf-8")
    n = bpa.add_chips(out, [{"importRoot": "src"}], report, None)
    t = page.read_text(encoding="utf-8")
    assert n == 3
    assert t.index("jones1983") < t.index('<section id="markov_z">')
    assert '<section id="markov_z"><div class="fa-chips"' in t
    assert "fa-chip-unresolved" in t.split('<section id="Ring.mul">')[1]
