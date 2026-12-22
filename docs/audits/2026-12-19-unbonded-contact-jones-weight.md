# The weight of an unbonded contact is 1/[2]² of a bond (2026-12-19)

Bean qou-h1e0 (stays open). Probe: `computations/probes/unbonded_contact_jones/`
(preregistration, R-matrix check, scoring, results). Lean:
`QOU/Nuclear/UnbondedContactJonesWeight.lean`.

## Literature
- Jones (1983), index of subfactors: e_i e_{i±1} e_i = δ⁻² e_i for the normalised projections, δ = [2].
- Temperley–Lieb / Kauffman bracket: the cup–cap E = q − σ satisfies E² = [2]E, E_i E_{i±1} E_i = E_i.
- Corpus: bonded-octahedron edge label (j = 0 on bonds), turnback trace 1/[2] (2026-12-13),
  ruled bond share (2026-12-18), volume-order audit (2026-12-12), contact budget R-b (½ per contact).
No source found giving a binding weight for a contact that is not a bond; the step below is ours.

## Result
Under the port rule P1 (each bond uses one strand pair), a contact between two saturated bonds is a
cup–cap E₂ squeezed between bonds E₁, E₃. The TL relations give P E₂ P = [2]·P and P E₁ P = [2]³·P
for P = E₁E₃, so an unbonded contact carries 1/[2]² of a bond: 0.247298 at q₀, ¼ at q = 1.
Proved for a generic algebra (sorry-free) and checked exactly on V^{⊗4} with the U_q(sl₂) R-matrix,
where crossed contacts give the same number as planar ones.

## Score (scope a)
Adding it to production edges (share = c_e + (1 − c_e)/[2]²): mean |err| 6.375 % against the R-b
Conditional row's 6.252 %, heavy nuclei −4.5 %. The preregistered bar fails, so the weight alone does
not close the strong deficit. It does fix the shape: a_s/a_v = 0.964 against AME 0.929 (production 0.80,
R-b 1.20). The light nuclei overbind (+28.8 %). Nothing is wired; a Conditional row would need a Lean
conjecture class for the energy reading and the owner's approval.

## Not checked
The z₃ / sl₃ colour trace; the ratio is shown for any SU_q(2) (convention D) trace only.

## Follow-up: where the two gaps sit (owner 15:20Z "Do all followup")
Preregistered decomposition, `computations/probes/contact_weight_gap_split/` (scope a, diagnostic).
Light band: 0.675 of J's +28.8 % overbinding is already in production (+19.5 %), so the contact weight adds
only the last third; the unbonded term is the smallest light-band term (0.49 MeV/A against bonds 2.98, cells
2.91). Level: the 0.419 MeV a_v deficit sits in an a_v made of bonds 3.11, unbonded contacts 2.30 and cells
6.99 MeV. The TL relations give the 1/[2]² weight with one adjacent bond as well as two (E₁E₂E₁ = E₁ against
E₁³ = [2]²E₁), so the weight has no saturation dependence to act on light nuclei. Both gaps move to the cell
route of qou-h1e0. Bean stays open.
