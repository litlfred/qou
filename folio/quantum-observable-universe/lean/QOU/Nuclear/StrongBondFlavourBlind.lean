/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.LoweringBijectiveEveryN

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The bond word does not see the flavour label, and which trace keeps that

Bean `qou-af5p`. The ruled bond word between two nucleons is the cup–cap `e = q − σ`. This file proves
that it commutes with isospin lowering, and says exactly which readouts of it are charge symmetric.

* `bond_commutes`: on `V^{⊗n}` the cup–cap commutes with `E`, `F`, `K`, `K⁻¹`.
* `letter_pp`, `letter_nn`: every letter `α + βσ` reads `α + βq` on `pp` and on `nn`, at every unit `q`.
  So the cup–cap reads `0` on both (`bond_pp`, `bond_nn`).
* `trace_eq_of_flavour_blind`: a word on another tensor factor, for instance spin, that commutes with
  the exchange of the two flavours has equal plain traces on them.
* `quantumTrace_ratio`: a ratio of two quantum traces over one weight space is charge symmetric: the
  charge weight is a scalar there and cancels. Stated without division.
* `quantumTrace_free_ratio`: the same against the product of `z` free protons and `n` free neutrons.
* `quantumTrace_rev_iff`: an unnormalised quantum trace is charge symmetric for generic `q` and nonzero
  charge only when the trace vanishes.

* `placement_not_forced`: a charge-symmetric readout can be changed on proton-rich nuclei alone so that
  it stops being symmetric. So agreement on the neutron-rich side does not give the symmetry.

What the algebra does not supply is that the strong part of a nucleus is such a ratio.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.StrongBondFlavourBlind

open QOU.Nuclear.TwoRowSpinDuality QOU.Nuclear.JimboEveryN QOU.Nuclear.LoweringBijective
open QOU.Nuclear.HeckeCommutesCoproduct QOU.Core.TwoBlock

variable {R : Type u} [CommRing R] {q : Rˣ}

/-! ### The bond word commutes with lowering -/

section Commutant

variable {A : Type*} [Ring A] [Algebra R A]

/-- A letter `α + βx` commutes with the representation when `x` does. -/
theorem letter_commutes (ρ : UqRep q A) {x : A} (hx : Commutes ρ x) (α β : R) :
    Commutes ρ (algebraMap R A α + β • x) := by
  obtain ⟨h1, h2, h3, h4⟩ := hx
  have key : ∀ g : A, x * g = g * x →
      (algebraMap R A α + β • x) * g = g * (algebraMap R A α + β • x) := fun g h => by
    rw [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, h, Algebra.commutes]
  exact ⟨key _ h1, key _ h2, key _ h3, key _ h4⟩

omit [Algebra R A] in
/-- **Flavour-blind words.** If `U`, `U'` exchange the flavour projections `P`, `N` and `X` commutes
with `U`, every cyclic trace of `X` agrees on the two flavours. -/
theorem trace_eq_of_flavour_blind (t : A →+ R) (ht : ∀ x y, t (x * y) = t (y * x))
    {X U U' P N : A} (hU : U * P = N * U) (h1 : U' * U = 1) (h2 : U * U' = 1)
    (hX : X * U = U * X) : t (X * P) = t (X * N) := by
  have hN : N = U * P * U' := by rw [hU, mul_assoc, h2, mul_one]
  have h : X * N = U * (X * P * U') := by rw [hN]; simp only [← mul_assoc, hX]
  rw [h, ht U, mul_assoc, h1, mul_one]

end Commutant

variable (q) in
/-- The cup–cap `e = q − σ` on strands `(n+1, n+2)` of `V^{⊗(n+2+k)}`. -/
def bond (n k : ℕ) : (tower q (n + 2 + k)).A :=
  algebraMap R _ (qp q 1) + (-1 : R) • heckeGen q n k

/-- **The bond word commutes with isospin.** -/
theorem bond_commutes (n k : ℕ) : Commutes (tower q (n + 2 + k)).ρ (bond q n k) :=
  letter_commutes _ (heckeGen_commutes n k) _ _

/-! ### The reading on `pp` and `nn` -/

section Pair

variable {A B C : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] [Ring C] [Algebra R C]
variable (S : Doubling (R := R) A B) (S₂ : Doubling (R := R) B C)

/-- The projection to `pp` on the last two strands. -/
def ppProj : C := S₂.blk (S.blk 1 0 0 0) 0 0 0

/-- The projection to `nn` on the last two strands. -/
def nnProj : C := S₂.blk 0 0 0 (S.blk 0 0 0 1)

theorem rcheck_pp : rcheck3 (q := q) S S₂ * ppProj S S₂ = qp q 1 • ppProj S S₂ := by
  simp [rcheck3, ppProj, Doubling.blk_mul, Doubling.blk_smul, Doubling.blk_zero,
    Algebra.algebraMap_eq_smul_one]

theorem rcheck_nn : rcheck3 (q := q) S S₂ * nnProj S S₂ = qp q 1 • nnProj S S₂ := by
  simp [rcheck3, nnProj, Doubling.blk_mul, Doubling.blk_smul, Doubling.blk_zero,
    Algebra.algebraMap_eq_smul_one]

/-- Every letter `α + βσ` reads `α + βq` on `pp`. -/
theorem letter_pp (α β : R) : (algebraMap R C α + β • rcheck3 (q := q) S S₂) * ppProj S S₂ =
    (α + β * qp q 1) • ppProj S S₂ := by
  rw [add_mul, smul_mul_assoc, rcheck_pp, ← Algebra.smul_def, smul_smul, ← add_smul]

/-- Every letter `α + βσ` reads `α + βq` on `nn`, the same value as on `pp`. -/
theorem letter_nn (α β : R) : (algebraMap R C α + β • rcheck3 (q := q) S S₂) * nnProj S S₂ =
    (α + β * qp q 1) • nnProj S S₂ := by
  rw [add_mul, smul_mul_assoc, rcheck_nn, ← Algebra.smul_def, smul_smul, ← add_smul]

/-- The cup–cap vanishes on `pp`. -/
theorem bond_pp : (algebraMap R C (qp q 1) + (-1 : R) • rcheck3 (q := q) S S₂) * ppProj S S₂ = 0 := by
  rw [letter_pp, neg_one_mul, add_neg_cancel, zero_smul]

/-- The cup–cap vanishes on `nn`. -/
theorem bond_nn : (algebraMap R C (qp q 1) + (-1 : R) • rcheck3 (q := q) S S₂) * nnProj S S₂ = 0 := by
  rw [letter_nn, neg_one_mul, add_neg_cancel, zero_smul]

/-- The block trace is linear. -/
theorem btr_smul (r : R) (x : B) : S.btr (r • x) = r • S.btr x := by
  rw [S.eq_blk x, S.blk_smul, S.btr_blk, S.btr_blk, smul_add]

end Pair

/-! ### Quantum traces over a weight space -/

/-- The full trace on the tower is linear. -/
theorem fullTrace_smul (r : R) : ∀ (n : ℕ) (x : (tower q n).A),
    fullTrace q n (r • x) = r * fullTrace q n x
  | 0, _ => rfl
  | n + 1, x => by
    change fullTrace q n ((tower q n).D.btr (r • x)) = r * fullTrace q n ((tower q n).D.btr x)
    rw [btr_smul, fullTrace_smul r n]

variable (q) in
/-- The plain trace of `X` over the `i`-th weight space. -/
noncomputable def weightTrace (n : ℕ) (X : (tower q n).A) (i : Fin (n + 1)) : R :=
  fullTrace q n (X * lagIdem (tower q n).ρ.K (wPts q n) i)

variable (q) in
/-- The quantum trace of `X` over the `i`-th weight space: the trace with the charge weight `K`. -/
noncomputable def quantumTrace (n : ℕ) (X : (tower q n).A) (i : Fin (n + 1)) : R :=
  fullTrace q n (X * (tower q n).ρ.K * lagIdem (tower q n).ρ.K (wPts q n) i)

/-- On one weight space the charge weight is a scalar. -/
theorem quantumTrace_eq (n : ℕ) (X : (tower q n).A) (i : Fin (n + 1)) :
    quantumTrace q n X i = wPts q n i * weightTrace q n X i := by
  rw [quantumTrace, mul_assoc, mul_lagIdem _ _ (tower_K_nodal (q := q) n), mul_smul_comm,
    fullTrace_smul, weightTrace]

/-- **The charge weight cancels in a ratio.** For words `X`, `Y` that commute with isospin, the ratio
of quantum traces over one weight space equals the ratio for the mirror. -/
theorem quantumTrace_ratio (hg : Generic q) (n : ℕ) {X Y : (tower q n).A}
    (hX : Commutes (tower q n).ρ X) (hY : Commutes (tower q n).ρ Y) (i : Fin (n + 1)) :
    quantumTrace q n X i * quantumTrace q n Y i.rev =
      quantumTrace q n X i.rev * quantumTrace q n Y i := by
  have h1 : weightTrace q n X i = weightTrace q n X i.rev := weightTrace_rev hg n X hX i
  have h2 : weightTrace q n Y i = weightTrace q n Y i.rev := weightTrace_rev hg n Y hY i
  simp only [quantumTrace_eq, h1, h2]
  ring

/-- **The same against free nucleons.** A free proton has quantum trace `q·s` and a free neutron
`q⁻¹·s`. The nucleus with `z` protons and `n` neutrons has charge weight `q^(z−n)`, and the ratio to
its free nucleons equals the ratio for the mirror. -/
theorem quantumTrace_free_ratio (hg : Generic q) (M : ℕ) {X : (tower q M).A}
    (hX : Commutes (tower q M).ρ X) (i : Fin (M + 1)) (z n : ℕ)
    (hi : (M : ℤ) - 2 * (i : ℕ) = z - n) (s : R) :
    quantumTrace q M X i * ((qp q 1 * s) ^ n * (qp q (-1) * s) ^ z) =
      quantumTrace q M X i.rev * ((qp q 1 * s) ^ z * (qp q (-1) * s) ^ n) := by
  have hpow : ∀ (a : ℤ) (k : ℕ), (qp q a : R) ^ k = qp q (a * k) := fun a k => by
    simp only [qp, zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val]
  have h1 : weightTrace q M X i = weightTrace q M X i.rev := weightTrace_rev hg M X hX i
  have hw : wPts q M i = (qp q ((z : ℤ) - n) : R) := by rw [wPts, hi]
  have hw' : wPts q M i.rev = (qp q ((n : ℤ) - z) : R) := by
    rw [wPts, Fin.val_rev]; congr 1; omega
  have e1 : (qp q ((z : ℤ) - n) : R) * (qp q (1 * n) * qp q (-1 * z)) = 1 := by
    rw [← qp_add, ← qp_add, ← qp_zero (q := q)]; congr 1; ring
  have e2 : (qp q ((n : ℤ) - z) : R) * (qp q (1 * z) * qp q (-1 * n)) = 1 := by
    rw [← qp_add, ← qp_add, ← qp_zero (q := q)]; congr 1; ring
  rw [quantumTrace_eq, quantumTrace_eq, hw, hw', h1]
  simp only [mul_pow, hpow]
  linear_combination weightTrace q M X i.rev * s ^ n * s ^ z * (e1 - e2)

/-- **The unnormalised quantum trace is not charge symmetric.** For generic `q` and nonzero charge it
takes the same value on a nucleus and its mirror only if the plain trace is zero. -/
theorem quantumTrace_rev_iff (hg : Generic q) (n : ℕ) {X : (tower q n).A}
    (hX : Commutes (tower q n).ρ X) (i : Fin (n + 1)) (hi : i ≠ i.rev) :
    quantumTrace q n X i = quantumTrace q n X i.rev ↔ weightTrace q n X i = 0 := by
  have h1 : weightTrace q n X i = weightTrace q n X i.rev := weightTrace_rev hg n X hX i
  rw [quantumTrace_eq, quantumTrace_eq, ← h1, ← sub_eq_zero, ← sub_mul]
  exact (wPts_sub_isUnit hg n i i.rev hi).mul_right_eq_zero

/-- **The missing premise.** For every evaluator `T`, symmetric or not, some evaluator agrees with
`T` on all nuclei with `z ≤ n` and is not charge symmetric. The symmetry of an evaluator therefore
needs its values on the proton-rich side, that is the premise that it is a readout there too. -/
theorem placement_not_forced {α : Type*} [Nontrivial α] (T : ℕ → ℕ → α) :
    ∃ S : ℕ → ℕ → α, (∀ z n, z ≤ n → S z n = T z n) ∧ ¬ MirrorPlacement.StrongChargeSymmetric S := by
  obtain ⟨c, hc⟩ := exists_ne (T 0 1)
  refine ⟨fun z n => if z ≤ n then T z n else c, fun z n h => if_pos h, fun h => hc ?_⟩
  have h1 := h.symm 1 0
  simpa using h1

end QOU.Nuclear.StrongBondFlavourBlind
