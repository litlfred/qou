import QOU.Transcendental.MathlibExt.SimplexGluing.Covering
import QOU.MathlibExt.PathClass.PathClassEqIff
import Mathlib.Topology.Homotopy.Lifting

/-!
# SimplexGluing: transport of a cocycle along paths

* `Glue.exists_transport`: a cocycle with potentials on a gluing of simplices has a transport along the
  homotopy classes of all paths in the glued space, multiplicative under composition; along a path in one
  simplex it is the quotient of the potentials at the ends.

It is read off from the lifts of paths to the covering space of the cocycle.

Archimedean step: T3 `Glue.exists_transport`
-/

set_option autoImplicit false

open unitInterval Topology CategoryTheory

namespace QOU.Core.SimplexGluing

namespace Glue

variable {T V Γ : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R] [LinearOrder R]
  [IsStrictOrderedRing R] [DenselyOrdered R] [TopologicalSpace R] [OrderTopology R] {c : ℕ}
  {G : Glue T V} [Group Γ]

/-- **Transport of a cocycle along paths.** -/
theorem exists_transport {el : T → V → Γ} {pot : T → Finset V → Γ} (hpot : IsPotential G c el pot)
    (hpt : ∀ t, Continuous (pt G t : Point V R c → Space G R c)) :
    ∃ τ : ∀ {x y : FundamentalGroupoid (Space G R c)}, (x ⟶ y) → Γ,
      (∀ {x y z : FundamentalGroupoid (Space G R c)} (f : x ⟶ y) (g : y ⟶ z),
        τ (f ≫ g) = τ f * τ g) ∧
      ∀ (t : T) (p q : Point V R c) (γ : Path p q),
        τ (pathClass (γ.map (hpt t))) = pot t p.supp * (pot t q.supp)⁻¹ := by
  obtain ⟨hcov, horb, -⟩ := isCoveringMap_proj (R := R) hpot
  -- The sheet of a point of the covering space, corrected by the potential.
  let i : Space (lift G el) R c → Γ :=
    Quot.lift (fun a => a.1.2 * (pot a.1.1 a.2.supp)⁻¹) fun _ _ h => h.sheet hpot
  have hi : ∀ (g : Γ) y, i (g • y) = g * i y := by
    rintro g ⟨a⟩
    exact mul_assoc g a.1.2 _
  have he : ∀ x : Space G R c, ∃ y, proj G el R c y = x ∧ i y = 1 := by
    rintro ⟨a⟩
    exact ⟨pt (lift G el) (a.1, pot a.1 a.2.supp) a.2, rfl, mul_inv_cancel _⟩
  choose e he hie using he
  haveI : ContinuousConstSMul Γ (Space (lift G el) R c) := ⟨fun g => by
    refine continuous_quot_lift _ (continuous_sigma fun a => ?_)
    exact continuous_quot_mk.comp
      (@continuous_sigmaMk (T × Γ) (fun _ => Point V R c) _ (a.1, g * a.2))⟩
  let τ₀ : ∀ {x y : Space G R c}, Path x y → Γ := fun {x _} γ =>
    i (hcov.liftPath γ.toContinuousMap (e x) (γ.source.trans (he x).symm) 1)
  -- The transport can be read off from any lift.
  have key : ∀ {x y : Space G R c} (γ : Path x y) (δ : C(I, Space (lift G el) R c)),
      (∀ t, proj G el R c (δ t) = γ t) → i (δ 1) = i (δ 0) * τ₀ γ := by
    intro x y γ δ hδ
    obtain ⟨g, hg⟩ := (horb (e x) (δ 0)).1 ((he x).trans ((hδ 0).trans γ.source).symm)
    have h1 : (g⁻¹ • δ : C(I, Space (lift G el) R c)) =
        hcov.liftPath γ.toContinuousMap (e x) (γ.source.trans (he x).symm) := by
      refine (hcov.eq_liftPath_iff' _).2 ⟨funext fun t => ?_, ?_⟩
      · exact ((horb _ _).2 ⟨g, smul_inv_smul g (δ t)⟩).trans (hδ t)
      · change g⁻¹ • δ 0 = e x
        rw [← hg, inv_smul_smul]
    have h2 : τ₀ γ = g⁻¹ * i (δ 1) := by
      rw [← hi]; exact congrArg (fun f : C(I, Space (lift G el) R c) => i (f 1)) h1.symm
    have h3 : i (δ 0) = g := by rw [← hg, hi, hie, mul_one]
    rw [h2, h3, mul_inv_cancel_left]
  have hhom : ∀ {x y : Space G R c} (γ γ' : Path x y), γ.Homotopic γ' → τ₀ γ = τ₀ γ' :=
    fun {x y} γ γ' h => congrArg i (hcov.liftPath_apply_one_eq_of_homotopicRel h (e x) _ _)
  have htr : ∀ {x y z : Space G R c} (γ : Path x y) (γ' : Path y z),
      τ₀ (γ.trans γ') = τ₀ γ * τ₀ γ' := by
    intro x y z γ γ'
    let L := hcov.liftPath γ.toContinuousMap (e x) (γ.source.trans (he x).symm)
    have hL : ∀ t, proj G el R c (L t) = γ t := fun t => congrFun (hcov.liftPath_lifts _ _ _) t
    have hL0 : L 0 = e x := hcov.liftPath_zero _ _ _
    let L' := hcov.liftPath γ'.toContinuousMap (L 1)
      (γ'.source.trans (γ.target.symm.trans (hL 1).symm))
    have hL' : ∀ t, proj G el R c (L' t) = γ' t := fun t => congrFun (hcov.liftPath_lifts _ _ _) t
    have hL0' : L' 0 = L 1 := hcov.liftPath_zero _ _ _
    let M : Path (L 0) (L' 1) :=
      (⟨L, rfl, rfl⟩ : Path (L 0) (L 1)).trans ⟨L', hL0', rfl⟩
    have h1 := key (γ.trans γ') M.toContinuousMap fun t => by
      change proj G el R c (M t) = _
      simp only [M, Path.trans_apply]
      split_ifs
      · exact hL _
      · exact hL' _
    have h2 := key γ' L' hL'
    have h3 : i (M 1) = i (M 0) * τ₀ (γ.trans γ') := h1
    rw [M.source, M.target, hL0, hie, one_mul, h2, hL0'] at h3
    exact h3.symm
  refine ⟨fun {x y} f => Quotient.lift (fun γ : Path x.as y.as => τ₀ γ) (fun γ γ' h => hhom γ γ' h) f,
    ?_, ?_⟩
  · rintro x y z ⟨f⟩ ⟨g⟩
    exact htr f g
  · intro t p q γ
    have hc : Continuous fun s : I => pt (lift G el) (t, 1) (γ s) :=
      (continuous_quot_mk.comp
        (@continuous_sigmaMk (T × Γ) (fun _ => Point V R c) _ (t, 1))).comp γ.continuous
    have h1 := key (γ.map (hpt t)) ⟨_, hc⟩ fun s => rfl
    change 1 * (pot t (γ 1).supp)⁻¹ = 1 * (pot t (γ 0).supp)⁻¹ * τ₀ _ at h1
    rw [γ.source, γ.target, one_mul, one_mul] at h1
    change τ₀ (γ.map (hpt t)) = _
    rw [h1, mul_inv_cancel_left]

end Glue

end QOU.Core.SimplexGluing
