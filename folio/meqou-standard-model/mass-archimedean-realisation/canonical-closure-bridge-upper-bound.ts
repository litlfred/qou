import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:canonical-closure-bridge-upper-bound",
  title: "The canonical closure has bridge number at most $2A+1$",
  proofs: ["prf:canonical-closure-bridge-upper-bound"],
  uses: [
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:canonical-closure-nucleon-chain",
  ],
  cites: ["schubert1954"],
  tags: ["mass-theory", "knot-theory", "bridge-number"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of conj:canonical-closure-torus-chain under the one-rule relabelling (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRBYdvXgKc4DVv3vNXYFeHu). The upper bound was Step 2 of the old argument; it needs neither the identification of the nucleon links nor additivity of the bridge number. The lower bound $b \\ge 2A+1$ stays a conjecture. No Lean yet (bean qou-72du)." },
  ],
});
