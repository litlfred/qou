import BraidKnotOctonion.SkewHowe.TableauUnits
import BraidKnotOctonion.QuantumGLWeightsRing

/-!
# Quantum skew Howe duality on `n + 1` strands

Let `R` be a commutative ring and `q` a unit of `R` with `1 - q^m` a unit for every `m ≠ 0`. Let
the Hecke algebra `H_{n+1}(q)` act on a colour module `C` and on a flavour module `F`. A state
`w ∈ C ⊗ F` is *`q`-exterior* when every strand braid `σ_i ⊗ σ_i` acts on it by `-1`.

`skewHowe`: the `q`-exterior states are `⨁_λ (π_T C) ⊗ (π_{T'} F)`, over the partitions `λ` of
`n + 1`, where `T` is a standard tableau of shape `λ`, `T'` is its transpose, of shape `λ'`, and
`π_T` is the idempotent of the tableau. So colour shape `λ` pairs with flavour shape `λ'`.
The isomorphism is the projection `π_T ⊗ π_{T'}` on each part (`skewHowe_apply`), and it commutes
with all maps of `C` and `F` that commute with the braids (`skewHowe_map`).

The reason is the anti-automorphism `σ_i ↦ -σ_i⁻¹` (`twist`). The `q`-exterior condition says that
`h ⊗ 1` and `1 ⊗ twist h` agree on `w` for every `h` (`exteriorStates_eq_balanced`); the map sends
the Jucys–Murphy elements to their inverses, so it sends `π_T` to `π_{T'}` (`twist_tabIdem`).
-/

namespace QOU.SkewHowe

open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter
open QOU.BraidKnot.CentralIdempotentInvolution
open scoped TensorProduct
open MulOpposite

section Twist

variable {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) (n : ℕ)

include hqi in
theorem σInv_mul_self (i : Fin n) : Hecke.σInv R q qi n i * Hecke.σInv R q qi n i =
    1 - (q - qi) • Hecke.σInv R q qi n i := by
  have ha := Hecke.σ_quadratic_qou R q qi n hqi i
  simp only [Hecke.σInv, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, ha]
  module

/-- **The anti-automorphism `σ_i ↦ -σ_i⁻¹`** of the Hecke algebra. -/
noncomputable def twist : Hecke R q qi n →ₐ[R] (Hecke R q qi n)ᵐᵒᵖ :=
  Hecke.lift R q qi n (fun i => op (-Hecke.σInv R q qi n i))
    (fun i => by
      apply unop_injective
      simp only [unop_mul, unop_op, unop_add, unop_smul, unop_one, neg_mul_neg,
        σInv_mul_self q qi hqi, hqi]
      module)
    (fun i hi => by
      apply unop_injective
      simp only [unop_mul, unop_op, neg_mul, mul_neg, neg_neg]
      have h : Hecke.σUnit R q qi n hqi i * Hecke.σUnit R q qi n hqi ⟨i + 1, hi⟩ *
          Hecke.σUnit R q qi n hqi i = Hecke.σUnit R q qi n hqi ⟨i + 1, hi⟩ *
          Hecke.σUnit R q qi n hqi i * Hecke.σUnit R q qi n hqi ⟨i + 1, hi⟩ :=
        Units.ext (Hecke.σ_braid R q qi n i hi)
      have h' := congrArg (fun u : (Hecke R q qi n)ˣ => ((u⁻¹ : (Hecke R q qi n)ˣ) :
        Hecke R q qi n)) h
      simp only [mul_inv_rev, Units.val_mul] at h'
      exact congrArg Neg.neg h')
    (fun i j h => by
      apply unop_injective
      simp only [unop_mul, unop_op, neg_mul, mul_neg, Hecke.σInv, sub_mul, mul_sub, smul_mul_assoc,
        mul_smul_comm, one_mul, mul_one, Hecke.σ_commute R q qi n i j h]
      module)

@[simp] theorem twist_σ (i : Fin n) :
    twist q qi hqi n (Hecke.σ R q qi n i) = op (-Hecke.σInv R q qi n i) := by
  simp [twist]

theorem twist_qJM (k : ℕ) :
    twist q qi hqi n (qJM R q qi n k) = op (qJMInv R q qi n k) := by
  induction k with
  | zero => rw [qJM_zero, qJMInv_zero, map_one, op_one]
  | succ k ih =>
    by_cases hk : k < n
    · rw [qJM_succ R q qi n hk, qJMInv_succ R q qi n hk, map_mul, map_mul, ih, twist_σ]
      apply unop_injective
      simp only [unop_mul, unop_op, neg_mul, mul_neg, neg_neg, mul_assoc]
    · have h1 : qJM R q qi n (k + 1) = qJM R q qi n k := dif_neg hk
      have h2 : qJMInv R q qi n (k + 1) = qJMInv R q qi n k := dif_neg hk
      rw [h1, h2, ih]

include hqi in
theorem qJMInv_commute (i j : ℕ) : qJMInv R q qi n i * qJMInv R q qi n j =
    qJMInv R q qi n j * qJMInv R q qi n i := by
  have h := congrArg (fun x => unop (twist q qi hqi n x)) (qJM_commute_proved R q qi n j i)
  simpa only [map_mul, twist_qJM, unop_mul, unop_op] using h

/-- **The anti-automorphism sends the idempotent of `T` to that of the transposed tableau.** -/
theorem twist_tabIdem (hq : GenericUnits q) {lam : Nat.Partition (n + 1)} (T : Tab lam) :
    twist q qi hqi n (tabIdem q qi n T) = op (tabIdem q qi n (tr n T)) := by
  apply unop_injective
  rw [tabIdem, map_lagrange]
  simp only [twist_qJM]
  rw [unop_lagrange n _ _ _ (qJMInv_commute q qi hqi n), unop_op,
    lagrange_qJMInv q qi hqi hq n T]

end Twist

variable {R C F : Type*} [CommRing R] [AddCommGroup C] [Module R C] [AddCommGroup F] [Module R F]
variable {q qi : R} (hqi : q * qi = 1) (hq : GenericUnits q) {n : ℕ}
variable (ρ : Hecke R q qi n →ₐ[R] Module.End R C) (B : Hecke R q qi n →ₐ[R] Module.End R F)

/-- **The `q`-exterior states** of colour ⊗ flavour: every strand braid acts by `-1`. -/
noncomputable def exteriorStates : Submodule R (C ⊗[R] F) :=
  ⨅ i, LinearMap.ker
    (TensorProduct.map (ρ (Hecke.σ R q qi n i)) (B (Hecke.σ R q qi n i)) + 1)

theorem mem_exteriorStates {w : C ⊗[R] F} : w ∈ exteriorStates ρ B ↔
    ∀ i, TensorProduct.map (ρ (Hecke.σ R q qi n i)) (B (Hecke.σ R q qi n i)) w = -w := by
  rw [exteriorStates, Submodule.mem_iInf]
  exact forall_congr' fun i => by
    rw [LinearMap.mem_ker, LinearMap.add_apply, Module.End.one_apply, add_eq_zero_iff_eq_neg]

/-- The flavour module as a right module, through `twist`. -/
noncomputable def flavourRight : Hecke R q qi n →ₐ[R] (Module.End R F)ᵐᵒᵖ :=
  (AlgHom.op B).comp (twist q qi hqi n)

theorem unop_flavourRight (h : Hecke R q qi n) :
    unop (flavourRight hqi B h) = B (unop (twist q qi hqi n h)) := rfl

/-- **The `q`-exterior states are the balanced tensors** for the colour action and the twisted
flavour action. -/
theorem exteriorStates_eq_balanced :
    exteriorStates ρ B = balanced ρ (flavourRight hqi B) := by
  ext w
  rw [mem_exteriorStates, mem_balanced]
  have hL : ∀ x y : Hecke R q qi n, act ρ (flavourRight hqi B) x y w =
      TensorProduct.map (ρ x) (B (unop (twist q qi hqi n y))) w := fun _ _ => rfl
  have hσ : ∀ i, TensorProduct.map (ρ (Hecke.σ R q qi n i)) (B (Hecke.σ R q qi n i)) w = -w ↔
      act ρ (flavourRight hqi B) (Hecke.σ R q qi n i) 1 w =
        act ρ (flavourRight hqi B) 1 (Hecke.σ R q qi n i) w := fun i => by
    rw [hL, hL, twist_σ, map_one, map_one, unop_one, unop_op, map_one, map_neg]
    have e1 : B (Hecke.σ R q qi n i) * B (Hecke.σInv R q qi n i) = 1 := by
      rw [← map_mul, Hecke.σ_mul_σInv R q qi n hqi, map_one]
    have e2 : B (Hecke.σInv R q qi n i) * B (Hecke.σ R q qi n i) = 1 := by
      rw [← map_mul, Hecke.σInv_mul_σ R q qi n hqi, map_one]
    generalize B (Hecke.σ R q qi n i) = b at *
    generalize B (Hecke.σInv R q qi n i) = b' at *
    generalize ρ (Hecke.σ R q qi n i) = a at *
    have m1 : ∀ v, TensorProduct.map 1 b' (TensorProduct.map a b v) =
        TensorProduct.map a (1 : Module.End R F) v := fun v => by
      rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, ← Module.End.mul_eq_comp,
        ← Module.End.mul_eq_comp, e2, one_mul]
    have m2 : ∀ v, TensorProduct.map 1 b (TensorProduct.map a (1 : Module.End R F) v) =
        TensorProduct.map a b v := fun v => by
      rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, ← Module.End.mul_eq_comp,
        ← Module.End.mul_eq_comp, mul_one, one_mul]
    have m3 : ∀ v : C ⊗[R] F, TensorProduct.map (1 : Module.End R C) b
        (TensorProduct.map (1 : Module.End R C) b' v) = v := fun v => by
      rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, ← Module.End.mul_eq_comp,
        ← Module.End.mul_eq_comp, e1, one_mul]
      exact LinearMap.congr_fun TensorProduct.map_id v
    have m4 : TensorProduct.map (1 : Module.End R C) (-b') w =
        -TensorProduct.map (1 : Module.End R C) b' w := by
      rw [← neg_one_smul R b', TensorProduct.map_smul_right, LinearMap.smul_apply, neg_one_smul]
    rw [m4]
    constructor
    · intro h; rw [← m1, h, map_neg]
    · intro h; rw [← m2, h, map_neg, m3]
  constructor
  · intro hw h
    have hh : h ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi n)) := by
      rw [HeckeInclusion.adjoin_range_σ_eq_top]; exact Algebra.mem_top
    induction hh using Algebra.adjoin_induction with
    | mem h hh => obtain ⟨i, rfl⟩ := hh; exact (hσ i).1 (hw i)
    | algebraMap r =>
      rw [Algebra.algebraMap_eq_smul_one, act_smul_left, act_smul_right]
    | add x y _ _ hx hy =>
      rw [act, act, map_add, map_add, unop_add, TensorProduct.map_add_left,
        TensorProduct.map_add_right, LinearMap.add_apply, LinearMap.add_apply]
      exact congrArg₂ _ hx hy
    | mul x y _ _ hx hy =>
      have h1 := act_act ρ (flavourRight hqi B) x y 1 1 w
      have h2 := act_act ρ (flavourRight hqi B) x 1 1 y w
      have h3 := act_act ρ (flavourRight hqi B) 1 x y 1 w
      have h4 := act_act ρ (flavourRight hqi B) 1 1 y x w
      simp only [one_mul, mul_one] at h1 h2 h3 h4
      rw [← h1, hy, h2, ← h3, hx, h4]
  · exact fun hw i => (hσ i).2 (hw _)

/-- The split structure of the Hecke algebra given by one tableau for each shape. -/
noncomputable def heckeSplit (T : ∀ lam : Nat.Partition (n + 1), Tab lam) :
    SplitSystem R (Hecke R q qi n) (Nat.Partition (n + 1)) (fun lam => Tab lam) :=
  SplitSystem.ofBlocks (heckeBlocks q qi hqi hq n) T

theorem heckeSplit_e (T : ∀ lam : Nat.Partition (n + 1), Tab lam) (lam : Nat.Partition (n + 1)) :
    (heckeSplit hqi hq T).e lam = tabIdem q qi n (T lam) :=
  (AlgEquiv.symm_apply_eq _).2 (heckeBlocks_tabIdem q qi hqi hq n (T lam)).symm

/-- The part `π_T C` of a Hecke module: the multiplicity space of the shape of `T`. -/
noncomputable abbrev tabPart (ρ : Hecke R q qi n →ₐ[R] Module.End R C)
    {lam : Nat.Partition (n + 1)} (T : Tab lam) : Submodule R C :=
  LinearMap.range (ρ (tabIdem q qi n T))

/-- **Quantum skew Howe duality**: `{q-exterior states} ≃ ⨁_λ (π_T C) ⊗ (π_{T'} F)`. A colour
shape `λ` pairs with the flavour shape `λ'`. -/
noncomputable def skewHowe (T : ∀ lam : Nat.Partition (n + 1), Tab lam) :
    exteriorStates ρ B ≃ₗ[R]
      ∀ lam, tabPart ρ (T lam) ⊗[R] tabPart B (tr n (T lam)) :=
  (LinearEquiv.ofEq _ _ (exteriorStates_eq_balanced hqi ρ B)).trans <|
    (balancedEquiv ρ (flavourRight hqi B) (heckeSplit hqi hq T)).trans <|
      LinearEquiv.piCongrRight fun lam => TensorProduct.congr
        (LinearEquiv.ofEq _ _ (by rw [leftPart, heckeSplit_e]))
        (LinearEquiv.ofEq _ _ (by
          rw [rightPart, heckeSplit_e, unop_flavourRight, twist_tabIdem q qi hqi n hq, unop_op]))

/-- The inclusion of a part into the tensor product. -/
noncomputable def partInclusion {lam mu : Nat.Partition (n + 1)} (T : Tab lam) (T' : Tab mu) :
    tabPart ρ T ⊗[R] tabPart B T' →ₗ[R] C ⊗[R] F :=
  TensorProduct.map (Submodule.subtype _) (Submodule.subtype _)

theorem map_subtype_congr_ofEq {p p' : Submodule R C} {r r' : Submodule R F} (hp : p = p')
    (hr : r = r') (x : p ⊗[R] r) :
    TensorProduct.map p'.subtype r'.subtype
      (TensorProduct.congr (LinearEquiv.ofEq p p' hp) (LinearEquiv.ofEq r r' hr) x) =
        TensorProduct.map p.subtype r.subtype x := by
  subst hp hr
  congr 1
  exact LinearMap.congr_fun TensorProduct.map_id x

/-- On each part the duality is the projection `π_T ⊗ π_{T'}`. -/
theorem skewHowe_apply (T : ∀ lam : Nat.Partition (n + 1), Tab lam) (w : exteriorStates ρ B)
    (lam : Nat.Partition (n + 1)) :
    partInclusion ρ B (T lam) (tr n (T lam)) (skewHowe hqi hq ρ B T w lam) =
      TensorProduct.map (ρ (tabIdem q qi n (T lam))) (B (tabIdem q qi n (tr n (T lam)))) w := by
  have h := ofPart_toPart ρ (flavourRight hqi B) (heckeSplit hqi hq T) lam (w : C ⊗[R] F)
  rw [act, unop_flavourRight, heckeSplit_e, twist_tabIdem q qi hqi n hq, unop_op] at h
  rw [← h, ofPart, partInclusion, skewHowe]
  simp only [LinearEquiv.trans_apply, LinearEquiv.piCongrRight_apply]
  exact map_subtype_congr_ofEq _ _ _

/-- Maps of colour and flavour that commute with the braids preserve the `q`-exterior states. -/
theorem map_mem_exteriorStates (g : Module.End R C) (g' : Module.End R F)
    (hg : ∀ i, g * ρ (Hecke.σ R q qi n i) = ρ (Hecke.σ R q qi n i) * g)
    (hg' : ∀ i, g' * B (Hecke.σ R q qi n i) = B (Hecke.σ R q qi n i) * g')
    {w : C ⊗[R] F} (hw : w ∈ exteriorStates ρ B) :
    TensorProduct.map g g' w ∈ exteriorStates ρ B := by
  rw [mem_exteriorStates] at hw ⊢
  intro i
  rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, ← Module.End.mul_eq_comp,
    ← Module.End.mul_eq_comp, ← hg, ← hg', Module.End.mul_eq_comp, Module.End.mul_eq_comp,
    TensorProduct.map_comp, LinearMap.comp_apply, hw, map_neg]

theorem commute_of_commute_σ (g : Module.End R C)
    (hg : ∀ i, g * ρ (Hecke.σ R q qi n i) = ρ (Hecke.σ R q qi n i) * g) (h : Hecke R q qi n) :
    g * ρ h = ρ h * g := by
  have hh : h ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi n)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; exact Algebra.mem_top
  induction hh using Algebra.adjoin_induction with
  | mem h hh => obtain ⟨i, rfl⟩ := hh; exact hg i
  | algebraMap r => rw [AlgHom.commutes]; exact (Algebra.commutes r g).symm
  | add x y _ _ hx hy => rw [map_add, mul_add, add_mul, hx, hy]
  | mul x y _ _ hx hy => rw [map_mul, ← mul_assoc, hx, mul_assoc, hy, mul_assoc]

/-- **The duality commutes with every pair of maps that commute with the braids**, in particular
with the quantum groups of colour and of flavour. -/
theorem skewHowe_map (T : ∀ lam : Nat.Partition (n + 1), Tab lam)
    (g : Module.End R C) (g' : Module.End R F)
    (hg : ∀ i, g * ρ (Hecke.σ R q qi n i) = ρ (Hecke.σ R q qi n i) * g)
    (hg' : ∀ i, g' * B (Hecke.σ R q qi n i) = B (Hecke.σ R q qi n i) * g')
    (w : exteriorStates ρ B) (lam : Nat.Partition (n + 1)) :
    partInclusion ρ B (T lam) (tr n (T lam)) (skewHowe hqi hq ρ B T
        ⟨TensorProduct.map g g' w, map_mem_exteriorStates ρ B g g' hg hg' w.2⟩ lam) =
      TensorProduct.map g g' (partInclusion ρ B (T lam) (tr n (T lam))
        (skewHowe hqi hq ρ B T w lam)) := by
  rw [skewHowe_apply, skewHowe_apply, ← LinearMap.comp_apply, ← LinearMap.comp_apply,
    ← TensorProduct.map_comp, ← TensorProduct.map_comp, ← Module.End.mul_eq_comp,
    ← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp,
    commute_of_commute_σ ρ g hg, commute_of_commute_σ B g' hg']

include hqi hq in
/-- **`prop:quantum-skew-howe-duality`.** The projections `π_T ⊗ π_{T'}` give an isomorphism from
the `q`-exterior states onto `⨁_λ (π_T C) ⊗ (π_{T'} F)`, and it commutes with all maps of `C` and
`F` that commute with the braids. -/
theorem quantum_skew_howe_duality (T : ∀ lam : Nat.Partition (n + 1), Tab lam) :
    ∃ Φ : exteriorStates ρ B ≃ₗ[R]
        ∀ lam, tabPart ρ (T lam) ⊗[R] tabPart B (tr n (T lam)),
      (∀ (w : exteriorStates ρ B) (lam : Nat.Partition (n + 1)),
        partInclusion ρ B (T lam) (tr n (T lam)) (Φ w lam) =
          TensorProduct.map (ρ (tabIdem q qi n (T lam)))
            (B (tabIdem q qi n (tr n (T lam)))) w) ∧
      ∀ (g : Module.End R C) (g' : Module.End R F)
        (hg : ∀ i, g * ρ (Hecke.σ R q qi n i) = ρ (Hecke.σ R q qi n i) * g)
        (hg' : ∀ i, g' * B (Hecke.σ R q qi n i) = B (Hecke.σ R q qi n i) * g')
        (w : exteriorStates ρ B) (lam : Nat.Partition (n + 1)),
        partInclusion ρ B (T lam) (tr n (T lam))
            (Φ ⟨TensorProduct.map g g' w, map_mem_exteriorStates ρ B g g' hg hg' w.2⟩ lam) =
          TensorProduct.map g g' (partInclusion ρ B (T lam) (tr n (T lam)) (Φ w lam)) :=
  ⟨skewHowe hqi hq ρ B T, skewHowe_apply hqi hq ρ B T, skewHowe_map hqi hq ρ B T⟩

/-- **Quantum skew Howe duality for `gl_d` colour and `gl_f` flavour**: the case
`C = (R^d)^{⊗(n+1)}` and `F = (R^f)^{⊗(n+1)}`, each with Jimbo's braiding. -/
noncomputable def skewHoweGL (d f : ℕ) (T : ∀ lam : Nat.Partition (n + 1), Tab lam) :
    exteriorStates (QuantumGLRing.rhoGL (d := d) q qi hqi n)
        (QuantumGLRing.rhoGL (d := f) q qi hqi n) ≃ₗ[R]
      ∀ lam, tabPart (QuantumGLRing.rhoGL (d := d) q qi hqi n) (T lam) ⊗[R]
        tabPart (QuantumGLRing.rhoGL (d := f) q qi hqi n) (tr n (T lam)) :=
  skewHowe hqi hq _ _ T

end QOU.SkewHowe
