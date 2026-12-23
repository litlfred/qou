import QOU.Transcendental.MathlibExt.SingularLoops
import Mathlib.Topology.Homotopy.Lifting

/-!
# The fundamental group of a quotient by a free action

Let a group `G` act on a simply connected space `E`, freely and transitively on the fibres of a
covering `p : E → X`. Then `π₁(X)` is `G` (`TopCat.deckEquiv`): an element `g` corresponds to the
image of a path from `g • e` to `e`.
-/

open CategoryTheory SSet Topology unitInterval

universe u v

namespace TopCat

variable {G : Type v} [Group G] {E X : TopCat.{u}} [MulAction G E] [ContinuousConstSMul G E]
  (p : E ⟶ X) (orb : ∀ x y, p x = p y ↔ ∃ g : G, g • x = y) (e : E)

/-- The image of a path between two points of an orbit, as a loop. -/
def orbitLoop {g : G} (γ : Path e (g • e)) : Path (p e) (p e) :=
  (γ.map p.hom.continuous).cast rfl ((orb e (g • e)).2 ⟨g, rfl⟩)

variable [SimplyConnectedSpace E]

omit [ContinuousConstSMul G E] in
theorem orbitLoop_homotopic {g : G} (γ γ' : Path e (g • e)) :
    (orbitLoop p orb e γ).Homotopic (orbitLoop p orb e γ') :=
  (SimplyConnectedSpace.paths_homotopic γ γ').map p.hom

/-- A path from `e` to `g • e`, moved by `h`. -/
def translatePath {g : G} (h : G) (γ : Path e (g • e)) : Path (h • e) ((h * g) • e) :=
  (γ.map (continuous_const_smul h)).cast rfl (mul_smul h g e)

/-- The class of the image of a path from `e` to `g • e`. -/
noncomputable def orbitClass (g : G) : KanPi (singVertex (p e)) 0 :=
  KanPi.mk (arc (orbitLoop p orb e (PathConnectedSpace.somePath e (g • e))))

omit [ContinuousConstSMul G E] in
theorem orbitClass_eq {g : G} (γ : Path e (g • e)) :
    orbitClass p orb e g = KanPi.mk (arc (orbitLoop p orb e γ)) :=
  mk_arc_eq (orbitLoop_homotopic p orb e _ _)

theorem orbitClass_mul (g h : G) :
    orbitClass p orb e g * orbitClass p orb e h = orbitClass p orb e (h * g) := by
  let γ := PathConnectedSpace.somePath e (g • e)
  let δ := PathConnectedSpace.somePath e (h • e)
  let γ' := translatePath e h γ
  rw [orbitClass_eq p orb e (δ.trans γ')]
  refine (KanPi.isProd_iff.mp (arc_trans (orbitLoop p orb e γ) (orbitLoop p orb e δ))).trans ?_
  refine congrArg (fun α => KanPi.mk (arc α)) (Path.ext (funext fun t => ?_))
  have key : ∀ s, p (h • γ s) = p (γ s) := fun s => ((orb (γ s) (h • γ s)).2 ⟨h, rfl⟩).symm
  change (Path.trans _ _) t = p ((Path.trans _ _) t)
  rw [Path.trans_apply, Path.trans_apply]
  split_ifs
  · rfl
  · exact (key _).symm

/-- The homomorphism from the group to the fundamental group. -/
noncomputable def deckHom : G →* KanPi (singVertex (p e)) 0 :=
  MonoidHom.mk' (fun g => orbitClass p orb e g⁻¹) fun g h =>
    (congrArg (orbitClass p orb e) (mul_inv_rev g h)).trans (orbitClass_mul p orb e g⁻¹ h⁻¹).symm

variable {p} (hp : IsCoveringMap p) (free : ∀ (g : G) (x : E), g • x = x → g = 1)

include hp free in
omit [ContinuousConstSMul G E] in
theorem eq_one_of_orbitClass {g : G} (h : orbitClass p orb e g = 1) : g = 1 := by
  let γ := PathConnectedSpace.somePath e (g • e)
  obtain ⟨H⟩ : (orbitLoop p orb e γ).Homotopic (Path.refl (p e)) := homotopic_of_mk_arc h
  have h₁ := hp.liftPath_apply_one_eq_of_homotopicRel ⟨H⟩ e (orbitLoop p orb e γ).source rfl
  have h₂ : (γ : C(I, E)) = hp.liftPath (orbitLoop p orb e γ).toContinuousMap e
      (orbitLoop p orb e γ).source := (hp.eq_liftPath_iff' _).2 ⟨rfl, γ.source⟩
  have h₃ : (Path.refl e : C(I, E)) = hp.liftPath (Path.refl (p e)).toContinuousMap e rfl :=
    (hp.eq_liftPath_iff' _).2 ⟨rfl, rfl⟩
  rw [← h₂, ← h₃] at h₁
  exact free g e (γ.target.symm.trans h₁)

include hp in
omit [ContinuousConstSMul G E] in
theorem orbitClass_surjective : Function.Surjective (orbitClass p orb e) := fun a => by
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  obtain ⟨γ, rfl⟩ := arc_surjective a
  let Γ := hp.liftPath γ.toContinuousMap e γ.source
  have hΓ : ∀ t, p (Γ t) = γ t := congrFun (hp.liftPath_lifts γ.toContinuousMap e γ.source)
  obtain ⟨g, hg⟩ := (orb e (Γ 1)).1 ((hΓ 1).trans γ.target).symm
  let δ : Path e (g • e) := ⟨Γ, hp.liftPath_zero _ _ _, hg.symm⟩
  refine ⟨g, (orbitClass_eq p orb e δ).trans (congrArg (fun α => KanPi.mk (arc α)) ?_)⟩
  exact Path.ext (funext hΓ)

/-- **The fundamental group of the quotient of a simply connected space by a free action.** -/
noncomputable def deckEquiv : G ≃* KanPi (singVertex (p e)) 0 :=
  MulEquiv.ofBijective (deckHom p orb e)
    ⟨(injective_iff_map_eq_one _).2 fun _ h => inv_eq_one.1 (eq_one_of_orbitClass orb e hp free h),
      (orbitClass_surjective orb e hp).comp (Equiv.inv G).surjective⟩

end TopCat
