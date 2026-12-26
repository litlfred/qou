/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.HeckeCommutesCoproductEveryN
import QOU.Nuclear.MirrorPlacementSymmetry

/-!
# Charge symmetry of the strong readout without Schur's block form

Bean `qou-i9et`. `EdgeIsospinChannelSymmetry` derives `T_z ↦ −T_z` symmetry of the strong readout
from the block form `1 ⊗ M` on each isotypic part (Schur's lemma for the Jimbo representation),
which was checked only numerically. This file replaces that input by two ring-level facts.

1. `trace_eq_of_intertwiner`: in any ring with a cyclic additive trace `t`, if lowering `F` and a
   partial inverse `Φ` move between two idempotent pieces `P` (weight `m`) and `P'` (weight `−m`),
   and `X` commutes with `F` and `P`, then `t(XP) = t(XP')`. For `U_q(sl₂)` on `V^{⊗n}` the lowering
   is `F^m` and `Φ` is built from the Casimir (`LoweringBijective.Phi_F`, `F_Phi`).
2. `strongChargeSymmetric_of_even`: any strong readout built from even weight traces at
   `m₂ = n − z` is `StrongChargeSymmetric`.
3. `jimboR_commutes`: the two-strand Jimbo `Ř` commutes with `Δ(E) = E ⊗ K + 1 ⊗ E`,
   `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, `K ⊗ K` and `K⁻¹ ⊗ K⁻¹`; this is `rcheck3` at the trivial module, the
   `n = 0` case of `HeckeCommutesCoproduct.heckeGen_commutes`.

Both inputs that were named here before (locality of `Ř_i` on `n` strands, and bijectivity of
lowering between `±m`) are proved on the tower in `HeckeCommutesCoproductEveryN` and
`LoweringBijectiveEveryN`.

Generic commutative ring; no measured value; no `sorry`.

-- Ref: [jimbo1986] Lett. Math. Phys. 11 (1986) 247–252
-- Ref: [kassel1995] Ch. VI–VII
-/

set_option autoImplicit false

namespace QOU.Nuclear.LoweringIntertwiner

open QOU.Nuclear.MirrorPlacement

section Trace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A]

/-- **Intertwined pieces have equal traces.** `F` maps the piece `P` into `P'` and `Φ` maps back,
each a one-sided inverse of the other on its piece; an `X` commuting with `F` and `P` has the same
trace on both pieces. -/
theorem trace_eq_of_intertwiner (t : A →+ R) (ht : ∀ x y, t (x * y) = t (y * x))
    (X P P' F Φ : A) (h1 : Φ * (F * P) = P) (h2 : F * (Φ * P') = P')
    (h3 : P' * (F * P) = F * P) (h4 : P * (Φ * P') = Φ * P') (hXP : X * P = P * X)
    (hXF : X * F = F * X) :
    t (X * P) = t (X * P') := by
  calc t (X * P) = t ((X * Φ * P') * (F * P)) := by
        rw [mul_assoc, mul_assoc, h3, h1]
    _ = t ((F * P) * (X * Φ * P')) := ht _ _
    _ = t (F * (X * (P * (Φ * P')))) := by
        congr 1; simp only [mul_assoc]; rw [← mul_assoc P X, ← hXP, mul_assoc]
    _ = t (X * P') := by rw [h4, ← mul_assoc, ← hXF, mul_assoc, h2]

/-- Any strong readout built from even weight traces of a numerator and a denominator family at
`m₂ = n − z` is charge symmetric. -/
theorem strongChargeSymmetric_of_even {α : Type*} (g : ℕ → R → R → α) (TN TD : ℤ → R)
    (hN : ∀ m, TN (-m) = TN m) (hD : ∀ m, TD (-m) = TD m) :
    StrongChargeSymmetric
      (fun z n : ℕ => g (z + n) (TN ((n : ℤ) - z)) (TD ((n : ℤ) - z))) where
  symm z n := by
    have h : ((z : ℤ) - n) = -((n : ℤ) - z) := by ring
    show g (z + n) _ _ = g (n + z) _ _
    rw [Nat.add_comm z n, h, hN, hD]

end Trace

section TwoStrand

open QOU.Nuclear.JimboEveryN QOU.Nuclear.HeckeCommutesCoproduct

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- **The two-strand Jimbo `Ř` commutes with the coproduct** on `V ⊗ V`, over any commutative
ring. -/
theorem jimboR_commutes : Commutes (tower q (0 + 2 + 0)).ρ (heckeGen q 0 0) :=
  heckeGen_commutes 0 0

end TwoStrand

end QOU.Nuclear.LoweringIntertwiner
