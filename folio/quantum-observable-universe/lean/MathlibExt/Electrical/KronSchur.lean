import MathlibExt.Electrical.Kron

/-!
# Kron reduction is the Schur complement of the Laplacian

`Network.kron` defines the Kron reduction of a connected network onto a nonempty set `S` of kept
vertices through harmonic extension, with no matrix inverse. This file proves that its Laplacian
matrix is the Schur complement of the Laplacian matrix on the eliminated block `U = V ∖ S`:

  `L_S(a, b) = L(a, b) − Σ_{u, v ∈ U} L(a, u) M(u, v) L(v, b)`   (`kron_schur`)

for every left inverse `M` of the block `L_UU` (it is then the inverse, since the block is square).
The Laplacian matrix is `lapM`, with `lap φ x = Σ_y lapM x y φ y` (`lap_eq_sum_lapM`).

The proof writes the response map `kron_lap` in coordinates: the harmonic extension `h` of the
indicator `1_b` satisfies `L_UU h_U = −L_U b`, hence `h_U = −M L_U b`, and `(Δ h)(a)` is
`L(a, b) + Σ_{u ∈ U} L(a, u) h(u)`.

Front F7 (epic qou-mfx2); owner, 2026-11-30: "prove all assertions you can".
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K)

/-- The Laplacian matrix: the degree on the diagonal minus the conductance. -/
def lapM (x y : V) : K := (if x = y then ∑ z, N.c x z else 0) - N.c x y

/-- The Laplacian acts by its matrix. -/
theorem lap_eq_sum_lapM (φ : V → K) (x : V) : N.lap φ x = ∑ y, N.lapM x y * φ y := by
  simp only [lap, lapM, sub_mul, ite_mul, zero_mul, sum_sub_distrib, sum_ite_eq, mem_univ,
    if_true, mul_sub, sum_mul]

variable {S : Finset V} (hL : N.Liouville) (hS : S.Nonempty) (hN : N.Connected)

/-- The indicator of a kept vertex, on `S`. -/
def indS (b : S) (s : S) : K := if (s : V) = b then 1 else 0

/-- The harmonic extension of `1_b`, written in coordinates at any vertex. -/
theorem lap_hext_split (b : S) (x : V) :
    N.lap (N.hext hL hS (fun y => if h : y ∈ S then indS b ⟨y, h⟩ else 0)) x
      = N.lapM x b + ∑ w ∈ univ.filter (fun w => w ∉ S),
          N.lapM x w * N.hext hL hS (fun y => if h : y ∈ S then indS b ⟨y, h⟩ else 0) w := by
  set h := N.hext hL hS (fun y => if h : y ∈ S then indS b ⟨y, h⟩ else 0) with hh
  rw [N.lap_eq_sum_lapM, ← sum_filter_add_sum_filter_not univ (fun w => w ∈ S)]
  congr 1
  have hb : ∀ y ∈ univ.filter (fun w => w ∈ S), h y = if y = (b : V) then 1 else 0 := by
    intro y hy
    have hyS : y ∈ S := (mem_filter.1 hy).2
    rw [hh, N.hext_eq hL hS _ y hyS, dif_pos hyS, indS]
  rw [sum_congr rfl fun y hy => by rw [hb y hy]]
  simp only [mul_ite, mul_one, mul_zero, sum_ite_eq', mem_filter, mem_univ, true_and, b.2,
    if_true]

/-- **Kron reduction is the Schur complement.** For every left inverse `M` of the block of the
Laplacian matrix on the eliminated vertices, the Laplacian matrix of the Kron reduction is
`L_SS − L_SU M L_US`. -/
theorem kron_schur (M : V → V → K)
    (hM : ∀ u w, u ∉ S → w ∉ S →
      ∑ v ∈ univ.filter (fun v => v ∉ S), M u v * N.lapM v w = if u = w then 1 else 0)
    (a b : S) :
    (N.kron hL hS hN).lapM a b
      = N.lapM a b - ∑ u ∈ univ.filter (fun u => u ∉ S),
          ∑ v ∈ univ.filter (fun v => v ∉ S), N.lapM a u * M u v * N.lapM v b := by
  set U := univ.filter (fun u : V => u ∉ S) with hU
  set h := N.hext hL hS (fun y => if h : y ∈ S then indS b ⟨y, h⟩ else 0) with hh
  -- The reduced matrix entry is the response to `1_b`.
  have hlhs : (N.kron hL hS hN).lapM a b = N.lap h a := by
    have := (N.kron hL hS hN).lap_eq_sum_lapM (indS b) a
    rw [N.kron_lap hL hS hN] at this
    rw [hh, this]
    simp only [indS, mul_ite, mul_one, mul_zero]
    rw [sum_ite_eq']
    · simp
    · simp only [Subtype.coe_injective.eq_iff]
      rw [Finset.sum_ite_eq']; simp
  -- Interior values: `h u = − Σ_v M u v L v b`.
  have hint : ∀ u ∈ U, h u = - ∑ v ∈ U, M u v * N.lapM v b := by
    intro u hu
    have hharm : ∀ v ∈ U, N.lapM v b + ∑ w ∈ U, N.lapM v w * h w = 0 := by
      intro v hv
      rw [← N.lap_hext_split hL hS b v]
      exact N.hext_harm hL hS _ v (mem_filter.1 hv).2
    have hsum : ∑ v ∈ U, M u v * (N.lapM v b + ∑ w ∈ U, N.lapM v w * h w) = 0 :=
      sum_eq_zero fun v hv => by rw [hharm v hv, mul_zero]
    rw [mul_add_sum_eq (M := M) (N := N) U u b h] at hsum
    have hcol : ∑ w ∈ U, (∑ v ∈ U, M u v * N.lapM v w) * h w = h u := by
      rw [sum_congr rfl fun w hw => by
        rw [hM u w (mem_filter.1 hu).2 (mem_filter.1 hw).2]]
      simp only [ite_mul, one_mul, zero_mul, sum_ite_eq, hu, if_true]
    rw [hcol] at hsum
    linear_combination hsum
  rw [hlhs, N.lap_hext_split hL hS b a, ← hh, sub_eq_add_neg, ← sum_neg_distrib]
  congr 1
  refine sum_congr rfl fun u hu => ?_
  rw [hint u hu, mul_neg, mul_sum, neg_inj]
  exact sum_congr rfl fun v _ => by ring
where
  mul_add_sum_eq (M : V → V → K) (N : Network V K) (U : Finset V) (u : V) (b : V) (h : V → K) :
      ∑ v ∈ U, M u v * (N.lapM v b + ∑ w ∈ U, N.lapM v w * h w)
        = ∑ v ∈ U, M u v * N.lapM v b + ∑ w ∈ U, (∑ v ∈ U, M u v * N.lapM v w) * h w := by
    simp only [mul_add, sum_add_distrib, mul_sum, sum_mul]
    rw [sum_comm]
    congr 1
    exact sum_congr rfl fun w _ => sum_congr rfl fun v _ => by ring

end Network

end MathlibExt.Electrical
