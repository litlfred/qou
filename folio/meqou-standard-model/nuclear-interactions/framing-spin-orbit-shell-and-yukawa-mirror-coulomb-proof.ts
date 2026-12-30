import { proof } from "../../schema/builders";

export default proof({
  label: "prf:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
  of: "prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
  title:
    "Proof of the pre-fibre strand-framing Thomas--Dirac spin--orbit magic-shell closure potential, charge-symmetric mirror placement, and single-Yukawa surface-diffuseness site-pair Coulomb",
  uses: [
    "prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
    "meqou-foundations:def:aether-parameter",
    "prop:framing-spin-orbit-belt-scale",
    "conj:strong-charge-symmetric",
    "conj:site-packed-charge",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.framing_spin_orbit_shell_and_yukawa_mirror_coulomb_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Explanatory human-readable narrative proof matching Items 1-3 of `prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb` 1-to-1 against `QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.framing_spin_orbit_shell_and_yukawa_mirror_coulomb_package` at Stage T2 (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `ℝ`).",
    },
  ],
});
