import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:principal-bundle-smooth-section",
  title: "A topologically trivial smooth principal bundle is smoothly trivial",
  lean: {
    ref: "qou:PrincipalBundle.smooth_section_and_trivialisation",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:principal-bundle-smooth-section"],
  tags: ["principal-bundle", "smoothing", "lie-group", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Lean: `lean/QOU/Transcendental/MathlibExt/PrincipalBundle/Smoothing.lean` (smoothing of maps into a Lie group, `LieSmoothing.exists_twisted`) and `SmoothSection.lean` (`exists_smooth_section`, `exists_diffeomorph`). Axioms propext, Classical.choice, Quot.sound." },
  ],
});
