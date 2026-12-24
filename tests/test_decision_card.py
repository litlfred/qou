"""The decision-card checker accepts the worked example and catches a broken card."""
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def test_decision_card_selftest():
    r = subprocess.run([sys.executable, str(ROOT / "scripts/check-decision-card.py"), "--selftest"],
                       capture_output=True, text=True)
    assert r.returncode == 0, r.stdout + r.stderr
