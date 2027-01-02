import ElectricalNetworks.WeightedGraph.Flow
import MathlibExt.Mean
import Mathlib.Algebra.Group.Subgroup.Lattice

/-!
# Cayley graphs, and reversible means as invariant means

* `cayley`: the graph `N_{g,h} = w(g⁻¹ h)` of a symmetric weight `w ≥ 0` with values in an ordered commutative ring;
* `Reversible`: a mean is reversible when it gives a function on pairs and its transpose the same outflow;
* `cayley_reversible_iff`: for a Cayley graph with generating support, this says that the mean is invariant.

-- Ref: [kesten1959]; Følner, On groups with full Banach mean value (1955).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset

namespace MathlibExt.WeightedGraph

/-- A mean is reversible when it gives a bounded function `φ` on pairs and its transpose the same outflow. The outflow of `φ` per unit
of the eigenvector `d` is the function `f` with `d f = outflow φ`. -/
def Reversible {I : Type*} (G : WeightedGraph I ℝ) (μ : Mean I) : Prop :=
  ∀ φ : I → I → ℝ, (∃ C, ∀ a b, |φ a b| ≤ C) → ∀ f g : I → ℝ, (∀ a, G.d a * f a = G.outflow φ a) →
    (∀ a, G.d a * g a = G.outflow (fun a b => φ b a) a) → μ.toFun f = μ.toFun g

variable {Γ : Type*} [Group Γ]

section ring

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The Cayley graph of a symmetric weight: `N_{g,h} = w(g⁻¹ h)`, with `d = 1`. -/
noncomputable def cayley (w : Γ →₀ K) (h0 : ∀ s, 0 ≤ w s) (hs : ∀ s, w s⁻¹ = w s) :
    WeightedGraph Γ K where
  N g := w.equivMapDomain (Equiv.mulLeft g)
  d _ := 1
  D := w.sum fun _ n => n
  nonneg g h := h0 _
  symm g h := by
    change w (g⁻¹ * h) = w (h⁻¹ * g)
    rw [← hs, mul_inv_rev, inv_inv]
  d_pos _ := one_pos
  eigen g := by simp [Finsupp.sum_equivMapDomain]

end ring

/-- The same mean seen through the inversion is right-invariant. -/
theorem groupAmenable_iff_right : GroupAmenable Γ ↔
    ∃ μ : Mean Γ, ∀ (s : Γ) (f : Γ → ℝ), Bdd f → μ.toFun (fun g => f (g * s)) = μ.toFun f := by
  let inv : Mean Γ → Mean Γ := fun μ =>
    { toFun := fun f => μ.toFun fun g => f g⁻¹
      add := fun hf hg => μ.add (hf.comp _) (hg.comp _)
      smul := fun r _ hf => μ.smul r (hf.comp _)
      nonneg := fun hf h => μ.nonneg (hf.comp _) fun a => h a⁻¹
      one := μ.one }
  constructor
  · rintro ⟨μ, hμ⟩
    refine ⟨inv μ, fun s f hf => ?_⟩
    simpa [inv, mul_inv_rev] using hμ s⁻¹ (fun g => f g⁻¹) (hf.comp _)
  · rintro ⟨μ, hμ⟩
    refine ⟨inv μ, fun s f hf => ?_⟩
    simpa [inv, mul_inv_rev] using hμ s⁻¹ (fun g => f g⁻¹) (hf.comp _)

theorem cayley_outflow {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {w : Γ →₀ K} {h0 : ∀ s, 0 ≤ w s}
    {hs : ∀ s, w s⁻¹ = w s} (φ : Γ → Γ → K) (g : Γ) :
    (cayley w h0 hs).outflow φ g = ∑ s ∈ w.support, w s * φ g (g * s) := by
  change (w.equivMapDomain (Equiv.mulLeft g)).sum (fun b n => n * 1 * φ g b) = _
  rw [Finsupp.sum_equivMapDomain]
  exact sum_congr rfl fun s _ => by simp

variable {w : Γ →₀ ℝ} {h0 : ∀ s, 0 ≤ w s} {hs : ∀ s, w s⁻¹ = w s}

/-- **A mean on a Cayley graph is reversible exactly when it is right-invariant**, if the support of the weight generates. -/
theorem cayley_reversible_iff [DecidableEq Γ] (hgen : Subgroup.closure (w.support : Set Γ) = ⊤)
    (μ : Mean Γ) : (cayley w h0 hs).Reversible μ ↔
      ∀ (s : Γ) (f : Γ → ℝ), Bdd f → μ.toFun (fun g => f (g * s)) = μ.toFun f := by
  constructor
  · intro h
    have hsupp : ∀ s ∈ w.support, ∀ f : Γ → ℝ, Bdd f →
        μ.toFun (fun g => f (g * s⁻¹)) = μ.toFun f := by
      intro s hsw f hf
      have hw : w s ≠ 0 := Finsupp.mem_support_iff.1 hsw
      have hsw' : s⁻¹ ∈ w.support := Finsupp.mem_support_iff.2 ((hs s).symm ▸ hw)
      have e := h (fun g k => if k = g * s then f g else 0) (by
        obtain ⟨C, hC⟩ := hf
        refine ⟨C, fun a b => ?_⟩
        beta_reduce
        split_ifs
        · exact hC a
        · rw [abs_zero]; exact (abs_nonneg _).trans (hC a)) _ _ (fun _ => one_mul _) fun _ => one_mul _
      have e1 : (cayley w h0 hs).outflow (fun g k => if k = g * s then f g else 0) =
          fun g => w s * f g := by
        funext g
        simp [cayley_outflow, hw]
      have e2 : (cayley w h0 hs).outflow (fun k g => if k = g * s then f g else 0) =
          fun g => w s * f (g * s⁻¹) := by
        funext g
        have : ∀ t, (g = g * t * s) ↔ t = s⁻¹ := fun t => by
          rw [mul_assoc, left_eq_mul, mul_eq_one_iff_eq_inv]
        simp only [cayley_outflow, this, mul_ite, mul_zero, sum_ite_eq', if_pos hsw', hs]
      rw [e1, e2, μ.smul _ hf, μ.smul _ (hf.comp _)] at e
      exact (mul_left_cancel₀ hw e).symm
    let H : Subgroup Γ :=
      { carrier := {s | ∀ f : Γ → ℝ, Bdd f → μ.toFun (fun g => f (g * s)) = μ.toFun f}
        one_mem' := fun f _ => by simp
        mul_mem' := fun {s t} h1 h2 f hf => by
          have := h1 (fun g => f (g * t)) (hf.comp _)
          simp only [mul_assoc] at this
          exact this.trans (h2 f hf)
        inv_mem' := fun {s} h1 f hf => by
          have := h1 (fun g => f (g * s⁻¹)) (hf.comp _)
          simpa using this.symm }
    have hH : H = ⊤ := by
      refine top_unique (hgen ▸ (Subgroup.closure_le H).2 fun s hsw => ?_)
      have : s⁻¹ ∈ H := hsupp s hsw
      simpa using H.inv_mem this
    intro s f hf
    exact (hH ▸ Subgroup.mem_top s : s ∈ H) f hf
  · rintro h φ ⟨C, hC⟩ f₁ f₂ hf₁ hf₂
    have hb : ∀ (a b : Γ → Γ), Bdd fun g => φ (a g) (b g) := fun a b => ⟨C, fun g => hC _ _⟩
    rw [show f₁ = _ from funext fun a => (one_mul _).symm.trans ((hf₁ a).trans (cayley_outflow φ a)),
      show f₂ = _ from funext fun a => (one_mul _).symm.trans ((hf₂ a).trans (cayley_outflow _ a))]
    rw [μ.sum _ fun s _ => (hb _ _).smul _, μ.sum _ fun s _ => (hb _ _).smul _]
    refine sum_nbij' (·⁻¹) (·⁻¹) (fun s h => ?_) (fun s h => ?_) (fun s _ => inv_inv s)
      (fun s _ => inv_inv s) fun s _ => ?_
    · exact Finsupp.mem_support_iff.2 ((hs s).symm ▸ Finsupp.mem_support_iff.1 h)
    · exact Finsupp.mem_support_iff.2 ((hs s).symm ▸ Finsupp.mem_support_iff.1 h)
    · rw [μ.smul _ (hb _ _), μ.smul _ (hb _ _), hs, ← h s fun g => φ (g * s⁻¹) g]
      · simp
      · exact hb _ _

end MathlibExt.WeightedGraph
