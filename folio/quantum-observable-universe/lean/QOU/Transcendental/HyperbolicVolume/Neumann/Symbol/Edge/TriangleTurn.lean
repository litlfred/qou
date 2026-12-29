import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TurnLocal
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.IntConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.EdgeValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.EdgePt
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceGauge
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceCongr
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriFlux
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap
import Mathlib.Analysis.Convex.Topology

/-!
# The terms of a triangle for two frames that differ by a rotation

Archimedean step: T3 triTerm_turn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {u u' : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- The function `φ` is a logarithm of the turn from the frame `u` to the frame `u'` along the straight edge from `m` to `n`. The integers `k`
compare the logarithms of the linear forms, and the integers `s` give their signs. -/
def IsEdgeTurn (L : LabelSystem u A) (L' : LabelSystem u' A) (m n : A) (φ : (Fin 3 → ℝ) → ℂ) (k s : A → ℤ) : Prop :=
  ∃ β' : (Fin 3 → ℝ) → SL2C, ∀ t ∈ Icc (0 : ℝ) 1, 0 < edgeRad (L.pos m) (L.pos n) t ∧ SameFrame (u' (edgePt (L.pos m) (L.pos n) t)) (β' (edgePt (L.pos m) (L.pos n) t)) ∧
    ∀ i, i = m ∨ i = n → edgePt (L.pos m) (L.pos n) t ∈ L.N i ∩ L'.N i ∧
      L'.l i (edgePt (L.pos m) (L.pos n) t) = L.l i (edgePt (L.pos m) (L.pos n) t) - φ (edgePt (L.pos m) (L.pos n) t) + k i * (Real.pi * Complex.I) ∧
      Complex.exp (L.l i (edgePt (L.pos m) (L.pos n) t) - φ (edgePt (L.pos m) (L.pos n) t) - s i * (Real.pi * Complex.I)) =
        columnForm (L.x i) β' (edgePt (L.pos m) (L.pos n) t)

/-- The term of the edge from `m` to `n`. -/
noncomputable def turnValue (L : LabelSystem u A) (φ : (Fin 3 → ℝ) → ℂ) (k s : A → ℤ) (m n : A) : CModPiSq :=
  edgeValue L.c (fun i t => L.l i (edgePt (L.pos m) (L.pos n) t)) (fun t => φ (edgePt (L.pos m) (L.pos n) t)) k s m n

/-- **The change of the term of a straight triangle** when the frame turns: the flux of the 2-form `h' ∧ h`, and terms of the three edges. -/
theorem triTerm_turn (L : LabelSystem u A) (L' : LabelSystem u' A) (hp : L'.pos = L.pos) (hx : L'.x = L.x) (hc : L'.c = L.c)
    {β β' : (Fin 3 → ℝ) → SL2C} {U U' : Set (Fin 3 → ℝ)} (h : IsSheet u U β) (h' : IsSheet u' U' β') {a : Fin 3 → A} (ha : Function.Injective a)
    (hr : ∀ r ∈ corner ℝ 2, 0 < rad (L.pos ∘ a) r) (hU : ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) r ∈ U ∩ U')
    (hN : ∀ i, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) r ∈ L.N (a i) ∩ L'.N (a i))
    (hturn : ∀ p ∈ U ∩ U', ∃ ζ : Circle, SameFrame (u' p) (u p * rotation ζ))
    (hdet : ∀ i j, i < j → Complex.exp (L.c (a i) (a j)) = L.x (a i) 0 * L.x (a j) 1 - L.x (a i) 1 * L.x (a j) 0) {V : (Fin 3 → ℝ) → Fin 3 → ℂ}
    (hV : ∀ r ∈ corner ℝ 2, V (straightPt (L.pos ∘ a) r) = wedge (diagForm β' (straightPt (L.pos ∘ a) r)) (diagForm β (straightPt (L.pos ∘ a) r))) :
    ∃ (φ : (Fin 3 → ℝ) → ℂ) (k s : A → ℤ), IsEdgeTurn L L' (a 1) (a 2) φ k s ∧ IsEdgeTurn L L' (a 0) (a 2) φ k s ∧ IsEdgeTurn L L' (a 0) (a 1) φ k s ∧
      L'.triTerm β' a = L.triTerm β a + cls (triFlux V (straightPt (L.pos ∘ a))) +
        (turnValue L φ k s (a 1) (a 2) - turnValue L φ k s (a 0) (a 2) + turnValue L φ k s (a 0) (a 1)) := by
  let P := straightPt (L.pos ∘ a)
  obtain ⟨hVo, hP, -⟩ := contDiffOn_straightPt (L.pos ∘ a)
  let G : Set (Fin 3 → ℝ) := (U ∩ U') ∩ ⋂ i, (L.N (a i) ∩ L'.N (a i))
  have hG : IsOpen G := (h.isOpen.inter h'.isOpen).inter (isOpen_iInter_of_finite fun i => (L.isOpen (a i)).inter (L'.isOpen (a i)))
  let O : Set (Fin 2 → ℝ) := {q | 0 < rad (L.pos ∘ a) q} ∩ P ⁻¹' G
  have hO : IsOpen O := hP.continuousOn.isOpen_inter_preimage hVo hG
  have hOS : corner ℝ 2 ⊆ O := fun q hq => ⟨hr q hq, hU q hq, mem_iInter.2 fun i => hN i q hq⟩
  have hP2 : ContDiffOn ℝ 2 P O := (hP.of_le (by exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))).mono fun q hq => hq.1
  -- a convex neighbourhood of the triangle
  obtain ⟨T, hT, hTc, hST, hTO⟩ : ∃ T : Set (Fin 2 → ℝ), IsOpen T ∧ IsPreconnected T ∧ corner ℝ 2 ⊆ T ∧ T ⊆ O := by
    obtain ⟨δ, hδ, hδO⟩ := (isCompact_corner 2).exists_thickening_subset_open hO hOS
    have hcv : Convex ℝ (corner ℝ 2) := fun x hx y hy s t hs ht hst => by
      refine ⟨fun j => add_nonneg (mul_nonneg hs (hx.1 j)) (mul_nonneg ht (hy.1 j)), ?_⟩
      have h1 : ∑ j, (s • x + t • y) j = s * ∑ j, x j + t * ∑ j, y j := by
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib, Finset.mul_sum]
      rw [h1]
      calc s * ∑ j, x j + t * ∑ j, y j ≤ s * 1 + t * 1 := add_le_add (mul_le_mul_of_nonneg_left hx.2 hs) (mul_le_mul_of_nonneg_left hy.2 ht)
        _ = 1 := by rw [mul_one, mul_one, hst]
    exact ⟨Metric.thickening δ (corner ℝ 2), Metric.isOpen_thickening, (hcv.thickening δ).isPreconnected, Metric.self_subset_thickening hδ _, hδO⟩
  have hPT : ContDiffOn ℝ 2 P T := hP2.mono hTO
  have hmN : ∀ i, ∀ q ∈ T, P q ∈ L.N (a i) ∩ L'.N (a i) := fun i q hq => mem_iInter.1 (hTO hq).2.2 i
  have hmU : ∀ q ∈ T, P q ∈ U ∩ U' := fun q hq => (hTO hq).2.1
  -- the consequences at a point
  have hl3 : ∀ i, ∀ p ∈ G, ContDiffAt ℝ 2 (L.l (a i)) p := fun i p hp => (L.smooth (a i)).contDiffAt ((L.isOpen _).mem_nhds (mem_iInter.1 hp.2 i).1)
  have hl3' : ∀ i, ∀ p ∈ G, ContDiffAt ℝ 2 (L'.l (a i)) p := fun i p hp => (L'.smooth (a i)).contDiffAt ((L'.isOpen _).mem_nhds (mem_iInter.1 hp.2 i).2)
  have hβ3 : ∀ p ∈ G, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p := fun p hp i j => (h.smooth i j).contDiffAt (h.isOpen.mem_nhds hp.1.1)
  have hβ3' : ∀ p ∈ G, ∀ i j, ContDiffAt ℝ 2 (fun q => β' q i j) p := fun p hp i j => (h'.smooth i j).contDiffAt (h'.isOpen.mem_nhds hp.1.2)
  have key := fun p (hpG : p ∈ G) => turn_logs (hβ3 p hpG) (hβ3' p hpG) (by
      filter_upwards [hG.mem_nhds hpG] with q hq
      obtain ⟨ζ, hζ⟩ := hturn q hq.1
      exact ⟨ζ, (h'.same q hq.1.2).symm.trans (hζ.trans ((h.same q hq.1.1).mul_right _))⟩)
    (x := fun i => L.x (a i)) (l := fun i => L.l (a i)) (l' := fun i => L'.l (a i)) (fun i => (hl3 i p hpG).differentiableAt (by norm_num))
    (fun i => (hl3' i p hpG).differentiableAt (by norm_num))
    (fun i => by filter_upwards [hG.mem_nhds hpG] with q hq using L.log (a i) q (mem_iInter.1 hq.2 i).1 β (h.same q hq.1.1))
    (fun i => by
      filter_upwards [hG.mem_nhds hpG] with q hq
      have := (L'.log (a i) q (mem_iInter.1 hq.2 i).2 β' (h'.same q hq.1.2)).2
      rwa [hx] at this)
  have hTG : ∀ q ∈ T, P q ∈ G := fun q hq => (hTO hq).2
  let φ : (Fin 3 → ℝ) → ℂ := fun p => L.l (a 0) p - L'.l (a 0) p
  have hcl : ∀ i, ContDiffOn ℝ 2 (fun q => L.l (a i) (P q)) T := fun i q hq => (ContDiffAt.comp q (hl3 i _ (hTG q hq)) (hPT.contDiffAt (hT.mem_nhds hq))).contDiffWithinAt
  have hcl' : ∀ i, ContDiffOn ℝ 2 (fun q => L'.l (a i) (P q)) T := fun i q hq => (ContDiffAt.comp q (hl3' i _ (hTG q hq)) (hPT.contDiffAt (hT.mem_nhds hq))).contDiffWithinAt
  have hcφ : ContDiffOn ℝ 2 (fun q => φ (P q)) T := (hcl 0).sub (hcl' 0)
  have hcβ' : ∀ i j, ContDiffOn ℝ 2 (fun q => β' (P q) i j) T := fun i j q hq =>
    (ContDiffAt.comp (g := fun p => β' p i j) q (hβ3' _ (hTG q hq) i j) (hPT.contDiffAt (hT.mem_nhds hq))).contDiffWithinAt
  have hcβ : ∀ i j, ContDiffOn ℝ 2 (fun q => β (P q) i j) T := fun i j q hq =>
    (ContDiffAt.comp (g := fun p => β p i j) q (hβ3 _ (hTG q hq) i j) (hPT.contDiffAt (hT.mem_nhds hq))).contDiffWithinAt
  -- the integers
  have hK : ∀ i, ∃ n : ℤ, ∀ q ∈ T, L'.l (a i) (P q) - L.l (a i) (P q) + φ (P q) = n * (Real.pi * Complex.I) := fun i =>
    exists_int_const hTc (((hcl' i).continuousOn.sub (hcl i).continuousOn).add hcφ.continuousOn) fun q hq => (key _ (hTG q hq)).1 i 0
  choose K hK using hK
  have hR : ∀ i, ∃ n : ℤ, ∀ q ∈ T, Complex.exp (L.l (a i) (P q) - φ (P q) - n * (Real.pi * Complex.I)) = columnForm (L.x (a i)) β' (P q) := fun i => by
    have c1 : ContinuousOn (fun q => Complex.exp (L.l (a i) (P q) - φ (P q))) T := Complex.continuous_exp.comp_continuousOn ((hcl i).continuousOn.sub hcφ.continuousOn)
    have c2 : ContinuousOn (fun q => columnForm (L.x (a i)) β' (P q)) T :=
      (continuousOn_const.mul (hcβ' 0 1).continuousOn).add (continuousOn_const.mul (hcβ' 1 1).continuousOn)
    rcases hTc.eq_or_eq_neg_of_sq_eq c1 c2 (fun q hq => ((key _ (hTG q hq)).2.1 i 0).2) (fun hq => ((key _ (hTG _ hq)).2.1 i 0).1) with e | e
    · exact ⟨0, fun q hq => by rw [Int.cast_zero, zero_mul, sub_zero]; exact e hq⟩
    · refine ⟨1, fun q hq => ?_⟩
      rw [Complex.exp_sub, Int.cast_one, one_mul, Complex.exp_pi_mul_I]
      have := e hq
      simp only [Pi.neg_apply] at this
      rw [this]; ring
  choose R hR using hR
  let k : A → ℤ := Function.extend a K 0
  let s : A → ℤ := Function.extend a R 0
  have hk : ∀ i, k (a i) = K i := fun i => ha.extend_apply K 0 i
  have hs : ∀ i, s (a i) = R i := fun i => ha.extend_apply R 0 i
  obtain ⟨he, -, -, her⟩ := edgePt_props
  have hc0 : ∀ t ∈ Icc (0 : ℝ) 1, (![t, 0] : Fin 2 → ℝ) ∈ corner ℝ 2 := fun t ht =>
    ⟨fun j => by fin_cases j <;> [exact ht.1; exact le_rfl], by simpa [Fin.sum_univ_two] using ht.2⟩
  have hc1 : ∀ t ∈ Icc (0 : ℝ) 1, (![0, t] : Fin 2 → ℝ) ∈ corner ℝ 2 := fun t ht =>
    ⟨fun j => by fin_cases j <;> [exact le_rfl; exact ht.1], by simpa [Fin.sum_univ_two] using ht.2⟩
  have hc2 : ∀ t ∈ Icc (0 : ℝ) 1, (![1 - t, t] : Fin 2 → ℝ) ∈ corner ℝ 2 := fun t ht =>
    ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩
  have hdata : ∀ (i j : Fin 3) (e : ℝ → Fin 2 → ℝ), (∀ t ∈ Icc (0 : ℝ) 1, e t ∈ corner ℝ 2) → (∀ t, P (e t) = edgePt (L.pos (a i)) (L.pos (a j)) t) →
      (∀ t, rad (L.pos ∘ a) (e t) = edgeRad (L.pos (a i)) (L.pos (a j)) t) → IsEdgeTurn L L' (a i) (a j) φ k s := fun i j e he1 he2 he3 => by
    refine ⟨β', fun t ht => ?_⟩
    have hq := hST (he1 t ht)
    rw [← he2 t, ← he3 t]
    refine ⟨hr _ (he1 t ht), h'.same _ (hmU _ hq).2, fun m hm => ?_⟩
    obtain ⟨l, rfl⟩ : ∃ l, m = a l := by rcases hm with rfl | rfl <;> exact ⟨_, rfl⟩
    exact ⟨hmN l _ hq, by rw [hk, ← hK l _ hq]; ring, by rw [hs]; exact hR l _ hq⟩
  have p01 : ∀ t, P ![t, 0] = edgePt (L.pos (a 0)) (L.pos (a 1)) t := fun t => (he (L.pos ∘ a) t).1
  have p02 : ∀ t, P ![0, t] = edgePt (L.pos (a 0)) (L.pos (a 2)) t := fun t => (he (L.pos ∘ a) t).2.1
  have p12 : ∀ t, P ![1 - t, t] = edgePt (L.pos (a 1)) (L.pos (a 2)) t := fun t => (he (L.pos ∘ a) t).2.2
  refine ⟨φ, k, s, hdata 1 2 _ hc2 p12 fun t => (her (L.pos ∘ a) t).2.2, hdata 0 2 _ hc1 p02 fun t => (her (L.pos ∘ a) t).2.1,
    hdata 0 1 _ hc0 p01 fun t => (her (L.pos ∘ a) t).1, ?_⟩
  -- the change of the logarithms by constants
  have t1 : L'.triTerm β' a = faceTerm L.x L.c (fun r => β' (P r)) (fun i r => (L.l i (P r) - φ (P r)) + k i * (Real.pi * Complex.I)) (a 0) (a 1) (a 2) := by
    show faceTerm L'.x L'.c (fun r => β' (straightPt (L'.pos ∘ a) r)) (fun i r => L'.l i (straightPt (L'.pos ∘ a) r)) _ _ _ = _
    rw [hp, hx, hc]
    have h1 : ∀ i, ∀ r ∈ corner ℝ 2, (fun r => L'.l (a i) (P r)) =ᶠ[𝓝 r] fun r => (L.l (a i) (P r) - φ (P r)) + k (a i) * (Real.pi * Complex.I) := fun i r hrr => by
      filter_upwards [hT.mem_nhds (hST hrr)] with q hq
      rw [hk, ← hK i q hq]; ring
    have h2 : ∀ t ∈ Set.Icc (0 : ℝ) 1, (![1 - t, t] : Fin 2 → ℝ) ∈ corner ℝ 2 := fun t ht =>
      ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩
    exact faceTerm_congr (fun r _ => EventuallyEq.rfl) (fun r hr => h1 0 r hr.1) (fun t ht => h1 1 _ (h2 t ht)) fun t ht => h1 2 _ (h2 t ht)
  have hm1 : (![0, 1] : Fin 2 → ℝ) ∈ corner ℝ 2 := hc1 1 ⟨zero_le_one, le_rfl⟩
  have t2 := faceTerm_shift (x := L.x) (c := L.c) (s := s) (B := fun r => β' (P r)) (l := fun i r => L.l i (P r) - φ (P r)) (a := a 0) (b := a 1) (d := a 2)
    { cone := by
        have hv : ∀ i, Complex.exp (L.l (a i) (P ![0, 1]) - φ (P ![0, 1]) - s (a i) * (Real.pi * Complex.I)) = columnForm (L.x (a i)) β' (P ![0, 1]) := fun i => by
          rw [hs]; exact hR i _ (hST hm1)
        exact ⟨hv 0, hv 1, hv 2, hdet 0 1 (by decide), hdet 0 2 (by decide), hdet 1 2 (by decide)⟩
      smooth := ⟨T, hT, hST, ((hcl 0).sub hcφ).of_le (by norm_num), ((hcl 1).sub hcφ).of_le (by norm_num)⟩ } k
  -- the turn of the frame
  have hφ3 : ∀ q ∈ T, DifferentiableAt ℝ φ (P q) := fun q hq =>
    ((hl3 0 _ (hTG q hq)).sub (hl3' 0 _ (hTG q hq))).differentiableAt (by norm_num)
  have hPd : ∀ q ∈ T, HasFDerivAt P (fderiv ℝ P q) q := fun q hq => ((hPT.contDiffAt (hT.mem_nhds hq)).differentiableAt (by norm_num)).hasFDerivAt
  have hdg : ∀ r ∈ corner ℝ 2, ∀ v, diagAt (fun r => β' (P r)) r v = diagAt (fun r => β (P r)) r v + fderiv ℝ (fun r => φ (P r)) r v := fun r hrr v => by
    have hq := hST hrr
    have h1 := (key _ (hTG r hq)).2.2.1 0 (fderiv ℝ P r v)
    rw [diagAt_comp (hPd r hq) fun i j => (hβ3' _ (hTG r hq) i j).differentiableAt (by norm_num),
      diagAt_comp (hPd r hq) fun i j => (hβ3 _ (hTG r hq) i j).differentiableAt (by norm_num), h1]
    have h2 : fderiv ℝ (fun r => φ (P r)) r = _ := ((hφ3 r hq).hasFDerivAt.comp r (hPd r hq)).fderiv
    rw [h2]; rfl
  obtain ⟨m, hm, hcol⟩ := (key _ (hTG _ (hST hm1))).2.2.2
  have t3 := faceTerm_gauge (x := L.x) (c := L.c) (B := fun r => β' (P r)) (B' := fun r => β (P r)) (l := fun i r => L.l i (P r)) (φ := fun r => φ (P r))
    (a := a 0) (b := a 1) (d := a 2) hT hST hcβ (hcl 0) (hcl 1) hcφ hdg hm hcol
  have t4 : gaugeInt (fun r v => fderiv ℝ (fun r => φ (P r)) r v) (fun r => β (P r)) = triFlux V P :=
    setIntegral_congr_fun (isCompact_corner 2).isClosed.measurableSet fun r hrr => by
      have hq := hST hrr
      have g1 : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ p ∈ G, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ∀ j,
          diagAt (fun r => β (P r)) r (Pi.single j 1) = ∑ i, diagForm β (P r) i * (partialPt P r j i : ℂ) := fun hb j => by
        rw [diagAt_comp (hPd r hq) fun i j => (hb _ (hTG r hq) i j).differentiableAt (by norm_num), diagAt_eq_sum]; rfl
      have g2 := hdg r hrr
      show _ = triDet (V (P r)) (partialPt P r 0) (partialPt P r 1)
      rw [show V (P r) = _ from hV r hrr, triDet_wedge]
      rw [← g1 hβ3 0, ← g1 hβ3 1, ← g1 hβ3' 0, ← g1 hβ3' 1, g2, g2]
      ring
  have t5 : ∀ (e : ℝ → Fin 2 → ℝ) (X Y : Fin 2 → ℝ) (i j : Fin 3), (∀ t : ℝ, (1 - t) • X + t • Y = e t) → (∀ t, P (e t) = edgePt (L.pos (a i)) (L.pos (a j)) t) →
      segInt (fun r => φ (P r)) (fun r => L.l (a i) (P r)) X Y =
        ∫ t in (0 : ℝ)..1, theta (fun t => φ (edgePt (L.pos (a i)) (L.pos (a j)) t)) (fun t => L.l (a i) (edgePt (L.pos (a i)) (L.pos (a j)) t)) t := fun e X Y i j h1 h2 => by
    simp only [segInt, h1, h2]
  have t12 := t5 (fun t => ![1 - t, t]) ![1, 0] ![0, 1] 1 2 (fun t => by funext j; fin_cases j <;> simp) p12
  have t02 := t5 (fun t => ![0, t]) 0 ![0, 1] 0 2 (fun t => by funext j; fin_cases j <;> simp) p02
  have t01 := t5 (fun t => ![t, 0]) 0 ![1, 0] 0 1 (fun t => by funext j; fin_cases j <;> simp) p01
  have q0 : P ![0, 0] = edgePt (L.pos (a 0)) (L.pos (a 1)) 0 := p01 0
  have q0' : P ![0, 0] = edgePt (L.pos (a 0)) (L.pos (a 2)) 0 := p02 0
  have q1 : P ![1, 0] = edgePt (L.pos (a 0)) (L.pos (a 1)) 1 := p01 1
  have q1' : P ![1, 0] = edgePt (L.pos (a 1)) (L.pos (a 2)) 0 := by have := p12 0; rwa [sub_zero] at this
  have q2 : P ![0, 1] = edgePt (L.pos (a 0)) (L.pos (a 2)) 1 := p02 1
  have q2' : P ![0, 1] = edgePt (L.pos (a 1)) (L.pos (a 2)) 1 := by have := p12 1; rwa [sub_self] at this
  have t6 : L.triTerm β a = faceTerm L.x L.c (fun r => β (P r)) (fun i r => L.l i (P r)) (a 0) (a 1) (a 2) := rfl
  rw [t1, t2, t3, t4, t12, t02, t01, ← t6]
  simp only [turnValue, edgeValue, ← q0, ← q0', ← q1, ← q1', ← q2, ← q2']
  abel

end QOU.HyperbolicVolume.Neumann
