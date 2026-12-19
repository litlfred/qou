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
open QOU.SchurWeyl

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

/-! ### Operators on `V^{⊗N}` -/

/-- `V^{⊗N}` with `V = R²`, as functions on the basis labels `a : Fin N → Fin 2`. -/
abbrev Vt (R : Type*) (N : ℕ) := (Fin N → Fin 2) → R

/-- The projector onto the weight-`k` subspace `V_k`: keep the coordinates of weight `k`. -/
def wproj (N k : ℕ) : Module.End R (Vt R N) :=
  LinearMap.pi fun a => if cnt a = k then LinearMap.proj a else 0

/-- The weight-diagonal operator acting by `f k` on `V_k`. -/
def wdiag (f : ℕ → R) : Module.End R (Vt R N) :=
  LinearMap.pi fun a => f (cnt a) • LinearMap.proj a

@[simp] theorem wproj_apply (k : ℕ) (v : Vt R N) (a : Fin N → Fin 2) :
    wproj N k v a = if cnt a = k then v a else 0 := by
  unfold wproj; split_ifs <;> simp_all

@[simp] theorem wdiag_apply (f : ℕ → R) (v : Vt R N) (a : Fin N → Fin 2) :
    wdiag f v a = f (cnt a) * v a := by
  simp [wdiag]

/-- `X` preserves total weight: it commutes with every weight projector. -/
def WP (X : Module.End R (Vt R N)) : Prop :=
  ∀ k, Commute (wproj N k) X

/-- The weight-preserving operators form a subalgebra: the centraliser of the weight
projectors. -/
def wpSub (N : ℕ) : Subalgebra R (Module.End R (Vt R N)) where
  carrier := {X | WP X}
  mul_mem' := fun hX hY k => (hX k).mul_right (hY k)
  add_mem' := fun hX hY k => (hX k).add_right (hY k)
  algebraMap_mem' := fun r k => Algebra.commute_algebraMap_right r (wproj N k)

theorem commute_wproj_of_WP {X : Module.End R (Vt R N)} (hX : WP X) (k : ℕ) :
    Commute (wproj N k) X :=
  hX k

theorem WP_of_commute_wproj {X : Module.End R (Vt R N)} (h : ∀ k, Commute (wproj N k) X) :
    WP X :=
  h

/-- A weight-diagonal operator is a combination of the weight projectors. -/
theorem wdiag_eq_sum (f : ℕ → R) :
    wdiag (N := N) f = ∑ k ∈ Finset.range (N + 1), f k • wproj N k := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [wdiag_apply, FunLike.coe_sum, LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply,
    wproj_apply, Pi.smul_apply, smul_eq_mul, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq (Finset.range (N + 1)) (cnt a) (fun k => f k * v a),
    if_pos (Finset.mem_range.mpr (Nat.lt_succ_of_le (cnt_le a)))]

/-- The weight-diagonal operators are weight-preserving. -/
theorem WP_wdiag (f : ℕ → R) : WP (wdiag (N := N) f) := by
  intro k
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [Module.End.mul_apply, wproj_apply, wdiag_apply]
  split_ifs <;> simp

/-- A weight-preserving operator commutes with every weight-diagonal operator. -/
theorem commute_wdiag_of_WP {X : Module.End R (Vt R N)} (hX : WP X) (f : ℕ → R) :
    Commute (wdiag f) X := by
  rw [wdiag_eq_sum]
  exact Commute.sum_left _ _ _ fun k _ => (hX k).smul_left (f k)

end Weight

/-! ## Restriction to a weight space -/

section Restrict

variable {N : ℕ} (k : ℕ) {R : Type*} [CommRing R]

/-- The weight-`k` basis vectors. -/
abbrev Wt (N k : ℕ) := {a : Fin N → Fin 2 // cnt a = k}

/-- The inclusion `V_k → V^{⊗N}`, extending by zero off weight `k`. -/
def incl : (Wt N k → R) →ₗ[R] Vt R N :=
  LinearMap.pi fun a => if h : cnt a = k then LinearMap.proj (⟨a, h⟩ : Wt N k) else 0

/-- The coordinate projection `V^{⊗N} → V_k`. -/
def restr : Vt R N →ₗ[R] (Wt N k → R) :=
  LinearMap.pi fun b => LinearMap.proj (b : Wt N k).1

@[simp] theorem incl_apply (v : Wt N k → R) (a : Fin N → Fin 2) :
    incl k v a = if h : cnt a = k then v ⟨a, h⟩ else 0 := by
  unfold incl; split_ifs <;> simp_all

@[simp] theorem restr_apply (v : Vt R N) (b : Wt N k) : restr k v b = v b.1 := rfl

theorem restr_comp_incl : restr (R := R) (N := N) k ∘ₗ incl k = LinearMap.id := by
  refine LinearMap.ext fun v => funext fun b => ?_
  simp [b.2]

theorem incl_comp_restr : incl (R := R) (N := N) k ∘ₗ restr k = wproj N k := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [LinearMap.comp_apply, incl_apply, restr_apply, wproj_apply]
  split_ifs <;> rfl

theorem restr_comp_wproj : restr (R := R) (N := N) k ∘ₗ wproj N k = restr k := by
  rw [← incl_comp_restr, ← LinearMap.comp_assoc, restr_comp_incl, LinearMap.id_comp]

theorem restr_comp_incl_of_ne {j : ℕ} (h : j ≠ k) :
    restr (R := R) (N := N) k ∘ₗ incl j = 0 := by
  refine LinearMap.ext fun v => funext fun b => ?_
  simp [b.2, Ne.symm h]

theorem wproj_comp_incl : wproj (R := R) N k ∘ₗ incl k = incl k := by
  rw [← incl_comp_restr, LinearMap.comp_assoc, restr_comp_incl, LinearMap.comp_id]

theorem wproj_comp_incl_of_ne {j : ℕ} (h : j ≠ k) : wproj (R := R) N j ∘ₗ incl k = 0 := by
  rw [← incl_comp_restr, LinearMap.comp_assoc, restr_comp_incl_of_ne j (Ne.symm h),
    LinearMap.comp_zero]

theorem restr_comp_wproj_of_ne {j : ℕ} (h : j ≠ k) : restr (R := R) (N := N) k ∘ₗ wproj N j = 0 := by
  rw [← incl_comp_restr, ← LinearMap.comp_assoc, restr_comp_incl_of_ne k h, LinearMap.zero_comp]

/-- The weight projectors sum to the identity. -/
theorem sum_wproj : ∑ k ∈ Finset.range (N + 1), wproj (R := R) N k = 1 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [FunLike.coe_sum, LinearMap.sum_apply, Finset.sum_apply, wproj_apply, Module.End.one_apply]
  rw [Finset.sum_ite_eq (Finset.range (N + 1)) (cnt a),
    if_pos (Finset.mem_range.mpr (Nat.lt_succ_of_le (cnt_le a)))]

/-- A weight space of weight above `N` is zero. -/
theorem isEmpty_Wt {k : ℕ} (hk : k ∉ Finset.range (N + 1)) : IsEmpty (Wt N k) :=
  ⟨fun b => hk (Finset.mem_range.mpr (Nat.lt_succ_of_le (b.2 ▸ cnt_le b.1)))⟩

/-- Restriction of an operator to `V_k` (the compression `restr ∘ X ∘ incl`). -/
def res (X : Module.End R (Vt R N)) : Module.End R (Wt N k → R) :=
  restr k ∘ₗ X ∘ₗ incl k

theorem res_mul {X : Module.End R (Vt R N)} (hX : WP X) (Y : Module.End R (Vt R N)) :
    res k (X * Y) = res k X * res k Y := by
  have h2 : X ∘ₗ wproj N k = wproj N k ∘ₗ X := ((hX k).eq).symm
  symm
  calc res k X * res k Y = restr k ∘ₗ (X ∘ₗ (incl k ∘ₗ restr k)) ∘ₗ Y ∘ₗ incl k := by
        simp only [res, Module.End.mul_eq_comp, LinearMap.comp_assoc]
    _ = (restr k ∘ₗ wproj N k) ∘ₗ X ∘ₗ Y ∘ₗ incl k := by
        rw [incl_comp_restr, h2]; simp only [LinearMap.comp_assoc]
    _ = res k (X * Y) := by
        rw [restr_comp_wproj]; simp only [res, Module.End.mul_eq_comp, LinearMap.comp_assoc]

/-- On a weight-preserving operator, `p_k X` is the block `incl ∘ res_k X ∘ restr`. -/
theorem wproj_mul_of_WP {X : Module.End R (Vt R N)} (hX : WP X) :
    wproj N k * X = incl k ∘ₗ res k X ∘ₗ restr k := by
  have h2 : X ∘ₗ wproj N k = wproj N k ∘ₗ X := ((hX k).eq).symm
  rw [res, Module.End.mul_eq_comp, ← incl_comp_restr]
  simp only [LinearMap.comp_assoc]
  rw [incl_comp_restr, h2, ← LinearMap.comp_assoc X (wproj N k) (restr k), restr_comp_wproj]

/-- The restriction to `V_k` of a weight-preserving representation. -/
def resHom {B : Type*} [Ring B] [Algebra R B]
    (φ : B →ₐ[R] Module.End R (Vt R N)) (h : ∀ x, WP (φ x)) :
    B →ₐ[R] Module.End R (Wt N k → R) where
  toFun x := res k (φ x)
  map_one' := by
    rw [map_one, res, Module.End.one_eq_id, LinearMap.id_comp, restr_comp_incl]; rfl
  map_mul' x y := by rw [map_mul, res_mul k (h x)]
  map_zero' := by simp [res]
  map_add' x y := by simp [res, LinearMap.add_comp, LinearMap.comp_add]
  commutes' r := by
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, res,
      LinearMap.smul_comp, LinearMap.comp_smul, Module.End.one_eq_id, LinearMap.id_comp,
      restr_comp_incl]
    rfl

@[simp] theorem resHom_apply {B : Type*} [Ring B] [Algebra R B]
    (φ : B →ₐ[R] Module.End R (Vt R N)) (h : ∀ x, WP (φ x)) (x : B) :
    resHom k φ h x = res k (φ x) := rfl

/-- The trace of `p_k X` is the trace of the restriction of `X` to `V_k`. -/
theorem trace_wproj_mul (X : Module.End R (Vt R N)) :
    LinearMap.trace R _ (wproj N k * X) = LinearMap.trace R _ (res k X) := by
  rw [Module.End.mul_eq_comp, ← incl_comp_restr, LinearMap.comp_assoc,
    LinearMap.trace_comp_comm', res, LinearMap.comp_assoc]

/-- **Weighted traces split over weight spaces.** -/
theorem trace_diag_mul (f : ℕ → R) (X : Module.End R (Vt R N)) :
    LinearMap.trace R _ (wdiag f * X) =
      ∑ k ∈ Finset.range (N + 1), f k * LinearMap.trace R _ (res k X) := by
  rw [wdiag_eq_sum, Finset.sum_mul, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [smul_mul_assoc, LinearMap.map_smul, trace_wproj_mul, smul_eq_mul]

end Restrict

/-- **Conjugate operators have the same trace**, on any free module of finite rank. -/
theorem trace_eq_of_conj {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]
    [Module.Free R M] [Module.Finite R M] {A B : Module.End R M} (U : (Module.End R M)ˣ)
    (h : (U : Module.End R M) * A = B * U) :
    LinearMap.trace R M A = LinearMap.trace R M B := by
  have hB : B = (U : Module.End R M) * A * ((U⁻¹ : (Module.End R M)ˣ) : Module.End R M) := by
    rw [h, mul_assoc, Units.mul_inv, mul_one]
  rw [hB, LinearMap.trace_mul_comm, ← mul_assoc, Units.inv_mul, one_mul]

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

/-! ## Coordinate bridge

The generators (`permRep`, `strandBraid`, the site weight `siteWeight`) and the KZ and Jimbo
representations upstream are defined by their entries on the basis `a ↦ Pi.single a 1`. `toEnd`
reads such an entry table as an operator. These are the only coordinate statements of the file
(case 3 of `skills/local/matrix-to-end.md`).
-/

section Bridge

variable {N : ℕ} {R : Type*} [CommRing R]

/-- An entry table on the basis of `V^{⊗N}`, read as an operator. -/
abbrev toEnd : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R ≃ₐ[R] Module.End R (Vt R N) :=
  Matrix.toLinAlgEquiv'

theorem trace_toEnd (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) :
    LinearMap.trace R (Vt R N) (toEnd X) = X.trace :=
  Matrix.trace_toLin'_eq X

theorem trace_toEnd_mul (A B : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) :
    LinearMap.trace R (Vt R N) (toEnd A * toEnd B) = (A * B).trace := by
  rw [← map_mul, trace_toEnd]

/-- An entry table vanishing between basis vectors of different weight is weight-preserving. -/
theorem WP_toEnd_of_entries {X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R}
    (hX : ∀ a b, cnt a ≠ cnt b → X a b = 0) : WP (toEnd X) := by
  intro k
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [Module.End.mul_apply, wproj_apply, toEnd, Matrix.toLinAlgEquiv'_apply,
    Matrix.mulVec, dotProduct]
  split_ifs with ha
  · refine Finset.sum_congr rfl fun b _ => ?_
    split_ifs with hb
    · rfl
    · rw [hX a b (by rw [ha]; exact Ne.symm hb), zero_mul, zero_mul]
  · refine (Finset.sum_eq_zero fun b _ => ?_).symm
    split_ifs with hb
    · rw [hX a b (by rw [hb]; exact ha), zero_mul]
    · rw [mul_zero]

theorem WP_permRep (σ : Equiv.Perm (Fin N)) : WP (toEnd (permRep (R := R) σ)) := by
  refine WP_toEnd_of_entries fun a b hab => ?_
  rw [permRep_apply, if_neg]
  rintro rfl
  exact hab (cnt_comp_perm a σ).symm

theorem WP_strandBraid {m : ℕ} (q qi : R) (j : Fin m) :
    WP (toEnd (strandBraid q qi j)) := by
  refine WP_toEnd_of_entries fun a b hab => ?_
  by_contra h
  exact hab (cnt_eq_of_embedPair_ne_zero (by simp [Fin.ext_iff]) h)

/-- The site weight `K^{⊗N}` is the weight-diagonal operator `w₀^{N−k} w₁^k` on `V_k`. -/
theorem siteWeight_eq_diag_cnt (w : Fin 2 → R) :
    toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight (n := N) w) =
      wdiag (fun k => w 0 ^ (N - k) * w 1 ^ k) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [wdiag_apply, ← prod_weight_eq w a]
  simp [toEnd, Matrix.toLinAlgEquiv'_apply, QOU.IwahoriHecke.QuantumTrace.siteWeight,
    Matrix.mulVec_diagonal]

end Bridge

end QOU.Mass.KohnoWeighted
