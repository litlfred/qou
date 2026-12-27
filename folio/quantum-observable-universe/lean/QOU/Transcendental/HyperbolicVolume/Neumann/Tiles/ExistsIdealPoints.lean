import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SumIdealFlags
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.EquivariantLog
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DensityBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealNbhds
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.StabilizerLog
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.IdealPointOf

/-!
# Labelled ideal points exist

For finitely many ideal points with nontrivial stabilizers there are a section with singular curves, a density that corrects it, labelled points, and
neighbourhoods and logarithms at the ideal points.

Archimedean step: T1 exists_ideal_points
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.SlTwoEntries QOU.Core.VectorAction
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **Labelled ideal points exist.** -/
theorem exists_ideal_points [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S₀ : FrameField Γ) {J : Type} [Finite J] (z : J → ℂ)
    (hz : ∀ j, ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) ![z j, 1] = c • ![z j, 1]) :
    ∃ (S : TurnSection Γ) (F : S.TubeFrame) (E : F.Form) (κ : (Fin 3 → ℝ) → ℂ) (X : Type) (_ : MulAction Γ X) (Q : Labelling F X) (P : J → IdealPoint Q),
      (∃ K ⊆ upperHalfSpace, IsCompact K ∧ ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → S.s p = S₀.s p) ∧
      (∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p) ∧
      (∀ p ∈ F.T, ∀ β, IsLift F.b p β → κ p = density β p + div E.V p) ∧ Continuous (relDensity κ) ∧ (∃ B : ℝ, ∀ y, ‖relDensity κ y‖ ≤ B) ∧
      (∀ (γ : Γ) y, relDensity κ (smulH (Q.ψ γ) y) = relDensity κ y) ∧ ∀ j, (P j).T.z = z j ∧ (P j).T.x = ![1, -z j] := by
  -- the coordinates
  have hcol : ∀ j, ∃ H : SL2, (toSL2C H)⁻¹ 0 0 = z j ∧ (toSL2C H)⁻¹ 1 0 = 1 ∧ (IsAxisCoord Γ (toSL2C H) ∨ IsCuspCoord Γ (toSL2C H)) := fun j => by
    obtain ⟨δ, hδ, c, hc⟩ := hz j
    obtain ⟨a0, a1, a2, a3⟩ := slMk_entries (0 : ℂ) 1 (-1) (z j) (by ring)
    obtain ⟨b0, b1, b2, b3⟩ := inv_entries (slMk (0 : ℂ) 1 (-1) (z j) (by ring))
    rw [a3] at b0
    rw [a2, neg_neg] at b2
    have c0 : (δ : SL2C) 0 0 * z j + (δ : SL2C) 0 1 * 1 = c * z j := congrFun hc 0
    have c1 : (δ : SL2C) 1 0 * z j + (δ : SL2C) 1 1 * 1 = c * 1 := congrFun hc 1
    obtain ⟨H, h1, h2⟩ := exists_ideal_coord h hfree (H₀ := slMk (0 : ℂ) 1 (-1) (z j) (by ring)) ⟨δ, δ.2, fun e => hδ (Subtype.ext e), by
      rw [mul_entry, mul_entry, mul_entry, b0, b2, a2, a3]
      linear_combination z j * c1 - c0⟩
    exact ⟨H, by rw [h1, b0], by rw [h1, b2], h2⟩
  choose H H0 H1 hJ using hcol
  let x : J → Fin 2 → ℂ := fun j => ![1, -z j]
  have hx : ∀ j, x j ≠ 0 := fun j e => one_ne_zero (congrFun e 0)
  have hxH : ∀ j, x j 0 * (toSL2C (H j))⁻¹ 0 0 + x j 1 * (toSL2C (H j))⁻¹ 1 0 = 0 := fun j => by
    rw [H0, H1]; show 1 * z j + -z j * 1 = 0; ring
  -- the section, the tube, and the density
  obtain ⟨S, ⟨K, hK1, hK2, hK3⟩, ⟨A, hA, hA1, hA2⟩, hax, hcu⟩ := exists_ideal_section h hfree S₀ H hx
  obtain ⟨F, hF⟩ := S.exists_ideal_nbhds h hfree hJ hx hxH hA hA1 hA2 hax hcu
  choose k s hk hs hks hav β l B hch using hF
  obtain ⟨E⟩ := F.exists_form h hfree
  obtain ⟨κ, k1, k2, k3, k4⟩ := E.exists_density h
  obtain ⟨k5, k6⟩ := E.exists_density_bound h hvol hfree hK2 hK1 hK3 k1 k3 k4
  -- the labels
  let V : Set (Fin 2 → ℂ) := ⋃ j, range fun γ : Γ => fun i => x j 0 * (γ : SL2C) 0 i + x j 1 * (γ : SL2C) 1 i
  obtain ⟨X, act', Q, hQ⟩ := exists_labelling hfree h F (V := V) (countable_iUnion fun j => countable_range _) (fun h0 => by
      obtain ⟨j, γ, hγ⟩ := mem_iUnion.1 h0
      have e0 := congrFun hγ 0
      have e1 := congrFun hγ 1
      simp only [Pi.zero_apply] at e0 e1
      have d := sl_det (γ : SL2C)
      refine hx j (funext fun i => ?_)
      fin_cases i
      · show x j 0 = 0
        linear_combination (γ : SL2C) 1 1 * e0 - (γ : SL2C) 1 0 * e1 - x j 0 * d
      · show x j 1 = 0
        linear_combination -(γ : SL2C) 0 1 * e0 + (γ : SL2C) 0 0 * e1 - x j 1 * d) fun γ v w hw hv => by
      obtain ⟨j, δ, rfl⟩ := mem_iUnion.1 hw
      refine mem_iUnion.2 ⟨j, δ * γ, funext fun i => ?_⟩
      rw [← hv]
      beta_reduce
      rw [Subgroup.coe_mul, mul_entry, mul_entry]
      ring
  have hcs : ∀ (g : Γ) y, coordPt (smulH (Q.ψ g) y) = g • coordPt y := fun g y => by
    refine ((mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH (Q.ψ g) y)).symm.trans ?_
    rw [Q.hψ]; rfl
  have hxV : ∀ j, x j ∈ V := fun j => mem_iUnion.2 ⟨j, 1, funext fun i => by
    beta_reduce
    rw [Subgroup.coe_one]
    fin_cases i
    · show x j 0 * 1 + x j 1 * 0 = x j 0; ring
    · show x j 0 * 0 + x j 1 * 1 = x j 1; ring⟩
  have hdet : ∀ j a, x j 0 * Q.L'.x a 1 - x j 1 * Q.L'.x a 0 ≠ 0 := fun j a => by rw [Q.pair.x_eq]; exact hQ a _ (hxV j)
  -- the stabilizers
  have hvec : ∀ j, idealOf ![z j, 1] = some (z j) := fun j => by
    unfold idealOf; rw [if_neg (show (![z j, 1] : Fin 2 → ℂ) 1 ≠ 0 from one_ne_zero)]; exact congrArg some (div_one _)
  have hv0 : ∀ j, (![z j, 1] : Fin 2 → ℂ) ≠ 0 := fun j e => one_ne_zero (congrFun e 1)
  have hst : ∀ j (γ : Γ), smulB (Q.ψ γ) (some (z j)) = some (z j) → (toSL2C (H j) * γ * (toSL2C (H j))⁻¹) 1 0 = 0 := fun j γ hγ => by
    rw [← hvec, smulB_idealOf _ (hv0 j), Q.hψ] at hγ
    have hne : act (γ : SL2C) ![z j, 1] ≠ 0 := fun e => by
      have : act (γ : SL2C)⁻¹ (act (γ : SL2C) ![z j, 1]) = ![z j, 1] := by rw [← act_mul, inv_mul_cancel, act_one]
      rw [e] at this
      exact hv0 j (this.symm.trans (by funext i; simp [act]))
    obtain ⟨c, -, hc⟩ := idealOf_eq hne (hv0 j) hγ
    have c0 : (γ : SL2C) 0 0 * z j + (γ : SL2C) 0 1 * 1 = c * z j := congrFun hc 0
    have c1 : (γ : SL2C) 1 0 * z j + (γ : SL2C) 1 1 * 1 = c * 1 := congrFun hc 1
    obtain ⟨b0, -, b2, -⟩ := inv_entries (toSL2C (H j))
    have h11 : toSL2C (H j) 1 1 = z j := b0.symm.trans (H0 j)
    have h10 : toSL2C (H j) 1 0 = -1 := by have := b2.symm.trans (H1 j); linear_combination -this
    rw [mul_entry, mul_entry, mul_entry, H0, H1, h11, h10]
    linear_combination z j * c1 - c0
  have hu : ∀ j, ∀ γ : Γ, ∀ p ∈ idealNbhd (H j) (horoTube (k j) (s j)), γ • p ∈ idealNbhd (H j) (horoTube (k j) (s j)) → SameFrame (S.s (γ • p)) (γ * S.s p) :=
    fun j γ p hp _ => S.equivariant γ γ.2 p ⟨hp.1, fun hl => hav j p hp (F.link_subset hl)⟩
  choose m hm hm' using fun j => exists_stabilizer_log (hk j) (hs j) ((hks j).imp (fun e => e) fun e => e) (hxH j) (hch j) (hu j)
  -- the logarithms
  have hC : ∀ j, ∃ C : X → ℂ, (∀ a, Complex.exp (2 * C a) = (x j 0 * Q.L'.x a 1 - x j 1 * Q.L'.x a 0) ^ 2) ∧
      ∀ γ : Γ, smulB (Q.ψ γ) (some (z j)) = some (z j) → ∀ a, C (γ • a) = C a + m j γ := fun j => by
    let G : Subgroup Γ :=
      { carrier := {γ | smulB (Q.ψ γ) (some (z j)) = some (z j)}
        one_mem' := by show smulB (Q.ψ 1) _ = _; rw [map_one, smulB_one]
        mul_mem' := fun {a b} ha hb => by
          show smulB (Q.ψ (a * b)) _ = _
          rw [map_mul, smulB_mul]; exact (congrArg _ hb).trans ha
        inv_mem' := fun {a} ha => by
          have ha' : smulB (Q.ψ a) (some (z j)) = some (z j) := ha
          show smulB (Q.ψ a⁻¹) _ = _
          conv_lhs => rw [← ha']
          rw [← smulB_mul, ← map_mul, inv_mul_cancel, map_one, smulB_one] }
    obtain ⟨C, c1, c2⟩ := exists_equivariant_log (G := G) (X := X) (fun g a e => Subtype.ext (hfree g (coordPt (Q.e a)) (coordPt_mem _) (by
        have e' : (g : Γ) • a = a := e
        have := congrArg coordPt (Q.smul g a)
        rw [e'] at this
        exact ((hcs g _).symm.trans this.symm)))) (m := fun g => m j g)
      (fun g g' => hm j _ _ (hst j _ g.2) (hst j _ g'.2)) (f := fun a => x j 0 * Q.L'.x a 1 - x j 1 * Q.L'.x a 0) (hdet j) fun g a => by
        obtain ⟨⟨e, he, e1, e2⟩, -⟩ := hm' j g (hst j _ g.2)
        have s0 := Q.pair.smul_x g a 0
        have s1 := Q.pair.smul_x g a 1
        rw [Q.hψ, ← Q.pair.x_eq] at s0 s1
        have d := sl_det ((g : Γ) : SL2C)
        have e20 := e2 0
        have e21 := e2 1
        rw [e1, ← mul_pow]
        congr 1
        show x j 0 * Q.L'.x ((g : Γ) • a) 1 - x j 1 * Q.L'.x ((g : Γ) • a) 0 = _
        beta_reduce
        rw [← s0, ← s1]
        linear_combination (-(x j 0 * Q.L'.x ((g : Γ) • a) 1 - x j 1 * Q.L'.x ((g : Γ) • a) 0)) * d +
          (Q.L'.x ((g : Γ) • a) 0 * ((g : Γ) : SL2C) 0 1 + Q.L'.x ((g : Γ) • a) 1 * ((g : Γ) : SL2C) 1 1) * e20 -
          (Q.L'.x ((g : Γ) • a) 0 * ((g : Γ) : SL2C) 0 0 + Q.L'.x ((g : Γ) • a) 1 * ((g : Γ) : SL2C) 1 0) * e21
    exact ⟨C, c1, fun γ hγ a => c2 ⟨γ, hγ⟩ a⟩
  choose C c1 c2 using hC
  have hzr : ∀ j, ∃ r : ℝ, 0 ≤ r ∧ hermAct (ent (H j)) (hermVec ![(z j).re, (z j).im, 0]) = r • (1, 0, 0) := fun j => by
    obtain ⟨r, hr, e⟩ := liftB_smulB (H j) (some (z j))
    have hn : smulB (H j) (some (z j)) = none := by
      rw [← hvec, smulB_idealOf _ (hv0 j)]
      refine if_pos ?_
      show toSL2C (H j) 1 0 * z j + toSL2C (H j) 1 1 * 1 = 0
      obtain ⟨b0, -, b2, -⟩ := inv_entries (toSL2C (H j))
      rw [H0] at b0
      rw [H1] at b2
      linear_combination z j * b2 - b0
    have hzv : hermVec ![(z j).re, (z j).im, 0] = liftB (some (z j)) := by
      show (((z j).re ^ 2 + (z j).im ^ 2 + 0 ^ 2, ⟨(z j).re, (z j).im⟩, 1) : ℝ × ℂ × ℝ) = (‖z j‖ ^ 2, z j, 1)
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
      refine Prod.ext ?_ rfl
      show _ = (z j).re * (z j).re + (z j).im * (z j).im; ring
    refine ⟨r⁻¹, (inv_pos.2 hr).le, ?_⟩
    rw [hn] at e
    rw [hzv, show ((1, 0, 0) : ℝ × ℂ × ℝ) = liftB none from rfl, e, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
  choose r hr hrz using hzr
  refine ⟨S, F, E, κ, X, act', Q, fun j =>
    { H := H j
      k := k j
      s := s j
      hk := hk j
      hs := hs j
      T := { z := z j, x := x j, β := β j, l := l j, K := B j, chart := hch j, c := C j, det := fun a => ⟨hdet j a, c1 j a⟩ }
      avoid := hav j
      r := r j
      hr := hr j
      hz := hrz j
      hx := by show 1 * z j + -z j = 0; ring
      m := m j
      add := fun γ γ' hγ hγ' => hm j _ _ (hst j _ hγ) (hst j _ hγ')
      stab := fun γ hγ => ⟨(hm' j γ (hst j _ hγ)).1, (hm' j γ (hst j _ hγ)).2, c2 j γ hγ⟩
      small := fun γ hγ p hp => smul_mem_idealNbhd (mul_nonneg (by norm_num) (hk j)) (mul_nonneg (by norm_num) (hs j))
        ((hks j).imp (fun e => ⟨e.1, by rw [e.2, mul_zero]⟩) fun e => ⟨e.1, by rw [e.2, mul_zero]⟩) γ.2 (hst j _ hγ) hp },
    ⟨K, hK1, hK2, hK3⟩, k1, k2, k5, k6, fun γ y => ?_, fun j => ⟨rfl, rfl⟩⟩
  have := k4 γ (coordPt y) (coordPt_mem y)
  unfold relDensity
  rw [hcs]
  exact this

end QOU.HyperbolicVolume.Neumann
