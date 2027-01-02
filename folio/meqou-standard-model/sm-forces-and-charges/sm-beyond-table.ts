import { remark } from "../../schema/builders";

export default remark({
  label: "rem:beyond-standard-model",
  title: "Beyond the Standard Model: what four rows add",
  tags: ["assumptions", "scope", "left-right"],
  interprets: "def:standard-model",
  uses: ["def:standard-model", "prop:strength-of-the-line", "meqou-foundations:prop:independent-strands-meet", "meqou-foundations:prop:strand-degree-properties", "prop:sm-handedness", "meqou-annexes:thm:bring-a4-seesaw-pmns-weinberg-lock", "meqou-annexes:ident:two-stage-weinberg-chiral-threshold-rg", "meqou-foundations:prop:weighted-trace-action-exchange", "meqou-foundations:prop:split-bundle-cross-symmetry-single-norm", "meqou-annexes:prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27", "meqou-annexes:rem:weak-mixing-angle-what-is-missing", "meqou-foundations:sec:introduction-named-choices"],
  cites: ["pati-salam1974"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap by Carl 2026-12-29 16:48:11Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMLj4A68CqEfMem7EtZi5WiC), option \"Both, and tidy N and F\": rows F6 and F19, the premise of row F8 and the heavy neutrino mass of row F10 move here from the register, labels unchanged. Card tap 16:57:36Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMAZ3ek8Kpj5BTY71zyfawoe), option \"Open it, but split F10\": the mixing pattern and the Dirac masses stay in the register. The axioms allow the heavy mass (checked against S1: the state at (0,0) is the empty strand). The paragraphs on the second doublet and on the Majorana mass are by hand; the one-charge statement also compiles in a standalone Lean file that is not in the repository." },
  ],
});
