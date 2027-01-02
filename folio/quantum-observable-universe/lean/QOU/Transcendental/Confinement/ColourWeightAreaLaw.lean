import QOU.Core.ColourCondensationEquivalence
import QOU.Transcendental.Confinement.SU3WilsonAreaLaw
import Mathlib.Algebra.Group.AddChar
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The colour triality supplies the centre in the area law (S6, `qou-f2xg`)

The strong-coupling area law `centre_area_law_four_dim` needs a central `ℤ/3` over which the loop
observable averages to zero. `ColourCondensation.triality` is an additive map from the weights of
the flavoured universe to `ℤ/3`, equal to `1` on every weight of the colour object `W` and `0` on
`V` and on the determinant `Λ³W`. This file connects the two.

The gauge group is the torus `𝕋 = Circle⁴` whose characters are the weights (`char`). Triality gives
a copy of `ℤ/3` in `𝕋` (`trialityCentre`), and an element `v` of it multiplies the character of `x`
by `ω ^ (v · triality x)`.

`weight_area_law`: let `w i` be finitely many weights, all of nonzero triality. For any continuous
plaquette factor `f` on `𝕋` with `a ≤ f ≤ (1 + (7/50) ρ) a`, `0 ≤ ρ ≤ 1`, the loop observable
`Re ∑ i, char (w i)` satisfies `|⟨·⟩| ≤ (number of weights) 2 ^ (2 (Rt + Rx)) ρ ^ (Rt Rx)` on any
finite set of plaquettes of the 4D lattice. `W` satisfies the hypothesis (`triality_wtW`). `V` and
the determinant have triality `0`, so for them the argument says nothing.

**Scope.** The gauge group here is the abelian torus of weights, not `SU(3)` and not the quantum
group. Strong coupling only. For `SU(3)` itself see `SU3WilsonAreaLaw`, where the centre is the cube
roots of unity.

Archimedean step: T3 `weight_area_law`
-/

namespace QOU.Transcendental.Confinement.ColourWeightAreaLaw

open Finset QOU.ColourCondensation QOU.QFaithfulWitness
open PeelingAreaBound hiding star
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

/-- The torus whose characters are the weights. -/
abbrev Torus : Type := (Circle × Circle) × (Circle × Circle)

/-- The character of a weight. -/
noncomputable def char (x : Wt) (g : Torus) : Circle :=
  g.1.1 ^ x.1.1 * g.1.2 ^ x.1.2 * (g.2.1 ^ x.2.1 * g.2.2 ^ x.2.2)

/-- A primitive cube root of unity on the circle. -/
noncomputable def ω : Circle := Circle.exp (2 * Real.pi / 3)

/-- The cube roots of unity, as a character of `ℤ/3`. -/
noncomputable def root : AddChar (ZMod 3) Circle where
  toFun v := ω ^ v.val
  map_zero_eq_one' := by simp
  map_add_eq_mul' a b := by
    have h : ω ^ 3 = 1 := by
      rw [pow_three, ω, ← Circle.exp_add, ← Circle.exp_add,
        show 2 * Real.pi / 3 + (2 * Real.pi / 3 + 2 * Real.pi / 3) = 2 * Real.pi by ring,
        Circle.exp_two_pi]
    rw [ZMod.val_add, ← pow_add]
    conv_rhs => rw [← Nat.div_add_mod (a.val + b.val) 3, pow_add, pow_mul, h, one_pow, one_mul]

/-- **Triality as a central `ℤ/3` of the torus**: trivial on the plane of `V`, diagonal on the
colour plane. -/
noncomputable def trialityCentre : CentralHom 3 Torus where
  φ v := ((1, 1), (root v, root v))
  map_zero := by simp [Prod.ext_iff]
  map_add a b := by simp [AddChar.map_add_eq_mul]
  central a g := mul_comm _ _

/-- The loop observable of a finite family of weights. -/
noncomputable def loopObs {ι : Type*} [Fintype ι] (w : ι → Wt) : C(Torus, ℝ) :=
  ⟨fun g => (∑ i, (char (w i) g : ℂ)).re, by
    have h : ∀ n : ℤ, Continuous fun z : Circle => z ^ n := fun n => continuous_zpow n
    unfold char
    exact Complex.continuous_re.comp (continuous_finset_sum _ fun i _ => continuous_subtype_val.comp
      ((((h _).comp (continuous_fst.comp continuous_fst)).mul ((h _).comp (continuous_snd.comp continuous_fst))).mul
        (((h _).comp (continuous_fst.comp continuous_snd)).mul ((h _).comp (continuous_snd.comp continuous_snd)))))⟩

/-- **Area law for a loop whose weights have nonzero triality.** -/
theorem weight_area_law {ι : Type*} [Fintype ι] (w : ι → Wt) (hw : ∀ i, triality (w i) ≠ 0)
    {T : Type*} [AddCommGroup T] [DecidableEq T] (ε : Fin 2 → T)
    {Λ : Finset (Plaq T (Fin 2))} (hΛ : Ordered Λ) (Rt Rx : ℕ) (f : C(Torus, ℝ)) {a ρ : ℝ}
    (ha : 0 ≤ a) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) (hlow : ∀ g, a ≤ f g)
    (hup : ∀ g, f g ≤ (1 + ρ * (7 / 50)) * a) :
    |linkIntegral (Edge T (Fin 2)) Torus ((∏ q : Λ, ofHol f (pword ε q.1)) *
        ofHol (loopObs w) (rword T (Fin 2) Rt Rx))| ≤
      Fintype.card ι * (2 ^ (2 * (Rt + Rx)) * ρ ^ (Rt * Rx)) *
        linkIntegral (Edge T (Fin 2)) Torus (∏ q : Λ, ofHol f (pword ε q.1)) := by
  -- an element of the centre multiplies a character by a power of a cube root of unity
  have hchar : ∀ (v : ZMod 3) (x : Wt) (g : Torus),
      char x (trialityCentre.φ v * g) = root (v * triality x) * char x g := by
    intro v x g
    have h2 : root (v * triality x) =
        root v ^ x.2.1 * root v ^ x.2.2 := by
      rw [← zpow_add, ← AddChar.map_zsmul_eq_zpow, zsmul_eq_mul, mul_comm]; rfl
    change (1 * g.1.1) ^ x.1.1 * (1 * g.1.2) ^ x.1.2 *
      ((root v * g.2.1) ^ x.2.1 * (root v * g.2.2) ^ x.2.2) = _
    rw [h2, one_mul, one_mul, mul_zpow, mul_zpow, char]
    simp only [mul_assoc, mul_left_comm, mul_comm]
  have hsum : ∀ g, ∑ v : ZMod 3, loopObs w (trialityCentre.φ v * g) = 0 := by
    intro g
    change ∑ v : ZMod 3, (∑ i, (char (w i) (trialityCentre.φ v * g) : ℂ)).re = 0
    rw [← Complex.re_sum, sum_comm, sum_eq_zero, Complex.zero_re]
    intro i _
    simp only [hchar, Circle.coe_mul]
    rw [← sum_mul]
    have h3 : ∑ v : ZMod 3, ((root (v * triality (w i)) : Circle) : ℂ) = 0 := by
      have h4 := Fintype.sum_equiv (Equiv.mulRight₀ (triality (w i)) (hw i))
        (fun v => ((root (v * triality (w i)) : Circle) : ℂ))
        (fun v => ((root v : Circle) : ℂ)) fun _ => rfl
      rw [h4]
      have hω : IsPrimitiveRoot (ω : ℂ) 3 := by
        have := Complex.isPrimitiveRoot_exp 3 (by norm_num)
        have e : (ω : ℂ) = Complex.exp (2 * Real.pi * Complex.I / (3 : ℕ)) := by
          rw [ω, Circle.coe_exp]; congr 1; push_cast; ring
        rwa [e]
      have h5 : ∀ v : ZMod 3, ((root v : Circle) : ℂ) = (ω : ℂ) ^ v.val := fun v =>
        map_pow Circle.coeHom ω v.val
      rw [sum_congr rfl fun v _ => h5 v]
      exact (Fin.sum_univ_eq_sum_range (fun i => (ω : ℂ) ^ i) 3).trans
        (hω.geom_sum_eq_zero (by norm_num))
    rw [h3, zero_mul]
  have hD : ∀ g, |loopObs w g| ≤ Fintype.card ι := fun g => by
    refine (Complex.abs_re_le_norm _).trans ((norm_sum_le _ _).trans ?_)
    simp
  have hm := haarModel (E := Edge T (Fin 2)) trialityCentre (fun q : Λ => pword ε q.1)
    (rword T (Fin 2) Rt Rx) f (loopObs w) ha hlow hup hD hsum
  simp only [wch_pword, wch_rword] at hm
  have h := centre_area_law_four_dim (K := ℝ) ε hΛ (x₀ := 7 / 50) (ρ := ρ) (by norm_num) h0 h1 hm
  simpa only [add_sub_cancel] using h

end QOU.Transcendental.Confinement.ColourWeightAreaLaw
