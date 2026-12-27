import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Point
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic

/-!
# The terms of the straight triangles, for a frame that is smooth up to sign

A label system assigns to each index a position, a linear form, and a logarithm of the linear form on the second column of the frame, near the
position. The term of a straight triangle with three labelled vertices does not depend on the choice of the sign of the frame.

Archimedean step: T3 LabelSystem.triTerm_congr
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The function `β` is a smooth choice of the sign of the frame `u` on the open set `U`. -/
structure IsSheet (u : (Fin 3 → ℝ) → SL2C) (U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C) : Prop where
  isOpen : IsOpen U
  smooth : ∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U
  same : ∀ p ∈ U, SameFrame (u p) (β p)

/-- **Labelled points for a frame `u`.** An ideal point has the height `0`. -/
structure LabelSystem (u : (Fin 3 → ℝ) → SL2C) (A : Type*) where
  /-- The position in the closed upper half space. -/
  pos : A → Fin 3 → ℝ
  /-- The linear form. -/
  x : A → Fin 2 → ℂ
  /-- The logarithms of the determinants. -/
  c : A → A → ℂ
  /-- The logarithm of the linear form on the second column of the frame. -/
  l : A → (Fin 3 → ℝ) → ℂ
  /-- The set where the logarithm is defined. -/
  N : A → Set (Fin 3 → ℝ)
  isOpen : ∀ a, IsOpen (N a)
  smooth : ∀ a, ContDiffOn ℝ 2 (l a) (N a)
  log : ∀ a, ∀ p ∈ N a, ∀ β, SameFrame (u p) (β p) → columnForm (x a) β p ≠ 0 ∧ Complex.exp (2 * l a p) = columnForm (x a) β p ^ 2

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- The term of the straight triangle with the vertices `a`, for the choice `β` of the sign. -/
noncomputable def LabelSystem.triTerm (L : LabelSystem u A) (β : (Fin 3 → ℝ) → SL2C) (a : Fin 3 → A) : CModPiSq :=
  faceTerm L.x L.c (fun r => β (straightPt (L.pos ∘ a) r)) (fun i r => L.l i (straightPt (L.pos ∘ a) r)) (a 0) (a 1) (a 2)

/-- **The term of a triangle does not depend on the sign of the frame.** -/
theorem LabelSystem.triTerm_congr (L : LabelSystem u A) {β β' : (Fin 3 → ℝ) → SL2C} {U U' : Set (Fin 3 → ℝ)} (h : IsSheet u U β)
    (h' : IsSheet u U' β') {a : Fin 3 → A} (hr : ∀ r ∈ corner ℝ 2 \ {0}, 0 < rad (L.pos ∘ a) r)
    (hU : ∀ r ∈ corner ℝ 2 \ {0}, straightPt (L.pos ∘ a) r ∈ U ∩ U') : L.triTerm β' a = L.triTerm β a := by
  let P := straightPt (L.pos ∘ a)
  obtain ⟨hVo, hP, -⟩ := contDiffOn_straightPt (L.pos ∘ a)
  have key : ∀ r ∈ corner ℝ 2 \ {0}, (∀ᶠ q in 𝓝 r, β' (P q) = β (P q)) ∨ ∀ᶠ q in 𝓝 r, β' (P q) = -β (P q) := fun r hrr => by
    have hc : ContinuousAt P r := hP.continuousOn.continuousAt (hVo.mem_nhds (hr r hrr))
    have h1 : ∀ i j, ContinuousAt (fun q => β q i j) (P r) := fun i j => (h.smooth i j).continuousOn.continuousAt (h.isOpen.mem_nhds (hU r hrr).1)
    have h2 : ∀ i j, ContinuousAt (fun q => β' q i j) (P r) := fun i j => (h'.smooth i j).continuousOn.continuousAt (h'.isOpen.mem_nhds (hU r hrr).2)
    refine (eventually_eq_or_neg h2 h1 ?_).imp (fun h => hc.eventually h) fun h => hc.eventually h
    filter_upwards [h.isOpen.mem_nhds (hU r hrr).1, h'.isOpen.mem_nhds (hU r hrr).2] with q q1 q2
    exact (h'.same q q2).symm.trans (h.same q q1)
  have e1 : ∀ r ∈ corner ℝ 2 \ {0}, ∀ v, diagAt (fun r => β' (P r)) r v = diagAt (fun r => β (P r)) r v := fun r hrr v => by
    rcases key r hrr with h | h
    · have : ∀ i j, fderiv ℝ (fun q => β' (P q) i j) r = fderiv ℝ (fun q => β (P q) i j) r := fun i j =>
        EventuallyEq.fderiv_eq (h.mono fun q hq => by show (β' (P q)) i j = _; rw [hq])
      simp only [diagAt, this, formH, h.self_of_nhds]
    · have : ∀ i j, fderiv ℝ (fun q => β' (P q) i j) r = -fderiv ℝ (fun q => β (P q) i j) r := fun i j => by
        rw [← fderiv_fun_neg]
        exact EventuallyEq.fderiv_eq (h.mono fun q hq => by show (β' (P q)) i j = _; rw [hq]; rfl)
      simp only [diagAt, this, formH, h.self_of_nhds, ContinuousLinearMap.neg_apply, QOU.Core.VectorAction.entry_neg]
      ring
  have h1 : faceInt (fun r => β' (P r)) (fun r => L.l (a 0) (P r)) = faceInt (fun r => β (P r)) fun r => L.l (a 0) (P r) := by
    have hae : corner ℝ 2 =ᵐ[volume] (corner ℝ 2 \ {0} : Set (Fin 2 → ℝ)) := (diff_null_ae_eq_self (measure_singleton _)).symm
    rw [faceInt, faceInt, setIntegral_congr_set hae, setIntegral_congr_set hae]
    exact setIntegral_congr_fun ((isCompact_corner 2).isClosed.measurableSet.diff (measurableSet_singleton 0)) fun r hrr => by simp only [e1 r hrr]
  have hmem : (![0, 1] : Fin 2 → ℝ) ∈ corner ℝ 2 \ {0} := ⟨⟨fun j => by fin_cases j <;> simp, by simp [Fin.sum_univ_two]⟩, fun e => one_ne_zero (congrFun e 1)⟩
  have h2 : coneZ L.x (col (β' (P ![0, 1]))) (a 0) (a 1) (a 2) = coneZ L.x (col (β (P ![0, 1]))) (a 0) (a 1) (a 2) := by
    rcases key _ hmem with h | h
    · rw [h.self_of_nhds]
    · have hc : ∀ i, col (β' (P ![0, 1])) i = -col (β (P ![0, 1])) i := fun i => by rw [h.self_of_nhds]; fin_cases i <;> simp [col]
      simp only [coneZ, coneP, hc]
      rw [show ∀ s t : ℂ, s * -col (β (P ![0, 1])) 0 + t * -col (β (P ![0, 1])) 1 = -(s * col (β (P ![0, 1])) 0 + t * col (β (P ![0, 1])) 1) from
        fun s t => by ring, show ∀ s t : ℂ, s * -col (β (P ![0, 1])) 0 + t * -col (β (P ![0, 1])) 1 =
        -(s * col (β (P ![0, 1])) 0 + t * col (β (P ![0, 1])) 1) from fun s t => by ring, neg_mul, neg_mul, neg_div_neg_eq]
  have e : ∀ (e : Fin 2 → ℂ) (M : A → ℂ), coneTerm L.x L.c e M (a 0) (a 1) (a 2) =
      rog (coneZ L.x e (a 0) (a 1) (a 2), coneA L.c M (a 0) (a 1) (a 2), coneB L.c M (a 0) (a 1) (a 2)) + cls (pairSum L.c M (a 0) (a 1) (a 2)) :=
    fun _ _ => rfl
  show cls (faceInt (fun r => β' (P r)) _ - _) + coneTerm L.x L.c (col (β' (P ![0, 1]))) _ _ _ _ = cls (faceInt (fun r => β (P r)) _ - _) + coneTerm L.x L.c (col (β (P ![0, 1]))) _ _ _ _
  rw [h1, e, e, h2]

end QOU.HyperbolicVolume.Neumann
