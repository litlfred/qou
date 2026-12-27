import HeckeTemperleyLieb.TLLoopWeightCocycle

/-!
# When is the loop-weight cocycle a coboundary? Two and three strands

`TLLoopWeightCocycle.phi_cocycle` shows that the loop-weight cochain `Φ_δ` (the derivative of
Temperley–Lieb multiplication in the loop weight) is a Hochschild 2-cocycle. This file decides,
over any commutative ring `K`, when it is a coboundary `Φ_δ = dψ` on `End(n) ≅ TL_n(δ)`, for
`n = 2, 3`.

## Main statements

* `isCoboundary_iff`: `Φ_δ = dψ` for some linear `ψ` iff the finite linear system
  `Lp δ P a b e = coefD δ a b e` (one equation per triple of diagrams) has a solution `P`.
  (`cob_mat` expands `dψ` in the diagram basis; `mat_eq`: every linear `ψ` is a matrix.)
* `tl2_isCoboundary_iff`: on `TL_2(δ)`, iff `δ α = 0` and `2 α + δ β = 1` for some `α, β`.
  So a unit `δ` suffices, and at `δ = 0` it is a coboundary exactly when `2` is a unit.
* `tl3_isCoboundary_of_isUnit`: on `TL_3(δ)`, if `δ² − 1 = [3]` is a unit, with the explicit
  primitive `ψ = (δ² − 1)⁻¹ Q3`, `Q3(x) = δ x − x̄` (`Lp_Q3`). `δ` itself need not be a unit.
* `tl3_two_mem_of_isCoboundary`: if it is a coboundary on `TL_3(δ)`, then `2 ∈ (δ² − 1)`.
  A fixed functional kills every coboundary up to the factor `δ² − 1` and sends `Φ_δ` to `2`.
* `tl3_isCoboundary_iff`: when `2` is a unit, coboundary on `TL_3(δ)` iff `δ² − 1` is a unit.

The diagram compositions are evaluated by `decide` on the five three-strand matchings.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLLoopWeightCoboundary

open RTL QOU.HeckeTemperleyLieb.TLLoopWeightCocycle

variable {K : Type*} [CommRing K]

/-- The linear endomorphism of `Hom n n` with matrix `P`: `ψ(g)(e) = Σ_c g(c) P(c, e)`. -/
def mat {n : ℕ} (P : TLDiagram n n → TLDiagram n n → K) :
    Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n where
  toFun g e := ∑ c, g c * P c e
  map_add' f g := by funext e; simp [add_mul, Finset.sum_add_distrib]
  map_smul' r g := by funext e; simp [Finset.mul_sum, mul_assoc]

/-- The Hochschild coboundary `(dψ)(f, g) = f ψ(g) − ψ(f g) + ψ(f) g`. -/
def cob (δ : K) {n : ℕ} (ψ : Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n)
    (f g : Hom (𝕜 := K) n n) : Hom (𝕜 := K) n n :=
  compLin δ f (ψ g) - ψ (compLin δ f g) + compLin δ (ψ f) g

/-- `Φ_δ` is a coboundary on `End(n) ≅ TL_n(δ)`. -/
def IsCoboundary (δ : K) (n : ℕ) : Prop :=
  ∃ ψ : Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n, ∀ f g, cob δ ψ f g = Phi δ f g

/-- The coboundary of `mat P` on a pair of basis diagrams, at the diagram `e`. -/
def Lp (δ : K) {n : ℕ} (P : TLDiagram n n → TLDiagram n n → K) (a b e : TLDiagram n n) : K :=
  (∑ c, P b c * coef δ a c e) - (∑ c, coef δ a b c * P c e) + ∑ c, P a c * coef δ c b e

theorem mat_eq {n : ℕ} (ψ : Hom (𝕜 := K) n n →ₗ[K] Hom (𝕜 := K) n n) :
    ψ = mat (fun c e => ψ (Pi.single c 1) e) := by
  apply LinearMap.ext; intro g; funext e
  conv_lhs => rw [show g = ∑ c, g c • (Pi.single c 1 : Hom (𝕜 := K) n n) by
    funext x; simp [Finset.sum_apply, Pi.single_apply]]
  simp [mat, map_sum, map_smul, Finset.sum_apply]

theorem cob_mat (δ : K) {n : ℕ} (P : TLDiagram n n → TLDiagram n n → K) (f g : Hom (𝕜 := K) n n)
    (e : TLDiagram n n) :
    cob δ (mat P) f g e = ∑ a, ∑ b, f a * g b * Lp δ P a b e := by
  simp only [cob, mat, LinearMap.coe_mk, AddHom.coe_mk, compLin, Lp, Pi.add_apply,
    Pi.sub_apply, mul_add, mul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    Finset.mul_sum, Finset.sum_mul]
  congr 1
  congr 1
  · refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  · rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  · have : ∀ x, ∑ x_1, ∑ i, f i * P i x * g x_1 * coef δ x x_1 e =
        ∑ i, ∑ x_1, f i * P i x * g x_1 * coef δ x x_1 e := fun x => Finset.sum_comm
    simp only [this]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem phi_eq (δ : K) {n : ℕ} (f g : Hom (𝕜 := K) n n) (e : TLDiagram n n) :
    Phi δ f g e = ∑ a, ∑ b, f a * g b * coefD δ a b e := rfl

theorem isCoboundary_iff (δ : K) (n : ℕ) :
    IsCoboundary δ n ↔ ∃ P : TLDiagram n n → TLDiagram n n → K,
      ∀ a b e, Lp δ P a b e = coefD δ a b e := by
  constructor
  · rintro ⟨ψ, hψ⟩
    refine ⟨fun c e => ψ (Pi.single c 1) e, fun a b e => ?_⟩
    have h := congrFun (hψ (Pi.single a 1) (Pi.single b 1)) e
    rw [mat_eq ψ, cob_mat, phi_eq] at h
    simpa [Pi.single_apply] using h
  · rintro ⟨P, hP⟩
    refine ⟨mat P, fun f g => ?_⟩
    funext e
    rw [cob_mat, phi_eq]
    simp only [hP]

theorem Lp_smul (δ u : K) {n : ℕ} (Q : TLDiagram n n → TLDiagram n n → K) (a b e : TLDiagram n n) :
    Lp δ (fun c e => u * Q c e) a b e = u * Lp δ Q a b e := by
  simp only [Lp, mul_add, mul_sub, Finset.mul_sum]
  congr 1; congr 1
  all_goals exact Finset.sum_congr rfl fun _ _ => by ring

/-! ## Two strands -/

/-- Diagram 0 of `TL_2`. -/
def t0 : TLDiagram 2 2 := ⟨[true, false, true, false], rfl, rfl⟩
/-- Diagram 1 of `TL_2`. -/
def t1 : TLDiagram 2 2 := ⟨[true, true, false, false], rfl, rfl⟩
theorem tcomp00 : t0.comp t0 = some (t0, 1) := by decide
theorem tcomp01 : t0.comp t1 = some (t0, 0) := by decide
theorem tcomp10 : t1.comp t0 = some (t0, 0) := by decide
theorem tcomp11 : t1.comp t1 = some (t1, 0) := by decide

theorem tne01 : t0 ≠ t1 := by decide
theorem tne10 : t1 ≠ t0 := by decide

theorem all2 : ∀ a : TLDiagram 2 2, a = t0 ∨ a = t1 := by decide

theorem sum2 (F : TLDiagram 2 2 → K) : ∑ c, F c = F t0 + F t1 := by
  rw [show (Finset.univ : Finset (TLDiagram 2 2)) = {t0, t1} by decide,
    Finset.sum_pair (by decide)]

/-- **Two strands.** `Φ_δ` is a coboundary on `TL_2(δ)` exactly when `δ α = 0` and
`2 α + δ β = 1` for some `α, β`. In particular when `δ` is a unit (`α = 0, β = δ⁻¹`), and
also at `δ = 0` when `2` is a unit (`α = 1/2`). -/
theorem tl2_isCoboundary_iff (δ : K) :
    IsCoboundary δ 2 ↔ ∃ α β : K, δ * α = 0 ∧ 2 * α + δ * β = 1 := by
  rw [isCoboundary_iff]
  constructor
  · rintro ⟨P, hP⟩
    refine ⟨P t0 t1, P t0 t0, ?_, ?_⟩
    · have h := hP t0 t0 t1
      simp [Lp, sum2, coef, coefD, tcomp00, tcomp01, tcomp10, tne01] at h
      exact h
    · have h := hP t0 t0 t0
      simp [Lp, sum2, coef, coefD, tcomp00, tcomp01, tcomp10, tne01] at h
      linear_combination h
  · rintro ⟨α, β, h1, h2⟩
    refine ⟨fun c e => if c = t0 then (if e = t0 then β else α) else 0, fun a b e => ?_⟩
    rcases all2 a with rfl | rfl <;> rcases all2 b with rfl | rfl <;> rcases all2 e with rfl | rfl <;>
      simp [Lp, sum2, coef, coefD, tcomp00, tcomp01, tcomp10, tcomp11, tne01, tne10] <;>
      first | linear_combination h2 | linear_combination h1 | linear_combination -h1 | ring

/-! ## Three strands -/

/-- Diagram 0 of `TL_3`. -/
def s0 : TLDiagram 3 3 := ⟨[true, false, true, false, true, false], rfl, rfl⟩
/-- Diagram 1 of `TL_3`. -/
def s1 : TLDiagram 3 3 := ⟨[true, true, false, false, true, false], rfl, rfl⟩
/-- Diagram 2 of `TL_3`. -/
def s2 : TLDiagram 3 3 := ⟨[true, false, true, true, false, false], rfl, rfl⟩
/-- Diagram 3 of `TL_3`. -/
def s3 : TLDiagram 3 3 := ⟨[true, true, false, true, false, false], rfl, rfl⟩
/-- Diagram 4 of `TL_3`. -/
def s4 : TLDiagram 3 3 := ⟨[true, true, true, false, false, false], rfl, rfl⟩
theorem scomp00 : s0.comp s0 = some (s0, 1) := by decide
theorem scomp01 : s0.comp s1 = some (s0, 0) := by decide
theorem scomp02 : s0.comp s2 = some (s2, 1) := by decide
theorem scomp03 : s0.comp s3 = some (s2, 0) := by decide
theorem scomp04 : s0.comp s4 = some (s0, 0) := by decide
theorem scomp10 : s1.comp s0 = some (s1, 1) := by decide
theorem scomp11 : s1.comp s1 = some (s1, 0) := by decide
theorem scomp12 : s1.comp s2 = some (s3, 1) := by decide
theorem scomp13 : s1.comp s3 = some (s3, 0) := by decide
theorem scomp14 : s1.comp s4 = some (s1, 0) := by decide
theorem scomp20 : s2.comp s0 = some (s0, 0) := by decide
theorem scomp21 : s2.comp s1 = some (s0, 1) := by decide
theorem scomp22 : s2.comp s2 = some (s2, 0) := by decide
theorem scomp23 : s2.comp s3 = some (s2, 1) := by decide
theorem scomp24 : s2.comp s4 = some (s2, 0) := by decide
theorem scomp30 : s3.comp s0 = some (s1, 0) := by decide
theorem scomp31 : s3.comp s1 = some (s1, 1) := by decide
theorem scomp32 : s3.comp s2 = some (s3, 0) := by decide
theorem scomp33 : s3.comp s3 = some (s3, 1) := by decide
theorem scomp34 : s3.comp s4 = some (s3, 0) := by decide
theorem scomp40 : s4.comp s0 = some (s0, 0) := by decide
theorem scomp41 : s4.comp s1 = some (s1, 0) := by decide
theorem scomp42 : s4.comp s2 = some (s2, 0) := by decide
theorem scomp43 : s4.comp s3 = some (s3, 0) := by decide
theorem scomp44 : s4.comp s4 = some (s4, 0) := by decide
theorem sne01 : s0 ≠ s1 := by decide
theorem sne02 : s0 ≠ s2 := by decide
theorem sne03 : s0 ≠ s3 := by decide
theorem sne04 : s0 ≠ s4 := by decide
theorem sne10 : s1 ≠ s0 := by decide
theorem sne12 : s1 ≠ s2 := by decide
theorem sne13 : s1 ≠ s3 := by decide
theorem sne14 : s1 ≠ s4 := by decide
theorem sne20 : s2 ≠ s0 := by decide
theorem sne21 : s2 ≠ s1 := by decide
theorem sne23 : s2 ≠ s3 := by decide
theorem sne24 : s2 ≠ s4 := by decide
theorem sne30 : s3 ≠ s0 := by decide
theorem sne31 : s3 ≠ s1 := by decide
theorem sne32 : s3 ≠ s2 := by decide
theorem sne34 : s3 ≠ s4 := by decide
theorem sne40 : s4 ≠ s0 := by decide
theorem sne41 : s4 ≠ s1 := by decide
theorem sne42 : s4 ≠ s2 := by decide
theorem sne43 : s4 ≠ s3 := by decide

theorem all3 : ∀ a : TLDiagram 3 3, a = s0 ∨ a = s1 ∨ a = s2 ∨ a = s3 ∨ a = s4 := by decide

theorem sum3 (F : TLDiagram 3 3 → K) : ∑ c, F c = F s0 + F s1 + F s2 + F s3 + F s4 := by
  rw [show (Finset.univ : Finset (TLDiagram 3 3)) = {s0, s1, s2, s3, s4} by decide]
  simp [Finset.sum_insert, sne01, sne02, sne03, sne04, sne12, sne13, sne14, sne23, sne24, sne34]
  ring

/-- The integral matrix of the three-strand primitive: `ψ = (δ² − 1)⁻¹ Q`. On the four
non-identity diagrams, `Q(x) = δ x − x̄`, where `x̄` is the diagram that pairs with `x`
(`s0 ↔ s2`, `s1 ↔ s3`); `Q(1) = 0`. -/
def Q3 (δ : K) (c e : TLDiagram 3 3) : K :=
  if c = s4 then 0 else if c = e then δ else
    if (c = s0 ∧ e = s2) ∨ (c = s1 ∧ e = s3) ∨ (c = s2 ∧ e = s0) ∨ (c = s3 ∧ e = s1) then -1 else 0

set_option maxHeartbeats 8000000 in
theorem Lp_Q3 (δ : K) (a b e : TLDiagram 3 3) :
    Lp δ (Q3 δ) a b e = (δ ^ 2 - 1) * coefD δ a b e := by
  rcases all3 a with rfl | rfl | rfl | rfl | rfl <;>
  rcases all3 b with rfl | rfl | rfl | rfl | rfl <;>
  rcases all3 e with rfl | rfl | rfl | rfl | rfl <;>
  simp [Lp, sum3, coef, coefD, scomp00, scomp01, scomp02, scomp03, scomp04, scomp10, scomp11, scomp12, scomp13, scomp14, scomp20, scomp21, scomp22, scomp23, scomp24, scomp30, scomp31, scomp32, scomp33, scomp34, scomp40, scomp41, scomp42, scomp43, scomp44, sne01, sne02, sne03, sne04, sne10, sne12, sne13, sne14, sne20, sne21, sne23, sne24, sne30, sne31, sne32, sne34, sne40, sne41, sne42, sne43, Q3] <;> ring

/-- **Three strands, sufficiency.** If `δ² − 1` is a unit, `Φ_δ` is a coboundary on
`TL_3(δ)`, with the explicit primitive `(δ² − 1)⁻¹ Q3`. No condition on `δ` itself. -/
theorem tl3_isCoboundary_of_isUnit (δ : K) (h : IsUnit (δ ^ 2 - 1)) : IsCoboundary δ 3 := by
  rw [isCoboundary_iff]
  obtain ⟨u, hu⟩ := h.exists_left_inv
  refine ⟨fun c e => u * Q3 δ c e, fun a b e => ?_⟩
  rw [Lp_smul, Lp_Q3, ← mul_assoc, hu, one_mul]

/-- **Three strands, obstruction.** If `Φ_δ` is a coboundary on `TL_3(δ)`, then `2` lies in the
ideal generated by `δ² − 1`. -/
theorem tl3_two_mem_of_isCoboundary (δ : K) (h : IsCoboundary δ 3) :
    ∃ s : K, 2 = (δ ^ 2 - 1) * s := by
  rw [isCoboundary_iff] at h
  obtain ⟨P, hP⟩ := h
  refine ⟨-(P s0 s1 + P s0 s2 + P s0 s4 + P s1 s0 + P s2 s0), ?_⟩
  have h1 := hP s0 s0 s4
  have h2 := hP s0 s1 s0
  have h3 := hP s0 s1 s2
  have h4 := hP s0 s2 s0
  have h5 := hP s0 s2 s1
  have h6 := hP s1 s0 s0
  have h7 := hP s1 s0 s1
  have h8 := hP s2 s0 s0
  have h9 := hP s2 s1 s0
  simp [Lp, sum3, coef, coefD, scomp00, scomp01, scomp02, scomp03, scomp04, scomp10, scomp11, scomp12, scomp13, scomp14, scomp20, scomp21, scomp22, scomp23, scomp24, scomp30, scomp31, scomp32, scomp33, scomp34, scomp40, scomp41, scomp42, scomp43, scomp44, sne01, sne02, sne03, sne04, sne10, sne12, sne13, sne14, sne20, sne21, sne23, sne24, sne30, sne31, sne32, sne34, sne40, sne41, sne42, sne43] at h1 h2 h3 h4 h5 h6 h7 h8 h9
  linear_combination δ * h1 + δ * h2 + h3 - δ * h4 + h5 - δ * h6 - h7 + δ * h8 - h9

/-- **Three strands, criterion when `2` is a unit.** `Φ_δ` is a coboundary on `TL_3(δ)` exactly
when `δ² − 1 = [3]` is a unit. -/
theorem tl3_isCoboundary_iff (δ : K) (h2 : IsUnit (2 : K)) :
    IsCoboundary δ 3 ↔ IsUnit (δ ^ 2 - 1) := by
  refine ⟨fun h => ?_, tl3_isCoboundary_of_isUnit δ⟩
  obtain ⟨s, hs⟩ := tl3_two_mem_of_isCoboundary δ h
  rw [hs] at h2
  exact isUnit_of_mul_isUnit_left h2

end QOU.HeckeTemperleyLieb.TLLoopWeightCoboundary
