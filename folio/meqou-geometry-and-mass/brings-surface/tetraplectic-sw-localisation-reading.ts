import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetraplectic-sw-localisation-reading",
  interprets: "rem:tetraplectic-sw-localisation-bridge",
  title: "Reading the $S_5$ labels as Seiberg–Witten localisation labels",
  uses: ["rem:tetraplectic-sw-localisation-bridge"],
  cites: ["seiberg-witten1994b", "nekrasov2002"],
  tags: ["tetraplectic", "seiberg-witten", "localization", "identification", "bring-cone"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split from conj:tetraplectic-sw-localisation-bridge by owner card (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\". The identification of Nekrasov fixed-point labels with S5 isotypic labels is stated as a reading, not as mathematics to prove." },
  ],
});
