import { remark } from "../../schema/builders";

export default remark({
  label: "rem:composite-crossing-parity-reading",
  interprets: "prop:composite-crossing-parity",
  title: "Reading: sublimation from shell-filling representation theory",
  uses: [
    "def:borromean-quark",
    "rem:noble-gas-characterization",
  ],
  cites: ["jimbo1986"],
  tags: [
    "sublimation",
    "shell-structure",
    "young-diagram",
    "hecke-representation",
    "phase-transition",
    "magic-numbers",
    "reading",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split off from the former conj:composite-crossing-parity under the owner's one-rule card of 2027-01-01 (relayed by swarm manager #2, verbatim option: \"A Yes, one rule (Recommended)\"): the displayed decomposition is cited (quantum Schur–Weyl duality), and the sentence that it determines nuclear shell structure and phase behaviour is kept as a reading. Bean qou-cjl3." },
  ],
});
