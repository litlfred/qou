import QOU.InformationTheory.QGameOfLife

/-!
# Co-located Content Sibling — `prop:q-game-of-life` (`qou-nmqd`, `qou-54tg`)

Authoritative compiled declarations live in `QOU.InformationTheory.QGameOfLife`
(under `namespace QOU.Information`), aligning the Lean formalisation with the Convention-D
well-definedness and invertibility scope of `q-game-of-life.md` and `q-game-of-life-proof.md`:

- `QOU.Information.heckeCrossing_mul_inv_and_inv_mul` & `heckeCrossing_involutive_iff_classical`
  (two-sided invertibility from `σ^2 = (q - q⁻¹)σ + 1`, non-involutivity for `q ≠ q⁻¹`, and
  non-unit eigenvalue modulus at `q ≠ ±1`);
- `QOU.Information.qGameOfLife` & `qGameOfLife_reversible_of_gate_inverses`
  (multi-gate cellular-automaton tick and reverse-schedule two-sided invertibility);
- `QOU.Information.toffoliDiagD_pos_everywhere`, `toffoliQAndD_eq_zero_iff_eq_one`,
  `toffoliQAndD_sign_dichotomy`, and `qGameOfLife_stable`
  (`P_{7,7}^D > 0` for all `q > 0`, `P_{7,6}^D = 0 ↔ q = 1`, and non-vanishing in `ℤ[q, q⁻¹]`).

-- Ref: [leitner2026] prop:q-game-of-life
-- Ref: [bennett1973], [toffoli1980], [fredkin1982], [pena2022], [shi2002], [aharonov2003]
-/
