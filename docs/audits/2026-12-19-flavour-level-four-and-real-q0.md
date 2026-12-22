# Why level 4, and why the D₄ condensation has no real-q₀ analogue (Dec 19 2026)

This note follows PR 16010 (`docs/audits/2026-12-19-flavour-w-as-a-local-module.md`). There,
SU(3)₁ and its non-self-dual W came out as the local modules of L₀ ⊕ L₄ in SU(2)₄. Level 4 was
chosen by asking for a restriction of dimension 3. This note asks whether that level can be
derived, and whether the construction has a counterpart at the real aether parameter q₀.

- Preregistration: `computations/eightfold_way/PREREGISTRATION_flavour_level_four.md` (`ad8f52590d`).
- Probe: `flavour_level_four_probe.py`, witness `flavour-level-four.witness.json`, 15/15 pass,
  exact arithmetic.
- Lean: `QOU/EightfoldWay/FlavourLevelFourConformal.lean`, sorry-free, standard axioms only.

## Literature

- Conformal embedding SU(2)₄ ⊂ SU(3)₁: Schellekens–Warner 1986; Bais–Bouwknegt 1987;
  Di Francesco–Mathieu–Sénéchal §17.7.
- Dynkin index of the spin-j representation: Dynkin 1952.
- Simple-current and étale-algebra criteria: Kirillov–Ostrik 2002 (corpus K1).
- Corpus: `FlavourEvenPartLevel.lean` (#15641) already records that k = 4 is the pointed ℤ/3 case,
  "SU(3)₁ after condensing L₄". It selects k = 5 for the three *generations* by requiring no
  invertible simple. That is a different reading of W from the colour W here, and the two are
  consistent. The genus-4 coincidence in `2026-05-24-rt-level-selection-…` is not used.

## A. Level 4 is the embedding index of W = Sym²V

| # | Statement | Status |
|---|---|---|
| A1 | The 3-dimensional su(2) representations have Dynkin indices 4 (spin 1), 1 (spin ½ ⊕ 0) and 0. Only spin 1 is irreducible. | Derived (`dynkin_half_and_one`, `dynkin_three_dim`) |
| A2 | SU(3)_ℓ restricted along W = Sym²V is SU(2) at level 4ℓ. | Cited (Dynkin's level rule), with index 4 derived |
| A3 | The central charges 3k/(k+2) and 8ℓ/(ℓ+3) with k = 4ℓ agree iff ℓ = 1, so k = 4 and c = 2. The index-1 embedding is never conformal. | Derived (`conformal_iff_level_one`, `central_charge_two`, `index_one_never_conformal`) |
| A4 | Of the D-type levels k = 4n of PR 16010, only n = 1 is conformal into SU(3)_n. | Derived (probe) |

**What changes.** The input "restriction of dimension 3" becomes two structural inputs:
- W is an irreducible 3-dimensional su(2) module, from N34 and W = Sym²V;
- the condensation is conformal, meaning the local modules are all of SU(3)_ℓ.

With these two inputs, k = 4 follows. The identification W = Sym²V itself remains an input.
Scope (a): this derives the level from those inputs. It does not show that the inputs are forced.

## B. No real-q₀ analogue

| # | Statement | Status |
|---|---|---|
| B1 | For 1 < q and j ≥ 1, the twist square q^{j(j+2)} of L_j exceeds 1. So no L_j with j ≥ 1 is a summand of a connected étale algebra at real q. | Derived (`twist_sq_gt_one`); the étale criterion is cited (KO) |
| B2 | For 1 < q, q⁴·[5]_q > 5q⁴, so L₄ is not invertible. The probe checks [j+1]_q > j+1 for every j ≤ 20 as a sum of squares. | Derived (`dim_L4_gt_five`) |
| B3 | The D₄ algebra L₀ ⊕ L₄ has no counterpart in the semisimple category at real q₀. | Scope (b). Invariant: twist growth, B1 |

**Scope of B3.** B3 excludes condensation inside Rep U_q(sl₂) at real q. It does not exclude
reaching W at q₀ by another route. Two such routes are left open:
- specialising from the cyclotomic field where the condensation lives;
- a non-semisimple or Galois-twisted category.

## Open

- Why W = Sym²V: the identification of the colour W with the symmetric square of the weak
  doublet is the remaining input.
- A route from the root-of-unity construction to real q₀. B3 says it cannot be a condensation
  at real q.
