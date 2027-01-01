/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonStrandCircle
import MathlibExt.MurphyPowerSumAlgebra
import BraidKnotOctonion.SkeinDatum
import HeckeTemperleyLieb.HeckeInclusion

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Morton 2001, Theorem 3.9: power sums of the Murphy operators

**Theorem (`morton_powerSum`).** Let `C` be a ribbon category linear over a commutative ring `R`, and
let `E` be an object whose braiding satisfies the Homfly skein relation `β - β⁻¹ = (s - s⁻¹) 1` and
whose twist is the scalar `v⁻¹`. For every `n` and `m`

`ψ_n(P_m) - ψ_0(P_m) = (s^m - s^{-m}) v^{-m} ∑_{j=1}^n T(j)^m` in `End(E^{⊗n})`.

* `T(j)` (`murphy E n j`): strand `j` passes once around strands `1, …, j-1`.
* `h_m` (`row`): the image of the idempotent of the Hecke algebra `H_m` for the single row with `m`
  cells. It is characterised by `σ_i h = s h = h σ_i` and `φ(h) = 1` for the character `σ_i ↦ s`
  (`RowIdempotents`), is unique (`RowIdempotents.unique`), and exists when
  `1 + s^{-2} + ⋯ + s^{-2(m-1)}` is a unit for every `m` (`RowIdempotents.exists`).
* `P_m` (`powerSumElt`): one element of `End(E^{⊗m})`, given by Newton's identity
  `m h_m = ∑_{k=1}^m P_k h_{m-k}` where the product puts closed braids side by side (`join`). It does
  not depend on `n`. Morton defines `P_m` by `∑ P_m t^m / m = log H(t)`, which is the same identity.
* `ψ_n(g)` (`psiE`): the closure of `g` passes once around the `n` strands. It is multiplicative
  (`psiE_join`) and central (`psiE_central`).
* `ψ_0(g)` (`beside`): the closure of `g` beside the `n` strands.

The family `H` is a hypothesis of the theorem. `RowIdempotents.exists` supplies it.

**What this file covers.** `End(E^{⊗n})` in an arbitrary ribbon category with the same relations takes
the place of the skein `H_n`. The skein itself is such a category (`OS.Ribbon`), and the theorem for it
is `morton_powerSum_skein` in `OS.MortonPowerSums`.

-- Ref: [morton-2001-skein-murphy] Morton, Skein theory and the Murphy operators, Theorem 3.9
-/

namespace QOU.OrientedSkein.Morton

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.BalancedCategory QOU.SchurWeyl
  MathlibExt.RibbonTrace MathlibExt.MurphySeries

universe v w

section Hecke

variable (R : Type*) [CommRing R]

/-- The character `φ_s` of the Hecke algebra, `σ_i ↦ s`. -/
noncomputable def rowChar (s u : R) (_hsu : s * u = 1) (n : ℕ) : Hecke R s u n →ₐ[R] R :=
  Hecke.lift R s u n (fun _ => s) (fun _ => by simp only [smul_eq_mul]; ring) (fun _ _ => rfl)
    (fun _ _ _ => rfl)

/-- `H n` is the idempotent of the Hecke algebra on `n + 1` strands for the single row:
`σ_i H = s H = H σ_i`, normalised by `φ_s(H) = 1`. -/
structure RowIdempotents (s u : R) (hsu : s * u = 1) (H : ∀ n, Hecke R s u n) : Prop where
  left : ∀ n i, Hecke.σ R s u n i * H n = s • H n
  right : ∀ n i, H n * Hecke.σ R s u n i = s • H n
  char_eq : ∀ n, rowChar R s u hsu n (H n) = 1

/-! ### Existence and uniqueness of the row idempotents -/

variable {R} {s u : R}

theorem σ_sq (hsu : s * u = 1) (n : ℕ) (i : Fin n) :
    Hecke.σ R s u n i * Hecke.σ R s u n i = (s - u) • Hecke.σ R s u n i + 1 := by
  have := Hecke.σ_quadratic R s u n i
  rwa [hsu, one_smul] at this

/-- The inverse generators `σ_i⁻¹ = σ_i - (s - u)`. -/
noncomputable def σneg (s u : R) (n : ℕ) : ℕ → Hecke R s u n := negOf s u n (Hecke.σ R s u n)

theorem σneg_isNeg (hsu : s * u = 1) (n : ℕ) : Neg s u n (σneg s u n) :=
  .of hsu n _ (σ_sq hsu n) (Hecke.σ_braid R s u n) (Hecke.σ_commute R s u n)

/-- Add a strand on the left: `σ_i ↦ σ_{i+1}`. -/
noncomputable def shift (s u : R) (n : ℕ) : Hecke R s u n →ₐ[R] Hecke R s u (n + 1) :=
  Hecke.lift R s u n (fun i => Hecke.σ R s u (n + 1) i.succ)
    (fun i => Hecke.σ_quadratic R s u (n + 1) i.succ)
    (fun i hi => Hecke.σ_braid R s u (n + 1) i.succ (by simpa using hi))
    (fun i j h => Hecke.σ_commute R s u (n + 1) i.succ j.succ (by simpa using h))

/-- Reverse the order of a braid word. -/
noncomputable def rev (s u : R) (n : ℕ) : Hecke R s u n →ₐ[R] (Hecke R s u n)ᵐᵒᵖ :=
  Hecke.lift R s u n (fun i => MulOpposite.op (Hecke.σ R s u n i))
    (fun i => congrArg MulOpposite.op (Hecke.σ_quadratic R s u n i))
    (fun i hi => congrArg MulOpposite.op (by
      have := Hecke.σ_braid R s u n i hi
      simpa [mul_assoc] using this))
    (fun i j h => congrArg MulOpposite.op (Hecke.σ_commute R s u n i j h).symm)

theorem rowChar_shift (hsu : s * u = 1) (n : ℕ) (x : Hecke R s u n) :
    rowChar R s u hsu (n + 1) (shift s u n x) = rowChar R s u hsu n x := by
  have : (rowChar R s u hsu (n + 1)).comp (shift s u n) = rowChar R s u hsu n :=
    Hecke.hom_ext R s u n fun i => by
      rw [AlgHom.comp_apply, shift, Hecke.lift_σ, rowChar, rowChar, Hecke.lift_σ, Hecke.lift_σ]
  exact DFunLike.congr_fun this x

theorem rowChar_rev (hsu : s * u = 1) (n : ℕ) (x : Hecke R s u n) :
    rowChar R s u hsu n (rev s u n x).unop = rowChar R s u hsu n x := by
  have : ((rowChar R s u hsu n).fromOpposite fun _ _ => mul_comm _ _).comp (rev s u n) =
      rowChar R s u hsu n :=
    Hecke.hom_ext R s u n fun i => by
      rw [AlgHom.comp_apply, rev, Hecke.lift_σ]
      rfl
  exact DFunLike.congr_fun this x

theorem mul_eq_of_left (hsu : s * u = 1) {n : ℕ} {y : Hecke R s u n}
    (hy : ∀ i, Hecke.σ R s u n i * y = s • y) (x : Hecke R s u n) :
    x * y = rowChar R s u hsu n x • y := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R s u n)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; rw [hy, rowChar, Hecke.lift_σ]
  | algebraMap r => rw [AlgHom.commutes, Algebra.smul_def]; rfl
  | add x y _ _ hx hy => rw [map_add, add_mul, hx, hy, add_smul]
  | mul x y _ _ hx hy => rw [map_mul, mul_assoc, hy, mul_smul_comm, hx, smul_smul, mul_comm]

theorem mul_eq_of_right (hsu : s * u = 1) {n : ℕ} {y : Hecke R s u n}
    (hy : ∀ i, y * Hecke.σ R s u n i = s • y) (x : Hecke R s u n) :
    y * x = rowChar R s u hsu n x • y := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R s u n)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; rw [hy, rowChar, Hecke.lift_σ]
  | algebraMap r => rw [AlgHom.commutes, ← Algebra.commutes, Algebra.smul_def]; rfl
  | add x y _ _ hx hy => rw [map_add, mul_add, hx, hy, add_smul]
  | mul x y _ _ hx hy => rw [map_mul, ← mul_assoc, hx, smul_mul_assoc, hy, smul_smul]

/-- The row idempotents are unique. -/
theorem RowIdempotents.unique {hsu : s * u = 1} {H H' : ∀ n, Hecke R s u n}
    (h : RowIdempotents R s u hsu H) (h' : RowIdempotents R s u hsu H') : H = H' := by
  funext n
  have e1 := mul_eq_of_left hsu (h'.left n) (H n)
  have e2 := mul_eq_of_right hsu (h.right n) (H' n)
  rw [h.char_eq, one_smul] at e1
  rw [h'.char_eq, one_smul] at e2
  exact e2.symm.trans e1

/-- a left eigenvector of character `1` -/
theorem exists_left (hsu : s * u = 1) (hc : ∀ n, IsUnit (cc u (n + 1))) (n : ℕ) :
    ∃ x : Hecke R s u n, (∀ i, Hecke.σ R s u n i * x = s • x) ∧ rowChar R s u hsu n x = 1 := by
  induction n with
  | zero => exact ⟨1, fun i => i.elim0, map_one _⟩
  | succ n ih =>
    obtain ⟨x, hx, hx1⟩ := ih
    obtain ⟨c, hc'⟩ := (hc (n + 1)).exists_left_inv
    have hg : ∀ (n : ℕ) (i : Fin n), Hecke.σ R s u n i = σneg s u n i + (s - u) • 1 := by
      intro n i
      rw [σneg, negOf, dif_pos i.2]; abel
    have hx' : ∀ j, 0 < j → j < 0 + (n + 1) →
        σneg s u (n + 1) j * shift s u n x = u • shift s u n x := by
      intro j h1 h2
      obtain ⟨j, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
      have hj : j < n := by omega
      have : Hecke.σ R s u (n + 1) ⟨j + 1, by omega⟩ = shift s u n (Hecke.σ R s u n ⟨j, hj⟩) := by
        rw [shift, Hecke.lift_σ]; rfl
      rw [σneg, negOf, dif_pos (by omega : j + 1 < n + 1), sub_mul, this, ← map_mul, hx, map_smul,
        smul_mul_assoc, one_mul]
      module
    refine ⟨c • (Gam u (σneg s u (n + 1)) 0 (n + 1) * shift s u n x), fun i => ?_, ?_⟩
    · rw [mul_smul_comm, hg, add_mul, (σneg_isNeg hsu (n + 1)).eig (n + 1) 0 _ (by omega) hx' i
        (Nat.zero_le _) (by omega), smul_mul_assoc, one_mul]
      module
    · have hG : ∀ m k, k + m ≤ n + 1 → rowChar R s u hsu (n + 1)
          (Gam u (σneg s u (n + 1)) k m) = cc u (m + 1) := by
        intro m
        induction m with
        | zero => intro k _; simp [Gam, cc]
        | succ m ih =>
          intro k hk
          have : rowChar R s u hsu (n + 1) (σneg s u (n + 1) k) = u := by
            rw [σneg, negOf, dif_pos (by omega : k < n + 1), map_sub, map_smul, map_one, rowChar,
              Hecke.lift_σ, smul_eq_mul]; ring
          rw [Gam, map_add, map_one, map_smul, map_mul, ih (k + 1) (by omega), this, smul_eq_mul]
          simp only [cc]; ring
      rw [map_smul, map_mul, hG _ _ (by omega), rowChar_shift, hx1, mul_one, smul_eq_mul, hc']

/-- **The row idempotents exist** as soon as the quantum integers are invertible. -/
theorem RowIdempotents.exists (hsu : s * u = 1) (hc : ∀ n, IsUnit (cc u (n + 1))) :
    ∃ H, RowIdempotents R s u hsu H := by
  choose x hx hx1 using exists_left hsu hc
  have hy : ∀ n i, (rev s u n (x n)).unop * Hecke.σ R s u n i = s • (rev s u n (x n)).unop := by
    intro n i
    have := congrArg (fun z => (rev s u n z).unop) (hx n i)
    simpa [rev, Hecke.lift_σ] using this
  have e : ∀ n, (rev s u n (x n)).unop = x n := by
    intro n
    have e1 := mul_eq_of_left hsu (hx n) (rev s u n (x n)).unop
    have e2 := mul_eq_of_right hsu (hy n) (x n)
    rw [rowChar_rev, hx1, one_smul] at e1
    rw [hx1, one_smul] at e2
    exact e2.symm.trans e1
  exact ⟨x, hx, fun n i => by have := hy n i; rwa [e] at this, hx1⟩

end Hecke

variable {R : Type*} [CommRing R] {s u : R}
variable {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

/-- left whiskering as an algebra map -/
def wl (E P : C) : End P →ₐ[R] End (E ⊗ P) where
  toFun f := End.of (E ◁ f.asHom)
  map_one' := End.ext (MonoidalCategory.whiskerLeft_id _ _)
  map_mul' f g := End.ext (MonoidalCategory.whiskerLeft_comp _ _ _)
  map_zero' := End.ext MonoidalPreadditive.whiskerLeft_zero
  map_add' _ _ := End.ext (MonoidalPreadditive.whiskerLeft_add _ _)
  commutes' r := by
    simp only [Algebra.algebraMap_eq_smul_one]
    exact End.ext ((MonoidalLinear.whiskerLeft_smul _ _ _).trans
      (congrArg (r • ·) (MonoidalCategory.whiskerLeft_id _ _)))

theorem wl_apply (E P : C) (f : End P) : wl (R := R) E P f = End.of (E ◁ f.asHom) := rfl

/-- adding a strand on the left, `tpow E n → tpow E (n + 1)` -/
def sh (E : C) (n : ℕ) : End (tpow E n) →ₐ[R] End (tpow E (n + 1)) := wl E (tpow E n)

/-- right whiskering as an algebra map -/
def wr (P E : C) : End P →ₐ[R] End (P ⊗ E) where
  toFun f := End.of (f.asHom ▷ E)
  map_one' := End.ext (MonoidalCategory.id_whiskerRight _ _)
  map_mul' f g := End.ext (MonoidalCategory.comp_whiskerRight _ _ _)
  map_zero' := End.ext MonoidalPreadditive.zero_whiskerRight
  map_add' _ _ := End.ext (MonoidalPreadditive.add_whiskerRight _ _)
  commutes' r := by
    simp only [Algebra.algebraMap_eq_smul_one]
    exact End.ext ((MonoidalLinear.smul_whiskerRight _ _ _).trans
      (congrArg (r • ·) (MonoidalCategory.id_whiskerRight _ _)))

/-- **The Homfly skein relation** for the braiding of `E` with itself, `u = s⁻¹`. -/
structure Skein (s u : R) (E : C) : Prop where
  su : s * u = 1
  rel : (β_ E E).hom - (β_ E E).inv = (s - u) • 𝟙 (E ⊗ E)

variable {E : C}

/-- The braiding of `E` as a Hecke crossing. -/
def Skein.crossing (h : Skein s u E) : HeckeCrossing s u E where
  S := (β_ E E).hom
  quad := by
    have e : (β_ E E).hom = (β_ E E).inv + (s - u) • 𝟙 (E ⊗ E) := by rw [← h.rel]; abel
    unfold IsHeckeQuad
    rw [h.su, one_smul]
    calc (β_ E E).hom ≫ (β_ E E).hom
        = (β_ E E).hom ≫ ((β_ E E).inv + (s - u) • 𝟙 (E ⊗ E)) := by rw [← e]
      _ = _ := by
        rw [Preadditive.comp_add, Iso.hom_inv_id, Linear.comp_smul, Category.comp_id, add_comm]
  braid := braid_braiding E

/-- positive crossings, in the endomorphism ring -/
def Skein.pos (h : Skein s u E) (n : ℕ) (i : Fin n) : End (tpow E (n + 1)) :=
  End.of (h.crossing.gen n i)

/-- negative crossings -/
def Skein.neg (h : Skein s u E) (n : ℕ) : ℕ → End (tpow E (n + 1)) := negOf s u n (h.pos n)

theorem Skein.neg_of_lt (h : Skein s u E) {n i : ℕ} (hi : i < n) :
    h.neg n i = h.pos n ⟨i, hi⟩ - (s - u) • 1 := dif_pos hi

theorem Skein.neg_of_not_lt (h : Skein s u E) {n i : ℕ} (hi : ¬ i < n) : h.neg n i = 0 :=
  dif_neg hi

theorem Skein.pos_sq (h : Skein s u E) (n : ℕ) (i : Fin n) :
    h.pos n i * h.pos n i = (s - u) • h.pos n i + 1 := by
  have q := h.crossing.gen_quad n i
  unfold IsHeckeQuad at q
  rw [h.su, one_smul] at q
  exact End.ext q

theorem Skein.pos_braid (h : Skein s u E) (n : ℕ) (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    h.pos n i * h.pos n ⟨(i : ℕ) + 1, hi⟩ * h.pos n i =
      h.pos n ⟨(i : ℕ) + 1, hi⟩ * h.pos n i * h.pos n ⟨(i : ℕ) + 1, hi⟩ :=
  End.ext (h.crossing.gen_braid n i hi)

theorem Skein.pos_comm (h : Skein s u E) (n : ℕ) (i j : Fin n) (hij : (j : ℕ) + 2 ≤ (i : ℕ)) :
    h.pos n i * h.pos n j = h.pos n j * h.pos n i :=
  End.ext (h.crossing.gen_comm n i j hij)

theorem Skein.isNeg (h : Skein s u E) (n : ℕ) : Neg s u n (h.neg n) :=
  .of h.su n (h.pos n) (h.pos_sq n) (h.pos_braid n) (h.pos_comm n)

theorem Skein.neg_succ (h : Skein s u E) (n i : ℕ) :
    h.neg (n + 1) (i + 1) = sh (R := R) E (n + 1) (h.neg n i) := by
  by_cases hi : i < n
  · rw [h.neg_of_lt hi, h.neg_of_lt (Nat.succ_lt_succ hi), map_sub, map_smul, map_one]
    rfl
  · rw [h.neg_of_not_lt hi, h.neg_of_not_lt (by omega), map_zero]

theorem Skein.neg_zero (h : Skein s u E) (n : ℕ) :
    h.neg (n + 1) 0 =
      End.of ((α_ E E (tpow E n)).inv ≫ (β_ E E).inv ▷ tpow E n ≫ (α_ E E _).hom) := by
  have e : (β_ E E).hom = (β_ E E).inv + (s - u) • 𝟙 (E ⊗ E) := by rw [← h.rel]; abel
  rw [h.neg_of_lt (Nat.succ_pos n), sub_eq_iff_eq_add]
  refine End.ext ?_
  change (α_ E E (tpow E n)).inv ≫ (β_ E E).hom ▷ tpow E n ≫ (α_ E E _).hom = _ + (s - u) • 𝟙 _
  rw [e, MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight,
    Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
    id_whiskerRight, Category.id_comp, Iso.inv_hom_id]
  rfl

theorem Vee_map {A B : Type*} [Ring A] [Ring B] (f : A →+* B) (g : ℕ → A) (g' : ℕ → B)
    (hf : ∀ i, g' (i + 1) = f (g i)) (n : ℕ) : ∀ k, Vee g' (k + 1) n = f (Vee g k n) := by
  induction n with
  | zero => intro k; simp [Vee]
  | succ n ih => intro k; rw [Vee, Vee, ih, hf]; simp

/-- The first strand passes once, negatively, around the other `n`. -/
def loopInv (E : C) (n : ℕ) : End (tpow E (n + 1)) :=
  End.of ((β_ (tpow E n) E).inv ≫ (β_ E (tpow E n)).inv)

theorem loopInv_succ (h : Skein s u E) (n : ℕ) : loopInv E (n + 1) =
    h.neg (n + 1) 0 * sh (R := R) E (n + 1) (loopInv E n) * h.neg (n + 1) 0 := by
  rw [h.neg_zero]
  refine End.ext ?_
  change (β_ (E ⊗ tpow E n) E).inv ≫ (β_ E (E ⊗ tpow E n)).inv = _
  rw [braiding_tensor_left_inv, braiding_tensor_right_inv]
  change _ = ((α_ E E (tpow E n)).inv ≫ (β_ E E).inv ▷ tpow E n ≫ (α_ E E _).hom) ≫
    E ◁ ((β_ (tpow E n) E).inv ≫ (β_ E (tpow E n)).inv) ≫
      ((α_ E E (tpow E n)).inv ≫ (β_ E E).inv ▷ tpow E n ≫ (α_ E E _).hom)
  simp

theorem Skein.inv_monodromy (h : Skein s u E) (n : ℕ) :
    loopInv E n = 1 - (s - u) • Vee (h.neg n) 0 n := by
  induction n with
  | zero =>
    simp only [Vee, smul_zero, sub_zero]
    refine End.ext ?_
    change (β_ (𝟙_ C) E).inv ≫ (β_ E (𝟙_ C)).inv = 𝟙 (E ⊗ 𝟙_ C)
    rw [← cancel_epi (β_ (𝟙_ C) E).hom, Iso.hom_inv_id_assoc, Category.comp_id,
      ← cancel_mono (β_ E (𝟙_ C)).hom, Iso.inv_hom_id, braiding_tensorUnit_left,
      braiding_tensorUnit_right]
    simp
  | succ n ih =>
    have hs := (h.isNeg (n + 1)).sq 0 (Nat.succ_pos n)
    have hv := Vee_map (sh (R := R) E (n + 1)).toRingHom (h.neg n) (h.neg (n + 1))
      (h.neg_succ n) n 0
    have hv' : Vee (h.neg (n + 1)) (0 + 1) n = sh (R := R) E (n + 1) (Vee (h.neg n) 0 n) :=
      hv
    rw [loopInv_succ h, ih, map_sub, map_one, map_smul, ← hv']
    change h.neg (n + 1) 0 * (1 - (s - u) • Vee (h.neg (n + 1)) (0 + 1) n) * h.neg (n + 1) 0 = _
    rw [mul_sub, sub_mul, mul_one, hs, mul_smul_comm, smul_mul_assoc, Vee, smul_add, sub_sub]

/-! ### row idempotents in the category -/

/-- The image `h_n` of the row idempotent in `End(E^{⊗n})`, `h_0 = 1`. -/
noncomputable def row (h : Skein s u E) (H : ∀ n, Hecke R s u n) : ∀ n, End (tpow E n)
  | 0 => 1
  | n + 1 => h.crossing.heckeAction n (H n)

section Row

variable {H : ∀ n, Hecke R s u n}

theorem neg_mul_row (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n i : ℕ) (hi : i < n) :
    h.neg n i * row h H (n + 1) = u • row h H (n + 1) := by
  have e : h.pos n ⟨i, hi⟩ = h.crossing.heckeAction n (Hecke.σ R s u n ⟨i, hi⟩) :=
    (h.crossing.heckeAction_σ n ⟨i, hi⟩).symm
  rw [h.neg_of_lt hi, sub_mul, e, row, ← map_mul, hH.left, map_smul, smul_mul_assoc, one_mul]
  module

theorem row_mul_neg (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n i : ℕ) (hi : i < n) :
    row h H (n + 1) * h.neg n i = u • row h H (n + 1) := by
  have e : h.pos n ⟨i, hi⟩ = h.crossing.heckeAction n (Hecke.σ R s u n ⟨i, hi⟩) :=
    (h.crossing.heckeAction_σ n ⟨i, hi⟩).symm
  rw [h.neg_of_lt hi, mul_sub, e, row, ← map_mul, hH.right, map_smul, mul_smul_comm, mul_one]
  module

theorem pos_eq (h : Skein s u E) (n i : ℕ) (hi : i < n) :
    h.pos n ⟨i, hi⟩ = h.neg n i + (s - u) • 1 := by rw [h.neg_of_lt hi]; abel

/-- eigenvectors of crossings are eigenvectors of the Hecke algebra -/
theorem act_mul (h : Skein s u E) (n : ℕ) (y : End (tpow E (n + 1)))
    (hy : ∀ i < n, h.neg n i * y = u • y) (x : Hecke R s u n) :
    h.crossing.heckeAction n x * y = rowChar R s u h.su n x • y := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R s u n)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    rw [h.crossing.heckeAction_σ]
    change h.pos n ⟨i, i.2⟩ * y = _
    rw [pos_eq, add_mul, hy i i.2, rowChar, Hecke.lift_σ, smul_mul_assoc, one_mul]
    module
  | algebraMap r => rw [AlgHom.commutes, AlgHom.commutes, Algebra.smul_def]; rfl
  | add x y _ _ hx hy => rw [map_add, map_add, add_mul, hx, hy, add_smul]
  | mul x y _ _ hx hy =>
    rw [map_mul, map_mul, mul_assoc, hy, mul_smul_comm, hx, smul_smul, mul_comm]

theorem mul_sh_act (h : Skein s u E) (n : ℕ) (y : End (tpow E (n + 1 + 1)))
    (hy : ∀ i, 0 < i → i < n + 1 → y * h.neg (n + 1) i = u • y) (x : Hecke R s u n) :
    y * sh (R := R) E (n + 1) (h.crossing.heckeAction n x) = rowChar R s u h.su n x • y := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R s u n)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    rw [h.crossing.heckeAction_σ]
    change y * sh (R := R) E (n + 1) (h.pos n ⟨i, i.2⟩) = _
    rw [pos_eq, map_add, ← h.neg_succ, mul_add, hy _ (Nat.succ_pos _) (by omega), rowChar,
      Hecke.lift_σ, map_smul, map_one, mul_smul_comm, mul_one]
    module
  | algebraMap r => rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, ← Algebra.commutes, Algebra.smul_def]; rfl
  | add x y _ _ hx hy => rw [map_add, map_add, map_add, mul_add, hx, hy, add_smul]
  | mul x y _ _ hx hy =>
    rw [map_mul, map_mul, map_mul, ← mul_assoc, hx, smul_mul_assoc, hy, smul_smul]

theorem neg_mul_sh_row (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n j : ℕ)
    (h1 : 0 < j) (h2 : j < n) :
    h.neg n j * sh (R := R) E n (row h H n) = u • sh (R := R) E n (row h H n) := by
  obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  obtain ⟨j, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
  rw [h.neg_succ, ← map_mul, neg_mul_row h hH n j (by omega), map_smul]

theorem sh_row_mul_neg (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n j : ℕ)
    (h1 : 0 < j) (h2 : j < n) :
    sh (R := R) E n (row h H n) * h.neg n j = u • sh (R := R) E n (row h H n) := by
  obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  obtain ⟨j, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
  rw [h.neg_succ, ← map_mul, row_mul_neg h hH n j (by omega), map_smul]

theorem row_mul_sh_row (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n : ℕ) :
    row h H (n + 1) * sh (R := R) E n (row h H n) = row h H (n + 1) := by
  rcases n with _ | n
  · change _ * sh (R := R) E 0 1 = _
    rw [map_one, mul_one]
  · have := mul_sh_act h n (row h H (n + 1 + 1))
      (fun i _ hi => row_mul_neg h hH (n + 1) i hi) (H n)
    rw [hH.char_eq, one_smul] at this
    exact this

/-- the recursion for the row idempotents -/
theorem cc_row (h : Skein s u E) (hH : RowIdempotents R s u h.su H) (n : ℕ) :
    Gam u (h.neg n) 0 n * sh (R := R) E n (row h H n) = cc u (n + 1) • row h H (n + 1) := by
  have e1 := act_mul h n (Gam u (h.neg n) 0 n * sh (R := R) E n (row h H n))
    (fun i hi => (h.isNeg n).eig n 0 _ (by omega)
      (fun j h1 h2 => neg_mul_sh_row h hH n j h1 (by omega)) i (by omega) (by omega)) (H n)
  rw [hH.char_eq, one_smul] at e1
  rw [← e1, ← mul_assoc]
  change row h H (n + 1) * _ * _ = _
  rw [mul_Gam n 0 _ (fun j _ h2 => row_mul_neg h hH n j (by omega)), smul_mul_assoc,
    row_mul_sh_row h hH]

end Row

/-! ### Closing the strands -/

section Closure

variable [RightRigidCategory C] [MathlibExt.RibbonCategory C]

theorem Lam_def (X E : C) {Y : C} (w : E ⊗ Y ⟶ E ⊗ Y) : Lam X E w =
    ptrR (((α_ X E Y).hom ≫ X ◁ w ≫ (α_ X E Y).inv) ≫
      (β_ (X ⊗ E) Y).hom ≫ (β_ Y (X ⊗ E)).hom) := rfl

theorem Lam_add (X E : C) {Y : C} (w w' : E ⊗ Y ⟶ E ⊗ Y) :
    Lam X E (w + w') = Lam X E w + Lam X E w' := by
  simp only [Lam, MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp,
    Preadditive.comp_add, ptrR_add]

theorem Lam_smul (X E : C) {Y : C} (r : R) (w : E ⊗ Y ⟶ E ⊗ Y) :
    Lam X E (r • w) = r • Lam X E w := by
  simp only [Lam, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, ptrR_smul]

/-- `Lam` as a linear map -/
noncomputable def LamL (X E : C) (n : ℕ) : End (tpow E (n + 1)) →ₗ[R] End (X ⊗ E) where
  toFun w := End.of (Lam X E (Y := tpow E n) w.asHom)
  map_add' w w' := End.ext (Lam_add X E (Y := tpow E n) w.asHom w'.asHom)
  map_smul' r w := End.ext (Lam_smul X E (Y := tpow E n) r w.asHom)

/-- `ψ_X(g)`: the closure of `g` passes once around `X`. -/
noncomputable def psiE (X : C) {n : ℕ} (g : End (tpow E n)) : End X :=
  End.of (psi X (Y := tpow E n) g.asHom)

theorem LamL_comm (X E : C) (n : ℕ) (g : End (tpow E n)) (w : End (tpow E (n + 1))) :
    LamL (R := R) X E n (sh (R := R) E n g * w) = LamL (R := R) X E n (w * sh (R := R) E n g) :=
  End.ext (Lam_comm X E w.asHom g.asHom)

theorem LamL_sh (X E : C) (n : ℕ) (g : End (tpow E n)) :
    LamL (R := R) X E n (sh (R := R) E n g) = psiE (X ⊗ E) g :=
  End.ext (Lam_whiskerLeft X E g.asHom)

theorem LamL_loopInv (X E : C) (n : ℕ) (g : End (tpow E n)) :
    LamL (R := R) X E n (loopInv E n * sh (R := R) E n g) = wr (R := R) X E (psiE X g) :=
  End.ext (Lam_inv_monodromy X E g.asHom)

/-- The strand `E` passes once around `X`. -/
def loop (X E : C) : End (X ⊗ E) := End.of ((β_ X E).hom ≫ (β_ E X).hom)

theorem LamL_kink (h : Skein s u E) {vi : R} (ht : twist E = vi • 𝟙 E) (X : C) (n : ℕ)
    (w : End (tpow E (n + 1))) :
    LamL (R := R) X E (n + 1) (h.neg (n + 1) 0 * sh (R := R) E (n + 1) w) =
      vi • (LamL (R := R) X E n w * loop X E) := by
  have := Lam_kink X E (Y := tpow E n) w.asHom
  rw [ht, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, whiskerLeft_id,
    Category.id_comp] at this
  rw [h.neg_zero]
  exact End.ext this

theorem psiE_central (X : C) {n : ℕ} (g : End (tpow E n)) (f : End X) :
    f * psiE X g = psiE X g * f :=
  End.ext (psi_naturality f.asHom g.asHom)

theorem psiE_one (X : C) : psiE (E := E) (n := 0) X 1 = 1 := by
  refine End.ext ?_
  change ptrR (((β_ X (𝟙_ C)).hom ≫ (β_ (𝟙_ C) X).hom) ≫ X ◁ 𝟙 (𝟙_ C)) = 𝟙 X
  rw [whiskerLeft_id, Category.comp_id]
  exact openHopf_unit X

variable {H : ∀ n, Hecke R s u n} {vi : R}

/-- **One more strand** adds `(s^m - s^{-m}) v^{-m} T^m` to the `m`-th power sum. -/
theorem step (h : Skein s u E) (ht : twist E = vi • 𝟙 E) (hH : RowIdempotents R s u h.su H)
    (X : C) (m : ℕ) :
    newton (fun j => psiE (X ⊗ E) (row h H j)) m -
        newton (fun j => wr (R := R) X E (psiE X (row h H j))) m =
      ((s ^ m - u ^ m) * vi ^ m) • loop X E ^ m := by
  set T : End (X ⊗ E) := loop X E with hT
  set L : ℕ → End (X ⊗ E) := fun j => psiE (X ⊗ E) (row h H j) with hL
  set S : ℕ → End (X ⊗ E) := fun j => wr (R := R) X E (psiE X (row h H j)) with hS
  let Y : ℕ → End (X ⊗ E) := fun j => cc u (j + 1) • LamL (R := R) X E j (row h H (j + 1))
  have k1 : ∀ j, cc u (j + 1) • LamL (R := R) X E (j + 1)
      (h.neg (j + 1) 0 * sh (R := R) E (j + 1) (row h H (j + 1))) = vi • (Y j * T) := by
    intro j
    rw [LamL_kink h ht, smul_mul_assoc, smul_comm]
  have hF : ∀ n j, 0 < j → j < n → ∀ w, LamL (R := R) X E n (h.neg n j * w) =
      LamL (R := R) X E n (w * h.neg n j) := by
    intro n j h1 h2 w
    obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    obtain ⟨j, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
    rw [h.neg_succ, LamL_comm]
  have Y0 : Y 0 = L 0 := by
    change cc u 1 • LamL (R := R) X E 0 (row h H (0 + 1)) = _
    rw [← map_smul, ← cc_row h hH 0, Gam, one_mul, LamL_sh]
  have Ys : ∀ j, Y (j + 1) = L (j + 1) + (u * vi) • (Y j * T) := by
    intro j
    change cc u (j + 1 + 1) • LamL (R := R) X E (j + 1) (row h H (j + 1 + 1)) = _
    rw [← map_smul, ← cc_row h hH (j + 1), trace_Gam_mul _ j _ (hF (j + 1))
      (fun i h1 h2 => sh_row_mul_neg h hH (j + 1) i h1 h2), LamL_sh, mul_smul, k1, smul_smul]
  have S0 : S 0 = 1 := by
    change wr (R := R) X E (psiE X (row h H 0)) = 1
    rw [row, psiE_one, map_one]
  have L0 : L 0 = 1 := psiE_one (E := E) (X ⊗ E)
  have Ss : ∀ j, S (j + 1) = L (j + 1) - ((s - u) * vi) • (Y j * T) := by
    intro j
    change wr (R := R) X E (psiE X (row h H (j + 1))) = _
    rw [← LamL_loopInv, h.inv_monodromy, sub_mul, one_mul, map_sub, LamL_sh, smul_mul_assoc,
      map_smul, (h.isNeg (j + 1)).trace_vee _ _ (hF (j + 1))
        (fun i h1 h2 => neg_mul_sh_row h hH (j + 1) i h1 h2)
        (fun i h1 h2 => sh_row_mul_neg h hH (j + 1) i h1 h2), k1, smul_smul]
  have cT : ∀ j, Commute T (Y j) := by
    intro j
    induction j with
    | zero => rw [Y0, L0]; exact Commute.one_right T
    | succ j ih =>
      rw [Ys]
      exact Commute.add_right (psiE_central _ _ T) ((ih.mul_right (Commute.refl T)).smul_right _)
  have cT' : ∀ j, T * Y j = Y j * T := fun j => (cT j).eq
  clear_value Y
  have e1 := newton_twist Y L ((u * vi) • T) (Y0.trans L0) L0 (fun j => (cT j).smul_left _)
    (fun j => by rw [Ys, smul_mul_assoc, cT' j]; abel) m
  have e2 := newton_twist Y S ((s * vi) • T) (Y0.trans L0) S0 (fun j => (cT j).smul_left _)
    (fun j => by rw [Ss, Ys, smul_mul_assoc, cT' j]; module) m
  rw [e1, e2]
  rcases m with _ | m
  · simp
  · rw [if_neg (Nat.succ_ne_zero m), if_neg (Nat.succ_ne_zero m), smul_pow, smul_pow, mul_pow,
      mul_pow]
    module

end Closure

/-! ### Morton's Theorem 3.9 -/

section Main

variable [RightRigidCategory C] [MathlibExt.RibbonCategory C]

/-- `n` strands, `((E ⊗ E) ⊗ E) ⊗ ⋯`. -/
def strands (E : C) : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => strands E n ⊗ E

/-- **The operators `T(j)`**: strand `j` passes once around the strands before it. -/
def murphy (E : C) : ∀ n, Fin n → End (strands E n)
  | 0 => fun j => j.elim0
  | n + 1 => Fin.lastCases (loop (strands E n) E) fun j => End.of ((murphy E n j).asHom ▷ E)

theorem murphy_castSucc (E : C) (n : ℕ) (j : Fin n) :
    murphy E (n + 1) j.castSucc = End.of ((murphy E n j).asHom ▷ E) := by
  exact Fin.lastCases_castSucc (motive := fun _ => End (strands E (n + 1)))
    (last := loop (strands E n) E) (cast := fun j => End.of ((murphy E n j).asHom ▷ E)) j

theorem murphy_last (E : C) (n : ℕ) :
    murphy E (n + 1) (Fin.last n) = loop (strands E n) E := by
  unfold murphy
  exact Fin.lastCases_last (motive := fun _ => End (strands E (n + 1)))
    (last := loop (strands E n) E) (cast := fun j => End.of ((murphy E n j).asHom ▷ E))

/-- `ψ_0(g)`: the closure of `g` beside `X`. -/
noncomputable def beside (X : C) {n : ℕ} (g : End (tpow E n)) : End X :=
  End.of (ptrR (Y := tpow E n) (X ◁ g.asHom))

theorem beside_succ (X : C) {n : ℕ} (g : End (tpow E n)) :
    beside (X ⊗ E) g = wr (R := R) X E (beside X g) :=
  End.ext (MathlibExt.RibbonTrace.beside_whiskerLeft X E (Y := tpow E n) g.asHom)

theorem beside_unit {n : ℕ} (g : End (tpow E n)) :
    beside (𝟙_ C) g = psiE (𝟙_ C) g := by
  refine End.ext ?_
  change ptrR (Y := tpow E n) ((𝟙_ C) ◁ g.asHom) =
    ptrR (((β_ (𝟙_ C) (tpow E n)).hom ≫ (β_ (tpow E n) (𝟙_ C)).hom) ≫ (𝟙_ C) ◁ g.asHom)
  rw [braiding_tensorUnit_left, braiding_tensorUnit_right]
  simp

variable {H : ∀ n, Hecke R s u n} {vi : R}

/-- The formula with Newton's identity applied to the images of the `h_j`. -/
theorem powerSum (h : Skein s u E) (ht : twist E = vi • 𝟙 E)
    (hH : RowIdempotents R s u h.su H) (n m : ℕ) :
    newton (fun j => psiE (strands E n) (row h H j)) m -
        newton (fun j => beside (strands E n) (row h H j)) m =
      ((s ^ m - u ^ m) * vi ^ m) • ∑ j, murphy E n j ^ m := by
  induction n with
  | zero =>
    have : (fun j => beside (strands E 0) (row h H j)) =
        fun j => psiE (strands E 0) (row h H j) := funext fun j => beside_unit _
    rw [this]; simp
  | succ n ih =>
    have e1 := step h ht hH (strands E n) m
    have e2 := newton_map (wr (R := R) (strands E n) E).toRingHom
      (fun j => psiE (strands E n) (row h H j)) m
    have e3 := newton_map (wr (R := R) (strands E n) E).toRingHom
      (fun j => beside (strands E n) (row h H j)) m
    have e4 : (fun j => beside (strands E (n + 1)) (row h H j)) = fun j =>
        wr (R := R) (strands E n) E (beside (strands E n) (row h H j)) :=
      funext fun j => beside_succ _ _
    have e5 := congrArg (wr (R := R) (strands E n) E) ih
    rw [map_sub, map_smul, map_sum] at e5
    have e6 : ∀ j : Fin n, wr (R := R) (strands E n) E (murphy E n j ^ m) =
        murphy E (n + 1) j.castSucc ^ m := fun j => by
      rw [map_pow, murphy_castSucc]; rfl
    have e7 : murphy E (n + 1) (Fin.last n) = loop (strands E n) E :=
      murphy_last E n
    rw [Finset.sum_congr rfl fun j _ => e6 j] at e5
    rw [Fin.sum_univ_castSucc, smul_add, ← e5, e7]
    refine Eq.trans ?_ (congrArg _ e1)
    rw [e4]
    refine Eq.trans ?_ (congrArg₂ (fun a b => a - b + _) e2 e3)
    exact (sub_add_sub_cancel' _ _ _).symm

/-- `a` strands beside `b` strands. -/
def joinIso (E : C) : ∀ a b m : ℕ, a + b = m → (tpow E a ⊗ tpow E b ≅ tpow E m)
  | 0, b, m, h => λ_ (tpow E b) ≪≫ eqToIso (by rw [← h, Nat.zero_add])
  | a + 1, b, m, h => α_ E (tpow E a) (tpow E b) ≪≫
      whiskerLeftIso E (joinIso E a b (a + b) rfl) ≪≫
        eqToIso (congrArg (tpow E) (show a + b + 1 = m by omega))

/-- closed braids side by side: the product of the skein of the annulus -/
def join {a b m : ℕ} (h : a + b = m) (f : End (tpow E a)) (g : End (tpow E b)) :
    End (tpow E m) :=
  End.of ((joinIso E a b m h).inv ≫ (f.asHom ⊗ₘ g.asHom) ≫ (joinIso E a b m h).hom)

/-- `ψ_X` is multiplicative. -/
theorem psiE_join (X : C) {a b m : ℕ} (h : a + b = m) (f : End (tpow E a)) (g : End (tpow E b)) :
    psiE X (join h f g) = psiE X f * psiE X g := by
  refine End.ext ?_
  change psi X (Y := tpow E m) (_ ≫ (_ ≫ _)) = _
  rw [psi_trace, Category.assoc, Iso.hom_inv_id, Category.comp_id, psi_tensor]
  rfl

theorem beside_join (X : C) {a b m : ℕ} (h : a + b = m) (f : End (tpow E a)) (g : End (tpow E b)) :
    beside X (join h f g) = beside X f * beside X g := by
  refine End.ext ?_
  change ptrR (Y := tpow E m) (X ◁ (_ ≫ (_ ≫ _))) = _
  rw [MonoidalCategory.whiskerLeft_comp, ← ptrR_comp_comm, ← MonoidalCategory.whiskerLeft_comp,
    Category.assoc, Iso.hom_inv_id, Category.comp_id, MathlibExt.RibbonTrace.beside_tensor]
  rfl

/-- **Morton's `P_m`**, by Newton's identity in the skein of the annulus. -/
noncomputable def powerSumElt (h : Skein s u E) (H : ∀ n, Hecke R s u n) (m : ℕ) :
    End (tpow E m) :=
  m • row h H m - ∑ k : Fin m, join (by omega) (powerSumElt h H k) (row h H (m - k))
termination_by m
decreasing_by exact k.2

theorem psi_add (X : C) {Y : C} (f g : Y ⟶ Y) : psi X (f + g) = psi X f + psi X g := by
  rw [psi, MonoidalPreadditive.whiskerLeft_add, Preadditive.comp_add, ptrR_add]; rfl

/-- `ψ_X` on `m`-strand braids -/
noncomputable def psiHom (X : C) (n : ℕ) : End (tpow E n) →+ End X :=
  AddMonoidHom.mk' (fun g => psiE X g) fun f g =>
    End.ext (psi_add X (Y := tpow E n) f.asHom g.asHom)

noncomputable def besideHom (X : C) (n : ℕ) : End (tpow E n) →+ End X :=
  AddMonoidHom.mk' (fun g => beside X g) fun f g => by
    refine End.ext ?_
    change ptrR (Y := tpow E n) (X ◁ (f.asHom + g.asHom)) = _
    rw [MonoidalPreadditive.whiskerLeft_add, ptrR_add]; rfl

/-- A multiplicative family of additive maps sends `P_m` to the power sums of the `h_j`. -/
theorem newton_elt (h : Skein s u E) (X : C) (Φ : ∀ n, End (tpow E n) →+ End X)
    (hΦ : ∀ {a b m : ℕ} (h : a + b = m) (f : End (tpow E a)) (g : End (tpow E b)),
      Φ m (join h f g) = Φ a f * Φ b g) (m : ℕ) :
    Φ m (powerSumElt h H m) = newton (fun j => Φ j (row h H j)) m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    rw [powerSumElt, newton, map_sub, map_nsmul, map_sum]
    congr 1
    exact Finset.sum_congr rfl fun k _ => by rw [hΦ, ih k k.2]

/-- **Morton 2001, Theorem 3.9**:
`ψ_n(P_m) - ψ_0(P_m) = (s^m - s^{-m}) v^{-m} ∑_j T(j)^m`, with `u = s⁻¹` and `vi = v⁻¹`. -/
theorem morton_powerSum (h : Skein s u E) (ht : twist E = vi • 𝟙 E)
    (hH : RowIdempotents R s u h.su H) (n m : ℕ) :
    psiE (strands E n) (powerSumElt h H m) - beside (strands E n) (powerSumElt h H m) =
      ((s ^ m - u ^ m) * vi ^ m) • ∑ j, murphy E n j ^ m := by
  have e1 := newton_elt (H := H) h (strands E n) (psiHom _) (fun h f g => psiE_join _ h f g) m
  have e2 := newton_elt (H := H) h (strands E n) (besideHom _) (fun h f g => beside_join _ h f g) m
  have := powerSum h ht hH n m
  rw [← this]
  exact congrArg₂ (· - ·) e1 e2

end Main

end QOU.OrientedSkein.Morton
