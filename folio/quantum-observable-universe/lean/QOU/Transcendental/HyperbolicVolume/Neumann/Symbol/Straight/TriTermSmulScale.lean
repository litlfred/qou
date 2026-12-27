import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Equivariant
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceCongr
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceProj
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceLeft
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SheetSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceScale

/-!
# The terms of the straight triangles under the group, with a scale at the first vertex

Archimedean step: T3 LabelSystem.triTerm_smul_scale
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Core.DevelopedTets
open QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {u : (Fin 3 → ℝ) → SL2C} {A A' : Type*}

/-- **Invariance up to a scale.** Let `g` map the labelled points `a` to the labelled points `b`: the positions as points of the closed upper half
space, the linear forms up to a common sign and a scale `e` of the first form, and the logarithms, where those of the first label change by `m`.
If the frame is invariant under `g`, the terms of the two triangles differ by a difference of two terms, one for each of the other vertices. The
first vertex may be ideal. -/
theorem LabelSystem.triTerm_smul_scale (L : LabelSystem u A) (L' : LabelSystem u A') (g : SL2) {a : Fin 3 → A} {b : Fin 3 → A'} {w : Fin 3 → ℝ}
    (hw : ∀ i, 0 < w i) (hpos : ∀ i, hermAct (ent g) (hermVec (L.pos (a i))) = w i • hermVec (L'.pos (b i))) {ε e m : ℂ} (hε : ε ^ 2 = 1) (he : e ≠ 0)
    (hx0 : ∀ j, L'.x (b 0) 0 * toSL2C g 0 j + L'.x (b 0) 1 * toSL2C g 1 j = ε * (e * L.x (a 0) j))
    (hx : ∀ i, i ≠ 0 → ∀ j, L'.x (b i) 0 * toSL2C g 0 j + L'.x (b i) 1 * toSL2C g 1 j = ε * L.x (a i) j)
    (hc0 : ∀ i, i ≠ 0 → L'.c (b 0) (b i) = L.c (a 0) (a i) + m) (hc : L'.c (b 1) (b 2) = L.c (a 1) (a 2))
    (hl0 : ∀ p ∈ L.N (a 0), L'.l (b 0) (toSL2C g • p) = L.l (a 0) p + m) (hl : ∀ i, i ≠ 0 → ∀ p ∈ L.N (a i), L'.l (b i) (toSL2C g • p) = L.l (a i) p)
    {β β' : (Fin 3 → ℝ) → SL2C} {U U' : Set (Fin 3 → ℝ)}
    (hu : ∀ p ∈ upperHalfSpace, toSL2C g • p ∈ U' → SameFrame (u (toSL2C g • p)) (toSL2C g * u p)) (h : IsSheet u U β) (h' : IsSheet u U' β')
    (hra : ∀ r ∈ corner ℝ 2 \ {0}, 0 < rad (L.pos ∘ a) r) (hrb : ∀ r ∈ corner ℝ 2 \ {0}, 0 < rad (L'.pos ∘ b) r)
    (hUa : ∀ r ∈ corner ℝ 2 \ {0}, straightPt (L.pos ∘ a) r ∈ U ∩ L.N (a 0)) (hUb : ∀ r ∈ corner ℝ 2 \ {0}, straightPt (L'.pos ∘ b) r ∈ U' ∩ L'.N (b 0))
    (hNa : ∀ i, i ≠ 0 → ∀ t ∈ Set.Icc (0 : ℝ) 1, straightPt (L.pos ∘ a) ![1 - t, t] ∈ L.N (a i))
    (hNb : ∀ i, i ≠ 0 → ∀ t ∈ Set.Icc (0 : ℝ) 1, straightPt (L'.pos ∘ b) ![1 - t, t] ∈ L'.N (b i)) :
    L'.triTerm β' b = L.triTerm β a + cls (m / 2 * ((L.l (a 1) (straightPt (L.pos ∘ a) ![1, 0]) - L.c (a 0) (a 1)) -
      (L.l (a 2) (straightPt (L.pos ∘ a) ![0, 1]) - L.c (a 0) (a 2)))) := by
  let G : SL2C := toSL2C g
  let P := straightPt (L.pos ∘ a)
  let P' := straightPt (L'.pos ∘ b)
  obtain ⟨hVo, hP, -⟩ := contDiffOn_straightPt (L.pos ∘ a)
  obtain ⟨hVo', hP', -⟩ := contDiffOn_straightPt (L'.pos ∘ b)
  have two : (2 : WithTop ℕ∞) ≤ ((⊤ : ℕ∞) : WithTop ℕ∞) := WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)
  obtain ⟨hD, hs⟩ := smul_straightPt g (v := L.pos ∘ a) (v' := L'.pos ∘ b) hw hpos
  have hup : ∀ {v : Fin 3 → Fin 3 → ℝ} {q}, 0 < rad v q → straightPt v q ∈ upperHalfSpace := fun h => Real.sqrt_pos.2 h
  have hedge : ∀ t ∈ Set.Icc (0 : ℝ) 1, (![1 - t, t] : Fin 2 → ℝ) ∈ corner ℝ 2 \ {0} := fun t ht =>
    ⟨⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩, fun e => by
      have e0 : 1 - t = 0 := congrFun e 0
      have e1 : t = 0 := congrFun e 1
      rw [e1] at e0; norm_num at e0⟩
  -- the frame on the first triangle that comes from the second one
  let β₃ : (Fin 3 → ℝ) → SL2C := fun p => G⁻¹ * β' (G • p)
  have h3 : IsSheet u (upperHalfSpace ∩ (fun p => G • p) ⁻¹' U') β₃ := (IsSheet.smul hu h').2
  have hr1 : ∀ r ∈ corner ℝ 2 \ {0}, G • P r = P' (proj w r) := fun r hr => hs r (hD r hr.1) (hra r hr)
  have hcp : ∀ r ∈ corner ℝ 2 \ {0}, proj w r ∈ corner ℝ 2 \ {0} := fun r hr =>
    have hh := ((integral_corner_proj hw).1 r hr.1).2.2.2
    ⟨hh.1, hh.2 hr.2⟩
  have ha3 : ∀ r ∈ corner ℝ 2 \ {0}, P r ∈ U ∩ (upperHalfSpace ∩ (fun p => G • p) ⁻¹' U') := fun r hr =>
    ⟨(hUa r hr).1, hup (hra r hr), by show G • P r ∈ U'; rw [hr1 r hr]; exact (hUb _ (hcp r hr)).1⟩
  rw [← L.triTerm_congr h h3 hra ha3]
  -- the change of the parameters
  let O : Set (Fin 2 → ℝ) := {q | 0 < rad (L'.pos ∘ b) q} ∩ P' ⁻¹' (U' ∩ L'.N (b 0))
  have hOo : IsOpen O := hP'.continuousOn.isOpen_inter_preimage hVo' (h'.isOpen.inter (L'.isOpen (b 0)))
  have hOS : corner ℝ 2 \ {0} ⊆ O := fun q hq => ⟨hrb q hq, hUb q hq⟩
  have hP2 : ContDiffOn ℝ 2 P' O := (hP'.of_le two).mono fun q hq => hq.1
  have hlO : ContDiffOn ℝ 2 (fun r => L'.l (b 0) (P' r)) O := (L'.smooth (b 0)).comp hP2 fun q hq => hq.2.2
  have hβO : ∀ i j, ContDiffOn ℝ 2 (fun r => β' (P' r) i j) O := fun i j => (h'.smooth i j).comp hP2 fun q hq => hq.2.1
  let O₁ : Set (Fin 2 → ℝ) := {q | 0 < rad (L'.pos ∘ b) q} ∩ P' ⁻¹' (L'.N (b 0) ∩ L'.N (b 1))
  have hO₁ : IsOpen O₁ := hP'.continuousOn.isOpen_inter_preimage hVo' ((L'.isOpen (b 0)).inter (L'.isOpen (b 1)))
  have hP3 : ContDiffOn ℝ 2 P' O₁ := (hP'.of_le two).mono fun q hq => hq.1
  have e1 : L'.triTerm β' b = faceTerm (L'.x ∘ b) (fun i j => L'.c (b i) (b j)) (fun r => β' (P' (proj w r))) (fun i r => L'.l (b i) (P' (proj w r)))
      (0 : Fin 3) 1 2 := by
    refine Eq.trans ?_ (faceTerm_proj (x := L'.x ∘ b) (c := fun i j => L'.c (b i) (b j)) (B := fun r => β' (P' r)) (l := fun i r => L'.l (b i) (P' r))
      (a := (0 : Fin 3)) (b := 1) (d := 2) hw (fun r hr => ⟨fun i j => ((hβO i j).contDiffAt (hOo.mem_nhds (hOS hr))).differentiableAt (by norm_num),
        (hlO.contDiffAt (hOo.mem_nhds (hOS hr))).differentiableAt (by norm_num)⟩) hO₁ (fun t ht => ⟨hrb _ (hedge t ht), (hUb _ (hedge t ht)).2, hNb 1 one_ne_zero t ht⟩)
      (((L'.smooth (b 0)).comp hP3 fun q hq => hq.2.1).of_le (by norm_num)) (((L'.smooth (b 1)).comp hP3 fun q hq => hq.2.2).of_le (by norm_num))).symm
    rfl
  -- near the triangle the action is the change of the parameters
  have hcD : Continuous (projDen w) := by unfold projDen; fun_prop
  have hPc : ∀ r ∈ corner ℝ 2 \ {0}, ContinuousAt P r := fun r hr => hP.continuousOn.continuousAt (hVo.mem_nhds (hra r hr))
  have ev : ∀ r ∈ corner ℝ 2 \ {0}, ∀ᶠ q in 𝓝 r, G • P q = P' (proj w q) := fun r hr => by
    filter_upwards [(isOpen_lt continuous_const hcD).mem_nhds (hD r hr.1), hVo.mem_nhds (hra r hr)] with q h1 h2 using hs q h1 h2
  let lt : Fin 3 → (Fin 2 → ℝ) → ℂ := fun i r => L.l (a i) (P r) + ![m, 0, 0] i
  have evl0 : ∀ r ∈ corner ℝ 2 \ {0}, lt 0 =ᶠ[𝓝 r] fun r => L'.l (b 0) (P' (proj w r)) := fun r hr => by
    filter_upwards [ev r hr, (hPc r hr).eventually ((L.isOpen (a 0)).mem_nhds (hUa r hr).2)] with q h1 h2
    rw [← h1]; exact (hl0 _ h2).symm
  have evl : ∀ i, i ≠ 0 → (![m, 0, 0] : Fin 3 → ℂ) i = 0 → ∀ t ∈ Set.Icc (0 : ℝ) 1, lt i =ᶠ[𝓝 ![1 - t, t]] fun r => L'.l (b i) (P' (proj w r)) := fun i hi h0 t ht => by
    filter_upwards [ev _ (hedge t ht), (hPc _ (hedge t ht)).eventually ((L.isOpen (a i)).mem_nhds (hNa i hi t ht))] with q h1 h2
    show L.l (a i) (P q) + (![m, 0, 0] : Fin 3 → ℂ) i = _
    rw [← h1, h0, add_zero]; exact (hl i hi _ h2).symm
  have e2 := faceTerm_congr (x := L'.x ∘ b) (c := fun i j => L'.c (b i) (b j)) (B := fun r => β' (P' (proj w r))) (B' := fun r => G * β₃ (P r))
    (l := fun i r => L'.l (b i) (P' (proj w r))) (l' := lt) (a := (0 : Fin 3)) (b := 1) (d := 2)
    (fun r hr => (ev r hr).mono fun q hq => by show G * (G⁻¹ * β' (G • P q)) = _; rw [mul_inv_cancel_left, hq]) evl0 (evl 1 (by decide) rfl) (evl 2 (by decide) rfl)
  have hO3 : ∀ r ∈ corner ℝ 2 \ {0}, ∀ i j, DifferentiableAt ℝ (fun q => β₃ (P q) i j) r := fun r hr i j => by
    have h1 : ContDiffAt ℝ 2 P r := (hP.contDiffAt (hVo.mem_nhds (hra r hr))).of_le two
    exact (((h3.smooth i j).contDiffAt (h3.isOpen.mem_nhds (ha3 r hr).2)).comp r h1).differentiableAt (by norm_num)
  have hae : ∀ᵐ r ∂(volume.restrict (corner ℝ 2)), r ∈ corner ℝ 2 \ {0} := by
    filter_upwards [ae_restrict_mem (isCompact_corner 2).isClosed.measurableSet, ae_restrict_of_ae (compl_mem_ae_iff.2 (measure_singleton (0 : Fin 2 → ℝ)))] with r h1 h2 using ⟨h1, h2⟩
  let xt : Fin 3 → Fin 2 → ℂ := ![e • L.x (a 0), L.x (a 1), L.x (a 2)]
  have e3 := faceTerm_left (x := xt) (c := fun i j => L'.c (b i) (b j)) (x' := L'.x ∘ b) (c' := fun i j => L'.c (b i) (b j)) (B := fun r => β₃ (P r))
    (l := lt) (l' := lt) (a := (0 : Fin 3)) (b := 1) (d := 2) (a' := (0 : Fin 3)) (b' := 1) (d' := 2)
    G hε hx0 (hx 1 (by decide)) (hx 2 (by decide)) rfl rfl rfl rfl rfl rfl (hae.mono fun r hr => hO3 r hr)
  let O₂ : Set (Fin 2 → ℝ) := {q | 0 < rad (L.pos ∘ a) q} ∩ P ⁻¹' (L.N (a 0) ∩ L.N (a 1))
  have hO₂ : IsOpen O₂ := hP.continuousOn.isOpen_inter_preimage hVo ((L.isOpen (a 0)).inter (L.isOpen (a 1)))
  have hP4 : ContDiffOn ℝ 2 P O₂ := (hP.of_le two).mono fun q hq => hq.1
  have e4 := faceTerm_scale (x := L.x ∘ a) (c := fun i j => L.c (a i) (a j)) (x' := xt) (c' := fun i j => L'.c (b i) (b j)) (B := fun r => β₃ (P r))
    (l := fun i r => L.l (a i) (P r)) (l' := lt) (a := (0 : Fin 3)) (b := 1) (d := 2) (a' := (0 : Fin 3)) (b' := 1) (d' := 2) (m := m) he rfl rfl rfl
    (hc0 1 (by decide)) (hc0 2 (by decide)) hc (fun r => rfl) (funext fun r => add_zero _) (funext fun r => add_zero _) hO₂
    (fun t ht => ⟨hra _ (hedge t ht), (hUa _ (hedge t ht)).2, hNa 1 one_ne_zero t ht⟩)
    (((L.smooth (a 0)).comp hP4 fun q hq => hq.2.1).of_le (by norm_num)) (((L.smooth (a 1)).comp hP4 fun q hq => hq.2.2).of_le (by norm_num))
  exact e1.trans (e2.symm.trans (e3.trans e4))

end QOU.HyperbolicVolume.Neumann
