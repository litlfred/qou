# α: what is given, what follows, what is assumed (2026-12-24, corrected; checked against main on 2026-12-26)

Issue #18833. Lean: `QOU/Observations/CouplingNotFixedByAxioms.lean`, `QOU/Transcendental/Observations/CouplingRange.lean`.

**Correction.** The first version of this note said that the postulates leave α open. That used only the three definitions and left out the calibration of q, the named choices and the owner's rulings, which count as given. With them, the paper's formula gives one number.

## 1. Given

| Input | Status | Source |
|---|---|---|
| q₀ | calibration Cal_q, at present through the proton/electron mass ratio | `three-calibration-discipline` |
| α = q⁻¹/([9][10]) is the coefficient of the Coulomb term: −αS in the Lagrangian, +αS in the energy, S = QPair·hol | ruling, 2026-11-22 | `owner-rulings.md` |
| The factor q⁻¹ is one forward horizontal jet step | ruling, 2026-12-21 | `owner-rulings.md` |
| The abelian term −¼B² of the photon field, canonically normalised | conditional, row 1 | `intro-sm-26-parameters`, with N63 and N64 |
| The canonical form is the two-loop fixed point (Form C); the one-loop Form B is kept beside it | ruling, 2026-12-15; the block is a conjecture | `alpha-em-two-loop-bloch-schwinger` |

## 2. What the formula gives once q is calibrated

At q₀ = 1.1099785828 the tree term is 1/α = q₀[9][10] = 136.8232. No input is free in it. The conjectured fixed point adds a zero mode, a one-loop term and a two-loop term to this.

## 3. Assumed in the formula, not derived

| Part | What the paper says |
|---|---|
| The indices 9 and 10 | Crossing numbers of T(2,9) and T(3,5), selected by asking a force carrier to have the genus of Bring's surface. "The selection rule is a hypothesis" (`force-carrier-bring-uniqueness-proof`) |
| Dividing by the product [9][10] | The definition of α in `em-coupling-projection` |
| That this α is the size of the force between two charges | The charge premise, open: `bohr-model-closure` item 4 and `e-hartree-categorical-derivation` item 3 |
| The zero mode 2/(3π), the one-loop factor and its normalisation | Hypotheses of `em-coupling-fixed-point` and `alpha-em-two-loop-bloch-schwinger`. Its trace domain (former F8) now belongs to the choice N34 |
| The α² term | Conjecture; its coefficient is the free factor F7 |

## 4. Proved here: the calibration cannot be dropped

These statements are about the definition of a quantum observable universe alone, with q not calibrated. q is s^k for the twist scalar s, with any k ≥ 1.

| Statement | Where it holds | Lean name |
|---|---|---|
| Every admissible unit s is the twist scalar of some model | commutative Noetherian ring | `exists_model_twistScalar` |
| A function of s with one value on all models is constant on admissible units | commutative Noetherian ring | `eq_const_of_forall_model` |
| q[9][10] ≥ 90q | linearly ordered commutative ring, q ≥ 0 | `inverseCoupling_ge` |
| No single α satisfies the defining relation in every model | linearly ordered commutative ring with 6 a unit and units above every bound, for example ℚ | `not_exists_coupling` |
| Every real 1/α > 90 occurs in some model | ℝ | `exists_model_inverseCoupling_eq` |

"Admissible" means that s, s − s⁻¹ and 6 are units and s^k ≠ 1 for k ≥ 2. The Lean structure does not contain the condition on Chern classes. The proofs have no `sorry` and use only Lean's three standard axioms.

So q is a genuine input: it cannot be computed from the definition. This says nothing against the formula at the calibrated q.

## 5. Next step

Derive the charge premise: from the source of the field, why the coefficient of Q_A Q_B is q⁻¹/([9][10]). The canonical action, which is the trace of the square of the Dirac operator, has no term quadratic in the curvature, so the field energy has to come from row 1; that side is with the thread on the nuclear charge distribution. #18363 gives 1/r once the field energy is the nearest-neighbour one.

## Literature

- The models are graded categories braided by a bicharacter (Joyal and Street 1993; Kassel, *Quantum Groups*), where q is free by construction.
- For the fusion rules of SU(N), Kazhdan and Wenzl (1993, `kazhdanwenzl1993`) describe the tensor categories by a parameter q together with a twist. Neshveyev and Tuset ([arXiv:1305.6949](https://arxiv.org/abs/1305.6949)) realise the twisted ones for each q > 0 as quantum groups.

Only the abstract of the last paper was read. The other statements are from the paper's bibliography and general knowledge.
