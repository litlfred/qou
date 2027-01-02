/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# Estimates for the advection in the Fourier model, with the Sobolev norm

The index set is any commutative group, so the modes may be integers or wave vectors. With
`S = ∑ 1 / (1 + w_k²)` (the inverses are given):

* `advection_le`: `‖B‖² ≤ S (‖v‖² + ‖Dv‖²) ‖Dv‖²`;
* `enstrophy_rate_le`: `dΩ/dt ≤ μ S (‖v‖² + Ω) Ω` with `2 ν μ = 1`;
* `difference_rate_le`: the estimate for the difference of two flows, which gives uniqueness.

Over an ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ModalEstimates

open Finset

variable {ι K : Type*} [AddCommGroup ι] [DecidableEq ι] [CommRing K] [LinearOrder K]
  [IsStrictOrderedRing K]

/-- `∑_{k ∈ F} |c_k| |v_{m-k}|`: the sum of the absolute values in the `m`-th mode of a
product `c · v`, where `c` is carried by `F`. -/
def majorant (F : Finset ι) (c v : ι → K) (m : ι) : K := ∑ k ∈ F, |c k| * |v (m - k)|

theorem sum_shift_le {F : Finset ι} {v : ι → K} (hv : ∀ k ∉ F, v k = 0) (G : Finset ι)
    {e : ι → ι} (he : Function.Injective e) :
    ∑ m ∈ G, |v (e m)| ≤ ∑ l ∈ F, |v l| := by
  rw [← sum_image (s := G) (g := e) (f := fun l => |v l|) fun a _ b _ h => he h]
  rw [← sum_filter_of_ne (s := G.image e) (p := (· ∈ F))]
  · exact sum_le_sum_of_subset_of_nonneg (fun x hx => (mem_filter.1 hx).2)
      fun _ _ _ => abs_nonneg _
  · intro x _ hx
    by_contra h
    exact hx (by simp [hv x h])

/-- Young's inequality `‖c · v‖² ≤ (∑ |v_l|)² ∑ c_k²`. -/
theorem young {F : Finset ι} (c : ι → K) {v : ι → K} (hv : ∀ k ∉ F, v k = 0)
    (G : Finset ι) :
    ∑ m ∈ G, majorant F c v m ^ 2 ≤ (∑ l ∈ F, |v l|) ^ 2 * ∑ k ∈ F, c k ^ 2 := by
  set A := ∑ l ∈ F, |v l| with hA
  have hA0 : 0 ≤ A := sum_nonneg fun _ _ => abs_nonneg _
  have step : ∀ m, majorant F c v m ^ 2 ≤ A * ∑ k ∈ F, c k ^ 2 * |v (m - k)| := by
    intro m
    have h := sum_sq_le_sum_mul_sum_of_sq_le_mul F (r := fun k => |c k| * |v (m - k)|)
      (f := fun k => |v (m - k)|) (g := fun k => c k ^ 2 * |v (m - k)|)
      (fun _ _ => abs_nonneg _) (fun _ _ => by positivity)
      (fun k _ => le_of_eq (by rw [mul_pow, sq_abs]; ring))
    refine h.trans (mul_le_mul_of_nonneg_right ?_ (sum_nonneg fun _ _ => by positivity))
    exact sum_shift_le hv F (e := fun k => m - k) fun a b h => sub_right_injective h
  calc ∑ m ∈ G, majorant F c v m ^ 2
      ≤ ∑ m ∈ G, A * ∑ k ∈ F, c k ^ 2 * |v (m - k)| := sum_le_sum fun m _ => step m
    _ = A * ∑ k ∈ F, c k ^ 2 * ∑ m ∈ G, |v (m - k)| := by
        rw [← mul_sum, sum_comm]; simp only [mul_sum]
    _ ≤ A * ∑ k ∈ F, c k ^ 2 * A := by
        gcongr with k _
        exact sum_shift_le hv G (e := fun m => m - k) fun a b h => sub_left_injective h
    _ = _ := by rw [← sum_mul]; ring

theorem recip_nonneg {w i : ι → K} (hi : ∀ k, i k * (1 + w k ^ 2) = 1) (k : ι) : 0 ≤ i k := by
  have h1 : 0 < 1 + w k ^ 2 := by positivity
  exact (pos_of_mul_pos_left (by rw [hi k]; exact one_pos) h1.le).le

/-- `(∑ |v_k|)² ≤ S (‖v‖² + ‖Dv‖²)`, where `S = ∑ i_k` and `i_k` is the inverse of
`1 + w_k²`. -/
theorem sobolev (F : Finset ι) {w i : ι → K} (hi : ∀ k, i k * (1 + w k ^ 2) = 1)
    (v : ι → K) :
    (∑ k ∈ F, |v k|) ^ 2
      ≤ (∑ k ∈ F, i k) * (∑ k ∈ F, v k ^ 2 + ∑ k ∈ F, (w k * v k) ^ 2) := by
  have h := sum_sq_le_sum_mul_sum_of_sq_le_mul F (r := fun k => |v k|)
    (f := i) (g := fun k => (1 + w k ^ 2) * v k ^ 2)
    (fun k _ => recip_nonneg hi k) (fun _ _ => by positivity)
    (fun k _ => le_of_eq (by rw [sq_abs, ← mul_assoc, hi k, one_mul]))
  refine h.trans (le_of_eq ?_)
  rw [← sum_add_distrib]
  congr 1
  exact sum_congr rfl fun k _ => by ring

theorem two_mul_abs_le {ν μ a b : K} (hμ0 : 0 ≤ μ) (hμ : ν * μ = 1) :
    2 * (|a| * |b|) ≤ ν * a ^ 2 + μ * b ^ 2 := by
  have h : 0 ≤ μ * (ν * |a| - |b|) ^ 2 := by positivity
  have e : μ * (ν * |a| - |b|) ^ 2 = ν * a ^ 2 + μ * b ^ 2 - 2 * (|a| * |b|) := by
    rw [← sq_abs a, ← sq_abs b]
    linear_combination (ν * |a| ^ 2 - 2 * (|a| * |b|)) * hμ
  linarith

/-- `2 |∑ f g| ≤ ν ∑ f² + μ ∑ g²` when `ν μ = 1`. -/
theorem two_mul_sum_le {ν μ : K} (hμ0 : 0 ≤ μ) (hμ : ν * μ = 1) (F : Finset ι) (f g : ι → K) :
    2 * |∑ m ∈ F, f m * g m| ≤ ν * ∑ m ∈ F, f m ^ 2 + μ * ∑ m ∈ F, g m ^ 2 := by
  calc 2 * |∑ m ∈ F, f m * g m| ≤ 2 * ∑ m ∈ F, |f m| * |g m| := by
        gcongr
        exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun m _ => (abs_mul _ _).le)
    _ = ∑ m ∈ F, 2 * (|f m| * |g m|) := by rw [mul_sum]
    _ ≤ ∑ m ∈ F, (ν * f m ^ 2 + μ * g m ^ 2) := sum_le_sum fun m _ => two_mul_abs_le hμ0 hμ
    _ = _ := by rw [sum_add_distrib, ← mul_sum, ← mul_sum]

variable {F : Finset ι} {w i v B : ι → K}

/-- **The advection bound with the Sobolev norm**: `‖B‖² ≤ S (‖v‖² + ‖Dv‖²) ‖Dv‖²`, for
every `B` whose modes are bounded by those of `|Dv| · |v|`. -/
theorem advection_le (hi : ∀ k, i k * (1 + w k ^ 2) = 1) (hv : ∀ k ∉ F, v k = 0)
    (hB : ∀ m ∈ F, |B m| ≤ majorant F (fun k => w k * v k) v m) :
    ∑ m ∈ F, B m ^ 2
      ≤ (∑ k ∈ F, i k) * (∑ k ∈ F, v k ^ 2 + ∑ k ∈ F, (w k * v k) ^ 2)
          * ∑ k ∈ F, (w k * v k) ^ 2 :=
  calc ∑ m ∈ F, B m ^ 2 ≤ ∑ m ∈ F, majorant F (fun k => w k * v k) v m ^ 2 :=
        sum_le_sum fun m hm => sq_le_sq' (abs_le.1 (hB m hm)).1 (abs_le.1 (hB m hm)).2
    _ ≤ _ := young _ hv F
    _ ≤ _ := mul_le_mul_of_nonneg_right (sobolev F hi v) (sum_nonneg fun _ _ => sq_nonneg _)

/-- **The enstrophy inequality**: along `v_m' = -B_m - ν w_m² v_m`,
`dΩ/dt ≤ μ S (‖v‖² + Ω) Ω` with `2 ν μ = 1`. -/
theorem enstrophy_rate_le {ν μ : K} (hμ0 : 0 ≤ μ) (hμ : 2 * ν * μ = 1)
    (hi : ∀ k, i k * (1 + w k ^ 2) = 1) (hv : ∀ k ∉ F, v k = 0)
    (hB : ∀ m ∈ F, |B m| ≤ majorant F (fun k => w k * v k) v m) :
    ∑ m ∈ F, 2 * (w m ^ 2 * v m) * (-B m - ν * (w m ^ 2 * v m))
      ≤ μ * (∑ k ∈ F, i k) * (∑ k ∈ F, v k ^ 2 + ∑ k ∈ F, (w k * v k) ^ 2)
          * ∑ k ∈ F, (w k * v k) ^ 2 := by
  have h1 := two_mul_sum_le hμ0 hμ F (fun m => w m ^ 2 * v m) B
  have h2 := mul_le_mul_of_nonneg_left (advection_le hi hv hB) hμ0
  have e : ∑ m ∈ F, 2 * (w m ^ 2 * v m) * (-B m - ν * (w m ^ 2 * v m))
      = -2 * ∑ m ∈ F, w m ^ 2 * v m * B m - 2 * ν * ∑ m ∈ F, (w m ^ 2 * v m) ^ 2 := by
    simp only [mul_sum, ← sum_sub_distrib]; exact sum_congr rfl fun m _ => by ring
  rw [e]
  have h3 := neg_abs_le (∑ m ∈ F, w m ^ 2 * v m * B m)
  calc _ ≤ μ * ∑ m ∈ F, B m ^ 2 := by linarith
    _ ≤ _ := h2
    _ = _ := by ring

/-- **The difference of two flows.** Let `z = u - v` and let the advections of `u` and `v`
differ by `P + Q`, with `P` bounded by `|Du| · |z|` and `Q` by `|Dz| · |v|`. Then
`d‖z‖²/dt ≤ (ν + μ S (‖Du‖² + ‖v‖² + ‖Dv‖²)) ‖z‖²` with `ν μ = 1`. -/
theorem difference_rate_le {ν μ : K} (hν : 0 ≤ ν) (hμ0 : 0 ≤ μ) (hμ : ν * μ = 1)
    (hi : ∀ k, i k * (1 + w k ^ 2) = 1) {u z P Q : ι → K}
    (hv : ∀ k ∉ F, v k = 0) (hz : ∀ k ∉ F, z k = 0)
    (hP : ∀ m ∈ F, |P m| ≤ majorant F (fun k => w k * u k) z m)
    (hQ : ∀ m ∈ F, |Q m| ≤ majorant F (fun k => w k * z k) v m) :
    ∑ m ∈ F, 2 * z m * (-(P m + Q m) - ν * (w m ^ 2 * z m))
      ≤ (ν + μ * (∑ k ∈ F, i k) * (∑ k ∈ F, (w k * u k) ^ 2
            + (∑ k ∈ F, v k ^ 2 + ∑ k ∈ F, (w k * v k) ^ 2))) * ∑ k ∈ F, z k ^ 2 := by
  set S := ∑ k ∈ F, i k
  have hS : 0 ≤ S := sum_nonneg fun k _ => recip_nonneg hi k
  set Z := ∑ k ∈ F, z k ^ 2
  set Y := ∑ k ∈ F, (w k * z k) ^ 2
  set U := ∑ k ∈ F, (w k * u k) ^ 2
  set V := ∑ k ∈ F, v k ^ 2 + ∑ k ∈ F, (w k * v k) ^ 2
  have hZ : 0 ≤ Z := sum_nonneg fun _ _ => sq_nonneg _
  have hY : 0 ≤ Y := sum_nonneg fun _ _ => sq_nonneg _
  have hU : 0 ≤ U := sum_nonneg fun _ _ => sq_nonneg _
  have hV : 0 ≤ V := add_nonneg (sum_nonneg fun _ _ => sq_nonneg _)
    (sum_nonneg fun _ _ => sq_nonneg _)
  have nP : ∑ m ∈ F, P m ^ 2 ≤ S * U * (Z + Y) :=
    calc _ ≤ ∑ m ∈ F, majorant F (fun k => w k * u k) z m ^ 2 :=
          sum_le_sum fun m hm => sq_le_sq' (abs_le.1 (hP m hm)).1 (abs_le.1 (hP m hm)).2
      _ ≤ _ := young _ hz F
      _ ≤ S * (Z + Y) * U := mul_le_mul_of_nonneg_right (sobolev F hi z) hU
      _ = _ := by ring
  have nQ : ∑ m ∈ F, Q m ^ 2 ≤ S * V * Y :=
    calc _ ≤ ∑ m ∈ F, majorant F (fun k => w k * z k) v m ^ 2 :=
          sum_le_sum fun m hm => sq_le_sq' (abs_le.1 (hQ m hm)).1 (abs_le.1 (hQ m hm)).2
      _ ≤ _ := young _ hv F
      _ ≤ _ := mul_le_mul_of_nonneg_right (sobolev F hi v) hY
  have bd : ∀ {R : ι → K} {X a : K}, 0 ≤ X → 0 ≤ a → ∑ m ∈ F, R m ^ 2 ≤ a * X →
      2 * |∑ m ∈ F, z m * R m| ≤ ν * X + μ * a * Z := by
    intro R X a hX ha hR
    have cs : (∑ m ∈ F, z m * R m) ^ 2 ≤ Z * (a * X) :=
      (sum_mul_sq_le_sq_mul_sq F z R).trans (mul_le_mul_of_nonneg_left hR hZ)
    have hr : 0 ≤ ν * X + μ * a * Z := by positivity
    refine abs_le_of_sq_le_sq' ?_ hr |>.2
    have e : 4 * (Z * (a * X)) ≤ (ν * X + μ * a * Z) ^ 2 := by
      have h0 := sq_nonneg (ν * X - μ * a * Z)
      have e1 : (ν * X + μ * a * Z) ^ 2
          = (ν * X - μ * a * Z) ^ 2 + 4 * (Z * (a * X)) := by
        linear_combination (4 * (Z * (a * X))) * hμ
      linarith
    calc (2 * |∑ m ∈ F, z m * R m|) ^ 2 = 4 * (∑ m ∈ F, z m * R m) ^ 2 := by
          rw [mul_pow, sq_abs]; norm_num
      _ ≤ _ := by linarith
  have bP := bd (add_nonneg hZ hY) (mul_nonneg hS hU) nP
  have bQ := bd hY (mul_nonneg hS hV) nQ
  have e : ∑ m ∈ F, 2 * z m * (-(P m + Q m) - ν * (w m ^ 2 * z m))
      = -2 * ∑ m ∈ F, z m * P m - 2 * ∑ m ∈ F, z m * Q m - 2 * ν * Y := by
    simp only [Y, mul_sum, ← sum_sub_distrib]; exact sum_congr rfl fun m _ => by ring
  rw [e]
  have h3 := neg_abs_le (∑ m ∈ F, z m * P m)
  have h4 := neg_abs_le (∑ m ∈ F, z m * Q m)
  calc _ ≤ ν * (Z + Y) + μ * (S * U) * Z + (ν * Y + μ * (S * V) * Z) - 2 * ν * Y := by linarith
    _ = _ := by ring

end QOU.FluidDynamics.ModalEstimates
