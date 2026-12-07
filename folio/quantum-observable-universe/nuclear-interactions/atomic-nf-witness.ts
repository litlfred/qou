import { remark } from "../../schema/builders";

/**
 * Each atom's construction produces a verified NF element.
 */
export default remark({
  label: "rem:atomic-nf-witness",
  renamedFrom: ["prop:atomic-nf-witness"],
  lean: { ref: "qou:QOU.ParticleInteractions.atomic_nf_witness", validation: "not_checked" },
  title: "Atomic braid normal form witness",
  uses: ["def:atomic-braid"],
});
