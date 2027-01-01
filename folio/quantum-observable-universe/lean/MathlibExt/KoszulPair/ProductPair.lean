import MathlibExt.KoszulPair.Pair
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# The two-sided complex of a product of two strands

On `n` copies of a product of two strands there are two rows of crossings, `s 0, s 1, …` of the first factors and
`t 0, t 1, …` of the second. They commute with each other. `Two h s t n` asks that both satisfy the braid relations
and the same quadratic relation `x² = h x + 1`, so the two parameters match. `K p j` is the quotient by `t i = s i`
for the first `p` strands and by `t i = h - s i` for the last `j`. (As `s i (s i - h) = 1`, the second says that
`t i` is minus the inverse of `s i`.)

* `d`, `del`: move one strand between the sides. They are built from `s (t - h)` and from `s t`.
* `d_d`, `del_del`: both square to zero.
* `d_del_add_del_d`, `del_d_first`, `d_del_last`: **`d ∂ + ∂ d = J 0 + … + J (n - 1)`**, with
  `J 0 = 1`, `J (i + 1) = s i * J i * s i`, the Jucys–Murphy elements of the first row.
* `two_of_crossings`: two strands with the eigenvalues `a`, `-b` each and `a b = 1` give such a pair of rows on the
  tensor product. This is `q' = q`; `Crossings.neg` and `Crossings.inverse` reduce `q' = -q` and `q' = q⁻¹` to it.

`K p j` divides by the images of `t - s` and of `t + s⁻¹`. These are the symmetric and exterior powers of the product
if `q + q⁻¹` is a unit, and can differ from them otherwise.

For one strand the bracket is a number. For a product it is this element. The ring is commutative and arbitrary,
and no number is inverted.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair.Product

open Submodule

/-! ### Splitting, without a quadratic relation -/

section Split

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- Crossings `U` and relations `N` that the splitting respects. -/
structure Good (e : R) (U N : ℕ → Module.End R M) (L : ℕ) : Prop where
  braid : ∀ i, i + 1 < L → U i * U (i + 1) * U i = U (i + 1) * U i * U (i + 1)
  comm : ∀ i j, i + 1 < j → j < L → U i * U j = U j * U i
  kill : ∀ i, i < L → (1 + e • U i) * N i = 0
  pass : ∀ i, i + 1 < L → U i * U (i + 1) * N i = N (i + 1) * (U i * U (i + 1))
  far : ∀ i j, i + 1 < j → j < L → U i * N j = N j * U i
  far' : ∀ i j, i + 1 < j → j < L → N i * U j = U j * N i

variable {e : R} {U N : ℕ → Module.End R M}

theorem Good.tail {L : ℕ} (h : Good e U N (L + 1)) :
    Good e (fun i => U (i + 1)) (fun i => N (i + 1)) L :=
  ⟨fun i hi => h.braid _ (by omega), fun i j hij hj => h.comm _ _ (by omega) (by omega),
    fun i hi => h.kill _ (by omega), fun i hi => h.pass _ (by omega),
    fun i j hij hj => h.far _ _ (by omega) (by omega), fun i j hij hj => h.far' _ _ (by omega) (by omega)⟩

/-- The relations of the first `j - 1` elements of `N`. -/
def span (N : ℕ → Module.End R M) (j : ℕ) : Submodule R M :=
  ⨆ i : ℕ, ⨆ _ : i + 1 < j, LinearMap.range (N i)

theorem mem_span {j i : ℕ} (hi : i + 1 < j) (v : M) : N i v ∈ span N j :=
  mem_iSup_of_mem i (mem_iSup_of_mem hi ⟨v, rfl⟩)

theorem span_le {j : ℕ} {W : Submodule R M} (h : ∀ i, i + 1 < j → ∀ v, N i v ∈ W) : span N j ≤ W :=
  iSup_le fun i => iSup_le fun hi => by rintro _ ⟨v, rfl⟩; exact h i hi v

theorem span_mono {i j : ℕ} (h : i ≤ j) : span N i ≤ span N j := span_le fun _ hl v => mem_span (by omega) v

theorem span_comap {D : Module.End R M} {j : ℕ} (hc : ∀ i, i + 1 < j → Commute D (N i)) :
    span N j ≤ (span N j).comap D :=
  span_le fun i hi v => by
    rw [mem_comap, show D (N i v) = N i (D v) from LinearMap.congr_fun (hc i hi).eq v]
    exact mem_span hi _

theorem split_one_succ (e : R) (j : ℕ) (U : ℕ → Module.End R M) :
    split 1 e (j + 1) U = 1 + e • (U 0 * split 1 e j fun i => U (i + 1)) := by
  rw [split_succ, one_pow, one_smul]

/-- The splitting respects the relations. -/
theorem split_mem (he : e * e = 1) : ∀ {j : ℕ} {U N : ℕ → Module.End R M}, Good e U N (j - 1) →
    ∀ i, i + 1 < j → ∀ v, split 1 e j U (N i v) ∈ span (fun i => N (i + 1)) (j - 1)
  | 0, _, _, _, i, hi, _ => by omega
  | 1, _, _, _, i, hi, _ => by omega
  | j + 2, U, N, h, 0, _, v => by
    have hc : Commute (N 0) (split 1 e j fun i => U (i + 2)) :=
      commute_split fun i hi => h.far' 0 (i + 2) (by omega) (by omega)
    have e1 : split 1 e (j + 2) U * N 0 = U 0 * U 1 * N 0 * split 1 e j fun i => U (i + 2) := by
      have e2 : split 1 e (j + 2) U = (1 + e • U 0) + U 0 * U 1 * split 1 e j fun i => U (i + 2) := by
        rw [split_one_succ, split_one_succ]
        simp only [mul_add, mul_one, mul_smul_comm, smul_add, smul_smul, he, one_smul, mul_assoc, Nat.zero_add]
        abel
      rw [e2, add_mul, h.kill 0 (by omega), zero_add, mul_assoc, ← hc.eq]
      simp only [mul_assoc]
    change (split 1 e (j + 2) U * N 0) v ∈ _
    rw [e1]
    rcases j with _ | j
    · simp
    · rw [h.pass 0 (by omega)]
      exact mem_span (N := fun i => N (i + 1)) (i := 0) (by omega) _
  | j + 2, U, N, h, i + 1, hi, v => by
    have ih := split_mem he (j := j + 1) (U := fun i => U (i + 1)) (N := fun i => N (i + 1))
      (h.tail (L := j)) i (by omega) v
    have h0 : span (fun i => N (i + 2)) j ≤ (span (fun i => N (i + 1)) (j + 1)).comap (U 0) :=
      span_le fun l hl u => by
        rw [mem_comap, show U 0 (N (l + 2) u) = N (l + 2) (U 0 u) from
          LinearMap.congr_fun (h.far 0 (l + 2) (by omega) (by omega)) u]
        exact mem_span (N := fun i => N (i + 1)) (i := l + 1) (by omega) _
    rw [split_one_succ]
    exact add_mem (mem_span (N := fun i => N (i + 1)) (i := i) (by omega) v) (smul_mem _ _ (h0 ih))

/-- Two splittings in a row factor through `1 + e U₀`. -/
theorem split_mul_split (he : e * e = 1) : ∀ {j : ℕ} {U N : ℕ → Module.End R M}, Good e U N j →
    ∃ X, (split 1 e j fun i => U (i + 1)) * split 1 e (j + 1) U = (1 + e • U 0) * X
  | 0, _, _, _ => ⟨0, by simp⟩
  | 1, U, _, _ => ⟨1, by rw [split_one, split_one_succ, split_one]; simp⟩
  | j + 2, U, N, h => by
    obtain ⟨X, hX⟩ := split_mul_split he (h.tail (L := j + 1))
    have hc : Commute (U 0) (split 1 e (j + 1) fun i => U (i + 2)) :=
      commute_split fun i hi => h.comm 0 (i + 2) (by omega) (by omega)
    have hb := h.braid 0 (by omega)
    simp only [zero_add] at hb
    set E := split 1 e (j + 2) fun i => U (i + 1) with hE
    change split 1 e (j + 1) (fun i => U (i + 2)) * E = (1 + e • U 1) * X at hX
    set E' := split 1 e (j + 1) fun i => U (i + 2) with hE'
    have e1 : E = 1 + e • (U 1 * E') := split_one_succ _ _ _
    have e2 : E * (U 0 * E) = U 0 * E + e • ((1 + e • U 0) * (U 1 * U 0 * X)) := by
      have e3 : E * (U 0 * E) = (1 + e • (U 1 * E')) * (U 0 * E) := congrArg (· * (U 0 * E)) e1
      rw [e3, add_mul, one_mul, smul_mul_assoc]
      congr 2
      calc U 1 * E' * (U 0 * E) = U 1 * (E' * U 0) * E := by simp only [mul_assoc]
        _ = U 1 * U 0 * (E' * E) := by rw [← hc.eq]; simp only [mul_assoc]
        _ = U 1 * U 0 * X + e • (U 1 * U 0 * U 1 * X) := by
          rw [hX]; simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_assoc]
        _ = _ := by rw [← hb]; simp only [add_mul, smul_mul_assoc, one_mul, mul_assoc]
    refine ⟨E + U 1 * U 0 * X, ?_⟩
    rw [split_one_succ, mul_add, mul_one, mul_smul_comm, e2, mul_add]
    simp only [smul_add, smul_smul, he, one_smul, add_mul, one_mul, smul_mul_assoc]
    abel

end Split

/-! ### Two commuting rows -/

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- **Two rows of crossings** on `n` strands that commute with each other and have the same parameter `h`. -/
structure Two (h : R) (s t : ℕ → Module.End R M) (n : ℕ) : Prop where
  quad : ∀ i, i + 1 < n → s i * s i = h • s i + 1
  quad' : ∀ i, i + 1 < n → t i * t i = h • t i + 1
  braid : ∀ i, i + 2 < n → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)
  braid' : ∀ i, i + 2 < n → t i * t (i + 1) * t i = t (i + 1) * t i * t (i + 1)
  comm : ∀ i j, i + 1 < j → j + 1 < n → s i * s j = s j * s i
  comm' : ∀ i j, i + 1 < j → j + 1 < n → t i * t j = t j * t i
  cross : ∀ i j, i + 1 < n → j + 1 < n → s i * t j = t j * s i

variable (h : R) (s t : ℕ → Module.End R M)

/-- The crossing behind `d`. -/
def down (i : ℕ) : Module.End R M := s i * (t i - h • 1)

/-- The crossing behind `∂`. -/
def up (i : ℕ) : Module.End R M := s i * t i

/-- The relation of the symmetric side. -/
def sym (i : ℕ) : Module.End R M := t i - s i

/-- The relation of the exterior side. -/
def ext (i : ℕ) : Module.End R M := t i + s i - h • 1

variable {h s t} {n : ℕ}

section Identities

variable {A : Type*} [Ring A] [Algebra R A]

theorem word_pass {x y u v : A} (hx : x * y * x = y * x * y) (hu : u * v * u = v * u * v)
    (xu : x * u = u * x) (xv : x * v = v * x) (yu : y * u = u * y) (yv : y * v = v * y) :
    x * u * (y * v) * u = v * (x * u * (y * v)) ∧ x * u * (y * v) * x = y * (x * u * (y * v)) := by
  have e : x * u * (y * v) = x * y * (u * v) := by
    rw [mul_assoc, ← mul_assoc u y v, ← yu]; simp only [mul_assoc]
  have cu : Commute v (x * y) := (show Commute v x from xv.symm).mul_right yv.symm
  have cx : Commute x (u * v) := (show Commute x u from xu).mul_right xv
  rw [e]
  constructor
  · rw [mul_assoc, hu, mul_assoc v u v, ← mul_assoc (x * y) v, ← cu.eq]; simp only [mul_assoc]
  · rw [mul_assoc, ← cx.eq, ← mul_assoc, hx]; simp only [mul_assoc]

end Identities

theorem shift_quad {x : Module.End R M} (hx : x * x = h • x + 1) : x * (x - h • 1) = 1 := by
  rw [mul_sub, hx, mul_smul_comm, mul_one]; abel

theorem shift_quad' {x : Module.End R M} (hx : x * x = h • x + 1) : (x - h • 1) * x = 1 := by
  rw [sub_mul, hx, smul_mul_assoc, one_mul]; abel

theorem shift_braid {u v : Module.End R M} (hu : u * u = h • u + 1) (hv : v * v = h • v + 1)
    (b : u * v * u = v * u * v) :
    (u - h • 1) * (v - h • 1) * (u - h • 1) = (v - h • 1) * (u - h • 1) * (v - h • 1) := by
  have b' : u * (v * u) = v * (u * v) := by simpa only [mul_assoc] using b
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub, hu, hv, b', smul_add,
    mul_assoc]
  abel

theorem shift_comm {x y : Module.End R M} (c : x * y = y * x) : x * (y - h • 1) = (y - h • 1) * x := by
  rw [mul_sub, sub_mul, c, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]

/-- The crossings of the exterior side, from the strand `p` on. -/
theorem Two.good_ext (H : Two h s t n) {p L : ℕ} (hL : p + L < n) :
    Good (-1 : R) (fun i => down h s t (p + i)) (fun i => ext h s t (p + i)) L := by
  have sc : ∀ i j, i + 1 < n → j + 1 < n → s i * (t j - h • 1) = (t j - h • 1) * s i :=
    fun i j hi hj => shift_comm (H.cross i j hi hj)
  have w : ∀ i, i + 2 < n → _ := fun i hi =>
    word_pass (H.braid i hi) (shift_braid (H.quad' i (by omega)) (H.quad' (i + 1) (by omega)) (H.braid' i hi))
      (sc i i (by omega) (by omega)) (sc i (i + 1) (by omega) (by omega)) (sc (i + 1) i (by omega) (by omega))
      (sc (i + 1) (i + 1) (by omega) (by omega))
  have tt : ∀ i j, i + 1 < j → j + 1 < n → (t i - h • 1) * (t j - h • 1) = (t j - h • 1) * (t i - h • 1) :=
    fun i j hij hj => shift_comm (shift_comm (H.comm' i j hij hj).symm).symm
  have dx : ∀ i j, i + 1 < n → j + 1 < n → s i * s j = s j * s i →
      (t i - h • 1) * (t j - h • 1) = (t j - h • 1) * (t i - h • 1) →
      Commute (down h s t i) (s j) ∧ Commute (down h s t i) (t j - h • 1) := fun i j hi hj a b =>
    ⟨(show Commute (s i) (s j) from a).mul_left (sc j i hj hi).symm,
      (show Commute (s i) (t j - h • 1) from sc i j hi hj).mul_left b⟩
  have ee : ∀ i, ext h s t i = (t i - h • 1) + s i := fun i => by rw [ext]; abel
  refine ⟨fun i hi => ?_, fun i j hij hj => ?_, fun i hi => ?_, fun i hi => ?_, fun i j hij hj => ?_,
    fun i j hij hj => ?_⟩
  · obtain ⟨a, b⟩ := w (p + i) (by omega)
    change down h s t (p + i) * down h s t (p + i + 1) * (s (p + i) * (t (p + i) - h • 1)) = _
    rw [← mul_assoc, show down h s t (p + i) * down h s t (p + i + 1) * s (p + i) = _ from b, mul_assoc, a]
    simp only [down, mul_assoc]; rfl
  · obtain ⟨a, b⟩ := dx (p + i) (p + j) (by omega) (by omega) (H.comm _ _ (by omega) (by omega))
      (tt _ _ (by omega) (by omega))
    exact (a.mul_right b).eq
  · have q := shift_quad (H.quad' (p + i) (by omega))
    have q' := shift_quad' (H.quad (p + i) (by omega))
    have q2 := shift_quad (H.quad (p + i) (by omega))
    have q3 := shift_quad' (H.quad' (p + i) (by omega))
    have c := sc (p + i) (p + i) (by omega) (by omega)
    have e1 : down h s t (p + i) * ext h s t (p + i) = ext h s t (p + i) := by
      have f1 : down h s t (p + i) * t (p + i) = s (p + i) := by rw [down, mul_assoc, q3, mul_one]
      have f2 : down h s t (p + i) * (s (p + i) - h • 1) = t (p + i) - h • 1 := by
        rw [down, c, mul_assoc, q2, mul_one]
      have f3 : ext h s t (p + i) = t (p + i) + (s (p + i) - h • 1) := by rw [ext]; abel
      rw [f3, mul_add, f1, f2]; abel
    rw [add_mul, one_mul, smul_mul_assoc, e1, neg_one_smul, add_neg_cancel]
  · obtain ⟨a, b⟩ := w (p + i) (by omega)
    change down h s t (p + i) * down h s t (p + i + 1) * ext h s t (p + i) =
      ext h s t (p + i + 1) * (down h s t (p + i) * down h s t (p + i + 1))
    rw [ee, ee, mul_add, add_mul]
    exact congrArg₂ (· + ·) a b
  · obtain ⟨a, b⟩ := dx (p + i) (p + j) (by omega) (by omega) (H.comm _ _ (by omega) (by omega))
      (tt _ _ (by omega) (by omega))
    rw [ee]; exact (b.add_right a).eq
  · obtain ⟨a, b⟩ := dx (p + j) (p + i) (by omega) (by omega) (H.comm _ _ (by omega) (by omega)).symm
      (tt _ _ (by omega) (by omega)).symm
    rw [ee]; exact (b.add_right a).eq.symm

/-- The crossings of the symmetric side, the last one first. -/
theorem Two.good_sym (H : Two h s t n) {p : ℕ} (hp : p < n) :
    Good (1 : R) (fun i => up s t (p - 1 - i)) (fun i => sym s t (p - 1 - i)) p := by
  have w : ∀ i, i + 2 < n → _ := fun i hi =>
    word_pass (H.braid i hi).symm (H.braid' i hi).symm
      (H.cross (i + 1) (i + 1) (by omega) (by omega)) (H.cross (i + 1) i (by omega) (by omega))
      (H.cross i (i + 1) (by omega) (by omega)) (H.cross i i (by omega) (by omega))
  have dx : ∀ i j, i + 1 < n → j + 1 < n → s i * s j = s j * s i → t i * t j = t j * t i →
      Commute (up s t i) (s j) ∧ Commute (up s t i) (t j) := fun i j hi hj a b =>
    ⟨(show Commute (s i) (s j) from a).mul_left (H.cross j i hj hi).symm,
      (show Commute (s i) (t j) from H.cross i j hi hj).mul_left b⟩
  refine ⟨fun i hi => ?_, fun i j hij hj => ?_, fun i hi => ?_, fun i hi => ?_, fun i j hij hj => ?_,
    fun i j hij hj => ?_⟩
  · obtain ⟨k, hk⟩ : ∃ k, p = k + i + 2 := ⟨p - i - 2, by omega⟩
    have e1 : p - 1 - i = k + 1 := by omega
    have e2 : p - 1 - (i + 1) = k := by omega
    obtain ⟨a, b⟩ := w k (by omega)
    simp only [e1, e2]
    change up s t (k + 1) * up s t k * (s (k + 1) * t (k + 1)) = _
    rw [← mul_assoc, show up s t (k + 1) * up s t k * s (k + 1) = _ from b, mul_assoc, a]
    simp only [up, mul_assoc]
  · obtain ⟨a, b⟩ := dx (p - 1 - i) (p - 1 - j) (by omega) (by omega) (H.comm _ _ (by omega) (by omega)).symm
      (H.comm' _ _ (by omega) (by omega)).symm
    exact (a.mul_right b).eq
  · have q := H.quad (p - 1 - i) (by omega)
    have q' := H.quad' (p - 1 - i) (by omega)
    have c := H.cross (p - 1 - i) (p - 1 - i) (by omega) (by omega)
    have e1 : up s t (p - 1 - i) * sym s t (p - 1 - i) = -sym s t (p - 1 - i) := by
      have f1 : up s t (p - 1 - i) * t (p - 1 - i) = h • up s t (p - 1 - i) + s (p - 1 - i) := by
        rw [up, mul_assoc, q', mul_add, mul_smul_comm, mul_one]
      have f2 : up s t (p - 1 - i) * s (p - 1 - i) = h • up s t (p - 1 - i) + t (p - 1 - i) := by
        rw [up, c, mul_assoc, q, mul_add, mul_smul_comm, mul_one]
      rw [sym, mul_sub, f1, f2]; abel
    rw [one_smul, add_mul, one_mul, e1, add_neg_cancel]
  · obtain ⟨k, hk⟩ : ∃ k, p = k + i + 2 := ⟨p - i - 2, by omega⟩
    have e1 : p - 1 - i = k + 1 := by omega
    have e2 : p - 1 - (i + 1) = k := by omega
    obtain ⟨a, b⟩ := w k (by omega)
    simp only [e1, e2]
    change up s t (k + 1) * up s t k * (t (k + 1) - s (k + 1)) = (t k - s k) * (up s t (k + 1) * up s t k)
    rw [mul_sub, sub_mul]
    exact congrArg₂ (· - ·) a b
  · obtain ⟨a, b⟩ := dx (p - 1 - i) (p - 1 - j) (by omega) (by omega) (H.comm _ _ (by omega) (by omega)).symm
      (H.comm' _ _ (by omega) (by omega)).symm
    exact (b.sub_right a).eq
  · obtain ⟨a, b⟩ := dx (p - 1 - j) (p - 1 - i) (by omega) (by omega) (H.comm _ _ (by omega) (by omega))
      (H.comm' _ _ (by omega) (by omega))
    exact (b.sub_right a).eq.symm

/-! ### The spaces and the two maps -/

variable (h s t)

/-- The relations of `K p j`. -/
def relK (p j : ℕ) : Submodule R M := span (sym s t) p ⊔ span (fun i => ext h s t (p + i)) j

/-- **The space `K p j`**: `p` strands of the product on the symmetric side, `j` on the exterior side. -/
abbrev K (p j : ℕ) := M ⧸ relK h s t p j

/-- The operator behind `d`. -/
def dOp (p j : ℕ) : Module.End R M := split 1 (-1 : R) (j + 1) fun i => down h s t (p + i)

/-- The operator behind `∂`. -/
def delOp (p : ℕ) : Module.End R M := split 1 (1 : R) (p + 1) fun i => up s t (p - 1 - i)

variable {h s t}

theorem span_rev (N : ℕ → Module.End R M) (p : ℕ) : span (fun i => N (p - 1 - i)) (p + 1) = span N (p + 1) := by
  refine le_antisymm (span_le fun i hi v => mem_span (by omega) v) (span_le fun i hi v => ?_)
  have := mem_span (N := fun i => N (p - 1 - i)) (j := p + 1) (i := p - 1 - i) (by omega) v
  rwa [show p - 1 - (p - 1 - i) = i by omega] at this

theorem span_rev_tail (N : ℕ → Module.End R M) (p : ℕ) : span (fun i => N (p - 1 - (i + 1))) p = span N p := by
  refine le_antisymm (span_le fun i hi v => mem_span (by omega) v) (span_le fun i hi v => ?_)
  have := mem_span (N := fun i => N (p - 1 - (i + 1))) (j := p) (i := p - 2 - i) (by omega) v
  rwa [show p - 1 - (p - 2 - i + 1) = i by omega] at this

/-- Crossings of distant strands commute, in both rows. -/
theorem Two.far (H : Two h s t n) {i j : ℕ} (hij : i + 1 < j) (hj : j + 1 < n) :
    Commute (s i) (s j) ∧ Commute (s i) (t j) ∧ Commute (t i) (s j) ∧ Commute (t i) (t j) :=
  ⟨H.comm i j hij hj, H.cross i j (by omega) hj, (H.cross j i hj (by omega)).symm, H.comm' i j hij hj⟩

theorem dOp_commute {p j : ℕ} (hn : p + j < n) {x : Module.End R M}
    (hx : ∀ i, p ≤ i → i + 1 < n → Commute x (s i) ∧ Commute x (t i)) : Commute x (dOp h s t p j) :=
  commute_split fun i hi => ((hx (p + i) (by omega) (by omega)).1).mul_right
    (((hx (p + i) (by omega) (by omega)).2).sub_right ((Commute.one_right x).smul_right h))

theorem delOp_commute {p : ℕ} {x : Module.End R M}
    (hx : ∀ i, i + 1 ≤ p → Commute x (s i) ∧ Commute x (t i)) : Commute x (delOp s t p) :=
  commute_split fun i hi => ((hx (p - 1 - i) (by omega)).1).mul_right ((hx (p - 1 - i) (by omega)).2)

theorem dOp_le (H : Two h s t n) {p j : ℕ} (hn : p + j < n) :
    relK h s t p (j + 1) ≤ (relK h s t (p + 1) j).comap (dOp h s t p j) := by
  refine sup_le ?_ (span_le fun i hi v => mem_sup_right ?_)
  · refine (span_comap fun i hi => ?_).trans (comap_mono ((span_mono (Nat.le_succ p)).trans le_sup_left))
    refine (dOp_commute hn fun l hl hl' => ?_).symm
    obtain ⟨a, b, c, d⟩ := H.far (i := i) (j := l) (by omega) hl'
    exact ⟨c.sub_left a, d.sub_left b⟩
  · have h1 := split_mem (by ring) (j := j + 1) (H.good_ext (p := p) (L := j) hn) i hi v
    simpa only [dOp, add_assoc, add_comm 1, Nat.add_sub_cancel] using h1

theorem delOp_le (H : Two h s t n) {p j : ℕ} (hn : p + j < n) :
    relK h s t (p + 1) j ≤ (relK h s t p (j + 1)).comap (delOp s t p) := by
  refine sup_le ?_ (span_le fun i hi v => ?_)
  · rw [← span_rev]
    refine span_le fun i hi v => mem_sup_left ?_
    have h1 := split_mem (by ring) (j := p + 1) (H.good_sym (p := p) (by omega)) i hi v
    rw [Nat.add_sub_cancel, span_rev_tail] at h1
    exact h1
  · have c : Commute (ext h s t (p + 1 + i)) (delOp s t p) := delOp_commute fun l hl => by
      obtain ⟨a, b, c, d⟩ := H.far (i := l) (j := p + 1 + i) (by omega) (by omega)
      exact ⟨((b.symm.add_left a.symm).sub_left ((Commute.one_left _).smul_left h)),
        ((d.symm.add_left c.symm).sub_left ((Commute.one_left _).smul_left h))⟩
    rw [mem_comap, show delOp s t p (ext h s t (p + 1 + i) v) = ext h s t (p + 1 + i) (delOp s t p v) from
      (LinearMap.congr_fun c.eq v).symm]
    refine mem_sup_right ?_
    have := mem_span (N := fun i => ext h s t (p + i)) (j := j + 1) (i := i + 1) (by omega) (delOp s t p v)
    rwa [show p + (i + 1) = p + 1 + i by omega] at this

/-- **The map `d`**: one strand moves from the exterior side to the symmetric side. -/
def d (H : Two h s t n) (p j : ℕ) (hn : p + j < n) : K h s t p (j + 1) →ₗ[R] K h s t (p + 1) j :=
  mapQ _ _ (dOp h s t p j) (dOp_le H hn)

/-- **The map `∂`**: one strand moves from the symmetric side to the exterior side. -/
def del (H : Two h s t n) (p j : ℕ) (hn : p + j < n) : K h s t (p + 1) j →ₗ[R] K h s t p (j + 1) :=
  mapQ _ _ (delOp s t p) (delOp_le H hn)

/-- `d ∘ d = 0`. -/
theorem d_d (H : Two h s t n) {p j : ℕ} (hn : p + 1 + j < n) :
    d H (p + 1) j hn ∘ₗ d H p (j + 1) (by omega) = 0 := by
  refine linearMap_qext _ (LinearMap.ext fun v => (Submodule.Quotient.mk_eq_zero _).2 ?_)
  obtain ⟨X, hX⟩ := split_mul_split (by ring) (j := j + 1) (H.good_ext (p := p) (L := j + 1) (by omega))
  have e1 : dOp h s t (p + 1) j = split 1 (-1 : R) (j + 1) fun i => down h s t (p + (i + 1)) := by
    unfold dOp; congr 1; funext i; congr 1; omega
  have e2 := LinearMap.congr_fun hX v
  rw [← e1] at e2
  have e3 : (1 + (-1 : R) • down h s t (p + 0) : Module.End R M) = sym s t p * (t p - h • 1) := by
    have q := shift_quad (H.quad' p (by omega))
    rw [sym, sub_mul, q, neg_one_smul, Nat.add_zero, down]; abel
  rw [e3] at e2
  rw [show dOp h s t (p + 1) j (dOp h s t p (j + 1) v) = sym s t p (((t p - h • 1) * X) v) from e2]
  exact mem_sup_left (mem_span (by omega) _)

/-- `∂ ∘ ∂ = 0`. -/
theorem del_del (H : Two h s t n) {p j : ℕ} (hn : p + 1 + j < n) :
    del H p (j + 1) (by omega) ∘ₗ del H (p + 1) j hn = 0 := by
  refine linearMap_qext _ (LinearMap.ext fun v => (Submodule.Quotient.mk_eq_zero _).2 ?_)
  obtain ⟨X, hX⟩ := split_mul_split (by ring) (j := p + 1) (H.good_sym (p := p + 1) (by omega))
  have e1 : delOp s t p = split 1 (1 : R) (p + 1) fun i => up s t (p + 1 - 1 - (i + 1)) := by
    unfold delOp; congr 1; funext i; congr 1; omega
  have e2 := LinearMap.congr_fun hX v
  rw [← e1] at e2
  have e3 : (1 + (1 : R) • up s t (p + 1 - 1 - 0) : Module.End R M) = ext h s t p * s p := by
    have c := H.cross p p (by omega) (by omega)
    rw [ext, sub_mul, add_mul, H.quad p (by omega), ← c, one_smul, smul_mul_assoc, one_mul,
      show p + 1 - 1 - 0 = p by omega, up]
    abel
  rw [e3] at e2
  rw [show delOp s t p (delOp s t (p + 1) v) = ext h s t p ((s p * X) v) from e2]
  exact mem_sup_right (mem_span (N := fun i => ext h s t (p + i)) (i := 0) (by omega) _)

/-! ### The bracket -/

variable (s)

/-- `x + s (p-2) x s (p-2) + …`: `x` carried through the first `p` strands. -/
def wrapDown : ℕ → Module.End R M → Module.End R M
  | 0, _ => 0
  | p + 1, x => x + wrapDown p (s (p - 1) * x * s (p - 1))

/-- `x + s p x s p + …`: `x` carried through the `j` strands from the strand `p` on. -/
def wrapUp : ℕ → ℕ → Module.End R M → Module.End R M
  | _, 0, _ => 0
  | p, j + 1, x => x + wrapUp (p + 1) j (s p * x * s p)

/-- **The Jucys–Murphy elements** of the row `s`. -/
def J : ℕ → Module.End R M
  | 0 => 1
  | i + 1 => s i * J i * s i

/-- Their sum over `n` strands. -/
def jmSum (n : ℕ) : Module.End R M := ∑ i ∈ Finset.range n, J s i

variable {s}

theorem wrapDown_add : ∀ (p : ℕ) (x y : Module.End R M), wrapDown s p (x + y) = wrapDown s p x + wrapDown s p y
  | 0, _, _ => by simp [wrapDown]
  | p + 1, x, y => by rw [wrapDown, mul_add, add_mul, wrapDown_add p, wrapDown, wrapDown]; abel

theorem wrapDown_smul (r : R) : ∀ (p : ℕ) (x : Module.End R M), wrapDown s p (r • x) = r • wrapDown s p x
  | 0, _ => by simp [wrapDown]
  | p + 1, x => by rw [wrapDown, mul_smul_comm, smul_mul_assoc, wrapDown_smul r p, wrapDown, smul_add]

theorem wrapUp_add : ∀ (j p : ℕ) (x y : Module.End R M), wrapUp s p j (x + y) = wrapUp s p j x + wrapUp s p j y
  | 0, _, _, _ => by simp [wrapUp]
  | j + 1, p, x, y => by rw [wrapUp, mul_add, add_mul, wrapUp_add j, wrapUp, wrapUp]; abel

theorem wrapUp_smul (r : R) : ∀ (j p : ℕ) (x : Module.End R M), wrapUp s p j (r • x) = r • wrapUp s p j x
  | 0, _, _ => by simp [wrapUp]
  | j + 1, p, x => by rw [wrapUp, mul_smul_comm, smul_mul_assoc, wrapUp_smul r j, wrapUp, smul_add]

/-- What commutes with the later crossings passes through `wrapUp`. -/
theorem wrapUp_sandwich {z : Module.End R M} : ∀ {j p : ℕ}, (∀ i, p ≤ i → i + 1 < p + j → Commute z (s i)) →
    ∀ x, z * wrapUp s p j x * z = wrapUp s p j (z * x * z)
  | 0, _, _, _ => by simp [wrapUp]
  | 1, p, _, x => by simp [wrapUp]
  | j + 2, p, hz, x => by
    have c : Commute z (s p) := hz p le_rfl (by omega)
    have e : z * (s p * x * s p) * z = s p * (z * x * z) * s p := by
      calc z * (s p * x * s p) * z = z * s p * x * (s p * z) := by simp only [mul_assoc]
        _ = s p * z * x * (z * s p) := by rw [c.eq]
        _ = _ := by simp only [mul_assoc]
    rw [wrapUp, mul_add, add_mul, wrapUp_sandwich (fun i hi hi' => hz i (by omega) (by omega)), e]
    rfl

/-- `wrapUp` from the first strand on gives the Jucys–Murphy elements. -/
theorem wrapUp_J : ∀ j p : ℕ, wrapUp s p j (J s p) = ∑ i ∈ Finset.range j, J s (p + i)
  | 0, _ => by simp [wrapUp]
  | j + 1, p => by
    rw [wrapUp, Finset.sum_range_succ', add_comm, Nat.add_zero, show s p * J s p * s p = J s (p + 1) from rfl,
      wrapUp_J j (p + 1)]
    simp only [show ∀ i, p + 1 + i = p + (i + 1) from fun i => by omega, Nat.add_zero]

theorem wrapUp_one (n : ℕ) : wrapUp s 0 n 1 = jmSum s n := by
  have := wrapUp_J (s := s) n 0
  simp only [Nat.zero_add] at this
  exact this

/-- The sum of the three kinds of terms: pairs on the left, pairs on the right, mixed pairs. -/
def three (h : R) (s : ℕ → Module.End R M) (p j : ℕ) : Module.End R M :=
  wrapDown s p 1 + wrapUp s p j 1 + h • wrapDown s p (wrapUp s p j (s (p - 1)))

/-- It does not depend on where the row is cut. -/
theorem three_step (H : Two h s t n) {p j : ℕ} (hn : p + 1 + j < n) :
    three h s (p + 1 + 1) j = three h s (p + 1) (j + 1) := by
  have qp := H.quad p (by omega)
  have b : s p * wrapUp s (p + 2) j (s (p + 1)) * s p = wrapUp s (p + 2) j (s (p + 1) * s p * s (p + 1)) := by
    rw [wrapUp_sandwich fun i hi hi' => H.comm p i (by omega) (by omega)]
    rcases j with _ | j
    · simp [wrapUp]
    · rw [H.braid p (by omega)]
  have a1 : wrapDown s (p + 1 + 1) 1 = 1 + (h • wrapDown s (p + 1) (s p) + wrapDown s (p + 1) 1) := by
    rw [wrapDown, mul_one, Nat.add_sub_cancel, qp, wrapDown_add, wrapDown_smul]
  have a2 : wrapUp s (p + 1) (j + 1) 1 = 1 + (h • wrapUp s (p + 2) j (s (p + 1)) + wrapUp s (p + 2) j 1) := by
    rcases j with _ | j
    · simp [wrapUp]
    · rw [wrapUp, mul_one, H.quad (p + 1) (by omega), wrapUp_add, wrapUp_smul]
  have a3 : wrapDown s (p + 1 + 1) (wrapUp s (p + 1 + 1) j (s (p + 1 + 1 - 1))) =
      wrapUp s (p + 2) j (s (p + 1)) + wrapDown s (p + 1) (wrapUp s (p + 2) j (s (p + 1) * s p * s (p + 1))) := by
    rw [wrapDown]
    change wrapUp s (p + 2) j (s (p + 1)) + wrapDown s (p + 1) (s p * wrapUp s (p + 2) j (s (p + 1)) * s p) = _
    rw [b]
  have a4 : wrapDown s (p + 1) (wrapUp s (p + 1) (j + 1) (s (p + 1 - 1))) =
      wrapDown s (p + 1) (s p) + wrapDown s (p + 1) (wrapUp s (p + 2) j (s (p + 1) * s p * s (p + 1))) := by
    rw [wrapUp, wrapDown_add]; rfl
  rw [three, three, a1, a2, a3, a4, smul_add, smul_add]
  abel

theorem three_one (H : Two h s t n) {j : ℕ} (hn : j + 1 ≤ n) : three h s 1 j = jmSum s (j + 1) := by
  rw [← wrapUp_one]
  have e : wrapUp s 0 (j + 1) 1 = 1 + (h • wrapUp s 1 j (s 0) + wrapUp s 1 j 1) := by
    rcases j with _ | j
    · simp [wrapUp]
    · rw [wrapUp, mul_one, H.quad 0 (by omega), wrapUp_add, wrapUp_smul]
  rw [e, three]
  simp only [wrapDown, add_zero, Nat.sub_self]
  abel

theorem three_eq (H : Two h s t n) : ∀ {p j : ℕ}, p + 1 + j ≤ n → three h s (p + 1) j = jmSum s (p + 1 + j)
  | 0, j, hn => by rw [three_one H (by omega), Nat.zero_add, add_comm]
  | p + 1, j, hn => by rw [three_step H (by omega), three_eq H (by omega)]; congr 1; omega

/-- On the symmetric side `∂` is `wrapDown`. -/
theorem delOp_mem (H : Two h s t n) : ∀ {p : ℕ}, p < n → ∀ {x : Module.End R M},
    (∀ i, i + 1 ≤ p → Commute x (t i)) → ∀ v,
      x (delOp s t p v) - wrapDown s (p + 1) x v ∈ span (sym s t) (p + 1)
  | 0, _, x, _, v => by simp [delOp, wrapDown]
  | p + 1, hp, x, hx, v => by
    have e : delOp s t (p + 1) = 1 + s p * t p * delOp s t p := by
      rw [delOp, split_one_succ, one_smul]
      have : (fun i => up s t (p + 1 - 1 - (i + 1))) = fun i => up s t (p - 1 - i) := by funext i; congr 1; omega
      rw [this]; rfl
    have ct : Commute (s p * x * s p) (t p) :=
      ((show Commute (s p) (t p) from H.cross p p (by omega) (by omega)).mul_left (hx p le_rfl)).mul_left
        (H.cross p p (by omega) (by omega))
    have ih := span_mono (Nat.le_succ (p + 1)) (delOp_mem H (p := p) (by omega) (x := s p * x * s p)
      (fun i hi => by
        have c : Commute (s p) (t i) := H.cross p i (by omega) (by omega)
        exact (c.mul_left (hx i (by omega))).mul_left c) v)
    have m := mem_span (N := sym s t) (j := p + 1 + 1) (i := p) (by omega) ((x * s p * delOp s t p) v)
    have key : x * delOp s t (p + 1) = x + sym s t p * (x * s p * delOp s t p) + s p * x * s p * delOp s t p := by
      have c1 : x * (s p * t p) = t p * (x * s p) := by
        rw [show s p * t p = t p * s p from H.cross p p (by omega) (by omega), ← mul_assoc, (hx p le_rfl).eq, mul_assoc]
      rw [e, mul_add, mul_one, ← mul_assoc x, c1, sym, sub_mul]
      simp only [mul_assoc]; abel
    have := add_mem m ih
    refine (congrArg (· ∈ span (sym s t) (p + 1 + 1)) ?_).mp this
    rw [show x (delOp s t (p + 1) v) = (x * delOp s t (p + 1)) v from rfl, key,
      show wrapDown s (p + 1 + 1) x = x + wrapDown s (p + 1) (s p * x * s p) from rfl]
    simp only [LinearMap.add_apply, Module.End.mul_apply]
    abel

/-- On the exterior side `d` is `wrapUp`. -/
theorem dOp_mem (H : Two h s t n) : ∀ {j p : ℕ}, p + j < n → ∀ {x : Module.End R M},
    (∀ i, p ≤ i → i + 1 < n → Commute x (t i)) → ∀ v,
      x (dOp h s t p j v) - wrapUp s p (j + 1) x v ∈ span (fun i => ext h s t (p + i)) (j + 1)
  | 0, p, _, x, _, v => by simp [dOp, wrapUp]
  | j + 1, p, hp, x, hx, v => by
    have e : dOp h s t p (j + 1) = 1 - s p * (t p - h • 1) * dOp h s t (p + 1) j := by
      rw [dOp, split_one_succ, neg_one_smul, ← sub_eq_add_neg]
      have : (fun i => down h s t (p + (i + 1))) = fun i => down h s t (p + 1 + i) := by funext i; congr 1; omega
      rw [this]; rfl
    have ih := dOp_mem H (j := j) (p := p + 1) (by omega) (x := s p * x * s p)
      (fun i hi hi' => by
        have c : Commute (s p) (t i) := H.cross p i (by omega) (by omega)
        exact (c.mul_left (hx i (by omega) hi')).mul_left c) v
    have sub : span (fun i => ext h s t (p + 1 + i)) (j + 1) ≤ span (fun i => ext h s t (p + i)) (j + 1 + 1) :=
      span_le fun i hi v => by
        have := mem_span (N := fun i => ext h s t (p + i)) (j := j + 1 + 1) (i := i + 1) (by omega) v
        rwa [show p + (i + 1) = p + 1 + i by omega] at this
    have m := mem_span (N := fun i => ext h s t (p + i)) (j := j + 1 + 1) (i := 0) (by omega)
      ((x * s p * dOp h s t (p + 1) j) v)
    have key : x * dOp h s t p (j + 1) = x - ext h s t p * (x * s p * dOp h s t (p + 1) j)
        + s p * x * s p * dOp h s t (p + 1) j := by
      have c0 : Commute x (t p - h • 1) := (hx p le_rfl (by omega)).sub_right ((Commute.one_right x).smul_right h)
      have c1 : x * (s p * (t p - h • 1)) = (t p - h • 1) * (x * s p) := by
        rw [shift_comm (H.cross p p (by omega) (by omega)), ← mul_assoc, c0.eq, mul_assoc]
      have c2 : ext h s t p = (t p - h • 1) + s p := by rw [ext]; abel
      rw [e, mul_sub, mul_one, ← mul_assoc x, c1, c2, add_mul]
      simp only [mul_assoc]; abel
    have := sub_mem (sub ih) m
    refine (congrArg (· ∈ span (fun i => ext h s t (p + i)) (j + 1 + 1)) ?_).mp this
    rw [show x (dOp h s t p (j + 1) v) = (x * dOp h s t p (j + 1)) v from rfl, key,
      show wrapUp s p (j + 1 + 1) x = x + wrapUp s (p + 1) (j + 1) (s p * x * s p) from rfl]
    simp only [LinearMap.add_apply, LinearMap.sub_apply, Module.End.mul_apply, Nat.add_zero]
    abel

/-- `wrapUp` keeps what commutes with its crossings and its argument. -/
theorem wrapUp_commute {z : Module.End R M} : ∀ {j p : ℕ} {x : Module.End R M}, Commute x z →
    (∀ i, p ≤ i → i + 1 < p + j → Commute (s i) z) → Commute (wrapUp s p j x) z
  | 0, _, _, _, _ => Commute.zero_left z
  | 1, _, _, hx, _ => by simpa [wrapUp] using hx
  | j + 2, p, x, hx, hz => by
    have c := hz p le_rfl (by omega)
    exact hx.add_left (wrapUp_commute ((c.mul_left hx).mul_left c) fun i hi hi' => hz i (by omega) (by omega))

/-- **The bracket of a product of two strands**: `d ∂ + ∂ d = J 0 + … + J (n - 1)`. -/
theorem d_del_add_del_d (H : Two h s t n) {p j : ℕ} (hn : p + 1 + j < n) (v : M) :
    d H p (j + 1) (by omega) (del H p (j + 1) (by omega) (Submodule.Quotient.mk v)) +
        del H (p + 1) j hn (d H (p + 1) j hn (Submodule.Quotient.mk v)) =
      Submodule.Quotient.mk (jmSum s (p + 1 + (j + 1)) v) := by
  change Submodule.Quotient.mk (dOp h s t p (j + 1) (delOp s t p v) + delOp s t (p + 1) (dOp h s t (p + 1) j v)) = _
  refine (Submodule.Quotient.eq _).2 ?_
  have e1 : dOp h s t p (j + 1) = 1 - s p * (t p - h • 1) * dOp h s t (p + 1) j := by
    rw [dOp, split_one_succ, neg_one_smul, ← sub_eq_add_neg]
    have : (fun i => down h s t (p + (i + 1))) = fun i => down h s t (p + 1 + i) := by funext i; congr 1; omega
    rw [this]; rfl
  have e2 : delOp s t (p + 1) = 1 + s p * t p * delOp s t p := by
    rw [delOp, split_one_succ, one_smul]
    have : (fun i => up s t (p + 1 - 1 - (i + 1))) = fun i => up s t (p - 1 - i) := by funext i; congr 1; omega
    rw [this]; rfl
  have hc : Commute (delOp s t p) (dOp h s t (p + 1) j) := dOp_commute (by omega) fun i hi hi' =>
    ⟨(delOp_commute fun l hl => by
        obtain ⟨a, b, c, d⟩ := H.far (i := l) (j := i) (by omega) hi'; exact ⟨a.symm, c.symm⟩).symm,
      (delOp_commute fun l hl => by
        obtain ⟨a, b, c, d⟩ := H.far (i := l) (j := i) (by omega) hi'; exact ⟨b.symm, d.symm⟩).symm⟩
  have key : dOp h s t p (j + 1) * delOp s t p + delOp s t (p + 1) * dOp h s t (p + 1) j =
      delOp s t p + dOp h s t (p + 1) j + h • (s p * dOp h s t (p + 1) j * delOp s t p) := by
    rw [e1, e2, sub_mul, add_mul, one_mul, one_mul, mul_assoc (s p * t p), hc.eq]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
    abel
  have m1 := delOp_mem H (p := p) (by omega) (x := 1) (fun i _ => Commute.one_left _) v
  have m2 := dOp_mem H (j := j) (p := p + 1) hn (x := 1) (fun i _ _ => Commute.one_left _) v
  have m3 := dOp_mem H (j := j) (p := p + 1) hn (x := s p)
    (fun i _ hi => H.cross p i (by omega) hi) (delOp s t p v)
  have m4 := delOp_mem H (p := p) (by omega) (x := wrapUp s (p + 1) (j + 1) (s p))
    (fun i hi => wrapUp_commute (H.cross p i (by omega) (by omega)) fun l _ hl => H.cross l i (by omega) (by omega)) v
  have m : _ ∈ relK h s t (p + 1) (j + 1) :=
    add_mem (add_mem (mem_sup_left m1) (mem_sup_right m2)) (smul_mem _ h (add_mem (mem_sup_right m3) (mem_sup_left m4)))
  refine (congrArg (· ∈ relK h s t (p + 1) (j + 1)) ?_).mp m
  have k := LinearMap.congr_fun key v
  simp only [LinearMap.add_apply, Module.End.mul_apply, LinearMap.smul_apply] at k
  rw [k, ← three_eq H (by omega), three, Nat.add_sub_cancel]
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply, smul_add, smul_sub]
  abel

/-- With no symmetric strand. -/
theorem del_d_first (H : Two h s t n) {j : ℕ} (hn : 0 + j < n) (v : M) :
    del H 0 j hn (d H 0 j hn (Submodule.Quotient.mk v)) = Submodule.Quotient.mk (jmSum s (j + 1) v) := by
  have e : delOp s t 0 = 1 := split_one _ _ _
  change Submodule.Quotient.mk (delOp s t 0 (dOp h s t 0 j v)) = _
  rw [e, ← wrapUp_one]
  exact (Submodule.Quotient.eq _).2
    (mem_sup_right (dOp_mem H (j := j) (p := 0) hn (x := 1) (fun i _ _ => Commute.one_left _) v))

/-- With no exterior strand. -/
theorem d_del_last (H : Two h s t n) {p : ℕ} (hn : p + 0 < n) (v : M) :
    d H p 0 hn (del H p 0 hn (Submodule.Quotient.mk v)) = Submodule.Quotient.mk (jmSum s (p + 1) v) := by
  have e : dOp h s t p 0 = 1 := split_one _ _ _
  have f := three_eq H (p := p) (j := 0) (by omega)
  have g : three h s (p + 1) 0 = wrapDown s (p + 1) 1 := by
    have z : ∀ p, wrapDown s p (0 : Module.End R M) = 0 := fun p => by
      simpa using wrapDown_smul (s := s) (0 : R) p 0
    simp [three, wrapUp, z]
  change Submodule.Quotient.mk (dOp h s t p 0 (delOp s t p v)) = _
  rw [e, show jmSum s (p + 1) = wrapDown s (p + 1) 1 from f.symm.trans g]
  exact (Submodule.Quotient.eq _).2
    (mem_sup_left (delOp_mem H (p := p) (by omega) (x := 1) (fun i _ => Commute.one_left _) v))

/-! ### Two strands give such a pair of rows -/

theorem quad_of {a b : R} (hab : a * b = 1) {x : Module.End R M} (hx : (x - a • 1) * (x + b • 1) = 0) :
    x * x = (a - b) • x + 1 := by
  have e : (x - a • 1) * (x + b • 1) = x * x - (a - b) • x - (a * b) • 1 := by
    simp only [sub_mul, mul_add, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, sub_smul, smul_sub, smul_smul,
      mul_comm b a]
    abel
  rwa [e, hab, one_smul, sub_sub, sub_eq_zero] at hx

open TensorProduct in
/-- **The product of two strands**: two rows with the eigenvalues `a` and `-b`, where `a b = 1`, act on the two
factors of `M ⊗ M'`. -/
theorem two_of_crossings {M' : Type*} [AddCommGroup M'] [Module R M'] {a b : R} (hab : a * b = 1)
    {T : ℕ → Module.End R M} {T' : ℕ → Module.End R M'} (H : Crossings a b T n) (H' : Crossings a b T' n) :
    Two (a - b) (fun i => (TensorProduct.map (T i) 1 : Module.End R (M ⊗[R] M')))
      (fun i => TensorProduct.map 1 (T' i)) n := by
  have m : ∀ (f g : Module.End R M) (f' g' : Module.End R M'),
      (TensorProduct.map f f' : Module.End R (M ⊗[R] M')) * TensorProduct.map g g' =
        TensorProduct.map (f * g) (f' * g') := fun f g f' g' => (TensorProduct.map_mul f g f' g').symm
  refine ⟨fun i hi => ?_, fun i hi => ?_, fun i hi => ?_, fun i hi => ?_, fun i j hij hj => ?_, fun i j hij hj => ?_,
    fun i j _ _ => ?_⟩
  · rw [m, quad_of hab (H.quad i hi), one_mul,
      TensorProduct.map_add_left, TensorProduct.map_smul_left, TensorProduct.map_one]
  · rw [m, quad_of hab (H'.quad i hi), one_mul,
      TensorProduct.map_add_right, TensorProduct.map_smul_right, TensorProduct.map_one]
  · simp only [m, H.braid i hi]
  · simp only [m, H'.braid i hi]
  · simp only [m, H.comm i j hij hj]
  · simp only [m, H'.comm i j hij hj]
  · simp only [m, one_mul, mul_one]

end MathlibExt.KoszulPair.Product

/-! ### The other matching parameters

With `a = q` and `b = q⁻¹`, `two_of_crossings` is the case `q' = q`. The cases `q' = -q`, `q' = q⁻¹` and
`q' = -q⁻¹` reduce to it by `Crossings.neg`, `Crossings.inverse`, or both. -/

namespace MathlibExt.KoszulPair

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- **The negated crossings**: eigenvalues `-a`, `b` become `a`, `-b`. -/
theorem Crossings.neg {a b : R} {T : ℕ → Module.End R M} {n : ℕ} (H : Crossings (-a) (-b) T n) :
    Crossings a b (fun i => -T i) n := by
  refine ⟨fun i hi => ?_, fun i hi => ?_, fun i j hij hj => ?_⟩
  · have g : (-T i - a • 1) * (-T i + b • 1) = (T i - (-a) • 1) * (T i + (-b) • 1) := by
      rw [← neg_mul_neg]
      congr 1 <;> rw [neg_smul] <;> abel
    rw [g, H.quad i hi]
  · simp only [neg_mul, mul_neg, neg_neg, H.braid i hi]
  · simp only [neg_mul_neg, H.comm i j hij hj]

/-- Inverses satisfy the braid relation. -/
theorem shift_inv_braid {A : Type*} [Monoid A] {x y u v : A} (hx : x * u = 1 ∧ u * x = 1) (hy : y * v = 1 ∧ v * y = 1)
    (h : x * y * x = y * x * y) : u * v * u = v * u * v := by
  let X : Aˣ := ⟨x, u, hx.1, hx.2⟩
  let Y : Aˣ := ⟨y, v, hy.1, hy.2⟩
  have e : X * Y * X = Y * X * Y := Units.ext h
  have := congrArg (fun z : Aˣ => ((z⁻¹ : Aˣ) : A)) e
  simp only [mul_inv_rev, Units.val_mul, ← mul_assoc] at this
  exact this

/-- **The inverse crossings.** If the crossings have the eigenvalues `b`, `-a` with `a b = 1`, their inverses
`T i - (b - a)` have the eigenvalues `a`, `-b`. The eigenspace of `b` becomes that of `a`. -/
theorem Crossings.inverse {a b : R} (hab : a * b = 1) {T : ℕ → Module.End R M} {n : ℕ} (H : Crossings b a T n) :
    Crossings a b (fun i => T i - (b - a) • 1) n ∧
      ∀ i, i + 1 < n → T i * (T i - (b - a) • 1) = 1 ∧ (T i - (b - a) • 1) * T i = 1 := by
  have q : ∀ i, i + 1 < n → T i * (T i - (b - a) • 1) = 1 ∧ (T i - (b - a) • 1) * T i = 1 := fun i hi => by
    have e := Product.quad_of (a := b) (b := a) (by rw [mul_comm, hab]) (H.quad i hi)
    constructor
    · rw [mul_sub, mul_smul_comm, mul_one, e, add_sub_cancel_left]
    · rw [sub_mul, smul_mul_assoc, one_mul, e, add_sub_cancel_left]
  refine ⟨⟨fun i hi => ?_, fun i hi => ?_, fun i j hij hj => ?_⟩, q⟩
  · have g : (T i - (b - a) • 1 - a • 1) * (T i - (b - a) • 1 + b • 1) = (T i - b • 1) * (T i + a • 1) := by
      congr 1 <;> rw [sub_smul] <;> abel
    rw [g, H.quad i hi]
  · exact shift_inv_braid (q i (by omega)) (q (i + 1) (by omega)) (H.braid i hi)
  · have c : ∀ x : Module.End R M, Commute x ((b - a) • 1) := fun x => (Commute.one_right x).smul_right _
    exact ((show Commute (T i) (T j) from H.comm i j hij hj).sub_right (c _)).sub_left (c _).symm
end MathlibExt.KoszulPair
