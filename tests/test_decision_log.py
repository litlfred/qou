"""Every decision record validates against decision-record/1.0.0 and the supersede/duplicate links resolve."""
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def test_decision_log_records_validate():
    r = subprocess.run([sys.executable, str(ROOT / "scripts/decision-log/build_index.py"), "--check"],
                       capture_output=True, text=True)
    assert r.returncode == 0, r.stdout[-4000:] + r.stderr


def test_named_choices_register_renders_from_records():
    r = subprocess.run([sys.executable, str(ROOT / "scripts/decision-log/render_named_choices.py"), "--check"],
                       capture_output=True, text=True)
    assert r.returncode == 0, r.stdout + r.stderr
