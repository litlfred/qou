import QOU.BraidsAndKnots.CasimirMonodromyData
import Mathlib.Algebra.Algebra.Basic

/-!
# Shifting braided residues by commuting pairs

`BraidedResidues.Weights` shifts the residues `Ω_ab` by `w_a + w_b`. The split Casimir of `𝔰𝔩_k`
differs from that of `𝔤𝔩_k` by a multiple of a product `w_a w_b`, so a shift by a general
symmetric family `v_ab` is needed. `BraidedResidues.Pairs` lists what the family must satisfy,
`BraidedResidues.addPairs` is the shift, and `Weights.pairs` gives the family
`w_a + w_b + c w_a w_b`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §3.
-/

namespace KZHolonomy

/-- The infinitesimal braid relations survive the addition of a symmetric family that commutes with
itself and with the residues. -/
theorem General.FourT.add_of_commute {n : ℕ} {A : Type*} [Ring A] {Ω v : Fin n → Fin n → A}
    (hΩ : General.FourT Ω) (symm : ∀ a b, v a b = v b a) (comm : ∀ a b c d, Commute (v a b) (v c d))
    (res : ∀ a b c d, Commute (v a b) (Ω c d)) : General.FourT fun a b => Ω a b + v a b := by
  refine ⟨fun a b => by rw [hΩ.symm, symm], fun a b c d h1 h2 h3 h4 => ?_, fun a b d h1 h2 h3 => ?_⟩
  · exact ((hΩ.disj a b c d h1 h2 h3 h4).add_right (res c d a b).symm).add_left
      ((res a b c d).add_right (comm a b c d))
  · rw [add_add_add_comm]
    exact ((hΩ.tri a b d h1 h2 h3).add_right
      ((res a d a b).symm.add_right (res b d a b).symm)).add_left
      (((res a b a d).add_right (res a b b d)).add_right ((comm a b a d).add_right (comm a b b d)))

namespace BraidedResidues

variable {m : ℕ} {A : Type*} [Ring A]

/-- A symmetric family of elements that commute with each other and with the residues, and are
relabelled by the lifts `S_j`. -/
structure Pairs (D : BraidedResidues m A) (v : Fin (m + 1) → Fin (m + 1) → A) : Prop where
  symm : ∀ a b, v a b = v b a
  comm : ∀ a b c d, Commute (v a b) (v c d)
  res : ∀ a b c d, Commute (v a b) (D.Ω c d)
  carries : ∀ j a b, (D.S j : A) * v a b = v (adjSwap j a) (adjSwap j b) * D.S j

/-- **Shift by pairs**: the residues `Ω_ab + v_ab`, with the same lifts. -/
def addPairs (D : BraidedResidues m A) {v : Fin (m + 1) → Fin (m + 1) → A} (h : D.Pairs v) :
    BraidedResidues m A where
  Ω a b := D.Ω a b + v a b
  fourT := D.fourT.add_of_commute h.symm h.comm h.res
  S := D.S
  comm := D.comm
  braid := D.braid
  carries j a b := by simp only [mul_add, add_mul, h.carries, D.carries j a b]

/-- The opposite family. -/
theorem Pairs.neg {D : BraidedResidues m A} {v : Fin (m + 1) → Fin (m + 1) → A} (h : D.Pairs v) :
    D.Pairs fun a b => -v a b :=
  ⟨fun a b => congrArg _ (h.symm a b), fun a b c d => (h.comm a b c d).neg_left.neg_right,
    fun a b c d => (h.res a b c d).neg_left, fun j a b => by rw [mul_neg, h.carries, neg_mul]⟩

/-- The family is one of pairs for the shifted residues too. -/
theorem Pairs.shift {D : BraidedResidues m A} {u v : Fin (m + 1) → Fin (m + 1) → A}
    (hu : D.Pairs u) (hv : D.Pairs v) (huv : ∀ a b c d, Commute (v a b) (u c d)) :
    (D.addPairs hu).Pairs v :=
  ⟨hv.symm, hv.comm, fun a b c d => (hv.res a b c d).add_right (huv a b c d), hv.carries⟩

/-- **The pairs of a family of weights**: `w_a + w_b + c w_a w_b`. -/
theorem Weights.pairs {R : Type*} [CommRing R] [Algebra R A] {D : BraidedResidues m A}
    {w : Fin (m + 1) → A} (h : D.Weights w) (c : R) :
    D.Pairs fun a b => w a + w b + c • (w a * w b) := by
  have key : ∀ {z : A} a b, (∀ a, Commute z (w a)) → Commute z (w a + w b + c • (w a * w b)) :=
    fun a b hz => ((hz a).add_right (hz b)).add_right (((hz a).mul_right (hz b)).smul_right c)
  refine ⟨fun a b => ?_, fun a b _ _ => key _ _ fun e => (key a b fun f => h.comm e f).symm,
    fun a b c d => (key a b fun e => (h.res e c d).symm).symm, fun j a b => ?_⟩
  · beta_reduce; rw [(h.comm a b).eq, add_comm (w a)]
  · rw [mul_add, mul_add, h.carries, h.carries, mul_smul_comm, ← mul_assoc, h.carries, mul_assoc,
      h.carries, ← mul_assoc, ← smul_mul_assoc, ← add_mul, ← add_mul]

end BraidedResidues

end KZHolonomy
