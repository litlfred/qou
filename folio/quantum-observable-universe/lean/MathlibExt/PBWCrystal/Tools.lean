import MathlibExt.PBWCrystal.Kashiwara

/-!
# Tools for a PBW basis of `U_q^-` read in coordinates

* `UqMinus.top_of_stable`: a subspace of `U_q^-` that contains `1` and is stable under left multiplication
  by every `F_i` is everything.
* `Coords B co`: the family `B` spans, and the linear map `co : U → (ι → K)` sends `B c` to the
  delta function at `c`. Then `B` is a basis with coordinate map `co`, and `Coords.lead` reads a leading term
  from coordinates.
* `ePart`: Kashiwara's `e'_i`, from the algebra map `F_j ↦ (χ_{ij} F_j, δ_{ij}; 0, F_j)` to operators on `U × U`.
* `exists_fPart`: Kashiwara's `f̃_i` exists when `U` has a basis `F_i^{(n)} D_m` with `e'_i(D_m) = 0`.
-/

namespace QuantumWeight

open Submodule

namespace UqMinus

variable {I : Type*} (C : SymmCartan I) {K : Type*} [CommRing K] (q : Kˣ)

theorem top_of_stable (L : Submodule K (UqMinus C q)) (h1 : 1 ∈ L)
    (hF : ∀ i, ∀ x ∈ L, F C q i * x ∈ L) : L = ⊤ := by
  have key : ∀ u : UqMinus C q, ∀ s ∈ L, u * s ∈ L := by
    intro u
    obtain ⟨w, rfl⟩ := RingQuot.mkAlgHom_surjective K (Rel C q) u
    induction w using FreeAlgebra.induction with
    | grade0 r => intro s hs; rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, smul_mul_assoc,
        one_mul]; exact L.smul_mem r hs
    | grade1 i => exact hF i
    | mul a b ha hb => intro s hs; rw [map_mul, mul_assoc]; exact ha _ (hb s hs)
    | add a b ha hb => intro s hs; rw [map_add, add_mul]; exact L.add_mem (ha s hs) (hb s hs)
  exact eq_top_iff.2 fun u _ => by simpa using key u 1 h1

/-- Linear maps that agree at `1` and commute with left multiplication by every `F_i` in the same way
agree. -/
theorem linear_ext {V : Type*} [AddCommGroup V] [Module K V] {f g : UqMinus C q →ₗ[K] V}
    (h1 : f 1 = g 1) (hF : ∀ i x, f x = g x → f (F C q i * x) = g (F C q i * x)) : f = g := by
  have : LinearMap.eqLocus f g = ⊤ := top_of_stable C q _ h1 fun i x hx => hF i x hx
  exact LinearMap.ext fun x => (this ▸ mem_top : x ∈ LinearMap.eqLocus f g)

end UqMinus

namespace PBWCrystal

open UqMinus UqSl2Mod

variable {K : Type*} [CommRing K]

/-! ### Coordinates -/

section Coords

variable {U : Type*} [AddCommGroup U] [Module K U] {ι : Type*} [DecidableEq ι]

/-- `B` spans, and `co` sends `B c` to the delta function at `c`. -/
structure Coords (B : ι → U) (co : U →ₗ[K] ι → K) : Prop where
  co_B : ∀ c, co (B c) = Pi.single c 1
  spans : span K (Set.range B) = ⊤

namespace Coords

variable {B : ι → U} {co : U →ₗ[K] ι → K} (h : Coords B co)
include h

theorem linearIndependent : LinearIndependent K B := by
  refine LinearIndependent.of_comp co ?_
  have : (co ∘ B) = fun c => (Pi.single c 1 : ι → K) := funext h.co_B
  rw [this]
  exact Pi.linearIndependent_single_one ι K

theorem exists_eq (x : U) : ∃ s : Finset ι, (∀ c ∉ s, co x c = 0) ∧ x = ∑ c ∈ s, co x c • B c := by
  have hx : x ∈ span K (Set.range B) := h.spans ▸ mem_top
  rw [← Finsupp.range_linearCombination] at hx
  obtain ⟨f, rfl⟩ := hx
  have : co (Finsupp.linearCombination K B f) = f := by
    rw [Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
    funext c
    simp only [map_smul, h.co_B, Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul,
      mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finsupp.mem_support_iff]
    split_ifs with h0
    · rfl
    · exact (Finsupp.notMem_support_iff.1 h0).symm
  refine ⟨f.support, fun c hc => ?_, ?_⟩
  · rw [this]; exact Finsupp.notMem_support_iff.1 hc
  · rw [this]; rfl

theorem injective : Function.Injective co := by
  refine (injective_iff_map_eq_zero co).2 fun x hx => ?_
  obtain ⟨s, -, h1⟩ := h.exists_eq x
  rw [h1]; simp [hx]

/-- The basis. -/
noncomputable def basis : Module.Basis ι K U := Module.Basis.mk h.linearIndependent h.spans.ge

@[simp] theorem basis_apply (c : ι) : h.basis c = B c := by simp [basis]

/-- **A leading term, read from coordinates**: the coordinate at `c` is `≡ 1`, all others are `≡ 0`
modulo `qS`, and they vanish off the weight of `c`. -/
theorem lead {S : Subring K} {q : Kˣ} {W : Type*} {wt : ι → W} {x : U} {c : ι}
    (h1 : ∀ d, ∃ s ∈ S, co x d = (if d = c then 1 else 0) + (q : K) * s)
    (h2 : ∀ d, wt d ≠ wt c → co x d = 0) : Lead S q B wt x c := by
  obtain ⟨s, h0, hx⟩ := h.exists_eq x
  choose r hr hr' using h1
  have hz : ∀ d, wt d ≠ wt c → r d = 0 := by
    intro d hd
    have h3 := hr' d
    rw [h2 d hd, if_neg (fun e => hd (congrArg wt e)), zero_add] at h3
    have : ((q⁻¹ : Kˣ) : K) * ((q : K) * r d) = 0 := by rw [← h3, mul_zero]
    simpa using this
  refine ⟨∑ d ∈ insert c s, r d • B d, ?_, ?_⟩
  · refine sum_mem fun d _ => ?_
    by_cases hd : wt d = wt c
    · exact smul_mem' _ (hr d) (hd ▸ B_mem_Lh S B wt d)
    · rw [hz d hd, zero_smul]; exact zero_mem _
  · have h3 : x = ∑ d ∈ insert c s, co x d • B d := by
      conv_lhs => rw [hx]
      refine Finset.sum_subset (Finset.subset_insert _ _) fun d _ hd => ?_
      rw [h0 d hd, zero_smul]
    conv_lhs => rw [h3]
    simp only [hr', add_smul, Finset.sum_add_distrib, Finset.smul_sum, smul_smul]
    congr 1
    simp [ite_smul]

end Coords

end Coords

/-! ### Kashiwara's `e'_i` -/

section ePart

variable {I : Type*} [DecidableEq I] (C : SymmCartan I) (q : Kˣ)

/-- `q^{−(α_i, α_j)}`. -/
def chi (i j : I) : K := ((q ^ (-((C.d i : ℤ) * C.A i j)) : Kˣ) : K)

variable {U : Type*} [Ring U] [Algebra K U]

/-- The operator `(a, b) ↦ (χ x a + δ b, x b)` on `U × U`. -/
def bos (χ δ : K) (x : U) : Module.End K (U × U) :=
  LinearMap.prod (χ • (LinearMap.mulLeft K x ∘ₗ LinearMap.fst K U U) + δ • LinearMap.snd K U U)
    (LinearMap.mulLeft K x ∘ₗ LinearMap.snd K U U)

@[simp] theorem bos_apply (χ δ : K) (x : U) (p : U × U) :
    bos χ δ x p = (χ • (x * p.1) + δ • p.2, x * p.2) := rfl

variable {i : I}
  (hs : ∀ j k, j ≠ k → serreElt C q j k (bos (chi C q i j) (if i = j then 1 else 0) (F C q j))
    (bos (chi C q i k) (if i = k then 1 else 0) (F C q k)) = 0)

/-- Kashiwara's `e'_i`. -/
noncomputable def ePart : UqMinus C q →ₗ[K] UqMinus C q :=
  LinearMap.fst K _ _ ∘ₗ LinearMap.applyₗ (0, 1) ∘ₗ
    (UqMinus.lift C q (fun j => bos (chi C q i j) (if i = j then 1 else 0) (F C q j)) hs).toLinearMap

theorem ePart_one : ePart C q hs 1 = 0 := by simp [ePart]

theorem ePart_F_mul (j : I) (x : UqMinus C q) :
    ePart C q hs (F C q j * x) = (if i = j then x else 0) + chi C q i j • (F C q j * ePart C q hs x) := by
  have key : (LinearMap.snd K _ _ ∘ₗ LinearMap.applyₗ (0, 1) ∘ₗ (UqMinus.lift C q
      (fun j => bos (chi C q i j) (if i = j then 1 else 0) (F C q j)) hs).toLinearMap) =
      LinearMap.id := by
    refine linear_ext C q (by simp) fun k y hy => ?_
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.applyₗ_apply_apply,
      LinearMap.snd_apply, LinearMap.id_apply] at hy ⊢
    rw [map_mul, lift_F, Module.End.mul_apply, bos_apply, hy]
  have hx := LinearMap.congr_fun key x
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.applyₗ_apply_apply,
    LinearMap.snd_apply, LinearMap.id_apply] at hx
  simp only [ePart, LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.applyₗ_apply_apply,
    LinearMap.fst_apply]
  rw [map_mul, lift_F, Module.End.mul_apply, bos_apply, hx]
  dsimp only
  rw [add_comm]
  congr 1
  split_ifs <;> simp

end ePart

/-! ### Kashiwara's `f̃_i` -/

section fPart

variable {U : Type*} [Ring U] [Algebra K U]

/-- If `e(y x) = λ y e(x)` for all `x`, the same holds for divided powers of `y`, with `λⁿ`. -/
theorem e_dp_mul {q : Kˣ} {e : U →ₗ[K] U} {y : U} {l : K} (h : ∀ x, e (y * x) = l • (y * e x)) (n : ℕ)
    (x : U) : e (dp q y n * x) = l ^ n • (dp q y n * e x) := by
  have : ∀ n x, e (y ^ n * x) = l ^ n • (y ^ n * e x) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro x
      rw [pow_succ, mul_assoc, ih, h, mul_smul_comm, smul_smul, ← mul_assoc, pow_succ]
  rw [dp, smul_mul_assoc, map_smul, this, smul_mul_assoc, smul_comm]

variable {p : Kˣ} (hu : ∀ n, IsUnit (qInt p (n + 1))) {e : U →ₗ[K] U} {y : U}
  (he : ∀ x, e (y * x) = x + ((p⁻¹ : Kˣ) : K) ^ 2 • (y * e x))
include hu he

theorem e_dp_self {u : U} (h0 : e u = 0) (n : ℕ) :
    e (dp p y (n + 1) * u) = ((p⁻¹ : Kˣ) : K) ^ n • (dp p y n * u) := by
  have key : ∀ n, e (dp p y n * u) = (((p⁻¹ : Kˣ) : K) ^ n * (p : K)) • (dpp p y n * u) := by
    intro n
    induction n with
    | zero => simp [h0]
    | succ n ih =>
      apply (hu n).smul_left_cancel.1
      rw [← map_smul, ← smul_mul_assoc, qInt_smul_dp hu, mul_assoc, he, ih, mul_smul_comm,
        ← mul_assoc, ← qInt_smul_dpp hu, dpp_succ, smul_mul_assoc, smul_smul, smul_smul, smul_smul,
        qInt_succ' p n]
      have hp : (p : K) * ((p⁻¹ : Kˣ) : K) = 1 := by simp
      have hpn : (p : K) ^ n * ((p⁻¹ : Kˣ) : K) ^ n = 1 := by rw [← mul_pow, hp, one_pow]
      have e1 := qInt_succ p n
      rw [qInt_succ' p n] at e1
      have : (1 + ((p⁻¹ : Kˣ) : K) ^ 2 * (((p⁻¹ : Kˣ) : K) ^ n * (p : K)) * qInt p n) =
          (((p⁻¹ : Kˣ) : K) ^ n + (p : K) * qInt p n) * (((p⁻¹ : Kˣ) : K) ^ (n + 1) * (p : K)) := by
        rw [e1]
        linear_combination (-hpn) - (p : K) ^ n * ((p⁻¹ : Kˣ) : K) ^ n * hp
      rw [← this]; module
  rw [key (n + 1), dpp_succ]
  congr 1
  have hp : (p : K) * ((p⁻¹ : Kˣ) : K) = 1 := by simp
  linear_combination ((p⁻¹ : Kˣ) : K) ^ n * hp

/-- **Existence of `f̃`.** Suppose `U` has a basis `D (n, m) = y^{(n)} D (0, m)` with `e (D (0, m)) = 0`.
Then there is a linear `f̃` with `f̃(y^{(n)} u) = y^{(n+1)} u` whenever `e u = 0`. -/
theorem exists_fPart {κ : Type*} [DecidableEq κ] (b : Module.Basis (ℕ × κ) K U)
    (hD : ∀ n m, b (n, m) = dp p y n * b (0, m)) (h0 : ∀ m, e (b (0, m)) = 0) :
    ∃ f : U →ₗ[K] U, ∀ n u, e u = 0 → f (dp p y n * u) = dp p y (n + 1) * u := by
  refine ⟨b.constr K fun c => b (c.1 + 1, c.2), fun n u hu0 => ?_⟩
  have hker : ∀ n m, b.repr u (n + 1, m) = 0 := by
    intro n m
    have h1 : e u = ∑ c ∈ (b.repr u).support, b.repr u c • e (b c) := by
      conv_lhs => rw [← b.linearCombination_repr u, Finsupp.linearCombination_apply, Finsupp.sum,
        map_sum]
      simp only [map_smul]
    have h2 : ∀ c : ℕ × κ, b.repr (e (b c)) (n, m)
        = if c = (n + 1, m) then ((p⁻¹ : Kˣ) : K) ^ n else 0 := by
      rintro ⟨k, m'⟩
      cases k with
      | zero => rw [h0]; simp
      | succ k =>
        rw [hD, e_dp_self hu he (h0 m'), ← hD, map_smul, b.repr_self, Finsupp.smul_apply,
          Finsupp.single_apply]
        by_cases h : k = n ∧ m' = m
        · obtain ⟨rfl, rfl⟩ := h; simp
        · rw [if_neg (by simpa using h), if_neg (by simpa using h), smul_zero]
    have h3 : b.repr (e u) (n, m) = 0 := by rw [hu0]; simp
    rw [h1, map_sum, Finsupp.finset_sum_apply] at h3
    simp only [map_smul, Finsupp.smul_apply, h2, smul_eq_mul, mul_ite, mul_zero,
      Finset.sum_ite_eq', Finsupp.mem_support_iff] at h3
    by_contra hne
    rw [if_pos (Finsupp.mem_support_iff.2 hne)] at h3
    apply hne
    calc b.repr u (n + 1, m)
        = b.repr u (n + 1, m) * ((p⁻¹ : Kˣ) : K) ^ n * (p : K) ^ n := by
          rw [mul_assoc, ← mul_pow]; simp
      _ = 0 := by rw [h3, zero_mul]
  have hsum : u = ∑ c ∈ (b.repr u).support, b.repr u c • b c := by
    conv_lhs => rw [← b.linearCombination_repr u, Finsupp.linearCombination_apply, Finsupp.sum]
  rw [hsum, Finset.mul_sum, Finset.mul_sum, map_sum]
  refine Finset.sum_congr rfl fun c hc => ?_
  obtain ⟨k, m⟩ := c
  cases k with
  | succ k => exact absurd (hker k m) (Finsupp.mem_support_iff.1 hc)
  | zero =>
    rw [mul_smul_comm, mul_smul_comm, ← hD, ← hD, map_smul, b.constr_basis]

end fPart

/-! ### Moving a generator through divided powers -/

section Move

variable {U : Type*} [Ring U] [Algebra K U] {q : Kˣ} (hu : ∀ n, IsUnit (qInt q (n + 1)))
include hu

/-- If `y x = q x y + z` and `z x = q⁻¹ x z`, then `y x^{(n)} = qⁿ x^{(n)} y + x^{(n−1)} z`. -/
theorem dp_comm_add {x y z : U} (h : y * x = (q : K) • (x * y) + z)
    (hz : z * x = ((q⁻¹ : Kˣ) : K) • (x * z)) (n : ℕ) :
    y * dp q x n = (q : K) ^ n • (dp q x n * y) + dpp q x n * z := by
  induction n with
  | zero => simp
  | succ n ih =>
    apply (hu n).smul_left_cancel.1
    have h1 := dp_comm_of (q := q) hz n
    calc qInt q (n + 1) • (y * dp q x (n + 1)) = y * x * dp q x n := by
          rw [← mul_smul_comm, qInt_smul_dp hu, mul_assoc]
      _ = (q : K) • (x * (y * dp q x n)) + z * dp q x n := by
          rw [h, add_mul, smul_mul_assoc, mul_assoc]
      _ = (q : K) ^ (n + 1) • ((x * dp q x n) * y) + (q : K) • ((x * dpp q x n) * z)
            + ((q⁻¹ : Kˣ) : K) ^ n • (dp q x n * z) := by
          rw [ih, h1]; simp only [mul_add, mul_smul_comm, ← mul_assoc]; module
      _ = _ := by
          rw [← qInt_smul_dp hu, ← qInt_smul_dpp hu, dpp_succ]
          simp only [smul_mul_assoc]
          have e1 := qInt_succ' q n
          linear_combination (norm := module) (-e1) • (dp q x n * z)

/-- If `T (v n) = [n+1] v (n+1)`, then `T^{(n)} (v 0) = v n`. -/
theorem dp_tower {V : Type*} [AddCommGroup V] [Module K V] {T : Module.End K V} {v : ℕ → V}
    (h : ∀ n, T (v n) = qInt q (n + 1) • v (n + 1)) (n : ℕ) : dp q T n (v 0) = v n := by
  induction n with
  | zero => simp
  | succ n ih =>
    apply (hu n).smul_left_cancel.1
    rw [← LinearMap.smul_apply, qInt_smul_dp hu, Module.End.mul_apply, ih, h]

end Move

end PBWCrystal

end QuantumWeight
