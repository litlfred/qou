import QOU.BraidsAndKnots.LinkCarrierComponents
import MathlibExt.VoltagePeel
import Mathlib.GroupTheory.SemidirectProduct

/-!
# The linking number of a closed braid

A braid records, for each ordered pair `(x, y)` of its strands, the signed number of crossings at which `x` passes
over `y`. Under multiplication these counts satisfy `ν(ab)(x, y) = ν(a)(x, y) + ν(b)(a⁻¹x, a⁻¹y)`, that is, `b ↦ (ν(b),
permutation of b)` is a homomorphism to a semidirect product (`crossHom`). The counts over pairs of strands which lie in
different cycles of the permutation, so in different components of the closure, add up to an integer which the Markov
moves do not change: conjugation relabels the strands, and the crossing which a stabilisation adds lies inside one
component. This is `linking : BraidClosure → ℤ`, the signed number of crossings between different components. Every pair of
components is met in both orders, so `linking` is the sum of the linking numbers over ordered pairs of components.

`linking_cross` gives its change under reversal of a crossing: `2` when the two strands are in different components, and `0`
when they are in the same one.
-/

namespace QOU.LinkCarrier

open Equiv Equiv.Perm QOU.SchurWeyl.MarkovTraceAtOne

section Pairs

variable {ι : Type*}

/-- Relabelling of a function of pairs by a permutation. -/
def relabel (π : Perm ι) (F : ι → ι → ℤ) : ι → ι → ℤ := fun x y => F (π⁻¹ x) (π⁻¹ y)

/-- `relabel` as a homomorphism to the automorphisms of the group of functions of pairs. -/
def relabelHom (ι : Type*) : Perm ι →* MulAut (Multiplicative (ι → ι → ℤ)) where
  toFun π := AddEquiv.toMultiplicative
    { toFun := relabel π
      invFun := relabel π⁻¹
      left_inv := fun F => by funext x y; simp [relabel]
      right_inv := fun F => by funext x y; simp [relabel]
      map_add' := fun F G => rfl }
  map_one' := rfl
  map_mul' π ρ := by ext F; rfl

variable [DecidableEq ι]

/-- The function which is `1` on the pair `(a, b)` and `0` elsewhere. -/
def pairOne (a b : ι) : ι → ι → ℤ := fun x y => if x = a ∧ y = b then 1 else 0

theorem relabel_pairOne (π : Perm ι) (a b : ι) : relabel π (pairOne a b) = pairOne (π a) (π b) := by
  funext x y
  simp only [relabel, pairOne, Perm.inv_eq_iff_eq]

variable [Fintype ι]

/-- The sum of a function over the pairs which lie in different cycles of `π`. -/
def offSum (π : Perm ι) (F : ι → ι → ℤ) : ℤ := ∑ p : ι × ι, if π.SameCycle p.1 p.2 then 0 else F p.1 p.2

theorem offSum_add (π : Perm ι) (F G : ι → ι → ℤ) : offSum π (F + G) = offSum π F + offSum π G := by
  rw [offSum, offSum, offSum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p _ => ?_
  split_ifs <;> simp

theorem offSum_neg (π : Perm ι) (F : ι → ι → ℤ) : offSum π (-F) = -offSum π F := by
  rw [offSum, offSum, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun p _ => ?_
  split_ifs <;> simp

theorem offSum_conj (g π : Perm ι) (F : ι → ι → ℤ) : offSum (g * π * g⁻¹) (relabel g F) = offSum π F := by
  symm
  refine Fintype.sum_equiv (g.prodCongr g) _ _ fun p => ?_
  simp [relabel, sameCycle_conj]

theorem offSum_pairOne (π : Perm ι) (a b : ι) : offSum π (pairOne a b) = if π.SameCycle a b then 0 else 1 := by
  rw [offSum, Finset.sum_eq_single (a, b)]
  · simp [pairOne]
  · rintro ⟨x, y⟩ - h
    have : ¬ (x = a ∧ y = b) := fun h' => h (by rw [h'.1, h'.2])
    simp [pairOne, this]
  · simp

end Pairs

/-! ## Crossing counts of a braid -/

/-- Pairs (crossing count, permutation). -/
abbrev CrossGroup (m : ℕ) : Type :=
  Multiplicative (Fin (m + 1) → Fin (m + 1) → ℤ) ⋊[relabelHom (Fin (m + 1))] Perm (Fin (m + 1))

/-- The value of the crossing count on a generator: the strand at `i` passes once over the strand at `i + 1`. -/
def crossGen {m : ℕ} (i : Fin m) : CrossGroup m := ⟨Multiplicative.ofAdd (pairOne i.castSucc i.succ), genPerm i⟩

theorem crossGen_left {m : ℕ} (i : Fin m) :
    Multiplicative.toAdd (crossGen i).left = pairOne i.castSucc i.succ := rfl

theorem toAdd_mul_left {m : ℕ} (a b : CrossGroup m) :
    Multiplicative.toAdd (a * b).left = Multiplicative.toAdd a.left + relabel a.right (Multiplicative.toAdd b.left) :=
  rfl

/-- Crossing counts and permutation of a braid. -/
def crossHom (m : ℕ) : Braid m →* CrossGroup m :=
  lift crossGen
    (fun i j h => by
      obtain ⟨j, hj⟩ := j
      simp only at h
      subst h
      refine SemidirectProduct.ext (Multiplicative.toAdd.injective ?_) (genPerm_braid i hj)
      simp only [toAdd_mul_left, crossGen_left, SemidirectProduct.mul_right, relabel_pairOne]
      simp only [crossGen, genPerm, Perm.mul_apply]
      have e : (⟨(i : ℕ) + 1, hj⟩ : Fin m).castSucc = i.succ := rfl
      have n1 : i.castSucc ≠ i.succ := by simp [Fin.ext_iff]
      have n2 : i.castSucc ≠ (⟨(i : ℕ) + 1, hj⟩ : Fin m).succ := by
        simp only [ne_eq, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]; omega
      have n3 : i.succ ≠ (⟨(i : ℕ) + 1, hj⟩ : Fin m).succ := by simp [Fin.ext_iff]
      rw [e]
      simp only [swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne n1 n2, swap_apply_of_ne_of_ne n2.symm n3.symm]
      abel)
    (fun i j h => by
      refine SemidirectProduct.ext (Multiplicative.toAdd.injective ?_) (genPerm_comm j i h).symm
      simp only [toAdd_mul_left, crossGen_left, relabel_pairOne]
      have h1 : genPerm i j.castSucc = j.castSucc := swap_apply_of_ne_of_ne
        (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
      have h2 : genPerm i j.succ = j.succ := swap_apply_of_ne_of_ne
        (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
      have h3 : genPerm j i.castSucc = i.castSucc := swap_apply_of_ne_of_ne
        (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
      have h4 : genPerm j i.succ = i.succ := swap_apply_of_ne_of_ne
        (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
      change _ + pairOne (genPerm i j.castSucc) (genPerm i j.succ)
        = _ + pairOne (genPerm j i.castSucc) (genPerm j i.succ)
      rw [h1, h2, h3, h4]; exact add_comm _ _)

@[simp] theorem crossHom_σ (m : ℕ) (i : Fin m) : crossHom m (σ i) = crossGen i := lift_σ _ _ _ _

theorem crossHom_right (m : ℕ) (b : Braid m) : (crossHom m b).right = permHom m b :=
  DFunLike.congr_fun (hom_ext (φ := SemidirectProduct.rightHom.comp (crossHom m)) (ψ := permHom m) fun i => by
    simp [crossGen]) b

/-- The signed number of crossings at which the strand `x` passes over the strand `y`. -/
def crossCount (m : ℕ) (b : Braid m) : Fin (m + 1) → Fin (m + 1) → ℤ := Multiplicative.toAdd (crossHom m b).left

theorem crossCount_mul {m : ℕ} (a b : Braid m) : crossCount m (a * b) = crossCount m a + relabel (permHom m a) (crossCount m b) := by
  rw [crossCount, _root_.map_mul, toAdd_mul_left, crossHom_right]; rfl

theorem crossCount_σ {m : ℕ} (i : Fin m) : crossCount m (σ i) = pairOne i.castSucc i.succ := by
  rw [crossCount, crossHom_σ, crossGen_left]

theorem crossCount_one (m : ℕ) : crossCount m 1 = 0 := by rw [crossCount, _root_.map_one]; rfl

theorem crossCount_σ_inv {m : ℕ} (i : Fin m) : crossCount m (σ i)⁻¹ = -pairOne i.succ i.castSucc := by
  have h := crossCount_mul (σ i)⁻¹ (σ i)
  rw [inv_mul_cancel, crossCount_one, crossCount_σ, relabel_pairOne, _root_.map_inv, permHom_σ] at h
  have h1 : (genPerm i)⁻¹ i.castSucc = i.succ := by simp [genPerm]
  have h2 : (genPerm i)⁻¹ i.succ = i.castSucc := by simp [genPerm]
  rw [h1, h2] at h
  exact eq_neg_of_add_eq_zero_left h.symm

/-! ## The linking number -/

/-- The signed number of crossings between strands in different components of the closure. -/
def braidLinking (a : AnyBraid) : ℤ := offSum (permHom a.1 a.2) (crossCount a.1 a.2)

theorem braidLinking_mul {m : ℕ} (a b : Braid m) :
    braidLinking ⟨m, a * b⟩ = offSum (permHom m a * permHom m b) (crossCount m a)
      + offSum (permHom m b * permHom m a) (crossCount m b) := by
  rw [braidLinking, crossCount_mul, offSum_add, _root_.map_mul]
  congr 1
  rw [← offSum_conj (permHom m a) (permHom m b * permHom m a)]
  congr 1; group

theorem braidLinking_mul_comm {m : ℕ} (a b : Braid m) : braidLinking ⟨m, a * b⟩ = braidLinking ⟨m, b * a⟩ := by
  rw [braidLinking_mul, braidLinking_mul, add_comm]

theorem extHom_last {m : ℕ} (π : Perm (Fin (m + 1))) :
    extHom m π (Fin.last (m + 1)) = Fin.last (m + 1) := by
  simp [extHom, Equiv.permCongr_apply]

theorem extHom_castSucc {m : ℕ} (π : Perm (Fin (m + 1))) (x : Fin (m + 1)) :
    extHom m π x.castSucc = (π x).castSucc := by
  simp [extHom, Equiv.permCongr_apply]

/-- Extension of a function of pairs by zero to one more point. -/
def extZero {m : ℕ} (F : Fin (m + 1) → Fin (m + 1) → ℤ) : Fin (m + 2) → Fin (m + 2) → ℤ :=
  fun x y => Fin.lastCases 0 (fun x' => Fin.lastCases 0 (fun y' => F x' y') y) x

theorem extZero_castSucc {m : ℕ} (F : Fin (m + 1) → Fin (m + 1) → ℤ) (x y : Fin (m + 1)) :
    extZero F x.castSucc y.castSucc = F x y := by simp [extZero]

theorem extZero_last_left {m : ℕ} (F : Fin (m + 1) → Fin (m + 1) → ℤ) (y : Fin (m + 2)) :
    extZero F (Fin.last _) y = 0 := by simp [extZero]

theorem extZero_last_right {m : ℕ} (F : Fin (m + 1) → Fin (m + 1) → ℤ) (x : Fin (m + 2)) :
    extZero F x (Fin.last _) = 0 := by
  induction x using Fin.lastCases <;> simp [extZero]

theorem relabel_extZero {m : ℕ} (π : Perm (Fin (m + 1))) (F : Fin (m + 1) → Fin (m + 1) → ℤ) :
    relabel (extHom m π) (extZero F) = extZero (relabel π F) := by
  funext x y
  rw [relabel, ← _root_.map_inv]
  induction x using Fin.lastCases with
  | last => rw [extHom_last, extZero_last_left, extZero_last_left]
  | cast x =>
    induction y using Fin.lastCases with
    | last => rw [extHom_last, extZero_last_right, extZero_last_right]
    | cast y => rw [extHom_castSucc, extHom_castSucc, extZero_castSucc, extZero_castSucc]; rfl

theorem extZero_pairOne {m : ℕ} (a b : Fin (m + 1)) :
    extZero (pairOne a b) = pairOne a.castSucc b.castSucc := by
  funext x y
  induction x using Fin.lastCases with
  | last => rw [extZero_last_left]; simp [pairOne, (Fin.castSucc_lt_last a).ne']
  | cast x =>
    induction y using Fin.lastCases with
    | last => rw [extZero_last_right]; simp [pairOne, (Fin.castSucc_lt_last b).ne']
    | cast y => rw [extZero_castSucc]; simp [pairOne]

theorem crossCount_stab (m : ℕ) (b : Braid m) : crossCount (m + 1) (stab m b) = extZero (crossCount m b) := by
  let f : CrossGroup m →* CrossGroup (m + 1) :=
    { toFun := fun a => ⟨Multiplicative.ofAdd (extZero (Multiplicative.toAdd a.left)), extHom m a.right⟩
      map_one' := by
        refine SemidirectProduct.ext (Multiplicative.toAdd.injective ?_) (_root_.map_one _)
        funext x y
        change extZero 0 x y = 0
        induction x using Fin.lastCases with
        | last => exact extZero_last_left _ _
        | cast x =>
          induction y using Fin.lastCases with
          | last => exact extZero_last_right _ _
          | cast y => exact extZero_castSucc _ _ _
      map_mul' := fun a c => by
        refine SemidirectProduct.ext (Multiplicative.toAdd.injective ?_) (_root_.map_mul _ _ _)
        change extZero (_ + relabel a.right _) = extZero _ + relabel (extHom m a.right) (extZero _)
        rw [relabel_extZero]
        funext x y
        rw [Pi.add_apply, Pi.add_apply]
        induction x using Fin.lastCases with
        | last => simp only [extZero_last_left, add_zero]
        | cast x =>
          induction y using Fin.lastCases with
          | last => simp only [extZero_last_right, add_zero]
          | cast y => simp only [extZero_castSucc]; rfl }
  have h : (crossHom (m + 1)).comp (stab m) = f.comp (crossHom m) := hom_ext fun i => by
    simp only [MonoidHom.comp_apply, stab_σ, crossHom_σ]
    refine SemidirectProduct.ext (Multiplicative.toAdd.injective ?_) (extHom_genPerm m i).symm
    change _ = extZero (pairOne _ _)
    rw [crossGen_left, extZero_pairOne, Fin.succ_castSucc]
  exact congrArg (fun a : CrossGroup (m + 1) => Multiplicative.toAdd a.left) (DFunLike.congr_fun h b)

theorem sameCycle_extHom_castSucc {m : ℕ} (π : Perm (Fin (m + 1))) (x y : Fin (m + 1)) :
    (extHom m π).SameCycle x.castSucc y.castSucc ↔ π.SameCycle x y := by
  have h : ∀ (k : ℤ) (z : Fin (m + 1)), (extHom m π ^ k) z.castSucc = ((π ^ k) z).castSucc := fun k z => by
    rw [← map_zpow, extHom_castSucc]
  simp only [SameCycle, h, Fin.castSucc_inj]

theorem not_sameCycle_extHom_last {m : ℕ} (π : Perm (Fin (m + 1))) (x : Fin (m + 1)) :
    ¬ (extHom m π).SameCycle x.castSucc (Fin.last (m + 1)) := by
  rintro ⟨k, hk⟩
  rw [← map_zpow, extHom_castSucc] at hk
  exact (Fin.castSucc_lt_last _).ne hk

theorem offSum_extZero {m : ℕ} (ρ : Perm (Fin (m + 2))) (π : Perm (Fin (m + 1)))
    (h : ∀ x y : Fin (m + 1), ρ.SameCycle x.castSucc y.castSucc ↔ π.SameCycle x y)
    (F : Fin (m + 1) → Fin (m + 1) → ℤ) : offSum ρ (extZero F) = offSum π F := by
  rw [offSum, offSum, Fintype.sum_prod_type, Fintype.sum_prod_type, Fin.sum_univ_castSucc]
  simp only [Fin.sum_univ_castSucc (n := m + 1), h, extZero_castSucc, extZero_last_left, extZero_last_right, ite_self,
    Finset.sum_const_zero, add_zero]

/-- Adding an unlinked strand does not change the linking number. -/
theorem braidLinking_stab (m : ℕ) (b : Braid m) : braidLinking ⟨m + 1, stab m b⟩ = braidLinking ⟨m, b⟩ := by
  rw [braidLinking, braidLinking, permHom_stab, crossCount_stab]
  exact offSum_extZero _ _ (sameCycle_extHom_castSucc _) _

theorem sameCycle_extHom_mul_top {m : ℕ} (π : Perm (Fin (m + 1))) (x y : Fin (m + 1)) :
    (extHom m π * genPerm (Fin.last m)).SameCycle x.castSucc y.castSucc ↔ π.SameCycle x y := by
  have hl : (Fin.last m).succ = Fin.last (m + 1) := rfl
  rw [genPerm, hl, VoltageGraph.sameCycle_mul_swap_iff (not_sameCycle_extHom_last π _)]
  simp only [sameCycle_extHom_castSucc, not_sameCycle_extHom_last, or_false]
  exact ⟨fun h => h.elim id fun h => h.1.trans h.2.symm, Or.inl⟩

theorem sameCycle_mul_top {m : ℕ} (π : Perm (Fin (m + 1))) :
    (extHom m π * genPerm (Fin.last m)).SameCycle (Fin.last m).castSucc (Fin.last m).succ := by
  have hl : (Fin.last m).succ = Fin.last (m + 1) := rfl
  rw [genPerm, hl, VoltageGraph.sameCycle_mul_swap_iff (not_sameCycle_extHom_last π _)]
  exact Or.inr ⟨Or.inl (SameCycle.refl _ _), Or.inr (SameCycle.refl _ _)⟩

theorem sameCycle_top_mul {m : ℕ} (π : Perm (Fin (m + 1))) :
    (genPerm (Fin.last m) * extHom m π).SameCycle (Fin.last m).castSucc (Fin.last m).succ := by
  have h := (sameCycle_conj (f := extHom m π * genPerm (Fin.last m)) (g := genPerm (Fin.last m))
    (x := (Fin.last m).castSucc) (y := (Fin.last m).succ)).2 (by
      have h1 : (genPerm (Fin.last m))⁻¹ (Fin.last m).castSucc = (Fin.last m).succ := by simp [genPerm]
      have h2 : (genPerm (Fin.last m))⁻¹ (Fin.last m).succ = (Fin.last m).castSucc := by simp [genPerm]
      rw [h1, h2]
      exact (sameCycle_mul_top π).symm)
  rwa [← mul_assoc, mul_inv_cancel_right] at h

theorem braidLinking_step {a b : AnyBraid} (h : MarkovStep a b) : braidLinking a = braidLinking b := by
  cases h with
  | conj m g b => rw [mul_assoc, braidLinking_mul_comm, inv_mul_cancel_right]
  | stabPos m b =>
    rw [braidLinking_mul, permHom_stab, permHom_σlast, crossCount_stab, offSum_extZero _ _ (sameCycle_extHom_mul_top _), σlast,
      crossCount_σ, offSum_pairOne, if_pos (sameCycle_top_mul _), add_zero]
    rfl
  | stabNeg m b =>
    rw [braidLinking_mul, permHom_stab, permHom_σlast_inv, crossCount_stab, offSum_extZero _ _ (sameCycle_extHom_mul_top _),
      σlast, crossCount_σ_inv, offSum_neg, offSum_pairOne, if_pos (sameCycle_top_mul _).symm, neg_zero, add_zero]
    rfl

/-- **The linking number of a closed braid**: the signed number of crossings between different components, which is the sum
of the linking numbers over ordered pairs of components. -/
def linking : BraidClosure → ℤ := Quot.lift braidLinking fun _ _ h => braidLinking_step h

theorem linking_close (a : AnyBraid) : linking (close a) = braidLinking a := rfl

theorem linking_stab (m : ℕ) (b : Braid m) : linking (close ⟨m + 1, stab m b⟩) = linking (close ⟨m, b⟩) :=
  braidLinking_stab m b

/-- A knot has no crossings between different components. -/
theorem linking_eq_zero {c : BraidClosure} (hc : components c = 1) : linking c = 0 := by
  induction c using Quot.ind with
  | mk a =>
    have h1 : Nat.card (Quotient (SameCycle.setoid (permHom a.1 a.2))) = 1 := hc
    have h2 := (Nat.card_eq_one_iff_unique.1 h1).1
    refine Finset.sum_eq_zero fun p _ => if_pos ?_
    exact Quotient.exact (Subsingleton.elim (⟦p.1⟧ : Quotient (SameCycle.setoid (permHom a.1 a.2))) ⟦p.2⟧)

theorem linking_unknot : linking (close ⟨0, 1⟩) = 0 := by
  change offSum _ (crossCount 0 1) = 0
  rw [crossCount_one]; simp [offSum]

/-! ## Change at a crossing -/

/-- The two strands at a crossing `σᵢ` followed by the rest `g` of a braid lie in one component. -/
def SameComponent {m : ℕ} (i : Fin m) (g : Braid m) : Prop :=
  (genPerm i * permHom m g).SameCycle i.castSucc i.succ

instance {m : ℕ} (i : Fin m) (g : Braid m) : Decidable (SameComponent i g) :=
  inferInstanceAs (Decidable ((genPerm i * permHom m g).SameCycle i.castSucc i.succ))

/-- Reversal of a crossing between different components changes the linking number by `2`; reversal of a crossing of a
component with itself does not change it. -/
theorem linking_cross {m : ℕ} (β γ : Braid m) (i : Fin m) :
    linking (close ⟨m, β * σ i * γ⟩) - linking (close ⟨m, β * (σ i)⁻¹ * γ⟩)
      = if SameComponent i (γ * β) then 0 else 2 := by
  have e : ∀ x : Braid m, braidLinking ⟨m, β * x * γ⟩ = braidLinking ⟨m, x * (γ * β)⟩ := fun x => by
    rw [mul_assoc, braidLinking_mul_comm, mul_assoc]
  have hi : (genPerm i)⁻¹ = genPerm i := inv_eq_of_mul_eq_one_left (genPerm_mul_self i)
  rw [linking_close, linking_close, e, e, braidLinking_mul, braidLinking_mul, _root_.map_inv, permHom_σ, hi, crossCount_σ,
    crossCount_σ_inv, offSum_neg, offSum_pairOne, offSum_pairOne]
  by_cases h : SameComponent i (γ * β)
  · rw [if_pos (show SameCycle _ _ _ from h), if_pos (SameCycle.symm h), if_pos h]; ring
  · rw [if_neg (show ¬ SameCycle _ _ _ from h), if_neg fun h' => h (SameCycle.symm h'), if_neg h]; ring

/-- Smoothing a crossing between different components joins them; smoothing a crossing of a component with itself
splits it. -/
theorem components_smooth {m : ℕ} (β γ : Braid m) (i : Fin m) :
    if SameComponent i (γ * β) then components (close ⟨m, β * γ⟩) = components (close ⟨m, β * σ i * γ⟩) + 1
      else components (close ⟨m, β * γ⟩) + 1 = components (close ⟨m, β * σ i * γ⟩) := by
  have e : ∀ x : Braid m, close ⟨m, β * x * γ⟩ = close ⟨m, x * (γ * β)⟩ := fun x => by
    have := Quot.sound (MarkovStep.conj m β (x * (γ * β)))
    rw [show β * (x * (γ * β)) * β⁻¹ = β * x * γ by group] at this
    exact this
  have e1 := e 1
  rw [mul_one, one_mul] at e1
  rw [e1, e, components_close, components_close]
  have hs : genPerm i * (genPerm i * permHom m (γ * β)) = permHom m (γ * β) := by
    rw [← mul_assoc, genPerm_mul_self, one_mul]
  have hn : i.castSucc ≠ i.succ := by simp [Fin.ext_iff]
  simp only [braidComponents]
  rw [_root_.map_mul (permHom m) (σ i), permHom_σ]
  split_ifs with h
  · have := Hypermap.numCycles_swap_mul_of_sameCycle hn h
    rw [← genPerm, hs] at this
    exact this
  · have := Hypermap.numCycles_swap_mul_of_not_sameCycle h
    rw [← genPerm, hs] at this
    exact this

end QOU.LinkCarrier
