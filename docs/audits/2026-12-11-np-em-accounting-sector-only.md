# The n–p EM term is not additive to the R2 cell; the −1.33 % has no named source left (2026-12-11)

Thread "Derive the n–p splitting size". Scope (a): nothing wired, no scored row moves.
Lean: `QOU/Nuclear/NucleonChargeSumsSectorOnly.lean` (any commutative ring, no division, no measured value).
Label: `QOU/Nuclear/NucleonEMSharedCell.lean` (docstring); addendum in `2026-12-03-np-em-shared-cell-length.md`.
CODATA `m_n − m_p = 1.29333205 MeV` is the comparison target only.

## 0. Where the size stands

Owner rulings 2026-12-07 (R2, premise H, *"Wire K2, quantum [2]²"*) give the scored cell

    (m_n − m_p)/m_e = (q − q⁻¹)·(t/3)·[2]²/m_rw·1/(1 − ħ²) = −P(q)(q² + 1)/(3q³(2q − 1)),
    P = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1,   t = −P/q⁶.

The cell is 2 at q = 1 and expands as 2 + 4u + 7u² + (20/3)u³ + O(u⁴) in u = ln q (`2026-12-10-second-cumulant-double-row.md`).
At the proton pin it is 2.497245 m_e = 1.276089 MeV (−1.33 %). The comparison ratio is 1.013512.

## 1. Literature first

* Separating isospin breaking into a strong part (m_d − m_u) and an electromagnetic part depends on a convention.
  The split is fixed only once a scheme is chosen for matching QCD+QED to QCD.
  See Gasser, Rusetsky and Scimemi, *Eur. Phys. J.* C32 (2003) 97, hep-ph/0305260, and BMW, *Science* 347 (2015) 1452, arXiv:1406.4088, which state the scheme they use.
* Corpus: `2026-07-11-np-splitting-L2-em-sign-prune.md` (any closure must be "charge-odd"), `2026-12-03-np-em-shared-cell-length.md` (`SharedCellCoulomb`, no instance; −0.456 / −0.398 MeV),
  and `2026-12-07-np-count-four.md` §"What this says" 4, which names three open sources: the tower series, the nucleon's classical 3, and the EM part.

## 2. Charge sums are sector functions (Lean)

Write `t_a = 2T³_a ∈ {±1}` and `e_a = 6Q_a = 3t_a + 1`. For three strands, with `T = Σ t_a`:

* `Σ e_a² = 30 + 6T` (`sumSq_eq`),
* `2 Σ_{a<b} e_a e_b = (3T + 3)² − 30 − 6T` (`pairSum_eq`).

Two assignments with the same total have the same sums (`sumSq_sector_only`, `pairSum_sector_only`).
The sector values are p `(36, 0)` and n `(24, −24)` (`proton_values`, `neutron_values`), that is ΣQ² = 1 and 2/3, and Σ_{a<b} Q_aQ_b = 0 and −1/3.

So at A = 1 every charge-structure factor is a function of the sector. Any n–p functional is "charge-odd" in the sense of the July prune,
the flavour cell included. Charge structure cannot tell a flavour term from an EM term in a single nucleon.

## 3. Consequence for the EM part

QOU has no free α: `α_EM⁻¹ = q[9][10]·(1 + c₁/(1 − c₁κ))` (`computations/meson_em_sinh_closed_form.py`) is a function of q.
So "the α → 0 part of m_n − m_p" is not defined inside the framework without an extra scheme, which is the same point the literature makes.
Under R2 the cell is the whole observable `m_n − m_p`. Adding `SharedCellCoulomb.emNP` on top would count an EM piece twice, unless a strong/EM scheme is chosen first, and that would be a new datum.
For A = 1 the term is therefore labelled a scheme-dependent split, not additive. For mirror nuclei (³He − ³H) its A-dependence separates it, so that use is unchanged.

## 4. The other two named sources

* **Nucleon's 3.** `K^{⊗3}` is the scalar `q^{2T³}` on each weight space `W_s`. The quantum trace of the identity on `W_s` is `3q^{±1}`, and dividing by it cancels the K-scalar and with it the whole split (`normalised_split_V3_eq_zero`).
  `[3]_q` is the quantum dimension of the spin-1 irrep, and `W_s` is not that module. So the plain 3 is the only per-state normaliser with a module meaning that keeps a split.
* **Tower series.** `1/(1 − ħ²) = q²/(2q − 1)` is derived from the Frobenius dual, given that the full-tower ruling puts unit weight on every jet level (`TowerFactorStructure`, `TowerGeneratorUniqueness`, PRs 11633 and 11668).
  The dissipative variants are labelled backups (owner card 2026-12-03).

## 5. What this establishes

Within the current rulings, none of the three named sources supplies the remaining ×1.0135, and no other derived source is known.
Closing the gap needs a new structural ingredient or a change of reading. Either one is the owner's decision, and it must not be chosen by the size of its miss.
