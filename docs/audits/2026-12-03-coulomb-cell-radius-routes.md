# Routes to the Coulomb cell radius c

**Date:** 2026-12-03 · **Beans:** `qou-mbfv`, `qou-tcl3` · **Issue:** #11005 · **PR:** #11007
**Pre-registration:** [`preregistration.md`](../../computations/probes/coulomb_cell_radius_routes/preregistration.md), committed before the probe.
**Probe:** [`coulomb_cell_radius_routes_probe.py`](../../computations/probes/coulomb_cell_radius_routes/coulomb_cell_radius_routes_probe.py) (mpmath 50 dps, proton pin, 3/3 checks).
**Owned elsewhere:** the graph-Laplacian (quantum-pressure) radius, PR #10975 §E8.

## 1. Setting

`R = c·λ̄_π·A^{1/3}`, `r_rms = √(3/5)·R`, with the derived shape of PR #11007. `E_C ∝ 1/c`.
On main `c = 1` is a placeholder. Q values use `Q = Q_n − ΔB`, `Q_n = κ = 0.781399` MeV (9-strand,
conditional), and the ¹⁴C twist 1.5628 MeV, as in `nuclear-qbeta-binding-pieces`.

## 2. Results (all as pre-registered)

| route | hypothesis | c | ³H ΔE_C vs AME | Q(³H) | Q(¹⁴C) |
|---|---|---|---|---|---|
| main | placeholder | 1 | +24.1 % | −0.167 | −0.981 |
| R1 | one Jackson-lattice unit = λ̄_π; nucleon = A = 1 cell (H-cell) | 1.780 | −30.3 % | +0.249 | +0.476 |
| R2 | lattice unit = ħc/m_N (model) | 0.265 | +369 % | −2.80 | −10.2 |
| R2′ | c = m_π/m_N, no lattice | 0.149 | +735 % | −5.59 | −20.0 |
| R3 | Casimir-gap proton radius 1.345 fm (audit 2026-11-27 §9) under H-cell | 1.228 | +1.1 % | +0.009 | −0.363 |
| R4 | one pion volume per strand, c³ = 3 | 1.442 | −13.9 % | +0.124 | +0.039 |
| arm B | half a pion volume per strand, c³ = 3/2 (non-blind) | 1.145 | +8.5 % | −0.047 | −0.561 |
| AME | comparison | | | +0.0186 | +0.1565 |

Diagnostic (comparison only): the c each pair needs is ³H 1.241, ⁷Li 1.278, ¹¹B 1.087, ¹³C 1.135,
¹⁵N 1.072, and ¹⁴C Q_β 1.520. ³H's value is `q₀^{2.07}`.

## 3. Reading

- **None is forced.** R1 has the fewest hypotheses and is q-native (the 0s density's own rms radius,
  ρ₀ = 1.37874 lattice units), but its unit, one lattice step = λ̄_π, is a reading. R3 lands closest
  and rests on an open energy unit (the E₀ multiple) and a gap 23× short of Δ − N, so closeness is
  not evidence for it. R4 is the only route that makes both ³H and ¹⁴C β-unstable while undershooting
  both; its "one pion volume per strand" is a reading, and arm B's half volume is the other reading.
- **Owner direction (2026-12-03):** the length should vary with q and carry no metric input. In
  that reading c is a power of q₀ (one lattice step per index). ³H points at `q₀²`. Choosing the
  index from data is selection, so the open problem is a principle for the lattice index k, and
  for how it grows with A (`R_A = λ̄_π·q₀^{k(A)}` in place of `A^{1/3}`, which is still a volume law).
- **A single c cannot serve every pair** (1.07 to 1.52). Part of the spread is the A-law (PR #10975
  §E7/E8), part is ¹⁴C's isospin term.

## 4. R5: two steps for the unknot (owner proposal, 2026-12-03, non-blind)

Owner: *"The unknot is two steps, no?"* Reading: the binding pair 𝓑 = σ₀σ₁ (two crossings, closes to
the unknot; ruling 2026-11-28) and one lattice step (length factor q₀) per crossing give
`c = q₀^{ℓ(𝓑)} = q₀² = 1.232052`. Comparison only: ³H split +0.76 %, Q(³H) = +0.0118 (AME +0.0186),
Q(¹⁴C) = −0.355; ⁷Li +3.7 %, ¹¹B −11.8 %, ¹³C −7.9 %, ¹⁵N −13.0 %.

Not blind: §2 had already shown ³H wanting `q₀^{2.07}`. Under the stabilization ruling (2026-11-30)
the step count belongs to the canonical word 𝓑, not to the unknot's knot type (closures of 1, σ₁,
σ₀σ₁ are all the unknot). A Lean conjecture class is required before any Conditional row.

Scope (a). No measured value is in any proof. (Superseded for wiring by §5: c = q₀² is now a Conditional
scorecard row; c = 1 stays the production default.)

## 5. The two steps sit inside the exceptional divisor; Lean class `CellFibreSteps`

Owner, 2026-12-03: *"Two steps at the subplank level / within the exceptional divisor."* In the
exceptional-divisor fibre 𝒮_p one meridian turn is one crossing, and its holonomy is
multiplication by q, a boost of rapidity ln q (`meridian-holonomy-boost`,
`meridian-exceptional-divisor-note`). Turns compose multiplicatively, so two turns give q². That
part is a corpus fact. The hypothesis is only the count: the unknot cell is two turns.

Lean: [`QOU/Nuclear/CoulombCellFibreSteps.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/CoulombCellFibreSteps.lean).

| statement | status |
|---|---|
| `stepHolonomy_eq_pow`: n turns have holonomy qⁿ | proved, generic field |
| `stepHolonomy_add`: turns compose | proved |
| `coulomb_step_ratio`: k more turns divide E_C by qᵏ | proved |
| `lightcone_gt_barEven`: for q > 1, (q²+q⁻²)/2 < q² | proved, ordered field |
| class `CellFibreSteps` (c = holonomy of the unknot's turns, count = 2) | conjecture, no instance |
| `c_eq_sq`, `c_add_inv`, `c_sub_inv`, `coulomb_scale` | proved conditional on the class |

**The fork stays open.** A boost of rapidity 2η reads as the light-cone factor e^{2η} = q² or as the
bar-even factor cosh 2η = (q²+q⁻²)/2 = 1.022. `lightcone_gt_barEven` proves the two differ, so this is
a real choice. The class takes the light-cone reading, since a length scales by the factor and not
by its bar-even part; that choice is stated, not derived.

**Scorecard (Conditional, ACCURACY.md §3.3a).** Across the 8 mirror pairs (A = 3–39), split/ΔE_C has
mean 1.150 and RMS 0.126 (c = 1 gives 0.934). On ΔE_C: ³H +0.76 %, ⁷Li +3.70 %, then the model falls
short as A grows (³⁹K −23.9 %). Fixing c fixes the light end, and the rise with A remains. That rise
sits in the A^{1/3} law, which is still a volume law and the open part.
