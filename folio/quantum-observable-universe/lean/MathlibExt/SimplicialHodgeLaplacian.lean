import Mathlib.LinearAlgebra.Trace
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Traces of the combinatorial Hodge Laplacians of a finite simplicial complex

`K` is a finite simplicial complex on an ordered vertex set and `R` a commutative ring.
The `k`-cochains are the functions on the `k`-simplices (the members of `K` with `k + 1`
vertices). The incidence coefficient of a facet `τ \ {v}` in `τ` is `(-1)^j`, where `j` is the
number of vertices of `τ` before `v`; all other coefficients are `0`.

* `coboundary k` is the coboundary `δ_k` built from these signs and `codifferential k` is its
  adjoint for the unit-weight pairing (`coboundary_adjoint`);
* `coboundary_comp`: `δ_{k+1} ∘ δ_k = 0`, so the signs are right and this is the simplicial
  cochain complex;
* `laplacian 0 = δ_0* δ_0` and `laplacian (k+1) = δ_k δ_k* + δ_{k+1}* δ_{k+1}`.

## Results

* `laplacian_zero_diagonal`, `laplacian_succ_diagonal`: the diagonal entry at a simplex is its
  number of facets (none for a vertex) plus the number of its cofaces;
* `trace_laplacian_zero`: `Tr Δ_0 = 2 f_1`;
* `trace_laplacian_succ`: `Tr Δ_{k+1} = (k+2) f_{k+1} + (k+3) f_{k+2}`;
* `trace_laplacian_two`: `Tr Δ_2 = 3 F + 4 N` and `trace_laplacian_two_hollow`: `3 F` when there
  is no `3`-simplex.

Here `f_k` is the number of `k`-simplices. The idea: the trace of `δ*δ` or of `δδ*` is the sum
of the squares of all incidence coefficients. A non-zero coefficient is `±1`, so the sum counts
pairs (facet, simplex), and a simplex with `m` vertices has `m` facets.

Ref: [eckmann1944]; [horak-jost2013].
LaTeX label: `rem:equatorial-polar-simplicial-hodge-trace-reading`
-/

namespace MathlibExt.SimplicialHodgeLaplacian

open Finset

/-- A finite simplicial complex: a finite family of nonempty finite sets, closed under passing to
nonempty subsets. -/
structure FiniteComplex (α : Type*) where
  /-- The simplices. -/
  faces : Finset (Finset α)
  /-- Simplices are nonempty. -/
  nonempty_of_mem : ∀ s ∈ faces, s.Nonempty
  /-- Nonempty subsets of simplices are simplices. -/
  down_closed : ∀ s ∈ faces, ∀ t ⊆ s, t.Nonempty → t ∈ faces

variable {α : Type*} [LinearOrder α] (K : FiniteComplex α) (R : Type*) [CommRing R]

/-- The `k`-simplices: the simplices with `k + 1` vertices. -/
def FiniteComplex.cells (k : ℕ) : Finset (Finset α) := K.faces.filter fun s => s.card = k + 1

/-- The sign of the facet of `τ` opposite `v`: `(-1)^#{x ∈ τ | x < v}`. -/
def sign (τ : Finset α) (v : α) : R := (-1) ^ (τ.filter (· < v)).card

/-- The incidence coefficient `[τ : σ]`: the sign of `v` when `σ = τ \ {v}`, otherwise `0`. -/
def incidence (τ σ : Finset α) : R := ∑ v ∈ τ, if τ.erase v = σ then sign R τ v else 0

/-- The coboundary `δ_k` from `k`-cochains to `(k+1)`-cochains. -/
def coboundary (k : ℕ) : (K.cells k → R) →ₗ[R] (K.cells (k + 1) → R) where
  toFun f τ := ∑ σ, incidence R τ.1 σ.1 * f σ
  map_add' f g := by ext τ; simp [mul_add, sum_add_distrib]
  map_smul' a f := by ext τ; simp [mul_sum, mul_left_comm]

/-- The codifferential `δ_k*` from `(k+1)`-cochains to `k`-cochains. -/
def codifferential (k : ℕ) : (K.cells (k + 1) → R) →ₗ[R] (K.cells k → R) where
  toFun g σ := ∑ τ, incidence R τ.1 σ.1 * g τ
  map_add' f g := by ext τ; simp [mul_add, sum_add_distrib]
  map_smul' a f := by ext τ; simp [mul_sum, mul_left_comm]

/-- `δ_k*` is the adjoint of `δ_k` for the unit-weight pairings. -/
theorem coboundary_adjoint (k : ℕ) (f : K.cells k → R) (g : K.cells (k + 1) → R) :
    ∑ τ, coboundary K R k f τ * g τ = ∑ σ, f σ * codifferential K R k g σ := by
  simp only [coboundary, codifferential, LinearMap.coe_mk, AddHom.coe_mk, sum_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun σ _ => sum_congr rfl fun τ _ => by ring

/-- The Hodge Laplacian on `k`-cochains with unit weights. On vertices only the up part exists. -/
def laplacian : (k : ℕ) → (K.cells k → R) →ₗ[R] (K.cells k → R)
  | 0 => codifferential K R 0 ∘ₗ coboundary K R 0
  | k + 1 => coboundary K R k ∘ₗ codifferential K R k +
      codifferential K R (k + 1) ∘ₗ coboundary K R (k + 1)

variable {K R}

omit [LinearOrder α] in
theorem mem_cells {k : ℕ} {s : Finset α} : s ∈ K.cells k ↔ s ∈ K.faces ∧ s.card = k + 1 := by
  simp [FiniteComplex.cells]

/-- A facet of a `(k+1)`-simplex is a `k`-simplex. -/
theorem erase_mem_cells {k : ℕ} {τ : Finset α} (hτ : τ ∈ K.cells (k + 1)) {v : α} (hv : v ∈ τ) :
    τ.erase v ∈ K.cells k := by
  obtain ⟨h, hc⟩ := mem_cells.1 hτ
  have hcard : (τ.erase v).card = k + 1 := by rw [card_erase_of_mem hv, hc]; omega
  exact mem_cells.2 ⟨K.down_closed τ h _ (erase_subset _ _) (card_pos.1 (by omega)), hcard⟩

theorem erase_injOn' (τ : Finset α) : Set.InjOn (fun v => τ.erase v) τ := by
  intro v hv w _ h
  by_contra hne
  have h' : τ.erase v = τ.erase w := h
  exact notMem_erase v τ (h' ▸ mem_erase.2 ⟨hne, hv⟩)

/-- Summing `[τ : σ] φ(σ)` over the `k`-simplices is the signed sum over the facets of `τ`. -/
theorem sum_incidence {k : ℕ} {τ : Finset α} (hτ : τ ∈ K.cells (k + 1)) (φ : Finset α → R) :
    ∑ σ : K.cells k, incidence R τ σ.1 * φ σ.1 = ∑ v ∈ τ, sign R τ v * φ (τ.erase v) := by
  rw [sum_coe_sort (K.cells k) fun σ => incidence R τ σ * φ σ]
  simp only [incidence, sum_mul, ite_mul, zero_mul]
  rw [sum_comm]
  refine sum_congr rfl fun v hv => ?_
  rw [sum_ite_eq (K.cells k) (τ.erase v), if_pos (erase_mem_cells hτ hv)]

/-- The coefficient of a facet is its sign. -/
theorem incidence_erase {τ : Finset α} {v : α} (hv : v ∈ τ) :
    incidence R τ (τ.erase v) = sign R τ v := by
  unfold incidence
  rw [sum_eq_single v (fun w hw hne => if_neg fun h => hne (erase_injOn' τ hw hv h))
    (fun h => absurd hv h), if_pos rfl]

theorem sign_mul_self (τ : Finset α) (v : α) : sign R τ v * sign R τ v = 1 := by
  unfold sign; rw [← pow_add, ← two_mul, pow_mul]; simp

/-- The squared incidence coefficients of a `(k+1)`-simplex sum to its number of facets. -/
theorem sum_incidence_sq {k : ℕ} {τ : Finset α} (hτ : τ ∈ K.cells (k + 1)) :
    ∑ σ : K.cells k, incidence R τ σ.1 * incidence R τ σ.1 = (k + 2 : ℕ) := by
  rw [sum_incidence hτ (incidence R τ),
    sum_congr rfl fun v hv => by rw [incidence_erase hv, sign_mul_self], sum_const,
    (mem_cells.1 hτ).2, nsmul_one]

/-- Removing `w` first and then `v`, or `v` first and then `w`, gives opposite signs. -/
theorem sign_swap {ρ : Finset α} {v w : α} (hv : v ∈ ρ) (h : v < w) :
    sign R ρ v * sign R (ρ.erase v) w = -(sign R ρ w * sign R (ρ.erase w) v) := by
  have h1 : (ρ.erase w).filter (· < v) = ρ.filter (· < v) := by
    ext x; simp only [mem_filter, mem_erase]
    exact ⟨fun hx => ⟨hx.1.2, hx.2⟩, fun hx => ⟨⟨(hx.2.trans h).ne, hx.1⟩, hx.2⟩⟩
  have h2 : ((ρ.erase v).filter (· < w)).card + 1 = (ρ.filter (· < w)).card := by
    rw [filter_erase, card_erase_add_one (mem_filter.2 ⟨hv, h⟩)]
  unfold sign
  rw [h1, ← h2, pow_succ]; ring

/-- `δ_{k+1} ∘ δ_k = 0`: the incidence signs define a cochain complex. -/
theorem coboundary_comp (k : ℕ) : coboundary K R (k + 1) ∘ₗ coboundary K R k = 0 := by
  refine LinearMap.ext fun f => funext fun ρ => ?_
  show ∑ τ : K.cells (k + 1), incidence R ρ.1 τ.1 * ∑ σ : K.cells k, incidence R τ.1 σ.1 * f σ = 0
  -- extend `f` by zero to all finite sets
  let φ : Finset α → R := fun σ => if h : σ ∈ K.cells k then f ⟨σ, h⟩ else 0
  have hφ : ∀ σ : K.cells k, f σ = φ σ.1 := fun σ => by simp only [φ, dif_pos σ.2]
  have h1 : ∀ τ : K.cells (k + 1), ∑ σ : K.cells k, incidence R τ.1 σ.1 * f σ =
      ∑ w ∈ τ.1, sign R τ.1 w * φ (τ.1.erase w) := fun τ => by
    rw [← sum_incidence τ.2 φ]; exact sum_congr rfl fun σ _ => by rw [hφ σ]
  rw [sum_congr rfl fun τ _ => by rw [h1 τ],
    sum_incidence ρ.2 fun τ => ∑ w ∈ τ, sign R τ w * φ (τ.erase w)]
  simp only [mul_sum]
  rw [sum_sigma']
  -- the terms for `(v, w)` and `(w, v)` cancel
  refine sum_involution (fun p _ => ⟨p.2, p.1⟩) ?_ ?_ ?_ ?_
  · rintro ⟨v, w⟩ hp
    simp only [mem_sigma, mem_erase] at hp
    obtain ⟨hv, hne, hw⟩ := hp
    show sign R ρ.1 v * (sign R (ρ.1.erase v) w * φ ((ρ.1.erase v).erase w)) +
      sign R ρ.1 w * (sign R (ρ.1.erase w) v * φ ((ρ.1.erase w).erase v)) = 0
    rw [erase_right_comm]
    rcases lt_or_gt_of_ne hne with h | h
    · linear_combination φ ((ρ.1.erase w).erase v) * sign_swap (R := R) hw h
    · linear_combination φ ((ρ.1.erase w).erase v) * sign_swap (R := R) hv h
  · rintro ⟨v, w⟩ hp _ h
    simp only [mem_sigma, mem_erase] at hp
    exact hp.2.1 (congrArg Sigma.fst h)
  · rintro ⟨v, w⟩ hp
    simp only [mem_sigma, mem_erase] at hp ⊢
    exact ⟨hp.2.2, hp.2.1.symm, hp.1⟩
  · rintro ⟨v, w⟩ _; rfl

/-- A squared incidence coefficient is `1` on (simplex, facet) pairs and `0` otherwise. -/
theorem incidence_mul_self {k : ℕ} {τ σ : Finset α} (hτ : τ.card = k + 2) (hσ : σ.card = k + 1) :
    incidence R τ σ * incidence R τ σ = if σ ⊆ τ then 1 else 0 := by
  split_ifs with h
  · obtain ⟨v, hv⟩ := card_eq_one.1 (show (τ \ σ).card = 1 by rw [card_sdiff_of_subset h]; omega)
    have hvτ : v ∈ τ := (mem_sdiff.1 (hv ▸ mem_singleton_self v)).1
    have hσ' : σ = τ.erase v := by
      rw [erase_eq, ← hv, Finset.sdiff_sdiff_eq_self h]
    rw [hσ', incidence_erase hvτ, sign_mul_self]
  · have : incidence R τ σ = 0 := sum_eq_zero fun v _ =>
      if_neg fun hv : τ.erase v = σ => h (hv ▸ erase_subset v τ)
    rw [this, mul_zero]

theorem up_apply_single (k : ℕ) (σ : K.cells k) :
    codifferential K R k (coboundary K R k (Pi.single σ 1)) σ =
      (((K.cells (k + 1)).filter fun τ => σ.1 ⊆ τ).card : ℕ) := by
  simp only [codifferential, coboundary, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply,
    mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, if_true]
  rw [sum_congr rfl fun τ _ =>
      incidence_mul_self (R := R) (mem_cells.1 τ.2).2 (mem_cells.1 σ.2).2,
    sum_coe_sort (K.cells (k + 1)) fun τ => if σ.1 ⊆ τ then (1 : R) else 0, sum_boole]

theorem down_apply_single (k : ℕ) (τ : K.cells (k + 1)) :
    coboundary K R k (codifferential K R k (Pi.single τ 1)) τ = (k + 2 : ℕ) := by
  simp only [codifferential, coboundary, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply,
    mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, if_true]
  exact sum_incidence_sq τ.2

/-- **The diagonal of `Δ_0` at a vertex** is the number of edges containing it. -/
theorem laplacian_zero_diagonal (v : K.cells 0) :
    laplacian K R 0 (Pi.single v 1) v = (((K.cells 1).filter fun e => v.1 ⊆ e).card : ℕ) :=
  up_apply_single 0 v

/-- **The diagonal of `Δ_{k+1}` at a simplex** is its number of facets plus the number of
simplices one dimension up that contain it. -/
theorem laplacian_succ_diagonal (k : ℕ) (σ : K.cells (k + 1)) :
    laplacian K R (k + 1) (Pi.single σ 1) σ =
      ((k + 2) + ((K.cells (k + 2)).filter fun τ => σ.1 ⊆ τ).card : ℕ) := by
  rw [Nat.cast_add, ← up_apply_single (R := R) (k + 1) σ, ← down_apply_single (R := R) k σ]
  rfl

/-- The trace of `f ↦ (i ↦ ∑ j, a i j * f j)` is the sum of its diagonal coefficients. -/
theorem trace_of_kernel {ι : Type*} [Fintype ι] [DecidableEq ι] (T : (ι → R) →ₗ[R] (ι → R))
    (a : ι → ι → R) (h : ∀ f i, T f i = ∑ j, a i j * f j) :
    LinearMap.trace R (ι → R) T = ∑ i, a i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R ι)]
  refine sum_congr rfl fun i _ => ?_
  simp [h, Pi.single_apply]

/-- `Tr (δ_k* δ_k)` counts the pairs (facet, `(k+1)`-simplex): `(k+2) f_{k+1}`. -/
theorem trace_up (k : ℕ) :
    LinearMap.trace R _ (codifferential K R k ∘ₗ coboundary K R k) =
      ((k + 2) * (K.cells (k + 1)).card : ℕ) := by
  rw [trace_of_kernel _ fun σ σ' => ∑ τ : K.cells (k + 1), incidence R τ.1 σ.1 * incidence R τ.1 σ'.1]
  · rw [sum_comm, sum_congr rfl fun τ _ => sum_incidence_sq τ.2]
    rw [sum_const, card_univ, Fintype.card_coe, nsmul_eq_mul, Nat.cast_mul, mul_comm]
  · intro f σ
    simp only [codifferential, coboundary, LinearMap.comp_apply, LinearMap.coe_mk, AddHom.coe_mk,
      mul_sum, sum_mul]
    rw [sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- `Tr (δ_k δ_k*) = Tr (δ_k* δ_k)`. -/
theorem trace_down (k : ℕ) :
    LinearMap.trace R _ (coboundary K R k ∘ₗ codifferential K R k) =
      ((k + 2) * (K.cells (k + 1)).card : ℕ) := by
  rw [LinearMap.trace_comp_comm', trace_up]

/-- **`Tr Δ_0 = 2E`.** -/
theorem trace_laplacian_zero :
    LinearMap.trace R _ (laplacian K R 0) = (2 * (K.cells 1).card : ℕ) := trace_up 0

/-- **`Tr Δ_{k+1} = (k+2) f_{k+1} + (k+3) f_{k+2}`.** -/
theorem trace_laplacian_succ (k : ℕ) :
    LinearMap.trace R _ (laplacian K R (k + 1)) =
      ((k + 2) * (K.cells (k + 1)).card + (k + 3) * (K.cells (k + 2)).card : ℕ) := by
  rw [laplacian, map_add, trace_down, trace_up, Nat.cast_add]

/-- **`Tr Δ_2 = 3F + 4N`**, with `F` triangles and `N` filled tetrahedra. -/
theorem trace_laplacian_two :
    LinearMap.trace R _ (laplacian K R 2) =
      (3 * (K.cells 2).card + 4 * (K.cells 3).card : ℕ) := trace_laplacian_succ 1

/-- **Hollow case**: with no filled tetrahedron, `Tr Δ_2 = 3F`. -/
theorem trace_laplacian_two_hollow (h : K.cells 3 = ∅) :
    LinearMap.trace R _ (laplacian K R 2) = (3 * (K.cells 2).card : ℕ) := by
  rw [trace_laplacian_two, h, card_empty, mul_zero, add_zero]

end MathlibExt.SimplicialHodgeLaplacian
