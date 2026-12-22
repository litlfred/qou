import QOU.BraidsAndKnots.CasimirConnectionFlatness
import QOU.Core.KZHolonomyBraidRep
import MathlibExt.KZHolonomy.FlatnessGeneral
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Int.Order.Units

/-!
# Residues with a braided lift of the symmetric group

The Knizhnik–Zamolodchikov connection of a symmetric-group module and the Casimir connection of a
`𝔤𝔩_n`-module have the same shape `d − κ Σ Ω_ab d log(z_a − z_b)`. They differ in how the
symmetric group acts on the coefficients: for the first it acts honestly; for the second only a
braided lift of it acts (the Tits lifts `exp(e_j) exp(−f_j) exp(e_j)`, whose squares are signs).
`BraidedResidues` records what the monodromy construction needs in both cases:

* residues `Ω_ab` with the infinitesimal braid relations (`General.FourT`);
* units `S_j`, `j < m`, with the braid relations and `S_j Ω_ab = Ω_{s_j a, s_j b} S_j`.

`casimirK_fourT` proves the first item for `Ω_ab = x_ab x_ba + x_ba x_ab`, from the `𝔤𝔩_n`
commutation relations alone. `casimirResidues` gives both for units `S_j` that satisfy the braid
relations and send `x_ab` to `± x_{s_j a, s_j b}`; the sign drops out of `Ω_ab`.

Everything here is over an arbitrary ring; the connection and its monodromy are in
`QOU.Transcendental.BraidsAndKnots.CasimirMonodromy`.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), §2–§3.
-/

namespace KZHolonomy

open QOU.BraidsAndKnots.CasimirFlatness

variable {m n : ℕ} {A : Type*} [Ring A]

/-- `S` carries the residues `Ω` to their relabelling by `π`: `S Ω_ab = Ω_{π a, π b} S`. -/
def Carries (Ω : Fin n → Fin n → A) (S : A) (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ a b, S * Ω a b = Ω (π a) (π b) * S

lemma Carries.one (Ω : Fin n → Fin n → A) : Carries Ω 1 1 := fun a b => by simp

lemma Carries.mul {Ω : Fin n → Fin n → A} {S T : A} {π τ : Equiv.Perm (Fin n)}
    (hS : Carries Ω S π) (hT : Carries Ω T τ) : Carries Ω (S * T) (π * τ) := fun a b => by
  rw [mul_assoc, hT, ← mul_assoc, hS, mul_assoc]; rfl

/-- A relabelling of the residues relabels the connection form. -/
theorem Carries.kzOpOf {k : Type*} [CommRing k] [Algebra k A] {Ω : Fin n → Fin n → A} {S : A}
    {π : Equiv.Perm (Fin n)} (hS : Carries Ω S π) (x : Fin n → Fin n → k) :
    S * General.kzOpOf Ω (fun a b => x (π a) (π b)) = General.kzOpOf Ω x * S := by
  simp only [General.kzOpOf, Finset.mul_sum, Finset.sum_mul]
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun a _ => ?_
  conv_rhs => rw [← Equiv.sum_comp π]
  exact Finset.sum_congr rfl fun b _ => by rw [mul_smul_comm, smul_mul_assoc, hS]

/-- Residues with the infinitesimal braid relations and a braided lift of the adjacent
transpositions acting on them. -/
structure BraidedResidues (m : ℕ) (A : Type*) [Ring A] where
  /-- The residue on `z_a = z_b`. -/
  Ω : Fin (m + 1) → Fin (m + 1) → A
  fourT : General.FourT Ω
  /-- The lift of the adjacent transposition `s_j`. -/
  S : Fin m → Aˣ
  comm : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → S i * S j = S j * S i
  braid : ∀ i k : Fin m, (k : ℕ) = i + 1 → S i * S k * S i = S k * S i * S k
  carries : ∀ j, Carries Ω (S j : A) (adjSwap j)

/-- **The Casimir residues satisfy the infinitesimal braid relations.** -/
theorem casimirK_fourT {x : Fin n → Fin n → A} (hx : GLRelations x) :
    General.FourT (casimirK x) where
  symm := casimirK_symm x
  disj _ _ _ _ hac had hbc hbd := casimirK_commute_of_disjoint hx hac had hbc hbd
  tri a b d hab hbd had := by
    have h := (casimirK_commute_A2 hx hab had hbd).sub_right (Commute.refl (casimirK x a b))
    rwa [show casimirK x a b + casimirK x b d + casimirK x a d - casimirK x a b =
      casimirK x a d + casimirK x b d by abel] at h

/-- If `S x_ab = ε_a ε_b x_{π a, π b} S` with signs `ε`, then `S` relabels the Casimir residues. -/
theorem carries_casimirK {x : Fin n → Fin n → A} {S : A} {π : Equiv.Perm (Fin n)} (ε : Fin n → ℤˣ)
    (h : ∀ a b, S * x a b = ((ε a * ε b : ℤˣ) : ℤ) • (x (π a) (π b) * S)) :
    Carries (casimirK x) S π := fun a b => by
  have key : ∀ a b, S * (x a b * x b a) = x (π a) (π b) * x (π b) (π a) * S := fun a b => by
    rw [← mul_assoc, h, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul, ← Units.val_mul,
      mul_comm (ε b), Int.units_mul_self, Units.val_one, one_smul, mul_assoc]
  rw [casimirK, casimirK, mul_add, add_mul, key, key]

/-- **The Casimir residues of a `𝔤𝔩_{m+1}`-module** with a braided lift `S_j` of the adjacent
transpositions that acts on the root vectors by relabelling up to sign. -/
def casimirResidues {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x) (S : Fin m → Aˣ)
    (comm : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → S i * S j = S j * S i)
    (braid : ∀ i k : Fin m, (k : ℕ) = i + 1 → S i * S k * S i = S k * S i * S k)
    (ε : Fin m → Fin (m + 1) → ℤˣ)
    (h : ∀ j a b, (S j : A) * x a b =
      ((ε j a * ε j b : ℤˣ) : ℤ) • (x (adjSwap j a) (adjSwap j b) * S j)) :
    BraidedResidues m A where
  Ω := casimirK x
  fourT := casimirK_fourT hx
  S := S
  comm := comm
  braid := braid
  carries j := carries_casimirK (ε j) (h j)

/-- **Base change with a formal coupling.** Push the data through a ring homomorphism `f` and
multiply the residues by an element `c` that commutes with the image of `f`. For `f : A → A⟦h⟧`
and `c = h` this is the family `h Ω_ab` over formal power series. -/
def BraidedResidues.scale {B : Type*} [Ring B] (D : BraidedResidues m A) (f : A →+* B) (c : B)
    (hc : ∀ a, Commute c (f a)) : BraidedResidues m B where
  Ω a b := c * f (D.Ω a b)
  fourT := by
    have key : ∀ {u v : A}, Commute u v → Commute (c * f u) (c * f v) := fun {u v} h =>
      ((Commute.refl c).mul_right (hc v)).mul_left ((hc u).symm.mul_right (h.map f))
    refine ⟨fun a b => by rw [D.fourT.symm], fun a b d e h1 h2 h3 h4 =>
      key (D.fourT.disj a b d e h1 h2 h3 h4), fun a b d h1 h2 h3 => ?_⟩
    rw [← mul_add, ← map_add]
    exact key (D.fourT.tri a b d h1 h2 h3)
  S j := Units.map f (D.S j)
  comm i j h := by rw [← map_mul, D.comm i j h, map_mul]
  braid i k h := by rw [← map_mul, ← map_mul, D.braid i k h, map_mul, map_mul]
  carries j a b := by
    show f (D.S j) * (c * f _) = c * f _ * f (D.S j)
    rw [← mul_assoc, ← (hc _).eq, mul_assoc, ← map_mul, D.carries j a b, map_mul, mul_assoc]

/-- Weights for the data `D`: commuting elements `w_a` that commute with the residues and are
relabelled by the lifts `S_j`. -/
structure BraidedResidues.Weights (D : BraidedResidues m A) (w : Fin (m + 1) → A) : Prop where
  comm : ∀ a b, Commute (w a) (w b)
  res : ∀ c a b, Commute (w c) (D.Ω a b)
  carries : ∀ j a, (D.S j : A) * w a = w (adjSwap j a) * D.S j

/-- **Shift by weights**: the residues `Ω_ab + w_a + w_b`, with the same lifts. -/
def BraidedResidues.addWeights (D : BraidedResidues m A) {w : Fin (m + 1) → A} (h : D.Weights w) :
    BraidedResidues m A where
  Ω a b := D.Ω a b + (w a + w b)
  fourT := by
    have hw : ∀ a b c d, Commute (w a + w b) (D.Ω c d) := fun a b c d =>
      (h.res a c d).add_left (h.res b c d)
    have hww : ∀ a b c d, Commute (w a + w b) (w c + w d) := fun a b c d =>
      ((h.comm a c).add_right (h.comm a d)).add_left ((h.comm b c).add_right (h.comm b d))
    refine ⟨fun a b => by rw [D.fourT.symm, add_comm (w a)], fun a b c d h1 h2 h3 h4 => ?_,
      fun a b d h1 h2 h3 => ?_⟩
    · exact ((D.fourT.disj a b c d h1 h2 h3 h4).add_right (hw c d a b).symm).add_left
        ((hw a b c d).add_right (hww a b c d))
    · rw [add_add_add_comm]
      exact ((D.fourT.tri a b d h1 h2 h3).add_right
        ((hw a d a b).symm.add_right (hw b d a b).symm)).add_left
        (((hw a b a d).add_right (hw a b b d)).add_right
          ((hww a b a d).add_right (hww a b b d)))
  S := D.S
  comm := D.comm
  braid := D.braid
  carries j a b := by
    simp only [mul_add, add_mul, h.carries, D.carries j a b]

/-- The diagonal elements `x_aa` are weights for the Casimir residues. -/
theorem casimirResidues_weights {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x)
    (S : Fin m → Aˣ) (comm) (braid) (ε) (h) :
    (casimirResidues hx S comm braid ε h).Weights (fun a => x a a) where
  comm a b := by
    by_cases hab : a = b
    · subst hab; exact Commute.refl _
    · exact commute_of_ne hx hab (Ne.symm hab)
  res c a b := by
    show Commute _ (casimirK x a b)
    by_cases hab : a = b
    · subst hab
      have hc : Commute (x c c) (x a a) := by
        by_cases hca : c = a
        · rw [hca]
        · exact commute_of_ne hx hca (Ne.symm hca)
      exact (hc.mul_right hc).add_right (hc.mul_right hc)
    · exact diag_commute_casimirK hx c hab
  carries j a := by
    show (S j : A) * x a a = x (adjSwap j a) (adjSwap j a) * S j
    rw [h, Int.units_mul_self, Units.val_one, one_smul]

end KZHolonomy
