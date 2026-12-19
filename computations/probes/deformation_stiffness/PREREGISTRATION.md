# Preregistration: deformation stiffness for the deformed shell energy (T18)

Thread "Pinpoint outstanding decay, binding and mass errors", 2026-12-14. Owner card 21:05Z: "Both: file beans, then stiffness" (bean qou-hgo4). This builds on PR #14257 (T13 and T16), which is stacked under this branch until it merges. Written before any T18 run.

## Literature and corpus

- **Bohr–Wheeler (1939).** A small quadrupole distortion α₂ of a charged drop costs E_def = [(2/5)E_s − (1/5)E_C]·α₂². Hasse–Myers (1988) give the geometry.
- **Strutinsky / Brack et al. (1972).** The equilibrium shape minimises E_macro(β) + δE_shell(β).
- **Corpus.** `DeformedShellQuadrupole.lean` proves the Bohr–Wheeler algebra (stiffness > 0 iff E_C < 2E_s) and cites the formula. It notes that the corpus has no *derived* E_s and E_C.
- **Production arm_4 already computes the Bohr–Wheeler coefficient from its own model quantities.** That is c2_bw = max(0, (2/5)·a_surf·A^(2/3) − (1/5)·E_C), with a_surf from the FCC-cluster fit and E_C its own Coulomb term.
  - **It adds this coefficient with a binding-gain sign:** db_def = +(y20/2)·c2_bw·β₂², where y20 = 5/(4π). The block text calls it "prolate quadrupole relaxation".
  - In Bohr–Wheeler and Brack the same quantity is a **cost**.
  - That sign is a modelling question, recorded here and not changed.
- **Sibling routes (thread "Work the open-problem attack strategies", owner "try all").** These are not run here; they are listed in the plan:
  - (1) fill FCC sites inside R(1 + βY₂₀) and take ∂²E/∂β² of arm_4's own energy, averaged over offsets and orientations;
  - (2) prove the Bohr–Wheeler geometry in Lean.

## T18: Brack minimisation with arm_4's own stiffness

For each of the 2,477 nuclides, on the T13 grid β ∈ {0, 0.05, …, 0.55}, set
E(β) = (y20/2)·c2_bw(Z, A)·β² + δE_Z(β) + δE_N(β),
with c2_bw from production a_surf = 15.9266 MeV and production E_C (c = 1). β_min = argmin E(β).

Then rerun the T13 arms with the shell term at β_min: **Rm** (ratio) and **Fm** (full). As in T16, db_def keeps arm_4's β₂. Scoring is as T13: binding median, Q_α, Q_β, Pb Q_α, the Z = 82 spike, rare earths and actinides.

**Predictions:**
- **P18a.** Spearman ρ(β₂_arm4, β_min) > 0.53 over bulk nuclides, better than the zero-stiffness β* of T16.
- **P18b.** The magic-adjacent median β_min ≤ 0.05, and the rare-earth median β_min lies in [0.15, 0.35].
- **P18c.** Rm keeps |Pb Q_α| ≤ 1.5 MeV, with Q_α ≤ 18.94 % and Q_β ≤ 10.13 % (within 0.5 points of production).
- **P18d.** Fm's binding median is below F*'s (0.865 %).

If P18c holds, the deformed shell energy with arm_4's own stiffness keeps the Pb repair without costing the decay medians. It would be a candidate for an owner card, not wired. If it fails, the stiffness value is not enough, and routes (1) and (2) of the plan follow. Diagnostic only; float64 levels as in D18.

## Addendum 1 — T19: arm_4 with the proved Bohr–Wheeler quadrupole energy

Owner card 2026-12-14 23:09Z: "Preregistered probe, both fixes". Written and committed before any T19 run.

**Why.** PR #14435 proves that the second-order quadrupole energy is E_def = c2_bw·α₂², with c2_bw = (2/5)E_s − (1/5)E_C. It is a cost: the drop resists deformation when E_C < 2E_s. Here α₂² = y20·β₂² with y20 = 5/(4π). The Coulomb half is conditional on the cited layer decomposition. arm_4 instead adds db_def = +(y20/2)·c2_bw·β₂² = +½·c2_bw·α₂² to the binding. That is half the proved magnitude, and with the opposite sign. The lattice probe (PR #14459) confirms the coefficient comparison.

**Arms.** Only arm_4 is changed, and only in its quadrupole part, which becomes f·(y20/2)·c2_bw·β₂². Everything else is production, with arm_4's own β₂ and β₄. The β₄ term and `comp_42` are left as they are, because the proof covers only l = 2.
- **K0:** f = +1 (production; control).
- **K2:** f = +2 (full proved magnitude, production sign).
- **KS:** f = −1 (production magnitude, cost sign).
- **K2S:** f = −2 (the proved energy as a cost: −c2_bw·α₂² of binding).

**Scoring** is as in T13:
- binding median (2548), Q_α median (1051), Q_β canonical median (1009);
- rare-earth median dB (Z 62–70, N 90–104) and actinide median dB (Z 90–96, N 140–150), where dB = B_pred − B_AME.

**Predictions:**
- **P19a.** K0 reproduces production's three headline medians to the digits printed.
- **P19b.** K2 raises both regional median dB values, i.e. more overbinding, and worsens the binding median.
- **P19c.** KS and K2S lower both regional median dB values, and K2S lowers them more than KS does.
- **P19d.** No arm improves all three headline medians over K0 at once. This is the T18 compensation reading: arm_4's decay accuracy rests partly on the sign it uses.

Diagnostic only: nothing is wired, and a change to production needs its own owner card.
