/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.NilssonDeformedShellAndOddOddPairing

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `thm:nilsson-deformed-shell-and-oddodd-pairing`

Re-exports the bundled Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` theorem statement for
[`thm:nilsson-deformed-shell-and-oddodd-pairing`](nilsson-deformed-shell-and-oddodd-pairing.md)
from [`QOU.Nuclear.NilssonDeformedShellAndOddOddPairing`](../../quantum-observable-universe/lean/QOU/Nuclear/NilssonDeformedShellAndOddOddPairing.lean)
with zero matrix imports, zero field classes, zero classical tactics, and zero transcendental imports.

-- Ref: [leitner2026] thm:nilsson-deformed-shell-and-oddodd-pairing — content block
-/

namespace QOU.Nuclear.NilssonDeformedShellAndOddOddPairingBlock

open QOU.Nuclear.NilssonDeformedShellAndOddOddPairing

/-- Bundled Stage-`T2` witness for `thm:nilsson-deformed-shell-and-oddodd-pairing`. -/
theorem thm_nilsson_deformed_shell_and_oddodd_pairing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n m Z N : ℕ) (hm_pos : 0 < m) (hm_lt : m < n + 1)
    (Δ_pair δ_np c0 a w s_cusp s_in_N s_out_Z : R)
    (hnp_pos : 0 < δ_np) (hnp_lt : δ_np < 2 * Δ_pair)
    (hs : 0 < s_cusp) (hw : 2 < w) (hsmear : w * a = s_cusp)
    (hasym : s_in_N < s_out_Z) :
    ((Finset.range (n + 1)).sum (fun k => nilssonQuadWeight R n k) = 0 ∧
      (Finset.range m).sum (fun k => nilssonQuadWeight R n k) < 0) ∧
    (pairFourParity Δ_pair (-Δ_pair + δ_np) ((Z + 2) % 2 == 0) ((N + 2) % 2 == 0) -
        pairFourParity Δ_pair (-Δ_pair + δ_np) (Z % 2 == 0) (N % 2 == 0) = 0 ∧
      pairFourParity Δ_pair (-Δ_pair + δ_np) false false -
        pairFourParity Δ_pair (-Δ_pair + δ_np) true true = -(2 * Δ_pair - δ_np) ∧
      0 < 2 * Δ_pair - δ_np ∧ 2 * Δ_pair - δ_np < 2 * Δ_pair) ∧
    (((magicSmoothQuad c0 a 0 - magicSmoothQuad c0 a 2) -
        (magicSmoothQuad c0 a (-2) - magicSmoothQuad c0 a 0)) < 4 * s_cusp ∧
      0 < 2 * (s_out_Z - s_in_N)) :=
  nilsson_oddodd_and_translead_cliff_package n m Z N hm_pos hm_lt
    Δ_pair δ_np c0 a w s_cusp s_in_N s_out_Z hnp_pos hnp_lt hs hw hsmear hasym

end QOU.Nuclear.NilssonDeformedShellAndOddOddPairingBlock
