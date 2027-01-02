import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-pilot-wave",
  title: "The photon as a pilot wave",
  tags: ["photon", "observation", "pilot-wave"],
  interprets: "meqou-foundations:prop:pilot-waves-joined",
  uses: ["meqou-foundations:def:pilot-wave", "def:photon-reception", "meqou-foundations:prop:pilot-wave-triangle", "meqou-foundations:prop:pilot-waves-joined", "meqou-geometry-and-mass:thm:mass-is-closed-trace", "meqou-foundations:def:frobenius-hopf-aether", "def:wave-step", "prop:wave-step-photon-directions", "prop:photon-sending-receiving"],
  cites: ["bohm1952", "cramer1986"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner 2026-12-28 22:01Z, verbatim: \"Make The pilot wave connection explicit. Maybe this is where we introduce the pilot wave in volume 1?\" and \"And it's either adding the cap or the cup is the triangle?\"" },
  ],
});
