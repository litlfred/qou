/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# Jucys–Murphy blocks: arrows and central block projectors

* `swapArrow`: an admissible swap `u ⟶ s_k u` (`|u_k − u_{k+1}| ≥ 2`) gives an arrow
  `π_u ⟶ π_{s_k u}` from the intertwiner `Φ_k` (`Φ_k² ` is the unit
  `−(q^{2a} − q^{2(b+1)})(q^{2a} − q^{2(b−1)})` there); `SwapPath.arrow` composes them.
* `block_comm`: for a set `S` of indices closed under admissible swaps, `Σ_{u ∈ S} π_u` commutes
  with the first `m` strands. On `π_u`, `s_k` is a combination of `π_u` and `Φ_k π_u`; the latter
  lies in `S` (admissible swap), or vanishes (a swap `c, c ± 1` leaves the content vectors,
  `not_isCont_sw`).
-/
import QOU.MassTheory.MTower.CableJMPrimitive

namespace QOU.MassTheory.MTower.CableJMSpectrum
open Polynomial Finset
open QOU.MassTheory.MTower.CableIntertwinerUnits QOU.MassTheory.MTower.CableJMSpectrumStep
open QOU.MassTheory.MTower.CableJMBranching QOU.MassTheory.MTower.CableContentVectors

variable {R : Type*} [CommRing R] {B : Type*} [Ring B] [Algebra R B]

namespace JMTower

/-- The index of a content vector. -/
def toIdx {m : ℕ} (z : ℕ → ℤ) (hz : IsCont m z) : Idx m := fun k =>
  ⟨z k, by
    have := hz.abs_le k k.2
    simp only [nodes, Finset.mem_Icc]; rw [abs_le] at this; exact this⟩

theorem vec_toIdx {m : ℕ} (z : ℕ → ℤ) (hz : IsCont m z) {k : ℕ} (hk : k < m) :
    vec (toIdx z hz) k = z k := by
  unfold vec; rw [dif_pos hk]; rfl

theorem vec_inj {m : ℕ} {u w : Idx m} (h : ∀ k < m, vec u k = vec w k) : u = w := by
  funext k; apply Subtype.ext
  have := h k k.2; unfold vec at this; rwa [dif_pos k.2, dif_pos k.2] at this

variable {T : JMTower R B}
variable (hgen : ∀ d : ℤ, d ≠ 0 → IsUnit (T.ev d - 1))
include hgen

/-- `π_u y` for a joint eigenvector `y` of a content vector `z`. -/
theorem proj_mul_JE_cont {m : ℕ} {z : ℕ → ℤ} (hz : IsCont m z) {y : B}
    (hy : T.JE m z y) (u : Idx m) :
    T.proj m u * y = (if ∀ k < m, vec u k = z k then (1 : R) else 0) • y := by
  have hy' : T.JE m (vec (toIdx z hz)) y :=
    JE_congr (fun k hk => (vec_toIdx z hz hk).symm) hy
  rw [proj_mul_JE hgen m (toIdx z hz) u hy']
  congr 1
  by_cases h : u = toIdx z hz
  · rw [if_pos h, if_pos]; intro k hk; rw [h, vec_toIdx z hz hk]
  · rw [if_neg h, if_neg]; intro h'
    exact h (vec_inj fun k hk => by rw [h' k hk, vec_toIdx z hz hk])

omit hgen in
theorem sw_congr {m k : ℕ} (hk : k + 1 < m) {a b : ℕ → ℤ} (h : ∀ l < m, a l = b l) :
    ∀ l < m, sw k a l = sw k b l := by
  intro l hl; unfold sw; split_ifs
  · exact h _ (by omega)
  · exact h _ (by omega)
  · exact h _ hl

/-- The `Φ²` scalar on contents `(a, b)` is a unit when `|a − b| ≥ 2`. -/
theorem isUnit_phiSq {a b : ℤ} (h2 : 2 ≤ |a - b|) :
    IsUnit ((T.q - T.qi) ^ 2 * T.ev a * T.ev b - (T.ev a - T.ev b) ^ 2) := by
  rw [Φ_sq_scalar]
  exact ((isUnit_ev_sub hgen (by rw [le_abs] at h2; omega)).mul
    (isUnit_ev_sub hgen (by rw [le_abs] at h2; omega))).neg

/-- **The arrow of an admissible swap** `π_u ⟶ π_{s_k u}`, from the intertwiner `Φ_k`. -/
noncomputable def swapArrow {m : ℕ} (hm : m ≤ T.bound + 1) {u w : Idx m} {k : ℕ} (hk : k + 1 < m)
    (hadm : 2 ≤ |vec u k - vec u (k + 1)|) (hw : ∀ l < m, vec w l = sw k (vec u) l) :
    Arrow (T.proj m u) (T.proj m w) :=
  intertwinerArrow (Φ := T.Φ k)
    (d := (T.q - T.qi) ^ 2 * T.ev (vec u k) * T.ev (vec u (k + 1))
      - (T.ev (vec u k) - T.ev (vec u (k + 1))) ^ 2)
    (Ring.mul_inverse_cancel _ (isUnit_phiSq hgen hadm))
    (proj_idem hgen hm u) (proj_idem hgen hm w)
    (by
      have hJ := JE_congr (fun l hl => (hw l hl).symm) (T.JE_Φ hm (JE_proj hgen m hm u) hk)
      rw [proj_mul_JE hgen m w w hJ, if_pos rfl, one_smul])
    (by
      have hJ := JE_congr (fun l hl => by
          rw [sw_congr hk hw l hl, sw_sw]) (T.JE_Φ hm (JE_proj hgen m hm w) hk)
      rw [proj_mul_JE hgen m u u hJ, if_pos rfl, one_smul])
    (T.Φ_sq_JE (JE_proj hgen m hm u) hk)
    (by
      rw [T.Φ_sq_JE (JE_proj hgen m hm w) hk, hw k (by omega), hw (k + 1) hk, sw_apply_left,
        sw_apply_right]
      congr 1; ring)

/-- **Swap paths** inside a set of content vectors. -/
inductive SwapPath {m : ℕ} (u : Idx m) : Idx m → Type
  | refl : SwapPath u u
  | step {w x : Idx m} (k : ℕ) (hk : k + 1 < m) (hadm : 2 ≤ |vec w k - vec w (k + 1)|)
      (hx : ∀ l < m, vec x l = sw k (vec w) l) : SwapPath u w → SwapPath u x

/-- The arrow along a swap path. -/
noncomputable def SwapPath.arrow {m : ℕ} (hm : m ≤ T.bound + 1) {u : Idx m} :
    {w : Idx m} → SwapPath u w → Arrow (T.proj m u) (T.proj m w)
  | _, .refl => Arrow.refl _ (proj_idem hgen hm u)
  | _, .step _ hk hadm hx p => (p.arrow hm).comp (swapArrow hgen hm hk hadm hx)

section Block
variable {m : ℕ} (hm : m ≤ T.bound + 1) (hm0 : 0 < m) (S : Finset (Idx m))
  (hclosed : ∀ u ∈ S, ∀ k, k + 1 < m → 2 ≤ |vec u k - vec u (k + 1)| →
    ∃ w ∈ S, ∀ l < m, vec w l = sw k (vec u) l)
include hm hm0

/-- The block projector acts on joint eigenvectors by `1` or `0`. -/
theorem block_JE_in {z : ℕ → ℤ} {y : B} (hy : T.JE m z y) {u : Idx m} (hu : u ∈ S)
    (hzu : ∀ l < m, vec u l = z l) : (∑ w ∈ S, T.proj m w) * y = y := by
  by_cases hz : IsCont m z
  · rw [Finset.sum_mul, Finset.sum_eq_single u]
    · rw [proj_mul_JE_cont hgen hz hy, if_pos hzu, one_smul]
    · intro w _ hwu
      rw [proj_mul_JE_cont hgen hz hy, if_neg, zero_smul]
      intro h; exact hwu (vec_inj fun l hl => by rw [h l hl, hzu l hl])
    · intro h; exact absurd hu h
  · rw [eq_zero_of_not_isCont hgen hm0 hm hy hz, mul_zero]

theorem block_JE_out {z : ℕ → ℤ} {y : B} (hy : T.JE m z y)
    (hzu : ∀ u ∈ S, ¬ ∀ l < m, vec u l = z l) : (∑ w ∈ S, T.proj m w) * y = 0 := by
  by_cases hz : IsCont m z
  · rw [Finset.sum_mul]
    refine Finset.sum_eq_zero fun w hw => ?_
    rw [proj_mul_JE_cont hgen hz hy, if_neg (hzu w hw), zero_smul]
  · rw [eq_zero_of_not_isCont hgen hm0 hm hy hz, mul_zero]

omit hm0 in
/-- `s_k π_u` through the intertwiner. -/
theorem s_mul_proj {u : Idx m} (hu : IsCont m (vec u)) {k : ℕ} (hk : k + 1 < m) :
    T.s k * T.proj m u = Ring.inverse (T.ev (vec u k) - T.ev (vec u (k + 1)))
      • (T.Φ k * T.proj m u - ((T.q - T.qi) * T.ev (vec u (k + 1))) • T.proj m u) := by
  have hJ := JE_proj hgen m hm u
  have hΦ := phi_mul_eigen (q := T.q) (qi := T.qi) (s := T.s k) (hJ k (by omega)) (hJ (k + 1) hk)
  have hun := isUnit_ev_sub hgen (hu.adj_ne hk)
  rw [show T.Φ k * T.proj m u = _ from hΦ, add_sub_cancel_right, smul_smul,
    Ring.inverse_mul_cancel _ hun, one_smul]

include hclosed in
theorem block_s_in {k : ℕ} (hk : k + 1 < m) {u : Idx m} (hu : u ∈ S) :
    (∑ w ∈ S, T.proj m w) * (T.s k * T.proj m u) = T.s k * T.proj m u := by
  by_cases hc : IsCont m (vec u)
  swap
  · rw [proj_eq_zero hgen hm0 hm u hc, mul_zero, mul_zero]
  have hJ := JE_proj hgen m hm u
  have hΦJ := T.JE_Φ hm hJ hk
  have hPΦ : (∑ w ∈ S, T.proj m w) * (T.Φ k * T.proj m u) = T.Φ k * T.proj m u := by
    by_cases h2 : 2 ≤ |vec u k - vec u (k + 1)|
    · obtain ⟨w, hw, hwl⟩ := hclosed u hu k hk h2
      exact block_JE_in hgen hm hm0 S hΦJ hw hwl
    · have h1 : vec u (k + 1) = vec u k + 1 ∨ vec u (k + 1) = vec u k - 1 := by
        have := hc.adj_ne hk; rw [le_abs] at h2; push_neg at h2; omega
      rw [eq_zero_of_not_isCont hgen hm0 hm hΦJ (not_isCont_sw hc hk h1), mul_zero]
  have hPu := block_JE_in hgen hm hm0 S hJ hu (fun _ _ => rfl)
  rw [s_mul_proj hgen hm hc hk, mul_smul_comm, mul_sub, hPΦ, mul_smul_comm, hPu]

include hclosed in
theorem block_s_out {k : ℕ} (hk : k + 1 < m) {u : Idx m} (hu : u ∉ S) :
    (∑ w ∈ S, T.proj m w) * (T.s k * T.proj m u) = 0 := by
  by_cases hc : IsCont m (vec u)
  swap
  · rw [proj_eq_zero hgen hm0 hm u hc, mul_zero, mul_zero]
  have hJ := JE_proj hgen m hm u
  have hΦJ := T.JE_Φ hm hJ hk
  have hPu : (∑ w ∈ S, T.proj m w) * T.proj m u = 0 :=
    block_JE_out hgen hm hm0 S hJ fun w hw h => hu (by rwa [vec_inj h] at hw)
  have hPΦ : (∑ w ∈ S, T.proj m w) * (T.Φ k * T.proj m u) = 0 := by
    by_cases hsc : IsCont m (sw k (vec u))
    swap
    · rw [eq_zero_of_not_isCont hgen hm0 hm hΦJ hsc, mul_zero]
    refine block_JE_out hgen hm hm0 S hΦJ fun w hw hwl => ?_
    have h2 : 2 ≤ |vec w k - vec w (k + 1)| := by
      rw [hwl k (by omega), hwl (k + 1) hk, sw_apply_left, sw_apply_right]
      by_contra h2
      have h1 : vec u (k + 1) = vec u k + 1 ∨ vec u (k + 1) = vec u k - 1 := by
        have := hc.adj_ne hk; rw [le_abs] at h2; push_neg at h2; omega
      exact not_isCont_sw hc hk h1 hsc
    obtain ⟨w', hw', hw'l⟩ := hclosed w hw k hk h2
    have : w' = u := vec_inj fun l hl => by
      rw [hw'l l hl, sw_congr hk hwl l hl, sw_sw]
    exact hu (this ▸ hw')
  rw [s_mul_proj hgen hm hc hk, mul_smul_comm, mul_sub, hPΦ, mul_smul_comm, hPu, smul_zero,
    sub_zero, smul_zero]

include hclosed in
/-- **The block projector commutes with each `s_k`.** -/
theorem block_comm_s {k : ℕ} (hk : k + 1 < m) :
    (∑ w ∈ S, T.proj m w) * T.s k = T.s k * ∑ w ∈ S, T.proj m w := by
  calc (∑ w ∈ S, T.proj m w) * T.s k
      = (∑ w ∈ S, T.proj m w) * T.s k * ∑ u : Idx m, T.proj m u := by rw [sum_proj hgen, mul_one]
    _ = ∑ u : Idx m, (∑ w ∈ S, T.proj m w) * (T.s k * T.proj m u) := by
        rw [Finset.mul_sum]; simp only [mul_assoc]
    _ = ∑ u ∈ S, T.s k * T.proj m u := by
        refine (Finset.sum_subset (Finset.subset_univ S) fun u _ hu =>
          block_s_out hgen hm hm0 S hclosed hk hu).symm.trans ?_
        exact Finset.sum_congr rfl fun u hu => block_s_in hgen hm hm0 S hclosed hk hu
    _ = _ := by rw [Finset.mul_sum]

include hclosed in
/-- **The block projector is central in the first `m` strands.** -/
theorem block_comm {x : B} (hx : x ∈ T.A m) :
    (∑ w ∈ S, T.proj m w) * x = x * ∑ w ∈ S, T.proj m w := by
  have hle : T.A m ≤ Subalgebra.centralizer R {∑ w ∈ S, T.proj m w} := by
    refine Algebra.adjoin_le ?_
    rintro _ ⟨i, hi, rfl⟩
    rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff]
    rintro g rfl
    exact block_comm_s hgen hm hm0 S hclosed (by simp at hi; omega)
  exact (Subalgebra.mem_centralizer_iff R).1 (hle hx) _ rfl

end Block

end JMTower
end QOU.MassTheory.MTower.CableJMSpectrum
