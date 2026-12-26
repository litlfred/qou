"""scripts/lean_inherited_real.py: an ℝ is inherited only if an imported declaration fixes it."""
import subprocess
import sys
from pathlib import Path

SCRIPT = Path(__file__).resolve().parent.parent / "scripts/lean_inherited_real.py"

UPSTREAM = """import Mathlib
namespace Up
/-- Not about ℝ. -/
theorem generic_fact (n : ℕ) : n = n := rfl
def realOnly (q : ℝ) : ℝ := q
variable (t : ℝ)
def byVariable : Prop := t = t
end Up
"""


def run(tmp_path, body, upstream=UPSTREAM):
    root = tmp_path / "lean"
    root.mkdir()
    (root / "Up.lean").write_text(upstream, encoding="utf-8")
    f = root / "Down.lean"
    f.write_text("import Up\nnamespace Down\n" + body + "\nend Down\n", encoding="utf-8")
    return subprocess.run([sys.executable, str(SCRIPT), str(f)], capture_output=True, text=True)


def test_real_from_import_is_inherited(tmp_path):
    r = run(tmp_path, "theorem a (q : ℝ) : realOnly q = q := rfl")
    assert r.returncode == 0, r.stdout
    assert r.stdout.strip() == "Up.lean: realOnly"


def test_upstream_variable_counts(tmp_path):
    assert run(tmp_path, "theorem a (q : ℝ) : byVariable q := rfl").returncode == 0


def test_inheritance_passes_through_local_declarations(tmp_path):
    body = "def twice (q : ℝ) := realOnly (realOnly q)\ntheorem b (q : ℝ) : twice q = q := rfl"
    assert run(tmp_path, body).returncode == 0


def test_one_own_real_keeps_the_warning(tmp_path):
    body = "theorem a (q : ℝ) : realOnly q = q := rfl\ntheorem own (q : ℝ) : q + 0 = q := by ring"
    r = run(tmp_path, body)
    assert r.returncode == 1
    assert "own" in r.stdout


def test_importing_without_using_does_not_excuse(tmp_path):
    assert run(tmp_path, "theorem own (q : ℝ) : q = q := rfl").returncode == 1


def test_generic_upstream_name_does_not_excuse(tmp_path):
    assert run(tmp_path, "theorem own (q : ℝ) : generic_fact 0 = rfl := rfl").returncode == 1


def test_name_in_a_comment_does_not_excuse(tmp_path):
    assert run(tmp_path, "/-- like realOnly -/\ntheorem own (q : ℝ) : q = q := rfl").returncode == 1


def test_local_variable_real_is_seen(tmp_path):
    body = "variable (s : ℝ)\ntheorem a : realOnly s = s := rfl\ntheorem own : s = s := rfl"
    r = run(tmp_path, body)
    assert r.returncode == 1
    assert "own" in r.stdout


def test_shadowed_name_does_not_excuse(tmp_path):
    body = "def realOnly (q : ℝ) := q\ntheorem a (q : ℝ) : realOnly q = q := rfl"
    assert run(tmp_path, body).returncode == 1
