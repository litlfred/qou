import MathlibExt.AlternatingClasses
import MathlibExt.ConfigurationMap
import MathlibExt.FibredContraction

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Values of cocycles on fibred chains

Let a group `G` act on `V` and `W`, with configurations on `V` and over the points of `V`. Let `K → G` be a homomorphism
that fixes a point `v₀`, and let `K → H` be a homomorphism to a group with configurations on a set that map to the
configurations over `v₀`.

* `AlternatingChains.FibreMap`: such data, with the maps `FibreMap.C` and `FibreMap.Z`.
* `AlternatingChains.FibreMap.value_eq_zero`: let `w ∈ H_3(K)` be such that its class for the configuration `v₀` comes
  from the cycles. If the sum of the values of a family of cocycles over the points of each configuration of five
  points is zero, then the value of the cocycle on the image of `w` in `H_3(H)` is zero.
-/

open CategoryTheory groupHomology Finsupp

universe u

namespace AlternatingChains

/-- A map from configurations to the configurations over a point. -/
structure FibreMap {G V W H U : Type u} (K : Type u) [Group G] [MulAction G V] [MulAction G W] [Group H] [MulAction H U]
    [Group K] (L : Config H U) (Y : Fibred G V W) where
  /-- The homomorphism to the group of the configurations. -/
  f : K →* H
  /-- The homomorphism to the group of the family. -/
  j : K →* G
  /-- The point. -/
  v₀ : V
  fix (s : K) : j s • v₀ = v₀
  /-- The map on points. -/
  p : U → W
  p_smul (s : K) (w : U) : p (f s • w) = j s • p w
  mem {n : ℕ} {x : Fin n → U} : x ∈ L.S n → p ∘ x ∈ Y.S v₀ n

namespace FibreMap

variable (k : Type u) {G V W H U K : Type u} [CommRing k] [Group G] [MulAction G V] [MulAction G W] [Group H]
  [MulAction H U] [Group K] {L : Config H U} {Y : Fibred G V W} (P : FibreMap K L Y)

noncomputable section

/-- The restriction of the exact sequence for the configurations. -/
abbrev resSequence (n : ℕ) : ShortComplex (Rep k K) :=
  ShortComplex.mk ((Rep.resFunctor P.f).map (L.incl k (n + 1))) ((Rep.resFunctor P.f).map (L.toZ k n))
    (Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => Subtype.ext z.2.2)))

theorem resSequence_shortExact (h : L.GeneralPosition) (n : ℕ) : (P.resSequence k n).ShortExact where
  exact := (Rep.exact_iff _).2 fun x hx => ⟨⟨x.1, x.2, congrArg Subtype.val hx⟩, rfl⟩
  mono_f := (Rep.mono_iff_injective _).2 fun x y hxy =>
    Subtype.ext (congrArg (fun z : L.C k (n + 1) => z.1) hxy)
  epi_g := (Rep.epi_iff_surjective _).2 fun x => by
    obtain ⟨w, hw, h⟩ := Config.exists_bd_eq k h x.2
    exact ⟨⟨w, hw⟩, Subtype.ext h⟩

/-- The map on chains, without the condition on configurations. -/
def lin : Chains k U →ₗ[k] (V →₀ Chains k W) := lsingle P.v₀ ∘ₗ (mapHom k P.p).toLinearMap

theorem lin_rep (s : K) (z : Chains k U) :
    P.lin k (rep k H U (P.f s) z) = Fibred.rep k G V W (P.j s) (P.lin k z) := by
  have h : P.p ∘ (P.f s • ·) = (P.j s • ·) ∘ P.p := funext (P.p_smul s)
  have h₁ := congrArg (fun F => F z) (mapHom_comp k P.p (P.f s • · : U → U))
  have h₂ := congrArg (fun F => F z) (mapHom_comp k (P.j s • · : W → W) P.p)
  have e := h₁.symm.trans ((congrArg (fun f => mapHom k f z) h).trans h₂)
  refine Eq.trans ?_ (Fibred.rep_single k (P.j s) P.v₀ (mapHom k P.p z)).symm
  rw [P.fix]
  exact congrArg (single P.v₀) e

theorem lin_mem (n : ℕ) : ∀ z ∈ L.chains k n, P.lin k z ∈ Y.chains k n := by
  change L.chains k n ≤ (Y.chains k n).comap (P.lin k)
  refine Submodule.span_le.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  change single P.v₀ (mapHom k P.p (wedge k x)) ∈ Y.chains k n
  rw [mapHom_wedge]
  exact Fibred.single_mem (Fibred.wedge_mem k (P.mem hx))

theorem bdF_lin (z : Chains k U) : Fibred.bdF k (P.lin k z) = P.lin k (bd k z) :=
  (Fibred.bdF_single k _ _).trans (congrArg (single P.v₀) (bd_mapHom k _ _))

theorem lin_mem_cycles (n : ℕ) : ∀ z ∈ L.cycles k n, P.lin k z ∈ Y.cycles k n := fun z hz v =>
  ⟨P.lin_mem k n z hz.1 v, by
    have h := DFunLike.congr_fun (P.bdF_lin k z) v
    rw [LinearMap.mem_ker.1 hz.2, map_zero] at h
    exact h⟩

/-- The map on chains. -/
def C (n : ℕ) : (Rep.resFunctor P.f).obj (L.C k n) ⟶ (Rep.resFunctor P.j).obj (Y.C k n) :=
  Rep.ofHom ⟨(P.lin k).restrict (P.lin_mem k n),
    fun s => LinearMap.ext fun z => Subtype.ext (P.lin_rep k s z.1)⟩

/-- The map on cycles. -/
def Z (n : ℕ) : (Rep.resFunctor P.f).obj (L.Z k n) ⟶ (Rep.resFunctor P.j).obj (Y.Z k n) :=
  Rep.ofHom ⟨(P.lin k).restrict (P.lin_mem_cycles k n),
    fun s => LinearMap.ext fun z => Subtype.ext (P.lin_rep k s z.1)⟩

/-- The restriction of the coefficients to `K`. -/
def toL (n q : ℕ) : groupHomology ((Rep.resFunctor P.f).obj (L.Z k n)) q →ₗ[k] groupHomology (L.Z k n) q :=
  (groupHomology.map P.f (𝟙 _) q).hom

/-- The map to the fibred cycles on homology. -/
def toY (n q : ℕ) : groupHomology ((Rep.resFunctor P.f).obj (L.Z k n)) q →ₗ[k] groupHomology (Y.Z k n) q :=
  (groupHomology.map P.j (P.Z k n) q).hom

section Connecting

variable (h : L.GeneralPosition) (h' : ∀ v, (Y.fib v).GeneralPosition)

/-- The connecting map over `K`. -/
def conK (n q : ℕ) : groupHomology ((Rep.resFunctor P.f).obj (L.Z k n)) (q + 1) →ₗ[k]
    groupHomology ((Rep.resFunctor P.f).obj (L.Z k (n + 1))) q :=
  (δ (P.resSequence_shortExact k h n) (q + 1) q rfl).hom

theorem toL_conK (n q : ℕ) (y) : P.toL k (n + 1) q (P.conK k h n q y) = Config.con k h n q (P.toL k n (q + 1) y) :=
  congrArg (fun F => F.hom y) (map_δ P.f (P.resSequence_shortExact k h n) (Config.sequence_shortExact k h n)
    (𝟙 _) (𝟙 _) (𝟙 _) rfl rfl (q + 1) q rfl)

theorem toY_conK (n q : ℕ) (y) :
    P.toY k (n + 1) q (P.conK k h n q y) = Fibred.con k h' n q (P.toY k n (q + 1) y) :=
  congrArg (fun F => F.hom y) (map_δ P.j (P.resSequence_shortExact k h n) (Fibred.sequence_shortExact k h' n)
    (P.Z k (n + 1)) (P.C k (n + 1)) (P.Z k n) rfl
    (Rep.hom_ext (Representation.IntertwiningMap.ext
      (LinearMap.ext fun z => Subtype.ext (P.bdF_lin k z.1)))) (q + 1) q rfl)

end Connecting

section Values

variable [Algebra ℚ k] {M : Type u} [AddCommGroup M] [Module k M] {n : ℕ} {ψ : V → (Fin (n + 1) → W) → M}
  {ψ₀ : (Fin (n + 1) → U) → M} (h : L.GeneralPosition) (h' : ∀ v, (Y.fib v).GeneralPosition)
  (hψ : ∀ v, (Y.fib v).IsCocycle k n (ψ v)) (hg : ∀ (g : G) (v x), x ∈ Y.S v (n + 1) → ψ (g • v) (g • x) = ψ v x)
  (hψ₀ : L.IsCocycle k n ψ₀)

/-- The map `H_0(G; Z_n) → M`. -/
def valueY : groupHomology (Y.Z k n) 0 →ₗ[k] M := OrderedClique.coinv k _ (Fibred.exists_value k h' hψ hg).choose

theorem valueY_toY (hP : ∀ x ∈ L.S (n + 1), ψ P.v₀ (P.p ∘ x) = ψ₀ x) (y) :
    valueY k h' hψ hg (P.toY k n 0 y) = Config.value k h hψ₀ (P.toL k n 0 y) := by
  obtain ⟨a, rfl⟩ := (ModuleCat.epi_iff_surjective (H0π ((Rep.resFunctor P.f).obj (L.Z k n)))).1 inferInstance y
  have e₁ : P.toY k n 0 ((H0π ((Rep.resFunctor P.f).obj (L.Z k n))).hom a) = (H0π (Y.Z k n)).hom ((P.Z k n).hom a) :=
    Config.map_H0π P.j (P.Z k n) a
  have e₂ : P.toL k n 0 ((H0π ((Rep.resFunctor P.f).obj (L.Z k n))).hom a) = (H0π (L.Z k n)).hom a :=
    Config.map_H0π (B := L.Z k n) P.f (𝟙 _) a
  refine (congrArg _ e₁).trans (((OrderedClique.coinv_π k _ _ _).trans ?_).trans (congrArg _ e₂).symm)
  refine Eq.trans ?_ (OrderedClique.coinv_π k _ _ _).symm
  obtain ⟨a, ha⟩ := a
  obtain ⟨w, hw, rfl⟩ := Config.exists_bd_eq k h ha
  let F₁ : L.chains k (n + 1) →ₗ[k] M := (Fibred.exists_value k h' hψ hg).choose.hom.toLinearMap ∘ₗ (P.Z k n).hom.toLinearMap ∘ₗ
    (L.toZ k n).hom.toLinearMap
  let F₂ : L.chains k (n + 1) →ₗ[k] M := (Config.exists_value k h hψ₀).choose.hom.toLinearMap ∘ₗ (L.toZ k n).hom.toLinearMap
  have e : F₁ = F₂ := L.chains_ext k fun x hx => by
    have h₁ := (Fibred.exists_value k h' hψ hg).choose_spec P.v₀ (P.p ∘ x) (P.mem hx)
    have h₂ := (Config.exists_value k h hψ₀).choose_spec x hx
    refine Eq.trans ?_ ((h₁.trans (hP x hx)).trans h₂.symm)
    refine congrArg (Fibred.exists_value k h' hψ hg).choose.hom (Subtype.ext ?_)
    change P.lin k (bd k (wedge k x)) = Fibred.bdF k (single P.v₀ (wedge k (P.p ∘ x)))
    rw [← bdF_lin, ← mapHom_wedge]
    rfl
  exact LinearMap.congr_fun e ⟨w, hw⟩

omit [Algebra ℚ k] in
theorem hmap_H0π {A B : Rep k G} (φ : A ⟶ B) (a : A) : hmap φ 0 ((H0π A).hom a) = (H0π B).hom (φ.hom a) := by
  have h : H0π A ≫ (functor k G 0).map φ = Rep.Hom.toModuleCatHom φ ≫ H0π B :=
    H0π_comp_map (A := A) (B := B) (MonoidHom.id G) φ
  exact congrArg (fun F => F.hom a) h

omit [Algebra ℚ k] in
theorem mem_of_bdClass {X : Config G V} (hX : X.GeneralPosition) (N : Submodule k (groupHomology (X.Z k n) 0))
    (hN : ∀ x (hx : x ∈ X.S (n + 1)), Config.bdClass k X hx ∈ N) (y) : y ∈ N :=
  Config.bdClass_induction k hX (P := (· ∈ N)) N.zero_mem (fun _ _ => N.add_mem) (fun c _ => N.smul_mem c) hN y

/-- The value of the classes that come from configurations on `V`. -/
theorem valueY_contraction {X : Config G V} (c : Contraction X Y) (hX : X.GeneralPosition)
    (h₅ : ∀ x ∈ X.S (n + 2), ∑ i : Fin (n + 2), (-1 : k) ^ (i : ℕ) • ψ (x i) (c.op (x i) ∘ x ∘ i.succAbove) = 0) (y) :
    valueY k h' hψ hg (hmap (c.Z k n) 0 y) = 0 := by
  let T : groupHomology (X.Z k (n + 1)) 0 →ₗ[k] M := valueY k h' hψ hg ∘ₗ hmap (c.Z k n) 0
  suffices hT : ∀ x (hx : x ∈ X.S (n + 2)), Config.bdClass k X hx ∈ LinearMap.ker T from
    LinearMap.mem_ker.1 (mem_of_bdClass k hX (LinearMap.ker T) hT y)
  intro x hx
  · refine LinearMap.mem_ker.2 ?_
    change valueY k h' hψ hg (hmap (c.Z k n) 0 _) = 0
    have e : hmap (c.Z k n) 0 (Config.bdClass k X hx) =
        (H0π (Y.Z k n)).hom ((c.Z k n).hom ((X.toZ k (n + 1)).hom ⟨wedge k x, Config.wedge_mem k hx⟩)) :=
      hmap_H0π k (c.Z k n) _
    refine (congrArg _ e).trans ((OrderedClique.coinv_π k _ _ _).trans ?_)
    let F : Y.chains k (n + 1) →ₗ[k] M := (Fibred.exists_value k h' hψ hg).choose.hom.toLinearMap ∘ₗ (Y.toZ k n).hom.toLinearMap
    have hz : (c.Z k n).hom ((X.toZ k (n + 1)).hom ⟨wedge k x, Config.wedge_mem k hx⟩) =
        (Y.toZ k n).hom ((c.C k (n + 1)).hom ⟨wedge k x, Config.wedge_mem k hx⟩) :=
      congrArg (fun F => F.hom ⟨wedge k x, Config.wedge_mem k hx⟩) (c.toZ_Z k n)
    rw [hz]
    have hs : (c.C k (n + 1)).hom ⟨wedge k x, Config.wedge_mem k hx⟩ = (-1 : k) ^ (n + 1) •
        ∑ i : Fin (n + 2), (-1 : k) ^ (i : ℕ) • (⟨single (x i) (wedge k (c.op (x i) ∘ x ∘ i.succAbove)),
          Fibred.single_mem (Fibred.wedge_mem k (c.mem hx i))⟩ : Y.chains k (n + 1)) := Subtype.ext (by
      change (-1 : k) ^ (n + 1) • contract k c.op (wedge k x) = (-1 : k) ^ (n + 1) • Submodule.subtype _ (∑ i, _)
      rw [contract_wedge, map_sum]
      rfl)
    change F _ = 0
    rw [hs, map_smul, map_sum]
    refine (congrArg (_ • ·) ((Finset.sum_congr rfl fun i _ => ?_).trans (h₅ x hx))).trans (smul_zero _)
    rw [map_smul]
    exact congrArg (_ • ·) ((Fibred.exists_value k h' hψ hg).choose_spec (x i) _ (c.mem hx i))

end Values

section Main

/-- The map `k → Z_0` for the family. -/
def unitY {x₀ : Fin 0 → U} (hx₀ : x₀ ∈ L.S 0) : Rep.trivial k K k ⟶ (Rep.resFunctor P.f).obj (L.Z k 0) :=
  (Rep.resFunctor P.f).map (Config.unit k hx₀)

variable {P} in
/-- **The vanishing of the value.** -/
theorem value_eq_zero [Algebra ℚ k] {M : Type u} [AddCommGroup M] [Module k M] {ψ : V → (Fin 4 → W) → M}
    {ψ₀ : (Fin 4 → U) → M} (h : L.GeneralPosition) (h' : ∀ v, (Y.fib v).GeneralPosition)
    (hψ : ∀ v, (Y.fib v).IsCocycle k 3 (ψ v)) (hg : ∀ (g : G) (v x), x ∈ Y.S v 4 → ψ (g • v) (g • x) = ψ v x)
    (hψ₀ : L.IsCocycle k 3 ψ₀) (hP : ∀ x ∈ L.S 4, ψ P.v₀ (P.p ∘ x) = ψ₀ x) {X : Config G V} (c : Contraction X Y)
    (hX : X.GeneralPosition)
    (h₅ : ∀ x ∈ X.S 5, ∑ i : Fin 5, (-1 : k) ^ (i : ℕ) • ψ (x i) (c.op (x i) ∘ x ∘ i.succAbove) = 0)
    {x₀ : Fin 0 → U} (hx₀ : x₀ ∈ L.S 0) {x₁ : Fin 1 → V} (hx₁ : x₁ ∈ X.S 1) (hv : x₁ 0 = P.v₀)
    (hf : ∀ s, P.j s • x₁ = x₁) (w : groupHomology (Rep.trivial k K k) 3) (y : groupHomology (X.Z k 1) 3)
    (hw : Config.classOf k P.j 3 hx₁ hf w = hmap (X.incl k 1) 3 y) :
    Config.value k h hψ₀ (Config.con k h 2 0 (Config.con k h 1 1 (Config.con k h 0 2 (hmap (Config.unit k hx₀) 3
      (KTheory.homologyMap k P.f 3 w))))) = 0 := by
  let t : groupHomology ((Rep.resFunctor P.f).obj (L.Z k 0)) 3 := hmap (P.unitY k hx₀) 3 w
  have e₁ : P.toL k 0 3 t = hmap (Config.unit k hx₀) 3 (KTheory.homologyMap k P.f 3 w) :=
    (Config.hmap_map P.f (P.unitY k hx₀) (𝟙 _) 3 w).trans
      (Config.map_hmap (A := Rep.trivial k K k) (B := Rep.trivial k H k) P.f (𝟙 _) (Config.unit k hx₀) 3 w).symm
  let u : X.C k 1 ⟶ Y.Z k 0 :=
    Rep.ofHom ⟨(contract k c.op).restrict fun z hz v => ⟨c.contract_mem k 0 z hz v, by
        have h₀ := c.contract_mem k 0 z hz v
        have hle : (Y.fib v).chains k 0 ≤ LinearMap.ker (bd k (V := W)) := Submodule.span_le.2 (by
          rintro _ ⟨x, -, rfl⟩
          change bd k (wedge k x) = 0
          rw [wedge_zero, bd_one])
        exact hle h₀⟩,
      fun g => LinearMap.ext fun z => Subtype.ext (contract_rep k c.op c.op_smul g z.1)⟩
  have e₂ : P.toY k 0 3 t = hmap (c.Z k 0) 3 y := by
    have hu : X.incl k 1 ≫ u = c.Z k 0 :=
      Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => Subtype.ext (by
      change contract k c.op z.1 = (-1 : k) ^ 0 • contract k c.op z.1
      rw [pow_zero, one_smul])))
    rw [← hu, hmap_comp, ← hw]
    refine (Config.hmap_map P.j (P.unitY k hx₀) (P.Z k 0) 3 w).trans (Eq.trans ?_
      (Config.map_hmap P.j (Config.classHom k P.j hx₁ hf) u 3 w).symm)
    refine congrArg (fun φ => φ.hom w) (Config.map_congr k (C := Y.Z k 0) 3 rfl _ _ (Subtype.ext ?_))
    change P.lin k ((1 : k) • wedge k x₀) = contract k c.op ((1 : k) • wedge k x₁)
    rw [one_smul, one_smul, contract_wedge, Fin.sum_univ_one, Fin.val_zero, pow_zero, one_smul, hv, wedge_zero, wedge_zero]
    change single P.v₀ (mapHom k P.p 1) = _
    rw [map_one]
  rw [← e₁, ← toL_conK, ← toL_conK, ← toL_conK, ← P.valueY_toY k h h' hψ hg hψ₀ hP, P.toY_conK k h h', P.toY_conK k h h',
    P.toY_conK k h h', e₂, ← c.con_Z k hX h', ← c.con_Z k hX h', ← c.con_Z k hX h']
  exact valueY_contraction k h' hψ hg c hX h₅ _

end Main

end

end FibreMap

end AlternatingChains
