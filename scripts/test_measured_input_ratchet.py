#!/usr/bin/env python3
"""Tests for scripts/measured-input-ratchet.py (value- and data-flow-based measured-input ratchet)."""

from __future__ import annotations

import contextlib
import importlib.util
import io
import json
import sys
import tempfile
import unittest
from pathlib import Path

SCRIPT_PATH = Path(__file__).resolve().parent / "measured-input-ratchet.py"
spec = importlib.util.spec_from_file_location("measured_input_ratchet", SCRIPT_PATH)
assert spec and spec.loader
mod = importlib.util.module_from_spec(spec)
sys.modules["measured_input_ratchet"] = mod
spec.loader.exec_module(mod)

REPO = SCRIPT_PATH.parent.parent


def _mini_repo(td: Path) -> Path:
    """A temp root with the self-test CODATA table (measured and exact rows)."""
    mod.write_selftest_table(td)
    (td / mod.SCAN_DIRS[0]).mkdir(parents=True)
    return td / mod.SCAN_DIRS[0]


def _kinds(root: Path, src: str) -> set[str]:
    sm = root / mod.SCAN_DIRS[0]
    p = sm / "case_probe.py"
    p.write_text(src, encoding="utf-8")
    reg = mod.load_registry(root)
    try:
        return {f.kind for f in mod.scan_file(p, reg, mod.ModuleIndex(root, reg)) or []}
    finally:
        p.unlink()


class RegistryTests(unittest.TestCase):
    def setUp(self) -> None:
        self._td = tempfile.TemporaryDirectory()
        self.root = Path(self._td.name)
        _mini_repo(self.root)
        self.reg = mod.load_registry(self.root)

    def tearDown(self) -> None:
        self._td.cleanup()

    def test_measured_literal_matches_full_and_rounded(self) -> None:
        self.assertEqual(self.reg.lookup("137.035999177")[0], "A")
        self.assertEqual(self.reg.lookup("137.036")[0], "A")          # rounded to 6 digits
        self.assertEqual(self.reg.lookup("139.57039")[0], "A")        # curated PDG m_pi+-

    def test_exact_and_math_constants_are_class_c(self) -> None:
        for lit in ("299792458", "6.62607015e-34", "1.602176634e-19", "3.14159265358979", "2.718281828"):
            m = self.reg.lookup(lit)
            self.assertIsNotNone(m, lit)
            self.assertEqual(m[0], "C", lit)

    def test_short_literals_never_match(self) -> None:
        for lit in ("1.5", "0.92", "1000", "3"):
            self.assertIsNone(self.reg.lookup(lit), lit)

    def test_rational_literal_folding(self) -> None:
        self.assertEqual(mod._terminating_decimal(mod._fold(mod.ast.parse("mpf(6736) / mpf(100)").body[0].value)),
                         "67.36")


class DetectorTests(unittest.TestCase):
    """Class A is reported; class B (comparison only) and class C (coincidence) are not."""

    def setUp(self) -> None:
        self._td = tempfile.TemporaryDirectory()
        self.root = Path(self._td.name)
        _mini_repo(self.root)

    def tearDown(self) -> None:
        self._td.cleanup()

    def test_selftest_cases(self) -> None:
        for name, src, want in mod.SELFTEST_CASES:
            with self.subTest(name=name):
                self.assertEqual(_kinds(self.root, src), want)

    def test_rename_does_not_drain(self) -> None:
        base = "def wkb(q, s):\n    return s * q + s ** 2\nq_{n} = ame_by_za[(84, 210)]['mass_excess_keV']\nt = wkb(q_{n}, s0)\n"
        for n in ("AME", "exp", "neutral", "x"):
            with self.subTest(name=n):
                self.assertEqual(_kinds(self.root, base.format(n=n)), {"FLOW"})

    def test_pass_fail_tolerance_is_comparison_only(self) -> None:
        src = ("m_exp = COMPARISON_BOUNDARY['pdg2024_m']\npred = model_mass(q0)\n"
               "rel_dev = (pred - m_exp) / m_exp\nok = abs(rel_dev) < 1e-3\n"
               "if abs(pred - m_exp) > 5 * sigma_m:\n    status = 'FAIL'\nprint(pred / m_exp)\n")
        self.assertEqual(_kinds(self.root, src), set())

    def test_uncertainty_and_identifier_keys_are_not_sources(self) -> None:
        src = ("for e in ame_entries:\n    z, n = int(e['Z']), int(e['N'])\n    u = e['mass_excess_unc_keV']\n"
               "    b = model_binding(z, n, u)\n")
        self.assertEqual(_kinds(self.root, src), set())


class RatchetTests(unittest.TestCase):
    def test_baseline_is_drain_only_and_rules_need_admit(self) -> None:
        with tempfile.TemporaryDirectory() as tdn:
            td = Path(tdn)
            sm = _mini_repo(td)
            p = sm / "a_probe.py"
            p.write_text(mod.SELFTEST_CASES[0][1], encoding="utf-8")
            with contextlib.redirect_stdout(io.StringIO()):
                self.assertEqual(mod.main_write(td, admit=None), 0)
            self.assertEqual(mod.check(td)[0], [])
            p.write_text(mod.SELFTEST_CASES[0][1] + "t2 = wkb(q_x, 80, 1.3)\n", encoding="utf-8")
            self.assertTrue(any(b.startswith("GREW") for b in mod.check(td)[0]))
            with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
                self.assertEqual(mod.main_write(td, admit=None), 1)       # growth refused
                self.assertEqual(mod.main_write(td, admit="test"), 0)     # admitted
            led = (td / mod.ADMIT_LEDGER_REL).read_text(encoding="utf-8").splitlines()
            self.assertEqual(json.loads(led[-1])["reason"], "test")
            p.write_text("x = 1\n", encoding="utf-8")
            bad, drained = mod.check(td)
            self.assertEqual(bad, [])
            self.assertTrue(drained)
            tab = td / mod.CODATA_TABLE_REL
            tab.write_text(tab.read_text() + f"{'muon mass energy equivalent in MeV':<60}{'105.658 3755':<25}{'0.000 0023':<25}MeV\n")
            self.assertTrue(any(b.startswith("RULES-CHANGED") for b in mod.check(td)[0]))

    def test_warn_mode_exits_zero_strict_mode_fails(self) -> None:
        with tempfile.TemporaryDirectory() as tdn:
            td = Path(tdn)
            sm = _mini_repo(td)
            (sm / "a_probe.py").write_text(mod.SELFTEST_CASES[3][1], encoding="utf-8")
            old_root, old_argv = mod.ROOT, sys.argv
            try:
                mod.ROOT = td
                out = io.StringIO()
                with contextlib.redirect_stdout(out), contextlib.redirect_stderr(out):
                    sys.argv = ["x"]
                    self.assertEqual(mod.main(), 0)
                    sys.argv = ["x", "--check"]
                    self.assertEqual(mod.main(), 1)
                self.assertIn("NEW", out.getvalue())
            finally:
                mod.ROOT, sys.argv = old_root, old_argv


@unittest.skipUnless((REPO / "computations/standard_model").is_dir(), "repo tree not present")
class RepoRegressionTests(unittest.TestCase):
    """The motivating escapes from the 2026-12-25 N/F-table audit stay caught."""

    @classmethod
    def setUpClass(cls) -> None:
        cls.reg = mod.load_registry(REPO)
        cls.index = mod.ModuleIndex(REPO, cls.reg)

    def _findings(self, rel: str) -> list:
        p = REPO / rel
        if not p.is_file():
            self.skipTest(f"{rel} not present")
        return mod.scan_file(p, self.reg, self.index) or []

    def test_alpha_spectrum_ame_q_into_wkb(self) -> None:
        fs = self._findings("computations/nuclear/alpha_spectrum_preformation_probe.py")
        self.assertTrue(any(f.kind == "FLOW" and "froman_prolate_wkb_half_life" in f.detail
                            and any("ame_by_za" in s for s in f.sources) for f in fs))

    def test_electroweak_pdg_alpha_into_gqw_sin2(self) -> None:
        fs = self._findings("computations/standard_model/electroweak_f1_f4_f5_custodial_bridge_probe.py")
        self.assertTrue(any(f.kind == "FLOW" and "gqw_sin2" in f.detail for f in fs))

    def test_f20_arm_eliminated_by_codata(self) -> None:
        fs = self._findings("computations/standard_model/f20_borromean_pion_cloud_and_recoil_bridge_probe.py")
        self.assertTrue(any(f.kind == "SELECT" and "r4_eliminated" in f.detail for f in fs))



class WitnessFlowTests(unittest.TestCase):
    """A measured value written into one probe's witness and read by another is followed."""

    def setUp(self) -> None:
        self._td = tempfile.TemporaryDirectory()
        self.root = Path(self._td.name)
        self.sm = _mini_repo(self.root)

    def tearDown(self) -> None:
        self._td.cleanup()

    def _write(self, consumer_key: str) -> dict:
        (self.sm / "prod_probe.py").write_text(
            "from mpmath import mpf\n"
            "EXPERIMENTAL = {'rho0': '775.26'}\n"
            "f_pi_model = mpf(92) * mpf('1.01')\n"
            "g_rho = mpf(EXPERIMENTAL['rho0']) / (mpf(2) * f_pi_model)\n"
            "data = {'g_rho_85dps': str(g_rho), 'f_pi_qou': str(f_pi_model)}\n",
            encoding="utf-8")
        (self.sm / "prod.witness.json").write_text(json.dumps(
            {"scriptFile": "prod_probe.py", "data": {"g_rho_85dps": "5.9", "f_pi_qou": "92.9"}}), encoding="utf-8")
        (self.sm / "cons_probe.py").write_text(
            "import json\nfrom mpmath import mpf\n"
            "w = json.load(open('computations/standard_model/prod.witness.json'))\n"
            "def model(g, x):\n    return g * x * mpf(3)\n"
            "x_model = mpf(7) * mpf('1.3')\n"
            f"g = mpf(w['data']['{consumer_key}'])\n"
            "y = model(g, x_model)\n",
            encoding="utf-8")
        return mod.scan_tree(self.root, mod.load_registry(self.root))

    def test_measured_ratio_crosses_a_witness(self) -> None:
        out = self._write("g_rho_85dps")
        fs = out.get(f"{mod.SCAN_DIRS[0]}/cons_probe.py", [])
        self.assertTrue(any(f.kind in ("FLOW", "MIX") and any(s.startswith("WITNESS:prod.witness.json[g_rho_85dps]")
                                                             for s in f.sources) for f in fs), fs)

    def test_model_key_of_the_same_witness_stays_clean(self) -> None:
        out = self._write("f_pi_qou")
        fs = out.get(f"{mod.SCAN_DIRS[0]}/cons_probe.py", [])
        self.assertFalse(any(any(s.startswith("WITNESS:") for s in f.sources) for f in fs), fs)


class ComputeVerbNameTests(unittest.TestCase):
    """A compute verb at the front of a name beats a report word later in it."""

    @staticmethod
    def _src(name: str) -> str:
        return ("from mpmath import mpf\n"
                f"def {name}(tbl, k):\n"
                "    m = tbl * k * mpf(3)\n"
                "    return {'M_max': m}\n"
                "tbl_model = mpf(5) * mpf('1.7')\n"
                "a_inv = mpf('137.035999177')\n"
                f"out = {name}(tbl_model, a_inv)\n")

    def test_compute_summary_is_a_model_sink(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            _mini_repo(root)
            self.assertIn("FLOW", _kinds(root, self._src("_compute_tov_summary_arb")))

    def test_plain_summary_is_still_a_report(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            _mini_repo(root)
            self.assertNotIn("FLOW", _kinds(root, self._src("make_summary")))

if __name__ == "__main__":
    unittest.main()
