import BraidKnotOctonion.UqSl2PBWEveryRing
import MathlibExt.ReducibleTriangular

/-!
# Reducible representations, and the PBW basis of `U_q(sl₂)`

The theorem `reducible_every_item` collects the statements of the remark on reducible
representations.

A representation of a group in `PSL(2)` over a field is given here by the group `H` of
automorphisms of the plane `V` that lie over its image; a point of the projective line is a line of
`V`, and it is fixed when every element of `H` multiplies its vectors by scalars.

The statements on `U_q(sl₂)` hold over every commutative ring `R`, for a unit `q` and a scalar `c`,
with `E F − F E = c (K − K⁻¹)`; those that need `c = 1 / (q − q⁻¹)` say so.
-/

namespace QOU.UqSl2.Reducible

open QOU.UqSl2 QOU.UqSl2.EveryRing QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open MathlibExt.Reducible

noncomputable section

section Uq

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R)

/-- In a commutative algebra `E` and `F` go to `0`, and `K²` goes to `1`. -/
theorem commutative_image (hc : c * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 1) {B : Type*} [CommRing B]
    [Algebra R B] (ψ : Uq q c →ₐ[R] B) :
    ψ (E q c) = 0 ∧ ψ (F q c) = 0 ∧ ψ (K q c) ^ 2 = 1 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hu : (c * ((q⁻¹ : Rˣ) : R)) * (q2 q - 1) = 1 := by
    rw [q2, Units.val_pow_eq_pow_val]; linear_combination hc + c * q * hq
  have hv : -(c * (q : R)) * (q2i q - 1) = 1 := by
    rw [q2i, ← inv_pow, Units.val_pow_eq_pow_val]
    linear_combination hc - c * ((q⁻¹ : Rˣ) : R) * hq
  have hK : ψ (K q c) * ψ (Kinv q c) = 1 := by rw [← map_mul, K_Kinv, map_one]
  have kill : ∀ {a r : R} (x : B), r * (a - 1) = 1 → ψ (K q c) * x = a • (x * ψ (K q c)) → x = 0 := by
    intro a r x ha hx
    have h1 : (a - 1) • (x * ψ (K q c)) = 0 := by
      rw [sub_smul, ← hx, one_smul, mul_comm, sub_self]
    have h2 : x * ψ (K q c) = 0 := by
      have := congrArg (fun y => r • y) h1
      simpa [smul_smul, ha] using this
    calc x = x * ψ (K q c) * ψ (Kinv q c) := by rw [mul_assoc, hK, mul_one]
      _ = 0 := by rw [h2, zero_mul]
  have hE : ψ (E q c) = 0 := kill _ hu (by rw [← map_mul, K_E, map_smul, map_mul])
  have hF : ψ (F q c) = 0 := kill _ hv (by rw [← map_mul, K_F, map_smul, map_mul])
  refine ⟨hE, hF, ?_⟩
  have h := congrArg ψ (E_F q c)
  rw [map_mul, map_add, map_mul, hE, zero_mul, mul_zero, zero_add, map_smul, map_sub] at h
  have h3 : ψ (K q c) - ψ (Kinv q c) = 0 := by
    have := congrArg (fun y => ((q : R) - ((q⁻¹ : Rˣ) : R)) • y) h.symm
    simpa [smul_smul, mul_comm, hc] using this
  rw [pow_two]
  nth_rewrite 2 [sub_eq_zero.1 h3]
  exact hK

/-- On the two-dimensional module the algebra gives every endomorphism. -/
theorem act_one_surjective (hc : c * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 1) :
    Function.Surjective (act hc 1) := by
  have hE0 : act hc 1 (E q c) (vb 1 0) = 0 := by
    rw [act, ofRepIn_E]; exact irrepE_vb_zero 1 0 rfl
  have hE1 : act hc 1 (E q c) (vb 1 1) = vb 1 0 := by
    rw [act, ofRepIn_E]
    refine (irrepE_vb_succ 1 0 (by omega)).trans ?_
    simp [qintOf]
  have hF0 : act hc 1 (F q c) (vb 1 0) = vb 1 1 := by
    rw [act, ofRepIn_F]
    refine (irrepF_vb 1 0).trans ?_
    simp [qintOf]
  have hF1 : act hc 1 (F q c) (vb 1 1) = 0 := by
    rw [act, ofRepIn_F]
    refine (irrepF_vb 1 1).trans ?_
    simp
  intro f
  refine ⟨f (vb 1 0) 0 • (E q c * F q c) + f (vb 1 0) 1 • F q c + f (vb 1 1) 0 • E q c +
    f (vb 1 1) 1 • (F q c * E q c), ext_vb fun j => ?_⟩
  have hv : ∀ v : V R 1, v = v 0 • vb 1 0 + v 1 • vb 1 1 := fun v => by
    funext i; fin_cases i <;> simp [vb]
  rw [hv (f (vb 1 j))]
  match j with
  | 0 => simp [hE0, hF0, hE1]
  | 1 => simp [hE1, hF1, hF0]

/-- The quantum factorial `[n]!`. -/
abbrev qfact (n : ℕ) : R := qfactOf (q : R) ((q⁻¹ : Rˣ) : R) n

/-- If the quantum integers are units, the monomials in the divided powers are a basis too. -/
theorem divided_basis (h : ∀ n, IsUnit (qfact q n)) :
    ∃ B : Module.Basis Idx R (Uq q c), ∀ x : Idx,
      (qfact q x.1 * qfact q x.2.1) • B x = mon q c x := by
  choose u hu using h
  refine ⟨(basis q c).unitsSMul fun x => (u x.1 * u x.2.1)⁻¹, fun x => ?_⟩
  rw [Module.Basis.unitsSMul_apply, basis_apply, ← hu, ← hu, ← Units.val_mul, Units.smul_def,
    smul_smul, Units.mul_inv, one_smul]

theorem qfact_zero {l n : ℕ} (hl : 0 < l) (hn : l ≤ n)
    (h : qintOf (q : R) ((q⁻¹ : Rˣ) : R) l = 0) : qfact q n = 0 :=
  Finset.prod_eq_zero (Finset.mem_range.2 (show l - 1 < n by omega))
    (by rw [Nat.sub_add_cancel hl]; exact h)

theorem E_pow_ne_zero [Nontrivial R] (n : ℕ) : E q c ^ n ≠ 0 := fun e =>
  (independent q c).ne_zero (0, n, 0) (by simpa [mon, Kz] using e)

theorem F_pow_ne_zero [Nontrivial R] (n : ℕ) : F q c ^ n ≠ 0 := fun e =>
  (independent q c).ne_zero (n, 0, 0) (by simpa [mon, Kz] using e)

/-- If `[l] = 0`, no element of `U` is a divided power `E^n / [n]!` or `F^n / [n]!` for `n ≥ l`. -/
theorem no_divided_power [Nontrivial R] {l n : ℕ} (hl : 0 < l) (hn : l ≤ n)
    (h : qintOf (q : R) ((q⁻¹ : Rˣ) : R) l = 0) (x : Uq q c) :
    qfact q n • x ≠ E q c ^ n ∧ qfact q n • x ≠ F q c ^ n := by
  rw [qfact_zero q hl hn h, zero_smul]
  exact ⟨(E_pow_ne_zero q c n).symm, (F_pow_ne_zero q c n).symm⟩

end Uq

/-- **Every statement of the remark on reducible representations.**

1. Over a field, `H` fixes a line of the plane exactly when its elements are upper triangular in one
   basis.
2. It fixes two lines exactly when its elements are diagonal in one basis.
3. Over a commutative ring, the diagonal entries of a triangular `H` are characters, equal to `1` on
   the commutator subgroup, and the commutator subgroup is commutative.
4. If `t² − t + 1 = 0`, the maps `x (a, b) = (t a, b)` and `y (a, b) = (t a + b, b)`, which are
   `z ↦ t z` and `z ↦ t z + 1` on `z = a / b`, satisfy `x y x = y x y`, the relation of the trefoil group.
   They do not commute, even up to a scalar; no basis makes both diagonal.
5. Over an algebraically closed field, `H` fixes no line exactly when it spans all endomorphisms.
6. The monomials `F^i E^j Kⁿ` are a basis of `U_q(sl₂)` over every commutative ring, for every unit
   `q` and every `c`.
7. The product of two monomials is a power of `q²` times the monomial with added exponents, up to
   lower degree; the graded algebra is commutative exactly when `q² = 1`.
8. If all `[n]!` are units, the monomials in the divided powers are a basis. If `[l] = 0`, then `[n]! = 0`
   for `n ≥ l`, but `Eⁿ` and `Fⁿ` are not zero, so `U_q(sl₂)` has no divided powers of order `n`. In an
   algebra that has one, commutative or not, the power itself is zero.
9. If `c (q − q⁻¹) = 1`, every algebra map to a commutative algebra kills `E` and `F` and sends `K²`
   to `1`, and `U_q(sl₂)` maps onto the endomorphisms of its two-dimensional module. -/
theorem reducible_every_item {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V]
    (b₀ : Module.Basis (Fin 2) k V) (H : Subgroup (V ≃ₗ[k] V))
    {R : Type*} [CommRing R] (q : Rˣ) (c : R) {B : Type*} [CommRing B] [Algebra R B]
    {B' : Type*} [Ring B'] [Algebra R B'] :
    (IsField k →
      ((∃ v, v ≠ 0 ∧ Fixes H v) ↔ ∃ b : Module.Basis (Fin 2) k V, Triangular H b) ∧
      ((∃ v w, LinearIndependent k ![v, w] ∧ Fixes H v ∧ Fixes H w) ↔
        ∃ b : Module.Basis (Fin 2) k V, Diagonal H b)) ∧
    (∀ b : Module.Basis (Fin 2) k V, Triangular H b → ∃ χ₀ χ₁ : H →* k,
      (∀ h : H, h.1 (b 0) = χ₀ h • b 0 ∧ ∃ s : k, h.1 (b 1) = s • b 0 + χ₁ h • b 1) ∧
      (∀ h ∈ commutator H, χ₀ h = 1 ∧ χ₁ h = 1) ∧
      ∀ g ∈ commutator H, ∀ h ∈ commutator H, g * h = h * g) ∧
    (Nontrivial k → ∀ t : k, t ^ 2 - t + 1 = 0 →
      ∃ x y : (Fin 2 → k) ≃ₗ[k] (Fin 2 → k), (∀ v, x v = ![t * v 0, v 1]) ∧ (∀ v, y v = ![t * v 0 + v 1, v 1]) ∧
        x * y * x = y * x * y ∧ (∀ r : k, ¬ ∀ v, x (y v) = r • y (x v)) ∧ x * y ≠ y * x ∧
        Triangular (Subgroup.closure {x, y}) (Pi.basisFun k (Fin 2)) ∧
        ∀ b : Module.Basis (Fin 2) k (Fin 2 → k), ¬ Diagonal (Subgroup.closure {x, y}) b) ∧
    (∀ hK : IsField k, @IsAlgClosed k hK.toField →
      ((¬ ∃ v, v ≠ 0 ∧ Fixes H v) ↔
        Submodule.span k {f : Module.End k V | ∃ h ∈ H, (h : V →ₗ[k] V) = f} = ⊤)) ∧
    (∃ P : Module.Basis Idx R (Uq q c), ∀ x, P x = F q c ^ x.1 * E q c ^ x.2.1 * Kz q c x.2.2) ∧
    ((∀ (i j : ℕ) (n : ℤ) (i' j' : ℕ) (n' : ℤ),
      mon q c (i, j, n) * mon q c (i', j', n') -
        ((q ^ (2 * (n * (j' - i'))) : Rˣ) : R) • mon q c (i + i', j + j', n + n') ∈
          below q c (i + j + (i' + j'))) ∧
      ((∀ x y : Idx, mon q c x * mon q c y - mon q c y * mon q c x ∈ below q c (deg x + deg y)) ↔
        (q : R) ^ 2 = 1)) ∧
    (((∀ n, IsUnit (qfact q n)) → ∃ P : Module.Basis Idx R (Uq q c), ∀ x : Idx,
        (qfact q x.1 * qfact q x.2.1) • P x = mon q c x) ∧
      (Nontrivial R → ∀ l n : ℕ, 0 < l → l ≤ n → qintOf (q : R) ((q⁻¹ : Rˣ) : R) l = 0 →
        qfact q n = 0 ∧ E q c ^ n ≠ 0 ∧ F q c ^ n ≠ 0 ∧
          (∀ x : Uq q c, qfact q n • x ≠ E q c ^ n ∧ qfact q n • x ≠ F q c ^ n) ∧
          ∀ x e : B', qfact q n • x = e ^ n → e ^ n = 0)) ∧
    (∀ hc : c * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 1,
      (∀ ψ : Uq q c →ₐ[R] B,
        ψ (E q c) = 0 ∧ ψ (F q c) = 0 ∧ ψ (K q c) ^ 2 = 1) ∧
      Function.Surjective (act hc 1)) :=
  ⟨fun hK => ⟨fixed_iff_triangular hK b₀ H, two_fixed_iff_diagonal hK b₀ H⟩,
    fun _ hb => exists_characters hb,
    fun _ _ ht => trefoil_pair ht,
    fun hK hc => no_fixed_iff_span hK hc b₀ H,
    ⟨basis q c, basis_apply q c⟩,
    ⟨mon_mul q c, graded_commutative_iff q c⟩,
    ⟨divided_basis q c, fun _ _ _ hl hn h =>
      have h0 := qfact_zero q hl hn h
      ⟨h0, E_pow_ne_zero q c _, F_pow_ne_zero q c _, no_divided_power q c hl hn h, fun x e he => by
        rw [← he, h0, zero_smul]⟩⟩,
    fun hc => ⟨fun ψ => commutative_image q c hc ψ, act_one_surjective q c hc⟩⟩

end

end QOU.UqSl2.Reducible
