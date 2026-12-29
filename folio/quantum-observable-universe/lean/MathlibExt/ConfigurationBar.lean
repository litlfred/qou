import MathlibExt.ConfigurationNaturality
import MathlibExt.GroupHomologyCoefficients

/-!
# Classes of ordered configurations on cycles of the bar complex

Let a group `G` act on a set `V` with a family of lists (an ordered clique complex) whose modules of lists are
acyclic. A linear form `ψ` on lists that vanishes on lists with equal neighbours gives a class on the homology of
`G`.

* `OrderedClique.fullMap_cycClass`: on the class of a cycle `z` of the bar complex the value is the sum of
  `z(g) ψ(v₀, g₁v₀, g₁g₂v₀, …)`.
-/

set_option autoImplicit false

open CategoryTheory groupHomology

universe u

namespace OrderedClique

open Finsupp

section Delta

variable {k G : Type u} [CommRing k] [Group G]

/-- The connecting map on the class of a cycle. -/
theorem δ_cycClass {S : ShortComplex (Rep k G)} (hS : S.ShortExact) {n : ℕ} {z : (Fin (n + 1) → G) →₀ S.X₃}
    (hz : IsCyc S.X₃ (n + 1) z) (y : (Fin (n + 1) → G) →₀ S.X₂) (hy : mapRange.linearMap S.g.hom.toLinearMap y = z)
    (x : (Fin n → G) →₀ S.X₁) (hx : mapRange.linearMap S.f.hom.toLinearMap x = inhomogeneousChains.d S.X₂ n y) :
    ∃ hx' : IsCyc S.X₁ n x, (δ hS (n + 1) n rfl).hom (cycClass hz) = cycClass hx' := by
  have hn : (ComplexShape.down ℕ).next (n + 1) = n := by simp
  have hz' : (inhomogeneousChains S.X₃).d (n + 1) n z = 0 := by
    have := hz
    rwa [IsCyc, hn] at this
  rw [← inhomogeneousChains.d_def] at hx
  have hx' : IsCyc S.X₁ n x := by
    exact (map_chainsFunctor_shortExact hS).d_eq_zero_of_f_eq_d_apply (n + 1) n y x ((LinearMap.congr_fun (chainsMap_id_f_hom_eq_mapRange n S.f) x).trans hx) _
  refine ⟨hx', ?_⟩
  have e := δ_apply hS (i := n + 1) (j := n) rfl z hz' y (by rw [← hy]; simp) x hx
  refine Eq.trans (congrArg (δ hS (n + 1) n rfl).hom (congrArg (π S.X₃ (n + 1)) ?_)) e
  refine (ModuleCat.mono_iff_injective (iCycles S.X₃ (n + 1))).1 inferInstance ?_
  rw [iCycles_cycClass, iCycles_mk]

/-- The image of the class of a cycle under a map of representations. -/
theorem map_cycClass {A A' : Rep k G} (f : A ⟶ A') {n : ℕ} {z : (Fin n → G) →₀ A} (hz : IsCyc A n z) :
    ∃ hz' : IsCyc A' n (mapRange.linearMap f.hom.toLinearMap z),
      ((functor k G n).map f).hom (cycClass hz) = cycClass hz' := by
  have e : mapRange.linearMap f.hom.toLinearMap z = (chainsMap (MonoidHom.id G) f).f n z :=
    (LinearMap.congr_fun (chainsMap_id_f_hom_eq_mapRange n f) z).symm
  have hz' : IsCyc A' n (mapRange.linearMap f.hom.toLinearMap z) := by
    rw [IsCyc, e]
    refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((chainsMap (MonoidHom.id G) f).comm n _)) z).trans ?_
    exact (congrArg ((chainsMap (MonoidHom.id G) f).f _) hz).trans (map_zero _)
  refine ⟨hz', ?_⟩
  refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    (HomologicalComplex.homologyπ_naturality (chainsMap (MonoidHom.id G) f) n)) _).trans ?_
  refine congrArg (π A' n) ((ModuleCat.mono_iff_injective (iCycles A' n)).1 inferInstance ?_)
  rw [iCycles_cycClass, e]
  refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    (HomologicalComplex.cyclesMap_i (chainsMap (MonoidHom.id G) f) n)) _).trans ?_
  exact congrArg ((chainsMap (MonoidHom.id G) f).f n) (iCycles_cycClass hz)

/-- The bar differential commutes with a change of coefficients. -/
theorem d_mapRange {A A' : Rep k G} (f : A ⟶ A') (n : ℕ) (z : (Fin (n + 1) → G) →₀ A) :
    inhomogeneousChains.d A' n (mapRange.linearMap f.hom.toLinearMap z) =
      mapRange.linearMap f.hom.toLinearMap (inhomogeneousChains.d A n z) := by
  have e₁ := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((chainsMap (MonoidHom.id G) f).comm (n + 1) n)) z
  have e₂ (i : ℕ) (w) := LinearMap.congr_fun (chainsMap_id_f_hom_eq_mapRange i f) w
  rw [inhomogeneousChains.d_def, inhomogeneousChains.d_def] at e₁
  exact (congrArg _ (e₂ (n + 1) z).symm).trans (e₁.trans (e₂ n _))

/-- The class of a cycle of degree `0`. -/
theorem cycClass_zero {A : Rep k G} {z : (Fin 0 → G) →₀ A} (hz : IsCyc A 0 z) :
    cycClass hz = (H0π A).hom (z default) := by
  refine congrArg (π A 0) ((ModuleCat.mono_iff_injective (iCycles A 0)).1 inferInstance ?_)
  rw [iCycles_cycClass]
  refine Eq.symm ((LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (cyclesIso₀_inv_comp_iCycles A)) (z default)).trans ?_)
  refine (chainsIso₀ A).toLinearEquiv.injective ?_
  refine ((chainsIso₀ A).toLinearEquiv.apply_symm_apply (z default)).trans ?_
  rfl

end Delta

section Bar

variable {k G V : Type u} [CommRing k] [Group G] [MulAction G V] (v₀ : V)

/-- The list `v₀, g_m⁻¹ v₀, …, (g_1 ⋯ g_m)⁻¹ v₀` followed by the translates of a list. -/
def front : ∀ m : ℕ, List V → (Fin m → G) → List V
  | 0, u, _ => v₀ :: u
  | m + 1, u, g => front m ((v₀ :: u).map ((g 0)⁻¹ • ·)) (Fin.tail g)

/-- A list with two equal neighbours. -/
def Degenerate (l : List V) : Prop := ∃ l₁ a l₂, l = l₁ ++ a :: a :: l₂

omit [Group G] [MulAction G V] in
theorem Degenerate.cons {l : List V} (h : Degenerate l) (a : V) : Degenerate (a :: l) := by
  obtain ⟨l₁, b, l₂, rfl⟩ := h
  exact ⟨a :: l₁, b, l₂, rfl⟩

omit [Group G] [MulAction G V] in
theorem Degenerate.map {l : List V} (h : Degenerate l) (f : V → V) : Degenerate (l.map f) := by
  obtain ⟨l₁, b, l₂, rfl⟩ := h
  exact ⟨l₁.map f, f b, l₂.map f, by simp⟩

theorem Degenerate.front : ∀ (m : ℕ) {l : List V} (_ : Degenerate l) (g : Fin m → G), Degenerate (front v₀ m l g)
  | 0, _, h, _ => h.cons v₀
  | m + 1, _, h, _ => Degenerate.front m ((h.cons v₀).map _) _

theorem degenerate_front_cons : ∀ (m : ℕ) (u : List V) (g : Fin m → G), Degenerate (front v₀ m (v₀ :: u) g)
  | 0, u, _ => ⟨[], v₀, u, rfl⟩
  | m + 1, u, _ => Degenerate.front v₀ m (Degenerate.map ⟨[], v₀, u, rfl⟩ _) _

variable {M : Type u} [AddCommGroup M] [Module k M] (ψ : List V → M)

/-- The values of `ψ` on a chain of `G` with coefficients in the chains of lists. -/
noncomputable def barValue (m : ℕ) (W : Submodule k (List V →₀ k)) : ((Fin m → G) →₀ W) →ₗ[k] M :=
  Finsupp.lsum k fun g => linearCombination k (fun u => ψ (front v₀ m u g)) ∘ₗ W.subtype

/-- The bar value on a single element. -/
theorem barValue_single (m : ℕ) (W : Submodule k (List V →₀ k)) (g : Fin m → G) (a : W) :
    barValue v₀ ψ m W (single g a) = linearCombination k (fun u => ψ (front v₀ m u g)) a.1 := by
  rw [barValue, Finsupp.lsum_single]; rfl

/-- The cone with vertex `v₀`. -/
noncomputable def coneMap (i : ℕ) : cyc k (Set.univ : Set (List V)) i →ₗ[k] supported k k (lev (Set.univ : Set (List V)) (i + 1)) :=
  (app k [v₀]).restrict fun _ hz => app_mem (B := lev Set.univ (i + 1))
    (fun l hl => ⟨trivial, by rw [List.length_append, hl.2, List.length_singleton, add_comm]⟩) hz.1

omit [Group G] [MulAction G V] in
theorem bdry_coneMap {i : ℕ} (a : cyc k (Set.univ : Set (List V)) i) : bdry k V (coneMap v₀ i a).1 = a.1 := by
  change bdry k V (app k [v₀] a.1) = a.1
  rw [bdry_cons, LinearMap.mem_ker.1 a.2.2, map_zero, sub_zero]

theorem univ_smul (g : G) (l : List V) (_ : l ∈ (Set.univ : Set (List V))) : l.map (g • ·) ∈ (Set.univ : Set (List V)) := trivial

theorem barValue_d {ψ : List V → M} (hψ : ∀ l, Degenerate l → ψ l = 0) {i m : ℕ}
    (x : (Fin (m + 1) → G) →₀ cyc k (Set.univ : Set (List V)) i) :
    barValue v₀ ψ m (supported k k (lev (Set.univ : Set (List V)) (i + 1)))
        ((inhomogeneousChains.d (chainRep k (univ_smul (G := G) (V := V)) (i + 1)) m).hom (mapRange.linearMap (coneMap v₀ i) x)) =
      barValue v₀ ψ (m + 1) (cyc k (Set.univ : Set (List V)) i) x := by
  refine LinearMap.congr_fun (f := barValue v₀ ψ m (supported k k (lev (Set.univ : Set (List V)) (i + 1))) ∘ₗ
    (inhomogeneousChains.d (chainRep k (univ_smul (G := G) (V := V)) (i + 1)) m).hom ∘ₗ
    mapRange.linearMap (coneMap v₀ i)) (g := barValue v₀ ψ (m + 1) (cyc k (Set.univ : Set (List V)) i))
    (Finsupp.lhom_ext fun g a => ?_) x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, mapRange.linearMap_apply, mapRange_single]
  refine (congrArg (barValue v₀ ψ m (supported k k (lev (Set.univ : Set (List V)) (i + 1))))
    (inhomogeneousChains.d_single (A := chainRep k (univ_smul (G := G) (V := V)) (i + 1)) m g (coneMap v₀ i a))).trans ?_
  rw [map_add, map_sum, barValue_single]
  have h₀ (h : Fin m → G) : barValue v₀ ψ m (supported k k (lev (Set.univ : Set (List V)) (i + 1))) (single h (coneMap v₀ i a)) = 0 := by
    rw [barValue_single]
    change linearCombination k _ (lmapDomain k k ([v₀] ++ ·) a.1) = 0
    rw [lmapDomain_apply, linearCombination_mapDomain]
    have e : (fun u => ψ (front v₀ m u h)) ∘ ([v₀] ++ ·) = 0 := funext fun u => hψ _ (degenerate_front_cons v₀ m u h)
    rw [e, linearCombination_zero, LinearMap.zero_apply]
  rw [Finset.sum_eq_zero fun j _ => by rw [map_smul, h₀, smul_zero], add_zero, barValue_single]
  change linearCombination k _ (lmapDomain k k (List.map ((g 0)⁻¹ • ·)) (lmapDomain k k ([v₀] ++ ·) a.1)) = _
  rw [lmapDomain_apply, lmapDomain_apply, linearCombination_mapDomain, linearCombination_mapDomain]
  rfl

/-- The iterated connecting map does not change the values. -/
theorem exists_iterCon [Nonempty V] {ψ : List V → M} (hψ : ∀ l, Degenerate l → ψ l = 0) : ∀ (n m p : ℕ) (hp : p = m + n)
    (h : ∀ i < n, Acyc k (Set.univ : Set (List V)) i)
    (x : (Fin p → G) →₀ cycRep k (univ_smul (G := G) (V := V)) 0) (hx : IsCyc (cycRep k (univ_smul (G := G) (V := V)) 0) p x),
    ∃ (x' : (Fin m → G) →₀ cycRep k (univ_smul (G := G) (V := V)) n) (hx' : IsCyc (cycRep k (univ_smul (G := G) (V := V)) n) m x'),
      (iterCon k univ_sublistClosed (univ_smul (G := G) (V := V)) n h m p hp).hom (cycClass hx) = cycClass hx' ∧
      barValue v₀ ψ m (cyc k (Set.univ : Set (List V)) n) x' = barValue v₀ ψ p (cyc k (Set.univ : Set (List V)) 0) x
  | 0, m, p, hp, _, x, hx => by
    obtain rfl : p = m := hp
    exact ⟨x, hx, rfl, rfl⟩
  | n + 1, m, p, hp, h, x, hx => by
    obtain ⟨y, hy, e, hv⟩ := exists_iterCon hψ n (m + 1) p (by omega) (fun i hi => h i (by omega)) x hx
    have hS := cycSequence_shortExact k univ_sublistClosed (univ_smul (G := G) (V := V)) (h n (by omega))
    have hz' : inhomogeneousChains.d (cycRep k (univ_smul (G := G) (V := V)) n) m y = 0 := by
      have := hy
      rwa [IsCyc, show (ComplexShape.down ℕ).next (m + 1) = m by simp, inhomogeneousChains.d_def] at this
    let w : (Fin (m + 1) → G) →₀ chainRep k (univ_smul (G := G) (V := V)) (n + 1) := mapRange.linearMap (coneMap v₀ n) y
    have hw : mapRange.linearMap (toCyc k univ_sublistClosed (univ_smul (G := G) (V := V)) n).hom.toLinearMap w = y :=
      Finsupp.ext fun g => Subtype.ext (bdry_coneMap v₀ (y g))
    have hd (g : Fin m → G) : bdry k V (inhomogeneousChains.d (chainRep k (univ_smul (G := G) (V := V)) (n + 1)) m w g).1 = 0 := by
      have e := (d_mapRange (toCyc k univ_sublistClosed (univ_smul (G := G) (V := V)) n) m w).symm.trans
        ((congrArg _ hw).trans hz')
      exact congrArg Subtype.val (DFunLike.congr_fun e g)
    let x' : (Fin m → G) →₀ cycRep k (univ_smul (G := G) (V := V)) (n + 1) :=
      Finsupp.onFinset (inhomogeneousChains.d (chainRep k (univ_smul (G := G) (V := V)) (n + 1)) m w).support
        (fun g => ⟨(inhomogeneousChains.d (chainRep k (univ_smul (G := G) (V := V)) (n + 1)) m w g).1,
          (inhomogeneousChains.d (chainRep k (univ_smul (G := G) (V := V)) (n + 1)) m w g).2, hd g⟩)
        (fun g hg => Finsupp.mem_support_iff.2 fun h₀ => hg (by
          have h₁ := congrArg Subtype.val h₀
          exact Subtype.ext h₁))
    have hx₀ : mapRange.linearMap (cycIncl k (univ_smul (G := G) (V := V)) (n + 1)).hom.toLinearMap x' =
        inhomogeneousChains.d (chainRep k (univ_smul (G := G) (V := V)) (n + 1)) m w := Finsupp.ext fun g => rfl
    obtain ⟨hx', e'⟩ := δ_cycClass hS hy w hw x' hx₀
    refine ⟨x', hx', (congrArg (δ hS (m + 1) m rfl).hom e).trans e', ?_⟩
    rw [← hv, ← barValue_d v₀ hψ y]
    refine Eq.trans ?_ (congrArg (barValue v₀ ψ m (supported k k (lev (Set.univ : Set (List V)) (n + 1)))) hx₀)
    rw [barValue, barValue, Finsupp.lsum_apply, Finsupp.lsum_apply, mapRange.linearMap_apply,
      Finsupp.sum_mapRange_index fun _ => map_zero _]
    rfl

/-- **The map given by a cocycle on configurations, on group cycles.** -/
theorem fullMap_cycClass [Nonempty V] {n : ℕ} {ψ : List V → M} (h : IsCocycle k G Set.univ n ψ)
    (hψ : ∀ l, Degenerate l → ψ l = 0) {z : (Fin n → G) →₀ k} (hz : IsCyc (Rep.trivial k G k) n z) :
    fullMap h (cycClass hz) = linearCombination k (fun g => ψ (front v₀ n [] g)) z := by
  let N := nilHom k (univ_smul (G := G) (V := V)) trivial
  obtain ⟨hz₁, e₁⟩ := map_cycClass N hz
  obtain ⟨x, hx, e₂, hv⟩ := exists_iterCon v₀ hψ n 0 n (by omega) (fun i _ => acyc_univ i) _ hz₁
  have hφ := (exists_cycValue univ_sublistClosed (univ_smul (G := G) (V := V)) h (acyc_univ n)
    (acyc_univ (n + 1))).choose_spec
  have e₅ : fullMap h (cycClass hz) = (exists_cycValue univ_sublistClosed (univ_smul (G := G) (V := V)) h (acyc_univ n)
      (acyc_univ (n + 1))).choose.hom (x default) := by
    rw [← coinv_π, ← cycClass_zero hx, ← e₂, ← e₁]
    rfl
  rw [e₅]
  have hc : (toCyc k univ_sublistClosed (univ_smul (G := G) (V := V)) n).hom (coneMap v₀ n (x default)) = x default :=
    Subtype.ext (bdry_coneMap v₀ (x default))
  refine (congrArg _ hc.symm).trans ((congrArg (fun F => F.hom (coneMap v₀ n (x default))) hφ).trans ?_)
  change linearCombination k ψ (lmapDomain k k ([v₀] ++ ·) (x default).1) = _
  rw [lmapDomain_apply, linearCombination_mapDomain]
  have e₃ : x = single default (x default) := Finsupp.ext fun g => by rw [Subsingleton.elim g default, single_eq_same]
  have e₄ : barValue v₀ ψ 0 (cyc k (Set.univ : Set (List V)) n) x = linearCombination k (ψ ∘ ([v₀] ++ ·)) (x default).1 := by
    conv_lhs => rw [e₃]
    exact barValue_single v₀ ψ 0 _ default _
  rw [← e₄]
  refine hv.trans ?_
  rw [barValue, Finsupp.lsum_apply, mapRange.linearMap_apply, Finsupp.sum_mapRange_index fun _ => map_zero _,
    linearCombination_apply]
  refine Finsupp.sum_congr fun g _ => ?_
  change linearCombination k _ (single [] (z g)) = _
  rw [linearCombination_single]

end Bar

end OrderedClique
