import MathlibExt.DedekindGL
import Mathlib.RingTheory.Trace.Quotient
import Mathlib.GroupTheory.Commensurable

/-!
# Congruence elements fix every standard lattice

* `LocalLattice.act_std_eq_of_cong`: an automorphism that fixes a standard lattice `std a` and is
  `≡ 1` modulo `ϖ` on it fixes every standard lattice `std b`.
-/

open IsDedekindDomain LatticeFlags

namespace LocalLattice

variable {O : Type*} [CommRing O] {K : Type*} [CommRing K] [Algebra O K] {N : ℕ}
  (ϖ : O) [IsLocalization.Away ϖ K]

theorem ex_sub_N (a : ℤ) (i : Fin N) : ex N (a - N) i = ex N a i - 1 := by
  have hN : (N : ℤ) ≠ 0 := by have := i.pos; omega
  unfold ex
  have h1 : (a - N) / N = a / N - 1 := by
    rw [show a - N = a + (-1) * N by ring, Int.add_mul_ediv_right _ _ hN]; ring
  have h2 : (a - N) % N = a % N := by
    rw [show a - N = a + (-1) * N by ring, Int.add_mul_emod_self_right]
  rw [h1, h2]; ring

theorem zpow_mul_zpow_mul (d e : ℤ) (x : K) :
    ((u K ϖ ^ d : Kˣ) : K) * (((u K ϖ ^ e : Kˣ) : K) * x) = ((u K ϖ ^ (d + e) : Kˣ) : K) * x := by
  rw [← mul_assoc, ← Units.val_mul, ← zpow_add]

/-- `std (a - N) = ϖ std a`. -/
theorem mem_std_sub_N {a : ℤ} {x : Fin N → K} :
    x ∈ std K N ϖ (a - N) ↔ ((u K ϖ ^ (-1 : ℤ) : Kˣ) : K) • x ∈ std K N ϖ a := by
  refine forall_congr' fun i => ?_
  rw [Pi.smul_apply, smul_eq_mul, zpow_mul_zpow_mul, ex_sub_N]
  rfl

/-- **A congruence element maps every standard lattice into itself.** -/
theorem mem_std_of_cong (g : (Fin N → K) →ₗ[K] (Fin N → K)) (a b : ℤ)
    (hg : ∀ x ∈ std K N ϖ a, g x - x ∈ std K N ϖ (a - N)) {y : Fin N → K}
    (hy : y ∈ std K N ϖ b) : g y ∈ std K N ϖ b := by
  let s : ℤ := b / N - a / N + if a % N < b % N then 1 else 0
  have hx : ((u K ϖ ^ s : Kˣ) : K) • y ∈ std K N ϖ a := fun i => by
    rw [Pi.smul_apply, smul_eq_mul, zpow_mul_zpow_mul,
      show ex N a i + s = (ex N a i + s - ex N b i) + ex N b i by ring, ← zpow_mul_zpow_mul]
    refine mul_mem_integral (zpow_u_mem_integral ϖ ?_) (hy i)
    unfold ex; simp only [s]; split_ifs <;> omega
  have hz := hg _ hx
  have hgy : g y = y + ((u K ϖ ^ (-s) : Kˣ) : K) •
      (g (((u K ϖ ^ s : Kˣ) : K) • y) - ((u K ϖ ^ s : Kˣ) : K) • y) := by
    rw [map_smul, ← smul_sub, smul_smul, ← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero,
      Units.val_one, one_smul, add_sub_cancel]
  rw [hgy]
  refine add_mem hy fun i => ?_
  rw [Pi.smul_apply, smul_eq_mul, zpow_mul_zpow_mul,
    show ex N b i + -s = (ex N b i + -s - ex N (a - N) i) + ex N (a - N) i by ring,
    ← zpow_mul_zpow_mul]
  refine mul_mem_integral (zpow_u_mem_integral ϖ ?_) (hz i)
  rw [ex_sub_N]
  unfold ex; simp only [s]; split_ifs <;> omega

/-- **An automorphism fixing `std a` and `≡ 1` modulo `ϖ` on it fixes every `std b`.** -/
theorem act_std_eq_of_cong (g : (Fin N → K) ≃ₗ[K] (Fin N → K)) (a b : ℤ)
    (hA : act O g (std K N ϖ a) = std K N ϖ a)
    (hg : ∀ x ∈ std K N ϖ a, g x - x ∈ std K N ϖ (a - N)) :
    act O g (std K N ϖ b) = std K N ϖ b := by
  have hA' : act O g⁻¹ (std K N ϖ a) = std K N ϖ a := by
    conv_lhs => rw [← hA]
    rw [← act_mul, inv_mul_cancel, act_one]
  have hg' : ∀ x ∈ std K N ϖ a, g⁻¹ x - x ∈ std K N ϖ (a - N) := by
    intro x hx
    have hx' : g⁻¹ x ∈ std K N ϖ a := by
      rw [← hA']; exact ⟨x, hx, rfl⟩
    have h := hg _ hx'
    have e : g (g⁻¹ x) = x := g.apply_symm_apply x
    rw [e] at h
    have := neg_mem h
    rwa [neg_sub] at this
  have le (h : (Fin N → K) ≃ₗ[K] (Fin N → K))
      (hh : ∀ x ∈ std K N ϖ a, h x - x ∈ std K N ϖ (a - N)) :
      act O h (std K N ϖ b) ≤ std K N ϖ b := by
    rintro _ ⟨y, hy, rfl⟩
    exact mem_std_of_cong ϖ (h : (Fin N → K) →ₗ[K] (Fin N → K)) a b hh hy
  refine le_antisymm (le g hg) ?_
  have h := Submodule.map_mono (f := ((g : (Fin N → K) →ₗ[K] (Fin N → K)).restrictScalars O))
    (le g⁻¹ hg')
  change act O g (act O g⁻¹ (std K N ϖ b)) ≤ act O g (std K N ϖ b) at h
  rwa [← act_mul, mul_inv_cancel, act_one] at h

omit [IsLocalization.Away ϖ K] in
/-- **The congruence subgroup has finite index.**  If a group `G` of automorphisms maps two
`O`-lattices `B ≤ A` into themselves and `A / B` is finite, the elements of `G` that are `≡ 1`
modulo `B` on `A` form a subgroup of finite index. -/
theorem exists_cong {G : Subgroup ((Fin N → K) ≃ₗ[K] (Fin N → K))}
    (A B : Submodule O (Fin N → K)) (hAG : ∀ g ∈ G, ∀ x ∈ A, g x ∈ A)
    (hBG : ∀ g ∈ G, ∀ x ∈ B, g x ∈ B) [Finite (A ⧸ B.comap A.subtype)] :
    ∃ C : Subgroup ((Fin N → K) ≃ₗ[K] (Fin N → K)), C ≤ G ∧ C.relIndex G ≠ 0 ∧
      ∀ g ∈ C, ∀ x ∈ A, g x - x ∈ B := by
  let B' := B.comap A.subtype
  let res (g : G) : A →ₗ[O] A :=
    (((g : (Fin N → K) ≃ₗ[K] (Fin N → K)) : (Fin N → K) →ₗ[K] (Fin N → K)).restrictScalars
      O).restrict fun x hx => hAG g g.2 x hx
  have hres (g : G) : B' ≤ B'.comap (res g) := fun x hx => hBG g g.2 x hx
  let ρ₀ : G →* Module.End O (A ⧸ B') :=
    { toFun := fun g => B'.mapQ B' (res g) (hres g)
      map_one' := LinearMap.ext fun q => by
        obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ q
        rfl
      map_mul' := fun g h => LinearMap.ext fun q => by
        obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ q
        rfl }
  let ρ := ρ₀.toHomUnits
  have : Finite (Module.End O (A ⧸ B')) := Finite.of_injective _ DFunLike.coe_injective
  have : Finite (Module.End O (A ⧸ B'))ˣ := Finite.of_injective _ Units.val_injective
  refine ⟨ρ.ker.map G.subtype, Subgroup.map_subtype_le _, ?_, ?_⟩
  · have e : (ρ.ker.map G.subtype).subgroupOf G = ρ.ker := by
      ext g
      constructor
      · rintro ⟨h, hh, e⟩
        rwa [show g = h from Subtype.ext e.symm]
      · intro hg; exact ⟨g, hg, rfl⟩
    rw [Subgroup.relIndex, e, Subgroup.index_ker]
    exact Nat.card_pos.ne'
  · rintro _ ⟨g, hg, rfl⟩ x hx
    have h1 : ρ₀ g = 1 := congrArg Units.val (MonoidHom.mem_ker.1 hg)
    have h2 := LinearMap.congr_fun h1 (Submodule.Quotient.mk ⟨x, hx⟩)
    rw [Module.End.one_apply] at h2
    exact (Submodule.Quotient.eq B').1 h2

/-- **`std a / ϖ std a` is finite** when `O / ϖ` is, and `O → K` is injective. -/
theorem finite_std_quotient (hinj : Function.Injective (algebraMap O K))
    [Finite (O ⧸ Ideal.span {ϖ})] (a : ℤ) :
    Finite (std K N ϖ a ⧸ (std K N ϖ (a - N)).comap (std K N ϖ a).subtype) := by
  let e := LinearEquiv.ofInjective (Algebra.linearMap O K) hinj
  let c (i : Fin N) : std K N ϖ a →ₗ[O] O := e.symm.toLinearMap ∘ₗ
    LinearMap.codRestrict (LinearMap.range (Algebra.linearMap O K))
      ((((u K ϖ ^ ex N a i : Kˣ) : K) • LinearMap.proj (R := O) i) ∘ₗ (std K N ϖ a).subtype)
      fun x => by
        change ((u K ϖ ^ ex N a i : Kˣ) : K) * (x : Fin N → K) i ∈ integral O K
        exact x.2 i
  have hc (i : Fin N) (x : std K N ϖ a) :
      algebraMap O K (c i x) = ((u K ϖ ^ ex N a i : Kˣ) : K) * (x : Fin N → K) i :=
    congrArg Subtype.val (e.apply_symm_apply _)
  let φ : std K N ϖ a →ₗ[O] (Fin N → O ⧸ Ideal.span {ϖ}) :=
    LinearMap.pi fun i => (Ideal.span {ϖ}).mkQ ∘ₗ c i
  have hker : LinearMap.ker φ ≤ (std K N ϖ (a - N)).comap (std K N ϖ a).subtype := by
    intro x hx i
    have hi : c i x ∈ Ideal.span {ϖ} :=
      (Submodule.Quotient.mk_eq_zero _).1 (congrFun hx i)
    obtain ⟨o, ho⟩ := Ideal.mem_span_singleton'.1 hi
    refine ⟨o, ?_⟩
    change algebraMap O K o = ((u K ϖ ^ ex N (a - N) i : Kˣ) : K) * (x : Fin N → K) i
    rw [ex_sub_N, show ex N a i - 1 = -1 + ex N a i by ring, ← zpow_mul_zpow_mul ϖ, ← hc, ← ho,
      map_mul, ← coe_u (K := K) ϖ, zpow_neg_one, mul_comm, mul_assoc, Units.mul_inv, mul_one]
  have hle : (std K N ϖ (a - N)).comap (std K N ϖ a).subtype ≤ LinearMap.ker φ := by
    intro x hx
    refine funext fun i => (Submodule.Quotient.mk_eq_zero _).2 ?_
    obtain ⟨o, ho⟩ := hx i
    rw [Algebra.linearMap_apply] at ho
    refine Ideal.mem_span_singleton'.2 ⟨o, hinj ?_⟩
    rw [map_mul, ho, hc, ex_sub_N, ← coe_u, mul_right_comm, ← Units.val_mul, ← zpow_add_one,
      sub_add_cancel]
    rfl
  exact Finite.of_injective _ (LinearMap.ker_eq_bot.1 (Submodule.ker_liftQ_eq_bot _ φ hle hker))

end LocalLattice

namespace LatticeFamily

open LocalLattice

variable {R : Type} [CommRing R] [IsDomain R] [IsDedekindDomain R] {N : ℕ}

local notation "K" => FractionRing R
local notation "V" => Fin N → FractionRing R

theorem finite_quotient_ϖ (v : HeightOneSpectrum R) [Finite (R ⧸ v.asIdeal)] :
    Finite (DedekindLocal.O v ⧸ Ideal.span {DedekindLocal.ϖ v}) := by
  haveI := v.isMaximal
  rw [← DedekindLocal.maximalIdeal_eq]
  exact Finite.of_equiv _
    (IsLocalization.AtPrime.equivQuotMaximalIdeal v.asIdeal (DedekindLocal.O v)).toEquiv

/-- **Local congruence subgroups**: in a group fixing a standard lattice at `v`, the elements
fixing every standard lattice at `v` contain a subgroup of finite index. -/
theorem exists_cong_at (v : HeightOneSpectrum R) [Finite (R ⧸ v.asIdeal)] (a : ℤ)
    {H : Subgroup (V ≃ₗ[K] V)}
    (hH : ∀ g ∈ H, act (DedekindLocal.O v) g (std K N (DedekindLocal.ϖ v) a) =
      std K N (DedekindLocal.ϖ v) a) :
    ∃ C : Subgroup (V ≃ₗ[K] V), C ≤ H ∧ C.relIndex H ≠ 0 ∧
      ∀ g ∈ C, ∀ b, act (DedekindLocal.O v) g (std K N (DedekindLocal.ϖ v) b) =
        std K N (DedekindLocal.ϖ v) b := by
  haveI := finite_quotient_ϖ v
  haveI := finite_std_quotient (N := N) (DedekindLocal.ϖ v)
    (DedekindLocal.algebraMap_injective v) a
  have hA (g) (hg : g ∈ H) (x) (hx : x ∈ std K N (DedekindLocal.ϖ v) a) :
      g x ∈ std K N (DedekindLocal.ϖ v) a := by
    rw [← hH g hg]; exact ⟨x, hx, rfl⟩
  obtain ⟨C, hCH, hCi, hC⟩ := exists_cong (std K N (DedekindLocal.ϖ v) a)
    (std K N (DedekindLocal.ϖ v) (a - N)) hA (fun g hg x hx => by
      rw [mem_std_sub_N] at hx ⊢
      rw [← map_smul]
      exact hA g hg _ hx)
  exact ⟨C, hCH, hCi, fun g hg b => act_std_eq_of_cong (DedekindLocal.ϖ v) g a b
    (hH g (hCH hg)) (hC g hg)⟩

/-- **Groups of standard data are commensurable with `GL_N(R)`** when the residue fields are
finite. -/
theorem commensurable_of_std [∀ v : HeightOneSpectrum R, Finite (R ⧸ v.asIdeal)]
    {D : Data R N} (hD : Std N D) : (Γ₀ R ∅ D).Commensurable (Γ₀ R ∅ (def0 N)) := by
  set P := {v | D v ≠ {std K N (DedekindLocal.ϖ v) 0}}
  haveI : Finite P := hD.2.to_subtype
  have hdef (v : HeightOneSpectrum R) (hv : v ∉ P) : D v = {std K N (DedekindLocal.ϖ v) 0} :=
    not_not.1 hv
  constructor
  · have hG0 (v : HeightOneSpectrum R) (g) (hg : g ∈ Γ₀ R ∅ (def0 N)) :
        act (DedekindLocal.O v) g (std K N (DedekindLocal.ϖ v) 0) = std K N (DedekindLocal.ϖ v) 0 :=
      hg.2 v (Set.notMem_empty v) _ (Set.mem_singleton _)
    let C : P → Subgroup (V ≃ₗ[K] V) := fun v => (exists_cong_at v.1 0 (hG0 v.1)).choose
    have hC (v : P) := (exists_cong_at v.1 0 (hG0 v.1)).choose_spec
    have hX : (⨅ v, C v) ⊓ Γ₀ R ∅ (def0 N) ≤ Γ₀ R ∅ D := by
      intro g ⟨hg, hg0⟩
      refine ⟨hg0.1, fun v _ L hL => ?_⟩
      by_cases hv : v ∈ P
      · obtain ⟨b, rfl⟩ := (hD.1 v).2 hL
        exact (hC ⟨v, hv⟩).2.2 g (Subgroup.mem_iInf.1 hg ⟨v, hv⟩) b
      · rw [hdef v hv] at hL
        rw [Set.mem_singleton_iff.1 hL]
        exact hG0 v g hg0
    have hi : ((⨅ v, C v) ⊓ Γ₀ R ∅ (def0 N)).relIndex (Γ₀ R ∅ (def0 N)) ≠ 0 := by
      rw [Subgroup.inf_relIndex_right]
      exact Subgroup.relIndex_iInf_ne_zero fun v => (hC v).2.1
    exact ⟨fun h => hi (Nat.eq_zero_of_zero_dvd (h ▸ Subgroup.relIndex_dvd_of_le_left _ hX))⟩
  · have hL (v : HeightOneSpectrum R) := (hD.1 v).2 (hD.1 v).1.some_mem
    have hΓ (v : HeightOneSpectrum R) (g) (hg : g ∈ Γ₀ R ∅ D) :
        act (DedekindLocal.O v) g (std K N (DedekindLocal.ϖ v) (hL v).choose) =
          std K N (DedekindLocal.ϖ v) (hL v).choose := by
      rw [(hL v).choose_spec]
      exact hg.2 v (Set.notMem_empty v) _ (hD.1 v).1.some_mem
    let C : P → Subgroup (V ≃ₗ[K] V) := fun v => (exists_cong_at v.1 _ (hΓ v.1)).choose
    have hC (v : P) := (exists_cong_at v.1 _ (hΓ v.1)).choose_spec
    have hX : (⨅ v, C v) ⊓ Γ₀ R ∅ D ≤ Γ₀ R ∅ (def0 N) := by
      intro g ⟨hg, hgD⟩
      refine ⟨hgD.1, fun v _ L hL' => ?_⟩
      rw [Set.mem_singleton_iff.1 hL']
      by_cases hv : v ∈ P
      · exact (hC ⟨v, hv⟩).2.2 g (Subgroup.mem_iInf.1 hg ⟨v, hv⟩) 0
      · exact hgD.2 v (Set.notMem_empty v) _ (by rw [hdef v hv]; exact Set.mem_singleton _)
    have hi : ((⨅ v, C v) ⊓ Γ₀ R ∅ D).relIndex (Γ₀ R ∅ D) ≠ 0 := by
      rw [Subgroup.inf_relIndex_right]
      exact Subgroup.relIndex_iInf_ne_zero fun v => (hC v).2.1
    exact ⟨fun h => hi (Nat.eq_zero_of_zero_dvd (h ▸ Subgroup.relIndex_dvd_of_le_left _ hX))⟩

/-- **The comparison statement from the stability of arithmetic groups.**  If inclusions between
subgroups commensurable with `GL_N(R)` induce isomorphisms on `H_t(-; ℚ)` for `1 ≤ t ≤ m`, the
comparison statement `Claim N ℚ m ∅` holds. -/
theorem claim_of_commensurable [∀ v : HeightOneSpectrum R, Finite (R ⧸ v.asIdeal)] {m : ℕ}
    (hC : ∀ Γ Γ' : Subgroup (V ≃ₗ[K] V), Γ.Commensurable (Γ₀ R ∅ (def0 N)) →
      Γ'.Commensurable (Γ₀ R ∅ (def0 N)) → ∀ h : Γ' ≤ Γ, ∀ t, 1 ≤ t → t ≤ m →
        Function.Bijective (KTheory.homologyMap ℚ (Subgroup.inclusion h) t)) :
    Claim (R := R) N ℚ m ∅ := by
  intro D D' hD hD' _ _ h t ht
  rcases Nat.eq_zero_or_pos t with rfl | ht0
  · exact _root_.homologyMap_zero_bijective ℚ _
  · exact hC _ _ (commensurable_of_std hD) (commensurable_of_std hD') h t ht0 ht

/-- **`K_m(R)_ℚ ≅ K_m(K)_ℚ` for `m ≥ 2`**, for a Dedekind domain `R` with finite residue fields
and fraction field `K`, given the stability of the rational homology of the subgroups of
`GL_N(K)` commensurable with `GL_N(R)` in degrees `1 ≤ t ≤ m`, for all large `N`. -/
theorem rationalK_bijective_of_commensurable [∀ v : HeightOneSpectrum R, Finite (R ⧸ v.asIdeal)]
    [DecidableEq (FractionRing R)] {m : ℕ} (hm : 2 ≤ m) {N₀ : ℕ}
    (hC : ∀ N, N₀ ≤ N → ∀ Γ Γ' : Subgroup ((Fin N → K) ≃ₗ[K] (Fin N → K)),
      Γ.Commensurable (Γ₀ R ∅ (def0 N)) → Γ'.Commensurable (Γ₀ R ∅ (def0 N)) →
        ∀ h : Γ' ≤ Γ, ∀ t, 1 ≤ t → t ≤ m →
          Function.Bijective (KTheory.homologyMap ℚ (Subgroup.inclusion h) t)) :
    Function.Bijective (KTheory.rationalKMap (algebraMap R K) m) :=
  rationalK_bijective hm fun N hN => claim_of_commensurable (hC N hN)

end LatticeFamily
