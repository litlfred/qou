import MathlibExt.AlternatingConfigurations
import MathlibExt.AlternatingCoordinates

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Homology classes supported on a configuration

Let `X` be a family of configurations for a group `G`, let `x` be a configuration of `n` points, and let
`f : K → G` be a homomorphism whose image fixes `x`. Then `1 ↦ x` gives a map
`X.classOf f x : H_q(K; k) → H_q(G; C_n)` to the homology with coefficients in the alternating chains.

* `AlternatingChains.Config.classOf_comp`, `classOf_smul`, `classOf_perm`, `bd_classOf`: the behaviour under a
  homomorphism to `K`, the action of `G`, a permutation of the points and the boundary.
* `AlternatingChains.Config.classOf_surjective`: if `G` acts transitively on the configurations of `n` points,
  `n!` is invertible and `f` is onto the homology of the stabiliser, then the map is surjective.
* `AlternatingChains.Config.classOf_eq_zero`: the map is zero if an element of `G` that commutes with the
  image of `f` acts on `x` by an odd permutation.
-/

open CategoryTheory groupHomology Finsupp KTheory

universe u

namespace AlternatingChains

namespace Config

variable (k : Type u) {G V : Type u} [CommRing k] [Group G] [MulAction G V] (X : Config G V)

noncomputable section

variable {K : Type u} [Group K] (f : K →* G) {n : ℕ} (q : ℕ)

variable {X} in
/-- The map `k → C_n`, `1 ↦ x`. -/
def classHom {x : Fin n → V} (hx : x ∈ X.S n) (h : ∀ s, f s • x = x) :
    Rep.trivial k K k ⟶ (Rep.resFunctor f).obj (X.C k n) :=
  Rep.ofHom ⟨LinearMap.toSpanSingleton k (X.chains k n) ⟨wedge k x, wedge_mem k hx⟩,
    fun s => (LinearMap.ext_ring (Subtype.ext (by
    change (1 : k) • wedge k x = rep k G V (f s) ((1 : k) • wedge k x)
    rw [one_smul, rep_wedge, h s])))⟩

variable {X} in
/-- The map from the homology of a group that fixes the configuration `x`. -/
def classOf {x : Fin n → V} (hx : x ∈ X.S n) (h : ∀ s, f s • x = x) :
    groupHomology (Rep.trivial k K k) q →ₗ[k] groupHomology (X.C k n) q :=
  (groupHomology.map f (classHom k f hx h) q).hom

variable {X}

/-- Two maps of coefficients along equal homomorphisms agree if they agree on `1`. -/
theorem map_congr {C : Rep k G} {f f' : K →* G} (hf : f = f')
    (φ : Rep.trivial k K k ⟶ (Rep.resFunctor f).obj C) (φ' : Rep.trivial k K k ⟶ (Rep.resFunctor f').obj C)
    (h : (φ.hom (1 : k) : C) = φ'.hom (1 : k)) :
    groupHomology.map f φ q = groupHomology.map f' φ' q := by
  subst hf
  refine congrArg (groupHomology.map f · q) ?_
  exact Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext_ring h))

theorem classOf_congr {f f' : K →* G} (hf : f = f') {x x' : Fin n → V} (hx' : x = x') (hx : x ∈ X.S n)
    (h : ∀ s, f s • x = x) (z) : classOf k f q hx h z =
      classOf k f' q (hx' ▸ hx) (by subst hf; subst hx'; exact h) z := by
  subst hf; subst hx'; rfl

/-- The class for a homomorphism to `K`. -/
theorem classOf_comp {K' : Type u} [Group K'] (u : K' →* K) {x : Fin n → V} (hx : x ∈ X.S n)
    (h : ∀ s, f s • x = x) (z : groupHomology (Rep.trivial k K' k) q) :
    classOf k f q hx h (homologyMap k u q z) = classOf k (f.comp u) q hx (fun s => h (u s)) z := by
  have e := groupHomology.map_comp (A := Rep.trivial k K' k) (B := Rep.trivial k K k) (C := X.C k n) u f
    (𝟙 _) (classHom k f hx h) q
  refine (congrArg (fun φ => φ.hom z) e).symm.trans ?_
  exact congrArg (fun φ => φ.hom z) (map_congr k (C := X.C k n) (f := f.comp u) q rfl _
    (classHom k (f.comp u) hx fun s => h (u s)) rfl)

/-- The class of a translate. -/
theorem classOf_smul [DecidableEq G] (g : G) {x : Fin n → V} (hx : x ∈ X.S n) (h : ∀ s, f s • x = x)
    (h' : ∀ s, ((MulAut.conj g).toMonoidHom.comp f) s • g • x = g • x) (z) :
    classOf k ((MulAut.conj g).toMonoidHom.comp f) q (X.smul_mem g hx) h' z = classOf k f q hx h z := by
  refine Eq.trans ?_ (map_conj (X.C k n) g q (classOf k f q hx h z))
  have e := groupHomology.map_comp (A := Rep.trivial k K k) (B := X.C k n) (C := X.C k n) f
    (MulAut.conj g).toMonoidHom (classHom k f hx h) (conjSelfHom (X.C k n) g) q
  refine Eq.trans ?_ (congrArg (fun φ => φ.hom z) e)
  refine congrArg (fun φ => φ.hom z) (map_congr k (C := X.C k n) q rfl _ _ ?_)
  refine Subtype.ext ?_
  change (1 : k) • wedge k (g • x) = rep k G V g ((1 : k) • wedge k x)
  rw [one_smul, one_smul, rep_wedge]

/-- The class of a configuration and of a translate by an element that commutes with the image of `f`. -/
theorem classOf_smul_of_commute [DecidableEq G] (g : G) (hg : ∀ s, g * f s = f s * g) {x : Fin n → V} (hx : x ∈ X.S n)
    (h : ∀ s, f s • x = x) (h' : ∀ s, f s • g • x = g • x) (z) :
    classOf k f q (X.smul_mem g hx) h' z = classOf k f q hx h z := by
  have e : (MulAut.conj g).toMonoidHom.comp f = f := MonoidHom.ext fun s => by
    change g * f s * g⁻¹ = f s
    rw [hg s, mul_inv_cancel_right]
  have h'' : ∀ s, ((MulAut.conj g).toMonoidHom.comp f) s • g • x = g • x := by rw [e]; exact h'
  exact (classOf_congr k q e rfl _ h'' z).symm.trans (classOf_smul k f q g hx h h'' z)

theorem map_neg' {C : Rep k G} (φ : Rep.trivial k K k ⟶ (Rep.resFunctor f).obj C) :
    groupHomology.map f (-φ) q = -groupHomology.map f φ q := by
  have h := map_smul_right f (-1 : k) φ q
  rwa [neg_smul, neg_smul, one_smul, one_smul] at h

/-- The class for a permutation of the points. -/
theorem classOf_perm (σ : Equiv.Perm (Fin n)) {x : Fin n → V} (hx : x ∈ X.S n) (h : ∀ s, f s • x = x)
    (h' : ∀ s, f s • (x ∘ σ) = x ∘ σ) (z) :
    classOf k f q (X.perm_mem σ hx) h' z = Equiv.Perm.sign σ • classOf k f q hx h z := by
  have e : classHom k f (X.perm_mem σ hx) h' = Equiv.Perm.sign σ • classHom k f hx h := by
    refine Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext_ring (Subtype.ext ?_)))
    change (1 : k) • wedge k (x ∘ σ) = _
    rw [wedge_perm]
    rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with hs | hs <;> rw [hs]
    · rw [one_smul, one_smul, one_smul]; exact (one_smul k (wedge k x)).symm
    · rw [Units.neg_smul, one_smul, one_smul, Units.neg_smul, one_smul]
      exact congrArg Neg.neg (one_smul k (wedge k x)).symm
  unfold classOf
  rw [e]
  rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with hs | hs <;> rw [hs]
  · rw [one_smul, one_smul]
  · rw [Units.neg_smul, one_smul, Units.neg_smul, one_smul, map_neg']; rfl

/-- **Classes that commute with an odd permutation of the configuration are zero.** -/
theorem classOf_eq_zero [DecidableEq G] (h2 : IsUnit (2 : k)) {x : Fin n → V} (hx : x ∈ X.S n) (h : ∀ s, f s • x = x)
    (g : G) (σ : Equiv.Perm (Fin n)) (hσ : Equiv.Perm.sign σ = -1) (hg : g • x = x ∘ σ)
    (hc : ∀ s, g * f s = f s * g) (z) : classOf k f q hx h z = 0 := by
  have h' : ∀ s, f s • g • x = g • x := fun s => by rw [← mul_smul, ← hc s, mul_smul, h s]
  have e₁ := classOf_smul_of_commute k f q g hc hx h h' z
  have h'' : ∀ s, f s • (x ∘ σ) = x ∘ σ := hg ▸ h'
  have e₂ := classOf_perm k f q σ hx h h'' z
  rw [classOf_congr k q rfl hg _ h' z] at e₁
  have e₃ : -classOf k f q hx h z = classOf k f q hx h z := by
    refine Eq.trans ?_ (e₂.symm.trans e₁)
    rw [hσ, Units.neg_smul, one_smul]
  obtain ⟨c, hc⟩ := h2.exists_left_inv
  have e₄ : (2 : k) • classOf k f q hx h z = 0 := by
    rw [two_smul]
    nth_rw 1 [← e₃]
    exact neg_add_cancel _
  rw [← one_smul k (classOf k f q hx h z), ← hc, mul_smul, e₄, smul_zero]

theorem map_sum' {C : Rep k G} {ι : Type*} (s : Finset ι)
    (φ : ι → (Rep.trivial k K k ⟶ (Rep.resFunctor f).obj C)) :
    groupHomology.map f (∑ i ∈ s, φ i) q = ∑ i ∈ s, groupHomology.map f (φ i) q := by
  let F : (Rep.trivial k K k ⟶ (Rep.resFunctor f).obj C) →+ (groupHomology (Rep.trivial k K k) q ⟶ groupHomology C q) :=
    AddMonoidHom.mk' (groupHomology.map f · q) fun a b => map_add_right f a b q
  exact map_sum F φ s

/-- The boundary of the class of a configuration. -/
theorem bd_classOf {x : Fin (n + 1) → V} (hx : x ∈ X.S (n + 1)) (h : ∀ s, f s • x = x)
    (h' : ∀ (i : Fin (n + 1)) (s), f s • (x ∘ i.succAbove) = x ∘ i.succAbove) (z) :
    hmap (X.toZ k n ≫ X.incl k n) q (classOf k f q hx h z) =
      ∑ i : Fin (n + 1), (-1 : k) ^ (i : ℕ) • classOf k f q (X.face_mem i hx) (h' i) z := by
  have e := groupHomology.map_comp (A := Rep.trivial k K k) (B := X.C k (n + 1)) (C := X.C k n) f
    (MonoidHom.id G) (classHom k f hx h) (X.toZ k n ≫ X.incl k n) q
  refine (congrArg (fun φ => φ.hom z) e).symm.trans ?_
  have e₂ : groupHomology.map f (∑ i : Fin (n + 1), (-1 : k) ^ (i : ℕ) • classHom k f (X.face_mem i hx) (h' i)) q =
      ∑ i : Fin (n + 1), (-1 : k) ^ (i : ℕ) • groupHomology.map f (classHom k f (X.face_mem i hx) (h' i)) q :=
    (map_sum' k f q _ _).trans (Finset.sum_congr rfl fun i _ => map_smul_right f _ _ q)
  have e₃ : ((∑ i : Fin (n + 1), (-1 : k) ^ (i : ℕ) •
      groupHomology.map f (classHom k f (X.face_mem i hx) (h' i)) q).hom) z =
      ∑ i : Fin (n + 1), (-1 : k) ^ (i : ℕ) • classOf k f q (X.face_mem i hx) (h' i) z := by
    rw [ModuleCat.hom_sum, LinearMap.sum_apply]
    rfl
  refine Eq.trans (congrArg (fun φ => φ.hom z) ((map_congr k (C := X.C k n) q rfl _ _ ?_).trans e₂)) e₃
  let F : (Rep.trivial k K k ⟶ (Rep.resFunctor f).obj (X.C k n)) →+ X.chains k n :=
    AddMonoidHom.mk' (fun φ => φ.hom (1 : k)) fun a b => rfl
  refine Eq.trans ?_ (map_sum F _ _).symm
  refine Subtype.ext ?_
  rw [Submodule.coe_sum]
  refine (congrArg (bd k) (one_smul k (wedge k x))).trans ((bd_wedge k x).trans (Finset.sum_congr rfl fun i _ => ?_))
  exact congrArg (_ • ·) (one_smul k _).symm

/-- **The homology of the stabiliser of a configuration maps onto `H_q(G; C_n)`**, if `G` acts transitively. -/
theorem classOf_surjective [DecidableEq G] (hn : IsUnit (n.factorial : k)) {x : Fin n → V} (hx : x ∈ X.S n)
    (h : ∀ s, f s • x = x) (ht : ∀ y ∈ X.S n, ∃ g : G, g • x = y)
    (hf : ∀ (H : Subgroup G) (hH : ∀ s, f s ∈ H), (∀ g, g ∈ H ↔ g • x = x) →
      Function.Surjective (homologyMap k (f.codRestrict H hH) q)) :
    Function.Surjective (classOf k f q hx h) := fun y => by
  let H := MulAction.stabilizer G x
  obtain ⟨z, rfl⟩ := orbitMap_surjective k hn hx H (fun g => Iff.rfl) ht q y
  obtain ⟨w, rfl⟩ := hf H h (fun g => Iff.rfl) z
  exact ⟨w, (classOf_comp k H.subtype q (f.codRestrict H h) hx (fun s => s.2) w).symm⟩

end

end Config

end AlternatingChains
