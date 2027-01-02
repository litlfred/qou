import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:optimal-normal-form-valley-coefficients",
  title: "The nuclear normal form has a prefix-closed support",
  lean: {
    ref: "qou:QOU.Molecular.NormalFormConjectures.NucleusPrefixClosedSupport",
    validation: "not_checked",
  },
  interprets: "thm:optimal-normal-form-valley",
  uses: [
    "prop:neutron-normal-form-support",
    "thm:optimal-normal-form-valley",
    "meqou-standard-model:prop:shell-closure-normal-form",
  ],
  tags: ["groebner-basis", "normal-form", "valley-of-stability", "nuclear-structure"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". The case Z = 0 is proved as prop:neutron-normal-form-support, and the computation is extended from A <= 8 to A <= 11. The conjecture stays open with protons. Bean qou-5q6x. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Statement replaced on the owner's card of 2027-01-01. Part 1 was false at one proton and two neutrons (`QOU.Molecular.NucleusTriton.triton_coeff_first`); part 2, on the coefficients, was not defined and is dropped. Proved so far: `NucleusSupport.neutrons_support` and `NucleusSupport.one_proton_support`. Open conjecture, tracked by bean qou-5q6x.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Open conjecture, tracked by bean qou-5q6x (prove, cite as proved elsewhere, refute, or retire with the owner's consent).",
    },
  ],
});
