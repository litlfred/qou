# Epic qou-dk7p: triage of seven children (volume, positivity, associator, base ring, fluid dynamics)

Date 2026-12-03. Branch `claude/dk7p-volume-baseRing-2026-12-03`, cut from `origin/main` at
`7d3442341`. All counts below were measured on that commit in this session; re-measure before
quoting them.

## Summary

| bean | class | this session |
|---|---|---|
| qou-qcip (volume via Bloch class) | mostly done on main; one gap closed here | new `TriangulationBlochClass.lean` (2–3 Pachner invariance) |
| qou-pc7n (per-N positivity certificates) | research, open | no new work; status below |
| qou-rc4t (real-closed / Tarski route) | research, open; N > 24 is mechanical | no new work |
| qou-3fdg (rational Drinfeld associator) | research, open (Drinfeld's H⁴ question) | no new work |
| qou-w4la (§7c generic R) | ongoing; the audit's measured state has moved | measurement below |
| qou-38vi (Haar files use Field) | needs an owner choice about the audit tool | options below |
| qou-gvuu (fence fluid dynamics) | needs an owner choice; option 8.3 is mostly in place | options below |

## qou-qcip: hyperbolic volume via the Bloch group

Option 4.1 of the epic (Bloch class with algebraic shapes, regulator only at the comparison) is
already realised on `main`, mostly under bean `qou-35a8`:

- algebraic classes, outside `QOU/Transcendental/`: `PreArchimedeanBloch` (`P(F)`, `B(F)`,
  `fig8Class`), `WhiteheadBlochClass`, `TwistKnotNahm` (5₂), `NeumannZagierBloch`, `RaLSymplectic`;
- the regulator, behind the boundary: `Transcendental/MassTheory/NahmRegulator.lean`
  (`regulator : PreBloch ℂ →+ ℝ`, `regulator_fig8Class`), `WhiteheadRegulator`,
  `LeptonBundleRegulator`;
- `scripts/transcendental-boundary-audit.py`: 5151 modules, **0** outside the boundary use a
  transcendental or analytic API. Of the 41 files named Hyperbolic*/Orthoscheme*/Lobachevsky*/
  Mostow*, 31 are under `QOU/Transcendental/`.

Gap closed here: nothing stated that the shape class of a triangulation is independent of the
triangulation. `QOU/MassTheory/TriangulationBlochClass.lean` (new, sorry-free) proves:

- `shapeClass_pachner23`: the three-tetrahedron side `x, y/x, (1−x)/(1−y)` and the two-tetrahedron
  side `y, (1−x⁻¹)/(1−y⁻¹)` of a 2–3 move have the same class in `P(F)`, for any other tetrahedra;
- `regVolume_pachner23`, `regVolume_sum`: for any additive `reg : P(F) →+ M`, the volume
  `reg(∑[zᵢ])` is 2–3 invariant and additive; no property of `reg` beyond additivity is used;
- `shapeClass_fig8_mem_blochGroup`, `shapeClass_whitehead_mem_blochGroup`: the 4₁ (shapes ζ, ζ) and
  Whitehead (shapes i, i, i, i) triangulations have classes in `B(F)`.

Cited, not formalised: that a 2–3 move changes shapes by exactly this pattern, and that these are
the geometric triangulations. Verification: `lean -DautoImplicit=false -s 65536` exit 0 on the file
and its cone (`ThreeSubstantiveMathlibFillers`, `PreArchimedeanBloch`, `WhiteheadBlochClass`),
Mathlib oleans from the restored cache; `#print axioms` on all five main theorems: `propext`,
`Classical.choice`, `Quot.sound`.

What stays for qcip: `Confinement/MostowRigidity.lean` still carries `volume : ℝ` as a class field
outside the boundary. It uses no transcendental API, so the boundary audit does not count it.
Restating it as (class in `B(F)`, regulator symbol) would change an existing statement, so it
waits for the owner (see the decision below).

## qou-38vi: Haar files and the base-ring audit

The claim in the bean holds: `HaarMomentKernel`, `OqSU2HaarPositivity`, `PickKernelSOS` divide by
q-integers `[k+1]_{q²}` and by Pick denominators `1 − xy`, and their positivity statements need an
ordered field. The division-free parts are already over `CommRing`.

New measurement: `scripts/base-ring-audit.py --check` on main is red well beyond these files.
Before `--shrink`: 712 NEW and 14 GREW entries, 14 STALE. After a trial `--shrink` (not kept;
it admits modules that left the transcendental baseline): **600** (file, class) entries over
**399** files still exceed the baseline. The Haar files are among them as NEW. The baseline was
last changed 2026-12-02. So the audit cannot currently tell an intrinsic field from a gratuitous
one, and the "warn-only GREW" status of the bean is now a 399-file red.

Decision for the owner: how should an intrinsic field be recorded?

1. **An `accepted` list in the baseline with a reason per file** (recommended). Cost: about 30 lines
   in `base-ring-audit.py` plus a JSON field. Risk: the list becomes a way around the ratchet; limit
   it by requiring a one-line reason that names the quotient. Commits to: every accepted file stays
   reviewable in one place.
2. **Restate the Haar moments over `CommRing` with the q-integers as given units** (`[k+1]_{q²} ∈ Rˣ`).
   Cost: rewriting four files. Risk: the positivity parts still need an order, so the Field binder
   moves rather than disappears. Commits to: nothing beyond these files.
3. **Do nothing.** The audit stays red, which makes it unusable as a ratchet.

## qou-w4la: generic R

The same measurement is the current state of w4la: 399 algebraic-side files exceed the base-ring
baseline after admission, largest in `QOU/MassTheory` (71), `QOU/Nuclear` (41),
`QOU/Observations` (37), `QOU/BraidsAndKnots` (33), `QOU/FluidDynamics` (27),
`MathlibExt/Electrical` (23). Running `--shrink` and draining by directory is mechanical, but the
baseline belongs to the post-merge QA lane; not changed here.

## qou-gvuu: fluid dynamics

Measured: 75 Lean files under `QOU/FluidDynamics/`, 18 under `QOU/Transcendental/FluidDynamics/`;
0 of the 75 use a transcendental or analytic API (boundary audit), but 39 still mention `ℝ`
(order and division only). The content chapter `fluid-dynamics/` has 489 files.

So option 8.3 (fence the analytic part outside the core) is in place for Lean. Options:

1. **8.3, recorded as done** (recommended): the analytic statements are behind the boundary; the 39
   `ℝ` files move into the w4la base-ring drain. Cost: none now. Commits to: the q-NS chapter stays
   a real-analytic model, compared through cuts.
2. **8.2 formal solutions**: restate q-NS solutions as formal power series in time over `ℚ(q)`.
   Cost: large (a new solution notion; 75 files). Commits to: the chapter's existence claims become
   formal-series claims.
3. **8.1 Jackson q-difference lattice**: replace derivatives by Jackson derivatives on a q-lattice.
   Cost: largest; changes the model. Commits to: a different discretisation of the chapter.

## qou-pc7n, qou-rc4t, qou-3fdg: research, unchanged

- pc7n: 4₁ positivity for every N and every Galois conjugate is proved on main; 8₁₈ / 10₁₂₃
  uniform-in-N is open (last step merged #10354, N = 3 unit-part reduction).
- rc4t: floors of ⟨4₁⟩_N for N = 3..24 proved; N > 24 is mechanical (about 3 min of elaboration per
  8 levels); the N → ∞ limit is the open part.
- 3fdg: a rational associator follows from a group-like K-associator tower (sorry-free chain,
  #9801–#9820); dropping that hypothesis is Drinfeld's open H⁴ question (1991, p. 854).

No new work on these three in this session.
