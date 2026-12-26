import QOU.Core.FoldedProduct
import QOU.Transcendental.SimplexGluing.Rescale

/-!
# SimplexGluing: only the zeros of the height of a folded product matter

* `exists_thicken`: if the heights `h` and `k` vanish at the same points, the products of height `h` and `k` with
  the same foldings of both ends are homeomorphic. In particular a height that is positive everywhere can be
  replaced by the height `1`.

Archimedean step: T3 `exists_thicken`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

/-- **Heights with the same zeros give the same folded product.** -/
theorem exists_thicken {Z : Type*} [TopologicalSpace Z] {h k : Z → ℝ} (ch : Continuous h) (ck : Continuous k)
    (h0 : ∀ z, 0 ≤ h z) (k0 : ∀ z, 0 ≤ k z) (hk : ∀ z, h z = 0 ↔ k z = 0) (r₀ r₁ : Z → Z → Prop) :
    ∃ e : Folded h r₀ r₁ ≃ Folded k r₀ r₁, Continuous e ∧ Continuous e.symm := by
  -- Both maps at once.
  have key : ∀ {h k : Z → ℝ}, Continuous h → Continuous k → (∀ z, 0 ≤ h z) → (∀ z, 0 ≤ k z) →
      (∀ z, h z = 0 → k z = 0) → ∃ f : Under h → Under k, Continuous f ∧
        (∀ x, (f x).1 = (x.1.1, x.1.2 * k x.1.1 / h x.1.1)) ∧
          ∀ x y, FoldRel h r₀ r₁ x y → FoldRel k r₀ r₁ (f x) (f y) := by
    intro h k ch ck h0 k0 hk
    have v : ∀ x : Under h, 0 ≤ x.1.2 * k x.1.1 / h x.1.1 ∧ x.1.2 * k x.1.1 / h x.1.1 ≤ k x.1.1 := fun x =>
      ⟨div_nonneg (mul_nonneg x.2.1 (k0 _)) (h0 _), div_le_of_le_mul₀ (h0 _) (k0 _) (by
        rw [mul_comm (k _)]; exact mul_le_mul_of_nonneg_right x.2.2 (k0 _))⟩
    have cz : Continuous fun x : Under h => x.1.1 := continuous_fst.comp continuous_subtype_val
    have ct : Continuous fun x : Under h => x.1.2 := continuous_snd.comp continuous_subtype_val
    have top : ∀ z, h z * k z / h z = k z := fun z => by
      by_cases hz : h z = 0
      · rw [hz, div_zero, hk z hz]
      · exact mul_div_cancel_left₀ _ hz
    refine ⟨fun x => ⟨(x.1.1, x.1.2 * k x.1.1 / h x.1.1), v x⟩, (cz.prodMk (continuous_mul_div ct (ch.comp cz)
      (ck.comp cz) (fun x => x.2.1) (fun x => x.2.2) (fun _ => k0 _) fun _ => hk _)).subtype_mk _,
      fun _ => rfl, ?_⟩
    rintro x y (⟨e, e1, e2⟩ | ⟨e, e1, e2⟩)
    · refine .inl ⟨e, ?_, ?_⟩
      · change x.1.2 * _ / _ = 0; rw [e1, zero_mul, zero_div]
      · change y.1.2 * _ / _ = 0; rw [e2, zero_mul, zero_div]
    · refine .inr ⟨e, ?_, ?_⟩
      · change x.1.2 * _ / _ = _; rw [e1]; exact top _
      · change y.1.2 * _ / _ = _; rw [e2]; exact top _
  have inv : ∀ {h k : Z → ℝ}, (∀ z, h z = 0 → k z = 0) → (∀ z, k z = 0 → h z = 0) → ∀ x : Under h,
      x.1.2 * k x.1.1 / h x.1.1 * h x.1.1 / k x.1.1 = x.1.2 := by
    intro h k hk hk' x
    by_cases hz : h x.1.1 = 0
    · have h1 := x.2.1; have h2 := x.2.2
      rw [hk _ hz, div_zero]; linarith
    · rw [div_mul_cancel₀ _ hz, mul_div_cancel_right₀ _ fun e => hz (hk' _ e)]
  obtain ⟨f, cf, f1, f2⟩ := key ch ck h0 k0 fun z => (hk z).1
  obtain ⟨g, cg, g1, g2⟩ := key ck ch k0 h0 fun z => (hk z).2
  refine ⟨⟨Quot.map f f2, Quot.map g g2, ?_, ?_⟩, ?_, ?_⟩
  · rintro ⟨x⟩
    refine congrArg _ (Subtype.ext ?_)
    rw [g1, f1]
    exact Prod.ext rfl (inv (fun z => (hk z).1) (fun z => (hk z).2) x)
  · rintro ⟨x⟩
    refine congrArg _ (Subtype.ext ?_)
    rw [f1, g1]
    exact Prod.ext rfl (inv (fun z => (hk z).2) (fun z => (hk z).1) x)
  · exact continuous_quot_lift _ (continuous_quot_mk.comp cf)
  · exact continuous_quot_lift _ (continuous_quot_mk.comp cg)

end QOU.Core.SimplexGluing
