import Mathlib.GroupTheory.FiniteAbelian.Basic
import MathlibExt.FreeGroupHomology
import MathlibExt.GroupHomologyDirectedUnion
import MathlibExt.GroupHomologyTransfer
import MathlibExt.GroupKunneth
import MathlibExt.RationalKGroup

/-!
# Power maps on the homology of an abelian group

Let `G` be an abelian group and `k` a commutative semisimple ring that contains `ℚ`. The map
`g ↦ g ^ t` acts on `H_q(G; k)` as multiplication by `t ^ q` (`KTheory.homologyMap_pow`).

Both sides are compatible with products, by the Künneth theorem, and with directed unions. So the
statement follows from the cases of the infinite cyclic group and of a finite group.

For any commutative ring `k`, the map `g ↦ g ^ t` multiplies a primitive class by `t`
(`KTheory.homologyMap_pow_of_primitive`).
-/

open CategoryTheory groupHomology TensorProduct

namespace KTheory

universe u

variable (k : Type u) [CommRing k]

section General

variable {G H : Type u} [Group G] [Group H]

theorem homologyMap_id' (n : ℕ) (x : groupHomology (Rep.trivial k G k) n) :
    homologyMap k (MonoidHom.id G) n x = x :=
  congrArg (fun φ => ModuleCat.Hom.hom φ x) (groupHomology.map_id (A := Rep.trivial k G k) (n := n))

/-- An endomorphism of the group is the identity on `H_0`. -/
theorem homologyMap_zero_end (f : G →* G) (x : groupHomology (Rep.trivial k G k) 0) :
    homologyMap k f 0 x = x := by
  induction x using groupHomology_induction_on with
  | h z =>
  refine (π_map_apply (A := Rep.trivial k G k) (B := Rep.trivial k G k) f
    (𝟙 (Rep.trivial k G k)) 0 z).trans (congrArg _ (iCycles_injective _ 0 ?_))
  refine (congrArg (fun φ => ModuleCat.Hom.hom φ z) (HomologicalComplex.cyclesMap_i
    (chainsMap (A := Rep.trivial k G k) (B := Rep.trivial k G k) f (𝟙 _)) 0)).trans ?_
  change ((chainsMap (A := Rep.trivial k G k) (B := Rep.trivial k G k) f (𝟙 _)).f 0).hom
    (iCycles _ 0 z) = iCycles _ 0 z
  generalize iCycles (Rep.trivial k G k) 0 z = c
  induction c using Finsupp.induction_linear with
  | zero => exact map_zero _
  | add a b ha hb => rw [map_add, ha, hb]
  | single a r =>
    refine (chainsMap_f_single (A := Rep.trivial k G k) (B := Rep.trivial k G k) f (𝟙 _) 0
      a r).trans ?_
    exact congrArg (fun b => Finsupp.single b r) (Subsingleton.elim _ _)

end General

section Comm

variable {G H : Type u} [CommGroup G] [CommGroup H]

/-- On a primitive class the map induced by a product of homomorphisms is the sum. -/
theorem homologyMap_mul_of_primitive (f g : G →* H) {n : ℕ}
    {x : groupHomology (Rep.trivial k G k) n} (hx : x ∈ primitiveHomology k G n) :
    homologyMap k (f * g) n x = homologyMap k f n x + homologyMap k g n x := by
  have e : f * g = (f.coprod g).comp ((MonoidHom.id G).prod (MonoidHom.id G)) := by ext; rfl
  rw [e, homologyMap_comp, (mem_primitiveHomology k).1 hx, map_add, ← homologyMap_comp,
    ← homologyMap_comp, MonoidHom.coprod_comp_inl, MonoidHom.coprod_comp_inr]

/-- The map `g ↦ g ^ t` multiplies a primitive class by `t`. -/
theorem homologyMap_pow_of_primitive (t : ℕ) {n : ℕ}
    {x : groupHomology (Rep.trivial k G k) n} (hx : x ∈ primitiveHomology k G n) :
    homologyMap k (powMonoidHom t : G →* G) n x = (t : k) • x := by
  induction t with
  | zero =>
    have e : (powMonoidHom 0 : G →* G) = 1 := by ext; simp
    have h := homologyMap_mul_of_primitive k (1 : G →* G) 1 hx
    rw [one_mul, left_eq_add] at h
    rw [e, h, Nat.cast_zero, zero_smul]
  | succ t ih =>
    have e : (powMonoidHom (t + 1) : G →* G) = powMonoidHom t * MonoidHom.id G := by
      ext g; simp [pow_succ]
    rw [e, homologyMap_mul_of_primitive k _ _ hx, ih, homologyMap_id', Nat.cast_succ, add_smul,
      one_smul]

variable (G) in
/-- The map `g ↦ g ^ t` acts on the homology of degree `q` as `t ^ q`. -/
def PowerLaw : Prop := ∀ (t q : ℕ) (x : groupHomology (Rep.trivial k G k) q),
  homologyMap k (powMonoidHom t : G →* G) q x = (t : k) ^ q • x

variable {k}

/-- The power law for a class that comes from a group with the power law. -/
theorem PowerLaw.map (h : PowerLaw k G) (f : G →* H) (t q : ℕ)
    (x : groupHomology (Rep.trivial k G k) q) :
    homologyMap k (powMonoidHom t : H →* H) q (homologyMap k f q x) =
      (t : k) ^ q • homologyMap k f q x := by
  have e : (powMonoidHom t : H →* H).comp f = f.comp (powMonoidHom t) := by ext; simp
  rw [← homologyMap_comp, e, homologyMap_comp, h, map_smul]

theorem PowerLaw.of_section (h : PowerLaw k G) (f : G →* H) (s : H →* G)
    (hs : f.comp s = MonoidHom.id H) : PowerLaw k H := fun t q x => by
  have := h.map f t q (homologyMap k s q x)
  rwa [← homologyMap_comp k s f, hs, homologyMap_id'] at this

/-- The power law holds when the homology vanishes in degrees `≥ 2`. -/
theorem PowerLaw.of_subsingleton
    (h : ∀ n, Subsingleton (groupHomology (Rep.trivial k G k) (n + 2))) : PowerLaw k G
  | t, 0, x => by rw [homologyMap_zero_end, pow_zero, one_smul]
  | t, 1, x => by
    rw [pow_one]
    exact homologyMap_pow_of_primitive k t (by rw [primitiveHomology_one]; trivial)
  | t, n + 2, x => (h n).elim _ _

theorem PowerLaw.prod [SSet.SplitChains k] (hG : PowerLaw k G) (hH : PowerLaw k H) :
    PowerLaw k (G × H) := by
  intro t n x
  obtain ⟨y, rfl⟩ := (kunneth_bijective (k := k) (G := G) (H := H) n).2 x
  rw [kunneth_apply, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun pq _ => ?_
  have e : (powMonoidHom t : G × H →* G × H) = (powMonoidHom t).prodMap (powMonoidHom t) := rfl
  rw [e]
  refine (cross_naturality (k := k) (powMonoidHom t : G →* G) (powMonoidHom t : H →* H)
    (ChainTensor.sum_eq pq) (y pq)).symm.trans ?_
  rw [← map_smul]
  congr 1
  generalize y pq = z
  induction z with
  | zero => rw [map_zero, smul_zero]
  | add a b ha hb => rw [map_add, ha, hb, smul_add]
  | tmul a b =>
    rw [TensorProduct.map_tmul]
    refine (congrArg₂ (· ⊗ₜ[k] ·) (hG t _ a) (hH t _ b)).trans ?_
    rw [TensorProduct.smul_tmul_smul, ← pow_add, ChainTensor.sum_eq pq]

/-- The infinite cyclic group. -/
theorem powerLaw_int : PowerLaw k (ULift.{u} (Multiplicative ℤ)) := by
  let f : FreeGroup PUnit.{u + 1} →* ULift.{u} (Multiplicative ℤ) :=
    FreeGroup.lift fun _ => ⟨Multiplicative.ofAdd 1⟩
  let s : ULift.{u} (Multiplicative ℤ) →* FreeGroup PUnit.{u + 1} :=
    (zpowersHom _ (FreeGroup.of PUnit.unit)).comp MulEquiv.ulift.toMonoidHom
  have hs : f.comp s = MonoidHom.id _ := by
    refine MonoidHom.ext fun ⟨x⟩ => ?_
    change f (FreeGroup.of PUnit.unit ^ Multiplicative.toAdd x) = _
    rw [map_zpow, FreeGroup.lift_apply_of]
    refine ULift.ext _ _ ?_
    change Multiplicative.ofAdd (1 : ℤ) ^ Multiplicative.toAdd x = x
    rw [← ofAdd_zsmul, zsmul_one, Int.cast_id, ofAdd_toAdd]
  refine PowerLaw.of_subsingleton fun n => ⟨fun x y => ?_⟩
  have h : ∀ x, x = homologyMap k f (n + 2) (homologyMap k s _ x) := by
    intro x
    rw [← homologyMap_comp, hs, homologyMap_id']
  have := ModuleCat.subsingleton_of_isZero
    (isZero_freeGroup (k := k) (Rep.trivial k (FreeGroup PUnit.{u + 1}) k) n)
  rw [h x, h y, Subsingleton.elim (homologyMap k s _ x)]

theorem powerLaw_finite [Algebra ℚ k] [Finite G] : PowerLaw k G := by
  obtain ⟨_, ⟨e⟩⟩ := Finite.exists_equiv_fin G
  have : DecidableEq G := e.decidableEq
  exact PowerLaw.of_subsingleton fun n => subsingleton_of_isUnit_card _ (by
    have := (IsUnit.mk0 (Nat.card G : ℚ) (Nat.cast_ne_zero.2 Nat.card_pos.ne')).map (algebraMap ℚ k)
    rwa [map_natCast] at this) (n + 1)

theorem powerLaw_pi [Algebra ℚ k] [SSet.SplitChains k] (hG : PowerLaw k G) :
    ∀ n : ℕ, PowerLaw k (Fin n → G)
  | 0 => powerLaw_finite
  | n + 1 => (hG.prod (powerLaw_pi hG n)).of_section
      { toFun := fun p => Fin.cons p.1 p.2
        map_one' := by ext i; induction i using Fin.cases <;> rfl
        map_mul' := fun p q => by ext i; induction i using Fin.cases <;> rfl }
      ((Pi.evalMonoidHom _ 0).prod (Pi.monoidHom fun i => Pi.evalMonoidHom _ i.succ))
      (MonoidHom.ext fun g => funext fun i => by induction i using Fin.cases <;> rfl)

theorem powerLaw_fg [Algebra ℚ k] [SSet.SplitChains k] [Group.FG G] : PowerLaw k G := by
  obtain ⟨n, ι, _, p, hp, a, ⟨e⟩⟩ := AddCommGroup.equiv_free_prod_directSum_zmod (Additive G)
  have fin : Finite (DirectSum ι fun i => ZMod (p i ^ a i)) := by
    have : ∀ i, NeZero (p i ^ a i) := fun i => ⟨pow_ne_zero _ (hp i).ne_zero⟩
    exact Finite.of_equiv _ (DirectSum.addEquivProd fun i => ZMod (p i ^ a i)).symm.toEquiv
  let T := ULift.{u} (Multiplicative (DirectSum ι fun i => ZMod (p i ^ a i)))
  have : Finite T := Finite.of_equiv _ (Equiv.ulift.trans Multiplicative.toAdd).symm
  let F := Fin n → ULift.{u} (Multiplicative ℤ)
  let e₀ : F × T ≃ (Fin n →₀ ℤ) × DirectSum ι fun i => ZMod (p i ^ a i) :=
    ((Equiv.piCongrRight fun _ => Equiv.ulift.trans Multiplicative.toAdd).trans
      Finsupp.equivFunOnFinite.symm).prodCongr (Equiv.ulift.trans Multiplicative.toAdd)
  have he₀ : ∀ x y, e₀ (x * y) = e₀ x + e₀ y := fun x y => Prod.ext (Finsupp.ext fun _ => rfl) rfl
  let e₁ : F × T ≃ G := e₀.trans (e.symm.toEquiv.trans Additive.toMul)
  have he₁ : ∀ x y, e₁ (x * y) = e₁ x * e₁ y := fun x y =>
    congrArg Additive.toMul ((congrArg e.symm (he₀ x y)).trans (e.symm.map_add _ _))
  let e₂ : F × T ≃* G := MulEquiv.mk e₁ he₁
  exact ((powerLaw_pi powerLaw_int n).prod powerLaw_finite).of_section e₂.toMonoidHom
    e₂.symm.toMonoidHom (by ext x; exact e₂.apply_symm_apply x)

variable (k) in
/-- **Power maps in the homology of an abelian group.** If `k` is a commutative semisimple ring that
contains `ℚ`, the map `g ↦ g ^ t` of an abelian group acts on `H_q(G; k)` as `t ^ q`. -/
theorem homologyMap_pow [Algebra ℚ k] [SSet.SplitChains k] (t q : ℕ)
    (x : groupHomology (Rep.trivial k G k) q) :
    homologyMap k (powMonoidHom t : G →* G) q x = (t : k) ^ q • x := by
  let S : {S : Subgroup G // S.FG} → Subgroup G := Subtype.val
  have hS : Directed (· ≤ ·) S := fun a b => ⟨⟨a.1 ⊔ b.1, a.2.sup b.2⟩, le_sup_left, le_sup_right⟩
  have hG : ⨆ i, S i = ⊤ := eq_top_iff.2 fun g _ => by
    refine Subgroup.mem_iSup_of_mem (S := S) ⟨Subgroup.zpowers g, ?_⟩ (Subgroup.mem_zpowers g)
    exact ⟨{g}, by rw [Finset.coe_singleton, Subgroup.zpowers_eq_closure]⟩
  have : Nonempty {S : Subgroup G // S.FG} := ⟨⟨⊥, ⟨∅, by simp⟩⟩⟩
  obtain ⟨i, y, rfl⟩ := exists_corestrict_eq hS hG (Rep.trivial k G k) q x
  have : Group.FG (S i) := (Group.fg_iff_subgroup_fg _).2 i.2
  exact (powerLaw_fg (k := k) (G := S i)).map (S i).subtype t q y

end Comm

end KTheory
