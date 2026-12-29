import MathlibExt.CentralKill
import MathlibExt.ManyUnits
import Mathlib.GroupTheory.SemidirectProduct

/-!
# Semidirect products with central scalars

Let `N` be a commutative group with an action of a group `L`, and suppose that `l_ε ∈ L` are central elements,
one for each nonempty subset `ε` of `{1, …, m}`, that act on `N` by the products `∏_{i ∈ ε} f_i` of
endomorphisms `f_1, …, f_m` of `N`.

* `CentralKill.semidirect_bijective`: then `H_q(N ⋊ L; k) → H_q(L; k)` is bijective for `q < m`.
-/

open CategoryTheory groupHomology KTheory

universe u

namespace CentralKill

variable (k : Type u) [CommRing k] [SSet.SplitChains k] {N L : Type u} [CommGroup N] [Group L]
  (φ : L →* MulAut N)

noncomputable section

omit [SSet.SplitChains k] in
/-- The trivial homomorphism is zero on homology in positive degrees. -/
theorem homologyMap_one {G H : Type u} [Group G] [Group H] {q : ℕ} (hq : q ≠ 0)
    (x : groupHomology (Rep.trivial k G k) q) : homologyMap k (1 : G →* H) q x = 0 := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hq
  have h := ModuleCat.subsingleton_of_isZero
    (isZero_groupHomology_succ_of_subsingleton (Rep.trivial k PUnit.{u + 1} k) q)
  have e : (1 : G →* H) = (1 : PUnit.{u + 1} →* H).comp (1 : G →* PUnit.{u + 1}) := rfl
  rw [e, homologyMap_comp, h.elim (homologyMap k (1 : G →* PUnit.{u + 1}) _ x) 0, map_zero]

omit [SSet.SplitChains k] in
/-- The sum of the signs of all subsets is zero. -/
theorem sum_cutSign {m : ℕ} (hm : 0 < m) : ∑ ε : Fin m → Bool, ((cutSign ε : ℤ) : k) = 0 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
  rw [sum_cons]
  simp only [cutSign_cons, if_true, Bool.false_eq_true, if_false, one_mul, neg_one_mul, Units.val_neg,
    Int.cast_neg, Finset.sum_neg_distrib, add_neg_cancel]

/-- A sum over subsets, with the empty subset separated. -/
theorem sum_subsets {m : ℕ} {M : Type*} [AddCommMonoid M] (F : (Fin m → Bool) → M) :
    ∑ ε, F ε = F (fun _ => false) + ∑ j : {ε : Fin m → Bool // ∃ i, ε i = true}, F j.1 := by
  rw [← Fintype.sum_subtype_add_sum_subtype (fun ε : Fin m → Bool => ∃ i, ε i = true) F, add_comm]
  refine congrArg (· + _) ?_
  have h (ε : {ε : Fin m → Bool // ¬ ∃ i, ε i = true}) : ε = ⟨fun _ => false, by simp⟩ :=
    Subtype.ext (funext fun i => by
      have := ε.2
      push_neg at this
      exact Bool.eq_false_of_not_eq_true (this i))
  refine (Finset.sum_eq_single (⟨fun _ => false, by simp⟩ : {ε : Fin m → Bool // ¬ ∃ i, ε i = true})
    (fun ε _ hε => absurd (h ε) hε) fun h => absurd (Finset.mem_univ _) h).trans rfl

/-- **The homology of a semidirect product with central scalars** is the homology of the quotient. -/
theorem semidirect_bijective [DecidableEq N] [DecidableEq L] {m : ℕ} (f : Fin m → N →* N)
    (l : (Fin m → Bool) → L) (hl : ∀ ε, (∃ i, ε i = true) → ∀ x, l ε * x = x * l ε)
    (hφ : ∀ ε, (∃ i, ε i = true) → ∀ n, φ (l ε) n = powProd f ε n) {q : ℕ} (hq : q < m) :
    Function.Bijective (homologyMap k (SemidirectProduct.rightHom (φ := φ)) q) := by
  constructor
  · let J := {ε : Fin m → Bool // ∃ i, ε i = true}
    let ε₀ : Fin m → Bool := fun _ => false
    let s : k := -((cutSign ε₀ : ℤ) : k)
    have hs : s * ∑ j : J, ((cutSign j.1 : ℤ) : k) = 1 := by
      have h := sum_cutSign k (by omega : 0 < m)
      rw [sum_subsets] at h
      rw [eq_neg_of_add_eq_zero_right h, neg_mul_neg, ← Int.cast_mul, ← Units.val_mul, Int.units_mul_self,
        Units.val_one, Int.cast_one]
    refine homologyMap_injective k SemidirectProduct.rightHom (fun j : J => s * ((cutSign j.1 : ℤ) : k))
      SemidirectProduct.rightHom_surjective (fun j => SemidirectProduct.inr (l j.1))
      (fun j x => by rw [SemidirectProduct.rightHom_inr]; exact hl j.1 j.2 x) (m - 1) ?_
      (by rw [← Finset.mul_sum, hs]) q (by omega)
    intro r hr hrm z
    let e : N ≃* (SemidirectProduct.rightHom (φ := φ)).ker :=
      (MonoidHom.ofInjective (SemidirectProduct.inl_injective (φ := φ))).trans
        (MulEquiv.subgroupCongr SemidirectProduct.range_inl_eq_ker_rightHom)
    obtain ⟨y, rfl⟩ := (homologyMap_equiv_bijective k e r).2 z
    have he (j : J) : (conjKer (SemidirectProduct.rightHom (φ := φ)) (SemidirectProduct.inr (l j.1))).comp
        e.toMonoidHom = e.toMonoidHom.comp (powProd f j.1) := MonoidHom.ext fun n => Subtype.ext (by
      change SemidirectProduct.inr (l j.1) * SemidirectProduct.inl n * (SemidirectProduct.inr (l j.1))⁻¹ =
        (SemidirectProduct.inl (powProd f j.1 n) : N ⋊[φ] L)
      rw [← hφ j.1 j.2, SemidirectProduct.inl_aut, map_inv])
    have h := sum_powProd_eq_zero k (by omega : r < m) f y
    have h₀ : powProd f ε₀ = 1 := Finset.prod_eq_one fun i _ => rfl
    rw [sum_subsets, h₀, homologyMap_one k (by omega), smul_zero, zero_add] at h
    have h' (j : J) : (s * ((cutSign j.1 : ℤ) : k)) • homologyMap k (conjKer SemidirectProduct.rightHom
        (SemidirectProduct.inr (l j.1))) r (homologyMap k e.toMonoidHom r y) =
          s • homologyMap k e.toMonoidHom r (cutSign j.1 • homologyMap k (powProd f j.1) r y) := by
      rw [← homologyMap_comp, he, homologyMap_comp, mul_smul, LinearMap.map_smul_of_tower]
      refine congrArg (s • ·) ?_
      rw [Int.cast_smul_eq_zsmul]; rfl
    rw [Finset.sum_congr rfl fun j _ => h' j, ← Finset.smul_sum, ← map_sum, h, map_zero, smul_zero]
  · intro x
    refine ⟨homologyMap k (SemidirectProduct.inr (φ := φ)) q x, ?_⟩
    rw [← homologyMap_comp, SemidirectProduct.rightHom_comp_inr, homologyMap_id]

end

end CentralKill
