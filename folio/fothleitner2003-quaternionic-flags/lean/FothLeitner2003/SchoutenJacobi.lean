import FothLeitner2003.SchoutenLie
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# Proposition 3.2 of [fothleitner2003] for left-invariant multivectors

Let `L` be a Lie algebra over a commutative ring `K` with a finite basis. The Schouten bracket
`schouten` of `SchoutenLie` satisfies the three identities of [fothleitner2003, Prop. 3.2] and is
the only bracket that does (`prop_3_2`):

1. `[P, Q] = (-1)^{pq} [Q, P]` (`symm_hom`);
2. `[P, Q ∧ R] = [P, Q] ∧ R + (-1)^{pq+q} Q ∧ [P, R]` (`leibniz_hom`);
3. `(-1)^{p(r-1)} [P, [Q, R]] + (-1)^{q(p-1)} [Q, [R, P]] + (-1)^{r(q-1)} [R, [P, Q]] = 0`
   (`jacobi`), written here with `r + 1` in place of `r - 1`, which has the same parity.

The Jacobi identity is proved in the derivation form
`[P, [Q, R]] = (-1)^{p-1} [[P, Q], R] + (-1)^{(p-1)(q-1)} [Q, [P, R]]` (`jac`). By the Leibniz
rule both sides are determined in `R` by their values on vectors (`jac_of_vec`). Anti-symmetry
moves the vector to the front, so three rounds of this reduction bring `P`, `Q`, `R` down to
vectors, where the identity is the Jacobi identity of `L`.

-- Ref: [fothleitner2003, Prop. 3.2], recalled there from [vaisman1994].
-/

namespace FothLeitner2003.SchoutenLie

open ExteriorAlgebra

variable {K : Type*} [CommRing K] {L : Type*} [LieRing L] [LieAlgebra K L]
variable {β : Type*} [Fintype β] (b : Module.Basis β K L)

/-- Induction on a homogeneous multivector: a linear condition may be checked on products. -/
lemma hom_induction {M : Type*} [AddCommGroup M] [Module K M] {p : ℕ}
    {C : ExteriorAlgebra K L → Prop} (f g : ExteriorAlgebra K L →ₗ[K] M)
    (hC : ∀ P, C P ↔ f P = g P) (h : ∀ x : Fin p → L, C (ιMulti K p x))
    {P : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^p L) : C P := by
  rw [hC]
  rw [← ιMulti_span_fixedDegree K p] at hP
  refine LinearMap.eqOn_span (s := Set.range (ιMulti K p)) ?_ hP
  rintro _ ⟨x, rfl⟩
  exact (hC _).1 (h x)

/-- **Anti-symmetry** on homogeneous multivectors. -/
theorem symm_hom {p q : ℕ} {P Q : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^p L) (hQ : Q ∈ ⋀[K]^q L) :
    schouten b P Q = (-1 : K) ^ (p * q) • schouten b Q P := by
  refine hom_induction (C := fun P => schouten b P Q = (-1 : K) ^ (p * q) • schouten b Q P)
    ((schouten b).flip Q) ((-1 : K) ^ (p * q) • schouten b Q) (fun _ => Iff.rfl) (fun x => ?_) hP
  exact hom_induction (C := fun Q => schouten b (ιMulti K p x) Q =
      (-1 : K) ^ (p * q) • schouten b Q (ιMulti K p x))
    (schouten b (ιMulti K p x)) ((-1 : K) ^ (p * q) • (schouten b).flip (ιMulti K p x))
    (fun _ => Iff.rfl) (fun y => schouten_symm b p q x y) hQ

/-- **Leibniz rule** on homogeneous multivectors. -/
theorem leibniz_hom {p q : ℕ} {P Q : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^p L)
    (hQ : Q ∈ ⋀[K]^q L) (R : ExteriorAlgebra K L) :
    schouten b P (Q * R) =
      schouten b P Q * R + (-1 : K) ^ (p * q + q) • (Q * schouten b P R) := by
  refine hom_induction (C := fun P => schouten b P (Q * R) =
      schouten b P Q * R + (-1 : K) ^ (p * q + q) • (Q * schouten b P R))
    ((schouten b).flip (Q * R)) (LinearMap.mulRight K R ∘ₗ (schouten b).flip Q +
      (-1 : K) ^ (p * q + q) • (LinearMap.mulLeft K Q ∘ₗ (schouten b).flip R))
    (fun _ => Iff.rfl) (fun x => ?_) hP
  exact hom_induction (C := fun Q => schouten b (ιMulti K p x) (Q * R) =
      schouten b (ιMulti K p x) Q * R +
        (-1 : K) ^ (p * q + q) • (Q * schouten b (ιMulti K p x) R))
    (schouten b (ιMulti K p x) ∘ₗ LinearMap.mulRight K R)
    (LinearMap.mulRight K R ∘ₗ schouten b (ιMulti K p x) +
      (-1 : K) ^ (p * q + q) • LinearMap.mulRight K (schouten b (ιMulti K p x) R))
    (fun _ => Iff.rfl) (fun y => schouten_mul b p q x y R) hQ

lemma schouten_one_right (P : ExteriorAlgebra K L) : schouten b P 1 = 0 := by
  simp [schouten_apply, cl_one]

lemma schouten_one_left (P : ExteriorAlgebra K L) : schouten b 1 P = 0 := by
  simp [schouten_apply, cl_one]

lemma ιMulti_mem (p : ℕ) (x : Fin p → L) : ιMulti K p x ∈ ⋀[K]^p L :=
  ιMulti_range K p ⟨x, rfl⟩

lemma ι_mem (u : L) : ι K u ∈ ⋀[K]^1 L := by
  simp

lemma mul_mem_hom {p q : ℕ} {P Q : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^p L)
    (hQ : Q ∈ ⋀[K]^q L) : P * Q ∈ ⋀[K]^(p + q) L := by
  change P * Q ∈ LinearMap.range (ι K : L →ₗ[K] ExteriorAlgebra K L) ^ (p + q)
  rw [pow_add]
  exact Submodule.mul_mem_mul hP hQ

/-- The bracket has degree `-1`. -/
theorem schouten_mem {p q : ℕ} {P Q : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^(p + 1) L)
    (hQ : Q ∈ ⋀[K]^(q + 1) L) : schouten b P Q ∈ ⋀[K]^(p + q + 1) L := by
  have h1 : ∀ x : Fin (p + 1) → L, schouten b (ιMulti K (p + 1) x) Q ∈ ⋀[K]^(p + q + 1) L := by
    intro x
    rw [← ιMulti_span_fixedDegree K (q + 1)] at hQ
    have : Submodule.span K (Set.range (ιMulti K (q + 1))) ≤
        (⋀[K]^(p + q + 1) L).comap (schouten b (ιMulti K (p + 1) x)) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨y, rfl⟩
      change schouten b (ιMulti K (p + 1) x) (ιMulti K (q + 1) y) ∈ ⋀[K]^(p + q + 1) L
      rw [schouten_ιMulti]
      refine Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j _ =>
        Submodule.smul_mem _ _ ?_
      have := mul_mem_hom (ι_mem (K := K) ⁅x i, y j⁆)
        (mul_mem_hom (ιMulti_mem (K := K) p (x ∘ i.succAbove))
          (ιMulti_mem (K := K) q (y ∘ j.succAbove)))
      rwa [add_comm 1] at this
    exact this hQ
  rw [← ιMulti_span_fixedDegree K (p + 1)] at hP
  have : Submodule.span K (Set.range (ιMulti K (p + 1))) ≤
      (⋀[K]^(p + q + 1) L).comap ((schouten b).flip Q) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨x, rfl⟩
    exact h1 x
  exact this hP

/-- `(-1)^m = (-1)^n` when `m` and `n` have the same parity. -/
lemma sign_congr {m n : ℕ} (h : Even (m + n)) : (-1 : K) ^ m = (-1) ^ n := by
  have h1 : (-1 : K) ^ m * (-1) ^ n = 1 := by rw [← pow_add]; exact h.neg_one_pow
  have h2 : (-1 : K) ^ n * (-1) ^ n = 1 := by
    rw [← pow_add]; exact (Even.add_self n).neg_one_pow
  calc (-1 : K) ^ m = (-1) ^ m * ((-1) ^ n * (-1) ^ n) := by rw [h2, mul_one]
    _ = (-1) ^ n := by rw [← mul_assoc, h1, one_mul]

/-- Write every sign through `(-1)^p`, `(-1)^q`, …. -/
local macro "split_signs" l:(Lean.Parser.Tactic.location)? : tactic =>
  `(tactic| simp only [mul_add, add_mul, pow_add, pow_mul, zero_mul, mul_zero, one_mul, mul_one,
    pow_zero, pow_one, one_smul, smul_add, smul_smul, neg_mul, mul_neg, neg_neg, neg_smul,
    smul_neg, one_pow, add_zero, zero_add] $[$l]?)

/-- Two linear operators on `⋀ L` that agree on `1` and satisfy the same step agree. -/
lemma ind_vec {C : ExteriorAlgebra K L → Prop} (f g : ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L)
    (hC : ∀ P, C P ↔ f P = g P) (h1 : C 1) (hs : ∀ u S, C S → C (ι K u * S)) (R) : C R := by
  rw [hC]
  refine LinearMap.congr_fun (ext_ιMulti fun p x => (hC _).1 ?_) R
  induction p with
  | zero => simpa using h1
  | succ p ih => rw [ιMulti_succ_apply]; exact hs _ _ (ih _)

/-- The Jacobi identity in derivation form. -/
def Jac (p q : ℕ) (P Q R : ExteriorAlgebra K L) : Prop :=
  schouten b P (schouten b Q R) = (-1 : K) ^ p • schouten b (schouten b P Q) R +
    (-1 : K) ^ (p * q) • schouten b Q (schouten b P R)

/-- The Leibniz rule for a vector. -/
lemma leibniz_vec {p : ℕ} {P : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^(p + 1) L) (u : L)
    (S : ExteriorAlgebra K L) : schouten b P (ι K u * S) =
      schouten b P (ι K u) * S + (-1 : K) ^ p • (ι K u * schouten b P S) := by
  rw [leibniz_hom b hP (ι_mem u), sign_congr (n := p) ⟨p + 1, by ring⟩]

/-- **Reduction to vectors.** For homogeneous `P`, `Q` the Jacobi identity holds for all `R` once
it holds for vectors. -/
theorem jac_of_vec {p q : ℕ} {P Q : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^(p + 1) L)
    (hQ : Q ∈ ⋀[K]^(q + 1) L) (h : ∀ u : L, Jac b p q P Q (ι K u)) (R : ExteriorAlgebra K L) :
    Jac b p q P Q R := by
  refine ind_vec (C := Jac b p q P Q) (schouten b P ∘ₗ schouten b Q)
    ((-1 : K) ^ p • schouten b (schouten b P Q) + (-1 : K) ^ (p * q) •
      (schouten b Q ∘ₗ schouten b P)) (fun _ => Iff.rfl) ?_ (fun u S hS => ?_) R
  · simp [Jac, schouten_one_right]
  have hPQ := schouten_mem b hP hQ
  have hPu := schouten_mem b hP (ι_mem (K := K) u)
  have hQu := schouten_mem b hQ (ι_mem (K := K) u)
  have hu := h u
  unfold Jac at hu hS ⊢
  rw [leibniz_vec b hQ, leibniz_vec b hP, leibniz_vec b hPQ]
  simp only [map_add, map_smul]
  rw [leibniz_vec b hP, leibniz_vec b hQ, leibniz_hom b hP hQu, leibniz_hom b hQ hPu, hu, hS]
  rcases neg_one_pow_eq_or K p with hp | hp <;> rcases neg_one_pow_eq_or K q with hq | hq <;>
  · split_signs
    simp only [hp, hq, one_pow, one_smul, neg_smul, mul_one, mul_neg, neg_mul,
      neg_neg]
    module

/-- `Jac` for two vectors and any `R`. -/
lemma jac_vec_vec (u v : L) (R : ExteriorAlgebra K L) : Jac b 0 0 (ι K u) (ι K v) R := by
  refine jac_of_vec b (ι_mem u) (ι_mem v) (fun w => ?_) R
  simp only [Jac, schouten_ι, pow_zero, one_smul, mul_zero, ← map_add]
  rw [leibniz_lie]

/-- `Jac` for a vector, a homogeneous `P` and any `R`. -/
lemma jac_vec {p : ℕ} (u : L) {P : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^(p + 1) L)
    (R : ExteriorAlgebra K L) : Jac b 0 p (ι K u) P R := by
  refine jac_of_vec b (ι_mem u) hP (fun v => ?_) R
  have h := jac_vec_vec b u v P
  have huP := schouten_mem b (ι_mem (K := K) u) hP
  have huv : schouten b (ι K u) (ι K v) ∈ ⋀[K]^1 L := by rw [schouten_ι]; exact ι_mem _
  unfold Jac at h ⊢
  rw [symm_hom b (ι_mem v) hP, map_smul, symm_hom b huv hP, symm_hom b (ι_mem v) huP] at h
  rcases neg_one_pow_eq_or K p with hp | hp
  · simp only [mul_add, add_mul, pow_add, pow_mul, zero_mul, mul_zero, one_mul, mul_one,
      pow_zero, pow_one, one_smul, smul_add, smul_smul, neg_mul, mul_neg, neg_neg, neg_smul,
      smul_neg, one_pow, add_zero, zero_add] at h ⊢
    simp only [hp, one_smul] at h ⊢
    linear_combination (norm := module) (-1 : K) • h
  · simp only [mul_add, add_mul, pow_add, pow_mul, zero_mul, mul_zero, one_mul, mul_one,
      pow_zero, pow_one, one_smul, smul_add, smul_smul, neg_mul, mul_neg, neg_neg, neg_smul,
      smul_neg, one_pow, add_zero, zero_add] at h ⊢
    simp only [hp, one_smul, neg_smul, neg_neg] at h ⊢
    linear_combination (norm := module) (1 : K) • h

/-- **The Jacobi identity in derivation form** for homogeneous `P`, `Q` and any `R`. -/
theorem jac {p q : ℕ} {P Q : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^(p + 1) L)
    (hQ : Q ∈ ⋀[K]^(q + 1) L) (R : ExteriorAlgebra K L) : Jac b p q P Q R := by
  refine jac_of_vec b hP hQ (fun u => ?_) R
  have h := jac_vec b u hP Q
  have hPQ := schouten_mem b hP hQ
  have hPu := schouten_mem b hP (ι_mem (K := K) u)
  unfold Jac at h ⊢
  rw [symm_hom b (ι_mem u) hPQ, symm_hom b (ι_mem u) hP, symm_hom b (ι_mem u) hQ, map_smul,
    map_smul, LinearMap.smul_apply, symm_hom b hPu hQ] at h
  rcases neg_one_pow_eq_or K p with hp | hp <;> rcases neg_one_pow_eq_or K q with hq | hq <;>
  · simp only [mul_add, add_mul, pow_add, pow_mul, zero_mul, mul_zero, one_mul, mul_one,
      pow_zero, pow_one, one_smul, smul_add, smul_smul, neg_mul, mul_neg, neg_neg, neg_smul,
      smul_neg, one_pow, add_zero, zero_add] at h ⊢
    simp only [hp, hq, one_pow, one_smul, neg_smul, mul_one, mul_neg, neg_neg] at h ⊢
    first
    | linear_combination (norm := module) (1 : K) • h
    | linear_combination (norm := module) (-1 : K) • h

/-- **Jacobi identity** [fothleitner2003, Prop. 3.2 (3)]. -/
theorem jacobi {p q r : ℕ} {P Q R : ExteriorAlgebra K L} (hP : P ∈ ⋀[K]^p L)
    (hQ : Q ∈ ⋀[K]^q L) (hR : R ∈ ⋀[K]^r L) :
    (-1 : K) ^ (p * (r + 1)) • schouten b P (schouten b Q R) +
      (-1 : K) ^ (q * (p + 1)) • schouten b Q (schouten b R P) +
      (-1 : K) ^ (r * (q + 1)) • schouten b R (schouten b P Q) = 0 := by
  have scalar : ∀ {P : ExteriorAlgebra K L}, P ∈ ⋀[K]^0 L →
      ∀ Q, schouten b P Q = 0 ∧ schouten b Q P = 0 := by
    intro P hP Q
    obtain ⟨t, rfl⟩ : ∃ t : K, P = t • 1 := by
      have : P ∈ (1 : Submodule K (ExteriorAlgebra K L)) := by simpa using hP
      obtain ⟨t, rfl⟩ := Submodule.mem_one.1 this
      exact ⟨t, Algebra.algebraMap_eq_smul_one t⟩
    simp [schouten_one_left, schouten_one_right]
  rcases p with _ | p
  · simp [scalar hP]
  rcases q with _ | q
  · simp [scalar hQ]
  rcases r with _ | r
  · simp [scalar hR]
  have h : Jac b p q P Q R := jac b hP hQ R
  unfold Jac at h
  rw [h, symm_hom b hR hP, symm_hom b hR (schouten_mem b hP hQ)]
  simp only [map_smul]
  rcases neg_one_pow_eq_or K p with hp | hp <;> rcases neg_one_pow_eq_or K q with hq | hq <;>
  rcases neg_one_pow_eq_or K r with hr | hr <;>
  · split_signs
    simp only [hp, hq, hr, one_pow, one_smul, neg_smul, mul_one, mul_neg, neg_neg]
    module

/-- The identities (1), (2) of [fothleitner2003, Prop. 3.2], the Lie bracket on vectors, and
nothing else, determine a bracket on `⋀ L`. -/
structure IsSchouten (B : ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L) :
    Prop where
  lie : ∀ x y : L, B (ι K x) (ι K y) = ι K ⁅x, y⁆
  symm : ∀ (p q : ℕ) (P Q : ExteriorAlgebra K L), P ∈ ⋀[K]^p L → Q ∈ ⋀[K]^q L →
    B P Q = (-1 : K) ^ (p * q) • B Q P
  leibniz : ∀ (p q : ℕ) (P Q R : ExteriorAlgebra K L), P ∈ ⋀[K]^p L → Q ∈ ⋀[K]^q L →
    B P (Q * R) = B P Q * R + (-1 : K) ^ (p * q + q) • (Q * B P R)

omit [Fintype β] in
/-- Two brackets with (1) and (2) that extend the Lie bracket agree. -/
theorem IsSchouten.unique
    {B B' : ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L}
    (h : IsSchouten B) (h' : IsSchouten B') : B = B' := by
  have one_mem : (1 : ExteriorAlgebra K L) ∈ ⋀[K]^0 L := by simp
  have one : ∀ {B : ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L},
      IsSchouten B → ∀ p P, P ∈ ⋀[K]^p L → B P 1 = 0 := fun hB p P hP => by
    have := hB.leibniz p 0 P 1 1 hP one_mem
    simpa using this
  have step : ∀ p P, P ∈ ⋀[K]^p L → (∀ u, B P (ι K u) = B' P (ι K u)) → B P = B' P := by
    intro p P hP hu
    refine LinearMap.ext fun R => ?_
    refine ind_vec (C := fun R => B P R = B' P R) (B P) (B' P) (fun _ => Iff.rfl) ?_
      (fun u S hS => ?_) R
    · exact (one h p P hP).trans (one h' p P hP).symm
    · (try dsimp only at hS ⊢)
      rw [h.leibniz p 1 P _ S hP (ι_mem u), h'.leibniz p 1 P _ S hP (ι_mem u), hu, hS]
  have vec : ∀ u : L, B (ι K u) = B' (ι K u) := fun u =>
    step 1 _ (ι_mem u) fun v => by rw [h.lie, h'.lie]
  refine ext_ιMulti fun p x => ?_
  have hx := ιMulti_mem (K := K) p x
  exact step p _ hx fun u => by
    rw [h.symm p 1 _ _ hx (ι_mem u), h'.symm p 1 _ _ hx (ι_mem u), vec]

/-- **Proposition 3.2 of [fothleitner2003] for a Lie algebra that is a finite free module**: there is
exactly one bilinear bracket on `⋀ L` that extends the Lie bracket and satisfies anti-symmetry and
the Leibniz rule. It has degree `-1` and satisfies the Jacobi identity. -/
theorem prop_3_2 [Module.Free K L] [Module.Finite K L] :
    ∃ B : ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L,
    IsSchouten B ∧ (∀ B', IsSchouten B' → B' = B) ∧
    (∀ (p q : ℕ) (P Q : ExteriorAlgebra K L), P ∈ ⋀[K]^(p + 1) L → Q ∈ ⋀[K]^(q + 1) L →
      B P Q ∈ ⋀[K]^(p + q + 1) L) ∧
    ∀ (p q r : ℕ) (P Q R : ExteriorAlgebra K L), P ∈ ⋀[K]^p L → Q ∈ ⋀[K]^q L → R ∈ ⋀[K]^r L →
      (-1 : K) ^ (p * (r + 1)) • B P (B Q R) + (-1 : K) ^ (q * (p + 1)) • B Q (B R P) +
        (-1 : K) ^ (r * (q + 1)) • B R (B P Q) = 0 := by
  let b := Module.Free.chooseBasis K L
  have h : IsSchouten (schouten b) := ⟨schouten_ι b, fun _ _ _ _ => symm_hom b,
    fun _ _ _ _ R hP hQ => leibniz_hom b hP hQ R⟩
  exact ⟨schouten b, h, fun B' h' => h'.unique h, fun _ _ _ _ => schouten_mem b,
    fun _ _ _ _ _ _ => jacobi b⟩

end FothLeitner2003.SchoutenLie
