import QOU.Core.CuspLinkPrimitive
import Mathlib.Analysis.Real.Cardinality

/-!
# A line that misses the corners of the tiles

There are countably many tiles, so in a given direction only countably many lines meet a corner of a tile. Hence there is a
point strictly inside a given tile whose line in this direction meets no corner.

Archimedean step: T2 exists_generic
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core QOU.Core.IdealGluingCombinatorics QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord
open QOU.Core.CuspLinkLine QOU.Core.CuspLinkPoint

/-- **There is a line that misses the corners.** -/
theorem exists_generic {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
    {W : Fin n × Fin 4 → ℂ × ℂ} {g₀ : SL2C} {τ : ℂ} (hτ : τ ≠ 0) (T : IsTiledLink G pair c₀ W g₀) (j : LinkIdx G pair c₀) :
    ∃ z₀ : ℂ, (∀ k, k ≠ j.1.1.2 → 0 < coord W g₀ j z₀ k) ∧ Generic W g₀ z₀ τ G pair c₀ := by
  obtain ⟨w, hw, hwp⟩ := CuspLinkLabel.exists_weight_pos j.1.1.2
  set p := linkPoint W g₀ j w with hp
  have hc : coord W g₀ j p = w := coord_linkPoint (T.oriented j) hw.apex hw.sum
  obtain ⟨δ, hδ, h1⟩ := exists_pos_of_affine (P := fun k => k ≠ j.1.1.2) (A := coord W g₀ j p)
    (fun k hk => by rw [hc]; exact hwp k hk) (fun k => coord W g₀ j (p + Complex.I * τ) k - coord W g₀ j p k)
  haveI : Countable (LinkIdx G pair c₀) := countable_linkIdx
  let B : Set ℝ := Set.range fun q : LinkIdx G pair c₀ × Fin 4 => PlaneTriangle.cross (linkVertex W g₀ q.1 q.2) τ
  let f : ℝ → ℝ := fun r => PlaneTriangle.cross (p + r * (Complex.I * τ)) τ
  have hτ2 : 0 < τ.re * τ.re + τ.im * τ.im := Complex.normSq_pos.2 hτ
  have hf : Function.Injective f := fun r r' h => by
    simp only [f, PlaneTriangle.cross, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.I_re,
      Complex.I_im, Complex.ofReal_re, Complex.ofReal_im] at h
    have h2 : (r' - r) * (τ.re * τ.re + τ.im * τ.im) = 0 := by linear_combination h
    linarith [(mul_eq_zero.1 h2).resolve_right hτ2.ne']
  obtain ⟨r, hr, hrB⟩ : ∃ r ∈ Set.Ioo 0 δ, f r ∉ B := by
    by_contra hcon
    push_neg at hcon
    exact absurd (Cardinal.Real.Ioo_countable_iff.1 (((Set.countable_range _).preimage hf).mono hcon)) (not_le.2 hδ)
  refine ⟨p + r * (Complex.I * τ), fun k hk => ?_, fun j' s k k' hk hk' hkk h0 h0' => hrB ?_⟩
  · rw [coord_line]
    exact h1 r (by rw [abs_of_pos hr.1]; exact hr.2.le) k hk
  -- a point with two weights zero is a corner
  have hd : ∀ m k k' : Fin 4, k ≠ m → k' ≠ m → k ≠ k' → ∃ a, ∀ b, b ≠ a → b = m ∨ b = k ∨ b = k' := by decide
  obtain ⟨a, ha⟩ := hd _ k k' hk hk' hkk
  set z := p + r * (Complex.I * τ) + s * τ with hz
  have hzero : ∀ b, b ≠ a → coord W g₀ j' z b = 0 := fun b hb => by
    obtain rfl | rfl | rfl := ha b hb
    exacts [coord_apex _ _ _ _, h0, h0']
  have hone := sum_coord (T.oriented j') z
  rw [Finset.sum_eq_single a (fun b _ hb => hzero b hb) (fun h => absurd (Finset.mem_univ a) h)] at hone
  have hv := linkPoint_coord (T.oriented j') z
  rw [linkPoint, Finset.sum_eq_single a (fun b _ hb => by rw [hzero b hb]; simp) (fun h => absurd (Finset.mem_univ a) h),
    hone, Complex.ofReal_one, one_mul] at hv
  refine ⟨(j', a), ?_⟩
  change PlaneTriangle.cross (linkVertex W g₀ j' a) τ = f r
  rw [hv, hz]
  simp only [f, PlaneTriangle.cross, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im]
  ring

end QOU.HyperbolicVolume.Angled
