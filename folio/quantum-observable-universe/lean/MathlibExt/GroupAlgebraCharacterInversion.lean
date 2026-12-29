import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.RingTheory.Noetherian.Orzech
import Mathlib.RepresentationTheory.Basic

/-!
# A character test for a complete list of representations, over a commutative ring

Let `G` be a finite group whose order is a unit of the commutative ring `k`, and let `ρ_i` be
finitely many representations on the free modules `k^{d_i}`. If the characters satisfy

  `Σ_i d_i · tr ρ_i(g) = |G|` for `g = 1` and `0` for `g ≠ 1`, and `Σ_i d_i² = |G|`,

then the group algebra `k[G]` is the product of the matrix algebras `End(k^{d_i})`
(`bijective_of_characters`). The first condition gives the inversion formula
`|G| x_h = Σ_i d_i tr(ρ_i(x) ρ_i(h⁻¹))`, so the map is injective with a linear left inverse, and the two
sides are free modules of the same rank.

A module over such a product is a sum of copies `N_i^{d_i}` (`exists_splitting`), so the dimension of
every representation of `G` is a sum of the numbers `d_i`.
-/

namespace MathlibExt.CharacterInversion

set_option linter.unusedSectionVars false

open MonoidAlgebra

/-- Coefficients of a group-algebra element, read as a function (Mathlib 4.35 made `MonoidAlgebra` a
structure; this restores the earlier `x h` spelling). -/
noncomputable instance instCoeFunCoeff (S W : Type*) [Semiring S] :
    CoeFun (MonoidAlgebra S W) (fun _ => W → S) :=
  ⟨fun f => ⇑f.coeff⟩

variable {k : Type*} [CommRing k] {G : Type*} [Group G] [Fintype G] [DecidableEq G]
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {d : ι → ℕ}

/-- The matrix algebra `End(k^d)`. -/
abbrev Blk (k : Type*) [CommRing k] (d : ℕ) := Module.End k (Fin d → k)

/-- The map `k[G] → ∏_i End(k^{d_i})`. -/
noncomputable def toBlocks (ρ : ∀ i, G →* Blk k (d i)) : MonoidAlgebra k G →ₐ[k] (∀ i, Blk k (d i)) :=
  Pi.algHom _ _ fun i => MonoidAlgebra.lift k _ G (ρ i)

omit [Fintype G] [DecidableEq G] [Fintype ι] [DecidableEq ι] in
theorem toBlocks_single (ρ : ∀ i, G →* Blk k (d i)) (g : G) (c : k) (i : ι) :
    toBlocks ρ (single g c) i = c • ρ i g := by
  simp [toBlocks]

/-- `y ↦ Σ_i d_i tr(y_i ρ_i(h⁻¹))`. -/
noncomputable def readCoeff (ρ : ∀ i, G →* Blk k (d i)) (h : G) : (∀ i, Blk k (d i)) →ₗ[k] k :=
  ∑ i, (d i : k) • (LinearMap.trace k (Fin (d i) → k) ∘ₗ LinearMap.mulRight k (ρ i h⁻¹) ∘ₗ LinearMap.proj i)

theorem readCoeff_apply (ρ : ∀ i, G →* Blk k (d i)) (h : G) (y : ∀ i, Blk k (d i)) :
    readCoeff ρ h y = ∑ i, (d i : k) * LinearMap.trace k (Fin (d i) → k) (y i * ρ i h⁻¹) := by
  simp [readCoeff]

section Inversion

variable (ρ : ∀ i, G →* Blk k (d i))
  (hχ : ∀ g, ∑ i, (d i : k) * LinearMap.trace k (Fin (d i) → k) (ρ i g) = if g = 1 then (Fintype.card G : k) else 0)

include hχ in
/-- The inversion formula. -/
theorem readCoeff_toBlocks (h : G) (x : MonoidAlgebra k G) :
    readCoeff ρ h (toBlocks ρ x) = (Fintype.card G : k) * x h := by
  induction x using MonoidAlgebra.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy]; show _ = _ * (x + y).coeff h; rw [MonoidAlgebra.coeff_add, Finsupp.add_apply, mul_add]
  | single g c =>
    rw [readCoeff_apply]
    have e : ∀ i, (d i : k) * LinearMap.trace k (Fin (d i) → k) (toBlocks ρ (single g c) i * ρ i h⁻¹)
        = c * ((d i : k) * LinearMap.trace k (Fin (d i) → k) (ρ i (g * h⁻¹))) := fun i => by
      rw [toBlocks_single, smul_mul_assoc, map_smul, (ρ i).map_mul g h⁻¹, smul_eq_mul]; ring
    rw [Finset.sum_congr rfl fun i _ => e i, ← Finset.mul_sum, hχ]; show _ = _ * (single g c).coeff h; rw [MonoidAlgebra.coeff_single_apply]
    by_cases hg : g = h
    · subst hg; simp [mul_comm]
    · rw [if_neg (fun e => hg (mul_inv_eq_one.1 e)), if_neg hg]; simp

/-- The inverse map, up to the factor `|G|⁻¹`. -/
noncomputable def back (u : k) : (∀ i, Blk k (d i)) →ₗ[k] MonoidAlgebra k G :=
  u • ∑ h : G, (LinearMap.toSpanSingleton k (MonoidAlgebra k G) (single h 1)) ∘ₗ readCoeff ρ h

include hχ in
theorem back_toBlocks (u : k) (hu : u * (Fintype.card G : k) = 1) (x : MonoidAlgebra k G) :
    back ρ u (toBlocks ρ x) = x := by
  have h1 : back ρ u (toBlocks ρ x) = u • ∑ h : G, single h ((Fintype.card G : k) * x h) := by
    rw [back, LinearMap.smul_apply, LinearMap.sum_apply]
    congr 1
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [LinearMap.comp_apply, readCoeff_toBlocks ρ hχ, LinearMap.toSpanSingleton_apply, MonoidAlgebra.smul_single,
      smul_eq_mul, mul_one]
  rw [h1, Finset.smul_sum]
  refine MonoidAlgebra.ext (Finsupp.ext fun g => ?_)
  rw [MonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  rw [Finset.sum_eq_single g]
  · change (u • single g ((Fintype.card G : k) * x g)) g = x g
    rw [MonoidAlgebra.smul_single, smul_eq_mul, ← mul_assoc, hu, one_mul]
    exact Finsupp.single_eq_same
  · intro b _ hb
    change (u • single b ((Fintype.card G : k) * x b)) g = 0
    rw [MonoidAlgebra.smul_single]
    exact Finsupp.single_eq_of_ne (Ne.symm hb)
  · exact fun h => absurd (Finset.mem_univ _) h

include hχ in
/-- **The character test.** The group algebra is the product of the matrix algebras. -/
theorem bijective_of_characters (hG : IsUnit (Fintype.card G : k)) (hd : ∑ i, d i ^ 2 = Fintype.card G) :
    Function.Bijective (toBlocks ρ) := by
  obtain ⟨u, hu⟩ := hG.exists_left_inv
  have hl := back_toBlocks ρ hχ u hu
  refine ⟨Function.LeftInverse.injective hl, ?_⟩
  rcases subsingleton_or_nontrivial k with h | h
  · exact fun y => ⟨0, by haveI : Subsingleton (∀ i, Blk k (d i)) := Module.subsingleton k _; exact Subsingleton.elim _ _⟩
  have hfr : Module.finrank k (∀ i, Blk k (d i)) = Module.finrank k (MonoidAlgebra k G) := by
    rw [Module.finrank_pi_fintype]
    have e2 : Module.finrank k (MonoidAlgebra k G) = Fintype.card G := (MonoidAlgebra.coeffLinearEquiv k).finrank_eq.trans (Module.finrank_finsupp_self k)
    rw [e2, ← hd]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Module.finrank_linearMap, Module.finrank_fin_fun, sq]
  haveI : Module.Free k (MonoidAlgebra k G) := Module.Free.of_equiv (MonoidAlgebra.coeffLinearEquiv k).symm
  haveI : Module.Finite k (MonoidAlgebra k G) := Module.Finite.equiv (MonoidAlgebra.coeffLinearEquiv k).symm
  let e : (∀ i, Blk k (d i)) ≃ₗ[k] MonoidAlgebra k G := LinearEquiv.ofFinrankEq _ _ hfr
  have hs : Function.Surjective (back ρ u) := Function.LeftInverse.surjective hl
  have hinj : Function.Injective (e.symm.toLinearMap ∘ₗ back ρ u) :=
    OrzechProperty.injective_of_surjective_endomorphism _ (e.symm.surjective.comp hs)
  have hb : Function.Injective (back ρ u) := fun a b h => hinj (congrArg e.symm h)
  exact fun y => ⟨back ρ u y, hb (hl _)⟩

end Inversion

/-! ### Modules over a product of matrix algebras -/

section Split

variable {M : Type*} [AddCommGroup M] [Module k M] (φ : (∀ i, Blk k (d i)) →ₐ[k] Module.End k M)

/-- The elementary matrix `E_{ab}` in the block `i`. -/
def unitE (i : ι) (a b : Fin (d i)) : ∀ i, Blk k (d i) :=
  Pi.single i (LinearMap.toSpanSingleton k (Fin (d i) → k) (Pi.single a 1) ∘ₗ LinearMap.proj b)

theorem unitE_mul_same (i : ι) (a b c e : Fin (d i)) :
    unitE (k := k) i a b * unitE i c e = if b = c then unitE i a e else 0 := by
  rw [unitE, unitE, ← Pi.single_mul]
  by_cases h : b = c
  · subst h
    rw [if_pos rfl, unitE]
    congr 1
    refine LinearMap.ext fun v => ?_
    simp [LinearMap.toSpanSingleton_apply]
  · rw [if_neg h]
    have : ((LinearMap.toSpanSingleton k (Fin (d i) → k) (Pi.single a 1) ∘ₗ LinearMap.proj b : Blk k (d i))) *
        (LinearMap.toSpanSingleton k (Fin (d i) → k) (Pi.single c 1) ∘ₗ LinearMap.proj e : Blk k (d i)) = 0 := by
      refine LinearMap.ext fun v => ?_
      simp [LinearMap.toSpanSingleton_apply, h]
    rw [this, Pi.single_zero]

theorem unitE_mul_ne {i j : ι} (h : i ≠ j) (a b : Fin (d i)) (c e : Fin (d j)) :
    unitE (k := k) i a b * unitE j c e = 0 := by
  rw [unitE, unitE]
  funext l
  by_cases hl : l = i
  · subst hl; simp [Pi.single_eq_of_ne h]
  · simp [Pi.single_eq_of_ne hl]

theorem sum_unitE : ∑ i, ∑ a, unitE (k := k) (d := d) i a a = 1 := by
  funext l
  rw [Finset.sum_apply, Finset.sum_eq_single l]
  · rw [Finset.sum_apply]
    refine LinearMap.ext fun v => ?_
    funext x
    simp [unitE, LinearMap.toSpanSingleton_apply, LinearMap.sum_apply, Finset.sum_apply, Pi.single_apply]
  · intro i _ hi
    rw [Finset.sum_apply]
    exact Finset.sum_eq_zero fun a _ => by simp [unitE, Pi.single_eq_of_ne (Ne.symm hi)]
  · exact fun h => absurd (Finset.mem_univ _) h

theorem unitE_mul (i : ι) (a b : Fin (d i)) (x : ∀ i, Blk k (d i)) :
    unitE i a b * x = ∑ c, (x i (Pi.single c 1) b) • unitE i a c := by
  funext l
  rw [Finset.sum_apply]
  by_cases hl : l = i
  · subst hl
    refine LinearMap.ext fun v => ?_
    have hv : v = ∑ c, v c • (Pi.single c 1 : Fin (d l) → k) := by
      funext e; simp [Finset.sum_apply, Pi.single_apply]
    rw [LinearMap.sum_apply]
    have h1 : (unitE (k := k) l a b * x) l v = (x l v b) • (Pi.single a 1 : Fin (d l) → k) := by
      simp [unitE, LinearMap.toSpanSingleton_apply]
    rw [h1]
    conv_lhs => rw [hv, map_sum, Finset.sum_apply, Finset.sum_smul]
    refine Finset.sum_congr rfl fun c _ => ?_
    simp [unitE, LinearMap.toSpanSingleton_apply, smul_smul, mul_comm]
  · simp [unitE, Pi.single_eq_of_ne hl]

include φ in
/-- **Every module is `∏_i N_i^{d_i}`**, with `N_i` the image of an elementary idempotent of the block `i`,
and the block `i` acts on `N_i^{d_i}` by its matrices. -/
theorem exists_splitting (hd : ∀ i, 0 < d i) :
    ∃ (N : ι → Submodule k M) (e : M ≃ₗ[k] ∀ i, Fin (d i) → N i), ∀ x m i a,
      e (φ x m) i a = ∑ b, (x i (Pi.single b 1) a) • e m i b := by
  let z : ∀ i, Fin (d i) := fun i => ⟨0, hd i⟩
  let N : ι → Submodule k M := fun i => LinearMap.range (φ (unitE i (z i) (z i)))
  have hN : ∀ i a m, φ (unitE i (z i) a) m ∈ N i := fun i a m => by
    refine ⟨φ (unitE i (z i) a) m, ?_⟩
    rw [← Module.End.mul_apply, ← map_mul, unitE_mul_same, if_pos rfl]
  have hfix : ∀ i (n : N i), φ (unitE i (z i) (z i)) n = n := by
    rintro i ⟨_, m, rfl⟩
    rw [← Module.End.mul_apply, ← map_mul, unitE_mul_same, if_pos rfl]
  let f : M →ₗ[k] ∀ i, Fin (d i) → N i :=
    LinearMap.pi fun i => LinearMap.pi fun a => (φ (unitE i (z i) a)).codRestrict (N i) (hN i a)
  let g : (∀ i, Fin (d i) → N i) →ₗ[k] M :=
    ∑ i, ∑ a, φ (unitE i a (z i)) ∘ₗ (N i).subtype ∘ₗ LinearMap.proj a ∘ₗ LinearMap.proj i
  have hg : ∀ v, g v = ∑ i, ∑ a, φ (unitE i a (z i)) (v i a) := fun v => by
    simp [g, LinearMap.sum_apply]
  refine ⟨N, LinearEquiv.ofLinear f g ?_ ?_, ?_⟩
  · refine LinearMap.ext fun v => ?_
    funext i a
    apply Subtype.ext
    change φ (unitE i (z i) a) (g v) = (v i a : M)
    rw [hg, map_sum, Finset.sum_eq_single i]
    · rw [map_sum, Finset.sum_eq_single a]
      · rw [← Module.End.mul_apply, ← map_mul, unitE_mul_same, if_pos rfl, hfix]
      · intro b _ hb
        rw [← Module.End.mul_apply, ← map_mul, unitE_mul_same, if_neg (Ne.symm hb), map_zero]; rfl
      · exact fun h => absurd (Finset.mem_univ _) h
    · intro j _ hj
      rw [map_sum]
      refine Finset.sum_eq_zero fun b _ => ?_
      rw [← Module.End.mul_apply, ← map_mul, unitE_mul_ne (Ne.symm hj), map_zero]; rfl
    · exact fun h => absurd (Finset.mem_univ _) h
  · refine LinearMap.ext fun m => ?_
    rw [LinearMap.comp_apply, hg]
    have h1 : ∀ i a, φ (unitE i a (z i)) ((f m i a : N i) : M) = φ (unitE i a a) m := fun i a => by
      change φ (unitE i a (z i)) (φ (unitE i (z i) a) m) = _
      rw [← Module.End.mul_apply, ← map_mul, unitE_mul_same, if_pos rfl]
    rw [Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun a _ => h1 i a]
    have h2 := congrArg (fun T : Module.End k M => T m) (congrArg φ (sum_unitE (k := k) (d := d)))
    simp only [map_sum, LinearMap.sum_apply, map_one, Module.End.one_apply] at h2
    exact h2
  · intro x m i a
    apply Subtype.ext
    change φ (unitE i (z i) a) (φ x m) = _
    rw [← Module.End.mul_apply, ← map_mul, unitE_mul, map_sum, LinearMap.sum_apply]
    refine Eq.trans ?_ (map_sum (N i).subtype _ _).symm
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [map_smul]; rfl

end Split

end MathlibExt.CharacterInversion
