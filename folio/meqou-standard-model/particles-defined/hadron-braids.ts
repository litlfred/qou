import { definition } from "../../schema/builders";

export default definition({
  label: "def:hadron-braids",
  title: "The braids of a charged meson and of a baryon",
  defines: ["charged-meson-braid", "baryon-braid"],
  tags: ["hadron", "meson", "baryon", "braid"],
  uses: ["def:hadron", "meqou-foundations:def:coherent-strands", "meqou-foundations:def:bodies-by-turns", "meqou-foundations:def:held-by-a-force", "def:categorical-proton", "meqou-foundations:def:braid-depth", "prop:photon-vertex-cube-commutator", "def:standard-model", "def:labelled-mass-trace"],
  lean: { ref: "qou:QOU.TransferMatrixLie.vertex_cube_eq_commutator" },
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "That F has the q and direction of V now follows from N71 (F coherent with W) and S0. Owner card tap by Carl 2027-01-01 21:58:55Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMH8qZg5sPqmdCJJ4a5SBvsu), option \"Yes, both in one PR\" on \"Use coherence to shrink N71 and drop the roots of q from matter?\"." },
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:13:00Z \"The whole strand, colour and flavour\" on \"Which part of a quark strand do a body's full turns act on?\". The shapes and traces were computed exactly at two rational values of q, for ranks two and three. No mass was compared to choose this." },
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 19:38:09Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM2Andn4WZpGjyddJQLCw8Br), verbatim: \"But if we call a different braid \\\"the proton\\\", we compute a different mass.---> no, we compute the mass of the same thing idfferntly named.\" Card tap 19:38:25Z, option \"Yes, and list both separately\" on \"Mark N26 as a physical identification, like N12?\", whose text said that Volume II defines the bodies by their braids. The words themselves are those of def:categorical-meson, def:categorical-proton and def:categorical-neutron. That the commutator is the identity on the colour singlet is by hand: the crossing acts there by one number." },
  ],
});
