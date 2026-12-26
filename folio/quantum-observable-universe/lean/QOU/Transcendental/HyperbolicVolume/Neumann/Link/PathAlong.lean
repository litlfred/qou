import QOU.BraidsAndKnots.NeumannFrames.Stabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleOfTurn
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection

/-!
# The difference of two sections along a curve of the first

Archimedean step: T3 TurnSection.exists_path
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} (S S' : TurnSection Γ)

theorem SameFrame.inv_mul {g g' h h' : SL2C} (h1 : SameFrame g g') (h2 : SameFrame h h') : SameFrame (g⁻¹ * h) (g'⁻¹ * h') := by
  rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr (mul_neg _ _)
  · exact Or.inr (by rw [sl_inv_neg, neg_mul])
  · exact Or.inl (by rw [sl_inv_neg, neg_mul_neg])

/-- **The path in the rotation group** that compares the frame along a curve of `S` with the section `S'`. -/
theorem TurnSection.exists_path (hd : Disjoint S.link S'.link) (j : Fin S.r) : ∃ G : ℝ → SL2C, (∀ a b, ContDiff ℝ 2 fun x => G x a b) ∧
    (∀ x, SameFrame (G x) ((S'.s (S.E j x • origin))⁻¹ * S.E j x)) ∧ (∀ x, IsUnitary (G x)) ∧ ∀ x, SameFrame (G (x + 1)) (G x) := by
  have hc := contDiff_smul_origin (S.smooth j)
  have hm : ∀ x, S.E j x • origin ∈ upperHalfSpace \ S'.link := fun x =>
    ⟨TurnSection.point_mem _, fun h => Set.disjoint_left.1 hd (S.curve_mem_link j x) h⟩
  obtain ⟨G, h1, h2⟩ := exists_path_lift (f := fun x => (S'.s (S.E j x • origin))⁻¹ * S.E j x) fun x => by
    obtain ⟨β, hβ⟩ := S'.lift _ (hm x)
    refine ⟨fun y => (β (S.E j y • origin))⁻¹ * S.E j y, fun a b => ?_, ?_⟩
    · have e : ∀ a b, ContDiffAt ℝ 2 (fun y => β (S.E j y • origin) a b) x := fun a b => ContDiffAt.comp (g := fun p => β p a b) x (hβ.contDiffAt a b) hc.contDiffAt
      have h3 : ∀ a b, ContDiffAt ℝ 2 (fun y => (β (S.E j y • origin))⁻¹ a b) x := fun a b => by
        have h4 : ∀ i : Fin 2, i = 0 ∨ i = 1 := by decide
        rcases h4 a with rfl | rfl <;> rcases h4 b with rfl | rfl <;> simp only [inv_entries]
        exacts [e 1 1, (e 0 1).neg, (e 1 0).neg, e 0 0]
      simp only [mul_entry]
      exact ((h3 a 0).mul (S.smooth j 0 b).contDiffAt).add ((h3 a 1).mul (S.smooth j 1 b).contDiffAt)
    · filter_upwards [hc.continuous.continuousAt.eventually hβ.same] with y hy using hy.inv_mul (Or.inl rfl)
  refine ⟨G, h1, fun x => (h2 x).symm, fun x => ?_, fun x => ?_⟩
  · exact (isUnitary_inv_mul (S'.base _ (hm x).1) rfl).of_sameFrame (h2 x).symm
  · refine SameFrame.trans (h2 _).symm (SameFrame.trans ?_ (h2 x))
    show SameFrame ((S'.s (S.E j (x + 1) • origin))⁻¹ * S.E j (x + 1)) _
    have e : S.E j (x + 1) • origin = S.deck j • (S.E j x • origin) := S.point_add_one j x
    rw [e]
    have h3 := (S'.equivariant _ (S.deck_mem j) _ (hm x)).inv_mul (S.closed j x)
    rwa [mul_inv_rev, mul_assoc, inv_mul_cancel_left] at h3

theorem abs_quat_eq {g h : SL2C} (e : SameFrame g h) : |quat g 0| = |quat h 0| := by
  rcases e.quat with e | e <;> simp [e]

/-- **Near the curve** the difference of the sections is not close to `±1`. -/
theorem TurnSection.eventually_quat_lt (hd : Disjoint S.link S'.link) (k : SL2C) (j : Fin S.r) (x : ℝ) {t : ℝ}
    (ht : ‖(k * ((S'.s (S.E j x • origin))⁻¹ * S.E j x)) 0 0‖ < t) :
    ∀ᶠ q in 𝓝 (S.E j x • origin), q ∉ S.link → |quat (k * ((S'.s q)⁻¹ * S.s q)) 0| < t := by
  obtain ⟨C⟩ := S.chart j x
  have hsame : ∀ {g h : SL2C}, SameFrame g h → ∀ a b, ‖g a b‖ = ‖h a b‖ := fun {g h} e a b => by
    rcases e with e | e
    · rw [e]
    · rw [e, show (-h) a b = -(h a b) by simp, norm_neg]
  have hC : C.Ψ ![x, 0, 0] = S.E j x • origin := by
    rw [← C.base _ C.mem]
    rcases C.curve x C.mem with e | e
    · rw [e]
    · rw [e, neg_smul_origin]
  have hm : S.E j x • origin ∈ upperHalfSpace \ S'.link :=
    ⟨TurnSection.point_mem _, fun h => Set.disjoint_left.1 hd (S.curve_mem_link j x) h⟩
  obtain ⟨β, hβ⟩ := S'.lift _ hm
  have hΨc : ContinuousAt C.Ψ ![x, 0, 0] := (C.smooth.contDiffAt (C.Ψ.open_source.mem_nhds C.mem)).continuousAt
  have hb : ∀ a b, ContinuousAt (fun y => C.b y a b) ![x, 0, 0] := fun a b => ((C.b_smooth a b).contDiffAt (C.Ψ.open_source.mem_nhds C.mem)).continuousAt
  have hβc : ∀ a b, ContinuousAt (fun y => β (C.Ψ y) a b) ![x, 0, 0] := fun a b =>
    ContinuousAt.comp_of_eq (g := fun p => β p a b) (hβ.contDiffAt a b).continuousAt hΨc hC
  have hg : ContinuousAt (fun y => ‖(k * ((β (C.Ψ y))⁻¹ * C.b y)) 0 0‖) ![x, 0, 0] := by
    simp only [mul_entry, inv_entries]
    exact ((continuousAt_const.mul (((hβc 1 1).mul (hb 0 0)).add ((hβc 0 1).neg.mul (hb 1 0)))).add
      (continuousAt_const.mul (((hβc 1 0).neg.mul (hb 0 0)).add ((hβc 0 0).mul (hb 1 0))))).norm
  have h0 : ‖(k * ((β (C.Ψ ![x, 0, 0]))⁻¹ * C.b ![x, 0, 0])) 0 0‖ < t := by
    refine lt_of_eq_of_lt (hsame (SameFrame.mul_left (SameFrame.inv_mul ?_ (C.curve x C.mem)) k) 0 0) ht
    rw [hC]; exact hβ.same.self_of_nhds.symm
  have h1 : ∀ᶠ y in 𝓝 ![x, 0, 0], y ∈ C.Ψ.source ∧ ‖(k * ((β (C.Ψ y))⁻¹ * C.b y)) 0 0‖ < t ∧ SameFrame (S'.s (C.Ψ y)) (β (C.Ψ y)) :=
    (show ∀ᶠ y in 𝓝 ![x, 0, 0], y ∈ C.Ψ.source from C.Ψ.open_source.mem_nhds C.mem).and ((hg.eventually_lt continuousAt_const h0).and (hΨc.eventually (hC.symm ▸ hβ.same)))
  have h2 : ∀ᶠ q in 𝓝 (S.E j x • origin), q ∈ C.Ψ.target := C.Ψ.open_target.mem_nhds (hC ▸ C.Ψ.map_source C.mem)
  have h3 : Tendsto C.Ψ.symm (𝓝 (S.E j x • origin)) (𝓝 ![x, 0, 0]) := by
    have := C.Ψ.continuousAt_symm (C.Ψ.map_source C.mem)
    rw [hC] at this
    have h4 := this.tendsto
    rwa [← hC, C.Ψ.left_inv C.mem, hC] at h4
  filter_upwards [h2, h3.eventually h1] with q hq ⟨h5, h6, h7⟩ hqL
  rw [C.Ψ.right_inv hq] at h6 h7
  obtain ⟨u, -, h8⟩ := C.turn _ h5 fun h => hqL (by have := (C.axis _ h5).2 h; rwa [C.Ψ.right_inv hq] at this)
  rw [C.Ψ.right_inv hq] at h8
  rw [abs_quat_eq (SameFrame.mul_left (SameFrame.inv_mul h7 h8) k), ← mul_assoc _ _ (rotation u), ← mul_assoc k]
  refine lt_of_le_of_lt ?_ h6
  show |((k * ((β q)⁻¹ * C.b (C.Ψ.symm q)) * rotation u) 0 0).re| ≤ _
  rw [(mul_rotation_entry _ u 0).1]
  refine (Complex.abs_re_le_norm _).trans (le_of_eq ?_)
  rw [norm_mul, Circle.norm_coe, mul_one]

end QOU.HyperbolicVolume.Neumann
