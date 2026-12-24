# The weak-current loop does not supply the strong n–p unit: it is a unit change

**Date:** 2026-12-05 · **Thread:** "Derive n–p flavour ranks and EM term" · **Beans:** `qou-tcl1`, `qou-tcl3`, `qou-1j51`
**Preregistration:** [`computations/probes/np_current_loop_unit/preregistration.md`](../../computations/probes/np_current_loop_unit/preregistration.md) (committed alone first, 8e1a90b9e).
**Probe:** [`np_current_loop_unit_probe.py`](../../computations/probes/np_current_loop_unit/np_current_loop_unit_probe.py) → `.out.txt`, `result.json`. Exact sympy; mpmath 60 dps at the proton pin; 13/13 checks.
**Lean:** [`QOU/Nuclear/NPCurrentLoopUnit.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NPCurrentLoopUnit.lean) (field / ordered field, no `ℝ`, no measured value, no `sorry`; lean-direct exit 0, axioms `propext, Classical.choice, Quot.sound`).
Measured values are comparison targets only. **Nothing is fitted, wired, adopted or scored.**

## 0. Literature first

The strong part of `m_n − m_p` is one-body: `(m_d − m_u)·g_S^{u−d}`, with the isovector
**scalar** charge `g_S^{u−d} ≈ 1.0` (lattice: Gupta et al. 2018, arXiv:1806.09006; FLAG 2024,
arXiv:2411.04268). In the non-relativistic quark model `g_S^{u−d} = 1` exactly (number of `d`
minus number of `u`). The strong/EM split is scheme dependent: 1.87(16) MeV (Gasser–Leutwyler–Rusetsky
2020) or 2.52(29) MeV (BMW 2015). See `2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature.md` §2.
So the literature puts **no operator factor 2** into the strong shift.

## 1. Why test the loop at all

After the owner's per-state ruling (PR #11699) the flavour cell is 0.948 MeV and the strong part
needs ×1.75–1.94 of it (PR #11717, model EM rows). The sector no-go (#11717) covers every spectral
reading of `V³`. The weak-current loop `J = Δ(E)Δ(F)` (flavour-C1 note §11) is not a function of
`V³`, and §11 recorded that it doubles C1 at `q = 1`. Nobody had put it against the strong target
under the per-state normalisation. Under it, the loop lands **close**:

| reading (canonical unit 8.8944 m_e) | cell at q₀ (MeV) |
|---|---:|
| per-state C1 `−h·t/3` | 0.9483 |
| loop, unnormalised `tr(J·)/3` | **1.9124** |
| loop, unital state `tr(J·)/tr J` | 0.9493 |

| strong target (comparison only) | MeV | unnormalised loop miss |
|---|---:|---:|
| model EM pair only (#11052) | 1.660 | +15.2 % |
| H-cell arm B | 1.691 | +13.1 % |
| H-cell arm A | 1.749 | +9.3 % |
| model EM total density (#11052) | 1.844 | +3.7 % |
| Cottingham GLR 2020 | 1.87 | +2.3 % |
| lattice BMW 2015 | 2.52 | −24.1 % |

All five preregistered predictions held (P1–P5).

## 2. Result: the near-hit is a unit change, scope (a) negative

* **It is not a state.** The unnormalised loop gives `1_W` the value `tr J/3 = (3 + [3])/3`,
  which is 2 at `q = 1` (P4). It is unital only if `tr J = 3`, i.e. `[2]² = 1`
  (`loopOnOne_eq_one_iff`). The per-state premise of `def:sector-labelled-mass` (owner card,
  PR #11699; forced in #11717 `sector_state_eq`) excludes it.
* **It factors as unit × state.** `loopUnnorm = (tr J/3)·loopState`
  (`loop_unnormalised_eq_unit_times_state`). The unital loop state lies in the no-go window
  `[(t−1)/2, 1]` exactly when `t ≤ 3` (`loop_state_le_one`, `loop_state_ge_block`); numerically
  0.9493 MeV inside [0.9474, 0.9502]. So the whole ×2.0 is the factor `tr J / dim W`, a rescaling
  of the energy unit, and the "count 4" at `q = 1` is that factor times the per-state count 2
  (`loop_classical_ratio`).
* **It is the wrong operator.** The loop carries the axial `g_A` structure (flavour-C1 note §11–§12:
  depletion `[3]/[2]²` = the corpus `g_A⁽⁰⁾` q-factor). The strong shift is the scalar charge, whose
  model value is the per-state C1 itself (`t/3 = 0.998` at q₀, i.e. `g_S ≈ 1`, matching the
  literature). So nothing structural selects `tr J/3` as the strong unit.
* **Look-elsewhere.** The +2.3 % / +3.7 % hits were found after comparing one new reading against
  six targets that span 1.66–2.52 MeV (a ±20 % band). A ×2 factor landing in that band is expected
  for any reading near ×2, so the closeness is not evidence.

**Verdict:** scope (a). The weak-current loop does not supply the missing strong unit; adopting it
would be selection against the target dressed as a unit choice. This confirms #11311 / #11717: the
strong-size gap is in the energy unit `U(q₀)` (owned by the electron-mass / E₀ thread), not in any
flavour or sector reading.

## 3. Bean status after this note

* `qou-1j51` (C1 has no instance): C1 is a theorem under named choice N33, owner card 2026-12-04
  23:43Z (`sectorDecay_isWeightTrace`); the `[E,F]` shape is forced by "the insertion is Cartan"
  (flavour-C1 note §5). Nothing mathematical is left beyond N33, which is a definition.
* `qou-tcl1` (EM rank-1 with its own scale): the EM energy unit is one unit (#11056) and the EM
  length is CAL-3 (`λ̄_π`, #11717). The only open number is the cell `c` (owner ruling: two arms).
  The strong partner of the same `m_n − m_p` cannot be enlarged by the current loop (this note).
* `qou-tcl3` (EM ranks on the nucleus block): ranks derived (#9691, #9839); open item unchanged,
  the cell `c` / `r_rms`.

## Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/np_current_loop_unit/np_current_loop_unit_probe.py
    lean -DautoImplicit=false -s 65536 folio/quantum-observable-universe/lean/QOU/Nuclear/NPCurrentLoopUnit.lean
