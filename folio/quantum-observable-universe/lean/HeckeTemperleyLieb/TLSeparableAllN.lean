import HeckeTemperleyLieb.TLRectBridge
import HeckeTemperleyLieb.TLSeparableCoboundary
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Every strand count: `[2], …, [n]` units ⇒ `TL_n(δ)` separable ⇒ `Φ_δ` a coboundary

Over any commutative ring `K`. Induction `n − 2 → n` through the Jones–Wenzl projector:

* `hasSep_of_corner` (abstract): an idempotent `f`, a central idempotent `z` with `z f = 0`,
  `A z = K z` and `1 − z = Σ aᵢ f bᵢ`; a separability element of the corner `f A f` gives one of
  `A`, `s = Σᵢ (aᵢ ⊗ 1) t (1 ⊗ bᵢ) + z ⊗ z`.
* `corner_of_hom`: a multiplicative linear map `B → A` with `1 ↦ f` onto `f A f` carries a
  separability element of `B` to one of the corner.
* For `A = TL_{k+3}(δ)`: `f = e_{last}/δ`, `B = TL_{k+1}(δ)` mapped by `x ↦ ι²(x) f` onto
  `f A f` (Jones' lemma, `exists_last_mul_eq`, `sup_eq_top`), `z = p_{k+3}` the Jones–Wenzl
  projector (`jw_spec_of_isUnit`: kills every generator, `1 − p` in the generator ideal), and
  every generator lies in `A e_{last} A`.
* `tlFin_hasSep`: if `[2], …, [k+1]` are units, `TL_{k+1}(δ)` is separable (base `TL_1`, `TL_2`).
* `tl_isCoboundary_of_units`: then `Φ_δ` is a coboundary on `End(k + 1)`, through the
  bridge `TLRectBridge.toEnd` and `TLSeparableCoboundary.coboundary_of_separable`.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.HeckeTemperleyLieb.TLSeparableAllN

section Corner

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- `A` has a separability element: `s ∈ A ⊗ A` with `μ(s) = 1` and `c s = s c`, where `A` acts
on the left of the first factor and on the right of the second. -/
def HasSep (K A : Type*) [CommRing K] [Ring A] [Algebra K A] : Prop :=
  ∃ s : A ⊗[K] A, LinearMap.mul' K A s = 1 ∧
    ∀ c : A, (c ⊗ₜ[K] (1 : A)) * s = s * ((1 : A) ⊗ₜ[K] c)

theorem mul'_sandwich (a b : A) (t : A ⊗[K] A) :
    LinearMap.mul' K A ((a ⊗ₜ[K] (1 : A)) * t * ((1 : A) ⊗ₜ[K] b)) =
      a * LinearMap.mul' K A t * b := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp [Algebra.TensorProduct.tmul_mul_tmul, mul_assoc]
  | add x y hx hy => simp only [mul_add, add_mul, map_add, hx, hy]

theorem left_mul_left (x y : A) (t : A ⊗[K] A) :
    (x ⊗ₜ[K] (1 : A)) * ((y ⊗ₜ[K] (1 : A)) * t) = ((x * y) ⊗ₜ[K] (1 : A)) * t := by
  rw [← mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, one_mul]

theorem right_mul_right (x y : A) (t : A ⊗[K] A) :
    t * ((1 : A) ⊗ₜ[K] x) * ((1 : A) ⊗ₜ[K] y) = t * ((1 : A) ⊗ₜ[K] (x * y)) := by
  rw [mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, one_mul]

/-- **Corner lemma.** Let `f` be an idempotent and `z` a central idempotent with `z f = 0`,
`A z = K z`, and `1 − z = Σ aᵢ f bᵢ` (so `f` is full in `A (1 − z)`). If the corner `f A f` has
a separability element `t` (in `A ⊗ A`, supported on `f A ⊗ A f`), then `A` is separable:
`s = Σᵢ (aᵢ ⊗ 1) t (1 ⊗ bᵢ) + z ⊗ z`. -/
theorem hasSep_of_corner (f z : A) (hz : z * z = z) (hzc : ∀ c, c * z = z * c)
    (hzf : z * f = 0) (hzK : ∀ c, ∃ r : K, c * z = r • z)
    {m : ℕ} (a b : Fin m → A) (hu : ∑ i, a i * f * b i = 1 - z)
    (t : A ⊗[K] A) (ht1 : LinearMap.mul' K A t = f) (htl : (f ⊗ₜ[K] (1 : A)) * t = t)
    (htr : t * ((1 : A) ⊗ₜ[K] f) = t)
    (htc : ∀ c, ((f * c * f) ⊗ₜ[K] (1 : A)) * t = t * ((1 : A) ⊗ₜ[K] (f * c * f))) :
    HasSep K A := by
  have hfz : f * z = 0 := by rw [hzc, hzf]
  refine ⟨∑ i, (a i ⊗ₜ[K] (1 : A)) * t * ((1 : A) ⊗ₜ[K] b i) + z ⊗ₜ[K] z, ?_, fun c => ?_⟩
  · rw [map_add, map_sum]
    simp only [mul'_sandwich, ht1, LinearMap.mul'_apply, hu, hz, sub_add_cancel]
  -- the central part
  obtain ⟨r, hr⟩ := hzK c
  have hzz : (c ⊗ₜ[K] (1 : A)) * (z ⊗ₜ[K] z) = (z ⊗ₜ[K] z) * ((1 : A) ⊗ₜ[K] c) := by
    simp only [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rw [hr, ← hzc c, hr, smul_tmul]
  -- `c aᵢ f = Σⱼ aⱼ (f bⱼ c aᵢ f)`
  have hexp : ∀ i, c * a i * f = ∑ j, a j * (f * (b j * c * a i) * f) := by
    intro i
    have hz0 : z * (c * a i * f) = 0 := by
      calc z * (c * a i * f) = (z * (c * a i)) * f := by noncomm_ring
        _ = ((c * a i) * z) * f := by rw [hzc]
        _ = c * a i * (z * f) := by noncomm_ring
        _ = 0 := by rw [hzf, mul_zero]
    have h1 : c * a i * f = (1 - z) * (c * a i * f) := by
      rw [sub_mul, one_mul, hz0, sub_zero]
    rw [h1, ← hu, Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [mul_assoc]
  have hleft : ∀ i, (c ⊗ₜ[K] (1 : A)) * ((a i ⊗ₜ[K] (1 : A)) * t * ((1 : A) ⊗ₜ[K] b i)) =
      ∑ j, (a j ⊗ₜ[K] (1 : A)) * t * ((1 : A) ⊗ₜ[K] (f * (b j * c * a i) * f * b i)) := by
    intro i
    have : (c ⊗ₜ[K] (1 : A)) * ((a i ⊗ₜ[K] (1 : A)) * t) =
        ((c * a i * f) ⊗ₜ[K] (1 : A)) * t := by
      rw [left_mul_left, ← htl, left_mul_left, mul_assoc, htl]
    rw [← mul_assoc, this, hexp, TensorProduct.sum_tmul, Finset.sum_mul, Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← left_mul_left, htc, ← mul_assoc, right_mul_right]
  rw [mul_add, hzz, add_mul, Finset.mul_sum, Finset.sum_mul]
  congr 1
  simp only [hleft]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← Finset.mul_sum, ← tmul_sum, mul_assoc]
  have hsum : ∑ i, f * (b j * c * a i) * f * b i = f * (b j * c) * (1 - z) := by
    rw [← hu, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by simp only [mul_assoc]
  rw [hsum, mul_sub, mul_one, show f * (b j * c) * z = 0 by
    rw [mul_assoc, hzc, ← mul_assoc, hfz, zero_mul], sub_zero, ← right_mul_right, htr, right_mul_right, mul_assoc]

/-- **Transport to a corner.** A multiplicative linear map `φ : B → A` with `φ 1 = f`, onto
`f A f`, carries a separability element of `B` to one of the corner. -/
theorem map_left {B : Type*} [Ring B] [Algebra K B] (φ : B →ₗ[K] A)
    (hmul : ∀ x y, φ (x * y) = φ x * φ y) (x : B) (s : B ⊗[K] B) :
    (φ x ⊗ₜ[K] (1 : A)) * TensorProduct.map φ φ s =
      TensorProduct.map φ φ ((x ⊗ₜ[K] (1 : B)) * s) := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [Algebra.TensorProduct.tmul_mul_tmul, hmul]
  | add a b ha hb => rw [map_add, mul_add, ha, hb, mul_add, map_add]

theorem map_right {B : Type*} [Ring B] [Algebra K B] (φ : B →ₗ[K] A)
    (hmul : ∀ x y, φ (x * y) = φ x * φ y) (x : B) (s : B ⊗[K] B) :
    TensorProduct.map φ φ s * ((1 : A) ⊗ₜ[K] φ x) =
      TensorProduct.map φ φ (s * ((1 : B) ⊗ₜ[K] x)) := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [Algebra.TensorProduct.tmul_mul_tmul, hmul]
  | add a b ha hb => rw [map_add, add_mul, ha, hb, add_mul, map_add]

theorem map_mul' {B : Type*} [Ring B] [Algebra K B] (φ : B →ₗ[K] A)
    (hmul : ∀ x y, φ (x * y) = φ x * φ y) (s : B ⊗[K] B) :
    LinearMap.mul' K A (TensorProduct.map φ φ s) = φ (LinearMap.mul' K B s) := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [hmul]
  | add a b ha hb => rw [map_add, map_add, ha, hb, map_add, map_add]

theorem corner_of_hom {B : Type*} [Ring B] [Algebra K B] (φ : B →ₗ[K] A) (f : A)
    (hmul : ∀ x y, φ (x * y) = φ x * φ y) (h1 : φ 1 = f) (hsurj : ∀ c, ∃ x, f * c * f = φ x)
    (hB : HasSep K B) :
    ∃ t : A ⊗[K] A, LinearMap.mul' K A t = f ∧ (f ⊗ₜ[K] (1 : A)) * t = t ∧
      t * ((1 : A) ⊗ₜ[K] f) = t ∧
      ∀ c, ((f * c * f) ⊗ₜ[K] (1 : A)) * t = t * ((1 : A) ⊗ₜ[K] (f * c * f)) := by
  obtain ⟨s, hs1, hsc⟩ := hB
  refine ⟨TensorProduct.map φ φ s, ?_, ?_, ?_, fun c => ?_⟩
  · rw [map_mul' φ hmul, hs1, h1]
  · rw [← h1, map_left φ hmul, ← Algebra.TensorProduct.one_def, one_mul]
  · rw [← h1, map_right φ hmul, ← Algebra.TensorProduct.one_def, mul_one]
  · obtain ⟨x, hx⟩ := hsurj c
    rw [hx, map_left φ hmul, map_right φ hmul, hsc]

/-- A separability element transports along an algebra isomorphism. -/
theorem hasSep_of_equiv {B : Type*} [Ring B] [Algebra K B] (φ : A ≃ₐ[K] B) (h : HasSep K A) :
    HasSep K B := by
  obtain ⟨s, hs1, hsc⟩ := h
  have hmul : ∀ x y, φ.toLinearMap (x * y) = φ.toLinearMap x * φ.toLinearMap y := by
    intro x y; simp
  refine ⟨TensorProduct.map φ.toLinearMap φ.toLinearMap s, ?_, fun c => ?_⟩
  · rw [map_mul' _ hmul, hs1]; simp
  · obtain ⟨x, rfl⟩ := φ.surjective c
    have := map_left φ.toLinearMap hmul x s
    have h2 := map_right φ.toLinearMap hmul x s
    simp only [AlgEquiv.toLinearMap_apply] at this h2
    rw [this, h2, hsc]

end Corner

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

section Gens

variable {R : Type*} [CommRing R] {δ : R} {B : Type*} {Adj : B → B → Prop}

/-- It suffices to check `c s = s c` on the generators. -/
theorem comm_of_gens (s : TemperleyLiebAlgebra R δ Adj ⊗[R] TemperleyLiebAlgebra R δ Adj)
    (h : ∀ i, (e R δ Adj i ⊗ₜ[R] (1 : TemperleyLiebAlgebra R δ Adj)) * s =
      s * ((1 : TemperleyLiebAlgebra R δ Adj) ⊗ₜ[R] e R δ Adj i))
    (c : TemperleyLiebAlgebra R δ Adj) :
    (c ⊗ₜ[R] (1 : TemperleyLiebAlgebra R δ Adj)) * s = s * ((1 : TemperleyLiebAlgebra R δ Adj) ⊗ₜ[R] c) := by
  induction mem_adjoin_e c using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨j, rfl⟩ := hy; exact h j
  | algebraMap r =>
    rw [Algebra.algebraMap_eq_smul_one, ← smul_tmul', tmul_smul, ← Algebra.TensorProduct.one_def,
      smul_mul_assoc, one_mul, mul_smul_comm, mul_one]
  | add y z _ _ hy hz => rw [add_tmul, tmul_add, add_mul, mul_add, hy, hz]
  | mul y z _ _ hy hz =>
    rw [← one_mul (1 : TemperleyLiebAlgebra R δ Adj), ← Algebra.TensorProduct.tmul_mul_tmul,
      mul_assoc, hz, ← mul_assoc, hy, mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, one_mul]

/-- If `e_i p = 0` for every generator then `y p = aug(y) • p`. -/
theorem mul_eq_aug_smul_left {p : TemperleyLiebAlgebra R δ Adj} (hp : ∀ i, e R δ Adj i * p = 0)
    (y : TemperleyLiebAlgebra R δ Adj) : y * p = augmentation R δ Adj y • p := by
  induction mem_adjoin_e y using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨j, rfl⟩ := hy; rw [hp, augmentation_e, zero_smul]
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]; rfl
  | add y z _ _ hy hz => rw [add_mul, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [mul_assoc, hz, mul_smul_comm, hy, smul_smul, map_mul, mul_comm]

end Gens

section Tower

variable {K : Type*} [CommRing K] (δ : K)

theorem hasSep_zero : HasSep K (TLFin K δ 0) :=
  ⟨1, by simp [Algebra.TensorProduct.one_def], comm_of_gens 1 fun i => i.elim0⟩

theorem e_sq_smul {n : ℕ} (i : Fin n) : e K δ adjFin i * e K δ adjFin i = δ • e K δ adjFin i := by
  rw [e_sq, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]

theorem hasSep_one {ε : K} (hε : δ * ε = 1) : HasSep K (TLFin K δ 1) := by
  have hgg : e K δ adjFin (0 : Fin 1) * e K δ adjFin (0 : Fin 1) = δ • e K δ adjFin (0 : Fin 1) :=
    e_sq_smul δ 0
  have hff : (ε • e K δ adjFin (0 : Fin 1)) * (ε • e K δ adjFin (0 : Fin 1)) =
      ε • e K δ adjFin (0 : Fin 1) := by
    rw [smul_mul_smul_comm, hgg, smul_smul, show ε * ε * δ = ε by linear_combination ε * hε]
  have hgf : e K δ adjFin (0 : Fin 1) * (ε • e K δ adjFin (0 : Fin 1)) = e K δ adjFin (0 : Fin 1) := by
    rw [mul_smul_comm, hgg, smul_smul, mul_comm, hε, one_smul]
  have hfg : (ε • e K δ adjFin (0 : Fin 1)) * e K δ adjFin (0 : Fin 1) = e K δ adjFin (0 : Fin 1) := by
    rw [smul_mul_assoc, hgg, smul_smul, mul_comm, hε, one_smul]
  refine ⟨(ε • e K δ adjFin (0 : Fin 1)) ⊗ₜ[K] (ε • e K δ adjFin (0 : Fin 1)) +
    (1 - ε • e K δ adjFin (0 : Fin 1)) ⊗ₜ[K] (1 - ε • e K δ adjFin (0 : Fin 1)), ?_,
    comm_of_gens _ fun i => ?_⟩
  · simp only [map_add, LinearMap.mul'_apply, hff, sub_mul, mul_sub, one_mul, mul_one]; abel
  · rw [show i = 0 from Subsingleton.elim _ _]
    simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, mul_sub,
      sub_mul, hgf, hfg, sub_self, zero_tmul, tmul_zero, add_zero]
    rw [smul_tmul]

/-- The double inclusion `TL_{k+1} → TL_{k+3}`. -/
noncomputable abbrev ι2 (k : ℕ) : TLFin K δ k →ₐ[K] TLFin K δ (k + 2) :=
  (incl δ (k + 1)).comp (incl δ k)

theorem incl_e (n : ℕ) (i : Fin n) : incl δ n (e K δ adjFin i) = e K δ adjFin (Fin.castSucc i) := by
  simp [incl]

theorem ι2_commute (k : ℕ) (x : TLFin K δ k) :
    Commute (ι2 δ k x) (e K δ adjFin (Fin.last (k + 1))) := by
  refine commute_of_gens (ι2 δ k) _ (fun i => ?_) x
  simp only [AlgHom.comp_apply, incl_e]
  exact e_farCommute (by simp only [adjFin, Fin.coe_castSucc, Fin.val_last]; omega)

theorem sandwich_gen {A : Type*} [Ring A] (g h a b : A) (ha : a * g = g * a) (hb : b * g = g * b)
    (hh : g * h * g = g) : g * (a * h * b) * g = a * b * g :=
  calc g * (a * h * b) * g = (g * a) * h * (b * g) := by noncomm_ring
    _ = (a * g) * h * (g * b) := by rw [ha, hb]
    _ = a * (g * h * g) * b := by noncomm_ring
    _ = a * (b * g) := by rw [hh, mul_assoc, hb]
    _ = a * b * g := by rw [mul_assoc]

theorem sandwich_one {A : Type*} [Ring A] [Algebra K A] (g a : A) (ha : a * g = g * a)
    (hg : g * g = δ • g) : g * a * g = δ • (a * g) := by
  rw [← ha, mul_assoc, hg, mul_smul_comm]

/-- `e A e = ι²(B) e` (Jones' lemma, twice). -/
theorem last_sandwich (k : ℕ) (c : TLFin K δ (k + 2)) :
    ∃ x : TLFin K δ k, e K δ adjFin (Fin.last (k + 1)) * c * e K δ adjFin (Fin.last (k + 1)) =
      ι2 δ k x * e K δ adjFin (Fin.last (k + 1)) := by
  obtain ⟨w, hw⟩ := exists_last_mul_eq δ (k + 1) c
  rw [hw]
  have hmem : w ∈ LinearMap.range (incl δ k).toLinearMap ⊔ JJ δ k := by
    rw [sup_eq_top δ k (hProp δ k)]; exact Submodule.mem_top
  obtain ⟨y, hy, j, hj, rfl⟩ := Submodule.mem_sup.mp hmem
  obtain ⟨c', rfl⟩ := hy
  have hJ : ∀ v ∈ JJ δ k, ∃ x : TLFin K δ k,
      e K δ adjFin (Fin.last (k + 1)) * incl δ (k + 1) v * e K δ adjFin (Fin.last (k + 1)) =
        ι2 δ k x * e K δ adjFin (Fin.last (k + 1)) := by
    intro v hv
    induction hv using Submodule.span_induction with
    | mem v hv =>
      obtain ⟨a, b, rfl⟩ := hv
      refine ⟨a * b, ?_⟩
      have hadj : e K δ adjFin (Fin.last (k + 1)) * e K δ adjFin (Fin.castSucc (Fin.last k)) *
          e K δ adjFin (Fin.last (k + 1)) = e K δ adjFin (Fin.last (k + 1)) :=
        e_adjacent (by simp [adjFin])
      rw [map_mul, map_mul, incl_e, map_mul]
      exact sandwich_gen _ _ (ι2 δ k a) (ι2 δ k b) (ι2_commute δ k a).eq (ι2_commute δ k b).eq hadj
    | zero => exact ⟨0, by simp⟩
    | add a b _ _ ha hb =>
      obtain ⟨a', ha'⟩ := ha; obtain ⟨b', hb'⟩ := hb
      exact ⟨a' + b', by rw [map_add, mul_add, add_mul, ha', hb', map_add, add_mul]⟩
    | smul r a _ ha =>
      obtain ⟨a', ha'⟩ := ha
      exact ⟨r • a', by rw [map_smul, mul_smul_comm, smul_mul_assoc, ha', map_smul,
        smul_mul_assoc]⟩
  obtain ⟨x, hx⟩ := hJ j hj
  refine ⟨δ • c' + x, ?_⟩
  have hc := sandwich_one δ _ (ι2 δ k c') (ι2_commute δ k c').eq (e_sq_smul δ _)
  simp only [AlgHom.toLinearMap_apply, map_add, mul_add, add_mul] at hx hc ⊢
  rw [show incl δ (k + 1) (incl δ k c') = ι2 δ k c' from rfl, hc, hx, map_smul, smul_mul_assoc]

/-- Every generator lies in `A e_{last} A`. -/
theorem gen_mem (k : ℕ) : ∀ m : ℕ, ∀ j : Fin (k + 2), j.val + m = k + 1 →
    ∃ a b : TLFin K δ (k + 2), e K δ adjFin j = a * e K δ adjFin (Fin.last (k + 1)) * b := by
  intro m
  induction m with
  | zero =>
    intro j hj
    have : j = Fin.last (k + 1) := Fin.ext (by simp; omega)
    exact ⟨1, 1, by rw [this, one_mul, mul_one]⟩
  | succ m ih =>
    intro j hj
    obtain ⟨a, b, hab⟩ := ih ⟨j.val + 1, by omega⟩ (by simp; omega)
    refine ⟨e K δ adjFin j * a, b * e K δ adjFin j, ?_⟩
    have := e_adjacent (R := K) (δ := δ) (Adj := adjFin) (i := j) (j := ⟨j.val + 1, by omega⟩) (Or.inl rfl)
    rw [hab] at this
    exact this.symm.trans (by noncomm_ring)

/-- **The induction step** `TL_{k+1} → TL_{k+3}`. -/
theorem hasSep_step (k : ℕ) {ε : K} (hε : δ * ε = 1) (hjw : JWSpec δ (k + 2))
    (hB : HasSep K (TLFin K δ k)) : HasSep K (TLFin K δ (k + 2)) := by
  set f : TLFin K δ (k + 2) := ε • e K δ adjFin (Fin.last (k + 1)) with hfdef
  obtain ⟨hzr, hzl, hzz, hmem, -⟩ := hjw
  have hgg := e_sq_smul δ (Fin.last (k + 1))
  have hff : f * f = f := by
    rw [hfdef, smul_mul_smul_comm, hgg, smul_smul,
      show ε * ε * δ = ε by linear_combination ε * hε]
  have hδf : δ • f = e K δ adjFin (Fin.last (k + 1)) := by
    rw [hfdef, smul_smul, hε, one_smul]
  have hcf : ∀ x, Commute (ι2 δ k x) f := fun x => (ι2_commute δ k x).smul_right ε
  -- the corner map
  let φ : TLFin K δ k →ₗ[K] TLFin K δ (k + 2) := (LinearMap.mulRight K f).comp (ι2 δ k).toLinearMap
  have hφ : ∀ x, φ x = ι2 δ k x * f := fun x => rfl
  have hmul : ∀ x y, φ (x * y) = φ x * φ y := by
    intro x y
    rw [hφ, hφ, hφ, map_mul, mul_assoc, mul_assoc, ← mul_assoc f, (hcf y).eq.symm, mul_assoc, hff]
  have hsurj : ∀ c, ∃ x, f * c * f = φ x := by
    intro c
    obtain ⟨x, hx⟩ := last_sandwich δ k c
    refine ⟨ε • x, ?_⟩
    rw [hφ, map_smul, hfdef, smul_mul_assoc, mul_smul_comm, smul_mul_assoc, mul_smul_comm,
      hx, smul_mul_assoc]
  obtain ⟨t, ht1, htl, htr, htc⟩ := corner_of_hom φ f hmul (by rw [hφ, map_one, one_mul]) hsurj hB
  -- the central idempotent
  have hzK : ∀ c, c * jw δ (k + 2) = augmentation K δ adjFin c • jw δ (k + 2) :=
    mul_eq_aug_smul_left hzl
  have hzc : ∀ c, c * jw δ (k + 2) = jw δ (k + 2) * c := fun c => by
    rw [hzK, mul_eq_aug_smul hzr]
  have hzf : jw δ (k + 2) * f = 0 := by rw [hfdef, mul_smul_comm, hzr, smul_zero]
  -- `1 − z = Σ aᵢ f bᵢ`
  obtain ⟨m, r, w, hw⟩ := Submodule.mem_span_set'.mp hmem
  have hw' : ∀ i, ∃ a b j, (w i : TLFin K δ (k + 2)) = a * e K δ adjFin j * b := fun i => (w i).2
  choose a b j hab using hw'
  have hg : ∀ j : Fin (k + 2), ∃ a' b',
      e K δ adjFin j = a' * e K δ adjFin (Fin.last (k + 1)) * b' := fun j =>
    gen_mem δ k (k + 1 - j.val) j (by omega)
  choose a' b' hab' using hg
  refine hasSep_of_corner f (jw δ (k + 2)) hzz hzc hzf (fun c => ⟨_, hzK c⟩)
    (fun i => (r i * δ) • (a i * a' (j i))) (fun i => b' (j i) * b i) ?_ t ht1 htl htr htc
  rw [← hw]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hab i, hab' (j i), ← hδf]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc]

/-- **Separability of `TL_{k+1}(δ)`** when `[2], …, [k+1]` are units. -/
theorem tlFin_hasSep : (k : ℕ) → (∀ j ≤ k, IsUnit (qint δ (j + 1))) → HasSep K (TLFin K δ k)
  | 0, _ => hasSep_zero δ
  | 1, h => by
    obtain ⟨u, hu⟩ := h 1 le_rfl
    rw [qint_two] at hu
    exact hasSep_one δ (ε := (u⁻¹ : Kˣ)) (by rw [← hu, Units.mul_inv])
  | k + 2, h => by
    obtain ⟨u, hu⟩ := h 1 (by omega)
    rw [qint_two] at hu
    exact hasSep_step δ k (ε := (u⁻¹ : Kˣ)) (by rw [← hu, Units.mul_inv])
      (jw_spec_of_isUnit δ (k + 2) h) (tlFin_hasSep k fun j hj => h j (by omega))

end Tower

section Coboundary

theorem exists_fin_sum {K A : Type*} [CommRing K] [Ring A] [Algebra K A] (s : A ⊗[K] A) :
    ∃ (m : ℕ) (u v : Fin m → A), s = ∑ i, u i ⊗ₜ[K] v i := by
  induction s using TensorProduct.induction_on with
  | zero => exact ⟨0, Fin.elim0, Fin.elim0, by simp⟩
  | tmul a b => exact ⟨1, fun _ => a, fun _ => b, by simp⟩
  | add x y hx hy =>
    obtain ⟨m, u, v, rfl⟩ := hx
    obtain ⟨m', u', v', rfl⟩ := hy
    exact ⟨m + m', Fin.append u u', Fin.append v v', by simp [Fin.sum_univ_add]⟩

open RTL QOU.HeckeTemperleyLieb.TLLoopWeightCocycle QOU.HeckeTemperleyLieb.TLLoopWeightCoboundary
  QOU.HeckeTemperleyLieb.TLSeparableCoboundary QOU.HeckeTemperleyLieb.TLRect

variable {K : Type*} [CommRing K] (δ : K)

/-- **Every strand count.** If `[2], …, [n+1]` are units, the loop-weight cocycle `Φ_δ` is a
coboundary on `End(n + 1) ≅ TL_{n+1}(δ)`. -/
theorem tl_isCoboundary_of_units (n : ℕ) (h : ∀ j ≤ n, IsUnit (qint δ (j + 1))) :
    IsCoboundary δ (n + 1) := by
  obtain ⟨s, hs1, hsc⟩ := tlFin_hasSep δ n h
  obtain ⟨m, u, v, rfl⟩ := exists_fin_sum s
  let T : TLFin K δ n →ₗ[K] Hom (𝕜 := K) (n + 1) (n + 1) :=
    { toFun := fun x => ((toEnd δ n) x).asHom
      map_add' := fun x y => by rw [map_add]; rfl
      map_smul' := fun c x => by rw [map_smul]; rfl }
  have hT : ∀ x y, T (x * y) = compLin δ (T y) (T x) := fun x y => toEnd_mul δ n x y
  have hT1 : T 1 = idHom (n + 1) := by
    show ((toEnd δ n) 1).asHom = _
    rw [map_one]; rfl
  obtain ⟨ψ, hψ⟩ := coboundary_of_separable (compL δ (n + 1))
    (fun a b c => RTL.Assoc.compLin_assoc_all δ a b c) (idHom (n + 1))
    (fun m => compLin_id_right δ (fun d => QOU.HeckeTemperleyLieb.TLRect.comp_id_diag d) m)
    Finset.univ (fun i => T (v i)) (fun i => T (u i))
    (by
      calc ∑ i, compL δ (n + 1) (T (v i)) (T (u i)) = ∑ i, T (u i * v i) := by
            simp only [compL, LinearMap.mk₂_apply, hT]
        _ = T (LinearMap.mul' K (TLFin K δ n) (∑ i, u i ⊗ₜ[K] v i)) := by
            rw [map_sum, map_sum]; simp
        _ = idHom (n + 1) := by rw [hs1, hT1])
    (by
      intro b β
      obtain ⟨c, hc⟩ := toEnd_surjective δ n (CategoryTheory.End.of b)
      obtain rfl : b = T c := by
        show b = ((toEnd δ n) c).asHom
        rw [hc]
      let γ : TLFin K δ n →ₗ[K] TLFin K δ n →ₗ[K] Hom (𝕜 := K) (n + 1) (n + 1) :=
        (β.compl₁₂ T T).flip
      have := congrArg (TensorProduct.lift γ) (hsc c)
      simp only [Finset.mul_sum, Finset.sum_mul, Algebra.TensorProduct.tmul_mul_tmul, one_mul,
        mul_one, map_sum, TensorProduct.lift.tmul, γ, LinearMap.flip_apply,
        LinearMap.compl₁₂_apply] at this
      have e1 : ∀ i, compL δ (n + 1) (T c) (T (v i)) = T (v i * c) :=
        fun i => (hT _ _).symm
      have e2 : ∀ i, compL δ (n + 1) (T (u i)) (T c) = T (c * u i) :=
        fun i => (hT _ _).symm
      simp only [e1, e2]
      exact this.symm)
    (PhiL δ (n + 1))
    (fun a b c => by
      simp only [compL, PhiL, LinearMap.mk₂_apply]
      have := phi_cocycle δ a b c
      rw [← sub_eq_zero] at this
      rw [← neg_eq_zero.mpr this]; abel)
  exact ⟨ψ, fun f g => hψ f g⟩

end Coboundary

end QOU.HeckeTemperleyLieb.TLSeparableAllN
