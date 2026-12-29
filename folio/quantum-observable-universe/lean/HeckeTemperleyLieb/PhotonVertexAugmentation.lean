import Mathlib.GroupTheory.Commutator.Basic
import QOU.MassTheory.Backing.PhotonVertexLieInvisible
import HeckeTemperleyLieb.MalcevQuillenAndJucysMurphyDeformation

/-!
# The photon vertex in the group ring of the braid group: every item

`prop:photon-vertex-lie-invisible`. If `g` lies in the term `γ_{n+1}` of the lower central series of a
group, then `g - 1` lies in the power `I^{n+1}` of the augmentation ideal, over every commutative ring.
For the braid group on three strands all terms from `γ₂` on are the kernel of the writhe, so the vertex
`σ₀σ₁⁻¹` is `1` modulo every power of `I`.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.PhotonVertexAugmentation

open HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy QOU.MathlibExt.Braid
open QOU.MassTheory.Backing.PhotonVertexLieInvisible Subgroup
open scoped commutatorElement

/-- `lowerCentralSeries G n`: the lower central series of `G` (Mathlib 4.35 spells it
`(⊤ : Subgroup G).lowerCentralSeries n`; this keeps the earlier spelling). -/
local macro "lowerCentralSeries " G:term:max n:term:max : term =>
  `(Subgroup.lowerCentralSeries (⊤ : Subgroup $G) $n)

universe u v

/-- The elements that are `1` modulo a two-sided ideal form a subgroup. -/
def congruence (R : Type u) [CommRing R] (G : Type v) [Group G] (J : Ideal (MonoidAlgebra R G))
    [J.IsTwoSided] : Subgroup G where
  carrier := {g | MonoidAlgebra.of R G g - 1 ∈ J}
  one_mem' := by rw [Set.mem_setOf_eq, map_one, sub_self]; exact J.zero_mem
  mul_mem' {g h} hg hh := by
    have e : MonoidAlgebra.of R G (g * h) - 1
        = (MonoidAlgebra.of R G g - 1) * MonoidAlgebra.of R G h + (MonoidAlgebra.of R G h - 1) := by
      rw [map_mul]; noncomm_ring
    rw [Set.mem_setOf_eq, e]
    exact J.add_mem (J.mul_mem_right _ hg) hh
  inv_mem' {g} hg := by
    have e : MonoidAlgebra.of R G g⁻¹ - 1
        = -(MonoidAlgebra.of R G g⁻¹ * (MonoidAlgebra.of R G g - 1)) := by
      rw [mul_sub, ← map_mul, inv_mul_cancel, map_one]; noncomm_ring
    rw [Set.mem_setOf_eq, e]
    exact J.neg_mem (J.mul_mem_left _ hg)

/-- **Dimension subgroups.** An element of `γ_{n+1}` is `1` modulo `I^{n+1}`. -/
theorem of_sub_one_mem_pow (R : Type u) [CommRing R] {G : Type v} [Group G] (n : ℕ) :
    ∀ g ∈ lowerCentralSeries G n, MonoidAlgebra.of R G g - 1 ∈ augIdeal R G ^ (n + 1) := by
  haveI : (augIdeal R G).IsTwoSided := inferInstanceAs (RingHom.ker _).IsTwoSided
  induction n with
  | zero =>
    intro g _
    rw [zero_add, Submodule.pow_one]
    exact of_sub_one_mem_augIdeal R G g
  | succ n ih =>
    have h : lowerCentralSeries G (n + 1) ≤ congruence R G (augIdeal R G ^ (n + 1 + 1)) := by
      rw [Subgroup.lowerCentralSeries_succ, Subgroup.commutator_def, Subgroup.closure_le]
      rintro _ ⟨g, hg, h, -, rfl⟩
      have h1 := ih g hg
      have h2 := of_sub_one_mem_augIdeal R G h
      have e : MonoidAlgebra.of R G (g * h * g⁻¹ * h⁻¹) - 1
          = ((MonoidAlgebra.of R G g - 1) * (MonoidAlgebra.of R G h - 1)
              - (MonoidAlgebra.of R G h - 1) * (MonoidAlgebra.of R G g - 1))
            * MonoidAlgebra.of R G (g⁻¹ * h⁻¹) := by
        have e1 : MonoidAlgebra.of R G (g * h * g⁻¹ * h⁻¹)
            = MonoidAlgebra.of R G (g * h) * MonoidAlgebra.of R G (g⁻¹ * h⁻¹) := by
          rw [← map_mul]; simp only [mul_assoc]
        have e2 : (1 : MonoidAlgebra R G)
            = MonoidAlgebra.of R G (h * g) * MonoidAlgebra.of R G (g⁻¹ * h⁻¹) := by
          rw [← map_mul, ← map_one (MonoidAlgebra.of R G)]
          congr 1
          group
        rw [e1]
        nth_rewrite 1 [e2]
        rw [map_mul _ g h, map_mul _ h g]
        noncomm_ring
      show _ ∈ augIdeal R G ^ (n + 1 + 1)
      rw [commutatorElement_def, e]
      refine Ideal.mul_mem_right _ _ (Ideal.sub_mem _ ?_ ?_)
      · rw [Submodule.pow_succ]; exact Ideal.mul_mem_mul h1 h2
      · rw [Ideal.IsTwoSided.pow_succ]; exact Ideal.mul_mem_mul h2 h1
    exact fun g hg => h hg

/-- For three strands every term of the lower central series from `γ₂` on is the kernel of the writhe. -/
theorem lcs_eq_ker_writhe (n : ℕ) :
    lowerCentralSeries (BraidGroup 2) (n + 1) = (exponentSum 2).ker := by
  have hstep : ∀ n, lowerCentralSeries (BraidGroup 2) (n + 1) = lowerCentralSeries (BraidGroup 2) 1 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      show ⁅lowerCentralSeries (BraidGroup 2) (n + 1), ⊤⁆ = _
      rw [ih]
      exact (lcs_one_eq_two_of_braid braid3_rel braid3_closure).symm
  rw [hstep]
  refine le_antisymm ?_ fun g hg => ?_
  · rw [Subgroup.top_lowerCentralSeries_one]
    exact Abelianization.commutator_subset_ker _
  · set N := lowerCentralSeries (BraidGroup 2) 1
    have h01 : (QuotientGroup.mk' N) (σ 0) = QuotientGroup.mk' N (σ 1) := by
      have hr := congrArg (QuotientGroup.mk' N) braid3_rel
      have hc : Commute (QuotientGroup.mk' N (σ 0)) (QuotientGroup.mk' N (σ 1)) := by
        rw [← commutatorElement_eq_one_iff_commute, ← map_commutatorElement, QuotientGroup.mk'_apply,
          QuotientGroup.eq_one_iff]
        show _ ∈ lowerCentralSeries (BraidGroup 2) 1
        rw [Subgroup.top_lowerCentralSeries_one, commutator_def]
        exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
      simp only [map_mul] at hr
      rw [hc.eq, mul_assoc, mul_assoc] at hr
      exact mul_left_cancel (mul_left_cancel hr)
    have hhom : QuotientGroup.mk' N
        = (zpowersHom (BraidGroup 2 ⧸ N) (QuotientGroup.mk' N (σ 0))).comp (exponentSum 2) := by
      apply presentedGroup_hom_ext
      intro i
      show QuotientGroup.mk' N (σ i) = zpowersHom _ _ (exponentSum 2 (σ i))
      rw [exponentSum_σ, zpowersHom_apply, toAdd_ofAdd, zpow_one]
      fin_cases i
      · rfl
      · exact h01.symm
    have h1 := DFunLike.congr_fun hhom g
    rw [MonoidHom.comp_apply, MonoidHom.mem_ker.1 hg, map_one, QuotientGroup.mk'_apply,
      QuotientGroup.eq_one_iff] at h1
    exact h1

/-- **`prop:photon-vertex-lie-invisible`, every item.** (1) If `aba = bab` and the commutator of `a` and
`b` commutes with `b`, then `a = b`; every homomorphism from the braid group on three strands to a
group of class at most two sends the vertex to `1`; and `γ₂ = γ₃`. (2) All terms from `γ₂` on are the
kernel of the writhe, which maps onto `ℤ`; so a homomorphism `f` to a nilpotent group is
`f(g) = f(σ₀)^w(g)`, with `w` the writhe. (3) Over every commutative ring `V - 1` lies in every power
of the augmentation ideal `I`. So in every ring in which the images of the powers of `I` lie in left
ideals with intersection zero, for instance the `I`-adic completion, the vertex becomes `1` and the photon
`1 + φ₀₁ + φ₀σ₀ + φ₁σ₁`. (4) Modulo `I²` the photon is `1 + φ₀ + φ₁ + φ₀₁ + (φ₀ + φ₁)(σ₀ - 1)`. -/
theorem photon_vertex_lie_invisible_every_item :
    ((∀ {K : Type} [Group K] {a b : K}, a * b * a = b * a * b → Commute ⁅a, b⁆ b → a = b) ∧
      (∀ {H : Type} [Group H] (f : BraidGroup 2 →* H), lowerCentralSeries H 2 = ⊥ →
        f (σ 0 * (σ 1)⁻¹) = 1) ∧
      lowerCentralSeries (BraidGroup 2) 1 = lowerCentralSeries (BraidGroup 2) 2) ∧
    ((∀ n : ℕ, lowerCentralSeries (BraidGroup 2) (n + 1) = (exponentSum 2).ker) ∧
      Function.Surjective (exponentSum 2) ∧
      ∀ {H : Type} [Group H] [Group.IsNilpotent H] (f : BraidGroup 2 →* H) (g : BraidGroup 2),
        f g = f (σ 0) ^ Multiplicative.toAdd (exponentSum 2 g)) ∧
    ∀ {R : Type u} [CommRing R] (a b c : R),
      let s : Fin 2 → MonoidAlgebra R (BraidGroup 2) := fun i => MonoidAlgebra.of R _ (σ i)
      let V : MonoidAlgebra R (BraidGroup 2) := MonoidAlgebra.of R _ (σ 0 * (σ 1)⁻¹)
      (∀ k : ℕ, V - 1 ∈ augIdeal R (BraidGroup 2) ^ k) ∧
      (∀ {S : Type v} [Ring S] (f : MonoidAlgebra R (BraidGroup 2) →+* S) (J : ℕ → Ideal S),
        (∀ k, ∀ x ∈ augIdeal R (BraidGroup 2) ^ k, f x ∈ J k) → (⨅ k, J k) = ⊥ →
          f V = 1 ∧ f (1 + a • s 0 + b • s 1 + c • V) = f (1 + c • 1 + a • s 0 + b • s 1)) ∧
      1 + a • s 0 + b • s 1 + c • V - ((1 + a + b + c) • 1 + (a + b) • (s 0 - 1))
        ∈ augIdeal R (BraidGroup 2) ^ 2 := by
  refine ⟨photon_vertex_lie_invisible, ⟨lcs_eq_ker_writhe, fun z => ⟨σ 0 ^ Multiplicative.toAdd z, ?_⟩,
      fun {H} _ _ f g => ?_⟩,
    fun {R} _ a b c => ?_⟩
  · rw [map_zpow, exponentSum_σ, ← ofAdd_zsmul, smul_eq_mul, mul_one, ofAdd_toAdd]
  · obtain ⟨n, hn⟩ := (nilpotent_iff_lowerCentralSeries (G := H)).1 inferInstance
    have hk : ∀ x ∈ (exponentSum 2).ker, f x = 1 := fun x hx => by
      rw [← lcs_eq_ker_writhe n] at hx
      have h1 : f x ∈ lowerCentralSeries H (n + 1) :=
        lowerCentralSeries.map f (n + 1) (Subgroup.mem_map_of_mem f hx)
      have h2 := lowerCentralSeries_antitone ⊤ (Nat.le_succ n) h1
      rwa [hn, Subgroup.mem_bot] at h2
    have h := hk (g * (σ 0 ^ Multiplicative.toAdd (exponentSum 2 g))⁻¹) (by
      rw [MonoidHom.mem_ker, map_mul, map_inv, map_zpow, exponentSum_σ, ← ofAdd_zsmul, smul_eq_mul, mul_one,
        ofAdd_toAdd, mul_inv_cancel])
    rw [map_mul, map_inv, map_zpow, mul_inv_eq_one] at h
    exact h
  · intro s V
    haveI : (augIdeal R (BraidGroup 2)).IsTwoSided := inferInstanceAs (RingHom.ker _).IsTwoSided
    have hV : ∀ k : ℕ, V - 1 ∈ augIdeal R (BraidGroup 2) ^ k := fun k => by
      have hg : σ (0 : Fin 2) * (σ 1)⁻¹ ∈ lowerCentralSeries (BraidGroup 2) (k + 1) := by
        rw [lcs_eq_ker_writhe, MonoidHom.mem_ker, map_mul, map_inv, exponentSum_σ, exponentSum_σ,
          mul_inv_cancel]
      exact Ideal.pow_le_pow_right (by omega) (of_sub_one_mem_pow R (k + 1) _ hg)
    refine ⟨hV, fun f J hJ hJ0 => ?_, ?_⟩
    · have h1 : f V = 1 := by
        have h : f (V - 1) ∈ (⨅ k, J k) := (Submodule.mem_iInf _).2 fun k => hJ k _ (hV k)
        rw [hJ0, Ideal.mem_bot, map_sub, map_one, sub_eq_zero] at h
        exact h
      refine ⟨h1, ?_⟩
      have h2 : ∀ (r : R) (x : MonoidAlgebra R (BraidGroup 2)), f (r • x) = f (algebraMap R _ r) * f x :=
        fun r x => by rw [Algebra.smul_def, map_mul]
      simp only [map_add, map_one, h2, h1]
      abel
    · have h0 := braid3_sigma0_sub_sigma1_mem_augSq (R := R)
      have e : 1 + a • s 0 + b • s 1 + c • V - ((1 + a + b + c) • 1 + (a + b) • (s 0 - 1))
          = c • (V - 1) - b • ((s 0 - 1) - (s 1 - 1)) := by
        module
      rw [e, Algebra.smul_def, Algebra.smul_def]
      exact Ideal.sub_mem _ (Ideal.mul_mem_left _ _ (hV 2)) (Ideal.mul_mem_left _ _ h0)

end HeckeTemperleyLieb.PhotonVertexAugmentation
