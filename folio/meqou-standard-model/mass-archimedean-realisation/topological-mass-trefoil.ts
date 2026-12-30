import { example } from "../../schema/builders";

export default example({
  label: "ex:topological-mass-trefoil",
  title: "Topological mass of the trefoil knot (backup electron reading)",
  interprets: "def:vacuum-volume-scale",
  uses: [
    "def:vacuum-volume-scale",
    "meqou-geometry-and-mass:rem:torus-knot-zero-volume-via-reeb",
    "rem:calibration-inputs",
  ],
  cites: ["murakami2004a"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: \"the figure-eight $4_1$ (Higgs knot)\"; \"The figure-eight is the Higgs knot, not the muon\"." },
    {
      kind: "refined-framing",
      date: "2026-08-29",
      body: "Reconciled to the 2026-06-30 owner ruling (muon = $T(2,5)$, $4_1$ = Higgs — NOT the muon): the sentence reading Vol$(4_1)/\\hbar_q^2 \\approx 207.1$ as 'the muon-to-electron mass ratio' now states the CAL-2 identity with $4_1$ as the Higgs knot supplying the coupling scale. The Li$_2(q^{-2})/\\hbar_q^2$ 'interpolation' claim is retracted: Murakami math/0405126 (murakami2004a) proves torus-knot colored-Jones asymptotics have no volume-type limit (inverse-Alexander vs Chern-Simons-phase branches, discontinuous at real $r$), so the dilogarithm is not an analytic continuation of the volume; the $\\approx 112$ value is kept only as the natural-units rendering of CAL-1 per calibration-inputs. Resolves the contradiction logged in topological-field-ansatz-table-data.qa.json.",
      see: "docs/audits/2026-06-30-muon-knot-id-phi-q-evidence.md",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  tags: ["mass", "trefoil", "electron", "example"],
});
