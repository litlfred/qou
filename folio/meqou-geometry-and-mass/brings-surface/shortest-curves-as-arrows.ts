import { remark } from "../../schema/builders";

export default remark({
  label: "rem:shortest-curves-as-arrows",
  title: "The shortest curves of Bring's surface as arrows",
  tags: ["brings-surface", "systole", "chain", "torus-knot", "genus-four"],
  uses: [
    "meqou-foundations:def:brings-surface",
    "prop:arrow-chains-five-letters",
    "prop:chain-free-end-response",
    "prop:bring-length-spectrum-traces",
    "prop:torus-knot-generators",
  ],
  cites: ["birman1974", "stallings1978"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Work item qou-vwl3. Sources: docs/audits/2027-01-02-photon-in-a-chart-and-on-the-surface.md and docs/audits/2027-01-02-zigzags-in-letters-and-least-action-networks.md, with the scripts systole_chain.py, zigzag_letters.py, arrow_chains.py and networks.py in computations/probes/ribbon_genus_four. The labelling, the two counts 1320 and 1920 and the value t = -1 on homology are computed there." },
  ],
});
