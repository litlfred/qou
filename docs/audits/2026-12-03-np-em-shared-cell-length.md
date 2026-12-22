# The n − p EM term on the nucleus's own cell length

**Date:** 2026-12-03 · **Beans:** `qou-tcl1`, `qou-tcl3` (also `qou-mbfv`) · **Issue:** #10960 · **PR:** #10962
**Pre-registration:** [`PREREGISTRATION.md`](../../computations/probes/np_em_shared_cell/PREREGISTRATION.md), commit `22d9152d7`, before the probe.
**Probe:** [`np_em_shared_cell_probe.py`](../../computations/probes/np_em_shared_cell/np_em_shared_cell_probe.py) → `.out.txt`, `.result.json` (Fractions + mpmath 50 dps; 10/10 checks).
**Lean:** [`QOU/Nuclear/NucleonEMSharedCell.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NucleonEMSharedCell.lean): conjecture class `SharedCellCoulomb` (no instance), and theorems `ratio_eq`, `ratio_cube`, `ratio_cell_free`.
**Builds on:** PR #10923 §7 (the unit α·m_N; open normalisation and form factor), `2026-11-28-coulomb-cell-radius.md` (one number left on the nucleus side, `c`), `2026-11-27-nucleon-split-two-scale-em.md`.

## 1. Normalisation (criterion N)

An EM energy of a state is an expectation, `tr(P O)/tr(P)`. Dividing the whole V³ trace by
`[2]_q³` instead gives the expectation in the maximally mixed state of V³, which is not the nucleon.
The correspondence check decides between them: at q = 1 the term must be the nucleon's classical
charge-pair sum, −1/3. The sector normalisation gives −1/3. The `[2]_q³` normalisation gives −1/8.

So the E07 Δt_raw row (−0.757 MeV) fails the check, even though it is the row closest to the
Cottingham estimate. The other #10923 rows stay. Their q-dependence (kernel shape) is still open.

## 2. The length: one cell for the nucleon and the nucleus

**H-cell** (the one modelling step, carried as a Lean class with no instance): the nucleon is the
A = 1 cell of the size law `R_A = c·λ̄_π·A^{1/3}`. Its three strands sit in a 0s density, so it takes
the same Coulomb formula and the same derived 0s shape factor `f` as the A ≤ 4 nuclei.

Under H-cell, tcl1's missing length is tcl3's open number `c`. The two terms share it, and so their
ratio has no `c` in it:

```
EM(n−p) / ΔE_C(³He − ³H) = [(−2/3) / 2] · 3^{1/3} = −3^{1/3}/3 = −0.480750
```

It is also free of `f`, `α_EM` and `λ̄_π`. In Lean, `ratio_eq` gives `−s/3` with `s³ = 3`,
`ratio_cube` gives the cube `−1/9`, and `ratio_cell_free` shows that rescaling the cell drops out.

| arm (owner ruling: both kept, neither adopted) | EM(n−p), MeV | ΔE_C(³He−³H), MeV |
|---|---|---|
| A, c = 1 | −0.45583 | 0.94817 |
| B, c³ = 3/2 | −0.39821 | 0.82830 |

The sign is right: EM makes the neutron lighter.

## 3. Comparison boundary (data enter only here)

| | value |
|---|---|
| literature QED part of m_n − m_p (GLR / BMW 2015 / WCM, in `library/`) | −0.58 / −1.00 / −1.30 MeV |
| factor needed, arm A | 1.27 / 2.19 / 2.85 |
| factor needed, arm B | 1.46 / 2.51 / 3.27 |
| c-free value: −3^{1/3}/3 × measured ³H/³He split 0.7638 MeV | **−0.3672 MeV** |

The last row is the sharp one. It uses no model length. **Under H-cell, a model that gets the ³H/³He
split right gives |EM(n−p)| ≈ 0.37 MeV, short of the whole literature band (0.58 to 1.30).** No choice
of `c` changes that, because `c` cancels. Caveat: the measured split also holds a charge-symmetry-
breaking part (Nolen–Schiffer, bean `qou-4waf`). Removing it would make the Coulomb part smaller,
and the c-free value smaller with it.

All six pre-registered predictions held (P2 by-hand values matched to 3 digits).

## 4. What this establishes, and what it does not

**Scope (a).** The pair-Coulomb term on a shared cell, alone, does not reach the literature EM part
of m_n − m_p. The shortfall, 0.21 to 0.93 MeV, is independent of `c`. It has to come from terms outside
H-cell's pair-Coulomb sum:

1. **Strand self-energy.** Σ Q_a² is 1 for p and 2/3 for n. This has the same sign as the pair term.
   It is excluded by the `Z(Z−1)` convention, and it needs a strand size, which the corpus does not have.
2. **Magnetic term.** It is also −1/3 in charge factor (#9654). Its `r⁻³` coefficient needs a strand
   mass, which is also not on record.
3. **The q-dependence of the charge factor.** The kernel shapes move it by about +4 %, too small to
   matter here.
4. **H-cell itself** may be wrong: the quarks' density need not have the nucleus cell's radius. That
   is the conjecture the Lean class carries.

What the result does give is a single test that links the two beans: any future derivation of `c`
moves both terms together, and their ratio stays fixed. This is not a structural exclusion.

Nothing is adopted, nothing is wired, no Conditional row is added.

## 5. Verification

The probe ran end to end (10/10). Its charges are exact Fractions, and its energies come from the
corpus's own `coulomb_energy.py` at 50 dps. The precision gates did not run here (`qou_substrate` is
not installed as a package in this container). Lean: `lean -DautoImplicit=false -s 65536` exits 0 against the restored Mathlib cache (lean-direct, no `lake build`). `#print axioms` on `ratio_eq`, `ratio_cube`, `ratio_cell_free`: propext, Classical.choice, Quot.sound; no `sorryAx`. The theorems hold conditional on the class `SharedCellCoulomb`, which has no instance.

## Addendum (2026-12-11): not additive to the R2 cell

Under the owner's R2 reading (2026-12-07), the scored n–p cell is the whole `m_n − m_p`. The
n–p arm of this audit (`emNP`) is a scheme-dependent split of that difference, not a term to add
to the cell. See `2026-12-11-np-em-accounting-sector-only.md`. The ³He − ³H use is unaffected.
