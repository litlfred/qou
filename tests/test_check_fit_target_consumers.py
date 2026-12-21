"""check-fit-target-consumers refuses a production read of a fitted witness, directly or one step removed (bean qou-cuur item c)."""
import importlib.util
import json
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "scripts" / "check-fit-target-consumers.py"


def _load(root: Path):
    spec = importlib.util.spec_from_file_location("cftc", SCRIPT)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    m.ROOT, m.COMP, m.REGISTRY = root, root / "computations", root / "computations" / "fit-targets.json"
    return m


def _tree(tmp_path: Path, production_src: str, registry: bool = True, field: bool = False) -> Path:
    c = tmp_path / "computations"
    c.mkdir()
    fit = {"scriptFile": "fit_probe.py"}
    if field:
        fit["fitTarget"] = "inverted CODATA"
    (c / "fit-probe.witness.json").write_text(json.dumps(fit))
    (c / "fit_probe.py").write_text("# writes fit-probe.witness.json\n")
    (c / "reader.py").write_text('d = open("fit-probe.witness.json").read()\n')
    (c / "reader.witness.json").write_text(json.dumps({"scriptFile": "reader.py"}))
    (c / "canonical_mass.py").write_text(production_src)
    if registry:
        (c / "fit-targets.json").write_text(json.dumps(
            {"witnesses": {"computations/fit-probe.witness.json": {"fitTarget": "inverted CODATA"}}}))
    return tmp_path


def _run(m, monkeypatch, *args):
    monkeypatch.setattr("sys.argv", ["x", *args])
    return m.main()


def test_direct_read_is_refused(tmp_path, monkeypatch):
    m = _load(_tree(tmp_path, 'w = "fit-probe.witness.json"\n'))
    assert _run(m, monkeypatch) == 1


def test_read_of_a_tainted_reader_is_refused(tmp_path, monkeypatch):
    m = _load(_tree(tmp_path, 'w = "reader.witness.json"\n'))
    assert _run(m, monkeypatch) == 1


def test_field_marks_without_registry(tmp_path, monkeypatch):
    m = _load(_tree(tmp_path, 'w = "fit-probe.witness.json"\n', registry=False, field=True))
    assert _run(m, monkeypatch) == 1


def test_clean_production_passes(tmp_path, monkeypatch):
    m = _load(_tree(tmp_path, 'w = "other.witness.json"\n'))
    assert _run(m, monkeypatch) == 0


def test_similar_name_is_not_a_match(tmp_path, monkeypatch):
    m = _load(_tree(tmp_path, 'w = "my-fit-probe.witness.json"\n'))
    assert _run(m, monkeypatch) == 0
