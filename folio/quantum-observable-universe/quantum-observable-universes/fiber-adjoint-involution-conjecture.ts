import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fiber-adjoint-orbit",
  renamedFrom: ["conj:fiber-adjoint-involution-conjecture"],
  title: "The projective line is a coadjoint orbit in the adjoint object, and observability for irreducible gauge groups",
  uses: [
    "prop:fiber-adjoint-involution",
    "prop:fai-projector-coadjoint-orbit-full",
    "def:frobenius-pairing",
    "def:projective-line-object",
    "thm:su2-emergence",
  ],
  proofs: ["prf:fiber-adjoint-orbit"],
  lean: { ref: "qou:QOU.Core.InvariantFormUnique" },
  tags: ["involution", "adjoint", "coadjoint-orbit", "schur"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (was conj:fiber-adjoint-involution-conjecture, bean qou-3e6u). Owner card tap 18:19:23Z 2026-12-15, verbatim option \"Restate fully and prove Schur\" on \"How should I restate the fibre adjoint orbit conjecture so it can be proved?\" (thread \"Derive conjectures from braid relations\"). The old wording asked for the orbit of a highest-weight vector; σ₀ has weight zero in Ad(A), so the statement now names the dominant weight in the dual of the Cartan, which is what the old wording meant. Lean: ring-first `QOU.ProjectorOrbitAlgebra.Sl2Fibre` (`invariant_values`, `invariant_form_eq`, `transport_orbit`, `transport_injective`, `weight_J_rho0`) and `QOU.InvariantVanishing.fixed_eq_zero` in Core; one archimedean step, `QOU.ProjectorOrbitFibre.sl2Realisation`, which realises the triple and the three rational SU(2) elements on a two-dimensional complex inner product space." },
  ],
});
