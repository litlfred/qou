import MathlibExt.RepExactSequence

/-!
# Change of the ring of coefficients in group homology

Let `k → k'` be commutative rings, let `A` be a representation of `G` over `k` and `B` one over `k'`, and let
`σ : A → B` be an additive map that commutes with the action of `G`. It induces a homomorphism
`H_n(G; A) → H_n(G; B)`.

* `groupHomology.coeffMap`: this homomorphism.
* `groupHomology.coeffMap_hmap`: it commutes with maps of representations.
* `groupHomology.coeffMap_δ`: it commutes with the connecting maps.
* `groupHomology.coeffMap_H0π`: its value in degree `0`.
-/

open CategoryTheory Finsupp

universe u

namespace groupHomology

noncomputable section

variable {k k' G : Type u} [CommRing k] [CommRing k'] [Group G]

section Map

variable {A : Rep k G} {B : Rep k' G} (σ : A →+ B)

/-- The map on chains. -/
def coeffChain (n : ℕ) : ((Fin n → G) →₀ A) →+ ((Fin n → G) →₀ B) := mapRange.addMonoidHom σ

theorem coeffChain_single (n : ℕ) (g : Fin n → G) (a : A) : coeffChain σ n (single g a) = single g (σ a) :=
  mapRange_single (hf := map_zero σ)

variable {σ} (hσ : ∀ g a, σ (A.ρ g a) = B.ρ g (σ a))

include hσ

theorem d_coeffChain' (n : ℕ) (z : (Fin (n + 1) → G) →₀ A) : inhomogeneousChains.d B n (coeffChain σ (n + 1) z) =
    coeffChain σ n (inhomogeneousChains.d A n z) := by
  refine DFunLike.congr_fun (f := (inhomogeneousChains.d B n).hom.toAddMonoidHom.comp (coeffChain σ (n + 1)))
    (g := (coeffChain σ n).comp (inhomogeneousChains.d A n).hom.toAddMonoidHom) (addHom_ext fun g a => ?_) z
  change inhomogeneousChains.d B n (coeffChain σ (n + 1) (single g a)) =
    coeffChain σ n (inhomogeneousChains.d A n (single g a))
  rw [coeffChain_single, inhomogeneousChains.d_single, inhomogeneousChains.d_single, map_add, map_sum,
    coeffChain_single, hσ]
  refine congrArg (_ + ·) (Finset.sum_congr rfl fun j _ => ?_)
  rcases Nat.even_or_odd ((j : ℕ) + 1) with h | h
  · rw [h.neg_one_pow, h.neg_one_pow, one_smul, one_smul, coeffChain_single]
  · rw [h.neg_one_pow, h.neg_one_pow, neg_smul, neg_smul, one_smul, one_smul, map_neg, coeffChain_single]

theorem d_coeffChain (i j : ℕ) (z : (Fin i → G) →₀ A) : (inhomogeneousChains B).d i j (coeffChain σ i z) =
    coeffChain σ j ((inhomogeneousChains A).d i j z) := by
  by_cases h : j + 1 = i
  · subst h
    rw [inhomogeneousChains.d_def, inhomogeneousChains.d_def]
    exact d_coeffChain' hσ j z
  · have h₁ := (inhomogeneousChains B).shape i j h
    have h₂ := (inhomogeneousChains A).shape i j h
    rw [h₁, h₂]
    exact (map_zero (coeffChain σ j)).symm

end Map

section Class

variable (A : Rep k G) (n : ℕ)

/-- A chain that is a cycle. -/
def IsCyc (z : (Fin n → G) →₀ A) : Prop := (inhomogeneousChains A).d n ((ComplexShape.down ℕ).next n) z = 0

variable {A n}

/-- The class of a cycle. -/
def cycClass {z : (Fin n → G) →₀ A} (hz : IsCyc A n z) : groupHomology A n := π A n (cyclesMk n _ rfl z hz)

theorem exists_cycClass (x : groupHomology A n) : ∃ (z : _) (hz : IsCyc A n z), cycClass hz = x := by
  obtain ⟨c, rfl⟩ := (ModuleCat.epi_iff_surjective (π A n)).1
    (inferInstanceAs (Epi ((inhomogeneousChains A).homologyπ n))) x
  have hz : IsCyc A n (iCycles A n c) :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((inhomogeneousChains A).iCycles_d n _)) c
  refine ⟨iCycles A n c, hz, congrArg (π A n) ?_⟩
  refine (ModuleCat.mono_iff_injective (iCycles A n)).1 inferInstance ?_
  exact iCycles_mk rfl _ hz

theorem iCycles_cycClass {z : (Fin n → G) →₀ A} (hz : IsCyc A n z) : iCycles A n (cyclesMk n _ rfl z hz) = z :=
  iCycles_mk rfl z hz

theorem cycClass_congr {z z' : (Fin n → G) →₀ A} (h : z = z') (hz : IsCyc A n z) (hz' : IsCyc A n z') :
    cycClass hz = cycClass hz' := by subst h; rfl

theorem cycClass_add {z z' : (Fin n → G) →₀ A} (hz : IsCyc A n z) (hz' : IsCyc A n z') (h : IsCyc A n (z + z')) :
    cycClass h = cycClass hz + cycClass hz' := by
  rw [cycClass, cycClass, cycClass, ← map_add]
  refine congrArg _ ((ModuleCat.mono_iff_injective (iCycles A n)).1 inferInstance ?_)
  rw [map_add, iCycles_cycClass, iCycles_cycClass, iCycles_cycClass]

theorem cycClass_eq_zero_iff {z : (Fin n → G) →₀ A} (hz : IsCyc A n z) :
    cycClass hz = 0 ↔ ∃ w : (Fin (n + 1) → G) →₀ A, (inhomogeneousChains A).d (n + 1) n w = z := by
  let S := ShortComplex.mk _ _ ((inhomogeneousChains A).toCycles_comp_homologyπ (n + 1) n)
  have hS : S.Exact := ShortComplex.exact_of_g_is_cokernel S ((inhomogeneousChains A).homologyIsCokernel (n + 1) n (by simp))
  have hex := (ShortComplex.moduleCat_exact_iff _).1 hS
  constructor
  · intro h
    obtain ⟨w, hw⟩ := hex _ h
    refine ⟨w, ?_⟩
    have := congrArg (iCycles A n) hw
    rw [iCycles_cycClass] at this
    exact (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((inhomogeneousChains A).toCycles_i (n + 1) n)) w).symm.trans this
  · rintro ⟨w, rfl⟩
    have e : cyclesMk n _ rfl _ hz = toCycles A (n + 1) n w :=
      (ModuleCat.mono_iff_injective (iCycles A n)).1 inferInstance ((iCycles_cycClass hz).trans
        (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((inhomogeneousChains A).toCycles_i (n + 1) n)) w).symm)
    rw [cycClass, e]
    exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((inhomogeneousChains A).toCycles_comp_homologyπ (n + 1) n)) w

end Class

section CoeffMap

variable {A : Rep k G} {B : Rep k' G} (σ : A →+ B) (hσ : ∀ g a, σ (A.ρ g a) = B.ρ g (σ a)) (n : ℕ)

variable {σ n} in
include hσ in
theorem IsCyc.coeff {z : (Fin n → G) →₀ A} (hz : IsCyc A n z) : IsCyc B n (coeffChain σ n z) :=
  (d_coeffChain hσ n _ z).trans ((congrArg (coeffChain σ _) hz).trans (map_zero _))

include hσ in
theorem exists_coeff (x : groupHomology A n) : ∃ y : groupHomology B n, ∀ (z : _) (hz : IsCyc A n z),
    cycClass hz = x → cycClass (hz.coeff hσ) = y := by
  obtain ⟨z, hz, rfl⟩ := exists_cycClass x
  refine ⟨cycClass (hz.coeff hσ), fun z' hz' h => ?_⟩
  have hd : IsCyc A n (z' + -z) := by
    refine (map_add ((inhomogeneousChains A).d n _).hom z' (-z)).trans ?_
    rw [map_neg]
    exact (congrArg₂ (fun a b => a + -b) hz' hz).trans (by rw [neg_zero, add_zero])
  have h₀ : cycClass hd = 0 := by
    have h₁ := cycClass_add hd hz (by rw [neg_add_cancel_right]; exact hz')
    rw [cycClass_congr (neg_add_cancel_right z' z) _ hz', h] at h₁
    exact right_eq_add.1 h₁
  obtain ⟨w, hw⟩ := (cycClass_eq_zero_iff hd).1 h₀
  have h₂ : cycClass (hd.coeff hσ) = 0 := (cycClass_eq_zero_iff _).2 ⟨coeffChain σ (n + 1) w, by
    rw [d_coeffChain hσ, hw]⟩
  have e : coeffChain σ n z' = coeffChain σ n (z' + -z) + coeffChain σ n z := by
    rw [← map_add, neg_add_cancel_right]
  rw [cycClass_congr e _ (e ▸ hz'.coeff hσ), cycClass_add (hd.coeff hσ) (hz.coeff hσ), h₂, zero_add]

/-- **The change of coefficients in group homology.** -/
def coeffMap : groupHomology A n →+ groupHomology B n :=
  AddMonoidHom.mk' (fun x => (exists_coeff σ hσ n x).choose) fun x y => by
    obtain ⟨z, hz, rfl⟩ := exists_cycClass x
    obtain ⟨w, hw, rfl⟩ := exists_cycClass y
    have h : IsCyc A n (z + w) := (map_add ((inhomogeneousChains A).d n _).hom z w).trans
      ((congrArg₂ (· + ·) hz hw).trans (add_zero _))
    beta_reduce
    rw [← (exists_coeff σ hσ n _).choose_spec z hz rfl, ← (exists_coeff σ hσ n _).choose_spec w hw rfl,
      ← (exists_coeff σ hσ n _).choose_spec (z + w) h (cycClass_add hz hw h)]
    have e := map_add (coeffChain σ n) z w
    rw [cycClass_congr e _ (e ▸ h.coeff hσ), cycClass_add]

theorem coeffMap_cycClass {z : (Fin n → G) →₀ A} (hz : IsCyc A n z) :
    coeffMap σ hσ n (cycClass hz) = cycClass (hz.coeff hσ) :=
  ((exists_coeff σ hσ n _).choose_spec z hz rfl).symm

/-- The value in degree `0`. -/
theorem coeffMap_H0π (a : A) : coeffMap σ hσ 0 (H0π A a) = H0π B (σ a) := by
  have h (k : Type u) [CommRing k] (A : Rep k G) (a : A) : ∃ hz : IsCyc A 0 (single default a), cycClass hz = H0π A a := by
    have hz : IsCyc A 0 (single default a) := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      ((inhomogeneousChains A).shape 0 _ (by simp))) (single default a)
    refine ⟨hz, congrArg (π A 0) ((ModuleCat.mono_iff_injective (iCycles A 0)).1 inferInstance ?_)⟩
    rw [iCycles_cycClass]
    refine Eq.symm ((LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (cyclesIso₀_inv_comp_iCycles A)) a).trans ?_)
    refine (chainsIso₀ A).toLinearEquiv.injective ?_
    refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (chainsIso₀ A).inv_hom_id) a).trans ?_
    exact single_eq_same.symm
  obtain ⟨hz, e⟩ := h k A a
  obtain ⟨hz', e'⟩ := h k' B (σ a)
  rw [← e, coeffMap_cycClass, ← e']
  exact cycClass_congr (coeffChain_single σ 0 _ a) _ _

/-- The change of coefficients commutes with maps of representations. -/
theorem coeffMap_hmap {A' : Rep k G} {B' : Rep k' G} {σ' : A' →+ B'} (hσ' : ∀ g a, σ' (A'.ρ g a) = B'.ρ g (σ' a))
    (f : A ⟶ A') (f' : B ⟶ B') (h : ∀ a, σ' (f.hom a) = f'.hom (σ a)) (x : groupHomology A n) :
    coeffMap σ' hσ' n (hmap f n x) = hmap f' n (coeffMap σ hσ n x) := by
  have key {k : Type u} [CommRing k] {A A' : Rep k G} (f : A ⟶ A') {z : (Fin n → G) →₀ A} (hz : IsCyc A n z) :
      ∃ hz' : IsCyc A' n (mapRange.linearMap f.hom.toLinearMap z), hmap f n (cycClass hz) = cycClass hz' := by
    have e : mapRange.linearMap f.hom.toLinearMap z = (chainsMap (MonoidHom.id G) f).f n z :=
      (LinearMap.congr_fun (chainsMap_id_f_hom_eq_mapRange n f) z).symm
    have hz' : IsCyc A' n (mapRange.linearMap f.hom.toLinearMap z) := by
      rw [IsCyc, e]
      refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((chainsMap (MonoidHom.id G) f).comm n _)) z).trans ?_
      exact (congrArg ((chainsMap (MonoidHom.id G) f).f _) hz).trans (map_zero _)
    refine ⟨hz', ?_⟩
    refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (π_map (MonoidHom.id G) f n)) _).trans (congrArg (π A' n) ?_)
    refine (ModuleCat.mono_iff_injective (iCycles A' n)).1 inferInstance ?_
    rw [iCycles_cycClass, e]
    refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (HomologicalComplex.cyclesMap_i (chainsMap (MonoidHom.id G) f) n)) _).trans ?_
    exact congrArg ((chainsMap (MonoidHom.id G) f).f n) (iCycles_cycClass hz)
  obtain ⟨z, hz, rfl⟩ := exists_cycClass x
  obtain ⟨h₁, e₁⟩ := key f hz
  obtain ⟨h₂, e₂⟩ := key f' (hz.coeff hσ)
  rw [e₁, coeffMap_cycClass, coeffMap_cycClass, e₂]
  refine cycClass_congr (Finsupp.ext fun g => ?_) _ _
  exact h (z g)

/-- **The change of coefficients commutes with the connecting maps.** -/
theorem coeffMap_δ {S : ShortComplex (Rep k G)} {S' : ShortComplex (Rep k' G)} (hS : S.ShortExact) (hS' : S'.ShortExact)
    {σ₁ : S.X₁ →+ S'.X₁} {σ₂ : S.X₂ →+ S'.X₂} {σ₃ : S.X₃ →+ S'.X₃} (h₁ : ∀ g a, σ₁ (S.X₁.ρ g a) = S'.X₁.ρ g (σ₁ a))
    (h₂ : ∀ g a, σ₂ (S.X₂.ρ g a) = S'.X₂.ρ g (σ₂ a)) (h₃ : ∀ g a, σ₃ (S.X₃.ρ g a) = S'.X₃.ρ g (σ₃ a))
    (hf : ∀ a, σ₂ (S.f.hom a) = S'.f.hom (σ₁ a)) (hg : ∀ a, σ₃ (S.g.hom a) = S'.g.hom (σ₂ a)) (n : ℕ)
    (x : groupHomology S.X₃ (n + 1)) : coeffMap σ₁ h₁ n ((δ hS (n + 1) n rfl).hom x) =
      (δ hS' (n + 1) n rfl).hom (coeffMap σ₃ h₃ (n + 1) x) := by
  obtain ⟨z, hz, rfl⟩ := exists_cycClass x
  have hn : (ComplexShape.down ℕ).next (n + 1) = n := by simp
  have key {k : Type u} [CommRing k] {S : ShortComplex (Rep k G)} (hS : S.ShortExact) {z : (Fin (n + 1) → G) →₀ S.X₃}
      (hz : IsCyc S.X₃ (n + 1) z) (y : (Fin (n + 1) → G) →₀ S.X₂) (hy : mapRange.linearMap S.g.hom.toLinearMap y = z)
      (x : (Fin n → G) →₀ S.X₁) (hx : mapRange.linearMap S.f.hom.toLinearMap x = (inhomogeneousChains S.X₂).d (n + 1) n y) :
      ∃ hx' : IsCyc S.X₁ n x, (δ hS (n + 1) n rfl).hom (cycClass hz) = cycClass hx' := by
    have hz' : (inhomogeneousChains S.X₃).d (n + 1) n z = 0 := by
      have := hz
      rwa [IsCyc, hn] at this
    have hx' : IsCyc S.X₁ n x := by
      exact (map_chainsFunctor_shortExact hS).d_eq_zero_of_f_eq_d_apply (n + 1) n y x 
        ((LinearMap.congr_fun (chainsMap_id_f_hom_eq_mapRange n S.f) x).trans hx) _
    refine ⟨hx', ?_⟩
    have e := δ_apply hS (i := n + 1) (j := n) rfl z hz' y (by rw [← hy]; simp) x hx
    refine Eq.trans (congrArg (δ hS (n + 1) n rfl).hom (congrArg (π S.X₃ (n + 1)) ?_)) e
    refine (ModuleCat.mono_iff_injective (iCycles S.X₃ (n + 1))).1 inferInstance ?_
    rw [iCycles_cycClass, iCycles_mk]
  have hs₂ : Function.Surjective S.g.hom.toLinearMap := (Rep.epi_iff_surjective _).1 hS.epi_g
  obtain ⟨y, hy⟩ := mapRange_surjective S.g.hom.toLinearMap (map_zero _) hs₂ z
  have hsec (b : S.X₂) : ∃ a : S.X₁, (S.g.hom b = 0 → S.f.hom a = b) ∧ (b = 0 → a = 0) := by
    by_cases hb : b = 0
    · exact ⟨0, fun _ => by rw [hb]; exact map_zero _, fun _ => rfl⟩
    · by_cases hb' : S.g.hom b = 0
      · obtain ⟨a, ha⟩ := (ShortComplex.moduleCat_exact_iff _).1
          ((S.exact_map_iff_of_faithful (forget₂ (Rep k G) (ModuleCat k))).2 hS.exact) b hb'
        exact ⟨a, fun _ => ha, fun h => absurd h hb⟩
      · exact ⟨0, fun h => absurd h hb', fun _ => rfl⟩
  choose s hs hs₀ using hsec
  let x := mapRange s (hs₀ 0 rfl) ((inhomogeneousChains S.X₂).d (n + 1) n y)
  have hx : mapRange.linearMap S.f.hom.toLinearMap x = (inhomogeneousChains S.X₂).d (n + 1) n y := by
    refine Finsupp.ext fun g => hs _ ?_
    have e := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((chainsMap (MonoidHom.id G) S.g).comm (n + 1) n)) y
    have e₁ (i : ℕ) (w : (Fin i → G) →₀ S.X₂) :
        (chainsMap (MonoidHom.id G) S.g).f i w = mapRange.linearMap S.g.hom.toLinearMap w :=
      LinearMap.congr_fun (chainsMap_id_f_hom_eq_mapRange i S.g) w
    have hz' : (inhomogeneousChains S.X₃).d (n + 1) n z = 0 := by
      have := hz
      rwa [IsCyc, hn] at this
    have e₂ : mapRange.linearMap S.g.hom.toLinearMap ((inhomogeneousChains S.X₂).d (n + 1) n y) = 0 :=
      (e₁ n _).symm.trans (e.symm.trans ((congrArg ((inhomogeneousChains S.X₃).d (n + 1) n)
        ((e₁ (n + 1) y).trans hy)).trans hz'))
    exact DFunLike.congr_fun e₂ g
  obtain ⟨hx', e⟩ := key hS hz y hy x hx
  obtain ⟨hx'', e'⟩ := key hS' (hz.coeff h₃) (coeffChain σ₂ (n + 1) y)
    (by rw [← hy]; exact Finsupp.ext fun g => (hg (y g)).symm) (coeffChain σ₁ n x)
    (by rw [d_coeffChain h₂, ← hx]; exact Finsupp.ext fun g => (hf (x g)).symm)
  rw [e, coeffMap_cycClass, coeffMap_cycClass, e']

end CoeffMap

end

end groupHomology
