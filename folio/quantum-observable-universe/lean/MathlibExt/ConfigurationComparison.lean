import MathlibExt.ConfigurationSequence
import MathlibExt.ConfigurationValue
import MathlibExt.GroupHomologyCoefficients

/-!
# Chains on lists and alternating chains

Let a group `G` act on sets `V` and `W`, let `T` be a set of lists of elements of `V` closed under sublists, and let
`X` be a family of configurations in `W`. An equivariant map `p : V → W` that takes the lists in `T` to configurations
gives a map from the chains on `T` with coefficients in a ring `k₀` to the alternating chains on `X` with coefficients
in a `k₀`-algebra `k`.

* `ConfigurationComparison.Comparison`: these data.
* `Comparison.coeffMap_δ_cyc`: the map commutes with the connecting maps in group homology.
* `Comparison.value_coeffMap`: it is compatible with the linear maps given by cocycles.
-/

open CategoryTheory Finsupp groupHomology AlternatingChains AlternatingChains.Config

universe u

namespace ConfigurationComparison

variable {k₀ k G V W : Type u} [CommRing k₀] [CommRing k] [Algebra k₀ k] [Group G] [MulAction G V] [MulAction G W]

/-- An equivariant map that takes the lists in `T` to configurations of `X`. -/
structure Comparison (T : Set (List V)) (X : Config G W) where
  /-- The map on points. -/
  pt : V → W
  pt_smul (g : G) (v : V) : pt (g • v) = g • pt v
  mem {l : List V} : l ∈ T → pt ∘ l.get ∈ X.S l.length

noncomputable section

section Chains

variable (k) in
/-- The alternating chain of a list of points. -/
def listWedge (p : V → W) : List V → Chains k W
  | [] => 1
  | v :: l => pt k (p v) * listWedge p l

theorem listWedge_eq (p : V → W) : ∀ l : List V, listWedge k p l = wedge k (p ∘ l.get)
  | [] => (wedge_zero k _).symm
  | v :: l => by
    have h : p ∘ (v :: l).get = (Fin.cons (p v) (p ∘ l.get) : Fin (l.length + 1) → W) :=
      funext fun i => Fin.cases rfl (fun _ => rfl) i
    rw [listWedge, listWedge_eq p l, ← wedge_cons]
    exact congrArg (wedge k) h.symm

variable (k₀ k) in
/-- The map from chains on lists to alternating chains. -/
def toChains (p : V → W) : (List V →₀ k₀) →+ Chains k W :=
  liftAddHom fun l => (LinearMap.toSpanSingleton k _ (listWedge k p l)).toAddMonoidHom.comp
    (algebraMap k₀ k).toAddMonoidHom

theorem toChains_single (p : V → W) (l : List V) (c : k₀) :
    toChains k₀ k p (single l c) = algebraMap k₀ k c • listWedge k p l := liftAddHom_apply_single _ _ _

theorem toChains_smul (p : V → W) (c : k₀) (z : List V →₀ k₀) :
    toChains k₀ k p (c • z) = algebraMap k₀ k c • toChains k₀ k p z := by
  induction z using Finsupp.induction_linear with
  | zero => rw [smul_zero, map_zero, smul_zero]
  | add x y hx hy => rw [smul_add, map_add, map_add, hx, hy, smul_add]
  | single l d => rw [smul_single, toChains_single, toChains_single, smul_eq_mul, map_mul, mul_smul]

theorem toChains_app (p : V → W) (v : V) (z : List V →₀ k₀) :
    toChains k₀ k p (OrderedClique.app k₀ [v] z) = pt k (p v) * toChains k₀ k p z := by
  induction z using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, mul_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, hx, hy, mul_add]
  | single l d => rw [OrderedClique.app_single, toChains_single, toChains_single, mul_smul_comm]; rfl

theorem bd_listWedge (p : V → W) : ∀ l : List V,
    bd k (listWedge k p l) = toChains k₀ k p (OrderedClique.bdryList k₀ l)
  | [] => by rw [listWedge, bd_one, OrderedClique.bdryList, map_zero]
  | v :: l => by
    rw [listWedge, bd_pt_mul, bd_listWedge p l, OrderedClique.bdryList, map_sub, toChains_app, toChains_single, map_one,
      one_smul]

theorem bd_toChains (p : V → W) (z : List V →₀ k₀) :
    bd k (toChains k₀ k p z) = toChains k₀ k p (OrderedClique.bdry k₀ V z) := by
  induction z using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero, map_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | single l d => rw [toChains_single, map_smul, OrderedClique.bdry_single, toChains_smul, bd_listWedge (k₀ := k₀)]

end Chains

namespace Comparison

variable {T : Set (List V)} {X : Config G W} (P : Comparison T X)

theorem rep_listWedge (g : G) : ∀ l : List V,
    rep k G W g (listWedge k P.pt l) = listWedge k P.pt (l.map (g • ·))
  | [] => map_one (mapHom k (g • · : W → W))
  | v :: l => by
    refine (map_mul (mapHom k (g • · : W → W)) _ _).trans (congrArg₂ (· * ·) ?_ (rep_listWedge g l))
    rw [mapHom_pt, P.pt_smul]

theorem rep_toChains (g : G) (z : List V →₀ k₀) :
    toChains k₀ k P.pt (OrderedClique.listRep k₀ G V g z) = rep k G W g (toChains k₀ k P.pt z) := by
  induction z using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | single l d => rw [OrderedClique.listRep_single, toChains_single, toChains_single, map_smul, P.rep_listWedge]

theorem listWedge_mem {l : List V} (hl : l ∈ T) : listWedge k P.pt l ∈ X.chains k l.length := by
  rw [listWedge_eq]
  exact wedge_mem k (P.mem hl)

variable (k₀ k)

theorem toChains_mem {n : ℕ} {z : List V →₀ k₀} (hz : z ∈ supported k₀ k₀ (OrderedClique.lev T n)) :
    toChains k₀ k P.pt z ∈ X.chains k n := by
  rw [toChains, liftAddHom_apply]
  refine Submodule.sum_mem _ fun l hl => Submodule.smul_mem _ _ ?_
  obtain ⟨h, rfl⟩ := hz hl
  exact P.listWedge_mem h

variable (hG : ∀ g : G, ∀ l ∈ T, l.map (g • ·) ∈ T)

/-- The map on chains. -/
def C (n : ℕ) : OrderedClique.chainRep k₀ hG n →+ X.C k n where
  toFun z := ⟨toChains k₀ k P.pt z.1, P.toChains_mem k₀ k z.2⟩
  map_zero' := Subtype.ext (map_zero (toChains k₀ k P.pt))
  map_add' x y := Subtype.ext (map_add (toChains k₀ k P.pt) x.1 y.1)

/-- The map on cycles. -/
def Z (n : ℕ) : OrderedClique.cycRep k₀ hG n →+ X.Z k n where
  toFun z := ⟨toChains k₀ k P.pt z.1, P.toChains_mem k₀ k z.2.1, by
    change bd k _ = 0
    rw [bd_toChains, LinearMap.mem_ker.1 z.2.2, map_zero]⟩
  map_zero' := Subtype.ext (map_zero (toChains k₀ k P.pt))
  map_add' x y := Subtype.ext (map_add (toChains k₀ k P.pt) x.1 y.1)

theorem chains_rho (n : ℕ) (g : G) (a) : P.C k₀ k hG n ((OrderedClique.chainRep k₀ hG n).ρ g a) =
    (X.C k n).ρ g (P.C k₀ k hG n a) := Subtype.ext (P.rep_toChains g a.1)

theorem cycles_rho (n : ℕ) (g : G) (a) : P.Z k₀ k hG n ((OrderedClique.cycRep k₀ hG n).ρ g a) =
    (X.Z k n).ρ g (P.Z k₀ k hG n a) := Subtype.ext (P.rep_toChains g a.1)

variable (hT : OrderedClique.SublistClosed T)

/-- **The comparison commutes with the connecting maps.** -/
theorem coeffMap_δ_cyc {n : ℕ} (hA : OrderedClique.Acyc k₀ T n) (h : X.GeneralPosition) (q : ℕ) (x) :
    coeffMap (P.Z k₀ k hG (n + 1)) (P.cycles_rho k₀ k hG (n + 1)) q
      ((δ (OrderedClique.cycSequence_shortExact k₀ hT hG hA) (q + 1) q rfl).hom x) =
        con k h n q (coeffMap (P.Z k₀ k hG n) (P.cycles_rho k₀ k hG n) (q + 1) x) :=
  coeffMap_δ (OrderedClique.cycSequence_shortExact k₀ hT hG hA) (sequence_shortExact k h n)
    (P.cycles_rho k₀ k hG (n + 1)) (P.chains_rho k₀ k hG (n + 1)) (P.cycles_rho k₀ k hG n) (fun _ => rfl)
    (fun a => Subtype.ext (bd_toChains P.pt a.1).symm) q x

theorem algebraMap_rho (g : G) (a : k₀) : (algebraMap k₀ k).toAddMonoidHom ((Rep.trivial k₀ G k₀).ρ g a) =
    (Rep.trivial k G k).ρ g ((algebraMap k₀ k).toAddMonoidHom a) := rfl

variable (G) in
/-- The change of coefficients for trivial coefficients. -/
def scalarMap (q : ℕ) : groupHomology (Rep.trivial k₀ G k₀) q →+ groupHomology (Rep.trivial k G k) q :=
  coeffMap (A := Rep.trivial k₀ G k₀) (B := Rep.trivial k G k) (algebraMap k₀ k).toAddMonoidHom
    (algebraMap_rho k₀ k) q

theorem coeffMap_nil {x₀ : Fin 0 → W} (hx₀ : x₀ ∈ X.S 0) (h₀ : [] ∈ T) (q : ℕ) (x) :
    coeffMap (P.Z k₀ k hG 0) (P.cycles_rho k₀ k hG 0) q (hmap (OrderedClique.nilHom k₀ hG h₀) q x) =
      hmap (unit k hx₀) q (scalarMap k₀ k G q x) :=
  coeffMap_hmap (A := Rep.trivial k₀ G k₀) (B := Rep.trivial k G k) _ _ q _ _ _ (fun c => Subtype.ext (by
    change toChains k₀ k P.pt (single [] c) = algebraMap k₀ k c • wedge k x₀
    rw [toChains_single, wedge_zero]
    rfl)) x

section Value

variable {M₀ M : Type u} [AddCommGroup M₀] [Module k₀ M₀] [AddCommGroup M] [Module k M] [Algebra ℚ k]

omit [Algebra ℚ k] in
/-- A linear map on alternating chains is determined on the image of the chains on lists by its values on lists. -/
theorem apply_C {n : ℕ} {ψ₀ : List V → M₀} (τ : M₀ →+ M) (hτ : ∀ (c : k₀) m, τ (c • m) = algebraMap k₀ k c • τ m)
    (F : X.C k n →ₗ[k] M) (hF : ∀ l (hl : l ∈ OrderedClique.lev T n),
      F (P.C k₀ k hG n ⟨single l 1, single_mem_supported k₀ 1 hl⟩) = τ (ψ₀ l)) {w : List V →₀ k₀}
    (hw : w ∈ supported k₀ k₀ (OrderedClique.lev T n)) :
    F (P.C k₀ k hG n ⟨w, hw⟩) = τ (OrderedClique.value k₀ ψ₀ w) := by
  have hw' := hw
  rw [supported_eq_span_single] at hw'
  induction hw' using Submodule.span_induction with
  | mem w hw' =>
    obtain ⟨l, hl, rfl⟩ := hw'
    rw [linearCombination_single, one_smul]
    exact hF l hl
  | zero => 
    have e : P.C k₀ k hG n ⟨0, hw⟩ = 0 := Subtype.ext (map_zero (toChains k₀ k P.pt))
    exact (congrArg F e).trans ((map_zero F).trans
      ((congrArg τ (map_zero _)).trans (map_zero τ)).symm)
  | add x y hx hy h₁ h₂ =>
    rw [← supported_eq_span_single] at hx hy
    rw [map_add, map_add, ← h₁ hx, ← h₂ hy]
    have e : P.C k₀ k hG n ⟨x + y, hw⟩ = P.C k₀ k hG n ⟨x, hx⟩ + P.C k₀ k hG n ⟨y, hy⟩ :=
      Subtype.ext (map_add (toChains k₀ k P.pt) x y)
    exact (congrArg F e).trans (map_add F _ _)
  | smul c x hx h₁ =>
    rw [← supported_eq_span_single] at hx
    rw [map_smul, hτ, ← h₁ hx]
    have e : P.C k₀ k hG n ⟨c • x, hw⟩ = algebraMap k₀ k c • P.C k₀ k hG n ⟨x, hx⟩ :=
      Subtype.ext (toChains_smul P.pt c x)
    exact (congrArg F e).trans (map_smul F _ _)

/-- **The comparison is compatible with cocycles.** -/
theorem value_coeffMap {n : ℕ} {ψ₀ : List V → M₀} {ψ : (Fin (n + 1) → W) → M} (τ : M₀ →+ M)
    (hτ : ∀ (c : k₀) m, τ (c • m) = algebraMap k₀ k c • τ m) (h₀ : OrderedClique.IsCocycle k₀ G T n ψ₀)
    (h : X.IsCocycle k n ψ) (hX : X.GeneralPosition) (h₁ : OrderedClique.Acyc k₀ T n)
    (h₂ : OrderedClique.Acyc k₀ T (n + 1))
    (hψ : ∀ l (hl : l ∈ OrderedClique.lev T (n + 1)), τ (ψ₀ l) = ψ (fun i => P.pt (l.get (i.cast hl.2.symm)))) (y) :
    value k hX h (coeffMap (P.Z k₀ k hG n) (P.cycles_rho k₀ k hG n) 0 y) =
      τ (OrderedClique.coinv k₀ _ (OrderedClique.exists_cycValue hT hG h₀ h₁ h₂).choose y) := by
  obtain ⟨a, rfl⟩ := (ModuleCat.epi_iff_surjective (H0π _)).1 inferInstance y
  obtain ⟨w, hw, hwa⟩ := h₁ a.1 a.2.1 a.2.2
  have ha : (OrderedClique.toCyc k₀ hT hG n).hom.hom ⟨w, hw⟩ = a := Subtype.ext hwa
  have hφ := (OrderedClique.exists_cycValue hT hG h₀ h₁ h₂).choose_spec
  rw [coeffMap_H0π, OrderedClique.coinv_π, ← ha]
  refine Eq.trans ?_ (congrArg τ (congrArg (fun F => F.hom.hom ⟨w, hw⟩) hφ)).symm
  change _ = τ (OrderedClique.value k₀ ψ₀ w)
  let F : X.chains k (n + 1) →ₗ[k] M := value k hX h ∘ₗ (H0π (X.Z k n)).hom ∘ₗ (X.toZ k n).hom.hom
  have hF : value k hX h ((H0π (X.Z k n)).hom (P.Z k₀ k hG n ((OrderedClique.toCyc k₀ hT hG n).hom.hom ⟨w, hw⟩))) =
      F (P.C k₀ k hG (n + 1) ⟨w, hw⟩) :=
    congrArg (fun z => value k hX h ((H0π (X.Z k n)).hom z)) (Subtype.ext (bd_toChains P.pt w).symm)
  refine hF.trans ?_
  refine P.apply_C k₀ k hG τ hτ F (fun l hl => ?_) hw
  rw [hψ l hl]
  have hx : (fun i : Fin (n + 1) => P.pt (l.get (i.cast hl.2.symm))) ∈ X.S (n + 1) ∧
      listWedge k P.pt l = wedge k (fun i : Fin (n + 1) => P.pt (l.get (i.cast hl.2.symm))) := by
    obtain ⟨hl, hn⟩ := hl
    generalize n + 1 = m at hn ⊢
    subst hn
    exact ⟨P.mem hl, listWedge_eq P.pt l⟩
  refine Eq.trans (congrArg F (Subtype.ext ?_)) (value_bdClass k hX h hx.1)
  change toChains k₀ k P.pt (single l 1) = _
  rw [toChains_single, map_one, one_smul]
  exact hx.2

end Value

end Comparison

end

end ConfigurationComparison
