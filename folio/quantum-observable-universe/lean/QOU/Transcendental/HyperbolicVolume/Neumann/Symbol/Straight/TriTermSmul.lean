import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Equivariant
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceCongr
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceProj
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceLeft
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SheetSmul

/-!
# The terms of the straight triangles are invariant under the group

Archimedean step: T3 LabelSystem.triTerm_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Core.DevelopedTets
open QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **Invariance.** Let `g` map the labelled points `a` to the labelled points `b`: the positions as points of the closed upper half space, the
linear forms up to a common sign, and the logarithms. If the frame is invariant under `g`, the two triangles have the same term. -/
theorem LabelSystem.triTerm_smul (L : LabelSystem u A) (g : SL2) {a b : Fin 3 → A} {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i)
    (hpos : ∀ i, hermAct (ent g) (hermVec (L.pos (a i))) = w i • hermVec (L.pos (b i))) {ε : ℂ} (hε : ε ^ 2 = 1)
    (hx : ∀ i j, L.x (b i) 0 * toSL2C g 0 j + L.x (b i) 1 * toSL2C g 1 j = ε * L.x (a i) j) (hc : ∀ i j, L.c (b i) (b j) = L.c (a i) (a j))
    (hl : ∀ i, ∀ p ∈ L.N (a i), L.l (b i) (toSL2C g • p) = L.l (a i) p) {β β' : (Fin 3 → ℝ) → SL2C} {U U' : Set (Fin 3 → ℝ)}
    (hu : ∀ p ∈ upperHalfSpace, toSL2C g • p ∈ U' → SameFrame (u (toSL2C g • p)) (toSL2C g * u p)) (h : IsSheet u U β) (h' : IsSheet u U' β')
    (hra : ∀ r ∈ corner ℝ 2, 0 < rad (L.pos ∘ a) r) (hrb : ∀ r ∈ corner ℝ 2, 0 < rad (L.pos ∘ b) r)
    (hUa : ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) r ∈ U) (hUb : ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ b) r ∈ U')
    (hNa : ∀ i, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) r ∈ L.N (a i)) (hNb : ∀ i, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ b) r ∈ L.N (b i)) :
    L.triTerm β' b = L.triTerm β a := by
  let G : SL2C := toSL2C g
  let P := straightPt (L.pos ∘ a)
  let P' := straightPt (L.pos ∘ b)
  obtain ⟨hVo, hP, -⟩ := contDiffOn_straightPt (L.pos ∘ a)
  obtain ⟨hVo', hP', -⟩ := contDiffOn_straightPt (L.pos ∘ b)
  have two : (2 : WithTop ℕ∞) ≤ ((⊤ : ℕ∞) : WithTop ℕ∞) := WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)
  obtain ⟨hD, hs⟩ := smul_straightPt g (v := L.pos ∘ a) (v' := L.pos ∘ b) hw hpos
  have hup : ∀ {v : Fin 3 → Fin 3 → ℝ} {q}, 0 < rad v q → straightPt v q ∈ upperHalfSpace := fun h => Real.sqrt_pos.2 h
  -- the frame on the first triangle that comes from the second one
  let β₃ : (Fin 3 → ℝ) → SL2C := fun p => G⁻¹ * β' (G • p)
  have h3 : IsSheet u (upperHalfSpace ∩ (fun p => G • p) ⁻¹' U') β₃ := (IsSheet.smul hu h').2
  have hr1 : ∀ r ∈ corner ℝ 2, G • P r = P' (proj w r) := fun r hr => hs r (hD r hr) (hra r hr)
  have hcp : ∀ r ∈ corner ℝ 2, proj w r ∈ corner ℝ 2 := fun r hr => by
    have h0 := hr.1 0
    have h1 := hr.1 1
    have h2 := hr.2
    rw [Fin.sum_univ_two] at h2
    have d := hD r hr
    refine ⟨fun j => ?_, ?_⟩
    · fin_cases j
      exacts [div_nonneg (mul_nonneg (hw 1).le h0) d.le, div_nonneg (mul_nonneg (hw 2).le h1) d.le]
    · rw [Fin.sum_univ_two]
      show w 1 * r 0 / projDen w r + w 2 * r 1 / projDen w r ≤ 1
      rw [← add_div, div_le_one d]
      have := mul_nonneg (hw 0).le (show 0 ≤ 1 - r 0 - r 1 by linarith)
      unfold projDen; linarith
  have ha3 : ∀ r ∈ corner ℝ 2, P r ∈ U ∩ (upperHalfSpace ∩ (fun p => G • p) ⁻¹' U') := fun r hr =>
    ⟨hUa r hr, hup (hra r hr), by show G • P r ∈ U'; rw [hr1 r hr]; exact hUb _ (hcp r hr)⟩
  rw [← L.triTerm_congr h h3 hra ha3]
  -- the change of the parameters
  let O : Set (Fin 2 → ℝ) := {q | 0 < rad (L.pos ∘ b) q} ∩ P' ⁻¹' (U' ∩ ⋂ i, L.N (b i))
  have hOo : IsOpen O := hP'.continuousOn.isOpen_inter_preimage hVo' (h'.isOpen.inter (isOpen_iInter_of_finite fun i => L.isOpen (b i)))
  have hOS : corner ℝ 2 ⊆ O := fun q hq => ⟨hrb q hq, hUb q hq, Set.mem_iInter.2 fun i => hNb i q hq⟩
  have hP2 : ContDiffOn ℝ 2 P' O := (hP'.of_le two).mono fun q hq => hq.1
  have hlO : ∀ i, ContDiffOn ℝ 2 (fun r => L.l (b i) (P' r)) O := fun i => (L.smooth (b i)).comp hP2 fun q hq => Set.mem_iInter.1 hq.2.2 i
  have hβO : ∀ i j, ContDiffOn ℝ 2 (fun r => β' (P' r) i j) O := fun i j => (h'.smooth i j).comp hP2 fun q hq => hq.2.1
  have e1 : L.triTerm β' b = faceTerm (L.x ∘ b) (fun i j => L.c (b i) (b j)) (fun r => β' (P' (proj w r))) (fun i r => L.l (b i) (P' (proj w r)))
      (0 : Fin 3) 1 2 := by
    refine Eq.trans ?_ (faceTerm_proj (x := L.x ∘ b) (c := fun i j => L.c (b i) (b j)) (B := fun r => β' (P' r)) (l := fun i r => L.l (b i) (P' r))
      (a := (0 : Fin 3)) (b := 1) (d := 2) hw (fun r hr => ⟨fun i j => ((hβO i j).contDiffAt (hOo.mem_nhds (hOS hr.1))).differentiableAt (by norm_num),
        ((hlO 0).contDiffAt (hOo.mem_nhds (hOS hr.1))).differentiableAt (by norm_num)⟩) hOo (fun t ht => hOS
        ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩)
      ((hlO 0).of_le (by norm_num)) ((hlO 1).of_le (by norm_num))).symm
    rfl
  -- near the triangle the action is the change of the parameters
  have hcD : Continuous (projDen w) := by unfold projDen; fun_prop
  have hPc : ∀ r ∈ corner ℝ 2, ContinuousAt P r := fun r hr => hP.continuousOn.continuousAt (hVo.mem_nhds (hra r hr))
  have ev : ∀ r ∈ corner ℝ 2, ∀ᶠ q in 𝓝 r, G • P q = P' (proj w q) := fun r hr => by
    filter_upwards [(isOpen_lt continuous_const hcD).mem_nhds (hD r hr), hVo.mem_nhds (hra r hr)] with q h1 h2 using hs q h1 h2
  have evl : ∀ i, ∀ r ∈ corner ℝ 2, (fun r => L.l (a i) (P r)) =ᶠ[𝓝 r] fun r => L.l (b i) (P' (proj w r)) := fun i r hr => by
    filter_upwards [ev r hr, (hPc r hr).eventually ((L.isOpen (a i)).mem_nhds (hNa i r hr))] with q h1 h2
    rw [← h1]; exact (hl i _ h2).symm
  have e2 := faceTerm_congr (x := L.x ∘ b) (c := fun i j => L.c (b i) (b j)) (B := fun r => β' (P' (proj w r))) (B' := fun r => G * β₃ (P r))
    (l := fun i r => L.l (b i) (P' (proj w r))) (l' := fun i r => L.l (a i) (P r)) (a := (0 : Fin 3)) (b := 1) (d := 2)
    (fun r hr => (ev r hr).mono fun q hq => by show G * (G⁻¹ * β' (G • P q)) = _; rw [mul_inv_cancel_left, hq]) (evl 0) (evl 1) (evl 2)
  have hO3 : ∀ r ∈ corner ℝ 2, ∀ i j, DifferentiableAt ℝ (fun q => β₃ (P q) i j) r := fun r hr i j => by
    have h1 : ContDiffAt ℝ 2 P r := (hP.contDiffAt (hVo.mem_nhds (hra r hr))).of_le two
    exact (((h3.smooth i j).contDiffAt (h3.isOpen.mem_nhds (ha3 r hr).2)).comp r h1).differentiableAt (by norm_num)
  have e3 := faceTerm_left (x := L.x ∘ a) (c := fun i j => L.c (a i) (a j)) (x' := L.x ∘ b) (c' := fun i j => L.c (b i) (b j)) (B := fun r => β₃ (P r))
    (l := fun i r => L.l (a i) (P r)) (l' := fun i r => L.l (a i) (P r)) (a := (0 : Fin 3)) (b := 1) (d := 2) (a' := (0 : Fin 3)) (b' := 1) (d' := 2)
    G hε (hx 0) (hx 1) (hx 2) (hc 0 1) (hc 0 2) (hc 1 2) rfl rfl rfl
    ((ae_restrict_mem (isCompact_corner 2).isClosed.measurableSet).mono fun r hr => hO3 r hr)
  exact e1.trans (e2.symm.trans e3)

end QOU.HyperbolicVolume.Neumann
