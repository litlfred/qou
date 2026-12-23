import MathlibExt.ConeSubdivisionChains
import QOU.Transcendental.MathlibExt.LinearSimplices

/-!
# Barycentric subdivision of singular chains

Let `SC k X n` be the free `k`-module on the singular `n`-simplices `σ : Δⁿ → X` of a
topological space, with boundary `∂σ = Σ_i (-1)^i σ ∘ (i-th face)`. The subdivision of a
singular simplex is `S σ = σ_♯ S(ιₙ)`, where `ιₙ` is the identity of `Δⁿ` written as the linear
simplex on the vertices `e_0, …, e_n`, and `S(ιₙ)` is its barycentric subdivision as a linear
chain (`MathlibExt.ConeSubdivisionChains`). Likewise `T σ = σ_♯ T(ιₙ)`.

* `S` is a chain map (`sbd_sS`) and `∂ T + T ∂ = 1 - S` (`sbd_sT_add_sT_sbd`).
* `S (σ_♯ lin(y)) = σ_♯ lin(S y)` for every linear chain `y` (`sS_push_linCh`), so the `r`-fold
  subdivision of `σ` is `σ_♯ lin(S^r ιₙ)` (`sS_pow_single`).

**Why.** A linear simplex `lin u : Δᵐ → Δᵖ` is a linear map, so it carries barycentres to
barycentres (`MathlibExt.LinearSimplices.lin_baryΔ`); hence it commutes with the subdivision of
linear chains (`MathlibExt.ConeSubdivisionChains.map_S`). The `i`-th face of `ιₙ` is the image of
`ιₙ₋₁` under the linear face map, so `S` and `T` of the faces of `ιₙ` are the pushforwards of
`S ιₙ₋₁` and `T ιₙ₋₁`, and the identities for linear chains carry over.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularSubdivision

open Finsupp MathlibExt.ConeSubdivisionChains MathlibExt.LinearSimplices

variable {k : Type*} [CommRing k]

/-- Singular `n`-simplices. -/
abbrev Sing (X : Type*) [TopologicalSpace X] (n : ℕ) := C(Δ n, X)

/-- Singular `n`-chains. -/
abbrev SC (k : Type*) [CommRing k] (X : Type*) [TopologicalSpace X] (n : ℕ) := Sing X n →₀ k

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The `i`-th face map `Δⁿ → Δⁿ⁺¹`, as a linear simplex. -/
def faceMap (n : ℕ) (i : Fin (n + 2)) : C(Δ n, Δ (n + 1)) := linC fun l => vert (n + 1) (i.succAbove l)

/-- The singular boundary. -/
def sbd (n : ℕ) : SC k X (n + 1) →ₗ[k] SC k X n :=
  linearCombination k fun σ => ∑ i : Fin (n + 2), ((-1 : k) ^ (i : ℕ)) • single (σ.comp (faceMap n i)) 1

theorem sbd_single (n : ℕ) (σ : Sing X (n + 1)) :
    sbd n (single σ (1 : k)) =
      ∑ i : Fin (n + 2), ((-1 : k) ^ (i : ℕ)) • single (σ.comp (faceMap n i)) 1 := by
  simp [sbd]

/-- Pushforward along a continuous map. -/
def push {Z : Type*} [TopologicalSpace Z] (f : C(Z, X)) (n : ℕ) : (C(Δ n, Z) →₀ k) →ₗ[k] SC k X n :=
  lmapDomain k k fun τ => f.comp τ

theorem push_single {Z : Type*} [TopologicalSpace Z] (f : C(Z, X)) (n : ℕ) (τ : C(Δ n, Z)) :
    push f n (single τ (1 : k)) = single (f.comp τ) 1 := by
  simp [push]

theorem push_push {Z W : Type*} [TopologicalSpace Z] [TopologicalSpace W] (f : C(Z, X))
    (g : C(W, Z)) (n : ℕ) (y : C(Δ n, W) →₀ k) : push f n (push g n y) = push (f.comp g) n y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single τ c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, push_single, push_single, push_single]
    rfl

theorem push_sbd (f : C(Y, X)) (n : ℕ) (y : SC k Y (n + 1)) :
    push f n (sbd n y) = sbd n (push f (n + 1) y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single τ c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, sbd_single, push_single,
      sbd_single, map_sum]
    simp only [map_smul, push_single]
    rfl

/-- Linear chains in `Δᵖ` as singular chains. -/
def linCh (p n : ℕ) : Ch k (Δ p) n →ₗ[k] SC k (Δ p) n := lmapDomain k k fun w => linC w

theorem linCh_single (p n : ℕ) (w : Fin (n + 1) → Δ p) :
    linCh p n (single w (1 : k)) = single (linC w) 1 := by
  simp [linCh]

theorem linC_comp_faceMap {p n : ℕ} (w : Fin (n + 2) → Δ p) (i : Fin (n + 2)) :
    (linC w).comp (faceMap n i) = linC (w ∘ i.succAbove) := by
  ext1 t
  exact lin_comp_vert w i.succAbove t

theorem linCh_bd (p n : ℕ) (y : Ch k (Δ p) (n + 1)) :
    linCh p n (bd n y) = sbd n (linCh p (n + 1) y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, bd_single, linCh_single,
      sbd_single, map_sum]
    simp only [map_smul, linCh_single, linC_comp_faceMap]

theorem linCh_mapCh {n p q : ℕ} (u : Fin (p + 1) → Δ q) (y : Ch k (Δ p) n) :
    linCh q n (mapCh (lin u) n y) = push (linC u) n (linCh p n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, mapCh_single, linCh_single,
      linCh_single, push_single]
    congr 2
    ext1 t
    exact (lin_lin u w t).symm

/-- The barycentre, as the datum of the subdivision operators on linear chains in `Δᵖ`. -/
abbrev bΔ (p : ℕ) : ∀ m : ℕ, (Fin (m + 1) → Δ p) → Δ p := fun m w => baryΔ m w

theorem lin_bΔ {p q : ℕ} (u : Fin (p + 1) → Δ q) :
    ∀ m (w : Fin (m + 1) → Δ p), lin u (bΔ p m w) = bΔ q m (lin u ∘ w) :=
  fun m w => lin_baryΔ m u w

/-- The subdivision of a linear chain, pushed along a linear simplex. -/
theorem linCh_S_single {n p : ℕ} (u : Fin (n + 1) → Δ p) :
    linCh p n (S (k := k) (bΔ p) n (single u 1)) =
      push (linC u) n (linCh n n (S (bΔ n) n (single (vert n) 1))) := by
  rw [← linCh_mapCh, map_S _ _ _ (lin_bΔ u), mapCh_single]
  congr 3
  funext i
  exact (lin_vert_apply u i).symm

theorem linCh_T_single {n p : ℕ} (u : Fin (n + 1) → Δ p) :
    linCh p (n + 1) (T (k := k) (bΔ p) n (single u 1)) =
      push (linC u) (n + 1) (linCh n (n + 1) (T (bΔ n) n (single (vert n) 1))) := by
  rw [← linCh_mapCh, map_T _ _ _ (lin_bΔ u), mapCh_single]
  congr 3
  funext i
  exact (lin_vert_apply u i).symm

/-- The subdivision of singular chains: `S σ = σ_♯ lin(S ιₙ)`. -/
def sS (n : ℕ) : SC k X n →ₗ[k] SC k X n :=
  linearCombination k fun σ => push σ n (linCh n n (S (bΔ n) n (single (vert n) 1)))

/-- The subdivision homotopy of singular chains: `T σ = σ_♯ lin(T ιₙ)`. -/
def sT (n : ℕ) : SC k X n →ₗ[k] SC k X (n + 1) :=
  linearCombination k fun σ => push σ (n + 1) (linCh n (n + 1) (T (bΔ n) n (single (vert n) 1)))

theorem sS_single (n : ℕ) (σ : Sing X n) :
    sS n (single σ (1 : k)) = push σ n (linCh n n (S (bΔ n) n (single (vert n) 1))) := by
  simp [sS]

theorem sT_single (n : ℕ) (σ : Sing X n) :
    sT n (single σ (1 : k)) =
      push σ (n + 1) (linCh n (n + 1) (T (bΔ n) n (single (vert n) 1))) := by
  simp [sT]

/-- `S (σ_♯ lin y) = σ_♯ lin (S y)`. -/
theorem sS_push_linCh {n p : ℕ} (σ : C(Δ p, X)) (y : Ch k (Δ p) n) :
    sS n (push σ n (linCh p n y)) = push σ n (linCh p n (S (bΔ p) n y)) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single u c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, map_smul, map_smul,
      linCh_single, push_single, sS_single, linCh_S_single u, push_push]

/-- `T (σ_♯ lin y) = σ_♯ lin (T y)`. -/
theorem sT_push_linCh {n p : ℕ} (σ : C(Δ p, X)) (y : Ch k (Δ p) n) :
    sT n (push σ n (linCh p n y)) = push σ (n + 1) (linCh p (n + 1) (T (bΔ p) n y)) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single u c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, map_smul, map_smul,
      linCh_single, push_single, sT_single, linCh_T_single u, push_push]

theorem linC_vert (n : ℕ) : linC (vert n) = ContinuousMap.id (Δ n) := by
  ext1 t
  exact lin_vert n t

/-- A singular simplex is the pushforward of the identity linear simplex. -/
theorem single_eq_push (n : ℕ) (σ : Sing X n) :
    single σ (1 : k) = push σ n (linCh n n (single (vert n) 1)) := by
  rw [linCh_single, push_single, linC_vert]
  rfl

theorem sbd_sbd (n : ℕ) (y : SC k X (n + 2)) : sbd n (sbd (n + 1) y) = 0 := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, add_zero]
  | single σ c =>
    rw [← smul_single_one, map_smul, map_smul, single_eq_push, ← push_sbd, ← push_sbd,
      ← linCh_bd, ← linCh_bd, bd_bd, map_zero, map_zero, smul_zero]

/-- The singular subdivision is a chain map. -/
theorem sbd_sS (n : ℕ) (y : SC k X (n + 1)) : sbd n (sS (n + 1) y) = sS n (sbd n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single σ c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, sS_single, ← push_sbd,
      ← linCh_bd, bd_S, single_eq_push, ← push_sbd, ← linCh_bd, sS_push_linCh]

/-- `∂ T + T ∂ = 1 - S` on singular chains of positive degree. -/
theorem sbd_sT_add_sT_sbd (n : ℕ) (y : SC k X (n + 1)) :
    sbd (n + 1) (sT (n + 1) y) + sT n (sbd n y) = y - sS (n + 1) y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add] at hx hy ⊢
    rw [add_add_add_comm, hx, hy, sub_add_sub_comm]
  | single σ c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, map_smul, ← smul_sub,
      ← smul_add]
    congr 1
    rw [sT_single, ← push_sbd, ← linCh_bd, single_eq_push (k := k) (n + 1) σ, ← push_sbd,
      ← linCh_bd, sT_push_linCh, ← map_add, ← map_add, bd_T_add_T_bd, map_sub, map_sub,
      sS_push_linCh]

/-- In degree `0`, `∂ T = 1 - S = 0`. -/
theorem sbd_sT_zero (y : SC k X 0) : sbd 0 (sT 0 y) = y - sS 0 y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, sub_add_sub_comm]
  | single σ c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, ← smul_sub, sT_single, sS_single]
    simp [T, S, linCh_single, push_single, linC_vert]

/-- The `r`-fold subdivision of `σ` is `σ_♯ lin(S^r ιₙ)`. -/
theorem sS_pow_single (n : ℕ) (σ : Sing X n) (r : ℕ) :
    ((sS (k := k) n) ^ r) (single σ 1) =
      push σ n (linCh n n (((S (bΔ n) n) ^ r) (single (vert n) 1))) := by
  induction r with
  | zero => simpa using single_eq_push n σ
  | succ r ih => rw [pow_succ', Module.End.mul_apply, ih, sS_push_linCh, pow_succ',
      Module.End.mul_apply]

end MathlibExt.SingularSubdivision

end
