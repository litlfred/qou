/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.AmenableCollapse.MultiMean
import MathlibExt.CuspChains.AltHomotopy
import Mathlib.Algebra.Group.Action.Sum

/-!
# Collapsing amenable pieces does not change the norm

Let `Γ` act on a set `Y` of points and on a set `S` of cusps, with a horoball `B c ⊆ Y` for each cusp `c`
and an equivariant map `κ : Y → S` (`MathlibExt.CuspChains.Cusps`). Suppose that each cusp carries a mean
on its horoball, and that `Γ` permutes these means (`CuspMeans`); such means exist when the stabilisers
of the cusps are amenable.

Let `f` be a bounded invariant cocycle on tuples of points that vanishes on tuples in one horoball. Its
average `ψ` is a cocycle on tuples of cusps with the same bound. On a chain `a` of points that is a
cycle up to translates and tuples in one horoball, `f` and `ψ ∘ κ` agree (`CuspMeans.pairing_eq`).
Hence `|f a| ≤ v · l1 c` for every representative `c` of the class of `κ a`, also modulo permutations of
the vertices (`CuspMeans.abs_pairing_le`).

**Why.** Points and cusps together form one set `Y ⊕ S` with means on all its members: a point has the
mean "value at this point". So `f` extends to a cocycle on tuples of points and cusps. Moving each point
of `a` to its cusp is a homotopy in `Y ⊕ S`.

-- Ref: Gromov, Volume and bounded cohomology (1982); Frigerio, Moraschini, Ideal simplicial volume of
--   manifolds with boundary.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AmenableCollapse

open Finsupp OrbitChains CuspChains GromovNorm

variable {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MulAction Γ Y]

/-- Means on the horoballs, permuted by the group. -/
structure CuspMeans (H : Cusps Γ S Y) where
  /-- The mean of a cusp. -/
  m : S → Mean Y
  smul : ∀ (g : Γ) c f, Bdd f → (m (g • c)).toFun f = (m c).toFun fun y => f (g • y)
  on : ∀ c f f', Bdd f → Bdd f' → (∀ y ∈ H.B c, f y = f' y) → (m c).toFun f = (m c).toFun f'

/-- Bounded invariant cocycles on tuples of points that vanish on tuples in one horoball. -/
structure IsCuspCocycle (H : Cusps Γ S Y) {n : ℕ} (f : (Fin n → Y) → ℝ) (v : ℝ) : Prop where
  le : ∀ s, |f s| ≤ v
  smul : ∀ (g : Γ) s, f (g • s) = f s
  face : ∀ s : Fin (n + 1) → Y, ∑ i : Fin (n + 1), (-1 : ℝ) ^ (i : ℕ) * f (s ∘ i.succAbove) = 0
  on : ∀ s, (∃ c, ∀ i, s i ∈ H.B c) → f s = 0

/-- The value at a point is a mean. -/
def dirac (y : Y) : Mean Y where
  toFun f := f y
  add _ _ := rfl
  smul _ _ _ := rfl
  nonneg _ h := h y
  one := rfl

variable {H : Cusps Γ S Y} (M : CuspMeans H)

/-- The means of points and cusps. -/
def CuspMeans.all : Y ⊕ S → Mean Y := Sum.elim dirac M.m

/-- Points and cusps that belong to one cusp. -/
def near (H : Cusps Γ S Y) (c : S) : Set (Y ⊕ S) := {w | Sum.elim (· ∈ H.B c) (· = c) w}

theorem multi_all_face {n : ℕ} {f : (Fin n → Y) → ℝ} {v : ℝ} (hf : IsCuspCocycle H f v)
    (w : Fin (n + 1) → Y ⊕ S) :
    ∑ i : Fin (n + 1), (-1 : ℝ) ^ (i : ℕ) * multi M.all (w ∘ i.succAbove) f = 0 := by
  have hb : ∀ i : Fin (n + 1), Bdd fun s : Fin (n + 1) → Y => f (s ∘ i.succAbove) :=
    fun i => ⟨v, fun s => hf.le _⟩
  have := multi_sum (m := M.all) Finset.univ (fun i : Fin (n + 1) => (-1 : ℝ) ^ (i : ℕ)) w hb
  simp only [multi_face, hf.face, multi_const] at this
  exact this.symm

theorem multi_all_smul {n : ℕ} {f : (Fin n → Y) → ℝ} {v : ℝ} (hf : IsCuspCocycle H f v) (g : Γ)
    (w : Fin n → Y ⊕ S) : multi M.all (g • w) f = multi M.all w f := by
  rw [multi_smul (m := M.all) (fun g w f hb => ?_) g w ⟨v, hf.le⟩]
  · simp only [hf.smul]
  · cases w with
    | inl y => rfl
    | inr c => exact M.smul g c f hb

theorem multi_all_near {n : ℕ} {f : (Fin n → Y) → ℝ} {v : ℝ} (hf : IsCuspCocycle H f v) {c : S}
    {w : Fin n → Y ⊕ S} (hw : ∀ i, w i ∈ near H c) : multi M.all w f = 0 := by
  rw [← multi_const (m := M.all) w 0]
  refine multi_congr (A := Sum.elim (fun y => {y}) H.B) (fun w f f' hb hb' h => ?_) w
    ⟨v, hf.le⟩ ⟨0, by simp⟩ fun s hs => hf.on s ⟨c, fun i => ?_⟩
  · cases w with
    | inl y => exact h y rfl
    | inr c => exact M.on c f f' hb hb' h
  · have h1 := hw i
    have h2 := hs i
    rcases e : w i with y | a
    · rw [e] at h1 h2
      rw [show s i = y from h2]; exact h1
    · rw [e] at h1 h2
      rw [show a = c from h1] at h2; exact h2

theorem multi_inr : ∀ {k : ℕ} (t : Fin k → S) (f : (Fin k → Y) → ℝ),
    multi M.all (Sum.inr ∘ t) f = multi M.m t f
  | 0, _, _ => rfl
  | _ + 1, t, _ => congrArg (M.m (t 0)).toFun (funext fun _ => multi_inr _ _)

/-- The collapse, as a map of points and cusps to itself. -/
def toCusp (H : Cusps Γ S Y) : Y ⊕ S → Y ⊕ S := Sum.elim (fun y => Sum.inr (H.κ y)) Sum.inr

/-- **A cocycle and its average agree on relative cycles.** -/
theorem CuspMeans.pairing_eq {n : ℕ} {f : (Fin (n + 1) → Y) → ℝ} {v : ℝ}
    (hf : IsCuspCocycle H f v) {a : C ℝ Y (n + 1)}
    (ha : d ℝ Y n a ∈ trans ℝ Y Γ n ⊔ H.on ℝ n) :
    linearCombination ℝ f a =
      linearCombination ℝ (fun s => multi M.m s f) (push ℝ H.κ (n + 1) a) := by
  let F : C ℝ (Y ⊕ S) (n + 1) →ₗ[ℝ] ℝ := linearCombination ℝ fun w => multi M.all w f
  have hF : ∀ w, F (single w 1) = multi M.all w f := fun w => by simp [F]
  let b := push ℝ (Sum.inl : Y → Y ⊕ S) (n + 1) a
  have hr : ∀ (g : Γ) w, toCusp H (g • w) = g • toCusp H w := fun g w => by
    cases w with
    | inl y => exact congrArg Sum.inr (H.κ_smul g y)
    | inr c => rfl
  -- the two sides
  have h1 : F b = linearCombination ℝ f a := by
    suffices h : F ∘ₗ push ℝ (Sum.inl : Y → Y ⊕ S) (n + 1) = linearCombination ℝ f from
      LinearMap.congr_fun h a
    refine chain_ext fun s => ?_
    rw [LinearMap.comp_apply, push_single, hF, multi_dirac _ s fun i f => rfl]
    simp
  have h2 : F (push ℝ (toCusp H) (n + 1) b) =
      linearCombination ℝ (fun s => multi M.m s f) (push ℝ H.κ (n + 1) a) := by
    suffices h : F ∘ₗ push ℝ (toCusp H) (n + 1) ∘ₗ push ℝ (Sum.inl : Y → Y ⊕ S) (n + 1) =
        linearCombination ℝ (fun s => multi M.m s f) ∘ₗ push ℝ H.κ (n + 1) from
      LinearMap.congr_fun h a
    refine chain_ext fun s => ?_
    simp only [LinearMap.comp_apply, push_single, hF]
    rw [show toCusp H ∘ Sum.inl ∘ s = Sum.inr ∘ H.κ ∘ s from rfl, multi_inr]
    simp
  -- the difference is a boundary and a prism over the boundary of `a`
  have h3 := d_prism (toCusp H) b
  have h4 : F (d ℝ (Y ⊕ S) (n + 1) (prism ℝ (toCusp H) (n + 1) b)) = 0 := by
    suffices h : F ∘ₗ d ℝ (Y ⊕ S) (n + 1) = 0 from LinearMap.congr_fun h _
    refine chain_ext fun w => ?_
    simp only [LinearMap.comp_apply, d_single, dS, map_sum, map_smul, hF, smul_eq_mul,
      LinearMap.zero_apply]
    exact multi_all_face M hf w
  have h5 : F (prism ℝ (toCusp H) n (d ℝ (Y ⊕ S) n b)) = 0 := by
    let P := F ∘ₗ prism ℝ (toCusp H) n ∘ₗ push ℝ (Sum.inl : Y → Y ⊕ S) n
    have hP : trans ℝ Y Γ n ⊔ H.on ℝ n ≤ (⊥ : Submodule ℝ ℝ).comap P := by
      refine sup_le (trans_le_comap P ⊥ fun s g => ?_) fun x hx =>
        mem_of_single P ⊥ (fun s hs => ?_) hx
      · rw [← map_sub]
        have ht : push ℝ (Sum.inl : Y → Y ⊕ S) n (single (g • s) 1 - single s 1) ∈
            trans ℝ (Y ⊕ S) Γ n := by
          rw [map_sub, push_single, push_single]
          exact Submodule.subset_span ⟨Sum.inl ∘ s, g, rfl⟩
        have hk : trans ℝ (Y ⊕ S) Γ (n + 1) ≤ (⊥ : Submodule ℝ ℝ).comap F :=
          trans_le_comap F ⊥ fun w g => by
            rw [hF, hF, multi_all_smul M hf, sub_self]; exact Submodule.zero_mem _
        exact hk (prism_mem_trans hr ht)
      · obtain ⟨c, hc⟩ := hs
        have ho : push ℝ (Sum.inl : Y → Y ⊕ S) n (single s 1) ∈ onSet ℝ (near H c) n := by
          rw [push_single]
          exact single_mem (P := {s | ∀ i, s i ∈ near H c}) (fun i => hc i) 1
        refine mem_of_single F ⊥ (fun w hw => ?_) (prism_mem_on (toCusp H) (fun w hw => ?_) ho)
        · rw [hF, multi_all_near M hf hw]; exact Submodule.zero_mem _
        · cases w with
          | inl y => exact H.κ_B c y hw
          | inr a => exact hw
    have := hP ha
    rw [Submodule.mem_comap, Submodule.mem_bot] at this
    rwa [← push_d]
  have h6 := congrArg F h3
  rw [map_add, h4, h5, map_sub, add_zero, h2, h1] at h6
  exact (sub_eq_zero.1 h6.symm).symm

include M in
/-- **A cocycle on points is bounded by the norm on cusps.** -/
theorem CuspMeans.abs_pairing_le {n : ℕ} {f : (Fin (n + 2) → Y) → ℝ} {v : ℝ}
    (hf : IsCuspCocycle H f v) {a : C ℝ Y (n + 2)}
    (ha : d ℝ Y (n + 1) a ∈ trans ℝ Y Γ (n + 1) ⊔ H.on ℝ (n + 1)) {c : C ℝ S (n + 2)}
    (hc : c - push ℝ H.κ (n + 2) a ∈ bd ℝ Γ S (n + 2)) :
    |linearCombination ℝ f a| ≤ v * l1 c := by
  let L : C ℝ S (n + 2) →ₗ[ℝ] ℝ := linearCombination ℝ fun s => multi M.m s f
  have hL : ∀ s, L (single s 1) = multi M.m s f := fun s => by simp [L]
  let N : ℝ := (n + 2).factorial
  have hN : N ≠ 0 := Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
  have hNp : 0 < N := Nat.cast_pos.2 (Nat.factorial_pos _)
  have hLd : ∀ x, L (d ℝ S (n + 2) x) = 0 := fun x => by
    suffices h : L ∘ₗ d ℝ S (n + 2) = 0 from LinearMap.congr_fun h x
    refine chain_ext fun w => ?_
    simp only [LinearMap.comp_apply, d_single, dS, map_sum, map_smul, hL, smul_eq_mul,
      LinearMap.zero_apply, ← multi_inr]
    exact multi_all_face M hf (Sum.inr ∘ w)
  have hLt : ∀ x ∈ trans ℝ S Γ (n + 2), L x = 0 := fun x hx => by
    refine (Submodule.mem_bot ℝ).1 ((trans_le_comap L ⊥ fun w g => ?_) hx)
    rw [hL, hL, ← multi_inr, ← multi_inr, show Sum.inr ∘ (g • w) = g • (Sum.inr ∘ w : _ → Y ⊕ S) from rfl,
      multi_all_smul M hf, sub_self]
    exact Submodule.zero_mem _
  -- the antisymmetric average
  let ψ : (Fin (n + 2) → S) → ℝ := fun s => N⁻¹ * L (alt ℝ S (n + 2) (single s 1))
  have key : linearCombination ℝ ψ (push ℝ H.κ (n + 2) a) = L (push ℝ H.κ (n + 2) a) := by
    have e : linearCombination ℝ ψ = N⁻¹ • (L ∘ₗ alt ℝ S (n + 2)) :=
      chain_ext fun s => by simp [ψ]
    let w := push ℝ H.κ (n + 2) a
    have h1 := congrArg L (d_altH w)
    have h2 : L (altH ℝ S (n + 1) (d ℝ S (n + 1) w)) = 0 := by
      let P := L ∘ₗ altH ℝ S (n + 1) ∘ₗ push ℝ H.κ (n + 1)
      have hP : trans ℝ Y Γ (n + 1) ⊔ H.on ℝ (n + 1) ≤ (⊥ : Submodule ℝ ℝ).comap P := by
        refine sup_le (trans_le_comap P ⊥ fun s g => ?_) fun x hx =>
          mem_of_single P ⊥ (fun s hs => ?_) hx
        · rw [← map_sub]
          refine (Submodule.mem_bot ℝ).2 (hLt _ (altH_mem_trans ?_))
          rw [map_sub, push_single, push_single]
          refine Submodule.subset_span ⟨H.κ ∘ s, g, ?_⟩
          rw [show H.κ ∘ (g • s) = g • (H.κ ∘ s) from funext fun i => H.κ_smul g (s i)]
        · obtain ⟨c, hc⟩ := hs
          have ho : push ℝ H.κ (n + 1) (single s 1) ∈ onSet ℝ ({c} : Set S) (n + 1) := by
            rw [push_single]
            exact single_mem (P := {s | ∀ i, s i ∈ ({c} : Set S)}) (fun i => H.κ_B c _ (hc i)) 1
          refine mem_of_single L ⊥ (fun w hw => ?_) (altH_mem_on ho)
          rw [hL, ← multi_inr, multi_all_near M hf (c := c) fun i => hw i]
          exact Submodule.zero_mem _
      have := hP ha
      rw [Submodule.mem_comap, Submodule.mem_bot] at this
      rwa [← push_d]
    rw [hLd, map_sub, map_sub, map_nsmul, map_nsmul, h2, smul_zero, sub_zero, eq_comm, sub_eq_zero]
      at h1
    rw [e, LinearMap.smul_apply, LinearMap.comp_apply, h1, nsmul_eq_mul, smul_eq_mul,
      inv_mul_cancel_left₀ hN]
  rw [M.pairing_eq hf ha]
  change |L _| ≤ _
  rw [← key]
  refine OrbitChains.abs_pairing_le (G := Γ) ψ (fun s hs => ?_) (fun g s => ?_) (fun s π => ?_)
    (fun s => ?_) (fun s => ?_) hc
  · simp [ψ, alt_eq_zero hs]
  · have := hLt _ (alt_mem_trans (Submodule.subset_span ⟨s, g, rfl⟩))
    rw [map_sub, map_sub, sub_eq_zero] at this
    exact congrArg (N⁻¹ * ·) this
  · show N⁻¹ * _ = _ * (N⁻¹ * _)
    rw [alt_comp, map_smul, smul_eq_mul]; ring
  · have h1 := congrArg L (d_alt (single s (1 : ℝ)))
    rw [hLd, map_nsmul, nsmul_eq_mul, eq_comm, mul_eq_zero, d_single] at h1
    have h2 := h1.resolve_left (Nat.cast_ne_zero.2 (Nat.succ_ne_zero _))
    simp only [dS, map_sum, map_smul, smul_eq_mul] at h2
    calc _ = N⁻¹ * ∑ i : Fin (n + 2 + 1), (-1 : ℝ) ^ (i : ℕ) * L (alt ℝ S (n + 2) (single (s ∘ i.succAbove) 1)) := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by simp only [ψ]; ring
      _ = 0 := by rw [h2, mul_zero]
  · have h1 : |L (alt ℝ S (n + 2) (single s 1))| ≤ N * v := by
      rw [alt_single, map_sum]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_card_nsmul _ _ v fun π _ => ?_).trans
        (by simp [N, Fintype.card_perm]))
      rw [map_smul, hL, smul_eq_mul, abs_mul]
      have : |sgn ℝ π| = 1 := by
        rcases Int.units_eq_one_or (Equiv.Perm.sign π) with h | h <;> simp [sgn, h]
      rw [this, one_mul]
      exact abs_multi_le _ hf.le
    show |N⁻¹ * _| ≤ v
    rw [abs_mul, abs_of_pos (inv_pos.2 hNp), inv_mul_le_iff₀ hNp]
    exact h1

end MathlibExt.AmenableCollapse
