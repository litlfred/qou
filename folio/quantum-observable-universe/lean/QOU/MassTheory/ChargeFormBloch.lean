import QOU.Core.ChargeForm
import QOU.MassTheory.FiveTwoShapeBlochClass

/-!
# The class of a charge form in the Bloch group

`QOU.Core.ChargeForm` puts the class of a charge form in the extended Bloch group, when logarithms are
given. This file states the same result in the Bloch group of a commutative ring, where the units
themselves take the place of the logarithms.

* `smul_chargeClass_mem`: let `z_a = ∏_k u_k ^ l_ak`. If the `m`-th powers of the two sides of the equations
  `∏_a (1 − z_a) ^ (s_a l_ak) = ∏_j u_j ^ B_kj` agree, then `m · ∑_a s_a [z_a]` is in the Bloch group.
* `wedge_eq_zero_iff`: for free lines the class vanishes exactly when the form is symmetric.
* `fig8_case`, `fiveTwo_case`, `pretzel_case`: the shapes of `4₁`, `5₂` and the `(−2,3,7)` pretzel knot. Each
  needs only its charges, its form and one identity for each tile. For the pretzel knot `−1` is a line too.
* `charge_form_bloch_statement`: the statement of the paper.

-- Ref: [nahm2007] Nahm, Conformal field theory and torsion elements of the Bloch group, in Frontiers in Number Theory, Physics and Geometry II (2007) 67-132.
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-/

set_option autoImplicit false

namespace QOU.Archimedean.ChargeFormBloch

open QOU.Core.ChargeForm QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.FiveTwoShapeBloch

section Free

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]

/-- **For free lines the symmetry of the form is necessary and sufficient.** -/
theorem wedge_eq_zero_iff (l : ι → κ → ℤ) (s : ι → ℤ) (q : ι → κ → ℤ) :
    ∑ a, s a • QOU.Core.AlternatingSquare.wedge (l a) (q a) = 0 ↔
      ∀ j k, ∑ a, s a * l a j * q a k = ∑ a, s a * l a k * q a j := by
  refine ⟨symm_of_wedge_eq_zero l s q, fun h => ?_⟩
  let Q : ChargeForm ι κ := ⟨l, s, fun k j => ∑ a, s a * l a k * q a j, h⟩
  have single : ∀ x : κ → ℤ, ∑ k, x k • (Pi.single k 1 : κ → ℤ) = x := fun x => by
    funext i
    simp [Finset.sum_apply, Pi.single_apply]
  have h1 := sum_pairing Q QOU.Core.AlternatingSquare.wedge QOU.Core.AlternatingSquare.wedge_self
    (u := fun k => (Pi.single k 1 : κ → ℤ)) (t := 0) (f := q) fun k => by
      have h2 := rows_of_symm l s q (fun k => (Pi.single k 1 : κ → ℤ)) k
      simp only [single] at h2
      simp only [Q, single, Pi.zero_apply, add_zero]
      exact h2
  simp only [ChargeForm.tileLog, Q, single, Pi.zero_apply, map_zero, Finset.sum_const_zero] at h1
  exact h1

end Free

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

section General

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]

/-- The shape `∏_k u_k ^ l_ak` of a tile. -/
def shape (Q : ChargeForm ι κ) (u : κ → Fˣ) (a : ι) : Fˣ := ∏ k, u k ^ Q.l a k

/-- The class `∑_a s_a [z_a]`. -/
noncomputable def chargeClass (Q : ChargeForm ι κ) (u : κ → Fˣ) : PreBloch F :=
  ∑ a, Q.s a • cls (shape Q u a : F)

/-- **The class of a charge form.** If the equations hold after raising both sides to the power `m`, then
`m` times the class is in the Bloch group. -/
theorem smul_chargeClass_mem (Q : ChargeForm ι κ) (u : κ → Fˣ) (v : ι → Fˣ)
    (hv : ∀ a, (v a : F) = 1 - shape Q u a) (m : ℤ)
    (h : ∀ k, (∏ a, v a ^ (Q.s a * Q.l a k)) ^ m = (∏ j, u j ^ Q.B k j) ^ m) :
    m • chargeClass Q u ∈ BlochGroup F := by
  let U : κ → Additive Fˣ := fun k => Additive.ofMul (u k)
  let V : ι → Additive Fˣ := fun a => Additive.ofMul (v a)
  let t : κ → Additive Fˣ := fun k => ∑ a, (Q.s a * Q.l a k) • V a - ∑ j, Q.B k j • U j
  have ht : ∀ k, m • t k = 0 := fun k => by
    have h1 := congrArg Additive.ofMul (h k)
    simp only [ofMul_zpow, ofMul_prod] at h1
    exact (zsmul_sub _ _ _).trans (sub_eq_zero.2 h1)
  have hz : ∀ a, Additive.ofMul (shape Q u a) = Q.tileLog U a := fun a => by
    simp only [shape, ofMul_prod, ofMul_zpow, ChargeForm.tileLog, U]
  have hd : ∀ a, deltaP (wedge F) wedge_antisymm (cls (shape Q u a : F)) =
      wedge F (Q.tileLog U a) (V a) := fun a => by
    change delta (wedge F) (gen (shape Q u a : F)) = _
    rw [delta_gen _ (shape Q u a).isUnit (hv a ▸ (v a).isUnit), ← hv a, u_units, u_units, hz]
  rw [BlochGroup, AddMonoidHom.mem_ker, map_zsmul, chargeClass, map_sum]
  simp only [map_zsmul, hd]
  rw [sum_pairing Q (wedge F) wedge_self (t := t) fun k => (add_sub_cancel _ _).symm, Finset.smul_sum]
  refine Finset.sum_eq_zero fun k _ => ?_
  rw [← map_zsmul, ht, map_zero]

/-- The case `m = 1`. -/
theorem chargeClass_mem (Q : ChargeForm ι κ) (u : κ → Fˣ) (v : ι → Fˣ)
    (hv : ∀ a, (v a : F) = 1 - shape Q u a)
    (h : ∀ k, ∏ a, v a ^ (Q.s a * Q.l a k) = ∏ j, u j ^ Q.B k j) :
    chargeClass Q u ∈ BlochGroup F := by
  have h1 := smul_chargeClass_mem Q u v hv 1 fun k => by rw [h k]
  rwa [one_smul] at h1

end General

/-! ### Three knots -/

/-- One line and one tile, with charge `l`, multiplicity `1` and form `b`. -/
def one (l b : ℤ) : ChargeForm (Fin 1) (Fin 1) := ⟨fun _ _ => l, fun _ => 1, fun _ _ => b, fun _ _ => rfl⟩

/-- **The shape of `4₁`**: charge `1` and form `−1`, by `1 − ζ = ζ⁻¹`. -/
theorem fig8_case {ζ : F} (h : ζ ^ 2 - ζ + 1 = 0) : cls ζ ∈ BlochGroup F := by
  let U : Fˣ := ⟨ζ, 1 - ζ, by linear_combination -h, by linear_combination -h⟩
  have h1 := chargeClass_mem (one 1 (-1)) (fun _ => U) (fun _ => U⁻¹)
    (fun a => by simp [shape, one]; rfl) fun k => by simp [one]
  simpa [chargeClass, shape, one] using h1

/-- **The shape of `5₂`**: charge `3` and form `6`, by `1 − ε³ = ε²`. -/
theorem fiveTwo_case {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) : cls (ε ^ 3) ∈ BlochGroup F := by
  have h1 := chargeClass_mem (one 3 6) (fun _ => epsUnit h) (fun _ => epsUnit h ^ 2)
    (fun a => by
      simp only [shape, one, Finset.univ_unique, Finset.prod_singleton]
      rw [show (3 : ℤ) = ((3 : ℕ) : ℤ) from rfl, zpow_natCast]
      simp only [Units.val_pow_eq_pow_val, epsUnit_val]
      linear_combination h) fun k => by
    simp only [one, Finset.univ_unique, Finset.prod_singleton, ← zpow_natCast, ← zpow_mul]
    norm_num
  simp only [chargeClass, shape, one, Finset.univ_unique, Finset.sum_singleton, Finset.prod_singleton,
    one_smul] at h1
  rw [show (3 : ℤ) = ((3 : ℕ) : ℤ) from rfl, zpow_natCast, Units.val_pow_eq_pow_val, epsUnit_val] at h1
  exact h1

/-- The charge form of the pretzel class: the lines `−1` and `ε`, the tiles `−ε` with multiplicity `2` and
`ε²`. -/
def pretzel : ChargeForm (Fin 2) (Fin 2) where
  l := ![![1, 1], ![0, 2]]
  s := ![2, 1]
  B := ![![0, -4], ![-4, 2]]
  symm := by decide

/-- **The shapes of the `(−2,3,7)` pretzel knot**, by `1 + ε = ε⁻²` and `1 − ε² = ε³`. -/
theorem pretzel_case {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) :
    (2 : ℤ) • cls (-ε) + cls (ε ^ 2) ∈ BlochGroup F := by
  let E := epsUnit h
  have e0 : (shape pretzel ![-1, E] 0 : F) = -ε := by
    simp [shape, pretzel, Fin.prod_univ_two, E]
  have e1 : (shape pretzel ![-1, E] 1 : F) = ε ^ 2 := by
    simp only [shape, pretzel, Fin.prod_univ_two]
    change (((-1 : Fˣ) ^ (0 : ℤ) * E ^ ((2 : ℕ) : ℤ) : Fˣ) : F) = _
    rw [zpow_zero, one_mul, zpow_natCast, Units.val_pow_eq_pow_val, epsUnit_val]
  have h1 := chargeClass_mem pretzel ![-1, E] ![E⁻¹ ^ 2, E ^ 3]
    (fun a => by
      fin_cases a
      · refine Eq.trans ?_ (congrArg (1 - ·) e0).symm
        change ((E⁻¹ ^ 2 : Fˣ) : F) = _
        rw [Units.val_pow_eq_pow_val, show ((E⁻¹ : Fˣ) : F) = ε + ε ^ 2 from rfl]
        linear_combination (ε + 1) * h
      · refine Eq.trans ?_ (congrArg (1 - ·) e1).symm
        change ((E ^ 3 : Fˣ) : F) = _
        rw [Units.val_pow_eq_pow_val, epsUnit_val]
        linear_combination h) fun k => by
    rw [Fin.prod_univ_two, Fin.prod_univ_two]
    fin_cases k
    · change (E⁻¹ ^ 2) ^ (2 * 1 : ℤ) * (E ^ 3) ^ (1 * 0 : ℤ) = (-1 : Fˣ) ^ (0 : ℤ) * E ^ (-4 : ℤ)
      rw [inv_pow, ← zpow_natCast, ← zpow_natCast, inv_zpow', ← zpow_mul]
      norm_num
    · change (E⁻¹ ^ 2) ^ (2 * 1 : ℤ) * (E ^ 3) ^ (1 * 2 : ℤ) = (-1 : Fˣ) ^ (-4 : ℤ) * E ^ (2 : ℤ)
      have h4 : (-1 : Fˣ) ^ (-4 : ℤ) = 1 := Even.neg_one_zpow (by decide)
      rw [h4, one_mul, inv_pow, ← zpow_natCast, ← zpow_natCast, inv_zpow', ← zpow_mul, ← zpow_mul,
        ← zpow_add]
      norm_num
  rw [chargeClass, Fin.sum_univ_two, e0, e1] at h1
  have h2 : pretzel.s 1 = 1 := rfl
  rw [h2, one_smul] at h1
  exact h1

/-- **The statement of the paper**: the class of a charge form, the role of the symmetry, and the shapes of
three knots. -/
theorem charge_form_bloch_statement (F : Type*) [CommRing F] [Nontrivial F] [DecidableEq F] {ι κ : Type*}
    [Fintype ι] [Fintype κ] [DecidableEq κ] :
    (∀ (Q : ChargeForm ι κ) (u : κ → Fˣ) (v : ι → Fˣ), (∀ a, (v a : F) = 1 - shape Q u a) → ∀ m : ℤ,
      (∀ k, (∏ a, v a ^ (Q.s a * Q.l a k)) ^ m = (∏ j, u j ^ Q.B k j) ^ m) →
        m • chargeClass Q u ∈ BlochGroup F) ∧
    (∀ (l : ι → κ → ℤ) (s : ι → ℤ) (q : ι → κ → ℤ),
      ∑ a, s a • QOU.Core.AlternatingSquare.wedge (l a) (q a) = 0 ↔
        ∀ j k, ∑ a, s a * l a j * q a k = ∑ a, s a * l a k * q a j) ∧
    (∀ ζ : F, ζ ^ 2 - ζ + 1 = 0 → cls ζ ∈ BlochGroup F) ∧
    ∀ ε : F, ε ^ 3 + ε ^ 2 - 1 = 0 →
      cls (ε ^ 3) ∈ BlochGroup F ∧ (2 : ℤ) • cls (-ε) + cls (ε ^ 2) ∈ BlochGroup F :=
  ⟨smul_chargeClass_mem, wedge_eq_zero_iff, fun _ => fig8_case, fun _ h => ⟨fiveTwo_case h, pretzel_case h⟩⟩

end QOU.Archimedean.ChargeFormBloch
