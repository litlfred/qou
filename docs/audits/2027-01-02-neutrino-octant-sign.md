# The octant sign of the neutrino mixing version (F10), January 2, 2027

Research only: no PR, no page, number or label change. Task: Selected choice row 32, "neutrino mixing version"
(`F10` in `scripts/selected_choices.py`), recorded as "free, proved; the octant sign is what is left". Former owner:
the thread "Derive why flavour picks conductor 7" (audit `docs/audits/2027-01-01-selected-f2-f3-f10-attack.md`).
No measured value is used below, and no branch is chosen by which octant the data prefer.

Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoOctantSign.lean`
(namespace `QOU.StandardModel.NeutrinoOctantSign`).

## 1. What the octant sign is on main

F10 reads the lepton mixing matrix as U = N_e(z₁₂, z₂₃)† U_TBM / D_e (`BringCurvePMNSClosure`): N_e is the
nearest-neighbour skew-Cayley numerator of the charged-lepton generator, D_e = 1 + |z₁₂|² + |z₂₃|², and the
tribimaximal columns are (2, −1, −1), (1, 1, 1), (0, 1, −1). Main assigns

- |z₁₂| = a_e = h/[2]_q, or v·a_e with v = q^{1/2} at ribbon framing k_e = 1;
- the C₅ phase of z₁₂: Re z₁₂ = a_e c₅, Im z₁₂ = −a_e s₅, with 4c₅² + 2c₅ = 1;
- z₂₃ real, of modulus c_e = h/([2]_q[3]_q) or c_e/2, tied to k_e;
- a sign: z₂₃ = ε₂₃ |z₂₃|, ε₂₃ = ±1.

The sign ε₂₃ is "the octant sign". The Lean already calls it that (`F9F10BringDiscreteBitsAndOrientationLock`:
"PMNS 2–3 atmospheric octant sign ε₂₃"). The page block is `prose:dune-hyperk-octant-binary-pair`
(`folio/meqou-empirics/predictions-and-falsifiers/dune-hyperk-octant-binary-pair.md`). It shows Branch A
(k_e = 0, ε₂₃ = +1, upper octant, sin²θ₂₃ = 0.5574) and Branch B (k_e = 1, ε₂₃ = −1, lower octant,
sin²θ₂₃ = 0.4539), and says the pair (k_e, ε₂₃) "was reduced to two cases by matching the measured reactor angle".
The Selected row is ACCURACY.md row "Bring-curve A₄ 3×3 skew-Cayley PMNS (`F10`) & neutrino mass ratio (`F3`)",
footnote [75] ("`F10`: the two branches were kept by matching the reactor angle … `F10` Arm A upper-octant"),
written by `scripts/generate-accuracy-scorecard.py`. The same phrase is in the JUNO row of
`juno-ordering-and-mass-triad.md`.

The two readings give:

| | ε₂₃ = +1 | ε₂₃ = −1 |
|---|---|---|
| octant | upper (θ₂₃ > 45°) when \|z₁₂\|² < 2\|z₂₃\| | lower (θ₂₃ < 45°), always |
| sin δ_CP, J | negative | negative (sign J = sign Im z₁₂, unchanged) |
| reactor angle | larger: \|u_e3(+c)\|² − \|u_e3(−c)\|² = 16\|z₁₂\|²c | smaller |

The octant statement is exact. `pmns3_atmospheric_octant_factorization` gives
|u_τ3|² − |u_μ3|² = 4(1 − |z₂₃|²)(|z₁₂|² − 2 Re z₂₃). So ε₂₃ = −1 is always lower (`octant_of_minus`), and ε₂₃ = +1 is
upper exactly when |z₁₂|² < 2c (`octant_of_plus`). With main's moduli that condition is h[3]_q < 2[2]_q
(`upper_of_moduli`), which holds whenever 0 ≤ h ≤ 1/2 (`jm_condition`, from `pmns3_h5_jm_upper_octant_pos`). The
octant therefore depends on ε₂₃ alone: k_e moves the reactor angle, not the octant. As a check outside the Lean, all
four (k_e, |z₂₃|) combinations at q₀ give |z₁₂|² − 2 Re z₂₃ between −0.058 and −0.022 for ε = +1, and between +0.045
and +0.080 for ε = −1.

## 2. Is it a convention? No

- **It is a rephasing of the generator alone.** Flipping z₂₃ is conjugation of N_e by diag(1, 1, −1)
  (`flip_eq_tauRephase`). The mixing matrix of the flipped generator is the unflipped generator applied to the
  tribimaximal columns with their τ entry negated, up to a sign of the τ row, and that sign moves no |U_αi|²
  (`col_flip`). A convention must act on both factors at once: a rephasing of the lepton doublets multiplies
  N_e and U_TBM by the same phases. The flip acts on one factor only.
- **The sign is a basis-independent quantity.** Let t₂₃ = z₂₃ u_τ conj(u_μ), where u is a neutrino column. It is
  unchanged by every doublet rephasing (`stepInv23_rephase`) and by every phase of the column
  (`stepInv23_colPhase`). On the trimaximal column (1, 1, 1), t₂₃ = z₂₃; in the τ-flipped frame, whose column is
  (1, 1, −1), t₂₃ = −z₂₃ (`stepInv23_trimaximal`). So ε₂₃ is the sign of t₂₃, read the same way in every basis.
- **Relabelling μ ↔ τ is not available.** The generation labels are fixed by the ℤ/5 charges n·u, in mass order.
  The single-step rule allows the edges e–μ and μ–τ. After a swap the generator would need an e–τ edge, which the
  rule forbids. (Text only; this follows from the support rule in `docs/audits/2026-12-25-f10-z5-charge-rule-freedom.md`.)
- **The recorded sign conventions keep it.** N32 (q ↔ q⁻¹, h ↦ −h) fixes [2]_q and [3]_q, and c_e is odd in h, so the
  reading c[2][3] = ε h is preserved (`eps_n32`). N37 is complex conjugation, which fixes a real z₂₃ (`eps_n37`).
  The W0 antiparticle duality acts on the mixing matrix as the same conjugation. N45 fixes ribbon and Markov signs
  in the trace and does not enter the generator.
  `F10OctantLeptogenesisSymmetryBridge.f10_binary_pair_non_isomorphic_under_s5_n32_n37` already proves that no
  element of {id, P_μτ, N37, P_μτ∘N37, N32} maps Branch A to Branch B.

## 3. Free over a model of S0–S2

`octant_free (P : Prop) (hP : P) …` follows the pattern of `EWChoicesOverSMModel.rule1_free`. Both readouts,
z₂₃ = +c and z₂₃ = −c, satisfy the same `F10Shape`: nearest-neighbour support, the cleared modulus and C₅ phase of
z₁₂, z₂₃ real, and c[2][3] = h with (Re z₂₃)² = c². They give opposite octants. The axioms S0–S2 (`Axioms`) carry no
mixing datum, so `P := SMModel s k` with `sm_model s hs hf hk` gives the statement over the model. The one-line
corollary is

```lean
theorem octant_free_over_model (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1))
    (hf : (oneQDatum s).Flat) {k : ℤ} (hk : k ≠ 0) … :=
  octant_free (SMModel s k) (sm_model s hs hf hk) …
```

It is **not in the committed file**. Importing `EWChoicesOverSMModel` pulls in 154 QOU modules and 27
MathlibContrib modules, and there was no warm v4.35 QOU cache here with room on disk to build them. It belongs in
`EWChoicesOverSMModel.lean` when the file is next built. It adds no content, because `octant_free` holds for every
true `P`.

## 4. A smaller premise that fixes it

Main's C₅ phase of z₁₂ is a fifth root of unity: (c₅ − i s₅)⁵ = 1, with T₅(c) − 1 = (c − 1)(4c² + 2c − 1)²
(`c5_phase_fifth_root`). Suppose the same premise is read for the 2–3 step, so that the invariant phase of every
nearest-neighbour step, measured against the trimaximal column, lies in C₅ = μ₅. Then the real step has phase
(ε₂₃, 0) ∈ μ₅, which forces ε₂₃ = 1 (`real_fifth_root_eq_one`, `c5_reading_fixes_eps`), because −1 is not a fifth
root of unity (`neg_one_not_fifth_root`; 5 is odd). With ε₂₃ = 1, the relative phase of the two steps is
c₅ + i s₅, one ℤ/5 step. With ε₂₃ = −1 it would be −(c₅ + i s₅) ∉ μ₅ (`relative_phase`). The
2026-12-25 charge-rule audit had already noted that main's relative phase is exactly one ℤ/5 step.

So ε₂₃ cuts to one yes-or-no question about a premise that is already counted: **does the C₅ phase premise cover
both steps, or only z₁₂?**

- Yes: ε₂₃ = +1 and the octant is upper, derived with no data.
- No: ε₂₃ is free (§3), and both branches should be shown.

Either way, k_e ∈ {0, 1} is still chosen by the reactor angle. It does not move the octant, but it does move θ₁₃
and θ₁₂. So fixing ε₂₃ does not by itself remove F10 from the count.

The reading "the phase lies in μ₅" is a new reading, not a derivation from S0–S2. It agrees with the branch the page
shows (A). That agreement is not why it is offered, and it must not be adopted for that reason. It comes from the
structure: the 1–2 step's phase is in μ₅, and the ℤ/5 charges of the single-step rule give every edge the same
ℤ/5 character.

## 5. Verdict

Not a convention, and not derived from S0–S2 with the counted choices (N32, N37, N45, W0 and the Bring A₄ columns
all leave it fixed). **Proved free** over any true premise: two readouts, opposite octants (`octant_free`). It is
**reduced** to one reading of an already-counted premise (the C₅ phase for both steps ⇒ ε₂₃ = +1). The remaining
choice of the pair is k_e, which the reactor angle still selects.

## 6. Lean

File `QOU/StandardModel/NeutrinoOctantSign.lean` imports only `QOU.StandardModel.BringCurvePMNSClosure`, which
depends only on Mathlib. It contains:

- `tauRephase`, `flip_eq_tauRephase`, `negTau`, `col_flip`
- `stepInv23`, `stepInv23_rephase`, `stepInv23_colPhase`, `stepInv23_trimaximal`, `eps_n32`, `eps_n37`
- `normSq_real`, `octant_of_minus`, `octant_of_plus`, `upper_of_moduli`, `jm_condition`
- `F10Shape`, `octant_free`
- `pow5`, `c5_phase_fifth_root`, `real_fifth_root_eq_one`, `neg_one_not_fifth_root`, `c5_reading_fixes_eps`,
  `relative_phase`
- `octant_nonvacuous` (over ℤ: cleared octant differences +24 and −72 at z₁₂ = (1, 1), z₂₃ = ±2)

It has no placeholder proof, no new axiom, no `Matrix` (the 3×3 structure is `CkmMat3`), no `LinearMap`, no
fraction, no measured value and no `classical` tactic. Compiled with no errors and no warnings on Lean v4.35.0
(`~/.elan/toolchains/leanprover--lean4---v4.35.0`, `lean` run directly, Mathlib oleans from
`cat/folio-assistant-sci/lake-cache/mathlib-v4-35-0`, with `.ir` and `.ir.sig`). The three QOU imports
(`ComplexSkewCayleyJarlskog`, `BringCurveCKMHierarchy`, `BringCurvePMNSClosure`) were compiled the same way first.
`#print axioms`: `propext` and `Quot.sound`, plus `Classical.choice` in the order results (`octant_free`,
`upper_of_moduli`, `jm_condition`), which comes from Mathlib's ordered-ring lemmas used by `linarith`.

## 7. Page text that would change (only after an owner card)

1. `dune-hyperk-octant-binary-pair.md`, first paragraph. Current: "The four real parameters of the mixing matrix
   are named assignments (an open neutrino-sector assignment), and the discrete pair $(k_e, \varepsilon_{23})$ was
   reduced to two cases by matching the measured reactor angle."
   - With the C₅ reading: "… are named assignments. The octant sign $\varepsilon_{23}$ is fixed to $+1$ by reading
     the $C_5$ phase premise for both nearest-neighbour steps ($-1$ is not a fifth root of unity; Lean
     `c5_reading_fixes_eps`), and the framing $k_e$ was chosen by matching the measured reactor angle."
   - Free version: "… The octant sign $\varepsilon_{23}$ is free: two readouts that agree on every premise give
     opposite octants (Lean `octant_free`), and it is not a sign convention (`stepInv23_trimaximal`). The framing
     $k_e$ paired with each sign was chosen by matching the measured reactor angle."
2. ACCURACY footnote [75] (from `scripts/generate-accuracy-scorecard.py`). "`F10`: the two branches were kept by
   matching the reactor angle." becomes "`F10`: the octant sign is free (`NeutrinoOctantSign.octant_free`) [or:
   fixed by the C₅ reading, `c5_reading_fixes_eps`]; the framing $k_e$ was kept by matching the reactor angle."
3. `juno-ordering-and-mass-triad.md`: the same phrase, changed the same way.

## Literature checked

- Held library: `library/*/sections` grep for "octant", "tri-bimaximal/tribimaximal" and "mu-tau": one
  unrelated hit (arXiv 1108.2164, walk counting). Nothing on point.
- Cited on the page and checked for role: Harrison–Perkins–Scott 2002 (TBM), Albright–Rodejohann 2009 (TM₂),
  Antusch–King 2005 (charged-lepton corrections), King 2012 (TB-Cabibbo), Antusch–Maurer 2011.
- Known from the literature, recalled and not re-fetched in this session: in charged-lepton-correction models
  U = U_e† U_TBM, a 1–2 correction alone pulls θ₂₃ slightly below maximal, and the sign of a 2–3 charged-lepton
  angle relative to the neutrino-side maximal rotation sets the octant. That sign is a free discrete parameter of
  such models (e.g. Marzocca–Petcov–Romanino–Sevilla 2013; Girardi–Petcov–Titov 2015 sum rules). μ–τ reflection
  symmetry (Harrison–Scott 2002; Grimus–Lavoura 2004) forces θ₂₃ = 45°, which both branches break. This matches
  §1–§3. No source derives the sign from a fifth-root-of-unity phase rule. The §4 reduction is this model's own.

## Owner decision (2027-01-02 16:20:40Z)

Carl tapped *"Name it free, show both"* on "The neutrino octant sign is proved free; how should the pages read?"
(decision cmsg_01CLiYvjTLE97k3bqmy2GDQMBdByyRgJugfkiWMmNmpxPr). Consequence: "Both octant branches stay; pages say
the sign is proved free and not a convention. No number moves." The free-version edits 1–3 of §7 are applied in the
PR from `claude/octant-sign-free-2027-01-02`; the clause that k_e was chosen by the reactor angle stays.
