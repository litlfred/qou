import { remark } from "../../schema/builders";

export default remark({
  label: "rem:one-nuclear-density-reading",
  title: "Reading: one nucleus has one volume",
  interprets: "def:one-nuclear-density",
  uses: ["def:one-nuclear-density", "meqou-empirics:prop:yukawa-profile-second-moment", "meqou-empirics:def:coulomb-radius-law-h"],
  tags: ["coulomb", "nuclear-radius", "binding"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split from `conj:one-nuclear-density`. Lean for the scaling: `OneDensityThreeReadings.coulomb_scale`, `kinetic_scale`; under the definition the three radii agree, `OneDensity.shared_core`. The comparison with law H evaluates c_fcc and the proton-pinned q_0 only: c_fcc^2 + (5/2) 3^(-2/3) = 1.8891 against q_0^4 = 1.5180. The self-energy value 1.2423 is from bean qou-fcct (exact Coulomb energy of the folded density, no anchor). Bean qou-djv9." },
  ],
});
