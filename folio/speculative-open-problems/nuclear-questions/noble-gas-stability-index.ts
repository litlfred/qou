import { remark } from "../../schema/builders";

export default remark({
  label: "rem:noble-gas-stability-index",
  interprets: "meqou-standard-model:prop:confinement-sdp",
  title: "A stability index that does not single out the noble gases",
  tags: ["stability", "shell-closure", "noble-gas", "negative-result"],
  uses: ["meqou-standard-model:prop:confinement-sdp", "meqou-standard-model:def:dressed-particle"],
  computation: {
    engine: "mpmath",
    script: "computations/sigma_f_electron_shell_chain.py",
    witness: "computations/sigma-f-electron-shell-chain.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Takes the place of prop:shell-closure-stability and its two remarks (Standard Model volume, Nuclear Interactions and Binding), which said that the index rises along the chain of dressings and can peak at closures. Old texts in fsh-guts retired-blocks/2027-01-02-shell-closure-section. The argument here has no Lean." },
  ],
});
