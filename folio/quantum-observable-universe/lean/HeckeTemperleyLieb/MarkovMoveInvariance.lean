/-
# `QOU.MathlibExt.MarkovMoveInvariance` — the normalised Markov trace is a Markov invariant

For a Markov trace `T` on a tower `H 0 ⊆ H 1 ⊆ ⋯` (`OcneanuTrace.MarkovTrace`) whose generators
satisfy the braid relations (`BraidedTower`), over any commutative ring `R`:

* `rep T n : BraidGroup n →* Aˣ`, `σᵢ ↦ gᵢ` (the Artin relations hold by `BraidedTower`), lands in
  `H n` (`rep_mem`) and is compatible with adding a strand (`rep_incl`);
* `MarkovStep` / `MarkovEquiv`: conjugation and positive / negative stabilisation, and the
  equivalence they generate;
* `normTr`: `s^{-(n+e)} t^{-(n-e)} tr(ρ β)` for `β` on `n + 1` strands of writhe `e`, with units
  `s² = z`, `t² = z₋` — the writhe-normalised trace `(z z₋)^{-n/2} (z/z₋)^{-e/2} tr`, with no
  square root taken in `R` itself;
* `normTr_eq_of_markovEquiv`: Markov-equivalent braids have equal normalised traces;
* `transfer_matrix_level_independence`: bundled with the constituent–composite agreement for
  generator-monotone words and their rotations (from `tr_chainWord` and trace cyclicity).

By Markov's theorem (markov1936; birman1974) braids with ambient-isotopic closures are Markov
equivalent; that topological step is cited, not formalised here.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [birman1974] Braids, Links, and Mapping Class Groups, Thm 2.3 (Markov's theorem).
-/
import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.HeckeSandwichReduces
import HeckeTemperleyLieb.OcneanuChainFactorisation

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

namespace QOU.MathlibExt.MarkovMoveInvariance

open QOU.MathlibExt.Braid QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces

/-! ## The inclusion `B_{n+1} ⊆ B_{n+2}` and the writhe -/

theorem incl_relators (n : ℕ) :
    ∀ r ∈ braidRelators n,
      FreeGroup.lift (fun i : Fin n => (σ (Fin.castSucc i) : BraidGroup (n + 1))) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    exact PresentedGroup.one_of_mem (Or.inl ⟨Fin.castSucc i, Fin.castSucc j, by simpa using hij, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    exact PresentedGroup.one_of_mem
      (Or.inr ⟨Fin.castSucc i, by simp, by rfl⟩)

/-- The inclusion of braid groups adding one strand on the right: `σᵢ ↦ σᵢ`. -/
def incl (n : ℕ) : BraidGroup n →* BraidGroup (n + 1) :=
  PresentedGroup.toGroup (incl_relators n)

@[simp] theorem incl_σ (n : ℕ) (i : Fin n) : incl n (σ i) = σ (Fin.castSucc i) :=
  PresentedGroup.toGroup.of _

/-- The writhe (exponent sum) of a braid, as an integer. -/
def writhe (n : ℕ) (β : BraidGroup n) : ℤ := Multiplicative.toAdd (exponentSum n β)

theorem writhe_mul (n : ℕ) (β γ : BraidGroup n) : writhe n (β * γ) = writhe n β + writhe n γ := by
  simp [writhe]

theorem writhe_inv (n : ℕ) (β : BraidGroup n) : writhe n β⁻¹ = -writhe n β := by
  simp [writhe]

theorem writhe_σ (n : ℕ) (i : Fin n) : writhe n (σ i) = 1 := by
  simp [writhe]

theorem writhe_incl (n : ℕ) (β : BraidGroup n) : writhe (n + 1) (incl n β) = writhe n β := by
  have : (exponentSum (n + 1)).comp (incl n) = exponentSum n :=
    PresentedGroup.ext (fun i => by
      show exponentSum (n + 1) (incl n (σ i)) = exponentSum n (σ i)
      rw [incl_σ, exponentSum_σ, exponentSum_σ])
  simp only [writhe]
  rw [← this]; rfl

/-! ## The representation of `B_{n+1}` in a braided Markov tower -/

section Rep

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) [hbt : BraidedTower T]

/-- The generator `g i` as a unit, with inverse `ginv i`. -/
def gUnit (i : ℕ) : Aˣ := ⟨T.g i, T.ginv i, T.mul_ginv i, T.ginv_mul i⟩

theorem rep_relators (n : ℕ) :
    ∀ r ∈ braidRelators n, FreeGroup.lift (fun i : Fin n => gUnit T i) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    have hc : gUnit T i * gUnit T j = gUnit T j * gUnit T i :=
      Units.ext (hbt.far j i (by omega)).symm
    rw [hc]; group
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    have hb : gUnit T i * gUnit T (i + 1) * gUnit T i
        = gUnit T (i + 1) * gUnit T i * gUnit T (i + 1) :=
      Units.ext (hbt.braid i).symm
    rw [mul_inv_eq_one]
    exact hb

/-- **The representation** `ρ : B_{n+1} → Aˣ`, `σᵢ ↦ gᵢ`. -/
def rep (n : ℕ) : BraidGroup n →* Aˣ := PresentedGroup.toGroup (rep_relators T n)

@[simp] theorem rep_σ (n : ℕ) (i : Fin n) : rep T n (σ i) = gUnit T i :=
  PresentedGroup.toGroup.of _

theorem rep_incl (n : ℕ) (β : BraidGroup n) : rep T (n + 1) (incl n β) = rep T n β := by
  have : (rep T (n + 1)).comp (incl n) = rep T n :=
    PresentedGroup.ext (fun i => by
      show rep T (n + 1) (incl n (σ i)) = rep T n (σ i)
      rw [incl_σ, rep_σ, rep_σ]; rfl)
  rw [← this]; rfl

/-- `ρ(β)` lies in the `n`-th stage of the tower. -/
theorem rep_mem (n : ℕ) (β : BraidGroup n) : ((rep T n β : Aˣ) : A) ∈ T.H n := by
  let S : Subgroup Aˣ :=
    { carrier := {u | (u : A) ∈ T.H n ∧ ((u⁻¹ : Aˣ) : A) ∈ T.H n}
      mul_mem' := fun {a b} ha hb => ⟨by simpa using (T.H n).mul_mem ha.1 hb.1,
        by simpa [mul_inv_rev] using (T.H n).mul_mem hb.2 ha.2⟩
      one_mem' := ⟨by simp, by simp⟩
      inv_mem' := fun {a} ha => ⟨ha.2, by simpa using ha.1⟩ }
  have hgen : ∀ i : Fin n, rep T n (σ i) ∈ S := by
    intro i
    rw [rep_σ]
    have hle : T.H ((i : ℕ) + 1) ≤ T.H n := T.H_mono (by omega)
    exact ⟨hle (T.g_mem i), hle (T.ginv_mem i)⟩
  have htop : S.comap (rep T n) = ⊤ := by
    rw [eq_top_iff, ← PresentedGroup.closure_range_of, Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    exact hgen i
  have hβ : β ∈ S.comap (rep T n) := by rw [htop]; trivial
  exact hβ.1

end Rep

/-! ## Markov moves and the normalised trace -/

/-- One **Markov move** between braids on possibly different numbers of strands
(`⟨n, β⟩` is a braid on `n + 1` strands): conjugation, and positive or negative
stabilisation by the new last generator. -/
inductive MarkovStep : (Σ n, BraidGroup n) → (Σ n, BraidGroup n) → Prop
  | conj (n : ℕ) (β γ : BraidGroup n) : MarkovStep ⟨n, β⟩ ⟨n, γ * β * γ⁻¹⟩
  | stab (n : ℕ) (β : BraidGroup n) : MarkovStep ⟨n, β⟩ ⟨n + 1, incl n β * σ (Fin.last n)⟩
  | stabInv (n : ℕ) (β : BraidGroup n) :
      MarkovStep ⟨n, β⟩ ⟨n + 1, incl n β * (σ (Fin.last n))⁻¹⟩

/-- **Markov equivalence**: the equivalence relation generated by the Markov moves. By
Markov's theorem two braids are Markov equivalent exactly when their closures are
ambient-isotopic links. -/
def MarkovEquiv : (Σ n, BraidGroup n) → (Σ n, BraidGroup n) → Prop :=
  Relation.EqvGen MarkovStep

section Normalised

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) [hbt : BraidedTower T]

theorem tr_rep_conj (n : ℕ) (β γ : BraidGroup n) :
    T.tr (rep T n (γ * β * γ⁻¹) : A) = T.tr (rep T n β : A) := by
  rw [map_mul, map_mul, map_inv, Units.val_mul, Units.val_mul]
  exact T.tr_conj_units _ _

theorem tr_rep_stab (n : ℕ) (β : BraidGroup n) :
    T.tr (rep T (n + 1) (incl n β * σ (Fin.last n)) : A) = T.z * T.tr (rep T n β : A) := by
  rw [map_mul, rep_incl, rep_σ, Units.val_mul]
  exact T.markov n _ (rep_mem T n β)

theorem tr_rep_stabInv (n : ℕ) (β : BraidGroup n) :
    T.tr (rep T (n + 1) (incl n β * (σ (Fin.last n))⁻¹) : A)
      = T.zinv * T.tr (rep T n β : A) := by
  rw [map_mul, map_inv, rep_incl, rep_σ, Units.val_mul]
  exact T.markov_inv n _ (rep_mem T n β)

variable (s t : Rˣ)

/-- **The writhe- and strand-normalised trace**
`tr^(β) = s^{-(n+e)} t^{-(n-e)} tr(ρ β)` for `β` on `n + 1` strands with writhe `e`, where
`s² = z` and `t² = z₋`: this is `(z z₋)^{-n/2} (z/z₋)^{-e/2} tr(ρ β)`, written with integer
powers of the chosen square roots. -/
def normTr (b : Σ n, BraidGroup n) : R :=
  ((s ^ (-((b.1 : ℤ) + writhe b.1 b.2)) * t ^ (-((b.1 : ℤ) - writhe b.1 b.2)) : Rˣ) : R)
    * T.tr (rep T b.1 b.2 : A)

variable {s t}

theorem normTr_step (hs : (s : R) ^ 2 = T.z) (ht : (t : R) ^ 2 = T.zinv)
    {b c : Σ n, BraidGroup n} (h : MarkovStep b c) : normTr T s t b = normTr T s t c := by
  cases h with
  | conj n β γ =>
    simp only [normTr]
    rw [tr_rep_conj, writhe_mul, writhe_mul, writhe_inv]
    ring_nf
  | stab n β =>
    simp only [normTr]
    rw [tr_rep_stab, writhe_mul, writhe_incl, writhe_σ, ← hs]
    have e1 : -(((n + 1 : ℕ) : ℤ) + (writhe n β + 1)) = -((n : ℤ) + writhe n β) + (-2) := by
      push_cast; ring
    have e2 : -(((n + 1 : ℕ) : ℤ) - (writhe n β + 1)) = -((n : ℤ) - writhe n β) := by
      push_cast; ring
    rw [e1, e2, zpow_add, Units.val_mul, Units.val_mul, Units.val_mul]
    have : ((s ^ (-2 : ℤ) : Rˣ) : R) * (s : R) ^ 2 = 1 := by
      rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]
      simp
    linear_combination (-((s ^ (-((n : ℤ) + writhe n β)) : Rˣ) : R)
      * ((t ^ (-((n : ℤ) - writhe n β)) : Rˣ) : R) * T.tr (rep T n β : A)) * this
  | stabInv n β =>
    simp only [normTr]
    rw [tr_rep_stabInv, writhe_mul, writhe_inv, writhe_incl, writhe_σ, ← ht]
    have e1 : -(((n + 1 : ℕ) : ℤ) + (writhe n β + -1)) = -((n : ℤ) + writhe n β) := by
      push_cast; ring
    have e2 : -(((n + 1 : ℕ) : ℤ) - (writhe n β + -1)) = -((n : ℤ) - writhe n β) + (-2) := by
      push_cast; ring
    rw [e1, e2, zpow_add, Units.val_mul, Units.val_mul, Units.val_mul]
    have : ((t ^ (-2 : ℤ) : Rˣ) : R) * (t : R) ^ 2 = 1 := by
      rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]
      simp
    linear_combination (-((s ^ (-((n : ℤ) + writhe n β)) : Rˣ) : R)
      * ((t ^ (-((n : ℤ) - writhe n β)) : Rˣ) : R) * T.tr (rep T n β : A)) * this

/-- **Markov invariance of the normalised trace.** Markov-equivalent braids have equal
writhe- and strand-normalised traces. -/
theorem normTr_eq_of_markovEquiv (hs : (s : R) ^ 2 = T.z) (ht : (t : R) ^ 2 = T.zinv)
    {b c : Σ n, BraidGroup n} (h : MarkovEquiv b c) : normTr T s t b = normTr T s t c := by
  induction h with
  | rel _ _ h => exact normTr_step T hs ht h
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-- Conjugate braids have equal unnormalised traces. -/
theorem tr_rep_isConj (n : ℕ) {β β' : BraidGroup n} (h : IsConj β β') :
    T.tr (rep T n β : A) = T.tr (rep T n β' : A) := by
  obtain ⟨c, hc⟩ := isConj_iff.1 h
  rw [← hc, tr_rep_conj]

end Normalised

/-! ## `prop:transfer-matrix-level-independence`, bundled -/

section Bundle

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) [hbt : BraidedTower T]

/-- **Transfer-matrix level independence.** For a Markov trace on a braided tower (for
instance the Ocneanu trace on the Hecke tower, `ocneanuMarkovTraceAt`):

1. *constituent–composite agreement*: the trace of a generator-monotone word with letters
   `a σ + b` is the product of the constituent factors `z a + b`, and so is the trace of
   every cyclic rotation of it;
2. conjugate braids have equal traces;
3. Markov-equivalent braids (on any numbers of strands) have equal writhe- and
   strand-normalised traces `s^{-(n+e)} t^{-(n-e)} tr(ρ β)`, `s² = z`, `t² = z₋`. -/
theorem transfer_matrix_level_independence {s t : Rˣ} (hs : (s : R) ^ 2 = T.z)
    (ht : (t : R) ^ 2 = T.zinv) :
    (∀ (a b : ℕ → R) (n k : ℕ),
      ∏ i ∈ Finset.range k, (T.z * a (n + i) + b (n + i)) = T.tr (T.chainWord a b n k))
    ∧ (∀ (a b : ℕ → R) (n j k : ℕ),
      ∏ i ∈ Finset.range (j + k), (T.z * a (n + i) + b (n + i))
        = T.tr (stabWord (fun m => T.chainLetter (a m) (b m) m) (n + j) k
            * stabWord (fun m => T.chainLetter (a m) (b m) m) n j))
    ∧ (∀ (n : ℕ) (β β' : BraidGroup n), IsConj β β' →
      T.tr (rep T n β : A) = T.tr (rep T n β' : A))
    ∧ (∀ b c : Σ n, BraidGroup n, MarkovEquiv b c → normTr T s t b = normTr T s t c) := by
  have mono : ∀ (a b : ℕ → R) (n k : ℕ),
      ∏ i ∈ Finset.range k, (T.z * a (n + i) + b (n + i)) = T.tr (T.chainWord a b n k) := by
    intro a b n k
    rw [T.tr_chainWord]
    exact Finset.prod_congr rfl (fun i _ => by ring)
  refine ⟨mono, ?_, fun n β β' h => tr_rep_isConj T n h,
    fun b c h => normTr_eq_of_markovEquiv T hs ht h⟩
  intro a b n j k
  rw [T.tr_mul_comm, ← stabWord_add, mono]
  rfl

end Bundle

end QOU.MathlibExt.MarkovMoveInvariance
