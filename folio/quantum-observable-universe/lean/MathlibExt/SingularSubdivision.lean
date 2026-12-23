import MathlibExt.ConeSubdivisionChains
import MathlibExt.LinearSimplices

/-!
# Barycentric subdivision of chains on a presheaf of affine simplices

An *affine simplicial set* `A` (`AffineSimplicial`) is a family of sets `A.S n` with a
contravariant action of the linear simplices `lin w : Δᵐ → Δᵖ`: `σ ↦ w^* σ`, with `vert^* = id`
and `v^* u^* = (lin u ∘ v)^*`. The singular simplices `Δⁿ → X` of a topological space are the
example (`QOU.Transcendental.MathlibExt.SingularAffine`), with `w^* σ = σ ∘ lin w`; nothing here
uses topology.

Let `SC k A n` be the free `k`-module on `A.S n`, with boundary `∂σ = Σ_i (-1)^i dᵢ^* σ`, `dᵢ` the
`i`-th face. Every `σ ∈ A.S p` gives a map `ev σ` from linear chains in `Δᵖ` to `SC k A`,
`w ↦ w^* σ`. The subdivision is `S σ = ev σ (S ιₙ)`, `ιₙ` the identity of `Δⁿ` as the linear
simplex on `e_0, …, e_n`, and `S ιₙ` its barycentric subdivision as a linear chain
(`MathlibExt.ConeSubdivisionChains`). Likewise `T σ = ev σ (T ιₙ)`.

* `S` is a chain map (`sbd_sS`) and `∂ T + T ∂ = 1 - S` (`sbd_sT_add_sT_sbd`).
* `S (ev σ y) = ev σ (S y)` for every linear chain `y` (`sS_ev`), so the `r`-fold subdivision of
  `σ` is `ev σ (S^r ιₙ)` (`sS_pow_single`).

**Why.** `ev σ` is a chain map (`ev_bd`), and `ev σ ∘ lin u = ev (u^* σ)` (`ev_mapCh`). A linear
simplex carries barycentres to barycentres (`MathlibExt.LinearSimplices.lin_baryΔ`), so it
commutes with subdivision of linear chains (`MathlibExt.ConeSubdivisionChains.map_S`); the
identities for linear chains carry over through `ev`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularSubdivision

open Finsupp MathlibExt.ConeSubdivisionChains MathlibExt.LinearSimplices

universe u

/-- A presheaf on the linear simplices `lin w : Δᵐ → Δᵖ`. -/
structure AffineSimplicial where
  /-- The `n`-simplices. -/
  S : ℕ → Type u
  /-- Pullback along the linear simplex with vertices `w`. -/
  act : ∀ {m p : ℕ}, (Fin (m + 1) → Δ p) → S p → S m
  act_vert : ∀ {p : ℕ} (σ : S p), act (vert p) σ = σ
  act_act : ∀ {m n p : ℕ} (u : Fin (n + 1) → Δ p) (v : Fin (m + 1) → Δ n) (σ : S p),
    act v (act u σ) = act (fun l => lin u (v l)) σ

variable {k : Type*} [CommRing k] (A : AffineSimplicial.{u})

/-- Chains: the free `k`-module on the `n`-simplices. -/
abbrev SC (k : Type*) [CommRing k] (n : ℕ) := A.S n →₀ k

/-- The vertices of the `i`-th face `Δⁿ → Δⁿ⁺¹`. -/
def fv (n : ℕ) (i : Fin (n + 2)) : Fin (n + 1) → Δ (n + 1) := fun l => vert (n + 1) (i.succAbove l)

variable {A}

/-- The boundary. -/
def sbd (n : ℕ) : SC A k (n + 1) →ₗ[k] SC A k n :=
  linearCombination k fun σ => ∑ i : Fin (n + 2), ((-1 : k) ^ (i : ℕ)) • single (A.act (fv n i) σ) 1

theorem sbd_single (n : ℕ) (σ : A.S (n + 1)) :
    sbd n (single σ (1 : k)) =
      ∑ i : Fin (n + 2), ((-1 : k) ^ (i : ℕ)) • single (A.act (fv n i) σ) 1 := by
  simp [sbd]

/-- Linear chains in `Δᵖ`, evaluated on `σ`: `w ↦ w^* σ`. -/
def ev {p : ℕ} (σ : A.S p) (n : ℕ) : Ch k (Δ p) n →ₗ[k] SC A k n :=
  lmapDomain k k fun w => A.act w σ

theorem ev_single {p n : ℕ} (σ : A.S p) (w : Fin (n + 1) → Δ p) :
    ev σ n (single w (1 : k)) = single (A.act w σ) 1 := by
  simp [ev]

theorem act_fv {p n : ℕ} (σ : A.S p) (w : Fin (n + 2) → Δ p) (i : Fin (n + 2)) :
    A.act (fv n i) (A.act w σ) = A.act (w ∘ i.succAbove) σ := by
  rw [A.act_act]
  congr 1
  funext l
  exact lin_vert_apply w _

/-- `ev σ` is a chain map. -/
theorem ev_bd {p : ℕ} (σ : A.S p) (n : ℕ) (y : Ch k (Δ p) (n + 1)) :
    ev σ n (bd n y) = sbd n (ev σ (n + 1) y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, bd_single, ev_single,
      sbd_single, map_sum]
    simp only [map_smul, ev_single, act_fv]

theorem ev_mapCh {n p q : ℕ} (σ : A.S q) (u : Fin (p + 1) → Δ q) (y : Ch k (Δ p) n) :
    ev σ n (mapCh (lin u) n y) = ev (A.act u σ) n y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, mapCh_single, ev_single, ev_single,
      A.act_act]
    rfl

/-- The barycentre, as the datum of the subdivision operators on linear chains in `Δᵖ`. -/
abbrev bΔ (p : ℕ) : ∀ m : ℕ, (Fin (m + 1) → Δ p) → Δ p := fun m w => baryΔ m w

theorem lin_bΔ {p q : ℕ} (u : Fin (p + 1) → Δ q) :
    ∀ m (w : Fin (m + 1) → Δ p), lin u (bΔ p m w) = bΔ q m (lin u ∘ w) :=
  fun m w => lin_baryΔ m u w

theorem mapCh_single_vert {n p : ℕ} (u : Fin (n + 1) → Δ p) :
    mapCh (lin u) n (single (vert n) (1 : k)) = single u 1 := by
  rw [mapCh_single]
  congr 1
  funext i
  exact lin_vert_apply u i

/-- The subdivision: `S σ = ev σ (S ιₙ)`. -/
def sS (n : ℕ) : SC A k n →ₗ[k] SC A k n :=
  linearCombination k fun σ => ev σ n (S (bΔ n) n (single (vert n) 1))

/-- The subdivision homotopy: `T σ = ev σ (T ιₙ)`. -/
def sT (n : ℕ) : SC A k n →ₗ[k] SC A k (n + 1) :=
  linearCombination k fun σ => ev σ (n + 1) (T (bΔ n) n (single (vert n) 1))

theorem sS_single (n : ℕ) (σ : A.S n) :
    sS n (single σ (1 : k)) = ev σ n (S (bΔ n) n (single (vert n) 1)) := by
  simp [sS]

theorem sT_single (n : ℕ) (σ : A.S n) :
    sT n (single σ (1 : k)) = ev σ (n + 1) (T (bΔ n) n (single (vert n) 1)) := by
  simp [sT]

/-- `S (ev σ y) = ev σ (S y)`. -/
theorem sS_ev {n p : ℕ} (σ : A.S p) (y : Ch k (Δ p) n) :
    sS n (ev σ n y) = ev σ n (S (bΔ p) n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single u c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, ev_single, sS_single,
      ← ev_mapCh, map_S _ _ _ (lin_bΔ u), mapCh_single_vert]

/-- `T (ev σ y) = ev σ (T y)`. -/
theorem sT_ev {n p : ℕ} (σ : A.S p) (y : Ch k (Δ p) n) :
    sT n (ev σ n y) = ev σ (n + 1) (T (bΔ p) n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single u c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, ev_single, sT_single,
      ← ev_mapCh, map_T _ _ _ (lin_bΔ u), mapCh_single_vert]

/-- A simplex is the evaluation of the identity linear simplex. -/
theorem single_eq_ev (n : ℕ) (σ : A.S n) :
    single σ (1 : k) = ev σ n (single (vert n) 1) := by
  rw [ev_single, A.act_vert]

theorem sbd_sbd (n : ℕ) (y : SC A k (n + 2)) : sbd n (sbd (n + 1) y) = 0 := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, add_zero]
  | single σ c =>
    rw [← smul_single_one, map_smul, map_smul, single_eq_ev, ← ev_bd, ← ev_bd, bd_bd, map_zero,
      smul_zero]

/-- The subdivision is a chain map. -/
theorem sbd_sS (n : ℕ) (y : SC A k (n + 1)) : sbd n (sS (n + 1) y) = sS n (sbd n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single σ c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, sS_single, ← ev_bd, bd_S,
      single_eq_ev, ← ev_bd, sS_ev]

/-- `∂ T + T ∂ = 1 - S` in positive degree. -/
theorem sbd_sT_add_sT_sbd (n : ℕ) (y : SC A k (n + 1)) :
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
    rw [sT_single, ← ev_bd, single_eq_ev (k := k) (n + 1) σ, ← ev_bd, sT_ev, ← map_add,
      bd_T_add_T_bd, map_sub, sS_ev]

/-- In degree `0`, `∂ T = 1 - S = 0`. -/
theorem sbd_sT_zero (y : SC A k 0) : sbd 0 (sT 0 y) = y - sS 0 y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, sub_add_sub_comm]
  | single σ c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, ← smul_sub, sT_single, sS_single]
    simp [T, S, ev_single, A.act_vert]

/-- The `r`-fold subdivision of `σ` is `ev σ (S^r ιₙ)`. -/
theorem sS_pow_single (n : ℕ) (σ : A.S n) (r : ℕ) :
    ((sS (A := A) (k := k) n) ^ r) (single σ 1) =
      ev σ n (((S (bΔ n) n) ^ r) (single (vert n) 1)) := by
  induction r with
  | zero => simpa using single_eq_ev n σ
  | succ r ih => rw [pow_succ', Module.End.mul_apply, ih, sS_ev, pow_succ', Module.End.mul_apply]

end MathlibExt.SingularSubdivision

end
