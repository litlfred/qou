import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.LinearAlgebra.Projection
import Mathlib.Tactic

/-!
# The tensor square of the rank-two module of `U_q(sl₂)`

`R` is a commutative ring, `q p = 1`, and `V = R²` with `E e₁ = e₀`, `F e₀ = e₁`,
`K = diag(q, p)`. An element of `V ⊗ V` is an array `X : Fin 2 → Fin 2 → R`, and the coproduct is
`Δ E = E ⊗ 1 + K ⊗ E`, `Δ F = F ⊗ K⁻¹ + 1 ⊗ F`, `Δ K = K ⊗ K`.

* `relations`: `V ⊗ V` is a module over `U_q(sl₂)`.
* `eq_add_smul`: if `q + p` is not a zero divisor, an endomorphism of `V ⊗ V` that commutes with `E`
  and `F` is `a + d · cupcap`.
* `eq_braid`: the only one that is `q` on `e₀ ⊗ e₀` and `-p` on the invariant vector is Jimbo's
  braiding.
* `isCompl_iff`: the invariant line and the kernel of the invariant form are complementary exactly
  when `q + p` is a unit.
* `toArray_E`, `toArray_F`, `toArray_K`, `kerEquiv`: that kernel is the space of traceless `2 × 2`
  arrays with the quantum adjoint action `Y ↦ ∑ a₁ Y S⁻¹(a₂)`.
-/

set_option autoImplicit false

namespace MathlibExt.UqRankTwoFibre

variable {R : Type*} [CommRing R]

/-- `V ⊗ V`, or `2 × 2` arrays. -/
abbrev T (R : Type*) := Fin 2 → Fin 2 → R

/-- An array from its four entries. -/
def mk (a b c d : R) : T R := ![![a, b], ![c, d]]

section
omit [CommRing R]

@[simp] theorem mk00 (a b c d : R) : mk a b c d 0 0 = a := rfl
@[simp] theorem mk01 (a b c d : R) : mk a b c d 0 1 = b := rfl
@[simp] theorem mk10 (a b c d : R) : mk a b c d 1 0 = c := rfl
@[simp] theorem mk11 (a b c d : R) : mk a b c d 1 1 = d := rfl

theorem ext4 {X Y : T R} (h00 : X 0 0 = Y 0 0) (h01 : X 0 1 = Y 0 1) (h10 : X 1 0 = Y 1 0)
    (h11 : X 1 1 = Y 1 1) : X = Y := by
  funext i j; fin_cases i <;> fin_cases j <;> assumption

end

/-- Composition of `2 × 2` arrays. -/
def mul (X Y : T R) : T R := fun i k => X i 0 * Y 0 k + X i 1 * Y 1 k

/-! ## The generators -/

/-- `E`, `F` and `K` on `V`, as arrays; `kV q p` is `K` and `kV p q` is its inverse. -/
def eV : T R := mk 0 1 0 0
/-- See `eV`. -/
def fV : T R := mk 0 0 1 0
/-- See `eV`. -/
def kV (q p : R) : T R := mk q 0 0 p

/-- `x ⊗ y` on `V ⊗ V`. -/
def tens (x y : T R) : T R →ₗ[R] T R where
  toFun X i j := x i 0 * (y j 0 * X 0 0 + y j 1 * X 0 1) + x i 1 * (y j 0 * X 1 0 + y j 1 * X 1 1)
  map_add' X Y := by funext i j; simp only [Pi.add_apply]; ring
  map_smul' c X := by funext i j; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem tens_apply (x y X : T R) (i j : Fin 2) : tens x y X i j
    = x i 0 * (y j 0 * X 0 0 + y j 1 * X 0 1) + x i 1 * (y j 0 * X 1 0 + y j 1 * X 1 1) := rfl

/-- `Δ E = E ⊗ 1 + K ⊗ E`. -/
def opE (q p : R) : T R →ₗ[R] T R := tens eV (kV 1 1) + tens (kV q p) eV
/-- `Δ F = F ⊗ K⁻¹ + 1 ⊗ F`. -/
def opF (q p : R) : T R →ₗ[R] T R := tens fV (kV p q) + tens (kV 1 1) fV
/-- `Δ K = K ⊗ K`; `opK p q` is the inverse of `opK q p`. -/
def opK (q p : R) : T R →ₗ[R] T R := tens (kV q p) (kV q p)

theorem opE_apply (q p : R) (X : T R) :
    opE q p X = mk (X 1 0 + q * X 0 1) (X 1 1) (p * X 1 1) 0 := by
  apply ext4 <;> simp [opE, tens_apply, eV, kV]

theorem opF_apply (q p : R) (X : T R) :
    opF q p X = mk 0 (X 0 0) (p * X 0 0) (q * X 0 1 + X 1 0) := by
  apply ext4 <;> simp [opF, tens_apply, fV, kV]

theorem opK_apply (q p : R) (X : T R) :
    opK q p X = mk (q * (q * X 0 0)) (q * (p * X 0 1)) (p * (q * X 1 0)) (p * (p * X 1 1)) := by
  apply ext4 <;> simp [opK, tens_apply, kV]

variable {q p : R}

/-- The defining relations of `U_q(sl₂)` on `V ⊗ V`, with the denominator `q - q⁻¹` cleared. -/
theorem relations (h : q * p = 1) (X : T R) :
    opK q p (opK p q X) = X ∧ opK p q (opK q p X) = X ∧
    opK q p (opE q p X) = q ^ 2 • opE q p (opK q p X) ∧
    opK q p (opF q p X) = p ^ 2 • opF q p (opK q p X) ∧
    (q - p) • (opE q p (opF q p X) - opF q p (opE q p X)) = opK q p X - opK p q X := by
  have h2 : p * q = 1 := by rw [mul_comm, h]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> apply ext4 <;>
    simp only [opK_apply, opE_apply, opF_apply, mk00, mk01, mk10, mk11, Pi.smul_apply, Pi.sub_apply,
      smul_eq_mul]
  · linear_combination (X 0 0 * (q * p + 1)) * h
  · linear_combination (X 0 1 * (q * p + 1)) * h
  · linear_combination (X 1 0 * (q * p + 1)) * h
  · linear_combination (X 1 1 * (q * p + 1)) * h
  · linear_combination (X 0 0 * (q * p + 1)) * h
  · linear_combination (X 0 1 * (q * p + 1)) * h
  · linear_combination (X 1 0 * (q * p + 1)) * h
  · linear_combination (X 1 1 * (q * p + 1)) * h
  · linear_combination (-(q ^ 2 * X 1 0 + q ^ 3 * X 0 1)) * h
  · linear_combination (-(q * p * X 1 1)) * h
  · linear_combination (-(q * p * p * X 1 1)) * h
  · ring
  · ring
  · linear_combination (-(q * p * X 0 0)) * h
  · linear_combination (-(q * p * p * X 0 0)) * h
  · linear_combination (-(p ^ 2 * X 1 0 + p ^ 2 * q * X 0 1)) * h
  · linear_combination (0 : R) * h
  · linear_combination (0 : R) * h
  · linear_combination (0 : R) * h
  · linear_combination (0 : R) * h

/-! ## The invariant vector, the invariant form and the braiding -/

/-- The invariant vector `e₀ ⊗ e₁ - q e₁ ⊗ e₀`. -/
def cup (q : R) : T R := mk 0 1 (-q) 0

/-- The invariant form `X ↦ X₁₀ - p X₀₁`. -/
def cap (p : R) : T R →ₗ[R] R where
  toFun X := X 1 0 - p * X 0 1
  map_add' X Y := by simp only [Pi.add_apply]; ring
  map_smul' c X := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem cap_apply (X : T R) : cap p X = X 1 0 - p * X 0 1 := rfl

/-- The generator `X ↦ -cap(X) cup` of the Temperley–Lieb algebra. -/
def cupcap (q p : R) : T R →ₗ[R] T R := -(cap p).smulRight (cup q)

theorem cupcap_apply (X : T R) : cupcap q p X = -(cap p X) • cup q := by
  simp [cupcap]

/-- Jimbo's braiding. -/
def braid (q p : R) : T R →ₗ[R] T R where
  toFun X := mk (q * X 0 0) ((q - p) * X 0 1 + X 1 0) (X 0 1) (q * X 1 1)
  map_add' X Y := by apply ext4 <;> simp only [mk00, mk01, mk10, mk11, Pi.add_apply] <;> ring
  map_smul' c X := by
    apply ext4 <;> simp only [mk00, mk01, mk10, mk11, Pi.smul_apply, smul_eq_mul, RingHom.id_apply] <;>
      ring

theorem braid_apply (X : T R) :
    braid q p X = mk (q * X 0 0) ((q - p) * X 0 1 + X 1 0) (X 0 1) (q * X 1 1) := rfl

theorem cap_cup : cap p (cup q) = -(q + p) := by simp [cap_apply, cup]; ring

theorem opE_cup : opE q p (cup q) = 0 := by
  rw [opE_apply]; apply ext4 <;> simp [cup]
theorem opF_cup : opF q p (cup q) = 0 := by
  rw [opF_apply]; apply ext4 <;> simp [cup]
theorem cap_opE (X : T R) : cap p (opE q p X) = 0 := by simp [cap_apply, opE_apply]
theorem cap_opF (X : T R) : cap p (opF q p X) = 0 := by simp [cap_apply, opF_apply]

theorem opK_cup (h : q * p = 1) : opK q p (cup q) = cup q := by
  rw [opK_apply]
  apply ext4 <;> simp only [cup, mk00, mk01, mk10, mk11]
  · ring
  · linear_combination h
  · linear_combination (-q) * h
  · ring
theorem cap_opK (h : q * p = 1) (X : T R) : cap p (opK q p X) = cap p X := by
  simp only [cap_apply, opK_apply, mk10, mk01]
  linear_combination (X 1 0 - p * X 0 1) * h

/-- The braiding is `q - cupcap`. -/
theorem braid_eq (h : q * p = 1) : braid q p = q • LinearMap.id - cupcap q p := by
  refine LinearMap.ext fun X => ?_
  rw [LinearMap.sub_apply, LinearMap.smul_apply, cupcap_apply, braid_apply, LinearMap.id_apply]
  apply ext4 <;> simp only [cap_apply, cup, mk00, mk01, mk10, mk11, Pi.sub_apply, Pi.smul_apply,
    smul_eq_mul]
  · ring
  · ring
  · linear_combination (-(X 0 1)) * h
  · ring

/-- The braiding commutes with `E`, `F` and `K`. -/
theorem braid_comm (h : q * p = 1) (X : T R) : braid q p (opE q p X) = opE q p (braid q p X) ∧
    braid q p (opF q p X) = opF q p (braid q p X) ∧
    braid q p (opK q p X) = opK q p (braid q p X) := by
  refine ⟨?_, ?_, ?_⟩ <;> apply ext4 <;>
    simp only [braid_apply, opE_apply, opF_apply, opK_apply, mk00, mk01, mk10, mk11]
  · linear_combination (X 0 1) * h
  · ring
  · linear_combination (-(X 1 1)) * h
  · ring
  · ring
  · ring
  · linear_combination (-(X 0 0)) * h
  · linear_combination (X 0 1) * h
  · ring
  · ring
  · ring

/-! ## Endomorphisms of `V ⊗ V` -/

theorem ker_E {X : T R} (h0 : opE q p X = 0) : X 1 0 = -(q * X 0 1) ∧ X 1 1 = 0 := by
  rw [opE_apply] at h0
  have h1 := congrFun (congrFun h0 0) 0
  have h2 := congrFun (congrFun h0 0) 1
  simp only [mk00, mk01, Pi.zero_apply] at h1 h2
  exact ⟨by linear_combination h1, h2⟩

/-- **Endomorphisms of `V ⊗ V`.** If `q + p` is not a zero divisor, a linear map that commutes with
`E` and `F` is `a + d · cupcap`. -/
theorem eq_add_smul (h : q * p = 1) (h2 : q + p ∈ nonZeroDivisors R) {B : T R →ₗ[R] T R}
    (hE : ∀ X, B (opE q p X) = opE q p (B X)) (hF : ∀ X, B (opF q p X) = opF q p (B X)) :
    ∃ a d : R, B = a • LinearMap.id + d • cupcap q p := by
  have cancel : ∀ x : R, (q + p) * x = 0 → x = 0 := fun x hx =>
    (mem_nonZeroDivisors_iff.1 h2).2 x (by rw [mul_comm]; exact hx)
  -- the highest weight vector goes to a multiple of itself
  set v : T R := mk 1 0 0 0 with hv
  have e1 : opE q p v = 0 := by rw [opE_apply]; apply ext4 <;> simp [hv]
  obtain ⟨k1, k2⟩ := ker_E (q := q) (p := p) (X := B v) (by rw [← hE, e1, map_zero])
  have e2 : opE q p (opF q p v) = (q + p) • v := by
    rw [opE_apply, opF_apply]; apply ext4 <;> simp [hv]; ring
  have e3 : opE q p (opF q p (B v)) = (q + p) • B v := by rw [← hF, ← hE, e2, map_smul]
  have k3 : B v 0 1 = 0 := cancel _ (by
    have h3 := congrFun (congrFun e3 0) 1
    rw [opE_apply, opF_apply] at h3
    simp only [mk01, mk11, mk10, Pi.smul_apply, smul_eq_mul] at h3
    linear_combination -h3 + k1)
  set a := B v 0 0 with ha
  have hBv : B v = a • v := by
    refine ext4 ?_ ?_ ?_ ?_
    · show B v 0 0 = a * v 0 0; rw [hv, mk00, mul_one, ha, hv]
    · show B v 0 1 = a * v 0 1; rw [k3, hv, mk01, mul_zero]
    · show B v 1 0 = a * v 1 0; rw [k1, k3, hv, mk10, mul_zero, mul_zero, neg_zero]
    · show B v 1 1 = a * v 1 1; rw [k2, hv, mk11, mul_zero]
  have cancelT : ∀ X : T R, (q + p) • X = 0 → X = 0 := fun X hX =>
    funext fun i => funext fun j => cancel _ (congrFun (congrFun hX i) j)
  -- hence so do the vectors below it
  have hw : B (opF q p v) = a • opF q p v := by rw [hF, hBv, map_smul]
  have e4 : opF q p (opF q p v) = (q + p) • mk 0 0 0 1 := by
    rw [opF_apply, opF_apply]; apply ext4 <;> simp [hv]
  have hu : B (mk 0 0 0 1) = a • mk 0 0 0 1 := by
    refine sub_eq_zero.1 (cancelT _ ?_)
    rw [smul_sub, ← map_smul, ← e4, hF, hw, map_smul, e4, smul_comm, sub_self]
  -- the invariant vector goes to a multiple of itself
  obtain ⟨c1, c2⟩ := ker_E (q := q) (p := p) (X := B (cup q)) (by rw [← hE, opE_cup, map_zero])
  have c3 : B (cup q) 0 0 = 0 := by
    have h3 := congrFun (congrFun ((hF (cup q)).symm.trans (by rw [opF_cup, map_zero])) 0) 1
    rw [opF_apply] at h3; exact h3
  set c := B (cup q) 0 1 with hc
  have hBc : B (cup q) = c • cup q := by
    refine ext4 ?_ ?_ ?_ ?_
    · rw [c3]; simp [cup]
    · simp [cup, hc]
    · rw [c1]; simp [cup]; ring
    · rw [c2]; simp [cup]
  -- the remaining basis vector
  have e5 : (q + p) • mk 0 1 0 0 = p • cup q + q • opF q p v := by
    rw [opF_apply]
    apply ext4 <;> simp only [cup, hv, Pi.smul_apply, Pi.add_apply, smul_eq_mul, mk00, mk01, mk10,
      mk11] <;> ring
  set w : T R := mk 0 1 0 0 with hwd
  set d := (B w - a • w) 0 1 with hd
  have e6 : (q + p) • (B w - a • w) = (p * (c - a)) • cup q := by
    rw [smul_sub, ← map_smul, smul_comm, e5, map_add, map_smul, map_smul, hBc, hw]
    module
  have e7 : (q + p) * d = p * (c - a) := by
    have h3 := congrFun (congrFun e6 0) 1
    have hd' : d = B w 0 1 - a * w 0 1 := by simp [hd]
    simpa [cup, ← hd'] using h3
  have hBw : B w = a • w + d • cup q := by
    rw [← sub_eq_iff_eq_add']
    refine sub_eq_zero.1 (cancelT _ ?_)
    rw [smul_sub, e6, smul_smul, e7, sub_self]
  have hw' : mk 0 0 1 0 = p • w - p • cup q := by
    apply ext4 <;> simp [cup, hwd]
    linear_combination -h
  refine ⟨a, q * d, LinearMap.ext fun X => ?_⟩
  have hX : X = X 0 0 • v + X 0 1 • w + X 1 0 • (p • w - p • cup q) + X 1 1 • mk 0 0 0 1 := by
    rw [← hw']; apply ext4 <;> simp [hv, hwd]
  have hBX : B X = a • X + (X 0 1 * d + X 1 0 * (p * d - p * (c - a))) • cup q := by
    have haX : a • X = a • (X 0 0 • v + X 0 1 • w + X 1 0 • (p • w - p • cup q)
      + X 1 1 • mk 0 0 0 1) := congrArg _ hX
    rw [haX]
    conv_lhs => rw [hX]
    simp only [map_add, map_sub, map_smul, hBv, hBw, hBc, hu]
    module
  rw [hBX, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.id_apply,
    cupcap_apply, smul_smul, cap_apply]
  congr 2
  linear_combination (X 1 0) * e7 - (X 0 1 * d) * h

/-- **The braiding is determined.** If `q + p` is not a zero divisor, the only endomorphism of
`V ⊗ V` that commutes with `E` and `F`, is `q` on `e₀ ⊗ e₀` and `-p` on the invariant vector is
Jimbo's braiding. -/
theorem eq_braid (h : q * p = 1) (h2 : q + p ∈ nonZeroDivisors R) {B : T R →ₗ[R] T R}
    (hE : ∀ X, B (opE q p X) = opE q p (B X)) (hF : ∀ X, B (opF q p X) = opF q p (B X))
    (h1 : B (mk 1 0 0 0) = q • mk 1 0 0 0) (hc : B (cup q) = -p • cup q) : B = braid q p := by
  obtain ⟨a, d, rfl⟩ := eq_add_smul h h2 hE hF
  have ha : a = q := by
    have h3 := congrFun (congrFun h1 0) 0
    simpa [cupcap_apply, cap_apply, cup] using h3
  have hd : d = -1 := by
    have h3 := congrFun (congrFun hc 0) 1
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply, cupcap_apply, cap_cup,
      neg_neg, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h3
    simp only [cup, mk01, mul_one] at h3
    have h4 : (d + 1) * (q + p) = 0 := by rw [ha] at h3; linear_combination h3
    exact eq_neg_of_add_eq_zero_left ((mem_nonZeroDivisors_iff.1 h2).2 _ h4)
  rw [braid_eq h, ha, hd]; module

/-! ## The complement of the invariant line -/

/-- The invariant line and the kernel of the invariant form are complementary exactly when
`q + p` is a unit. -/
theorem isCompl_iff : IsCompl (Submodule.span R {cup q}) (LinearMap.ker (cap p)) ↔
    IsUnit (q + p) := by
  constructor
  · intro hC
    obtain ⟨y, hy, z, hz, hyz⟩ := Submodule.mem_sup.1
      (hC.sup_eq_top ▸ Submodule.mem_top (x := (mk 0 0 1 0 : T R)))
    obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.1 hy
    have h3 := congrArg (cap p) hyz
    rw [map_add, map_smul, cap_cup, LinearMap.mem_ker.1 hz, cap_apply] at h3
    simp only [mk10, mk01, smul_eq_mul, mul_zero, sub_zero, add_zero] at h3
    exact isUnit_iff_exists_inv.2 ⟨-t, by linear_combination h3⟩
  · rintro ⟨u, hu⟩
    have h3 : (q + p) * ((u⁻¹ : Rˣ) : R) = 1 := by rw [← hu, Units.mul_inv]
    refine ⟨Submodule.disjoint_def.2 fun x hx hx' => ?_, codisjoint_iff_le_sup.2 fun x _ => ?_⟩
    · obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.1 hx
      have h4 := LinearMap.mem_ker.1 hx'
      rw [map_smul, cap_cup, smul_eq_mul] at h4
      have : t = 0 := by linear_combination -(u⁻¹ : Rˣ) * h4 - t * h3
      rw [this, zero_smul]
    · refine Submodule.mem_sup.2 ⟨(-(((u⁻¹ : Rˣ) : R) * cap p x)) • cup q,
        Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _),
        x - (-(((u⁻¹ : Rˣ) : R) * cap p x)) • cup q, LinearMap.mem_ker.2 ?_, add_sub_cancel _ _⟩
      rw [map_sub, map_smul, cap_cup, smul_eq_mul]
      linear_combination -(cap p x) * h3

/-- `V ⊗ V ≅ M₂(R)`: contract the second factor with the invariant form. -/
def toArray (h : q * p = 1) : T R ≃ₗ[R] T R where
  toFun X := mk (-(p * X 0 1)) (X 0 0) (-(p * X 1 1)) (X 1 0)
  map_add' X Y := by apply ext4 <;> simp only [mk00, mk01, mk10, mk11, Pi.add_apply] <;> ring
  map_smul' c X := by
    apply ext4 <;> simp only [mk00, mk01, mk10, mk11, Pi.smul_apply, smul_eq_mul, RingHom.id_apply] <;>
      ring
  invFun Y := mk (Y 0 1) (-(q * Y 0 0)) (Y 1 1) (-(q * Y 1 0))
  left_inv X := by
    apply ext4 <;> simp only [mk00, mk01, mk10, mk11]
    · linear_combination (X 0 1) * h
    · linear_combination (X 1 1) * h
  right_inv Y := by
    apply ext4 <;> simp only [mk00, mk01, mk10, mk11]
    · linear_combination (Y 0 0) * h
    · linear_combination (Y 1 0) * h

theorem toArray_apply (h : q * p = 1) (X : T R) :
    toArray h X = mk (-(p * X 0 1)) (X 0 0) (-(p * X 1 1)) (X 1 0) := rfl

/-- The invariant form becomes the trace. -/
theorem trace_toArray (h : q * p = 1) (X : T R) :
    toArray h X 0 0 + toArray h X 1 1 = cap p X := by
  rw [toArray_apply, cap_apply, mk00, mk11]; ring

/-- `E` acts on arrays by `Y ↦ E Y - K Y E K⁻¹`. -/
theorem toArray_E (h : q * p = 1) (X : T R) : toArray h (opE q p X)
    = mul eV (toArray h X) - mul (kV q p) (mul (toArray h X) (mul eV (kV p q))) := by
  rw [toArray_apply, opE_apply]
  apply ext4 <;> simp only [toArray_apply, mul, eV, kV, mk00, mk01, mk10, mk11, Pi.sub_apply]
  · ring
  · linear_combination (-(q * X 0 1)) * h
  · ring
  · linear_combination (-(p * X 1 1)) * h

/-- `F` acts on arrays by `Y ↦ F Y K - Y K F`. -/
theorem toArray_F (h : q * p = 1) (X : T R) : toArray h (opF q p X)
    = mul fV (mul (toArray h X) (kV q p)) - mul (toArray h X) (mul (kV q p) fV) := by
  rw [toArray_apply, opF_apply]
  apply ext4 <;> simp only [toArray_apply, mul, fV, kV, mk00, mk01, mk10, mk11, Pi.sub_apply]
  · ring
  · ring
  · ring
  · ring

/-- `K` acts on arrays by `Y ↦ K Y K⁻¹`. -/
theorem toArray_K (h : q * p = 1) (X : T R) : toArray h (opK q p X)
    = mul (kV q p) (mul (toArray h X) (kV p q)) := by
  rw [toArray_apply, opK_apply]
  apply ext4 <;> simp only [toArray_apply, mul, kV, mk00, mk01, mk10, mk11]
  · ring
  · ring
  · ring
  · ring

variable (R) in
/-- The traceless arrays. -/
def sl2 : Submodule R (T R) where
  carrier := {Y | Y 0 0 + Y 1 1 = 0}
  add_mem' {X Y} hX hY := by
    have hX' : X 0 0 + X 1 1 = 0 := hX
    have hY' : Y 0 0 + Y 1 1 = 0 := hY
    show X 0 0 + Y 0 0 + (X 1 1 + Y 1 1) = 0
    linear_combination hX' + hY'
  zero_mem' := by simp
  smul_mem' c X hX := by
    have hX' : X 0 0 + X 1 1 = 0 := hX
    show c * X 0 0 + c * X 1 1 = 0
    linear_combination c * hX'

/-- **The complement of the invariant line is `sl₂(R)`.** -/
def kerEquiv (h : q * p = 1) : LinearMap.ker (cap p) ≃ₗ[R] sl2 R :=
  (toArray h).submoduleMap (LinearMap.ker (cap p)) ≪≫ₗ LinearEquiv.ofEq _ _ (by
    ext Y
    constructor
    · rintro ⟨X, hX, rfl⟩
      show _ + _ = _
      rw [LinearEquiv.coe_coe, trace_toArray]; exact hX
    · intro hY
      refine ⟨(toArray h).symm Y, ?_, (toArray h).apply_symm_apply Y⟩
      show cap p _ = 0
      rw [← trace_toArray h, LinearEquiv.apply_symm_apply]; exact hY)

theorem kerEquiv_apply (h : q * p = 1) (X : LinearMap.ker (cap p)) :
    (kerEquiv h X : T R) = toArray h X.1 := rfl

/-- `sl₂(R)` is free of rank `3`. -/
def sl2Coords : sl2 R ≃ₗ[R] (Fin 3 → R) where
  toFun Y := ![Y.1 0 0, Y.1 0 1, Y.1 1 0]
  map_add' X Y := by funext i; fin_cases i <;> rfl
  map_smul' c X := by funext i; fin_cases i <;> rfl
  invFun u := ⟨mk (u 0) (u 1) (u 2) (-u 0), add_neg_cancel _⟩
  left_inv Y := Subtype.ext (ext4 rfl rfl rfl (by
    have h : Y.1 0 0 + Y.1 1 1 = 0 := Y.2
    show -Y.1 0 0 = _
    linear_combination -h))
  right_inv u := by funext i; fin_cases i <;> rfl

/-- **The rank-two fibre.** `R` is a commutative ring and `q p = 1`.

* The vector `cup` and the form `cap` are invariant, and `cap cup = -(q + p)`.
* If `q + p` is not a zero divisor, a linear map of `V ⊗ V` commutes with `E` and `F` exactly when
   it is `a + d · cupcap`, and Jimbo's braiding is the only such map that is `q` on `e₀ ⊗ e₀` and
   `-p` on the invariant vector.
* `V ⊗ V` is the direct sum of the invariant line and the kernel of the invariant form exactly when
   `q + p` is a unit.
* The kernel of the invariant form is free of rank `3` and isomorphic to the traceless `2 × 2` arrays with
   `E · Y = E Y - K Y E K⁻¹`, `F · Y = F Y K - Y K F` and `K · Y = K Y K⁻¹`. -/
theorem rank_two_fibre (h : q * p = 1) :
    (opE q p (cup q) = 0 ∧ opF q p (cup q) = 0 ∧ opK q p (cup q) = cup q ∧
      cap p (cup q) = -(q + p) ∧
      ∀ X, cap p (opE q p X) = 0 ∧ cap p (opF q p X) = 0 ∧ cap p (opK q p X) = cap p X) ∧
    (q + p ∈ nonZeroDivisors R → ∀ B : T R →ₗ[R] T R,
      (((∀ X, B (opE q p X) = opE q p (B X)) ∧ ∀ X, B (opF q p X) = opF q p (B X)) ↔
        ∃ a d : R, B = a • LinearMap.id + d • cupcap q p) ∧
      (((∀ X, B (opE q p X) = opE q p (B X)) ∧ (∀ X, B (opF q p X) = opF q p (B X)) ∧
        B (mk 1 0 0 0) = q • mk 1 0 0 0 ∧ B (cup q) = -p • cup q) ↔ B = braid q p)) ∧
    (IsCompl (Submodule.span R {cup q}) (LinearMap.ker (cap p)) ↔ IsUnit (q + p)) ∧
    Nonempty (LinearMap.ker (cap p) ≃ₗ[R] (Fin 3 → R)) ∧
    ∃ e : LinearMap.ker (cap p) ≃ₗ[R] sl2 R, ∀ X Y : LinearMap.ker (cap p),
      (Y.1 = opE q p X.1 →
        (e Y : T R) = mul eV (e X) - mul (kV q p) (mul (e X) (mul eV (kV p q)))) ∧
      (Y.1 = opF q p X.1 →
        (e Y : T R) = mul fV (mul (e X) (kV q p)) - mul (e X) (mul (kV q p) fV)) ∧
      (Y.1 = opK q p X.1 → (e Y : T R) = mul (kV q p) (mul (e X) (kV p q))) := by
  refine ⟨⟨opE_cup, opF_cup, opK_cup h, cap_cup, fun X => ⟨cap_opE X, cap_opF X, cap_opK h X⟩⟩,
    fun h2 B => ⟨⟨fun hB => eq_add_smul h h2 hB.1 hB.2, ?_⟩,
    ⟨fun hB => eq_braid h h2 hB.1 hB.2.1 hB.2.2.1 hB.2.2.2, ?_⟩⟩, isCompl_iff,
    ⟨(kerEquiv h).trans sl2Coords⟩, kerEquiv h, fun X Y => ⟨fun hY => ?_, fun hY => ?_, fun hY => ?_⟩⟩
  · rintro ⟨a, d, rfl⟩
    refine ⟨fun X => ?_, fun X => ?_⟩
    · simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply, cupcap_apply, cap_opE,
        map_add, map_smul, opE_cup, neg_zero, zero_smul, smul_zero]
    · simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply, cupcap_apply, cap_opF,
        map_add, map_smul, opF_cup, neg_zero, zero_smul, smul_zero]
  · rintro rfl
    refine ⟨fun X => (braid_comm h X).1, fun X => (braid_comm h X).2.1, ?_, ?_⟩
    · rw [braid_apply]; apply ext4 <;> simp
    · rw [braid_apply]
      apply ext4 <;> simp only [cup, mk00, mk01, mk10, mk11, Pi.smul_apply, smul_eq_mul]
      · ring
      · ring
      · linear_combination -h
      · ring
  · rw [kerEquiv_apply, hY, toArray_E, kerEquiv_apply]
  · rw [kerEquiv_apply, hY, toArray_F, kerEquiv_apply]
  · rw [kerEquiv_apply, hY, toArray_K, kerEquiv_apply]

end MathlibExt.UqRankTwoFibre
