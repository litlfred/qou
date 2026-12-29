import Mathlib.GroupTheory.FreeGroup.Reduce
import QOU.BraidsAndKnots.LinkCarrier
import HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# An explicit Jones polynomial on `LinkCarrier.BraidClosure`

Register: `computations/probes/mtower/briefs/f14g_jones_register.md`.

The corpus already has the Kauffman spin-½ representation and its quantum trace
(`HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure`: `spinCrossPos/Neg`, `spinQTrace`, `jonesClosedBraid`, with
Reidemeister–Markov soundness `jonesClosedBraid_eq_of_equiv`). This file pulls it back to the carrier:

* `kauffmanRep m : Braid m →* (End (SpinSpace R (m+1)))ˣ`, `σᵢ ↦ σᵢ^{Kauffman}`; on any signed word it is
  `evalWord` (`kauffmanRep_mk`).
* `kauffmanTrace A : MarkovTrace R`, `tr = spinQTrace ∘ kauffmanRep`, with `z₊ = −A³`, `z₋ = −A⁻³`.
* `jones A : BraidClosure → R` (λ = `(−A³)⁻¹`, μ = 1): an explicit Jones polynomial (times the loop value
  `δ = −A² − A⁻²`) on the braid closure, agreeing with the corpus `jonesClosedBraid` on every word
  (`jones_close_mk`).
* Particle words: the electron word `σ₀σ₁σ₀` is Markov-equivalent to the Hopf braid `σ₀²`
  (`electron_markovEquiv_hopf`), so its Jones value is the Hopf value. Values at `A = 2 ∈ ZMod 37` (`t = A⁻⁴`) are
  checked by `rfl` against the known Jones polynomials: unknot `δ = 5`, positive Hopf link 30, right trefoil 31,
  figure-eight `4₁` 9 (`V(4₁) = t² − t + 1 − t⁻¹ + t⁻²`).
-/

namespace QOU.LinkCarrier

open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

variable {R : Type*} [CommRing R] (A : Rˣ)

/-- A Kauffman crossing as a unit. -/
def crossUnit (m : ℕ) (i : Fin m) : (Module.End R (SpinSpace R (m + 1)))ˣ where
  val := spinCrossPos R A (m + 1) i
  inv := spinCrossNeg R A (m + 1) i
  val_inv := spinCrossPos_mul_neg R A (m + 1) i
  inv_val := spinCrossNeg_mul_pos R A (m + 1) i

/-- The Kauffman representation of the carrier braid group. -/
def kauffmanRep (m : ℕ) : Braid m →* (Module.End R (SpinSpace R (m + 1)))ˣ :=
  lift (crossUnit A m)
    (fun i j hij => Units.ext (by
      simp only [Units.val_mul, crossUnit]
      have hi : i.val + 1 < m + 1 - 1 := by omega
      have hj : j = ⟨i.val + 1, hi⟩ := Fin.ext hij.symm
      subst hj
      exact spinCrossPos_braid R A (m + 1) i hi))
    (fun i j hij => Units.ext (by
      simp only [Units.val_mul, crossUnit]
      have := spinCross_comm R A (m + 1) j i hij true true
      simpa [spinCross] using this.symm))

@[simp] theorem kauffmanRep_σ (m : ℕ) (i : Fin m) :
    ((kauffmanRep A m (σ i) : (Module.End R (SpinSpace R (m + 1)))ˣ) : Module.End R (SpinSpace R (m + 1))) =
      spinCrossPos R A (m + 1) i := by
  rw [kauffmanRep, lift_σ]; rfl

@[simp] theorem kauffmanRep_σ_inv (m : ℕ) (i : Fin m) :
    (((kauffmanRep A m (σ i))⁻¹ : (Module.End R (SpinSpace R (m + 1)))ˣ) :
      Module.End R (SpinSpace R (m + 1))) = spinCrossNeg R A (m + 1) i := by
  rw [kauffmanRep, lift_σ]; rfl

/-- On a signed word the representation is the corpus `evalWord`. -/
theorem kauffmanRep_mk (m : ℕ) (L : List (Fin m × Bool)) :
    ((kauffmanRep A m (QuotientGroup.mk (FreeGroup.mk L)) : (Module.End R (SpinSpace R (m + 1)))ˣ) :
      Module.End R (SpinSpace R (m + 1))) = evalWord R A (m + 1) L := by
  induction L with
  | nil =>
    have : FreeGroup.mk ([] : List (Fin m × Bool)) = 1 := rfl
    rw [this]; simp [evalWord]
  | cons c L ih =>
    have e : FreeGroup.mk (c :: L) = FreeGroup.mk [c] * FreeGroup.mk L := by
      rw [FreeGroup.mul_mk]; rfl
    rw [e, QuotientGroup.mk_mul, map_mul, Units.val_mul, ih, evalWord]
    rcases c with ⟨i, b⟩
    cases b
    · have : (FreeGroup.mk [(i, false)] : FreeGroup (Fin m)) = (FreeGroup.of i)⁻¹ := by
        show _ = (FreeGroup.mk [(i, true)])⁻¹
        rw [FreeGroup.inv_mk]; rfl
      rw [this, QuotientGroup.mk_inv, map_inv]
      simp only [spinCross, Bool.false_eq_true, ↓reduceIte]
      exact congrArg (· * evalWord R A (m + 1) L) (kauffmanRep_σ_inv A m i)
    · simp only [spinCross, ↓reduceIte]
      exact congrArg (· * evalWord R A (m + 1) L) (kauffmanRep_σ A m i)

/-- The writhe of a word is the corpus `wordWrithe`. -/
theorem writhe_mk (m : ℕ) (L : List (Fin m × Bool)) :
    Multiplicative.toAdd (writhe m (QuotientGroup.mk (FreeGroup.mk L))) = wordWrithe L := by
  induction L with
  | nil => rfl
  | cons c L ih =>
    have e : FreeGroup.mk (c :: L) = FreeGroup.mk [c] * FreeGroup.mk L := by
      rw [FreeGroup.mul_mk]; rfl
    rw [e, QuotientGroup.mk_mul, map_mul, toAdd_mul, ih]
    rcases c with ⟨i, b⟩
    cases b
    · have : (FreeGroup.mk [(i, false)] : FreeGroup (Fin m)) = (FreeGroup.of i)⁻¹ := by
        show _ = (FreeGroup.mk [(i, true)])⁻¹
        rw [FreeGroup.inv_mk]; rfl
      rw [this, QuotientGroup.mk_inv, map_inv, toAdd_inv]
      show -Multiplicative.toAdd (writhe m (σ i)) + wordWrithe L = wordWrithe ((i, false) :: L)
      rw [writhe_σ]; simp [wordWrithe]
    · show Multiplicative.toAdd (writhe m (σ i)) + wordWrithe L = wordWrithe ((i, true) :: L)
      rw [writhe_σ]; simp [wordWrithe]

/-- Every element of the image commutes with the weight operator. -/
theorem weightEnd_comm (m : ℕ) (b : Braid m) :
    weightEnd R A (m + 1) * (kauffmanRep A m b : Module.End R (SpinSpace R (m + 1))) =
      (kauffmanRep A m b : Module.End R (SpinSpace R (m + 1))) * weightEnd R A (m + 1) := by
  induction b using QuotientGroup.induction_on with
  | H x =>
    rw [← FreeGroup.mk_toWord (x := x), kauffmanRep_mk]
    exact weightEnd_mul_evalWord R A (m + 1) _

/-- Adding a strand is `embEnd` on the representation. -/
theorem kauffmanRep_stab (m : ℕ) (b : Braid m) :
    ((kauffmanRep A (m + 1) (stab m b) : (Module.End R (SpinSpace R (m + 2)))ˣ) :
      Module.End R (SpinSpace R (m + 2))) = embEnd R (m + 1) (kauffmanRep A m b) := by
  induction b using QuotientGroup.induction_on with
  | H x =>
    rw [← FreeGroup.mk_toWord (x := x), kauffmanRep_mk, embEnd_evalWord, ← kauffmanRep_mk]
    congr 2
    -- `stab` of a word is the shifted word
    induction FreeGroup.toWord x with
    | nil => rfl
    | cons c L ih =>
      have e : ∀ {k} (c : Fin k × Bool) (L : List (Fin k × Bool)),
          FreeGroup.mk (c :: L) = FreeGroup.mk [c] * FreeGroup.mk L := by
        intros; rw [FreeGroup.mul_mk]; rfl
      rw [e, QuotientGroup.mk_mul, map_mul, ih, shiftWordRight, e (L := shiftWordRight L),
        QuotientGroup.mk_mul]
      congr 1
      rcases c with ⟨i, b⟩
      cases b
      · have h1 : ∀ {k} (j : Fin k), (FreeGroup.mk [(j, false)] : FreeGroup (Fin k)) = (FreeGroup.of j)⁻¹ := by
          intro k j
          show _ = (FreeGroup.mk [(j, true)])⁻¹
          rw [FreeGroup.inv_mk]; rfl
        rw [h1, h1, QuotientGroup.mk_inv, QuotientGroup.mk_inv, map_inv]
        exact congrArg (·⁻¹) (stab_σ m i)
      · exact stab_σ m i

/-- **The Kauffman Markov trace on the carrier**: `z₊ = −A³`, `z₋ = −A⁻³`. -/
def kauffmanTrace : MarkovTrace R where
  tr m b := spinQTrace R A (m + 1) (kauffmanRep A m b)
  conj m g b := by
    simp only [map_mul, map_inv, Units.val_mul]
    rw [mul_assoc, spinQTrace_mul_comm R A (m + 1) _ _ (weightEnd_comm A m g), mul_assoc,
      Units.inv_mul, mul_one]
  zp := -(A.val ^ 3)
  zm := -(A.inv ^ 3)
  stab_pos m b := by
    simp only [map_mul, Units.val_mul, kauffmanRep_stab, σlast, kauffmanRep_σ]
    exact spinQTrace_stab_pos R A m _
  stab_neg m b := by
    simp only [map_mul, map_inv, Units.val_mul, kauffmanRep_stab, σlast, kauffmanRep_σ_inv]
    exact spinQTrace_stab_neg R A m _

/-- **An explicit Jones polynomial on the braid closure** (times the loop value `δ`). -/
def jones : BraidClosure → R :=
  (kauffmanTrace A).invClosure (framingUnit R A)⁻¹ 1
    (by
      show (-(A.inv ^ 3)) * (-(A.val ^ 3)) * ((1 : Rˣ) : R) = 1
      have h : A.inv * A.val = 1 := Units.inv_mul A
      rw [Units.val_one]
      linear_combination (A.inv ^ 2 * A.val ^ 2 + A.inv * A.val + 1) * h)
    (by
      show (-(A.val ^ 3)) * (-(A.inv ^ 3)) * ((1 : Rˣ) : R) = 1
      have h : A.val * A.inv = 1 := Units.mul_inv A
      rw [Units.val_one]
      linear_combination (A.val ^ 2 * A.inv ^ 2 + A.val * A.inv + 1) * h)

/-- It agrees with the corpus `jonesClosedBraid` on every word. -/
theorem jones_close_mk (m : ℕ) (L : List (Fin m × Bool)) :
    jones A (close ⟨m, QuotientGroup.mk (FreeGroup.mk L)⟩) = jonesClosedBraid R A ⟨m + 1, L⟩ := by
  show (kauffmanTrace A).inv _ 1 _ = _
  simp only [MarkovTrace.inv, kauffmanTrace, Units.val_one, one_pow, mul_one, jonesClosedBraid, writhe_mk,
    kauffmanRep_mk, inv_zpow', zpow_neg]

/-! ### Particle words -/

/-- The electron word `σ₀σ₁σ₀` on three strands. -/
def electronWord : Braid 2 := σ 0 * σ 1 * σ 0

/-- The positive Hopf braid `σ₀²` on two strands. -/
def hopfWord : Braid 1 := σ 0 * σ 0

/-- **The electron closes to the Hopf link**: `σ₀σ₁σ₀ ~ σ₀σ₀σ₁ ~ σ₀²` (conjugation by `σ₀⁻¹`, then positive
destabilisation). -/
theorem electron_markovEquiv_hopf : MarkovEquiv ⟨2, electronWord⟩ ⟨1, hopfWord⟩ := by
  have h1 : MarkovStep ⟨2, (σ 0)⁻¹ * (stab 1 hopfWord * σlast 1) * ((σ 0)⁻¹)⁻¹⟩ ⟨2, stab 1 hopfWord * σlast 1⟩ :=
    MarkovStep.conj 2 _ _
  have e : ((σ 0)⁻¹ * (stab 1 hopfWord * σlast 1) * ((σ 0)⁻¹)⁻¹ : Braid 2) = electronWord := by
    simp only [hopfWord, map_mul, stab_σ, σlast, electronWord, inv_inv]
    have : (Fin.castSucc (0 : Fin 1) : Fin 2) = 0 := rfl
    rw [this]
    have : (Fin.last 1 : Fin 2) = 1 := rfl
    rw [this]
    group
  rw [e] at h1
  exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.rel _ _ h1)
    (Relation.EqvGen.rel _ _ (MarkovStep.stabPos 1 hopfWord))

theorem jones_electron_eq_hopf : jones A (close ⟨2, electronWord⟩) = jones A (close ⟨1, hopfWord⟩) :=
  congrArg (jones A) ((close_eq_iff _ _).mpr electron_markovEquiv_hopf)

/-- `A = 2 ∈ (ZMod 37)ˣ`, `A⁻¹ = 19`. -/
abbrev A37 : (ZMod 37)ˣ := u2Mod37

/-- Electron word `σ₀σ₁σ₀`, as a signed word. -/
def electronSigned : List (Fin 2 × Bool) := [(0, true), (1, true), (0, true)]
/-- Figure-eight `4₁ = (σ₀σ₁⁻¹)²`. -/
def figureEightSigned : List (Fin 2 × Bool) := [(0, true), (1, false), (0, true), (1, false)]
/-- Right trefoil `σ₀³`. -/
def trefoilSigned : List (Fin 1 × Bool) := [(0, true), (0, true), (0, true)]
/-- Positive Hopf `σ₀²`. -/
def hopfSigned : List (Fin 1 × Bool) := [(0, true), (0, true)]

/-- Known values `δ · V(t)` at `A = 2`, `t = A⁻⁴` in `ZMod 37`: unknot 5, Hopf `−t^{1/2} − t^{5/2}` ↦ 30,
right trefoil `t + t³ − t⁴` ↦ 31, `4₁` `t² − t + 1 − t⁻¹ + t⁻²` ↦ 9. -/
theorem jones_electron_mod37 : jones A37 (close ⟨2, QuotientGroup.mk (FreeGroup.mk electronSigned)⟩) = 30 := by
  rw [jones_close_mk]; rfl

theorem jones_hopf_mod37' : jones A37 (close ⟨1, QuotientGroup.mk (FreeGroup.mk hopfSigned)⟩) = 30 := by
  rw [jones_close_mk]; rfl

theorem jones_trefoil_mod37' : jones A37 (close ⟨1, QuotientGroup.mk (FreeGroup.mk trefoilSigned)⟩) = 31 := by
  rw [jones_close_mk]; rfl

theorem jones_figureEight_mod37 :
    jones A37 (close ⟨2, QuotientGroup.mk (FreeGroup.mk figureEightSigned)⟩) = 9 := by
  rw [jones_close_mk]; rfl

theorem jones_unknot_mod37 : jones A37 (close ⟨0, 1⟩) = 5 := by
  have : (1 : Braid 0) = QuotientGroup.mk (FreeGroup.mk []) := rfl
  rw [this, jones_close_mk]; rfl

end QOU.LinkCarrier
