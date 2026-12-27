import MathlibExt.CentralKillSemidirect
import MathlibExt.PowerMapHomology
import MathlibExt.PrimitiveProduct

/-!
# The second homology of an abelian group

Let `G` be an abelian group and `k` a commutative ring.

* `AbelianHomology.pair`: the biadditive map `G × G → H_2(G; k)`, the cross product of the classes of degree 1
  followed by the multiplication `G × G → G`.
* `AbelianHomology.pair_self`: it is alternating.
* `AbelianHomology.homologyMap_pair`: it is natural.
* `AbelianHomology.mem_of_pair_mem`: if `k` is a `ℚ`-algebra, the classes `pair a b` generate `H_2(G; k)`.
-/

open CategoryTheory groupHomology KTheory TensorProduct

universe u

namespace AbelianHomology

variable (k : Type u) [CommRing k] {G H : Type u} [CommGroup G] [CommGroup H]

noncomputable section

variable (G) in
/-- The multiplication of an abelian group. -/
def mulHom : G × G →* G := (MonoidHom.id G).coprod (MonoidHom.id G)

theorem comp_mulHom (f : G →* H) : f.comp (mulHom G) = (mulHom H).comp (f.prodMap f) :=
  MonoidHom.ext fun x => map_mul f x.1 x.2

/-- The product of two classes of degree 1. -/
def mulOne : groupHomology (Rep.trivial k G k) 1 →ₗ[k] groupHomology (Rep.trivial k G k) 1 →ₗ[k]
    groupHomology (Rep.trivial k G k) 2 :=
  (AlgebraTensorModule.mk k k _ _).compr₂ (homologyMap k (mulHom G) 2 ∘ₗ cross k rfl)

theorem mulOne_apply (x y : groupHomology (Rep.trivial k G k) 1) :
    mulOne k x y = homologyMap k (mulHom G) 2 (cross k rfl (x ⊗ₜ y)) := rfl

theorem homologyMap_mulOne (f : G →* H) (x y : groupHomology (Rep.trivial k G k) 1) :
    homologyMap k f 2 (mulOne k x y) = mulOne k (homologyMap k f 1 x) (homologyMap k f 1 y) := by
  rw [mulOne_apply, mulOne_apply, ← homologyMap_comp, comp_mulHom, homologyMap_comp, homologyMap_cross]

/-- **The product of two elements**, a biadditive map to the second homology. -/
def pair : Additive G →+ Additive G →+ groupHomology (Rep.trivial k G k) 2 :=
  AddMonoidHom.mk' (fun a => AddMonoidHom.mk' (fun b => mulOne k (classOne k a.toMul 1) (classOne k b.toMul 1))
    fun b c => by beta_reduce; rw [toMul_add, classOne_mul, map_add]) fun a b => AddMonoidHom.ext fun c => by
      change mulOne k (classOne k (a + b).toMul 1) _ = _
      rw [toMul_add, classOne_mul, map_add, LinearMap.add_apply]
      rfl

theorem pair_apply (a b : G) : pair k (.ofMul a) (.ofMul b) = mulOne k (classOne k a 1) (classOne k b 1) := rfl

/-- **Naturality of the product.** -/
theorem homologyMap_pair (f : G →* H) (a b : G) :
    homologyMap k f 2 (pair k (.ofMul a) (.ofMul b)) = pair k (.ofMul (f a)) (.ofMul (f b)) := by
  rw [pair_apply, homologyMap_mulOne, homologyMap_classOne, homologyMap_classOne]
  rfl

/-- **The product is alternating.** -/
theorem pair_self (a : Additive G) : pair k a a = 0 := by
  let Z := ULift.{u} (Multiplicative ℤ)
  let t : Z := ⟨Multiplicative.ofAdd 1⟩
  let j : FreeGroup PUnit.{u + 1} →* G := FreeGroup.lift fun _ => a.toMul
  let s : Z →* FreeGroup PUnit.{u + 1} := (zpowersHom _ (FreeGroup.of PUnit.unit)).comp MulEquiv.ulift.toMonoidHom
  have ht : (j.comp s) t = a.toMul := by
    change FreeGroup.lift (fun _ => a.toMul) (FreeGroup.of PUnit.unit ^ (1 : ℤ)) = a.toMul
    rw [zpow_one, FreeGroup.lift_apply_of]
  have h := homologyMap_pair k (j.comp s) t t
  rw [ht] at h
  exact h.symm.trans (homologyMap_eq_zero_of_free k s j 0 _)

theorem pair_swap (a b : Additive G) : pair k b a = -pair k a b := by
  have h := pair_self k (a + b)
  rw [map_add, map_add, AddMonoidHom.add_apply, AddMonoidHom.add_apply, pair_self, pair_self, zero_add, add_zero] at h
  exact eq_neg_of_add_eq_zero_left h

theorem classOne_eq_smul {G : Type u} [Group G] (g : G) (c : k) : classOne k g c = c • classOne k g 1 := by
  have h (c : k) : classOne k g c = (H1π (Rep.trivial k G k)).hom
      ((cycles₁IsoOfIsTrivial (Rep.trivial k G k)).inv.hom (Finsupp.single g c)) := mkH1OfIsTrivial_apply (A := Rep.trivial k G k) g c
  rw [h, h, ← map_smul, ← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]

variable {k}

/-- **The products generate the second homology** of an abelian group, over a `ℚ`-algebra. -/
theorem mem_of_pair_mem [Algebra ℚ k] (W : Submodule k (groupHomology (Rep.trivial k G k) 2))
    (h : ∀ a b : G, pair k (.ofMul a) (.ofMul b) ∈ W) (w) : w ∈ W := by
  have h₁ (x y : groupHomology (Rep.trivial k G k) 1) : mulOne k x y ∈ W := by
    induction x using classOne_induction with
    | zero => rw [map_zero]; exact W.zero_mem
    | add x x' hx hx' => rw [map_add]; exact W.add_mem hx hx'
    | cls g c =>
      rw [classOne_eq_smul k g c, map_smul, LinearMap.smul_apply]
      refine W.smul_mem _ ?_
      induction y using classOne_induction with
      | zero => rw [map_zero]; exact W.zero_mem
      | add x x' hx hx' => rw [map_add]; exact W.add_mem hx hx'
      | cls g' c =>
        rw [classOne_eq_smul k g' c, map_smul]
        exact W.smul_mem _ (h g g')
  have h0 (q : ℕ) (hq : q ≠ 0) (x : groupHomology (Rep.trivial k G k) q) : homologyMap k (1 : G →* G) q x = 0 :=
    CentralKill.homologyMap_one k hq x
  let L : groupHomology (Rep.trivial k (G × G) k) 2 →ₗ[k] groupHomology (Rep.trivial k G k) 2 :=
    homologyMap k (mulHom G) 2 - homologyMap k (MonoidHom.fst G G) 2 - homologyMap k (MonoidHom.snd G G) 2
  have hL : W.mkQ ∘ₗ L = 0 := cross_ext k fun p q hpq a b => by
    rw [LinearMap.zero_apply, LinearMap.comp_apply]
    refine (Submodule.Quotient.mk_eq_zero W).2 ?_
    have e₁ : MonoidHom.fst G G = (mulHom G).comp ((MonoidHom.id G).prodMap 1) :=
      MonoidHom.ext fun x => (mul_one x.1).symm
    have e₂ : MonoidHom.snd G G = (mulHom G).comp ((1 : G →* G).prodMap (MonoidHom.id G)) :=
      MonoidHom.ext fun x => (one_mul x.2).symm
    rw [LinearMap.sub_apply, LinearMap.sub_apply, e₁, e₂, homologyMap_comp, homologyMap_comp, homologyMap_cross,
      homologyMap_cross, homologyMap_id', homologyMap_id']
    rcases Nat.eq_zero_or_pos p with rfl | hp
    · rw [homologyMap_zero_end, h0 q (by omega), tmul_zero, map_zero, map_zero, sub_zero, sub_self]
      exact W.zero_mem
    · rcases Nat.eq_zero_or_pos q with rfl | hq
      · rw [homologyMap_zero_end, h0 p (by omega), zero_tmul, map_zero, map_zero, sub_self, sub_zero]
        exact W.zero_mem
      · obtain rfl : p = 1 := by omega
        obtain rfl : q = 1 := by omega
        rw [h0 1 one_ne_zero, h0 1 one_ne_zero, tmul_zero, zero_tmul, map_zero, map_zero, sub_zero, sub_zero]
        exact h₁ a b
  have h2 := LinearMap.congr_fun hL (homologyMap k ((MonoidHom.id G).prod (MonoidHom.id G)) 2 w)
  replace h2 := (Submodule.Quotient.mk_eq_zero W).1 h2
  rw [LinearMap.sub_apply, LinearMap.sub_apply, ← homologyMap_comp, ← homologyMap_comp, ← homologyMap_comp,
    MonoidHom.fst_comp_prod, MonoidHom.snd_comp_prod, homologyMap_id',
    show (mulHom G).comp ((MonoidHom.id G).prod (MonoidHom.id G)) = powMonoidHom 2 from
      MonoidHom.ext fun x => (pow_two x).symm, homologyMap_pow] at h2
  have hu := (IsUnit.mk0 (2 : ℚ) two_ne_zero).map (algebraMap ℚ k)
  rw [map_ofNat] at hu
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  have e : ((2 : ℕ) : k) ^ 2 • w - w - w = (2 : k) • w := by
    rw [Nat.cast_ofNat, show (2 : k) ^ 2 = 2 + 1 + 1 by norm_num, add_smul, add_smul, one_smul]
    abel
  rw [e] at h2
  have := W.smul_mem c h2
  rwa [smul_smul, hc, one_smul] at this

/-- The product with an element of finite order is zero over a `ℚ`-algebra. -/
theorem pair_eq_zero_of_pow [Algebra ℚ k] {a : Additive G} {n : ℕ} (hn : n ≠ 0) (ha : n • a = 0) (b : Additive G) :
    pair k a b = 0 := by
  have h : (n : k) • pair k a b = 0 := by
    rw [Nat.cast_smul_eq_nsmul, ← AddMonoidHom.nsmul_apply, ← map_nsmul, ha, map_zero, AddMonoidHom.zero_apply]
  have hu := (IsUnit.mk0 (n : ℚ) (Nat.cast_ne_zero.2 hn)).map (algebraMap ℚ k)
  rw [map_natCast] at hu
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  rw [← one_smul k (pair k a b), ← hc, mul_smul, h, smul_zero]

end

end AbelianHomology
