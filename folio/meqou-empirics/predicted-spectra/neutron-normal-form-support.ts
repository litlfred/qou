import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutron-normal-form-support",
  title: "The normal form of neutron matter has a prefix-closed support",
  lean: { ref: "qou:QOU.Molecular.NeutronSupport.neutron_normal_form_support", validation: "leanok" },
  proofs: ["prf:neutron-normal-form-support"],
  uses: ["meqou-standard-model:prop:shell-closure-normal-form"],
  tags: ["groebner-basis", "normal-form", "nuclear-structure"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". New proposition: the case Z = 0 of conj:optimal-normal-form-valley-coefficients, for every number of neutrons. Bean qou-5q6x." },
  ],
});
