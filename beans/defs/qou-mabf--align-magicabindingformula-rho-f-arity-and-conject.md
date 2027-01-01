---
# qou-mabf
$schema: bean/1.0.0
title: "Align MagicABindingFormula.rho_F arity and conjecture carrier ref in magic-A-binding-formula.lean"
status: in-progress
type: bug
priority: normal
parent: qou-5vkl
tags:
  - lean-vacuity
  - proof-narrative-lean-equiv
  - qou-vstf
created_at: 2026-12-30T13:33:39Z
updated_at: 2026-12-30T13:33:39Z
---

## Defect (Surfaced by `qou-vstf` Batch 4A Cold Re-Review, PR `#21775`)

In `folio/meqou-standard-model/mass-habiro-plancherel/magic-A-binding-formula.{ts,md,lean}` (`conj:magic-A-binding-formula`):

1. **Unconstrained `(Z, N)`-dependent `rho_F` makes `MagicABindingFormula` trivially satisfiable over `ℝ`:**
   - `magic-A-binding-formula.md` lines 4–15 state:
     $$\mathfrak{B}(^A_Z\mathfrak{X}) = \rho_F \cdot \mathfrak{m}_e \cdot A \cdot 8G$$
     where $\rho_F \in \mathbb{R}$ is the structural prefactor for the doubly-magic regime (specialised at lines 17–23 to $^4_2\mathrm{He}$ with $\rho_F = 2$).
   - `magic-A-binding-formula.lean` lines 96–104 define:
     ```lean
     class MagicABindingFormula {R : Type u} [CommRing R] [CatalanPrefactor R]
         (B : ℕ → ℕ → R) (m_e : R) where
       rho_F : ℕ → ℕ → R
       formula : ∀ Z N : ℕ, isDoublyMagic Z N →
         B Z N = rho_F Z N * m_e * ((Z + N : ℕ) : R) * CatalanPrefactor.vol_borromean
     ```
   - Because `rho_F : ℕ → ℕ → R` varies freely with `(Z, N)` and `Z + N ≥ 4` whenever `isDoublyMagic Z N`, over `ℝ` (with `m_e ≠ 0` and `vol_borromean = 8G ≠ 0`) **every function `B : ℕ → ℕ → ℝ` whatsoever** satisfies `MagicABindingFormula B m_e` by setting `rho_F Z N := B Z N / (m_e * (Z + N) * vol_borromean)`.

2. **Theorem-vs-carrier `lean.ref` mismatch:**
   - `magic-A-binding-formula.ts` (`kind: conjecture`) points `lean.ref` at `theorem QOU.BraidKnot.magic_A_binding_formula` (`magic-A-binding-formula.lean:110-115`), which takes `[hMA : MagicABindingFormula B m_e]` and projects `hMA.formula Z N hZN`, rather than pointing at a refutable conjecture carrier class (`rho_F : R` independent of `(Z, N)` or carrying the $\rho_F(2, 2) = 2$ specialization).

## Acceptance Criteria

- Constrain `MagicABindingFormula` so `formula` is refutable on arbitrary `B : ℕ → ℕ → R` (either `rho_F : R` as a single doubly-magic regime constant matching `.md:14`, or explicit specialization `rho_F 2 2 = 2` matching `.md:17-23`, with a refutability witness `¬ Nonempty (MagicABindingFormula ...)` on non-scaling `B`).
- Point `conj:magic-A-binding-formula` `lean.ref` at the conjecture carrier class `QOU.BraidKnot.MagicABindingFormula` (per §3b-tax) and re-run `qa-agent-entry.ts` on `proof-narrative-lean-equiv`.

## 2027-01-01T18:30Z — claimed and sorted (thread "5₂ Kashaev: algebraic route and horn split")
magic-A-binding-formula → remark (reading): empirical closed form, ρ_F set per regime, not derived. Full list: /mnt/project-files/b9cj-prs-2027-01-01/three-groups-verdicts.md. Relabel PR waits on Carl's card.
