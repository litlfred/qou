# Premise E through the Galois pairing (2026-12-14)

- Preregistration: `computations/probes/np_c3_proof/PREREGISTRATION-premise-e-galois.md`
  (commit 5055a714a).
- Probe: `probe_premise_e_galois.py`. Result: `result_premise_e_galois.json`.
- Lean: `QOU/Nuclear/NPElectronGaloisPairing.lean` (`hopf_odd`, `shared_different`). It compiles
  with no `sorry`; its axioms are propext and Quot.sound.
- This follows `rem:np-split-galois-pairing` (PR #14378).

## Literature

The weight-sector traces of R and R² for U_q(sl₂) on V⊗V are standard: Jimbo 1986, and
Kassel, *Quantum Groups*, VIII. The Galois and different language is as in the 14378 audit.

## Result: all preregistered predictions held (E1–E4)

- **E1.** The Hopf braid R² on V⊗V has K-weighted sector traces 1, q² + q⁻² and q⁴. After the
  framing q⁻², the extremal pair is bar-paired, and its odd part is q² − q⁻² = [2]·h = q²·m_rw.
  So the rewrite channel m_rw is, up to the framing monomial, the Galois-odd part of the electron's
  extremal sector pair.
- **E2.** The middle sector, 2 + h², is bar-even, so its odd part is 0.
- **E3.** Dividing both odd parts (nucleon (q − q⁻¹)t, electron (q − q⁻¹)[2]) by the one different
  q − q⁻¹ leaves t and [2]. Both are bar-even. So the h that cancels in the C3 cell is the same
  different on both sides. Their ratio t/[2] is bar-even, and the cell
  [2]q²(t/3)T = [2]²(t/3)/([2]q⁻²)·T carries q² as its only non-symmetric factor.
- **E4 (exploratory).** The B₃ electron word σ₀σ₁σ₀ on V^{⊗3} has sector traces 1, q², q⁴, q⁶,
  which are pure framing. Its extremal odd part is q³·h·[3], and its nucleon-sector odd part
  divided by h is q³.

## What this settles, and what it does not

- **Settled.** The h-cancellation in C3 is no longer a coincidence of two formulas. The nucleon
  split and the electron rewrite channel are Galois-odd sector parts with the same different.
- **Still premise E.** Three choices remain:
  - that the electron's comparison mass is read on the two-strand Hopf braid R², rather than on
    the B₃ word (E4 would give [3]-type units instead of [2]);
  - the framing q⁻² that normalises it;
  - the count [2]² with the per-state reading.
- **N is unchanged.** Premise N (the tower factor T) is untouched, and the residual stays at
  −1.333 %. No number moves.
