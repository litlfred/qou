import { proof } from "../../schema/builders";

export default proof({
  label: "prf:riemann-surface-euler-characteristic",
  title: "Proof of the Euler characteristic of a compact Riemann surface",
  uses: ["thm:riemann-surface-euler-characteristic", "lem:riemann-hurwitz"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean, in `QOU/Transcendental/MathlibExt/RiemannSphere/`: the sphere and its two coordinates are `ContinuousInv` and `IsManifold`, the map of a meromorphic function is `mdifferentiable_meroMap`, its multiplicities are `mult_value` and `mult_pole`, and the second count is `sum_mult`, which uses `RiemannRoch.coordinate_divisor_deg` and `CompactSurface.genus_eq`. The Euler characteristic of the 2-sphere is `MathlibExt.SphereEuler.euler_sphere`." },
  ],
});
