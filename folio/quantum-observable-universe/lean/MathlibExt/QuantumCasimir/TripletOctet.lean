import MathlibExt.QuantumCasimir.ModuleCategory
import MathlibExt.QuantumCasimir.TypeA
import MathlibExt.QuantumCasimir.WeylInvariance

/-!
# The weights of the triplet and the octet of the quantum group of `𝔰𝔩₃`

Over a commutative ring `A` and a unit `q`, `triplet q` is the natural module `𝟑` on `A³` and `antitriplet q` is the
module `𝟑̄`. The evaluation `ev : 𝟑 ⊗ 𝟑̄ → A` is a map of modules with unit coefficients, and the octet is its kernel.

* `tripletWt`: the weights of `𝟑` in the basis of fundamental weights;
* `isospin2`, `hyper3`: `2 I₃` and `3 Y` as functions of the weight (`triplet_isospin_hypercharge`);
* `kill3`: three times the Killing form on weights, `3 (μ, μ) = 6 I₃² + (9/2) Y²` (`two_mul_kill3`): the triplet is an
  equilateral triangle (`triplet_equilateral`) and the six roots are a regular hexagon (`roots_hexagon`);
* `reflect_tripletWt`: the simple reflections exchange two adjacent strands;
* `octet_multiplicity`: in the octet, the weight `0` has multiplicity `2`, the six roots have multiplicity `1`, and
  there are no other weights.

-- Ref: [humphreys1972introduction] J. E. Humphreys, Introduction to Lie algebras and representation theory, §13.
-/

open TensorProduct

universe u

namespace QuantumWeight

namespace A2

open QWt

/-! ### Weights in the plane -/

/-- The weight of the `c`-th basis vector of the triplet, in the basis of fundamental weights. -/
def tripletWt (c : Fin 3) : Fin 2 → ℤ := fun i => rootCoord i c

/-- The strand coordinates `(λ₁, λ₂) = (n₁ − n₃, n₂ − n₃)` of a weight. -/
def strand (μ : Fin 2 → ℤ) : ℤ × ℤ := (μ 0 + μ 1, μ 1)

/-- `2 I₃ = λ₁ − λ₂`. -/
def isospin2 (μ : Fin 2 → ℤ) : ℤ := (strand μ).1 - (strand μ).2

/-- `3 Y = λ₁ + λ₂`. -/
def hyper3 (μ : Fin 2 → ℤ) : ℤ := (strand μ).1 + (strand μ).2

/-- Three times the Killing form on weights, normalised by `(α, α) = 2`. -/
def kill3 (μ ν : Fin 2 → ℤ) : ℤ := 2 * μ 0 * ν 0 + μ 0 * ν 1 + μ 1 * ν 0 + 2 * μ 1 * ν 1

/-- The six roots, in cyclic order. -/
def hexagon : Fin 6 → (Fin 2 → ℤ) := ![![2, -1], ![1, 1], ![-1, 2], ![-2, 1], ![-1, -1], ![1, -2]]

/-- The strand coordinates count basis vectors: `(λ₁, λ₂) = (n₁ − n₃, n₂ − n₃)` for a weight `Σ n_c ε_c`. -/
theorem strand_sum (n : Fin 3 → ℤ) : strand (∑ c, n c • tripletWt c) = (n 0 - n 2, n 1 - n 2) := by
  have h : ∀ i : Fin 2, (∑ c, n c • tripletWt c) i = n i.castSucc - n i.succ := fun i => by
    rw [← sum_rootCoord_mul i n, Finset.sum_apply]
    exact Finset.sum_congr rfl fun c _ => mul_comm _ _
  rw [strand, h, h]
  exact Prod.ext (sub_add_sub_cancel _ _ _) rfl

/-- **The triplet**: strand coordinates `(1,0), (0,1), (−1,−1)`, and `(I₃, Y) = (½, ⅓), (−½, ⅓), (0, −⅔)`. -/
theorem triplet_isospin_hypercharge :
    (strand (tripletWt 0) = (1, 0) ∧ strand (tripletWt 1) = (0, 1) ∧ strand (tripletWt 2) = (-1, -1)) ∧
    (isospin2 (tripletWt 0) = 1 ∧ hyper3 (tripletWt 0) = 1) ∧
    (isospin2 (tripletWt 1) = -1 ∧ hyper3 (tripletWt 1) = 1) ∧
    (isospin2 (tripletWt 2) = 0 ∧ hyper3 (tripletWt 2) = -2) := by decide

/-- The Killing form in the coordinates `(I₃, Y)`: `(μ, μ) = 2 (I₃² + ¾ Y²)`. -/
theorem two_mul_kill3 (μ : Fin 2 → ℤ) : 2 * kill3 μ μ = 3 * isospin2 μ ^ 2 + hyper3 μ ^ 2 := by
  simp only [kill3, isospin2, hyper3, strand]; ring

/-- **The triplet is an equilateral triangle** centred at `0`: the squared sides are all `2`. -/
theorem triplet_equilateral :
    (∀ b c, b ≠ c → kill3 (tripletWt b - tripletWt c) (tripletWt b - tripletWt c) = 3 * 2) ∧
      ∑ c, tripletWt c = 0 := by
  constructor
  · decide
  · funext i; fin_cases i <;> decide

/-- **The roots are a regular hexagon**: squared length `2`, consecutive roots at `60°` (`(α, β) = 1`), and each root is
the sum of its two neighbours. They are the differences of two weights of the triplet. -/
theorem roots_hexagon :
    (∀ k, kill3 (hexagon k) (hexagon k) = 3 * 2 ∧ kill3 (hexagon k) (hexagon (k + 1)) = 3 * 1 ∧
      hexagon k + hexagon (k + 2) = hexagon (k + 1)) ∧
    (∀ b c, b ≠ c → ∃ k, tripletWt b - tripletWt c = hexagon k) ∧ Function.Injective hexagon := by
  refine ⟨by decide, by decide, by decide⟩

/-- The simple roots, and the angle of `120°` between them: `(α₁, α₂) = −1`. -/
theorem simple_roots : root (cartanA 2) 0 = hexagon 0 ∧ root (cartanA 2) 1 = hexagon 2 ∧
    kill3 (root (cartanA 2) 0) (root (cartanA 2) 1) = 3 * (-1) := by
  refine ⟨by funext i; fin_cases i <;> rfl, by funext i; fin_cases i <;> rfl, by decide⟩

/-- **The Weyl group permutes the strands**: the reflection `s_i` exchanges the strands `i` and `i + 1`. -/
theorem reflect_tripletWt (i : Fin 2) (c : Fin 3) :
    reflect (cartanA 2) i (tripletWt c) = tripletWt (Equiv.swap i.castSucc i.succ c) := by
  funext j; revert i c j; decide

/-- The entry `−1` of the Cartan matrix is `−2 cos(π/3)`: if `ζ² − ζ + 1 = 0`, as for a primitive sixth root of unity,
then `ζ` is a unit and `−(ζ + ζ⁻¹) = −1`. -/
theorem cartan_entry_eq_cos {R : Type*} [CommRing R] {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) :
    ∃ z : Rˣ, (z : R) = ζ ∧ -((z : R) + ((z⁻¹ : Rˣ) : R)) = (cartanA 2 0 1 : ℤ) := by
  have h1 : ζ * (1 - ζ) = 1 := by linear_combination -h
  refine ⟨⟨ζ, 1 - ζ, h1, by rw [mul_comm, h1]⟩, rfl, ?_⟩
  change -(ζ + (1 - ζ)) = ((cartanA 2 0 1 : ℤ) : R)
  rw [show cartanA 2 0 1 = -1 from rfl]; push_cast; ring

/-! ### Modules with a basis permuted by the `E_i`, `F_i` -/

variable {A : Type u} [CommRing A]

/-- The basis vector `e_b` goes to `e_{g b}`, or to `0`. -/
def op (g : Fin 3 → Option (Fin 3)) : Module.End A (Fin 3 → A) where
  toFun f c := ∑ b, if g b = some c then f b else 0
  map_add' f f' := by funext c; simp only [Pi.add_apply, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun b _ => by split_ifs <;> simp
  map_smul' r f := by funext c; simp [Finset.mul_sum]

/-- The basis vectors. -/
abbrev bv (A : Type u) [CommRing A] (b : Fin 3) : Fin 3 → A := Pi.single b 1

lemma op_bv (g : Fin 3 → Option (Fin 3)) (b : Fin 3) : op g (bv A b) = (g b).elim 0 (bv A) := by
  funext c
  change ∑ b', (if g b' = some c then bv A b b' else 0) = _
  rw [Finset.sum_eq_single b (fun b' _ h => by simp [bv, h]) (by simp)]
  cases h : g b with
  | none => simp
  | some b' => simp [bv, Pi.single_apply, eq_comm]

lemma end_bv_ext {S T : Module.End A (Fin 3 → A)} (h : ∀ b, S (bv A b) = T (bv A b)) : S = T :=
  LinearMap.pi_ext' fun b => LinearMap.ext_ring (h b)

lemma op_mul (g g' : Fin 3 → Option (Fin 3)) : (op g * op g' : Module.End A (Fin 3 → A)) = op fun b => (g' b).bind g :=
  end_bv_ext fun b => by
    rw [Module.End.mul_apply, op_bv, op_bv]
    cases g' b with
    | none => simp
    | some b' => exact op_bv g b'

lemma op_none : (op fun _ => none : Module.End A (Fin 3 → A)) = 0 := end_bv_ext fun b => by rw [op_bv]; rfl

/-- The projection to the weight `μ`, for given weights of the basis vectors. -/
def pr (wt : Fin 3 → Fin 2 → ℤ) (μ : Fin 2 → ℤ) : Module.End A (Fin 3 → A) :=
  op fun b => if wt b = μ then some b else none

lemma pr_bv (wt : Fin 3 → Fin 2 → ℤ) (μ : Fin 2 → ℤ) (b : Fin 3) :
    pr wt μ (bv A b) = if wt b = μ then bv A b else 0 := by
  rw [pr, op_bv]; split_ifs <;> rfl

/-- A module from tables for the action of `E_i` and `F_i` on a basis of three vectors. -/
def ofTable (q : Aˣ) (wt : Fin 3 → Fin 2 → ℤ) (up dn : Fin 2 → Fin 3 → Option (Fin 3))
    (hup : ∀ i b c, up i b = some c → wt c = wt b + root (cartanA 2) i)
    (hdn : ∀ i b c, dn i b = some c → wt c = wt b - root (cartanA 2) i)
    (hne : ∀ i j, i ≠ j → ∀ b, (dn j b).bind (up i) = (up i b).bind (dn j))
    (hEF : ∀ i b, (wt b i = 1 ∧ (dn i b).bind (up i) = some b ∧ (up i b).bind (dn i) = none) ∨
      (wt b i = 0 ∧ (dn i b).bind (up i) = none ∧ (up i b).bind (dn i) = none) ∨
      (wt b i = -1 ∧ (dn i b).bind (up i) = none ∧ (up i b).bind (dn i) = some b))
    (huu : ∀ i b, (up i b).bind (up i) = none) (hdd : ∀ i b, (dn i b).bind (dn i) = none)
    (hu3 : ∀ i j, i ≠ j → ∀ b, ((up i b).bind (up j)).bind (up i) = none)
    (hd3 : ∀ i j, i ≠ j → ∀ b, ((dn i b).bind (dn j)).bind (dn i) = none) :
    QWt q (cartanA 2) (fun _ => 1) (Module.End A (Fin 3 → A)) :=
  have key : ∀ (g : Fin 2 → Fin 3 → Option (Fin 3)), (∀ i b, (g i b).bind (g i) = none) →
      (∀ i j, i ≠ j → ∀ b, ((g i b).bind (g j)).bind (g i) = none) → ∀ i j, i ≠ j →
      serre (A := A) (q ^ 1) (1 - cartanA 2 i j).toNat (op (g i)) (op (g j)) = 0 := fun g h2 h3 i j hij => by
    have e : (1 - cartanA 2 i j).toNat = 2 := by revert i j; decide
    have e2 : (op (g i) * op (g i) : Module.End A (Fin 3 → A)) = 0 := by
      rw [op_mul, ← op_none]; exact congrArg op (funext (h2 i))
    have e3 : (op (g i) * op (g j) * op (g i) : Module.End A (Fin 3 → A)) = 0 := by
      rw [mul_assoc, op_mul, op_mul, ← op_none]; exact congrArg op (funext (h3 i j hij))
    rw [e, serre, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one]
    simp only [Nat.sub_zero, pow_zero, mul_one, Nat.reduceSub, pow_one, one_mul, pow_two, e2, e3, zero_mul, mul_assoc,
      Nat.sub_self]
    simp
  { E := fun i => op (up i)
    F := fun i => op (dn i)
    S := Finset.univ.image wt
    P := pr wt
    P_mul := fun μ ν => end_bv_ext fun b => by
      rw [Module.End.mul_apply, pr_bv]
      by_cases h : wt b = ν
      · by_cases h' : μ = ν
        · rw [if_pos h, if_pos h']
        · rw [if_pos h, if_neg h', pr_bv, if_neg (by rw [h]; exact fun e => h' e.symm)]; rfl
      · rw [if_neg h, map_zero]
        by_cases h' : μ = ν
        · rw [if_pos h', pr_bv, if_neg (by rwa [h'])]
        · rw [if_neg h']; rfl
    P_sum := end_bv_ext fun b => by
      rw [LinearMap.sum_apply]
      simp_rw [pr_bv]
      rw [Finset.sum_ite_eq, if_pos (Finset.mem_image_of_mem _ (Finset.mem_univ _))]; rfl
    E_P := fun i μ => end_bv_ext fun b => by
      rw [Module.End.mul_apply, Module.End.mul_apply, pr_bv, op_bv]
      cases h : up i b with
      | none => split_ifs <;> simp [op_bv, h]
      | some c => simp only [Option.elim, pr_bv, hup i b c h, add_left_inj]; split_ifs <;> simp [op_bv, h]
    F_P := fun i μ => end_bv_ext fun b => by
      rw [Module.End.mul_apply, Module.End.mul_apply, pr_bv, op_bv]
      cases h : dn i b with
      | none => split_ifs <;> simp [op_bv, h]
      | some c => simp only [Option.elim, pr_bv, hdn i b c h, sub_left_inj]; split_ifs <;> simp [op_bv, h]
    EF := fun i j μ => end_bv_ext fun b => by
      rw [Module.End.mul_apply, pr_bv]
      by_cases hb : wt b = μ
      · subst hb
        rw [if_pos rfl, op_mul, op_mul, LinearMap.sub_apply, op_bv, op_bv]
        by_cases hij : i = j
        · subst hij
          rw [if_pos rfl, LinearMap.smul_apply, pr_bv, if_pos rfl]
          rcases hEF i b with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ <;> rw [h1, h2, h3] <;> simp [qIntZ]
        · rw [if_neg hij, hne i j hij, sub_self]; rfl
      · rw [if_neg hb, map_zero]
        split_ifs
        · rw [LinearMap.smul_apply, pr_bv, if_neg hb, smul_zero]
        · rfl
    serre_E := key up huu hu3
    serre_F := key dn hdd hd3 }

/-- `e_{i+1} ↦ e_i`. -/
def upT (i : Fin 2) (b : Fin 3) : Option (Fin 3) := if b = i.succ then some i.castSucc else none

/-- `e_i ↦ e_{i+1}`. -/
def dnT (i : Fin 2) (b : Fin 3) : Option (Fin 3) := if b = i.castSucc then some i.succ else none

/-- **The triplet**: `E_i e_{i+1} = e_i`, `F_i e_i = e_{i+1}`. -/
def triplet (q : Aˣ) : QWt q (cartanA 2) (fun _ => 1) (Module.End A (Fin 3 → A)) :=
  ofTable q tripletWt upT dnT (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide)

/-- **The antitriplet**: the opposite weights, `E_i e*_i = e*_{i+1}` and `F_i e*_{i+1} = e*_i`. -/
def antitriplet (q : Aˣ) : QWt q (cartanA 2) (fun _ => 1) (Module.End A (Fin 3 → A)) :=
  ofTable q (fun c => -tripletWt c) dnT upT (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide)

/-! ### Evaluation and the octet -/

/-- `1, −q⁻¹, q⁻²`. -/
def evc (q : Aˣ) (c : Fin 3) : Aˣ := (-q⁻¹) ^ (c : ℕ)

/-- `ev (e_b ⊗ e*_c) = δ_{bc} (−q)^{−c}`. -/
noncomputable def ev (q : Aˣ) : (Fin 3 → A) ⊗[A] (Fin 3 → A) →ₗ[A] A :=
  ∑ c, (evc q c : A) • LinearMap.mul' A A ∘ₗ TensorProduct.map (LinearMap.proj c) (LinearMap.proj c)

lemma ev_bv (q : Aˣ) (b c : Fin 3) : ev q (bv A b ⊗ₜ bv A c) = if b = c then (evc q c : A) else 0 := by
  simp only [ev, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply, TensorProduct.map_tmul,
    LinearMap.proj_apply, LinearMap.mul'_apply, bv, Pi.single_apply]
  rw [Finset.sum_eq_single c (fun x _ h => by simp [h]) (by simp)]
  by_cases h : b = c
  · simp [h]
  · simp [h, Ne.symm h]

lemma ev_left (q : Aˣ) (o : Option (Fin 3)) (c : Fin 3) :
    ev q (o.elim 0 (bv A) ⊗ₜ bv A c) = if o = some c then (evc q c : A) else 0 := by
  cases o with
  | none => simp
  | some b => simpa using ev_bv q b c

lemma ev_right (q : Aˣ) (o : Option (Fin 3)) (b : Fin 3) :
    ev q (bv A b ⊗ₜ o.elim 0 (bv A)) = if o = some b then (evc q b : A) else 0 := by
  cases o with
  | none => simp
  | some c =>
    rw [Option.elim_some, ev_bv]
    by_cases h : b = c
    · subst h; simp
    · rw [if_neg h, if_neg fun e => h (Option.some.inj e).symm]

lemma evc_succ (q : Aˣ) (i : Fin 2) : (evc q i.succ : A) = -(((q⁻¹ : Aˣ) : A) * evc q i.castSucc) := by
  rw [evc, evc, Fin.val_succ, Fin.coe_castSucc, pow_succ']; simp

/-- Linear maps on `A³ ⊗ A³` that agree on the basis agree. -/
lemma tensor_bv_ext {Q : Type*} [AddCommGroup Q] [Module A Q] {f g : (Fin 3 → A) ⊗[A] (Fin 3 → A) →ₗ[A] Q}
    (h : ∀ b c, f (bv A b ⊗ₜ bv A c) = g (bv A b ⊗ₜ bv A c)) : f = g :=
  TensorProduct.ext (LinearMap.pi_ext' fun b => LinearMap.ext_ring (LinearMap.pi_ext' fun c =>
    LinearMap.ext_ring (h b c)))

lemma triplet_wt (q : Aˣ) (b : Fin 3) : (triplet q).P (tripletWt b) (bv A b) = bv A b :=
  (pr_bv _ _ _).trans (if_pos rfl)

lemma antitriplet_wt (q : Aˣ) (b : Fin 3) : (antitriplet q).P (-tripletWt b) (bv A b) = bv A b :=
  (pr_bv _ _ _).trans (if_pos rfl)

variable (q : Aˣ) [hc : TensorClosed q (cartanA 2) (fun _ => 1)]

/-- `𝟑 ⊗ 𝟑̄`. -/
noncomputable def nonet : QWt q (cartanA 2) (fun _ => 1) (Module.End A ((Fin 3 → A) ⊗[A] (Fin 3 → A))) :=
  (triplet q).tensorOf (antitriplet q) hc.symm (hc.serre _ _)

lemma nonet_P (μ : Fin 2 → ℤ) (b c : Fin 3) : (nonet q).P μ (bv A b ⊗ₜ bv A c) =
    if μ = tripletWt b - tripletWt c then bv A b ⊗ₜ bv A c else 0 := by
  rw [sub_eq_add_neg]; exact tensorOf_P (triplet_wt q b) (antitriplet_wt q c) μ

/-- **The evaluation is a map of modules.** -/
theorem intertwines_ev : Intertwines (nonet q) (trivialModule (Module.End A A)) (ev q) := by
  refine ⟨fun i => LinearMap.congr_fun (f := ev q ∘ₗ (nonet q).E i) (g := 0) (tensor_bv_ext fun b c => ?_),
    fun i => LinearMap.congr_fun (f := ev q ∘ₗ (nonet q).F i) (g := 0) (tensor_bv_ext fun b c => ?_),
    fun μ => LinearMap.congr_fun (f := ev q ∘ₗ (nonet q).P μ) (g := (trivialModule (Module.End A A)).P μ ∘ₗ ev q)
      (tensor_bv_ext fun b c => ?_)⟩
  · rw [LinearMap.comp_apply, nonet, tensorOf_E, Kz_weight _ _ _ (antitriplet_wt q c), tmul_smul]
    change ev q (_ • (op (upT i) (bv A b) ⊗ₜ _) + _ ⊗ₜ op (dnT i) (bv A c)) = 0
    rw [op_bv, op_bv, map_add, map_smul, ev_left, ev_right]
    by_cases h : upT i b = some c
    · obtain ⟨rfl, rfl⟩ : b = i.succ ∧ c = i.castSucc := by revert i b c; decide
      have hw : 1 * (-tripletWt i.castSucc) i = -1 := by revert i; decide
      have h' : dnT i i.castSucc = some i.succ := if_pos rfl
      rw [if_pos h, if_pos h', hw, pow_one, zpow_neg_one, evc_succ, smul_eq_mul, add_neg_cancel]
    · have h' : dnT i c ≠ some b := by revert i b c; decide
      rw [if_neg h, if_neg h', smul_zero, add_zero]
  · rw [LinearMap.comp_apply, nonet, tensorOf_F, Kz_weight _ _ _ (triplet_wt q b), ← smul_tmul']
    change ev q (op (dnT i) (bv A b) ⊗ₜ _ + _ • (_ ⊗ₜ op (upT i) (bv A c))) = 0
    rw [op_bv, op_bv, map_add, map_smul, ev_left, ev_right]
    by_cases h : dnT i b = some c
    · obtain ⟨rfl, rfl⟩ : b = i.castSucc ∧ c = i.succ := by revert i b c; decide
      have hw : -1 * tripletWt i.castSucc i = -1 := by revert i; decide
      have h' : upT i i.succ = some i.castSucc := if_pos rfl
      rw [if_pos h, if_pos h', hw, pow_one, zpow_neg_one, evc_succ, smul_eq_mul, neg_add_cancel]
    · have h' : upT i c ≠ some b := by revert i b c; decide
      rw [if_neg h, if_neg h', smul_zero, add_zero]
  · rw [LinearMap.comp_apply, LinearMap.comp_apply, nonet_P, ev_bv]
    change _ = (if μ = 0 then (1 : Module.End A A) else 0) _
    by_cases h : b = c
    · subst h; rw [sub_self]; by_cases h0 : μ = 0 <;> simp [ev_bv, h0]
    · rw [if_neg h, map_zero]; split_ifs <;> simp [ev_bv, h]

omit hc in
/-- The kernel of the evaluation. -/
noncomputable def octetSub : Submodule A ((Fin 3 → A) ⊗[A] (Fin 3 → A)) := LinearMap.ker (ev q)

omit hc in
noncomputable instance : AddCommGroup (octetSub q) := Submodule.addCommGroup _

/-- **The octet**: the kernel of the evaluation. -/
noncomputable def octet : QWt q (cartanA 2) (fun _ => 1) (Module.End A (octetSub q)) :=
  (nonet q).restrict (L := octetSub q) (intertwines_ev q).stable_ker

/-- The multiplicity of a weight in the octet: `2` for `0`, `1` for the six roots, `0` otherwise. -/
def octetMult (μ : Fin 2 → ℤ) : ℕ := if μ = 0 then 2 else if ∃ k, μ = hexagon k then 1 else 0

/-- The coefficient of `e_b ⊗ e*_c`. -/
noncomputable def coef (b c : Fin 3) : (Fin 3 → A) ⊗[A] (Fin 3 → A) →ₗ[A] A :=
  LinearMap.mul' A A ∘ₗ TensorProduct.map (LinearMap.proj b) (LinearMap.proj c)

lemma coef_bv (b c b' c' : Fin 3) : coef b c (bv A b' ⊗ₜ bv A c') = if b' = b ∧ c' = c then 1 else 0 := by
  simp only [coef, LinearMap.comp_apply, TensorProduct.map_tmul, LinearMap.proj_apply, LinearMap.mul'_apply, bv,
    Pi.single_apply]
  by_cases h : b = b' <;> by_cases h' : c = c' <;> simp [h, h', eq_comm]

/-- The projection to a weight space, in coordinates. -/
lemma nonet_P_eq (μ : Fin 2 → ℤ) (z : (Fin 3 → A) ⊗[A] (Fin 3 → A)) : (nonet q).P μ z =
    ∑ b, ∑ c, if μ = tripletWt b - tripletWt c then coef b c z • bv A b ⊗ₜ[A] bv A c else 0 := by
  have h : (nonet q).P μ = ∑ b, ∑ c, if μ = tripletWt b - tripletWt c then
      (coef (A := A) b c).smulRight (bv A b ⊗ₜ[A] bv A c) else 0 := tensor_bv_ext fun b' c' => by
    rw [nonet_P, LinearMap.sum_apply, Finset.sum_eq_single b' (fun b _ hb => ?_) (by simp)]
    · rw [LinearMap.sum_apply, Finset.sum_eq_single c' (fun c _ hc => ?_) (by simp)]
      · split_ifs <;> simp [coef_bv]
      · split_ifs <;> simp [coef_bv, Ne.symm hc]
    · rw [LinearMap.sum_apply]
      exact Finset.sum_eq_zero fun c _ => by split_ifs <;> simp [coef_bv, Ne.symm hb]
  rw [h, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun c _ => by split_ifs <;> rfl

omit hc in
lemma ev_eq (z : (Fin 3 → A) ⊗[A] (Fin 3 → A)) : ev q z = ∑ c, (evc q c : A) * coef c c z := by
  rw [ev, LinearMap.sum_apply]; rfl

/-- **The weights of the octet**: `0` with multiplicity `2` and the six roots with multiplicity `1`. The weight spaces are
free, over every commutative ring. -/
theorem octet_multiplicity (μ : Fin 2 → ℤ) :
    Nonempty (LinearMap.range ((octet q).P μ) ≃ₗ[A] (Fin (octetMult μ) → A)) := by
  by_cases h0 : μ = 0
  · subst h0
    have hm : octetMult 0 = 2 := if_pos rfl
    rw [hm]
    have hd : ∀ b c : Fin 3, (0 : Fin 2 → ℤ) = tripletWt b - tripletWt c ↔ b = c := by decide
    let f : LinearMap.range ((octet q).P 0) →ₗ[A] (Fin 2 → A) :=
      LinearMap.pi (fun k => coef k.succ k.succ) ∘ₗ (octetSub q).subtype ∘ₗ Submodule.subtype _
    let g₀ : (Fin 2 → A) → (Fin 3 → A) ⊗[A] (Fin 3 → A) := fun t =>
      t 0 • bv A 1 ⊗ₜ bv A 1 + t 1 • bv A 2 ⊗ₜ bv A 2 - (evc q 1 * t 0 + evc q 2 * t 1 : A) • bv A 0 ⊗ₜ bv A 0
    have hg : ∀ t, ev q (g₀ t) = 0 := fun t => by simp [g₀, ev_bv, evc, mul_comm]
    have hP : ∀ z, (nonet q).P 0 z = ∑ b, coef b b z • bv A b ⊗ₜ[A] bv A b := fun z => by
      rw [nonet_P_eq]
      refine Finset.sum_congr rfl fun b _ => ?_
      simp_rw [hd]
      rw [Finset.sum_ite_eq, if_pos (Finset.mem_univ _)]
    refine ⟨LinearEquiv.ofBijective f ⟨?_, fun t => ?_⟩⟩
    · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      rintro ⟨⟨z, hz⟩, y, hy⟩ hf
      have h1 : coef 1 1 z = 0 := congrFun hf 0
      have h2 : coef 2 2 z = 0 := congrFun hf 1
      have h3 : (nonet q).P 0 z = z := by
        have : (nonet q).P 0 (y : (Fin 3 → A) ⊗[A] (Fin 3 → A)) = z := congrArg Subtype.val hy
        rw [← this, ← Module.End.mul_apply, (nonet q).P_mul, if_pos rfl]
      have h4 : coef 0 0 z = 0 := by
        have h5 : ev q z = 0 := hz
        rw [ev_eq, Fin.sum_univ_three, h1, h2] at h5
        simpa [evc] using h5
      refine Subtype.ext (Subtype.ext ?_)
      change z = 0
      rw [← h3, hP, Fin.sum_univ_three, h1, h2, h4]; simp
    · refine ⟨⟨⟨g₀ t, hg t⟩, ⟨g₀ t, hg t⟩, Subtype.ext ?_⟩, ?_⟩
      · change (nonet q).P 0 (g₀ t) = g₀ t
        simp [g₀, nonet_P]
      · funext k
        change coef k.succ k.succ (g₀ t) = t k
        fin_cases k <;> simp [g₀, coef_bv]
  · by_cases h1 : ∃ k, μ = hexagon k
    · have hm : octetMult μ = 1 := by rw [octetMult, if_neg h0, if_pos h1]
      rw [hm]
      obtain ⟨b, c, hbc, hμ⟩ : ∃ b c : Fin 3, b ≠ c ∧ μ = tripletWt b - tripletWt c := by
        obtain ⟨k, rfl⟩ := h1; revert k; decide
      have hd : ∀ b' c' : Fin 3, μ = tripletWt b' - tripletWt c' ↔ b' = b ∧ c' = c := by
        subst hμ; revert b c; decide
      have hP : ∀ z, (nonet q).P μ z = coef b c z • bv A b ⊗ₜ[A] bv A c := fun z => by
        rw [nonet_P_eq, Finset.sum_eq_single b (fun b' _ hb => Finset.sum_eq_zero fun c' _ =>
          if_neg fun h => hb ((hd _ _).mp h).1) (fun h => absurd (Finset.mem_univ _) h), Finset.sum_eq_single c (fun c' _ hc =>
          if_neg fun h => hc ((hd _ _).mp h).2) (fun h => absurd (Finset.mem_univ _) h), if_pos ((hd _ _).mpr ⟨rfl, rfl⟩)]
      have hv : ev q (bv A b ⊗ₜ[A] bv A c) = 0 := by rw [ev_bv, if_neg hbc]
      let f : LinearMap.range ((octet q).P μ) →ₗ[A] (Fin 1 → A) :=
        LinearMap.pi (fun _ => coef b c) ∘ₗ (octetSub q).subtype ∘ₗ Submodule.subtype _
      refine ⟨LinearEquiv.ofBijective f ⟨?_, fun t => ?_⟩⟩
      · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
        rintro ⟨⟨z, hz⟩, y, hy⟩ hf
        have h2 : coef b c z = 0 := congrFun hf 0
        have h3 : (nonet q).P μ z = z := by
          have : (nonet q).P μ (y : (Fin 3 → A) ⊗[A] (Fin 3 → A)) = z := congrArg Subtype.val hy
          rw [← this, ← Module.End.mul_apply, (nonet q).P_mul, if_pos rfl]
        refine Subtype.ext (Subtype.ext ?_)
        change z = 0
        rw [← h3, hP, h2, zero_smul]
      · have h4 : ev q (t 0 • bv A b ⊗ₜ[A] bv A c) = 0 := by rw [map_smul, hv, smul_zero]
        refine ⟨⟨⟨_, h4⟩, ⟨_, h4⟩, Subtype.ext ?_⟩, ?_⟩
        · change (nonet q).P μ (t 0 • bv A b ⊗ₜ[A] bv A c) = _
          rw [map_smul, nonet_P, if_pos hμ]
        · funext k
          change coef b c (t 0 • bv A b ⊗ₜ[A] bv A c) = t k
          rw [map_smul, coef_bv, if_pos ⟨rfl, rfl⟩, smul_eq_mul, mul_one, Subsingleton.elim k 0]
    · have hm : octetMult μ = 0 := by rw [octetMult, if_neg h0, if_neg h1]
      rw [hm]
      have hd : ∀ b c : Fin 3, μ ≠ tripletWt b - tripletWt c := fun b c h => by
        by_cases hbc : b = c
        · exact h0 (by rw [h, hbc, sub_self])
        · obtain ⟨k, hk⟩ := roots_hexagon.2.1 b c hbc
          exact h1 ⟨k, h.trans hk⟩
      have hP : (octet q).P μ = 0 := LinearMap.ext fun z => Subtype.ext (by
        change (nonet q).P μ z = 0
        rw [nonet_P_eq]
        exact Finset.sum_eq_zero fun b _ => Finset.sum_eq_zero fun c _ => if_neg (hd b c))
      rw [hP, LinearMap.range_zero]
      exact ⟨LinearEquiv.ofSubsingleton _ _⟩

end A2

end QuantumWeight
