/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.UniversalColouring
import BraidKnotOctonion.Topology.ClosedBraidGroup.BraidOfWord

set_option autoImplicit false

/-!
# The group of a closed braid diagram

Let `β` be the braid of a word `w`, acting on the free group on `x_0, …, x_N`.  A homomorphism `φ` from the free group to
`K` colours the strand at the place `j` in front of the crossing `s` by the image of `x_j` under the braid of the first
`s` crossings.  The colour of a region is the product of the colours of the strands between the region and the axis.  The
crossing rule of the regions is the formula for the action of a generator (`col_pos`, `col_neg`), so these are all the
admissible colourings, and the condition at the closure is `φ (β x_j) = φ (x_j)` for all `j`.

Hence the group of the complement and the group `⟨x_0, …, x_N | β x_j = x_j⟩` represent the same functor, and they are
isomorphic (`nonempty_equiv`).
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

open QOU.BraidKnot QOU.BraidsAndKnots.ArtinRepresentation

open QOU.MathlibExt.Braid (BraidGroup σ)

variable {N : ℕ}

/-- The colours after a braid, as a function on the numbers: the images of the generators under the Artin automorphism. -/
def col {K : Type*} [Group K] (φ : F N →* K) (β : BraidGroup N) (j : ℕ) : K :=
  if h : j < N + 1 then φ (artinRep N β (x ⟨j, h⟩)) else 1

/-- A crossing does not change the colours of the strands that do not take part in it. -/
theorem col_other {K : Type*} [Group K] (φ : F N →* K) (β : BraidGroup N) (c : BraidCrossing (N + 1)) {j : ℕ}
    (h1 : j ≠ c.gen.val) (h2 : j ≠ c.gen.val + 1) : col φ (β * crossingBraid c) j = col φ β j := by
  unfold col
  split_ifs with h
  · congr 1
    rw [map_mul, MulAut.mul_apply]
    congr 1
    obtain ⟨i, b⟩ := c
    have n1 : (⟨j, h⟩ : Fin (N + 1)) ≠ Fin.castSucc (n := N) i := fun e => h1 (congrArg Fin.val e)
    have n2 : (⟨j, h⟩ : Fin (N + 1)) ≠ Fin.succ (n := N) i := fun e => h2 (congrArg Fin.val e)
    cases b
    · simp only [crossingBraid, Bool.false_eq_true, if_false, map_inv, artinRep_σ]
      exact bwd_other (n := N) i n1 n2
    · simp only [crossingBraid, if_true, artinRep_σ, aut_apply]
      exact fwd_other (n := N) i n1 n2
  · rfl

/-- The change of the colours at a positive crossing. -/
theorem col_pos {K : Type*} [Group K] (φ : F N →* K) (β : BraidGroup N) (c : BraidCrossing (N + 1)) (hc : c.positive = true) :
    col φ (β * crossingBraid c) c.gen.val = col φ β c.gen.val * col φ β (c.gen.val + 1) * (col φ β c.gen.val)⁻¹ ∧
    col φ (β * crossingBraid c) (c.gen.val + 1) = col φ β c.gen.val := by
  obtain ⟨i, b⟩ := c
  simp only at hc; subst hc
  have hi : i.val < N := i.isLt
  unfold col
  rw [dif_pos (show i.val < N + 1 by omega), dif_pos (show i.val + 1 < N + 1 by omega), dif_pos (show i.val < N + 1 by omega),
    dif_pos (show i.val + 1 < N + 1 by omega)]
  simp only [crossingBraid, if_true, map_mul, MulAut.mul_apply, artinRep_σ, aut_apply]
  constructor
  · rw [← map_mul, ← map_mul, ← map_inv, ← map_inv, ← map_mul, ← map_mul]
    exact congrArg (fun y => φ (artinRep N β y)) (fwd_castSucc (n := N) i)
  · exact congrArg (fun y => φ (artinRep N β y)) (fwd_succ (n := N) i)

/-- The change of the colours at a negative crossing. -/
theorem col_neg {K : Type*} [Group K] (φ : F N →* K) (β : BraidGroup N) (c : BraidCrossing (N + 1)) (hc : c.positive = false) :
    col φ (β * crossingBraid c) c.gen.val = col φ β (c.gen.val + 1) ∧
    col φ (β * crossingBraid c) (c.gen.val + 1) = (col φ β (c.gen.val + 1))⁻¹ * col φ β c.gen.val * col φ β (c.gen.val + 1) := by
  obtain ⟨i, b⟩ := c
  simp only at hc; subst hc
  have hi : i.val < N := i.isLt
  unfold col
  rw [dif_pos (show i.val < N + 1 by omega), dif_pos (show i.val + 1 < N + 1 by omega), dif_pos (show i.val < N + 1 by omega),
    dif_pos (show i.val + 1 < N + 1 by omega)]
  simp only [crossingBraid, Bool.false_eq_true, if_false, map_mul, MulAut.mul_apply, map_inv, artinRep_σ]
  constructor
  · exact congrArg (fun y => φ (artinRep N β y)) (bwd_castSucc (n := N) i)
  · rw [← map_inv, ← map_inv, ← map_mul, ← map_mul, ← map_mul, ← map_mul]
    exact congrArg (fun y => φ (artinRep N β y)) (bwd_succ (n := N) i)

/-- **Colours that close give an admissible family.** -/
theorem adm_col {K : Type*} [Group K] (w : BraidWord (N + 1)) (φ : F N →* K)
    (hφ : ∀ j, φ (artinRep N (wordBraid w) (x j)) = φ (x j)) :
    (shape w).Adm fun s j => (pp (col φ (wordBraid (w.take s))) j)⁻¹ := by
  have hprod : ∀ s (hs : s < w.length), col φ (wordBraid (w.take (s + 1))) (w.get ⟨s, hs⟩).gen.val *
      col φ (wordBraid (w.take (s + 1))) ((w.get ⟨s, hs⟩).gen.val + 1) =
      col φ (wordBraid (w.take s)) (w.get ⟨s, hs⟩).gen.val * col φ (wordBraid (w.take s)) ((w.get ⟨s, hs⟩).gen.val + 1) := by
    intro s hs
    rw [wordBraid_take_succ w hs]
    by_cases h : (w.get ⟨s, hs⟩).positive = true
    · rw [(col_pos φ _ _ h).1, (col_pos φ _ _ h).2]; group
    · rw [Bool.not_eq_true] at h
      rw [(col_neg φ _ _ h).1, (col_neg φ _ _ h).2]; group
  have hg : ∀ s (hs : s < w.length), (shape w).g s = (w.get ⟨s, hs⟩).gen.val := fun s hs => dif_pos hs
  have hlow : ∀ s (hs : s < w.length), pp (col φ (wordBraid (w.take (s + 1)))) (w.get ⟨s, hs⟩).gen.val =
      pp (col φ (wordBraid (w.take s))) (w.get ⟨s, hs⟩).gen.val := fun s hs => pp_congr fun i hi => by
    rw [wordBraid_take_succ w hs, col_other φ _ _ (by omega) (by omega)]
  refine ⟨fun s hs j hj hne => ?_, fun j hj => ?_, fun s hs he => ?_, fun s hs he => ?_⟩
  · have hs : s < w.length := hs
    rw [hg s hs] at hne
    show (pp _ j)⁻¹ = (pp _ j)⁻¹
    rw [pp_change (g := (w.get ⟨s, hs⟩).gen.val) (fun i h1 h2 => by rw [wordBraid_take_succ w hs, col_other φ _ _ h1 h2]) (hprod s hs) hne]
  · show (pp (col φ (wordBraid (w.take w.length))) j)⁻¹ = (pp (col φ (wordBraid (w.take 0))) j)⁻¹
    rw [List.take_length, List.take_zero]
    congr 1
    refine pp_congr fun i hi => ?_
    unfold col
    split_ifs with h
    · rw [hφ]; simp [wordBraid]
    · rfl
  · have hs : s < w.length := hs
    have h : (w.get ⟨s, hs⟩).positive = true := by
      by_contra hc
      have : (shape w).e s = -1 := by show (if h : s < w.length then _ else _) = (-1 : ℝ); rw [dif_pos hs, if_neg hc]
      rw [this] at he; norm_num at he
    show (pp _ ((shape w).g s + 1))⁻¹ = (pp _ ((shape w).g s))⁻¹ * ((pp _ ((shape w).g s + 1))⁻¹)⁻¹ * (pp _ ((shape w).g s + 2))⁻¹
    rw [hg s hs]
    simp only [pp]
    rw [hlow s hs, wordBraid_take_succ w hs, (col_pos φ _ _ h).1]
    group
  · have hs : s < w.length := hs
    have h : (w.get ⟨s, hs⟩).positive = false := by
      by_contra hc
      have : (shape w).e s = 1 := by show (if h : s < w.length then _ else _) = (1 : ℝ); rw [dif_pos hs, if_pos (by simpa using hc)]
      rw [this] at he; norm_num at he
    show (pp _ ((shape w).g s + 1))⁻¹ = (pp _ ((shape w).g s + 2))⁻¹ * ((pp _ ((shape w).g s + 1))⁻¹)⁻¹ * (pp _ ((shape w).g s))⁻¹
    rw [hg s hs]
    simp only [pp]
    rw [hlow s hs, wordBraid_take_succ w hs, (col_neg φ _ _ h).1]
    group

/-- **The values of an admissible family are colours**: the quotients of neighbours change by the Artin action. -/
theorem col_of_adm {K : Type*} [Group K] (w : BraidWord (N + 1)) {S : ℕ → ℕ → K} (h : (shape w).Adm S) (φ : F N →* K)
    (hφ : ∀ j : Fin (N + 1), φ (x j) = S 0 j * (S 0 (j + 1))⁻¹) :
    ∀ s ≤ w.length, ∀ j < N + 1, col φ (wordBraid (w.take s)) j = S s j * (S s (j + 1))⁻¹ := by
  intro s
  induction s with
  | zero =>
    intro _ j hj
    unfold col
    rw [dif_pos hj]
    simp only [List.take_zero, wordBraid, List.map_nil, List.prod_nil, map_one, MulAut.one_apply]
    exact hφ ⟨j, hj⟩
  | succ s ih =>
    intro hs j hj
    have hs : s < w.length := hs
    have ih := ih hs.le
    have hg : (shape w).g s = (w.get ⟨s, hs⟩).gen.val := dif_pos hs
    have hgN : (w.get ⟨s, hs⟩).gen.val < N := (w.get ⟨s, hs⟩).gen.isLt
    have hstep := h.step s hs
    have hpos := h.pos s hs
    have hneg := h.neg s hs
    rw [hg] at hstep hpos hneg
    have hn : (shape w).n = N + 1 := rfl
    rw [hn] at hstep
    rw [wordBraid_take_succ w hs]
    by_cases hp : (w.get ⟨s, hs⟩).positive = true
    · have he : (shape w).e s = 1 := by show (if h : s < w.length then _ else _) = (1 : ℝ); rw [dif_pos hs, if_pos hp]
      have hpos := hpos he
      by_cases h1 : j = (w.get ⟨s, hs⟩).gen.val
      · rw [h1, (col_pos φ _ _ hp).1, ih _ (by omega), ih _ (by omega), hpos, hstep _ (by omega) (by omega)]
        group
      by_cases h2 : j = (w.get ⟨s, hs⟩).gen.val + 1
      · rw [h2, (col_pos φ _ _ hp).2, ih _ (by omega), hpos, hstep _ (by omega) (by omega)]
        group
      · rw [col_other φ _ _ h1 h2, ih _ hj, hstep _ (by omega) h2, hstep _ (by omega) (by omega)]
    · rw [Bool.not_eq_true] at hp
      have he : (shape w).e s = -1 := by show (if h : s < w.length then _ else _) = (-1 : ℝ); rw [dif_pos hs, if_neg (by rw [hp]; simp)]
      have hneg := hneg he
      by_cases h1 : j = (w.get ⟨s, hs⟩).gen.val
      · rw [h1, (col_neg φ _ _ hp).1, ih _ (by omega), hneg, hstep _ (by omega) (by omega)]
        group
      by_cases h2 : j = (w.get ⟨s, hs⟩).gen.val + 1
      · rw [h2, (col_neg φ _ _ hp).2, ih _ (by omega), ih _ (by omega), hneg, hstep _ (by omega) (by omega)]
        group
      · rw [col_other φ _ _ h1 h2, ih _ hj, hstep _ (by omega) h2, hstep _ (by omega) (by omega)]

/-- **Artin's theorem for the model of the closed braid.** -/
theorem nonempty_equiv (w : BraidWord (N + 1)) :
    Nonempty (linkGroupAlg (wordBraid w) ≃* FundamentalGroup (shape w).Compl (shape w).base) := by
  obtain ⟨τ, hτ, h00, hgen, huniv⟩ := (shape w).exists_universal
  let φ : F N →* FundamentalGroup (shape w).Compl (shape w).base := FreeGroup.lift fun j => τ 0 j * (τ 0 (j + 1))⁻¹
  have hφ : ∀ j : Fin (N + 1), φ (x j) = τ 0 j * (τ 0 (j + 1))⁻¹ := fun j => FreeGroup.lift_apply_of
  have hc := col_of_adm w hτ φ hφ
  let Ψ : linkGroupAlg (wordBraid w) →* FundamentalGroup (shape w).Compl (shape w).base :=
    PresentedGroup.toGroup (f := fun j : Fin (N + 1) => τ 0 j * (τ 0 (j + 1))⁻¹) (by
      rintro _ ⟨j, rfl⟩
      have h1 := hc w.length le_rfl j j.isLt
      rw [List.take_length] at h1
      unfold col at h1
      rw [dif_pos j.isLt] at h1
      show φ (artinRep N (wordBraid w) (x j) * (x j)⁻¹) = 1
      rw [map_mul, map_inv, hφ, show φ (artinRep N (wordBraid w) (x j)) = _ from h1]
      have a := hτ.close j (show (j : ℕ) ≤ N + 1 by omega)
      have b := hτ.close (j + 1) (show (j : ℕ) + 1 ≤ N + 1 by omega)
      have hm : (shape w).m = w.length := rfl
      rw [hm] at a b
      rw [a, b]; group)
  have hΨ : ∀ j : Fin (N + 1), Ψ (PresentedGroup.of j) = τ 0 j * (τ 0 (j + 1))⁻¹ := fun j => PresentedGroup.toGroup.of _
  let μ : F N →* linkGroupAlg (wordBraid w) := PresentedGroup.mk _
  have hμ : ∀ j, μ (artinRep N (wordBraid w) (x j)) = μ (x j) := by
    intro j
    have h : μ (artinRep N (wordBraid w) (x j) * (x j)⁻¹) = 1 :=
      (QuotientGroup.eq_one_iff _).2 (Subgroup.subset_normalClosure ⟨j, rfl⟩)
    rw [map_mul, map_inv] at h
    exact mul_inv_eq_one.1 h
  obtain ⟨Φ, hΦ⟩ := huniv (linkGroupAlg (wordBraid w)) _ (adm_col w μ hμ) (by simp [pp])
  refine ⟨MulEquiv.ofBijective Ψ ⟨?_, ?_⟩⟩
  · have h : Φ.comp Ψ = MonoidHom.id _ := by
      refine PresentedGroup.ext fun j => ?_
      have hn : (shape w).n = N + 1 := rfl
      rw [MonoidHom.comp_apply, hΨ, map_mul, map_inv, hΦ j (by omega), hΦ (j + 1) (by omega)]
      simp only [pp, List.take_zero]
      have hcol : col μ (wordBraid ([] : BraidWord (N + 1))) j = PresentedGroup.of j := by
        unfold col; rw [dif_pos j.isLt]; simp only [wordBraid, List.map_nil, List.prod_nil, map_one, MulAut.one_apply]; rfl
      rw [hcol, MonoidHom.id_apply]
      group
    exact Function.LeftInverse.injective (g := Φ) fun y => DFunLike.congr_fun h y
  · rw [← MonoidHom.range_eq_top]
    refine hgen _ fun j => ?_
    induction j with
    | zero => intro _; rw [h00]; exact Subgroup.one_mem _
    | succ j ih =>
      intro hj
      have hn : (shape w).n = N + 1 := rfl
      have h1 := ih (by omega)
      have h2 : τ 0 j * (τ 0 (j + 1))⁻¹ ∈ Ψ.range := ⟨_, hΨ ⟨j, by omega⟩⟩
      have := Ψ.range.mul_mem (Ψ.range.inv_mem h2) h1
      simpa using this

end BraidKnotOctonion.ClosedBraidPlane
