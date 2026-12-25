#!/usr/bin/env python3
"""python3 scripts/test_build_lean_unlisted_pages.py"""
import importlib.util
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

SCRIPT = Path(__file__).with_name("build-lean-unlisted-pages.py")
spec = importlib.util.spec_from_file_location("pages", SCRIPT)
pages = importlib.util.module_from_spec(spec)
spec.loader.exec_module(pages)

LAKEFILE = "folio/quantum-observable-universe/lean/lakefile.toml"


def entry(status):
    return {"file": LAKEFILE, "status": status, "theorems": 3}


class Pages(unittest.TestCase):
    def test_subject(self):
        alg = {"MassTheory"}
        self.assertEqual(pages.subject("QOU.MassTheory.A", alg), ("MassTheory", False))
        self.assertEqual(pages.subject("QOU.Transcendental.MassTheory.X.A", alg), ("MassTheory", True))
        self.assertEqual(pages.subject("QOU.Transcendental.Zeta.A", alg), ("Transcendental", True))
        self.assertEqual(pages.subject("QOU.Transcendental.A", alg), ("Transcendental", True))
        self.assertEqual(pages.subject("QCalculus.A.B", alg), ("QCalculus", False))

    def test_heading(self):
        self.assertEqual(pages.heading("import X\n/-!\n# One title\nover two lines\n\nText -/"), "One title over two lines")
        self.assertEqual(pages.heading("/-! # QOU.A.B — what it says -/"), "what it says")
        self.assertEqual(pages.heading("theorem t : True := trivial"), "")

    def test_lists_only_modules_without_a_block(self):
        entries = {"QOU.MassTheory.In": entry("covered"), "QOU.MassTheory.Out": entry("needs-block"),
                   "QOU.MassTheory.Rendered": entry("needs-block"), "QOU.MassTheory.Empty": entry("empty")}
        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)
            (t / "l.json").write_text(json.dumps({"entries": entries}))
            (t / "lean/qou/data").mkdir(parents=True)
            (t / "lean/qou/data/index.json").write_text(json.dumps({"modules": [{"name": "QOU.MassTheory.Rendered"}]}))
            subprocess.run([sys.executable, "-I", SCRIPT, "--out", t / "out", "--lean-site", t / "lean",
                            "--ledger", t / "l.json", "--ref", "abc"], check=True, capture_output=True)
            html = (t / "out/MassTheory.html").read_text()
            self.assertIn("../qou/#/m/QOU.MassTheory.Rendered", html)
            self.assertIn(f"/blob/abc/{LAKEFILE}", html)
            self.assertNotIn("QOU.MassTheory.In<", html)
            self.assertNotIn("QOU.MassTheory.Empty", html)
            self.assertIn("2 of the 4 Lean library modules", (t / "out/index.html").read_text())


if __name__ == "__main__":
    unittest.main()
