"""scripts/lean-ref-check.py: the source-link tag kinds and inherited coverage (#11069)."""
from __future__ import annotations

import importlib.util
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
_spec = importlib.util.spec_from_file_location("lean_ref_check", ROOT / "scripts" / "lean-ref-check.py")
lrc = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(lrc)


def test_bare_tag_lines_match_one_kind_per_line():
    m = lrc.SOURCE_TAG_RE.match
    assert m("//! cite: jones1983").groups() == ("cite", "jones1983")
    assert m("    /// defined-in: def:mass-identity").groups() == ("defined-in", "def:mass-identity")
    assert m("    data-ref: qou.library.codata-2022.electron-mass").group(1) == "data-ref"
    assert m("# satisfies: req:agent-workflow#qa-agent-owned").group(2) == "req:agent-workflow#qa-agent-owned"
    # Prose that merely contains a tag word is not a tag.
    assert m("/// the term: of a series converges") is None
    assert m("x = {'cite': 1}") is None


def test_rust_items_inherit_module_and_type_tags(tmp_path):
    f = tmp_path / "m.rs"
    f.write_text(
        "//! Module.\n//!\n//! cite: jones1983\n\n"
        "pub fn free() {}\n",
        encoding="utf-8",
    )
    assert [(n, own, inh) for n, _, own, inh in lrc.rust_items(f)] == [("free", False, True)]

    g = tmp_path / "t.rs"
    g.write_text(
        "/// A type.\n///\n/// term: adelic-base-ring\npub struct T;\n\n"
        "impl T {\n    pub fn method(&self) {}\n}\n\n"
        "pub fn loose() {}\n",
        encoding="utf-8",
    )
    got = {n: (own, inh) for n, _, own, inh in lrc.rust_items(g)}
    assert got == {"T": (True, False), "T::method": (False, True), "loose": (False, False)}


def test_python_items_respect_all_and_inherit(tmp_path):
    f = tmp_path / "p.py"
    f.write_text(
        '"""Module.\n\ncite: jones1983\n"""\n'
        "__all__ = ['a']\n"
        "def a():\n    pass\n"
        "def b():\n    pass\n",
        encoding="utf-8",
    )
    assert [(n, own, inh) for n, _, own, inh in lrc.python_items(f)] == [("a", False, True)]


def test_resolver_kinds():
    idx = lrc.SourceIndex({"def:x": "folio/x.ts"})
    assert idx.resolve("defined-in", "def:x") == ("resolved", "folio/x.ts")
    assert idx.resolve("defined-in", "def:nope")[0] == "missing"
    assert idx.resolve("cite", "jones1983")[0] == "resolved"
    assert idx.resolve("cite", "no-such-key-2999")[0] == "missing"
    assert idx.resolve("data-ref", "qou.library.no-such-entry.x")[0] == "missing"
    assert idx.resolve("data-ref", "not.a.ref")[0] == "missing"
    verdict, _ = idx.resolve("satisfies", "req:agent-workflow#qa-agent-owned")
    assert verdict in ("resolved", "unchecked")


def test_scene_refs_reads_only_scene_files(tmp_path):
    d = tmp_path / "schemas" / "s"
    d.mkdir(parents=True)
    (d / "a.json").write_text(
        '{"$schema": "qou-scene/v1", "objects": ['
        '{"id": "x", "kind": "path", "status": "Proved", "lean": "qou:QOU.A"},'
        '{"id": "y", "kind": "path", "status": "DrawnOnly", "note": "n"}]}',
        encoding="utf-8",
    )
    (d / "b.json").write_text('{"about": "qou-scene/v1", "objects": [{"lean": "qou:QOU.B"}]}', encoding="utf-8")
    (d / "c.json").write_text("not json, qou-scene/v1", encoding="utf-8")
    assert list(lrc.scene_refs(tmp_path)) == [
        {"kind": "scene", "where": "schemas/s/a.json#/objects/0", "ref": "qou:QOU.A"}
    ]
