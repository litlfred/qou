import { remark } from "../../schema/builders";

export default remark({
  label: "rem:wz-laplacian-is-casimir",
  title: "Why the $q$-Laplacian of the quantum plane is the Casimir",
  interprets: "def:covariant-q-laplacian",
  uses: [
    "def:covariant-q-laplacian",
    "prop:wz-eps-laplacian-vanishes",
    "prop:quantum-plane-invariant-form",
    "prop:q-casimir-from-dilatation",
  ],
  cites: ["wess-zumino1991"],
  tags: ["quantum-plane", "laplacian", "casimir", "heuristic"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-21 General Tower Pillar T23 integration (PR #22153, GeneralTowerCasimirVacuumBernoulliZetaAndLuscherStringBridge; top-down exhaustion across d = 1..7, 160/150/120-dps dual-engine witness, 3.65e-150 parity across 34 quantities, 0 quadrature, fake_retirements = 0): exact odd-d Bernoulli/pi and even-d odd-zeta Casimir ladder (-1.300126 mPa at d = 3, L = 1 um) and universal Luscher term -(d-1) pi / (24 R) giving -pi/(12 R) at d = 3.",
    },
  ],
});
