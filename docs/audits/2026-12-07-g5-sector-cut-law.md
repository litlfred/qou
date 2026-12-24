# Does the isospin energy read the bond tree? The cut law in an isospin sector (gap G5, 2026-12-07)

Follow-up to `2026-12-07-bond-count-extensivity.md` §7 (gap G5) and to the class `UqSU4CasimirOfYoungShape`.
Scope (b): one derived statement and one no-go, both exact; nothing is wired and no measured value enters.

- Lean: `QOU/Nuclear/SectorCutLaw.lean`, `QOU/Nuclear/QContentPowerSum.lean`. Both sorry-free; axioms
  `propext`, `Classical.choice`, `Quot.sound` only (`firstOrder_trace` needs only `propext`, `Quot.sound`).
- Exact probe: `computations/probes/g5_sector_cut_law/probe.py`, output `probe.out`, symbolic `q` (sympy), no floats.
  Preregistration `PREREGISTRATION.md` committed first (f147869e2). All five tests passed.

## 1. Question

`chain_tr` (`AtomWordCutTrace.lean`) proves that the Markov trace of a chain word is the product of the traces of
its pieces, so `ln tr` is additive over the `A` nucleon blocks and the `A − 1` bond cubes. G5 asks whether the
isospin energy reads that bond structure. The isospin energy lives in one sector `T`, so the question is whether
the cut law survives when the trace is resolved into sectors.

## 2. Literature first

- **Markov trace as a weighted sum of characters.** Jones, *Hecke algebra representations of braid groups and
  link polynomials*, Ann. of Math. 126 (1987) 335–388, §§5–6: the Ocneanu trace is `Σ_λ w_λ χ_λ` with weights
  fixed by the Markov property.
- **Restriction across a cut.** For generic `q` the restriction of the Specht module `S^λ` of `H_n(q)` to
  `H_m(q) ⊗ H_{n−m}(q)` follows the Littlewood–Richardson rule, by the Tits deformation theorem
  (Geck–Pfeiffer, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras*, 2000, §§7.4, 8.1;
  Dipper–James, Proc. LMS 52 (1986) 20–52). For two rows this is the Clebsch–Gordan rule of `U_q(sl₂)` under
  Jimbo's q-Schur–Weyl duality (Jimbo, Lett. Math. Phys. 11 (1986) 247–252). So
  `χ_λ(ab) = Σ c^λ_{μν} χ_μ(a) χ_ν(b)`: a sum, not a product.
- **Jucys–Murphy elements.** The symmetric functions of the Jucys–Murphy elements are central in `H_n(q)` and act
  on `S^λ` through the box contents (Dipper–James, Murphy; Mathas, *Iwahori–Hecke Algebras and Schur Algebras of
  the Symmetric Group*, AMS 1999, ch. 3).
- **Centre of `U_q(gl_N)`.** Its central characters are the symmetric functions of the shifted weights
  (quantum Harish-Chandra isomorphism: Rosso, Duke Math. J. 61 (1990); Tanisaki, 1992; Jantzen, *Lectures on
  Quantum Groups*, AMS 1996, ch. 6).
- **Physics form.** In shell-model language the same statement is that isospin recoupling across a cut uses
  Clebsch–Gordan (or 6j) coefficients, so a sector energy is not a sum of piece energies beyond first order in
  the interaction (standard angular-momentum recoupling; see Bohr–Mottelson, *Nuclear Structure* Vol. I, 1969, appendix 1A). Here it is a theorem about the
  Hecke algebra, not an input.
- **Corpus.** `BondCountExtensivity.lean` (`sum_conj_trace`, `bond_average`), `IsospinTwistWrithe.lean`,
  `AtomWordCutTrace.lean` (`cut`, `chain_tr`), `UqSU4CasimirContentIdentity.lean` (classical content identity).

## 3. Result: the bond reading is exact at first order and fails at full order

| statement | Lean | probe |
|---|---|---|
| With `ε² = 0`, `∏ₑ (1 + ε Xₑ) = 1 + ε Σₑ Xₑ` | `firstOrder_prod` | — |
| A functional with one value on all bond letters gives `φ(∏ₑ(1 + εXₑ)) = φ(1) + ε·\|E\|·φ(X)` | `firstOrder_trace` | P4 |
| A two-dimensional representation `ρ` of `H₄(q)` with `T₁ = T₃` (relations proved) | `rho1_quadratic`, `rho2_quadratic`, `rho_braid` | P2 |
| **Cut defect:** `2 tr(T₁T₃) − tr(T₁) tr(T₃) = (q + q⁻¹)² = [2]_q²` | `sector_cut_defect` | P1 |
| **No-go:** the normalised trace `tr/2` is not multiplicative across the `2 \| 2` cut when `[2]_q ≠ 0` | `sector_cut_ne` | P1 |
| The Markov (quantum) trace over all sectors keeps the cut | (corpus `cut`) | P3 |

The probe builds `H₄(q)` from the Jimbo R-matrix on `(C²)^{⊗4}` and reads the sector characters from weight-space
traces (`χ_T = tr_{W_T} − tr_{W_{T+1}}`). The `T = 0` sector has dimension 2 and the same character as `ρ` on
`T₁, T₃, T₁T₃, T₁T₂` (P2). This identification is checked in the probe, not in Lean. Physically, the `T = 0`
sector of four nucleons is the α-particle channel, and the cut is the split into two deuteron-like pairs.

**First order (P4).** For the tree of bonds `T₁, T₂, T₃` on four strands, the `ε¹` coefficient of
`χ_T(∏(1 + εXₑ))` is `|E|·χ_T(T₁)` in every sector: `3q − 3q⁻¹` (T = 0), `6q − 3q⁻¹` (T = 1), `3q` (T = 2).
The connected term for two adjacent bonds, `f·χ(T₁T₂) − χ(T₁)χ(T₂)`, is `−(q² + q⁻²)` at T = 0,
`−(q² − 1 + q⁻²)` at T = 1 and `0` at T = 2. So additivity over bonds stops at first order in every sector with
more than one state.

**What this settles for G5.**

- The bond reading is exact for the **first-order** functional, `d/dε ln χ_T(∏ₑ(1 + εXₑ)) at ε = 0 = |E|·χ_T(X)/f_T`,
  for any bond graph. With the cited Frobenius ratio (`bond_average`), the isospin part is
  `|E|·T(T+1)/binom(A,2)` up to the factor `(q + q⁻¹)`. A tree has `|E| = A − 1`, which gives `c = 2` exactly
  (`tree_weight`).
- At **full order**, `ln χ_T` is not additive over the pieces. The sector trace couples the pieces through the
  Clebsch–Gordan sum, so the exact sector energy of the ruled word is a transfer over isospin labels along the
  bond tree, not a sum over bonds. Only the Markov weighting over all sectors restores the product
  (`chain_tr`), and that trace carries no isospin label.
- So G5 is now a choice between two functionals, not a missing proof: the isospin energy reads the bond count
  exactly if it is the first-order (expectation of a bond-sum operator) functional, and it does not if it is the
  full sector log-trace. Which one the binding pipeline uses is a ruling for the owner.

## 4. The q-Schur–Weyl content identity, and the Casimir class

With `ℓᵢ = λᵢ − i` (rows from 0) and `[c]_q` the symmetric q-integer,

`(q − 1)(q − q⁻¹) · Σ_b [c(b)]_q = Σᵢ (q^{ℓᵢ} + q^{1−ℓᵢ}) − Σᵢ (q^{−i} + q^{1+i})`  (`jmContent_powerSum`).

It is the q-analogue of `UqSU4CasimirContentIdentity` and holds over any commutative ring with `q·qi = 1`, written with no negative powers (`q^{ℓᵢ} = qˡ qiⁱ`) (P5 checks it on all 53
shapes with at most 4 rows and 8 boxes). A zero row adds nothing (`rowPow_zero`), so the sum can run over any
`N ≥ λ.length` rows. The right side is a symmetric function of the shifted rows, which is the form a central
character of `U_q(gl_N)` takes under the quantum Harish-Chandra isomorphism (cited, not proved here).

Two facts about the class `UqSU4CasimirOfYoungShape`:

- **It is vacuous as stated.** Its `casimir` is a free function, and `casimir = 2·jmContent` satisfies it at every
  `q` (`uqSU4_instance_twice_jm`). The class therefore says nothing about `U_q(su₄)`. Anything that "rests on the
  class" (for instance the comparison column of `2026-12-05-uq-casimir-comparison-column.md`) rests on the choice of
  `casimir`, not on a hypothesis.
- **The power-sum Casimir satisfies it up to the factor `(q − 1)(q − qi)`** (`jmContent_diff_powerSum`, division-free). What stays cited is that a
  central element of `U_q(gl₄)` has the eigenvalue `Σᵢ (q^{ℓᵢ} + q^{1−ℓᵢ})` on `V(λ)` (Harish-Chandra, with the
  half-integer conventions of the source).

A restatement of the class that pins `casimir` to a named central element would make it a real hypothesis. That
changes a corpus statement, so it waits for the owner.

## 5. Not addressed

- `TwistGroundState` (G5a, G5b) in `IsospinGroundBlock.lean`. G5b is a ground-state principle, which is a ruling
  (owner card 2026-12-03, "Wait for the exchange sign"), not a theorem.
- `SpinReadingPShellPair`.
- Any energy in MeV.
