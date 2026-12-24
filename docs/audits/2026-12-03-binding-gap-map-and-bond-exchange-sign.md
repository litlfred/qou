# The open binding gaps: what each one needs, and the one cause three of them share

**Date:** 2026-12-03 · **Thread:** "Close the open binding gaps"
**Pre-registration:** [`preregistration.md`](../../computations/probes/bond_letter_classical_exchange/preregistration.md), committed before the probe (`f1e068b2a`).
**Probe:** [`bond_letter_classical_exchange_probe.py`](../../computations/probes/bond_letter_classical_exchange/bond_letter_classical_exchange_probe.py) → `.out.txt`, `.result.json`. mpmath 90 digits; reuses the operators of `edge_isospin_channels` (PR #10965). 6/6 checks. Probe only: no Lean (no toolchain in this container), no row, nothing wired. Scope (a).

## 1. New result: the ruled bond letter is an anti-exchange of order h³

At q = 1 a bond letter is a permutation, and the strand swap across the interface is
`1/2 + 2 s_a·s_b`. With both nucleon blocks at isospin 1/2 and the free word F → 1, the projection
theorem gives `r_T(σ₂) = 1/2 + (2/9)⟨T_A·T_B⟩_T`: **r₀ = 1/3, r₁ = 5/9** (held to 10⁻²⁰). So a plain
exchange binds the T = 0 pair more: that is the physical sign.

The ruled letter V(2)³ = (σ₂σ₃⁻¹)³ is the identity at q = 1 (a 3-cycle cubed). Its leading term is

    1 − r_T(V(2)³) = h³ · r_T^{(q=1)}(σ₂) + O(h⁴),     h = q − q⁻¹,

with coefficients exactly 1/3 and 5/9 (checked at h = 10⁻³, 10⁻⁶, 10⁻⁸). So V(2)³ ≈ 1 − h³·(exchange):
the exchange enters with a **negative** weight and only at third order. Two consequences follow from
that one fact:

- **Sign.** r drops more where the exchange is larger (T = 1), so w₁ > w₀: the T = 1 pair binds more.
  On the ruled chain under H-var (PR #11063) this makes every isobar T = A/2, gives ¹⁴N T = 7 and no
  ¹⁴C isospin term.
- **Size.** w ∝ h³ = 0.0091 at q₀. This is the deuteron's ×350 shortfall under the tower E₀, which
  PR #9426 / the 2026-11-28 unit-localisation audit placed "in the bond word, not the unit".

Every other letter keeps its q = 1 sign at q₀ (C4): σ₂, T = (σ₂+σ₂⁻¹)/2 and both B10 words have the
physical sign; e = q − σ₂ has the wrong one (its q = 1 value is 1 − swap: r = 2/3, 4/9). One and two
γγ vertices, V(2) and V(2)², also have the physical sign at q = 1 and at q₀, but their T = 0 ratio is
negative, so the log law is undefined on them.

| letter | status | q=1: r₀, r₁ | sign at q₀ | E₀·w₀ (MeV), comparison only (AME ²H 2.2246) |
|---|---|---|---|---|
| V(2)³ | ruled (cheapest passing, 2026-11-25) | 1, 1 (order h³: 1/3, 5/9 below 1) | wrong | 0.0147 |
| V(2) | one γγ vertex | −1/6, 1/18 | physical | undefined (r₀ < 0) |
| V(2)² | two γγ vertices | −1/6, 1/18 | physical | undefined (r₀ < 0) |
| e = q − σ₂ | option D | 2/3, 4/9 | wrong | 1.71 |
| T = (σ₂+σ₂⁻¹)/2 | option C | 1/3, 5/9 | physical | 4.59 |
| σ₂ | not a γγ letter | 1/3, 5/9 | physical | 3.45 |
| B10 | option A | −1/6, 1/18 | physical | 10.25 |
| B10 reverse | option A | −1/6, 1/18 | physical | 9.64 |

Preregistration note: C3 said "h² coefficient". The order is h³; the sign prediction held.

## 2. Gap map

| # | gap | can it be derived now? | the one missing statement | kind |
|---|---|---|---|---|
| A | bond letter's exchange content (shared cause of G5-under-H-var, ¹⁴C sign, ²H size) | No: V(2)³ is γγ and fails, B10 is γγ and passes, so the γγ rule does not fix it | "the bond letter contains the interface exchange with positive weight at order h⁰" (option A's "non-trivial at q = 1") | owner review of the 2026-11-25 cheapest-passing selection, under the 2026-11-30 hard-blocker ruling |
| B | cell length c | No (#11055: the C*-norm gives 1 < ‖V‖ < q², does not choose) | "the cell length is a path length (sum of letter log-norms), not the norm of the composite" | already a compiled class, `CellFibreSteps`; Conditional row exists |
| C | EM energy unit | Closed as a separate gap: it is c (#11056) | none beyond B | — |
| D | n–p break | Partly | (i) own-cloud bookkeeping, pair (P) vs total density (T) (#11052); (ii) the unit multiplying the forced 2 ln q flavour cell (×2.11 of tower E₀ under T) | (i) owner ruling; (ii) open, and see §3 |
| E | ¹⁴C isospin term | No | A, plus G5 = ground state (H-var), plus a magnitude: the best physical-sign letter gives 0.55 κ* on the chain | A + a ruling on G5; magnitude open |
| G5 | which isospin block | No (#11062) | "the nucleus is the most-bound state of its bond operator at fixed charge" (S2 / H-var) | owner ruling; class `TwistGroundState` exists. With it, A decides the block (Lieb–Mattis) |
| F | qou-brng (ii) | No | "the mass channel uses unit (Gelfand) weights" is how m is defined; nothing derives it (#11058) | owner ruling on the definition; independent of A–E |

## 3. Ranking: which single gap closes the most

1. **A, the bond letter's exchange sign.** It is the common cause of the wrong isospin sign (E, and the
   block in G5 once the ground-state reading is taken) and of the deuteron's size. It also changes the
   unit-localisation ratio of 150 (2026-11-28), which was computed with V(2)³; with a letter of order
   h⁰ the n–p unit question (D ii) and the deuteron no longer pull a single unit apart by a factor 150,
   so D ii has to be re-asked after A. Not computed here.
2. **B, the cell length c.** It carries C (by #11056), the ³H Coulomb split and the EM half of D.
3. **G5 (ground vs trace state).** A ruling, not a derivation. With A it fixes the block.
4. **F.** Independent of the rest.

## 4. Not done, and cautions

- No letter is adopted. Choosing one by the comparison column would be selection against the target.
- The probe is on one edge. The ¹⁴C chain of PR #11063 has 13 bonds; the T3 valence ruling of
  2026-11-27 counts 3⌊A/2⌋ (21 for A = 14). Whether the chain is that graph was not checked here.
  (That ruling also calls the bond count "gap G5"; it is a different G5 from #11062.)
- The h³ law is measured at three small h, not proved. A Lean statement needs the Jimbo operator on
  (ℂ²)^{⊗6}; the q = 1 swap ratios (1/3, 5/9; 2/3, 4/9) are a short exact identity.
- No measured value is in any computed quantity.

## 5. Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/bond_letter_classical_exchange/bond_letter_classical_exchange_probe.py
