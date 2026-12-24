import QOU.BraidsAndKnots.CasimirMonodromyData
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel

/-!
# The Tits lifts of the adjacent transpositions

Let `x_ab` satisfy the `𝔤𝔩_n` commutation relations in a ring `A`. `RootUnits x` is a family of
units `E_ij`, `i ≠ j`, that behave like `exp(x_ij)`: conjugation by `E_ij^{±1}` is the exponential
of `± [x_ij, ·]`, which stops at the second commutator, and a unit that carries `x_ij` to `x_kl`
carries `E_ij` to `E_kl`. Put

  `T_ij = E_ij E_ji⁻¹ E_ij`.

* `tits_mul`: `T_ij x_ab = ± x_{s a, s b} T_ij`, `s = (i j)`.
* `tits_braid`, `tits_comm`: the `T_{j,j+1}` satisfy the braid relations, because
  `T_i T_{i+1}` carries `x_{i,i+1}, x_{i+1,i}` to `x_{i+1,i+2}, x_{i+2,i+1}` and hence `T_i` to
  `T_{i+1}`.
* `titsResidues`: so the Casimir residues with these lifts are `BraidedResidues`.

No exponential is taken here and no denominator occurs, so the ring is arbitrary. The units
`exp(x_ij)` of a representation are `QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpMul`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §2 (Tits extension).
-/

namespace QOU.BraidsAndKnots.CasimirFlatness

open KZHolonomy

variable {ι A : Type*} [DecidableEq ι] [Ring A] {x : ι → ι → A}

/-- Units `E_ij` that behave like `exp(x_ij)`. -/
structure RootUnits (x : ι → ι → A) where
  /-- The unit `exp(x_ij)`. -/
  E : ι → ι → Aˣ
  conj : ∀ {i j}, i ≠ j → ∀ a b, (E i j : A) * x a b =
    (x a b + (if a = j then x i b else 0) - (if b = i then x a j else 0) -
      if a = j ∧ b = i then x i j else 0) * E i j
  conj_inv : ∀ {i j}, i ≠ j → ∀ a b, (↑(E i j)⁻¹ : A) * x a b =
    (x a b - (if a = j then x i b else 0) + (if b = i then x a j else 0) -
      if a = j ∧ b = i then x i j else 0) * ↑(E i j)⁻¹
  carry : ∀ {i j k l} {u : Aˣ}, (u : A) * x i j = x k l * u → u * E i j = E k l * u

namespace RootUnits

variable (R : RootUnits x)

/-- `T_ij = E_ij E_ji⁻¹ E_ij`. -/
def tits (i j : ι) : Aˣ := R.E i j * (R.E j i)⁻¹ * R.E i j

/-- The sign of the Tits lift: `−1` at `i`, `1` elsewhere. -/
def sign (i a : ι) : ℤˣ := if a = i then -1 else 1

private lemma chain {E F u₀ u₁ u₂ u₃ : A} (h₁ : E * u₀ = u₁ * E) (h₂ : F * u₁ = u₂ * F)
    (h₃ : E * u₂ = u₃ * E) : E * F * E * u₀ = u₃ * (E * F * E) := by
  rw [mul_assoc, h₁, mul_assoc E, ← mul_assoc F, h₂, mul_assoc u₂, ← mul_assoc E, h₃]
  simp only [mul_assoc]

/-- **`T_ij` acts on the generators by the transposition `(i j)`, up to sign.** -/
theorem tits_mul {i j : ι} (hij : i ≠ j) (a b : ι) :
    (R.tits i j : A) * x a b = ((sign i a * sign i b : ℤˣ) : ℤ) •
      (x (Equiv.swap i j a) (Equiv.swap i j b) * R.tits i j) := by
  have hE := R.conj hij
  have hF := R.conj_inv hij.symm
  have hji := hij.symm
  rw [tits, Units.val_mul, Units.val_mul, ← smul_mul_assoc]
  by_cases ha : a = i
  · subst ha
    by_cases hb : b = a
    · subst hb
      refine chain (u₁ := x b b - x b j) (u₂ := x j j - x b j) ?_ ?_ ?_
      · rw [hE]; simp [hij] <;> noncomm_ring
      · rw [mul_sub, hF, hF]; simp [hij, hji] <;> noncomm_ring
      · rw [mul_sub, hE, hE]; simp [hij, hji, sign] <;> noncomm_ring
    · by_cases hb' : b = j
      · subst hb'
        refine chain (u₁ := x a b) (u₂ := x a b - x b b + x a a - x b a) ?_ ?_ ?_
        · rw [hE]; simp [hij, hji] <;> noncomm_ring
        · rw [hF]; simp [hij, hji] <;> noncomm_ring
        · rw [mul_sub, mul_add, mul_sub, hE, hE, hE, hE]
          simp [hij, hji, sign] <;> noncomm_ring
      · have hbj := Ne.symm hb'
        refine chain (u₁ := x a b) (u₂ := x a b - x j b) ?_ ?_ ?_
        · rw [hE]; simp [hij, hb] <;> noncomm_ring
        · rw [hF]; simp [hij, hb'] <;> noncomm_ring
        · rw [mul_sub, hE, hE]
          simp [hij, hb, hb', sign, Equiv.swap_apply_of_ne_of_ne hb hb'] <;> noncomm_ring
  · by_cases ha' : a = j
    · subst ha'
      by_cases hb : b = i
      · subst hb
        refine chain (u₁ := x a b + x b b - x a a - x b a) (u₂ := -x b a) ?_ ?_ ?_
        · rw [hE]; simp <;> noncomm_ring
        · rw [mul_sub, mul_sub, mul_add, hF, hF, hF, hF]
          simp [hij, hji] <;> noncomm_ring
        · rw [mul_neg, hE]; simp [hij, hji, sign] <;> noncomm_ring
      · by_cases hb' : b = a
        · subst hb'
          refine chain (u₁ := x b b + x i b) (u₂ := x i i + x i b) ?_ ?_ ?_
          · rw [hE]; simp [hb] <;> noncomm_ring
          · rw [mul_add, hF, hF]; simp [hij, hji] <;> noncomm_ring
          · rw [mul_add, hE, hE]; simp [hij, hji, sign] <;> noncomm_ring
        · refine chain (u₁ := x a b + x i b) (u₂ := x i b) ?_ ?_ ?_
          · rw [hE]; simp [hb] <;> noncomm_ring
          · rw [mul_add, hF, hF]; simp [hb', ha] <;> noncomm_ring
          · rw [hE]; simp [hb, hij, ha, sign, Equiv.swap_apply_of_ne_of_ne hb hb'] <;> noncomm_ring
    · by_cases hb : b = i
      · subst hb
        refine chain (u₁ := x a b - x a j) (u₂ := -x a j) ?_ ?_ ?_
        · rw [hE]; simp [ha'] <;> noncomm_ring
        · rw [mul_sub, hF, hF]; simp [ha, hij] <;> noncomm_ring
        · rw [mul_neg, hE]
          simp [ha, ha', hji, sign, Equiv.swap_apply_of_ne_of_ne ha ha'] <;> noncomm_ring
      · by_cases hb' : b = j
        · subst hb'
          refine chain (u₁ := x a b) (u₂ := x a b + x a i) ?_ ?_ ?_
          · rw [hE]; simp [ha', hb] <;> noncomm_ring
          · rw [hF]; simp [ha] <;> noncomm_ring
          · rw [mul_add, hE, hE]
            simp [ha, ha', hb, sign, Equiv.swap_apply_of_ne_of_ne ha ha'] <;> noncomm_ring
        · refine chain (u₁ := x a b) (u₂ := x a b) ?_ ?_ ?_
          · rw [hE]; simp [ha', hb] <;> noncomm_ring
          · rw [hF]; simp [ha, hb'] <;> noncomm_ring
          · rw [hE]
            simp [ha, ha', hb, sign, Equiv.swap_apply_of_ne_of_ne ha ha',
              Equiv.swap_apply_of_ne_of_ne hb hb'] <;> noncomm_ring

/-- A unit that carries `x_ij, x_ji` to `x_kl, x_lk` carries the lift `T_ij` to `T_kl`. -/
theorem mul_tits {i j k l : ι} {u : Aˣ} (h1 : (u : A) * x i j = x k l * u)
    (h2 : (u : A) * x j i = x l k * u) : u * R.tits i j = R.tits k l * u := by
  have e1 : SemiconjBy u (R.E i j) (R.E k l) := R.carry h1
  have e2 : SemiconjBy u (R.E j i) (R.E l k) := R.carry h2
  exact (e1.mul_right e2.inv_right).mul_right e1

/-- **The braid relation** `T_ab T_bc T_ab = T_bc T_ab T_bc`. -/
theorem tits_braid {a b c : ι} (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    R.tits a b * R.tits b c * R.tits a b = R.tits b c * R.tits a b * R.tits b c := by
  have s1 : Equiv.swap b c a = a := Equiv.swap_apply_of_ne_of_ne hab hac
  have s2 : Equiv.swap a b c = c := Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm
  have h1 : (R.tits b c : A) * x a b = -(x a c * R.tits b c) := by
    rw [R.tits_mul hbc, s1, Equiv.swap_apply_left]; simp [sign, hab]
  have h2 : (R.tits b c : A) * x b a = -(x c a * R.tits b c) := by
    rw [R.tits_mul hbc, s1, Equiv.swap_apply_left]; simp [sign, hab]
  have h3 : (R.tits a b : A) * x a c = -(x b c * R.tits a b) := by
    rw [R.tits_mul hab, s2, Equiv.swap_apply_left]; simp [sign, hac.symm]
  have h4 : (R.tits a b : A) * x c a = -(x c b * R.tits a b) := by
    rw [R.tits_mul hab, s2, Equiv.swap_apply_left]; simp [sign, hac.symm]
  rw [R.mul_tits (k := b) (l := c) (u := R.tits a b * R.tits b c), mul_assoc]
  · rw [Units.val_mul, mul_assoc, h1, mul_neg, ← mul_assoc, h3, neg_mul, neg_neg, mul_assoc]
  · rw [Units.val_mul, mul_assoc, h2, mul_neg, ← mul_assoc, h4, neg_mul, neg_neg, mul_assoc]

/-- Lifts of disjoint transpositions commute. -/
theorem tits_comm {a b c d : ι} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c)
    (hbd : b ≠ d) : R.tits a b * R.tits c d = R.tits c d * R.tits a b := by
  have s1 : Equiv.swap a b c = c := Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm
  have s2 : Equiv.swap a b d = d := Equiv.swap_apply_of_ne_of_ne had.symm hbd.symm
  refine R.mul_tits ?_ ?_ <;>
    rw [R.tits_mul hab, s1, s2] <;> simp [sign, hac.symm, had.symm]

end RootUnits

/-- **The Casimir residues of a `𝔤𝔩_{m+1}`-module, with the Tits lifts.** -/
def titsResidues {m : ℕ} {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x)
    (R : RootUnits x) : BraidedResidues m A :=
  casimirResidues hx (fun j => R.tits j.castSucc j.succ)
    (fun i j h => R.tits_comm (Fin.castSucc_lt_succ (i := i)).ne (by simp [Fin.ext_iff]; omega)
      (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega))
    (fun i k h => by
      have hk : k.castSucc = i.succ := Fin.ext (by simp [h])
      simp only [hk]
      exact R.tits_braid (Fin.castSucc_lt_succ (i := i)).ne
        (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega))
    (fun j => RootUnits.sign j.castSucc)
    (fun j => R.tits_mul (Fin.castSucc_lt_succ (i := j)).ne)

/-- The diagonal elements, with a minus sign, are weights for these residues. The residues shifted
by them are `x_ab x_ba + x_ba x_ab − x_aa − x_bb`; on polynomials in a `k × n` matrix this is twice
the split Casimir of `𝔤𝔩_k` (`MatrixWeyl.casimirK_eq`). -/
theorem titsResidues_weights {m : ℕ} {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x)
    (R : RootUnits x) : (titsResidues hx R).Weights (fun a => -x a a) := by
  have h : (titsResidues hx R).Weights (fun a => x a a) := casimirResidues_weights hx _ _ _ _ _
  exact ⟨fun a b => (h.comm a b).neg_left.neg_right, fun c a b => (h.res c a b).neg_left,
    fun j a => by rw [mul_neg, h.carries, neg_mul]⟩

end QOU.BraidsAndKnots.CasimirFlatness
