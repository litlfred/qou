import { remark } from "../../schema/builders";

export default remark({
  label: "rem:joined-strands-su5",
  title: "SU(5): what it means that two strands mix",
  tags: ["beyond-standard-model", "braiding", "force"],
  interprets: "prop:strands-joined",
  uses: ["prop:strands-joined", "meqou-foundations:prop:independent-strands-meet", "def:standard-model", "prop:sm-charge"],
  cites: ["georgi-glashow1974"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 17:46:32Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMN7C4zLocC4tKDAfGuzprPo) \"explain in beyond SM? how to rule for/against empirically?\"; 17:47:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM42hsaC6NiUEFjcVhLwmKgf) \"formalize and write up.\" The crossing and the full turn are in Lean; the relation of the letters in the ring (image of the crossing minus q) and the last paragraph are by hand. The two-term form of the ring relations was also checked by exact arithmetic for n = 5 at q = 3/2." },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 Track-2 Pillar 11 integration (PR #22116; top-down Cartan-Killing exhaustion over [CommRing R], 135/130/95-dps dual-engine witness, fake_retirements = 0): completes 100% exceptional Lie chirality exhaustion (G_2, F_4, E_7, E_8 vector-like via -1 in W; E_6 uniquely chiral), proves dim G >= 24 (>= 12 unwanted extra gauge bosons) for every chiral simple group vs 0 in QOU's product group, and documents Super-Kamiokande 474x-18,529x exclusion of minimal non-SUSY SU(5) and Hyper-K 6.67e15 GeV reach.",
    },
  ],
});
