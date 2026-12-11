/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.GradedBindingFunctionalPairTerm

/-!
# Ring-Energy Logarithmic Derivative (`dlogJet`) Pair-Term Cancellation & `γγ`-Chain Vanishing (`qou-zlra`)

Extends `QOU.Mass.GradedBindingFunctionalPairTerm` to the **ring-energy logarithmic-derivative
chart** (`B_mass = (m_e / U_e) · q ∂_q ln R`, `docs/audits/2026-11-27-gg-binding-mass-chart.md`) and
to the `2026-11-15` `γγ`-selected nuclear bond chain (`docs/audits/2026-11-15-gg-rule-rescopes-old-letter-binding.md`),
working **purely over `[CommRing R]`** with **zero `sorry`**, **zero custom axioms**, and **zero
`[Field]` / `field_simp`** (`1/2` is never needed):

1. **Division-Free Euler Logarithmic Derivative on Unital 2-Jets (`dlogJet` over `[CommRing R]`):**
   - For `f = 1 + c₁ h + c₂ h² ∈ R[h]/(h³)`, `h ∂_h ln f = (c₁ h + 2 c₂ h²)(1 - c₁ h) =
     c₁ h + (2 c₂ - c₁²) h² mod h³` (`dlogJet`).
   - Proves (`dlogJet_mul`, `dlogJet_prod`, `dlogJet_c2_prod`) over **any `[CommRing R]`** that
     `dlogJet (f * g) = dlogJet f + dlogJet g` on unital jets, and that
     `2 · (∏ fᵢ).c2 - (dlogJet (∏ fᵢ)).c2 = (∑ c₁)² = ∑ c₁² + 2 e₂(c₁)` — cancelling `2 e₂(c₁)`
     over `ℤ` without dividing by `2`.

2. **Sign-Convention Invariance on the Ring-Energy Chart (`dlogJet_c2_census`, `neg_dlogJet_c2_census`):**
   - Both `+dlogJet` and `-dlogJet` are strictly linear in the bond counts `(n_pp, n_pn, n_nn)`,
     proving that switching from the log chart (`-E₀ ln R`) to the ring-energy chart (`q ∂_q ln R`)
     still introduces **zero** Vassiliev type-two pair convolution.

3. **`γγ`-Selected Nuclear Vertex `O(h⁴)` Type-Two Vanishing (`photonBare_chain_type_two_zero`):**
   - On the `γγ`-selected vertex `V³`, `R(1) = 1` and `R(1 + h) - 1 = O(h⁴)` (`c₁ = c₂ = 0`), so
     every `[h¹]` and `[h²]` jet coefficient (`prod.c1`, `prod.c2`, `(-prod).c2`, `(dlogJet prod).c2`)
     vanishes identically across every bond census.

-- Ref: [leitner2026] docs/audits/2026-09-12-graded-binding-sign-convention.md; docs/audits/2026-11-27-gg-binding-mass-chart.md
-/

set_option autoImplicit false

namespace QOU.Mass.RingEnergyDlogJetPairCancellation

open QOU.Mass.GradedBindingFunctionalPairTerm
open QOU.Mass.GradedBindingFunctionalPairTerm.Jet2

variable {R : Type*} [CommRing R]

/-- Division-free truncated Euler logarithmic derivative `h ∂_h ln(1 + c₁ h + c₂ h²) =
c₁ h + (2 c₂ - c₁²) h² mod h³` over any `[CommRing R]`. -/
def dlogJet (f : Jet2 R) : Jet2 R :=
  ⟨0, f.c1, 2 * f.c2 - f.c1 ^ 2⟩

@[simp] theorem dlogJet_c0 (f : Jet2 R) : (dlogJet f).c0 = 0 := rfl
@[simp] theorem dlogJet_c1 (f : Jet2 R) : (dlogJet f).c1 = f.c1 := rfl
@[simp] theorem dlogJet_c2 (f : Jet2 R) : (dlogJet f).c2 = 2 * f.c2 - f.c1 ^ 2 := rfl

/-- `dlogJet 1 = 0` over `[CommRing R]`. -/
theorem dlogJet_one : dlogJet (1 : Jet2 R) = 0 := by
  ext <;> simp

/-- **Exact Product-Additivity of `dlogJet` over `[CommRing R]` (`0` `[Field]`):**
For unital 2-jets `f, g`, `dlogJet (f * g) = dlogJet f + dlogJet g`. -/
theorem dlogJet_mul {f g : Jet2 R} (hf : f.IsUnital) (hg : g.IsUnital) :
    dlogJet (f * g) = dlogJet f + dlogJet g := by
  unfold Jet2.IsUnital at hf hg
  ext
  · simp
  · simp [hf, hg, add_comm]
  · simp only [dlogJet_c2, mul_c2, mul_c1, hf, hg, add_c2]
    ring

/-- Iterated product-additivity `dlogJet (∏ fᵢ) = ∑ dlogJet fᵢ` over `[CommRing R]`. -/
theorem dlogJet_prod (l : List (Jet2 R)) (h : ∀ f ∈ l, f.IsUnital) :
    dlogJet l.prod = (l.map dlogJet).sum := by
  induction l with
  | nil => simpa using (dlogJet_one (R := R))
  | cons f l ih =>
    have hf := h f (List.mem_cons_self ..)
    have hl : ∀ g ∈ l, g.IsUnital := fun g hg => h g (List.mem_cons_of_mem _ hg)
    rw [List.prod_cons, dlogJet_mul hf (isUnital_prod l hl), ih hl, List.map_cons, List.sum_cons]

/-- **`[h²]` Coefficient of `dlogJet (∏ fᵢ)` & Division-Free `2 e₂` Cancellation (`[CommRing R]`):**
`(dlogJet l.prod).c2 = ∑ (2 cᵢ - bᵢ²)` and `2 · l.prod.c2 - (dlogJet l.prod).c2 = ∑ bᵢ² + 2 e₂(b)`. -/
theorem dlogJet_c2_prod_and_pair_cancellation (l : List (Jet2 R)) (h : ∀ f ∈ l, f.IsUnital) :
    (dlogJet l.prod).c2 = (l.map fun f => 2 * f.c2 - f.c1 ^ 2).sum ∧
    2 * l.prod.c2 - (dlogJet l.prod).c2 =
      ((l.map Jet2.c1).map fun b => b ^ 2).sum + 2 * e2 (l.map Jet2.c1) := by
  have hc2 : (dlogJet l.prod).c2 = (l.map fun f => 2 * f.c2 - f.c1 ^ 2).sum := by
    rw [dlogJet_prod l h]
    induction l with
    | nil => simp
    | cons f m ih =>
      have hm : ∀ g ∈ m, g.IsUnital := fun g hg => h g (List.mem_cons_of_mem _ hg)
      simp only [List.map_cons, List.sum_cons, add_c2, dlogJet_c2]
      rw [ih hm]
  refine ⟨hc2, ?_⟩
  rw [dlogJet_c2, prod_c1 l h, sq_sum_eq]
  ring

/-- **Census Linearity of `+dlogJet` and `-dlogJet` (`qou-zlra` Ring-Energy Chart):**
On `(n_pp, n_pn, n_nn)` unital bonds, both `+(dlogJet prod).c2` and `-(dlogJet prod).c2` are
strictly linear in the bond counts with **zero** cross terms. -/
theorem dlogJet_c2_census_both_signs (npp npn nnn : ℕ) (fpp fpn fnn : Jet2 R)
    (hpp : fpp.IsUnital) (hpn : fpn.IsUnital) (hnn : fnn.IsUnital) :
    (dlogJet (List.replicate npp fpp ++ List.replicate npn fpn ++ List.replicate nnn fnn).prod).c2 =
      (npp : R) * (2 * fpp.c2 - fpp.c1 ^ 2) +
      (npn : R) * (2 * fpn.c2 - fpn.c1 ^ 2) +
      (nnn : R) * (2 * fnn.c2 - fnn.c1 ^ 2) ∧
    (-(dlogJet (List.replicate npp fpp ++ List.replicate npn fpn ++
        List.replicate nnn fnn).prod)).c2 =
      -((npp : R) * (2 * fpp.c2 - fpp.c1 ^ 2) +
        (npn : R) * (2 * fpn.c2 - fpn.c1 ^ 2) +
        (nnn : R) * (2 * fnn.c2 - fnn.c1 ^ 2)) := by
  have hall : ∀ f ∈ List.replicate npp fpp ++ List.replicate npn fpn ++
      List.replicate nnn fnn, f.IsUnital := by
    intro f hf
    simp only [List.mem_append, List.mem_replicate] at hf
    rcases hf with (⟨_, rfl⟩ | ⟨_, rfl⟩) | ⟨_, rfl⟩ <;> assumption
  have hpos :
      (dlogJet (List.replicate npp fpp ++ List.replicate npn fpn ++
          List.replicate nnn fnn).prod).c2 =
        (npp : R) * (2 * fpp.c2 - fpp.c1 ^ 2) +
        (npn : R) * (2 * fpn.c2 - fpn.c1 ^ 2) +
        (nnn : R) * (2 * fnn.c2 - fnn.c1 ^ 2) := by
    rw [(dlogJet_c2_prod_and_pair_cancellation _ hall).1, List.map_append, List.map_append,
      List.sum_append, List.sum_append, List.map_replicate, List.map_replicate, List.map_replicate,
      List.sum_replicate, List.sum_replicate, List.sum_replicate, nsmul_eq_mul, nsmul_eq_mul,
      nsmul_eq_mul]
  exact ⟨hpos, by rw [neg_c2, hpos]⟩

/-- Predicate for a bond factor whose `q = 1 + h` expansion agrees with `1` modulo `h³`
(satisfied by the `γγ`-selected nuclear vertex `V³`, whose bond deviation starts at `O(h⁴)`). -/
def IsPhotonBareOrderTwo (f : Jet2 R) : Prop :=
  f.c0 = 1 ∧ f.c1 = 0 ∧ f.c2 = 0

/-- **`γγ`-Selected Chain Type-Two Vanishing (`qou-zlra` `2026-11-15` Re-Scope):**
Whenever every bond factor satisfies `IsPhotonBareOrderTwo`, the product jet equals `1` in
`R[h]/(h³)`, so `+c₂`, `-c₂`, and `(dlogJet prod).c2` all vanish identically. -/
theorem photonBare_chain_type_two_zero (l : List (Jet2 R))
    (h : ∀ f ∈ l, IsPhotonBareOrderTwo f) :
    l.prod = 1 ∧
    l.prod.c1 = 0 ∧
    l.prod.c2 = 0 ∧
    (-l.prod).c2 = 0 ∧
    (dlogJet l.prod).c2 = 0 := by
  have hprod : l.prod = 1 := by
    induction l with
    | nil => rfl
    | cons f m ih =>
      obtain ⟨hc0, hc1, hc2⟩ := h f (List.mem_cons_self ..)
      have hf1 : f = 1 := by ext <;> simp [hc0, hc1, hc2]
      rw [List.prod_cons, hf1, one_mul]
      exact ih fun g hg => h g (List.mem_cons_of_mem _ hg)
  rw [hprod]
  simp [dlogJet_one]

end QOU.Mass.RingEnergyDlogJetPairCancellation
