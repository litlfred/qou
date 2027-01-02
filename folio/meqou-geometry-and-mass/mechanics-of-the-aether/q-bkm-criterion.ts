import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-bkm",
  renamedFrom: ["thm:q-bkm", "conj:q-bkm"],
  proofs: ["prf:q-bkm"],
  lean: { ref: "qou:QOU.FluidDynamics.FiniteRankFlow.bkm_criterion" },
  title: "The Beale--Kato--Majda criterion at finite rank",
  uses: ["def:q-navier-stokes"],
  tags: ["BKM", "blowup-criterion", "vorticity", "regularity"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02 10:12Z, option \"Correct all ten, open the PR\". Was a conjecture for the full system; that form follows from conj:q-ns-wellposedness. The finite-rank form is proved." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): All three are one shared object, `QOU.Information.SkeinObservationSystem` (regularity is `Regular` / `regular_of_len_nonincreasing`, the abstract shadow of this criterion)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): **Shared substrate.** Boundedness of $\\int_0^T \\lVert \\omega_q \\rVert_{L^\\infty}\\,dt$ is the *regularity* leg of the shared length-filtration trichotomy on the Skein substrate $\\mathcal{S}(q)$ ([one length filtration, three problems](#rem:skein-filtration-trichotomy)): $q$-Navier--Stokes asks the crossing-number filtration $\\ell$ (the vortex-knot complexity) to stay **bounded** — no finite-time blow-up — the same $\\ell$ that $q$-Collatz asks to **descend** and $\\mathrm{P}$ vs $\\mathrm{NP}$ asks to be **polynomially** reachable. All three are one shared object, the Skein observation system, in which regularity follows from non-increase of the length filtration — the abstract shadow of this criterion." },
  ],
});
