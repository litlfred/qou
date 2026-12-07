/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.KohnoAssembly
import BraidKnotOctonion.QuantumTrace
import HeckeTemperleyLieb.HeckeInclusion

set_option autoImplicit false

/-!
# Total weight on `V^{⊗N}` and restriction to weight spaces, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KohnoWeighted`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the KZ equivariance, the
rigidity on each weight space and the weighted-trace comparison.

There the weight calculus was stated over `ℂ` (and the Jimbo step over a field). Here it is over
any commutative ring `R`:

* `cnt`, `cnt_le`, `cnt_comp_perm`, `cnt_eq_of_embedPair_ne_zero`: the total weight of a basis
  vector, preserved by permutations and by every nonzero entry of the Jimbo `Ř_{i,j}`.
* `WP`, `wpSub`, `wproj`, `commute_wproj_of_WP`, `WP_of_commute_wproj`, `WP_permRep`,
  `WP_strandBraid`: weight-preserving matrices form a subalgebra, are exactly the matrices
  commuting with the weight projectors, and contain the permutation and Jimbo generators.
* `Wt`, `res`, `res_mul`, `resHom`, `resHom_apply`: restriction to a weight space is
  multiplicative on weight-preserving matrices.
* `trace_diag_mul`: a weighted trace splits over the weight spaces.
* `trace_eq_of_conj`, `hecke_mem`, `prod_weight_eq`, `siteWeight_eq_diag_cnt`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl Matrix

/-- Everything in the image of a map out of `H_m(q)` lies in any subalgebra containing the
generator images. -/
theorem hecke_mem {K : Type*} [CommRing K] {q qi : K} {m : ℕ} {B : Type*} [Ring B] [Algebra K B]
    (φ : Hecke K q qi m →ₐ[K] B) (S : Subalgebra K B) (h : ∀ j, φ (Hecke.σ K q qi m j) ∈ S)
    (x : Hecke K q qi m) : φ x ∈ S := by
  have hx : x ∈ Algebra.adjoin K (Set.range (Hecke.σ K q qi m)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top K q qi m]; trivial
  have h2 : φ x ∈ (Algebra.adjoin K (Set.range (Hecke.σ K q qi m))).map φ :=
    Subalgebra.mem_map.mpr ⟨x, hx, rfl⟩
  rw [AlgHom.map_adjoin] at h2
  refine Algebra.adjoin_le ?_ h2
  rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
  exact h i

/-! ## Total weight on `V^{⊗N}` -/

section Weight

variable {N : ℕ} {R : Type*} [CommRing R]

/-- The total weight of a basis vector: the number of sites in state `1`. -/
def cnt (a : Fin N → Fin 2) : ℕ := ∑ s, ((a s : Fin 2) : ℕ)

theorem cnt_le (a : Fin N → Fin 2) : cnt a ≤ N := by
  unfold cnt
  calc ∑ s, ((a s : Fin 2) : ℕ) ≤ ∑ _s : Fin N, 1 :=
        Finset.sum_le_sum fun s _ => Nat.lt_succ_iff.mp (a s).isLt
    _ = N := by simp

theorem cnt_comp_perm (a : Fin N → Fin 2) (σ : Equiv.Perm (Fin N)) : cnt (a ∘ σ) = cnt a :=
  Equiv.sum_comp σ (fun s => ((a s : Fin 2) : ℕ))

theorem cnt_eq_of_embedPair_ne_zero {q qi : R} {i j : Fin N} (hij : i ≠ j)
    {a b : Fin N → Fin 2} (h : embedPair i j (rCheck q qi) a b ≠ 0) : cnt a = cnt b := by
  classical
  rw [embedPair_apply] at h
  by_cases hab : ∀ k, k ≠ i → k ≠ j → a k = b k
  · rw [if_pos hab] at h
    have hne : ((a i, a j) : Fin 2 × Fin 2) = (b i, b j) ∨
        ((a i, a j) : Fin 2 × Fin 2) = ((b i, b j).2, (b i, b j).1) := by
      by_contra hc
      push_neg at hc
      exact h (by rw [rCheck_apply, if_neg hc.1, if_neg hc.2])
    have hpair : ((a i : Fin 2) : ℕ) + ((a j : Fin 2) : ℕ) =
        ((b i : Fin 2) : ℕ) + ((b j : Fin 2) : ℕ) := by
      rcases hne with e | e
      · simp only [Prod.ext_iff] at e; rw [e.1, e.2]
      · simp only [Prod.ext_iff] at e; rw [e.1, e.2, add_comm]
    unfold cnt
    rw [← Finset.sum_add_sum_compl {i, j} (fun s => ((a s : Fin 2) : ℕ)),
      ← Finset.sum_add_sum_compl {i, j} (fun s => ((b s : Fin 2) : ℕ)),
      Finset.sum_pair hij, Finset.sum_pair hij, hpair]
    congr 1
    refine Finset.sum_congr rfl fun s hs => ?_
    simp only [Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton, not_or] at hs
    rw [hab s hs.1 hs.2]
  · rw [if_neg hab] at h; exact absurd rfl h

/-- `X` preserves total weight: its entries vanish between basis vectors of different weight. -/
def WP (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) : Prop :=
  ∀ a b, cnt a ≠ cnt b → X a b = 0

/-- The weight-preserving matrices form a subalgebra. -/
def wpSub (N : ℕ) : Subalgebra R (Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) where
  carrier := {X | WP X}
  mul_mem' := by
    intro X Y hX hY a b hab
    rw [Matrix.mul_apply]
    refine Finset.sum_eq_zero fun c _ => ?_
    by_cases hac : cnt a = cnt c
    · rw [hY c b (hac ▸ hab), mul_zero]
    · rw [hX a c hac, zero_mul]
  add_mem' := by
    intro X Y hX hY a b hab
    rw [Matrix.add_apply, hX a b hab, hY a b hab, add_zero]
  algebraMap_mem' := by
    intro r a b hab
    have hne : a ≠ b := fun h => hab (by rw [h])
    show (algebraMap R (Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) r) a b = 0
    rw [Algebra.algebraMap_eq_smul_one, Matrix.smul_apply, Matrix.one_apply_ne hne, smul_zero]

/-- The projector onto the weight-`k` subspace `V_k`. -/
def wproj (N k : ℕ) : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R :=
  Matrix.diagonal fun a => if cnt a = k then 1 else 0

theorem commute_wproj_of_WP {X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R} (hX : WP X) (k : ℕ) :
    Commute (wproj N k) X := by
  show wproj N k * X = X * wproj N k
  ext a b
  rw [wproj, Matrix.diagonal_mul, Matrix.mul_diagonal]
  by_cases hab : cnt a = cnt b
  · rw [hab]; ring
  · rw [hX a b hab]; ring

theorem WP_of_commute_wproj {X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R}
    (h : ∀ k, Commute (wproj N k) X) : WP X := by
  intro a b hab
  have e := congrFun (congrFun (h (cnt a)).eq a) b
  rw [wproj, Matrix.diagonal_mul, Matrix.mul_diagonal, if_pos rfl, if_neg (Ne.symm hab)] at e
  simpa using e

theorem WP_permRep (σ : Equiv.Perm (Fin N)) : WP (permRep σ : Matrix _ _ R) := by
  intro a b hab
  rw [permRep_apply, if_neg]
  rintro rfl
  exact hab (cnt_comp_perm a σ).symm

theorem WP_strandBraid {m : ℕ} (q qi : R) (j : Fin m) :
    WP (strandBraid q qi j) := by
  intro a b hab
  by_contra h
  exact hab (cnt_eq_of_embedPair_ne_zero (by simp [Fin.ext_iff]) h)

end Weight

/-! ## Restriction to a weight space -/

section Restrict

variable {N : ℕ} (k : ℕ) {R : Type*} [CommRing R]

/-- The weight-`k` basis vectors. -/
abbrev Wt (N k : ℕ) := {a : Fin N → Fin 2 // cnt a = k}

/-- Restriction of a matrix to `V_k`. -/
def res (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) : Matrix (Wt N k) (Wt N k) R :=
  X.submatrix Subtype.val Subtype.val

theorem res_mul {X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R} (hX : WP X)
    (Y : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) : res k (X * Y) = res k X * res k Y := by
  ext a b
  simp only [res, Matrix.submatrix_apply, Matrix.mul_apply]
  rw [← Finset.sum_filter_of_ne (p := fun c => cnt c = k)]
  · exact Finset.sum_subtype _ (fun c => by simp) (fun c => X a.1 c * Y c b.1)
  · intro c _ hc
    by_contra hck
    exact hc (by rw [hX a.1 c (by rw [a.2]; exact Ne.symm hck), zero_mul])

/-- The restriction to `V_k` of a weight-preserving representation. -/
noncomputable def resHom {B : Type*} [Ring B] [Algebra R B]
    (φ : B →ₐ[R] Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) (h : ∀ x, WP (φ x)) :
    B →ₐ[R] Matrix (Wt N k) (Wt N k) R where
  toFun x := res k (φ x)
  map_one' := by
    ext a b
    simp [res, Matrix.one_apply, Subtype.ext_iff]
  map_mul' x y := by rw [map_mul, res_mul k (h x)]
  map_zero' := by ext a b; simp [res]
  map_add' x y := by ext a b; simp [res]
  commutes' r := by
    ext a b
    simp [res, Algebra.algebraMap_eq_smul_one, Matrix.one_apply, Subtype.ext_iff]

@[simp] theorem resHom_apply {B : Type*} [Ring B] [Algebra R B]
    (φ : B →ₐ[R] Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) (h : ∀ x, WP (φ x)) (x : B) :
    resHom k φ h x = res k (φ x) := rfl

/-- **Weighted traces split over weight spaces.** -/
theorem trace_diag_mul (f : ℕ → R) (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) :
    (Matrix.diagonal (fun a => f (cnt a)) * X).trace =
      ∑ k ∈ Finset.range (N + 1), f k * (res k X).trace := by
  simp only [Matrix.trace, Matrix.diag, Matrix.diagonal_mul]
  rw [← Finset.sum_fiberwise_of_maps_to (g := cnt) (t := Finset.range (N + 1))
    (fun a _ => Finset.mem_range.mpr (Nat.lt_succ_of_le (cnt_le a)))]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Finset.mul_sum]
  simp only [res, Matrix.submatrix_apply]
  rw [← Finset.sum_subtype (Finset.univ.filter fun a => cnt a = k) (fun a => by simp)
    (fun a => f k * X a a)]
  refine Finset.sum_congr rfl fun a ha => ?_
  rw [(Finset.mem_filter.mp ha).2]

end Restrict

theorem trace_eq_of_conj {R : Type*} [CommRing R] {M : Type*} [Fintype M] [DecidableEq M]
    {A B : Matrix M M R} (U : (Matrix M M R)ˣ) (h : (U : Matrix M M R) * A = B * U) :
    A.trace = B.trace := by
  have hB : B = (U : Matrix M M R) * A * ((U⁻¹ : (Matrix M M R)ˣ) : Matrix M M R) := by
    rw [h, mul_assoc, Units.mul_inv, mul_one]
  rw [hB, Matrix.trace_mul_comm, ← mul_assoc, Units.inv_mul, one_mul]

/-! ## Matching the mass identity of `MassTraceMarkov` -/

/-- The site weight `K^{⊗N}`, `K = diag(w₀, w₁)`, acts by `w₀^{N−k} w₁^k` on `V_k`. -/
theorem prod_weight_eq {R : Type*} [CommRing R] (w : Fin 2 → R) :
    ∀ {N : ℕ} (a : Fin N → Fin 2), ∏ s, w (a s) = w 0 ^ (N - cnt a) * w 1 ^ cnt a
  | 0, a => by simp [cnt]
  | N + 1, a => by
      have hc : cnt a = ((a 0 : Fin 2) : ℕ) + cnt (fun s : Fin N => a s.succ) := by
        simp only [cnt, Fin.sum_univ_succ]
      have hle := cnt_le (fun s : Fin N => a s.succ)
      rw [Fin.prod_univ_succ, prod_weight_eq w (fun s : Fin N => a s.succ), hc]
      rcases (by decide : ∀ x : Fin 2, x = 0 ∨ x = 1) (a 0) with h | h
      · rw [h]
        simp only [Fin.val_zero, zero_add]
        rw [show N + 1 - cnt (fun s : Fin N => a s.succ) = (N - cnt (fun s : Fin N => a s.succ)) + 1
          by omega, pow_succ]
        ring
      · rw [h]
        simp only [Fin.val_one]
        rw [show N + 1 - (1 + cnt (fun s : Fin N => a s.succ)) =
          N - cnt (fun s : Fin N => a s.succ) by omega, pow_add, pow_one]
        ring

theorem siteWeight_eq_diag_cnt {R : Type*} [CommRing R] {N : ℕ} (w : Fin 2 → R) :
    (QOU.IwahoriHecke.QuantumTrace.siteWeight w : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) =
      Matrix.diagonal (fun a => (fun k => w 0 ^ (N - k) * w 1 ^ k) (cnt a)) := by
  unfold QOU.IwahoriHecke.QuantumTrace.siteWeight
  congr 1
  funext a
  exact prod_weight_eq w a

end QOU.Mass.KohnoWeighted
