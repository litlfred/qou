import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-bundle-sphere-trivial",
  title: "Every principal SU(2)-bundle over the sphere is trivial",
  lean: {
    ref: "qou:SU2Sphere.sphere_bundles_trivial",
    validation: "leanok",
  },
  uses: ["rem:brings-smoothness", "prop:principal-bundle-smooth-section"],
  proofs: ["prf:su2-bundle-sphere-trivial"],
  tags: ["principal-bundle", "clutching", "exceptional-divisor", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Extended to smooth bundles, and to $\\mathrm{SU}(2)$ itself: `SU2Sphere.sphere_bundles_trivial` (`lean/QOU/Transcendental/MathlibExt/PrincipalBundle/SU2.lean`) states the continuous case, the $C^n$ case, that $\\mathrm{SU}(2)$ is a Lie group and that it is homeomorphic to the unit sphere of $\\mathbb{C}^2$. This supersedes the last sentences of the note below." },
    { kind: "status", date: "2026-12-22", body: "Lean (`qou-jh7o`): `PrincipalBundle.trivial_of_group_sphere` (`lean/QOU/Transcendental/MathlibExt/PrincipalBundle/SphereGroup.lean`), from `exists_lift_square` (a principal bundle has a section over a square), `exists_hemispheres` and `exists_unit_extension` (a map from a closed subset of $E$ to the unit sphere of $F$ extends to $E$ when $\\dim E < \\dim F$). The base is `OnePoint ℂ`. The group is any topological group homeomorphic to the unit sphere; the unit quaternions are checked as an instance. That $\\mathrm{SU}(2)$ is the unit sphere of $\\mathbb{C}^2$ through its first row is elementary and is argued in the statement, not in Lean. Sorry-free; axioms propext, Classical.choice, Quot.sound. The theorem is about continuous bundles; the smoothing step is discussed, not proved, in `rem:mi-sw-cartan-seiberg-witten`." },
  ],
});
