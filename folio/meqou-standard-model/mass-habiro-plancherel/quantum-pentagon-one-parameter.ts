import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-pentagon-one-parameter",
  title: "The quantum pentagon holds for two quantum exponentials only if they have the same parameter",
  lean: { ref: "qou:QOU.Core.MixedPentagon.mixed_pentagon", validation: "not_checked" },
  uses: ["prop:faddeev-kashaev-pentagon-quantum-plane"],
  cites: ["kirillov1995", "faddeev_kashaev1994"],
  tags: ["pentagon", "quantum-dilogarithm", "quantum-torus"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "All items: `mixed_pentagon`, from `exp_of_pentagon`, `pentagon_iff` and `pentagon_of_commute` (`QOU.Core.MixedPentagon`), over every commutative ring. The existence half of item 2 is Kirillov's Theorem I.",
    },
  ],
});
