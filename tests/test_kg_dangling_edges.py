"""scripts/kg-dangling-edges.py: what counts as a target of a `uses` edge."""
import importlib.util
import json
from pathlib import Path

_spec = importlib.util.spec_from_file_location(
    "kg_dangling_edges", Path(__file__).resolve().parents[1] / "scripts" / "kg-dangling-edges.py")
kde = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(kde)


def _folio(tmp_path: Path, uses: list[str]) -> Path:
    chapter = tmp_path / "folio" / "paper" / "intro"
    chapter.mkdir(parents=True)
    (chapter / "intro.ts").write_text(
        'export default { label: "chap:intro", sections: [{ label: "sec:opening" }] };')
    for name, edges in (("a", uses), ("b", [])):
        (chapter / f"{name}.jsonld").write_text(
            json.dumps({"@id": f"papers/paper/blocks/def-{name}", "uses": edges}))
    return tmp_path / "folio"


def test_block_chapter_and_section_targets_resolve(tmp_path):
    folio = _folio(tmp_path, [f"papers/paper/blocks/{s}" for s in ("def-b", "chap-intro", "sec-opening")])
    assert kde.dangling(folio) == (2, 3, [])


def test_a_retired_block_and_an_undeclared_section_dangle(tmp_path):
    gone = ["papers/paper/blocks/def-gone", "papers/paper/blocks/sec-gone"]
    _, _, bad = kde.dangling(_folio(tmp_path, gone))
    assert [t for _, t in bad] == gone


def test_a_section_of_another_paper_does_not_resolve(tmp_path):
    _, _, bad = kde.dangling(_folio(tmp_path, ["papers/other/blocks/sec-opening"]))
    assert len(bad) == 1
