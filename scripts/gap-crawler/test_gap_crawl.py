import json, sys, unittest
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
import gap_crawl as g

PROF = g.load_profiles()
GAP = next(x for x in PROF["gaps"] if x["id"] == "qbeta-factor-qed")


class T(unittest.TestCase):
    def test_rule_beats_fit(self):
        a = g.score("Cottingham formula electromagnetic mass difference neutron; we derive a closed form", GAP, PROF)
        b = g.score("Cottingham formula electromagnetic mass difference neutron; we fit a free parameter, phenomenological", GAP, PROF)
        self.assertGreater(a["rank"], b["rank"])

    def test_profiles_wellformed(self):
        for x in PROF["gaps"]:
            for k in ("id", "title", "target", "queries", "topic", "seed_ids", "prereg"):
                self.assertIn(k, x)
            self.assertTrue(x["queries"])

    def test_ladder_without_doi_skips_doi_rungs(self):
        names = [r["rung"] for r in g.ladder("1801.00191", None)]
        self.assertIn("ar5iv", names); self.assertNotIn("crossref", names)

    def test_held_dedupe(self):
        held = ({"1801.00191"}, {"10.1/x"})
        self.assertTrue(g.is_held({"arxiv": "1801.00191"}, held))
        self.assertFalse(g.is_held({"arxiv": "9999.99999"}, held))

    def test_blocked_host_message(self):
        e = g.HostBlocked("inspirehep.net", "403")
        self.assertIn("allowlist", str(e))

    def test_stub_has_access_and_unverified(self):
        s = g.bib_stub({"title": "Some Paper", "arxiv": "2101.02602", "doi": None})
        self.assertIn("ACCESS", s["note"]); self.assertIn("UNVERIFIED", s["note"])

if __name__ == "__main__":
    unittest.main()
