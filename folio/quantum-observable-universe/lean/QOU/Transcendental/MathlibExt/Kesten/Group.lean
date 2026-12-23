import QOU.Transcendental.MathlibExt.Kesten.Mean
import Mathlib.Algebra.Group.Subgroup.Lattice

/-!
# Kesten's theorem for groups

Let `w` be a finitely supported, non-negative, symmetric weight on a group `Γ` whose support
generates `Γ`. The operator `∑ₛ w(s) ρ(s)` on `ℓ²(Γ)`, with `ρ` the right regular representation,
has norm at most `∑ₛ w(s)`.

`kesten_group`: the norm equals `∑ₛ w(s)` exactly when `Γ` is amenable, that is, when it has a
left-invariant mean.

-- Ref: [kesten1959] Full Banach mean values on countable groups, Math. Scand. 7 (1959).
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.WeightedGraph

variable {Γ : Type*} [Group Γ]

/-- The Cayley graph of a symmetric weight: `N_{g,h} = w(g⁻¹ h)`, with `d = 1`. -/
noncomputable def cayley (w : Γ →₀ ℝ) (h0 : ∀ s, 0 ≤ w s) (hs : ∀ s, w s⁻¹ = w s) :
    WeightedGraph Γ ℝ where
  N g := w.equivMapDomain (Equiv.mulLeft g)
  d _ := 1
  D := w.sum fun _ n => n
  nonneg g h := h0 _
  symm g h := by
    change w (g⁻¹ * h) = w (h⁻¹ * g)
    rw [← hs, mul_inv_rev, inv_inv]
  d_pos _ := one_pos
  eigen g := by simp [Finsupp.sum_equivMapDomain]

/-- A group is amenable when it has a left-invariant mean. -/
def GroupAmenable (Γ : Type*) [Group Γ] : Prop :=
  ∃ μ : Mean Γ, ∀ (s : Γ) (f : Γ → ℝ), Bdd f → μ.toFun (fun g => f (s * g)) = μ.toFun f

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

variable {w : Γ →₀ ℝ} {h0 : ∀ s, 0 ≤ w s} {hs : ∀ s, w s⁻¹ = w s}

theorem cayley_flow (φ : Γ → Γ → ℝ) (g : Γ) :
    (cayley w h0 hs).flow φ g = ∑ s ∈ w.support, w s * φ g (g * s) := by
  change (w.equivMapDomain (Equiv.mulLeft g)).sum (fun b n => n * 1 * φ g b) / 1 = _
  rw [Finsupp.sum_equivMapDomain, div_one]
  exact sum_congr rfl fun s _ => by simp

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
        · rw [abs_zero]; exact (abs_nonneg _).trans (hC a))
      have e1 : (cayley w h0 hs).flow (fun g k => if k = g * s then f g else 0) =
          fun g => w s * f g := by
        funext g
        simp [cayley_flow, hw]
      have e2 : (cayley w h0 hs).flow (fun k g => if k = g * s then f g else 0) =
          fun g => w s * f (g * s⁻¹) := by
        funext g
        have : ∀ t, (g = g * t * s) ↔ t = s⁻¹ := fun t => by
          rw [mul_assoc, left_eq_mul, mul_eq_one_iff_eq_inv]
        simp only [cayley_flow, this, mul_ite, mul_zero, sum_ite_eq', if_pos hsw', hs]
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
  · rintro h φ ⟨C, hC⟩
    have hb : ∀ (a b : Γ → Γ), Bdd fun g => φ (a g) (b g) := fun a b => ⟨C, fun g => hC _ _⟩
    rw [show (cayley w h0 hs).flow φ = _ from funext (cayley_flow φ),
      show (cayley w h0 hs).flow (fun a b => φ b a) = _ from funext (cayley_flow _)]
    rw [μ.sum _ fun s _ => (hb _ _).smul _, μ.sum _ fun s _ => (hb _ _).smul _]
    refine sum_nbij' (·⁻¹) (·⁻¹) (fun s h => ?_) (fun s h => ?_) (fun s _ => inv_inv s)
      (fun s _ => inv_inv s) fun s _ => ?_
    · exact Finsupp.mem_support_iff.2 ((hs s).symm ▸ Finsupp.mem_support_iff.1 h)
    · exact Finsupp.mem_support_iff.2 ((hs s).symm ▸ Finsupp.mem_support_iff.1 h)
    · rw [μ.smul _ (hb _ _), μ.smul _ (hb _ _), hs, ← h s fun g => φ (g * s⁻¹) g]
      · simp
      · exact hb _ _

/-- The operator of the Cayley graph is `∑ₛ w(s) ρ(s)`, with `(ρ(s) x)(g) = x(g s)`. -/
theorem cayley_l2op_apply {𝕜 : Type*} [RCLike 𝕜] [DecidableEq Γ] (x : lp (fun _ : Γ => 𝕜) 2)
    (g : Γ) : (cayley w h0 hs).l2op 𝕜 x g = ∑ s ∈ w.support, (w s : 𝕜) * x (g * s) := by
  change (w.equivMapDomain (Equiv.mulLeft g)).sum (fun b n => (n : 𝕜) * x b) = _
  rw [Finsupp.sum_equivMapDomain]
  rfl

/-- **Kesten's theorem.** Let `w` be a symmetric, non-negative, finitely supported weight whose
support generates `Γ`. The norm of `∑ₛ w(s) ρ(s)` on `ℓ²(Γ)` is `∑ₛ w(s)` exactly when `Γ` is
amenable. -/
theorem kesten_group {𝕜 : Type*} [RCLike 𝕜] [DecidableEq Γ]
    (hgen : Subgroup.closure (w.support : Set Γ) = ⊤) :
    ‖(cayley w h0 hs).l2op 𝕜‖ = (w.sum fun _ n => n) ↔ GroupAmenable Γ := by
  rw [groupAmenable_iff_right]
  refine (cayley w h0 hs).norm_eq_iff.trans (amenable_iff_mean.trans ?_)
  exact exists_congr fun μ => cayley_reversible_iff hgen μ

end MathlibExt.WeightedGraph
