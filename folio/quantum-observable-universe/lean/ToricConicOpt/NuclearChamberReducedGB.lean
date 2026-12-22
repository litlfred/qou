import ToricConicOpt.NuclearChamberGS
import Mathlib.Logic.Relation

/-!
# The eleven rules `G_phys` are the reduced Gröbner basis of `I_{A₀}` on `C_phys`, and shell confluence

Completes `prop:nuclear-chamber-groebner-basis` (items on the reduced Gröbner basis and on shell
confluence; bean `qou-tduc`).  Everything is combinatorial on exponent vectors `u ∈ ℕ⁶` of the
monomials `x_p^{u₀} x_n^{u₁} x_d^{u₂} x_t^{u₃} x_h^{u₄} x_α^{u₅}`; the fiber of `u` is
`A₀ u = (Z, N)`.

**§1. Reduced Gröbner basis (fiber form).**  For a toric ideal, `in_c(I_A)` is spanned by the
monomials that are not the cost minimum of their fiber.  We prove, for every cost `c` in the open
physical chamber over any linearly ordered additive commutative group `R`:
* `standard_unique_in_fiber`: a fiber contains at most one *standard* monomial (one divisible by
  no leading monomial of `G_phys`); `exists_standard_reduct`: every monomial reduces by
  `G_phys` to a standard one of its fiber, so each fiber `(Z, N)` has exactly one;
* `standard_strict_min_of_chamber`: the standard monomial is the strict unique cost minimum of
  its fiber;
* `gPhys_lead_iff_not_fiber_min`: a monomial is divisible by a leading monomial of `G_phys`
  exactly when its fiber contains a monomial of strictly smaller cost, i.e. the leading
  monomials generate `in_c(I_{A₀})`;
* `gPhys_reduced`: no leading monomial divides another, and no trailing monomial is divisible by
  a leading monomial (minimal and reduced).

**§2. Shell confluence.**  On occupation lists `u` with capacities `C` (`u_s ≤ C_s`, holes
`w_s = C_s − u_s`), the adjacent promotion `u_{s+1} w_s → u_s w_{s+1}` terminates, and when every
`C_s ≥ 1` it is globally confluent (`shell_promotion_confluent`): each fiber of total occupation
has exactly one normal form, the bottom-up filling.

-- Ref: [sturmfels-thomas1997] Bernd Sturmfels and Rekha R. Thomas, Math. Programming 77 (1997) 357–387.
-- Ref: [conti-traverso1991] Pasqualina Conti and Carlo Traverso, LNCS 539 (1991) 130–139.
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nuclear-chamber-groebner-basis.md
-/

namespace QOU.MathlibInfra

open scoped BigOperators

/-! ## §1. `G_phys` is the reduced Gröbner basis on the physical chamber -/

section ReducedGB

/-- Leading exponent `g⁺` of rule `r` (the monomial that is rewritten). -/
def gLead (r : Fin 11) : Fin 6 → ℕ :=
  match r.val with
  | 0 => ![1, 1, 0, 0, 0, 0]
  | 1 => ![1, 0, 1, 0, 0, 0]
  | 2 => ![0, 1, 1, 0, 0, 0]
  | 3 => ![1, 0, 0, 1, 0, 0]
  | 4 => ![0, 1, 0, 0, 1, 0]
  | 5 => ![0, 0, 2, 0, 0, 0]
  | 6 => ![0, 0, 1, 1, 0, 0]
  | 7 => ![0, 0, 1, 0, 1, 0]
  | 8 => ![0, 0, 0, 1, 1, 0]
  | 9 => ![0, 0, 0, 2, 0, 0]
  | _ => ![0, 0, 0, 0, 2, 0]

/-- Trailing exponent `g⁻` of rule `r` (the monomial it is rewritten to). -/
def gTrail (r : Fin 11) : Fin 6 → ℕ :=
  match r.val with
  | 0 => ![0, 0, 1, 0, 0, 0]
  | 1 => ![0, 0, 0, 0, 1, 0]
  | 2 => ![0, 0, 0, 1, 0, 0]
  | 3 => ![0, 0, 0, 0, 0, 1]
  | 4 => ![0, 0, 0, 0, 0, 1]
  | 5 => ![0, 0, 0, 0, 0, 1]
  | 6 => ![0, 1, 0, 0, 0, 1]
  | 7 => ![1, 0, 0, 0, 0, 1]
  | 8 => ![0, 0, 1, 0, 0, 1]
  | 9 => ![0, 2, 0, 0, 0, 1]
  | _ => ![2, 0, 0, 0, 0, 1]

/-- `g⁺ − g⁻` is the binomial exponent `gPhys r` of `NuclearChamberGS`. -/
theorem gLead_sub_gTrail : ∀ r : Fin 11, ∀ j : Fin 6, (gLead r j : ℤ) - gTrail r j = gPhys r j := by
  decide

/-- The fiber `A₀ u = (Z, N)` of an exponent vector. -/
def clusterZN (u : Fin 6 → ℕ) : ℕ × ℕ :=
  (u 0 + u 2 + u 3 + 2 * u 4 + 2 * u 5, u 1 + u 2 + 2 * u 3 + u 4 + 2 * u 5)

/-- `clusterZN` is the product with the matrix `A₀ = A0Cluster`. -/
theorem clusterZN_eq_A0 (u : Fin 6 → ℕ) :
    ((clusterZN u).1 : ℤ) = ∑ j : Fin 6, A0Cluster 0 j * u j ∧
      ((clusterZN u).2 : ℤ) = ∑ j : Fin 6, A0Cluster 1 j * u j := by
  simp [clusterZN, A0Cluster, Fin.sum_univ_six]

/-- Rule `r` applies to `x^u`: its leading monomial divides `x^u`. -/
def Fires (r : Fin 11) (u : Fin 6 → ℕ) : Prop := ∀ j, gLead r j ≤ u j

instance (r : Fin 11) (u : Fin 6 → ℕ) : Decidable (Fires r u) :=
  inferInstanceAs (Decidable (∀ j : Fin 6, gLead r j ≤ u j))

/-- One reduction step `x^u ↦ x^{u − g⁺ + g⁻}`. -/
def gStep (r : Fin 11) (u : Fin 6 → ℕ) : Fin 6 → ℕ := fun j => u j - gLead r j + gTrail r j

/-- A standard monomial: divisible by no leading monomial of `G_phys`. -/
def Standard (u : Fin 6 → ℕ) : Prop := ∀ r, ¬ Fires r u

/-- The one-step reduction relation modulo `G_phys`. -/
def GRed (u v : Fin 6 → ℕ) : Prop := ∃ r, Fires r u ∧ v = gStep r u

/-- Integer potential `5u_p + 5u_n + 8u_d + 11u_t + 11u_h + 10u_α`, which every rule lowers. -/
def gPot (u : Fin 6 → ℕ) : ℕ := 5 * u 0 + 5 * u 1 + 8 * u 2 + 11 * u 3 + 11 * u 4 + 10 * u 5

theorem fires_expand {r : Fin 11} {u : Fin 6 → ℕ} (h : Fires r u) :
    gLead r 0 ≤ u 0 ∧ gLead r 1 ≤ u 1 ∧ gLead r 2 ≤ u 2 ∧ gLead r 3 ≤ u 3 ∧
      gLead r 4 ≤ u 4 ∧ gLead r 5 ≤ u 5 :=
  ⟨h 0, h 1, h 2, h 3, h 4, h 5⟩

/-- Each step stays in its fiber (the rules lie in `ker A₀`) and lowers the potential. -/
theorem gStep_fiber_pot {r : Fin 11} {u : Fin 6 → ℕ} (h : Fires r u) :
    clusterZN (gStep r u) = clusterZN u ∧ gPot (gStep r u) < gPot u := by
  have h' := fires_expand h
  fin_cases r <;>
    simp [gLead, gTrail, gStep, clusterZN, gPot] at h' ⊢ <;> omega

/-- Cost of a monomial, `c · u = ∑ⱼ uⱼ • cⱼ`. -/
def monCost {R : Type*} [AddCommGroup R] (c : Fin 6 → R) (u : Fin 6 → ℕ) : R :=
  ∑ j, u j • c j

/-- A step lowers the cost by exactly `c · g` for the rule's exponent `g = gPhys r`. -/
theorem monCost_gStep {R : Type*} [AddCommGroup R] (c : Fin 6 → R) {r : Fin 11}
    {u : Fin 6 → ℕ} (h : Fires r u) :
    monCost c u = monCost c (gStep r u) + ipObj c (gPhys r) := by
  unfold monCost ipObj
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  have hj : (u j : ℤ) = ((gStep r u j : ℕ) : ℤ) + gPhys r j := by
    rw [← gLead_sub_gTrail]; simp only [gStep]; have := h j; push_cast [this]; ring
  rw [← natCast_zsmul, ← natCast_zsmul, hj, add_zsmul]

/-- **The standard monomials of `G_phys`**: `x_α^k` times one of `x_p^a`, `x_n^a`, `x_d`,
    `x_t x_n^a`, `x_h x_p^a`. -/
theorem standard_cases {u : Fin 6 → ℕ} (h : Standard u) :
    (u 2 = 0 ∧ u 3 = 0 ∧ u 4 = 0 ∧ (u 0 = 0 ∨ u 1 = 0)) ∨
      (u 2 = 1 ∧ u 0 = 0 ∧ u 1 = 0 ∧ u 3 = 0 ∧ u 4 = 0) ∨
      (u 3 = 1 ∧ u 0 = 0 ∧ u 2 = 0 ∧ u 4 = 0) ∨
      (u 4 = 1 ∧ u 1 = 0 ∧ u 2 = 0 ∧ u 3 = 0) := by
  have hr : ∀ r : Fin 11, ¬ (gLead r 0 ≤ u 0 ∧ gLead r 1 ≤ u 1 ∧ gLead r 2 ≤ u 2 ∧
      gLead r 3 ≤ u 3 ∧ gLead r 4 ≤ u 4 ∧ gLead r 5 ≤ u 5) := by
    intro r hr'
    apply h r
    intro j
    fin_cases j
    exacts [hr'.1, hr'.2.1, hr'.2.2.1, hr'.2.2.2.1, hr'.2.2.2.2.1, hr'.2.2.2.2.2]
  have h0 := hr 0; have h1 := hr 1; have h2 := hr 2; have h3 := hr 3; have h4 := hr 4
  have h5 := hr 5; have h6 := hr 6; have h7 := hr 7; have h8 := hr 8; have h9 := hr 9
  have h10 := hr 10
  simp [gLead] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10
  omega

/-- **At most one standard monomial per fiber.** -/
theorem standard_unique_in_fiber {u v : Fin 6 → ℕ} (hu : Standard u) (hv : Standard v)
    (hf : clusterZN u = clusterZN v) : u = v := by
  have hu' := standard_cases hu
  have hv' := standard_cases hv
  simp only [clusterZN, Prod.mk.injEq] at hf
  have h : u 0 = v 0 ∧ u 1 = v 1 ∧ u 2 = v 2 ∧ u 3 = v 3 ∧ u 4 = v 4 ∧ u 5 = v 5 := by
    omega
  funext j
  fin_cases j
  exacts [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2]

/-- **Every monomial reduces modulo `G_phys` to a standard monomial** (of the same fiber). -/
theorem exists_standard_reduct (u : Fin 6 → ℕ) :
    ∃ s, Relation.ReflTransGen GRed u s ∧ Standard s ∧ clusterZN s = clusterZN u := by
  induction hn : gPot u using Nat.strong_induction_on generalizing u with
  | _ n ih =>
    by_cases hs : Standard u
    · exact ⟨u, Relation.ReflTransGen.refl, hs, rfl⟩
    · simp only [Standard, not_forall, not_not] at hs
      obtain ⟨r, hr⟩ := hs
      obtain ⟨hf, hp⟩ := gStep_fiber_pot hr
      obtain ⟨s, hred, hstd, hfs⟩ := ih _ (hn ▸ hp) (gStep r u) rfl
      exact ⟨s, Relation.ReflTransGen.head ⟨r, hr, rfl⟩ hred, hstd, hfs.trans hf⟩

/-- **Each fiber `(Z, N)` contains exactly one standard monomial.** -/
theorem existsUnique_standard (Z N : ℕ) :
    ∃! s, Standard s ∧ clusterZN s = (Z, N) := by
  obtain ⟨s, -, hs, hf⟩ := exists_standard_reduct ![Z, N, 0, 0, 0, 0]
  refine ⟨s, ⟨hs, by rw [hf]; simp [clusterZN]⟩, fun t ⟨ht, htf⟩ => ?_⟩
  refine standard_unique_in_fiber ht hs ?_
  rw [htf, hf]; simp [clusterZN]

variable {R : Type*} [AddCommGroup R] [LinearOrder R] [IsOrderedAddMonoid R]

/-- **The standard monomial is the strict unique cost minimum of its fiber**, for every cost in
    the open physical chamber. -/
theorem standard_strict_min_of_chamber {Bd Bt Bh Ba : R} (hC : inPhysicalChamber Bd Bt Bh Ba)
    (u v : Fin 6 → ℕ) (hv : Standard v) (hf : clusterZN v = clusterZN u) :
    u = v ∨ monCost (clusterReducedCost Bd Bt Bh Ba) v < monCost (clusterReducedCost Bd Bt Bh Ba) u := by
  induction hn : gPot u using Nat.strong_induction_on generalizing u with
  | _ n ih =>
    by_cases hs : Standard u
    · exact Or.inl (standard_unique_in_fiber hs hv hf.symm)
    · simp only [Standard, not_forall, not_not] at hs
      obtain ⟨r, hr⟩ := hs
      obtain ⟨hfs, hp⟩ := gStep_fiber_pot hr
      have hdrop := gPhys_strict_cost_decrease_of_chamber hC r
      have hcost := monCost_gStep (clusterReducedCost Bd Bt Bh Ba) hr
      have hlt : monCost (clusterReducedCost Bd Bt Bh Ba) (gStep r u) <
          monCost (clusterReducedCost Bd Bt Bh Ba) u := by
        rw [hcost]; exact lt_add_of_pos_right _ hdrop
      right
      rcases ih _ (hn ▸ hp) (gStep r u) (hf.trans hfs.symm) rfl with heq | hlt'
      · rw [← heq]; exact hlt
      · exact hlt'.trans hlt

/-- **The leading monomials of `G_phys` generate `in_c(I_{A₀})`** (fiber form): `x^u` is divisible
    by a leading monomial of `G_phys` iff its fiber contains a monomial of strictly smaller cost. -/
theorem gPhys_lead_iff_not_fiber_min {Bd Bt Bh Ba : R} (hC : inPhysicalChamber Bd Bt Bh Ba)
    (u : Fin 6 → ℕ) :
    (∃ r, Fires r u) ↔ ∃ v, clusterZN v = clusterZN u ∧
      monCost (clusterReducedCost Bd Bt Bh Ba) v < monCost (clusterReducedCost Bd Bt Bh Ba) u := by
  constructor
  · rintro ⟨r, hr⟩
    refine ⟨gStep r u, (gStep_fiber_pot hr).1, ?_⟩
    rw [monCost_gStep (clusterReducedCost Bd Bt Bh Ba) hr]
    exact lt_add_of_pos_right _ (gPhys_strict_cost_decrease_of_chamber hC r)
  · rintro ⟨v, hf, hlt⟩
    by_contra hno
    have hu : Standard u := fun r hr => hno ⟨r, hr⟩
    rcases standard_strict_min_of_chamber hC v u hu hf.symm with heq | hlt'
    · exact lt_irrefl _ (heq ▸ hlt)
    · exact lt_asymm hlt hlt'

/-- **Minimal and reduced**: no leading monomial of `G_phys` divides another, and no trailing
    monomial is divisible by any leading monomial. -/
theorem gPhys_reduced :
    (∀ r r' : Fin 11, r ≠ r' → ¬ Fires r (gLead r')) ∧
      (∀ r r' : Fin 11, ¬ Fires r (gTrail r')) := by
  decide

end ReducedGB

/-! ## §2. Global confluence of the adjacent shell promotions -/

section ShellConfluence

/-- One adjacent single-shell promotion `u_{s+1} w_s → u_s w_{s+1}` on the occupation list `u`
    with capacity list `C`: shell `s` has a hole (`u_s < C_s`) and shell `s+1` a particle. -/
inductive ShellStep : List ℕ → List ℕ → List ℕ → Prop
  | here {c a b : ℕ} {cs rest : List ℕ} :
      a < c → 0 < b → ShellStep (c :: cs) (a :: b :: rest) ((a + 1) :: (b - 1) :: rest)
  | later {c a : ℕ} {cs u v : List ℕ} :
      ShellStep cs u v → ShellStep (c :: cs) (a :: u) (a :: v)

/-- `u` lies on the capacitated fiber: `u_s ≤ C_s` for each shell (holes `w_s = C_s − u_s`). -/
def ShellFits (C u : List ℕ) : Prop := List.Forall₂ (· ≤ ·) u C

/-- No promotion applies. -/
def ShellNormal (C u : List ℕ) : Prop := ∀ v, ¬ ShellStep C u v

/-- Position-weighted occupation `∑ s · u_s`, lowered by every promotion. -/
def shellWeight : List ℕ → ℕ
  | [] => 0
  | _ :: u => u.sum + shellWeight u

theorem ShellStep.sum_eq {C u v : List ℕ} (h : ShellStep C u v) : v.sum = u.sum := by
  induction h with
  | here _ hb => simp only [List.sum_cons]; omega
  | later _ ih => simp only [List.sum_cons, ih]

theorem ShellStep.weight_lt {C u v : List ℕ} (h : ShellStep C u v) :
    shellWeight v < shellWeight u := by
  induction h with
  | here _ hb => simp only [shellWeight, List.sum_cons]; omega
  | later h ih => simp only [shellWeight, h.sum_eq]; omega

theorem ShellStep.fits {C u v : List ℕ} (h : ShellStep C u v) (hu : ShellFits C u) :
    ShellFits C v := by
  induction h with
  | here ha hb =>
    obtain ⟨-, hrest⟩ := List.forall₂_cons.mp hu
    cases hrest with
    | cons h2 hrest' => exact List.Forall₂.cons ha (List.Forall₂.cons (by omega) hrest')
  | later _ ih =>
    obtain ⟨h1, hrest⟩ := List.forall₂_cons.mp hu
    exact List.Forall₂.cons h1 (ih hrest)

/-- **Termination**: every occupation reaches a normal form. -/
theorem exists_shellNormal_reduct (C u : List ℕ) :
    ∃ n, Relation.ReflTransGen (ShellStep C) u n ∧ ShellNormal C n := by
  induction hk : shellWeight u using Nat.strong_induction_on generalizing u with
  | _ k ih =>
    by_cases hn : ShellNormal C u
    · exact ⟨u, Relation.ReflTransGen.refl, hn⟩
    · simp only [ShellNormal, not_forall, not_not] at hn
      obtain ⟨v, hv⟩ := hn
      obtain ⟨n, hvn, hnn⟩ := ih _ (hk ▸ hv.weight_lt) v rfl
      exact ⟨n, Relation.ReflTransGen.head hv hvn, hnn⟩

theorem ShellNormal.tail {c a : ℕ} {cs u : List ℕ} (h : ShellNormal (c :: cs) (a :: u)) :
    ShellNormal cs u := fun _ hv => h _ (ShellStep.later hv)

/-- Below a non-full normal shell every shell is empty (capacities `≥ 1`). -/
theorem shellNormal_zero_tail : ∀ (cs rest : List ℕ) (c a : ℕ), (∀ x ∈ cs, 1 ≤ x) → a < c →
    ShellFits cs rest → ShellNormal (c :: cs) (a :: rest) → rest.sum = 0
  | _, [], _, _, _, _, _, _ => rfl
  | cs, b :: rest, c, a, hcs, hac, hfit, hn => by
    obtain ⟨c', cs', rfl⟩ : ∃ c' cs', cs = c' :: cs' := by
      cases hfit with
      | cons _ _ => exact ⟨_, _, rfl⟩
    have hb : b = 0 := by
      by_contra hb
      exact hn _ (ShellStep.here hac (Nat.pos_of_ne_zero hb))
    subst hb
    have h1 : 0 < c' := hcs c' (List.mem_cons_self ..)
    have := shellNormal_zero_tail cs' rest c' 0 (fun x hx => hcs x (List.mem_cons_of_mem _ hx))
      h1 (List.forall₂_cons.mp hfit).2 hn.tail
    simpa using this

/-- **Uniqueness of normal forms**: with all capacities `≥ 1`, two normal occupations of the same
    capacitated fiber and the same total are equal (the bottom-up filling). -/
theorem shellNormal_unique : ∀ (C n₁ n₂ : List ℕ), (∀ x ∈ C, 1 ≤ x) →
    ShellFits C n₁ → ShellFits C n₂ → ShellNormal C n₁ → ShellNormal C n₂ →
    n₁.sum = n₂.sum → n₁ = n₂
  | [], n₁, n₂, _, h₁, h₂, _, _, _ => by
    cases h₁; cases h₂; rfl
  | c :: cs, n₁, n₂, hC, h₁, h₂, hn₁, hn₂, hs => by
    cases h₁ with
    | cons ha₁ hr₁ =>
    cases h₂ with
    | cons ha₂ hr₂ =>
    rename_i a₁ u₁ a₂ u₂
    have hcs : ∀ x ∈ cs, 1 ≤ x := fun x hx => hC x (List.mem_cons_of_mem _ hx)
    simp only [List.sum_cons] at hs
    rcases lt_trichotomy a₁ a₂ with hlt | heq | hgt
    · have := shellNormal_zero_tail cs u₁ c a₁ hcs (by omega) hr₁ hn₁
      omega
    · subst heq
      rw [shellNormal_unique cs u₁ u₂ hcs hr₁ hr₂ hn₁.tail hn₂.tail (by omega)]
    · have := shellNormal_zero_tail cs u₂ c a₂ hcs (by omega) hr₂ hn₂
      omega

theorem shellReach_fits_sum {C u v : List ℕ} (h : Relation.ReflTransGen (ShellStep C) u v)
    (hu : ShellFits C u) : ShellFits C v ∧ v.sum = u.sum := by
  induction h with
  | refl => exact ⟨hu, rfl⟩
  | tail _ hst ih => exact ⟨hst.fits ih.1, hst.sum_eq.trans ih.2⟩

/-- **Global confluence of the `S − 1` adjacent single-shell promotions** on the capacitated
    shell fibers `u_s + w_s = C_s`, `C_s ≥ 1`: any two reducts of one occupation have a common
    reduct. -/
theorem shell_promotion_confluent (C : List ℕ) (hC : ∀ x ∈ C, 1 ≤ x) {u v₁ v₂ : List ℕ}
    (hu : ShellFits C u) (h₁ : Relation.ReflTransGen (ShellStep C) u v₁)
    (h₂ : Relation.ReflTransGen (ShellStep C) u v₂) :
    ∃ w, Relation.ReflTransGen (ShellStep C) v₁ w ∧ Relation.ReflTransGen (ShellStep C) v₂ w := by
  obtain ⟨n₁, hv₁, hn₁⟩ := exists_shellNormal_reduct C v₁
  obtain ⟨n₂, hv₂, hn₂⟩ := exists_shellNormal_reduct C v₂
  have f₁ := shellReach_fits_sum (h₁.trans hv₁) hu
  have f₂ := shellReach_fits_sum (h₂.trans hv₂) hu
  have := shellNormal_unique C n₁ n₂ hC f₁.1 f₂.1 hn₁ hn₂ (f₁.2.trans f₂.2.symm)
  exact ⟨n₁, hv₁, this ▸ hv₂⟩

end ShellConfluence

/-- **`prop:nuclear-chamber-groebner-basis`, reduced-basis and confluence items.**  For every cost
    in the open physical chamber: each fiber `(Z, N)` has exactly one `G_phys`-standard monomial,
    it is the strict unique cost minimum of its fiber, the leading monomials of `G_phys` are
    exactly the non-minimal monomials (`⟨in_c G_phys⟩ = in_c(I_{A₀})`, fiber form), and `G_phys`
    is minimal and reduced; and the adjacent shell promotions are globally confluent on the
    capacitated shell fibers with all `C_s ≥ 1`, with one normal form per total occupation (the
    bottom-up filling), in particular for the Mayer–Jensen capacities. -/
theorem nuclear_chamber_reduced_gb_statement
    {R : Type*} [AddCommGroup R] [LinearOrder R] [IsOrderedAddMonoid R]
    {Bd Bt Bh Ba : R} (hC : inPhysicalChamber Bd Bt Bh Ba) :
    (∀ Z N : ℕ, ∃! s, Standard s ∧ clusterZN s = (Z, N)) ∧
    (∀ u v : Fin 6 → ℕ, Standard v → clusterZN v = clusterZN u →
      u = v ∨ monCost (clusterReducedCost Bd Bt Bh Ba) v <
        monCost (clusterReducedCost Bd Bt Bh Ba) u) ∧
    (∀ u : Fin 6 → ℕ, (∃ r, Fires r u) ↔ ∃ v, clusterZN v = clusterZN u ∧
      monCost (clusterReducedCost Bd Bt Bh Ba) v < monCost (clusterReducedCost Bd Bt Bh Ba) u) ∧
    ((∀ r r' : Fin 11, r ≠ r' → ¬ Fires r (gLead r')) ∧ (∀ r r' : Fin 11, ¬ Fires r (gTrail r'))) ∧
    (∀ C : List ℕ, (∀ x ∈ C, 1 ≤ x) → ∀ u v₁ v₂ : List ℕ, ShellFits C u →
      Relation.ReflTransGen (ShellStep C) u v₁ → Relation.ReflTransGen (ShellStep C) u v₂ →
      ∃ w, Relation.ReflTransGen (ShellStep C) v₁ w ∧ Relation.ReflTransGen (ShellStep C) v₂ w) ∧
    (∀ C n₁ n₂ : List ℕ, (∀ x ∈ C, 1 ≤ x) → ShellFits C n₁ → ShellFits C n₂ →
      ShellNormal C n₁ → ShellNormal C n₂ → n₁.sum = n₂.sum → n₁ = n₂) ∧
    (∀ x ∈ mayerJensenCaps, 1 ≤ x) :=
  ⟨existsUnique_standard, standard_strict_min_of_chamber hC, gPhys_lead_iff_not_fiber_min hC,
    gPhys_reduced, fun C hC' _ _ _ hu h₁ h₂ => shell_promotion_confluent C hC' hu h₁ h₂,
    shellNormal_unique, by decide⟩

/-- **`prop:nuclear-chamber-groebner-basis`, items 1–5** (resolving declaration): items 1–3 are the
    `NuclearChamberGS` lemmas (as in `QOU.Nuclear.NuclearChamberGroebnerBasis.nuclear_chamber_groebner_basis`);
    items 4–5 are
    `nuclear_chamber_reduced_gb_statement` at every cost of the open physical chamber. -/
theorem nuclear_chamber_groebner_basis_full_statement
    {R : Type*} [AddCommGroup R] [LinearOrder R] [IsOrderedAddMonoid R] :
    ((∀ r : Fin 11, ∀ row : Fin 2, ∑ j : Fin 6, A0Cluster row j * gPhys r j = 0) ∧
    (∀ Bd Bt Bh Ba : R, inPhysicalChamber Bd Bt Bh Ba →
      ∀ r : Fin 11, 0 < ipObj (clusterReducedCost Bd Bt Bh Ba) (gPhys r)) ∧
    (reduceGPhysSteps 10 ![2, 3, 0, 0, 0, 0] = ![0, 1, 0, 0, 0, 1] ∧
      isIrreducibleGPhys ![0, 1, 0, 0, 0, 1] = true) ∧
    (reduceGPhysSteps 20 ![6, 6, 0, 0, 0, 0] = ![0, 0, 0, 0, 0, 3] ∧
      reduceGPhysSteps 20 ![7, 7, 0, 0, 0, 0] = ![0, 0, 1, 0, 0, 3] ∧
      reduceGPhysSteps 20 ![4, 5, 0, 0, 0, 0] = ![0, 1, 0, 0, 0, 2] ∧
      reduceGPhysSteps 20 ![5, 4, 0, 0, 0, 0] = ![1, 0, 0, 0, 0, 2] ∧
      isIrreducibleGPhys ![0, 0, 0, 0, 0, 3] = true ∧
      isIrreducibleGPhys ![0, 0, 1, 0, 0, 3] = true ∧
      isIrreducibleGPhys ![0, 1, 0, 0, 0, 2] = true ∧
      isIrreducibleGPhys ![1, 0, 0, 0, 0, 2] = true) ∧
    (∀ cAlpha cBe8 cC12 : R, 2 • cAlpha < cBe8 → cC12 < 3 • cAlpha →
      (∑ j : Fin 3, AHoyle j * gBe8Fission j = 0) ∧
      (∑ j : Fin 3, AHoyle j * gHoyleFusion j = 0) ∧
      0 < ipObj ![cAlpha, cBe8, cC12] gBe8Fission ∧
      0 < ipObj ![cAlpha, cBe8, cC12] gHoyleFusion) ∧
    mayerJensenCaps.scanl (· + ·) 0 = [0, 2, 8, 20, 28, 50, 82, 126] ∧
    (∀ u w C : ℕ, u + w = C → 1 ≤ C → 0 < u ∨ 0 < w)) ∧
    ∀ Bd Bt Bh Ba : R, inPhysicalChamber Bd Bt Bh Ba →
    (∀ Z N : ℕ, ∃! s, Standard s ∧ clusterZN s = (Z, N)) ∧
    (∀ u v : Fin 6 → ℕ, Standard v → clusterZN v = clusterZN u →
      u = v ∨ monCost (clusterReducedCost Bd Bt Bh Ba) v <
        monCost (clusterReducedCost Bd Bt Bh Ba) u) ∧
    (∀ u : Fin 6 → ℕ, (∃ r, Fires r u) ↔ ∃ v, clusterZN v = clusterZN u ∧
      monCost (clusterReducedCost Bd Bt Bh Ba) v < monCost (clusterReducedCost Bd Bt Bh Ba) u) ∧
    ((∀ r r' : Fin 11, r ≠ r' → ¬ Fires r (gLead r')) ∧ (∀ r r' : Fin 11, ¬ Fires r (gTrail r'))) ∧
    (∀ C : List ℕ, (∀ x ∈ C, 1 ≤ x) → ∀ u v₁ v₂ : List ℕ, ShellFits C u →
      Relation.ReflTransGen (ShellStep C) u v₁ → Relation.ReflTransGen (ShellStep C) u v₂ →
      ∃ w, Relation.ReflTransGen (ShellStep C) v₁ w ∧ Relation.ReflTransGen (ShellStep C) v₂ w) ∧
    (∀ C n₁ n₂ : List ℕ, (∀ x ∈ C, 1 ≤ x) → ShellFits C n₁ → ShellFits C n₂ →
      ShellNormal C n₁ → ShellNormal C n₂ → n₁.sum = n₂.sum → n₁ = n₂) ∧
    (∀ x ∈ mayerJensenCaps, 1 ≤ x) :=
  ⟨⟨gPhys_in_kernel_A0, fun _ _ _ _ hC => gPhys_strict_cost_decrease_of_chamber hC,
    he5_normal_form_eq_alpha_neutron, light_nuclide_normal_forms,
    fun a b c h1 h2 => hoyle_triple_alpha_bottleneck a b c h1 h2,
    mayerJensen_cumulative_magic, fun _ _ _ h1 h2 => capacitated_shell_occupancy_or_hole_pos h1 h2⟩,
    fun _ _ _ _ hC => nuclear_chamber_reduced_gb_statement hC⟩

end QOU.MathlibInfra
