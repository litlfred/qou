import { definition } from "../../schema/builders";

export default definition({
  label: "def:hadron-braids",
  title: "The braids of a charged meson and of a baryon",
  defines: ["charged-meson-braid", "baryon-braid"],
  tags: ["hadron", "meson", "baryon", "braid"],
  uses: ["def:hadron", "def:braid-depth", "prop:photon-vertex-cube-commutator", "def:standard-model", "def:labelled-mass-trace"],
  lean: { ref: "qou:QOU.TransferMatrixLie.vertex_cube_eq_commutator" },
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 19:38:09Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM2Andn4WZpGjyddJQLCw8Br), verbatim: \"But if we call a different braid \\\"the proton\\\", we compute a different mass.---> no, we compute the mass of the same thing idfferntly named.\" Card tap 19:38:25Z, option \"Yes, and list both separately\" on \"Mark N26 as a physical identification, like N12?\", whose text said that Volume II defines the bodies by their braids. The words themselves are those of def:categorical-meson, def:categorical-proton and def:categorical-neutron. That the commutator is the identity on the colour singlet is by hand: the crossing acts there by one number." },
  ],
});
