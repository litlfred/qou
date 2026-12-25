import MathlibExt.Sl2ClebschGordan
import MathlibExt.Sl2SymSquareSpinOne
import MathlibExt.Sl2Classification
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.CharZero.Infinite
import Mathlib.RepresentationTheory.Basic

/-!
# The representations `V(n)` of the group `SL₂`, and the passage from `sl₂` to `SL₂`

`MathlibExt.Sl2Modules` has the modules `V(n)` of the Lie algebra `sl₂`. This file gives the same
spaces the action of the group, and proves that the module maps of `sl₂` are the module maps of
the group.

* `SL2 K`: the group of `(a, b, c, d)` with `ad − bc = 1`, and its unipotents `upper t`, `lower t`.
* `SL2.repV n`: the action of `SL2 K` on `V(n)`, that is on binary forms of degree `n`. The vector
  `v_i` is the form `C(n,i) x^{n−i} y^i` (`form`), and `g` substitutes `x ↦ ax + cy`,
  `y ↦ bx + dy` (`form_repV`).
* `Integrates R ρ`: the representation `R` of the group and the module `ρ` of `sl₂` on the same
  space satisfy `R(upper t) = exp(t e)` and `R(lower t) = exp(t f)`. It holds for `repV n` and
  `V(n)` (`integrates_repV`), and passes to tensor products, products and stable subspaces.
* `Integrates.intertwines`: a map of `sl₂`-modules is a map of representations of the group,
  because the unipotents generate `SL2 K` over a field (`SL2.induction`).

## Base ring (§7c)

`SL2 K` is over any commutative ring. The rest is over a field of characteristic `0`: the
exponential divides by factorials, and the unipotents generate the group by dividing by an entry.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lectures 8 and 11
-/

set_option autoImplicit false

open TensorProduct

/-- The group `SL₂(K)`: quadruples `(a, b, c, d)` with `ad − bc = 1`, for the rows `(a, b)` and
`(c, d)`. -/
@[ext] structure SL2 (K : Type*) [CommRing K] where
  /-- The first entry of the first row. -/
  a : K
  /-- The second entry of the first row. -/
  b : K
  /-- The first entry of the second row. -/
  c : K
  /-- The second entry of the second row. -/
  d : K
  det : a * d - b * c = 1

namespace SL2

section Ring

variable {K : Type*} [CommRing K]

instance : Mul (SL2 K) :=
  ⟨fun g h => ⟨g.a * h.a + g.b * h.c, g.a * h.b + g.b * h.d, g.c * h.a + g.d * h.c,
    g.c * h.b + g.d * h.d, by linear_combination (h.a * h.d - h.b * h.c) * g.det + h.det⟩⟩

instance : One (SL2 K) := ⟨⟨1, 0, 0, 1, by ring⟩⟩

instance : Inv (SL2 K) := ⟨fun g => ⟨g.d, -g.b, -g.c, g.a, by linear_combination g.det⟩⟩

@[simp] lemma mul_a (g h : SL2 K) : (g * h).a = g.a * h.a + g.b * h.c := rfl
@[simp] lemma mul_b (g h : SL2 K) : (g * h).b = g.a * h.b + g.b * h.d := rfl
@[simp] lemma mul_c (g h : SL2 K) : (g * h).c = g.c * h.a + g.d * h.c := rfl
@[simp] lemma mul_d (g h : SL2 K) : (g * h).d = g.c * h.b + g.d * h.d := rfl
@[simp] lemma one_a : (1 : SL2 K).a = 1 := rfl
@[simp] lemma one_b : (1 : SL2 K).b = 0 := rfl
@[simp] lemma one_c : (1 : SL2 K).c = 0 := rfl
@[simp] lemma one_d : (1 : SL2 K).d = 1 := rfl
@[simp] lemma inv_a (g : SL2 K) : g⁻¹.a = g.d := rfl
@[simp] lemma inv_b (g : SL2 K) : g⁻¹.b = -g.b := rfl
@[simp] lemma inv_c (g : SL2 K) : g⁻¹.c = -g.c := rfl
@[simp] lemma inv_d (g : SL2 K) : g⁻¹.d = g.a := rfl

instance : Group (SL2 K) where
  mul_assoc g h k := by ext <;> simp <;> ring
  one_mul g := by ext <;> simp
  mul_one g := by ext <;> simp
  inv_mul_cancel g := by
    ext <;> simp
    · linear_combination g.det
    · ring
    · ring
    · linear_combination g.det

/-- The unipotent `x ↦ x`, `y ↦ y + t x`: the exponential of `t e`. -/
def upper (t : K) : SL2 K := ⟨1, t, 0, 1, by ring⟩

/-- The unipotent `x ↦ x + t y`, `y ↦ y`: the exponential of `t f`. -/
def lower (t : K) : SL2 K := ⟨1, 0, t, 1, by ring⟩

end Ring

section Field

variable {K : Type*} [Field K]

/-- **The unipotents generate `SL₂` over a field.** -/
theorem induction {p : SL2 K → Prop} (hu : ∀ t, p (upper t)) (hl : ∀ t, p (lower t))
    (hm : ∀ g h, p g → p h → p (g * h)) (g : SL2 K) : p g := by
  have key : ∀ g : SL2 K, g.c ≠ 0 → p g := by
    intro g hc
    have hg : g = upper ((g.a - 1) / g.c) * lower g.c * upper ((g.d - 1) / g.c) := by
      have hd := g.det
      have h1 : (g.a - 1) / g.c * g.c = g.a - 1 := div_mul_cancel₀ _ hc
      have h2 : (g.d - 1) / g.c * g.c = g.d - 1 := div_mul_cancel₀ _ hc
      ext <;> simp only [upper, lower, mul_a, mul_b, mul_c, mul_d]
      · linear_combination -h1
      · refine mul_left_cancel₀ hc ?_
        linear_combination -hd - (1 + (g.d - 1) / g.c * g.c) * h1 - g.a * h2
      · ring
      · linear_combination -h2
    rw [hg]
    exact hm _ _ (hm _ _ (hu _) (hl _)) (hu _)
  by_cases hc : g.c = 0
  · have hd : g.d ≠ 0 := by
      intro hd
      have := g.det
      rw [hc, hd] at this
      simp at this
    have h1 : p (g * lower 1) := key _ (by simpa [lower, hc] using hd)
    have h2 : g = g * lower 1 * lower (-1) := by
      ext <;> simp [lower]
    rw [h2]
    exact hm _ _ h1 (hl _)
  · exact key g hc

end Field

/-! ### Binary forms -/

section Forms

variable {K : Type*} [Field K]

/-- Substitution of `x ↦ ax + cy`, `y ↦ bx + dy` in a function of `(x, y)`. -/
def subst (g : SL2 K) : Module.End K (K × K → K) :=
  LinearMap.funLeft K K fun z => (g.a * z.1 + g.c * z.2, g.b * z.1 + g.d * z.2)

lemma subst_apply (g : SL2 K) (F : K × K → K) (z : K × K) :
    subst g F z = F (g.a * z.1 + g.c * z.2, g.b * z.1 + g.d * z.2) := rfl

lemma subst_mul (g h : SL2 K) (F : K × K → K) : subst (g * h) F = subst g (subst h F) := by
  funext z
  simp only [subst_apply, mul_a, mul_b, mul_c, mul_d]
  congr 2 <;> ring

/-- The binary form `Σ_i c_i C(n,i) x^{n−i} y^i` of a vector of `V(n)`, as a function. -/
def form (n : ℕ) : (Fin (n + 1) → K) →ₗ[K] (K × K → K) :=
  Fintype.linearCombination K fun i z => (n.choose i : K) * (z.1 ^ (n - i.val) * z.2 ^ i.val)

lemma form_apply (n : ℕ) (c : Fin (n + 1) → K) (z : K × K) :
    form n c z = ∑ i : Fin (n + 1), c i * ((n.choose i : K) * (z.1 ^ (n - i.val) * z.2 ^ i.val)) := by
  simp [form, Fintype.linearCombination_apply, Finset.sum_apply]

lemma form_vn (n i : ℕ) (z : K × K) :
    form n (Sl2Mod.vn K n i) z = (n.choose i : K) * (z.1 ^ (n - i) * z.2 ^ i) := by
  rw [form_apply]
  by_cases h : i ≤ n
  · rw [Finset.sum_eq_single (⟨i, by omega⟩ : Fin (n + 1))]
    · simp [Sl2Mod.vn_apply]
    · intro j _ hj
      rw [Sl2Mod.vn_apply, if_neg (fun e => hj (Fin.ext e.symm)), zero_mul]
    · simp
  · rw [Nat.choose_eq_zero_of_lt (by omega)]
    simp [Sl2Mod.vn_eq_zero (R := K) (by omega : n < i)]

variable [CharZero K]

/-- A binary form determines its coefficients. -/
theorem form_injective (n : ℕ) : Function.Injective (form (K := K) n) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro c hc
  have hp : (∑ i : Fin (n + 1), Polynomial.C (c i * (n.choose i : K)) * Polynomial.X ^ i.val) = 0 := by
    refine Polynomial.funext fun y => ?_
    have := congrFun hc (1, y)
    rw [form_apply] at this
    simpa [Polynomial.eval_finset_sum, mul_assoc] using this
  funext i
  have := congrArg (fun p => Polynomial.coeff p i.val) hp
  simp only [Polynomial.finset_sum_coeff, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
    Polynomial.coeff_zero] at this
  rw [Finset.sum_eq_single i (fun j _ hj => by rw [if_neg (fun e => hj (Fin.ext e.symm)), mul_zero])
    (by simp)] at this
  have hne : (n.choose i : K) ≠ 0 := by exact_mod_cast (Nat.choose_pos (by omega)).ne'
  simpa [hne] using this

/-! ### The unipotents act by exponentials -/

open Sl2Mod

omit [CharZero K] in
lemma eV_pow_vn (n i : ℕ) (hi : i ≤ n) : ∀ k, k ≤ i →
    (eV (R := K) n ^ k) (vn K n i) = ((k.factorial * (n - i + k).choose k : ℕ) : K) • vn K n (i - k)
  | 0, _ => by simp
  | k + 1, hk => by
    obtain ⟨j, hj⟩ : ∃ j, i - k = j + 1 := ⟨i - k - 1, by omega⟩
    rw [pow_succ', Module.End.mul_apply, eV_pow_vn n i hi k (by omega), map_smul, hj, eV_vn_succ,
      smul_smul, show i - (k + 1) = j by omega]
    congr 1
    have h1 : (n : K) - j = ((n - i + k + 1 : ℕ) : K) := by
      rw [show n - i + k + 1 = n - j by omega, Nat.cast_sub (by omega)]
    rw [h1, ← Nat.cast_mul]
    congr 1
    have h2 := Nat.add_one_mul_choose_eq (n - i + k) k
    (try simp only [Nat.succ_eq_add_one] at h2)
    rw [Nat.factorial_succ, mul_assoc, mul_comm ((n - i + k).choose k), h2, ← add_assoc]
    ring

omit [CharZero K] in
lemma fV_pow_vn (n i : ℕ) : ∀ k,
    (fV (R := K) n ^ k) (vn K n i) = ((k.factorial * (i + k).choose k : ℕ) : K) • vn K n (i + k)
  | 0 => by simp
  | k + 1 => by
    rw [pow_succ', Module.End.mul_apply, fV_pow_vn n i k, map_smul, fV_vn, smul_smul, ← add_assoc]
    congr 1
    rw [show ((i + k : ℕ) : K) + 1 = ((i + k + 1 : ℕ) : K) by push_cast; ring, ← Nat.cast_mul]
    congr 1
    have h2 := Nat.add_one_mul_choose_eq (i + k) k
    (try simp only [Nat.succ_eq_add_one] at h2)
    rw [Nat.factorial_succ, mul_assoc, mul_comm ((i + k).choose k), h2]
    ring

omit [CharZero K] in
lemma inv_factorial_smul_smul {M : Type*} [AddCommGroup M] [Module K M] [Module ℚ M] (k c : ℕ)
    (x : M) : ((k.factorial : ℚ)⁻¹) • ((k.factorial * c : ℕ) : K) • x = (c : K) • x := by
  have h : (k.factorial : ℚ) ≠ 0 := by exact_mod_cast k.factorial_ne_zero
  rw [inv_smul_eq_iff₀ h, Nat.cast_mul, mul_smul, Nat.cast_smul_eq_nsmul K, Nat.cast_smul_eq_nsmul ℚ]

/-- `exp(t e) v_i = Σ_k t^k C(n−i+k, k) v_{i−k}`. -/
lemma exp_eV_vn (n i : ℕ) (hi : i ≤ n) (t : K) :
    IsNilpotent.exp (t • eV (R := K) n) (vn K n i) =
      ∑ k ∈ Finset.range (i + 1), (t ^ k * ((n - i + k).choose k : K)) • vn K n (i - k) := by
  have h0 : ((t • eV (R := K) n) ^ (i + 1)) • vn K n i = 0 := by
    rw [smul_pow, Module.End.smul_def, LinearMap.smul_apply, pow_succ' (eV n),
      Module.End.mul_apply, eV_pow_vn n i hi i le_rfl, map_smul, Nat.sub_self, eV_vn_zero, smul_zero, smul_zero]
  have := IsNilpotent.exp_smul_eq_sum h0 ((V (R := K) n).isNilpotent_e.smul t)
  rw [Module.End.smul_def] at this
  rw [this]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Module.End.smul_def, smul_pow, LinearMap.smul_apply,
    eV_pow_vn n i hi k (by simpa [Nat.lt_succ_iff] using hk), smul_comm, inv_factorial_smul_smul,
    smul_smul]

/-- `exp(t f) v_i = Σ_k t^k C(i+k, k) v_{i+k}`. -/
lemma exp_fV_vn (n i : ℕ) (hi : i ≤ n) (t : K) :
    IsNilpotent.exp (t • fV (R := K) n) (vn K n i) =
      ∑ k ∈ Finset.range (n - i + 1), (t ^ k * ((i + k).choose k : K)) • vn K n (i + k) := by
  have h0 : ((t • fV (R := K) n) ^ (n - i + 1)) • vn K n i = 0 := by
    rw [smul_pow, Module.End.smul_def, LinearMap.smul_apply, fV_pow_vn,
      vn_eq_zero (by omega : n < i + (n - i + 1)), smul_zero, smul_zero]
  have := IsNilpotent.exp_smul_eq_sum h0 ((V (R := K) n).isNilpotent_f.smul t)
  rw [Module.End.smul_def] at this
  rw [this]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Module.End.smul_def, smul_pow, LinearMap.smul_apply, fV_pow_vn, smul_comm,
    inv_factorial_smul_smul, smul_smul]

omit [CharZero K] in
lemma ext_vn {n : ℕ} {M : Type*} [AddCommGroup M] [Module K M] {A B : (Fin (n + 1) → K) →ₗ[K] M}
    (h : ∀ i, i ≤ n → A (vn K n i) = B (vn K n i)) : A = B := by
  refine (Pi.basisFun K (Fin (n + 1))).ext fun i => ?_
  have := h i (by omega)
  rw [vn, dif_pos (by omega : i.val ≤ n)] at this
  simpa using this

/-- Substituting by the unipotent `upper t` in a form is the action of `exp(t e)`. -/
theorem form_exp_e (n : ℕ) (t : K) (c : Fin (n + 1) → K) :
    form n (IsNilpotent.exp (t • eV (R := K) n) c) = subst (upper t) (form n c) := by
  refine LinearMap.congr_fun (f := form n ∘ₗ IsNilpotent.exp (t • eV (R := K) n))
    (g := subst (upper t) ∘ₗ form n) (ext_vn fun i hi => ?_) c
  funext z
  rw [LinearMap.comp_apply, LinearMap.comp_apply, exp_eV_vn n i hi, map_sum, Finset.sum_apply,
    subst_apply, form_vn]
  simp only [upper, one_mul, zero_mul, add_zero]
  rw [add_pow, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ i := by simpa [Nat.lt_succ_iff] using hk
  rw [map_smul, Pi.smul_apply, form_vn, smul_eq_mul]
  have hc : ((n - i + k).choose k : K) * (n.choose (i - k) : K) = n.choose i * i.choose k := by
    norm_cast
    rw [show n - i + k = n - (i - k) by omega, mul_comm]
    have := Nat.choose_mul hi (Nat.sub_le i k)
    rw [show i - (i - k) = k by omega, Nat.choose_symm hk'] at this
    exact this.symm
  rw [mul_pow, show n - (i - k) = (n - i) + k by omega, pow_add]
  linear_combination (t ^ k * (z.1 ^ (n - i) * z.1 ^ k * z.2 ^ (i - k))) * hc

/-- Substituting by the unipotent `lower t` in a form is the action of `exp(t f)`. -/
theorem form_exp_f (n : ℕ) (t : K) (c : Fin (n + 1) → K) :
    form n (IsNilpotent.exp (t • fV (R := K) n) c) = subst (lower t) (form n c) := by
  refine LinearMap.congr_fun (f := form n ∘ₗ IsNilpotent.exp (t • fV (R := K) n))
    (g := subst (lower t) ∘ₗ form n) (ext_vn fun i hi => ?_) c
  funext z
  rw [LinearMap.comp_apply, LinearMap.comp_apply, exp_fV_vn n i hi, map_sum, Finset.sum_apply,
    subst_apply, form_vn]
  simp only [lower, one_mul, zero_mul, zero_add]
  rw [add_comm z.1, add_pow, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n - i := by simpa [Nat.lt_succ_iff] using hk
  rw [map_smul, Pi.smul_apply, form_vn, smul_eq_mul]
  have hc : ((i + k).choose k : K) * (n.choose (i + k) : K) = n.choose i * (n - i).choose k := by
    norm_cast
    rw [mul_comm]
    have := Nat.choose_mul (n := n) (k := i + k) (s := i) (by omega) (by omega)
    rw [show i + k - i = k by omega] at this
    rw [← this, Nat.choose_symm_add]
  rw [mul_pow, show n - (i + k) = n - i - k by omega, pow_add]
  linear_combination (t ^ k * (z.1 ^ (n - i - k) * z.2 ^ i * z.2 ^ k)) * hc

/-! ### The representation -/

lemma exists_repV (n : ℕ) (g : SL2 K) :
    ∃ A : Module.End K (Fin (n + 1) → K), ∀ c, form n (A c) = subst g (form n c) := by
  refine induction (p := fun g => ∃ A : Module.End K (Fin (n + 1) → K),
    ∀ c, form n (A c) = subst g (form n c)) (fun t => ⟨_, form_exp_e n t⟩)
    (fun t => ⟨_, form_exp_f n t⟩) ?_ g
  rintro g h ⟨A, hA⟩ ⟨B, hB⟩
  exact ⟨A * B, fun c => by rw [Module.End.mul_apply, hA, hB, subst_mul]⟩

/-- **The representation `V(n)` of `SL₂(K)`**, on the space of the `sl₂`-module `V(n)`: the group
acts on binary forms of degree `n` by substitution. -/
noncomputable def repV (n : ℕ) : Representation K (SL2 K) (Fin (n + 1) → K) where
  toFun g := (exists_repV n g).choose
  map_one' := LinearMap.ext fun c => form_injective n <| by
    rw [(exists_repV n 1).choose_spec]
    funext z; simp [subst_apply]
  map_mul' g h := LinearMap.ext fun c => form_injective n <| by
    rw [(exists_repV n (g * h)).choose_spec, subst_mul, Module.End.mul_apply,
      (exists_repV n g).choose_spec, (exists_repV n h).choose_spec]

/-- `repV` is substitution in forms. -/
theorem form_repV (n : ℕ) (g : SL2 K) (c : Fin (n + 1) → K) :
    form n (repV n g c) = subst g (form n c) := (exists_repV n g).choose_spec c

/-- The coefficient of `v_0` in `g c` is the value of the form of `c` at `(a, b)`. -/
theorem repV_zero (n : ℕ) (g : SL2 K) (c : Fin (n + 1) → K) :
    repV n g c 0 = form n c (g.a, g.b) := by
  have h := congrFun (form_repV n g c) (1, 0)
  rw [subst_apply, form_apply, Finset.sum_eq_single 0 (fun j _ hj => by
    have : j.val ≠ 0 := fun e => hj (Fin.ext e)
    simp [this]) (by simp)] at h
  simpa using h

/-- The orbit of the highest-weight vector: `g v_0 = Σ_j a^{n−j} c^j v_j`. -/
theorem repV_vn_zero (n : ℕ) (g : SL2 K) (j : Fin (n + 1)) :
    repV n g (vn K n 0) j = g.a ^ (n - j.val) * g.c ^ j.val := by
  have : repV n g (vn K n 0) = fun j => g.a ^ (n - j.val) * g.c ^ j.val := by
    apply form_injective n
    rw [form_repV]
    funext z
    rw [subst_apply, form_vn, form_apply, Nat.choose_zero_right, Nat.cast_one, one_mul, pow_zero,
      mul_one, Nat.sub_zero, add_comm (g.a * z.1), add_pow, Finset.sum_range]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [mul_pow]
    ring
  rw [this]

/-- **The representation `R` of the group integrates the `sl₂`-module `ρ`**: `e` and `f` are
nilpotent, and the unipotents act by their exponentials. -/
structure Integrates {M : Type*} [AddCommGroup M] [Module K M] [Module ℚ M]
    (R : Representation K (SL2 K) M) (ρ : Sl2Mod.Rep K M) : Prop where
  nil_e : IsNilpotent ρ.e
  nil_f : IsNilpotent ρ.f
  upper : ∀ t, R (upper t) = IsNilpotent.exp (t • ρ.e)
  lower : ∀ t, R (lower t) = IsNilpotent.exp (t • ρ.f)

theorem integrates_repV (n : ℕ) : Integrates (repV (K := K) n) (V n) where
  nil_e := (V n).isNilpotent_e
  nil_f := (V n).isNilpotent_f
  upper t := LinearMap.ext fun c => form_injective n <| by rw [form_repV, v_e, form_exp_e]
  lower t := LinearMap.ext fun c => form_injective n <| by rw [form_repV, v_f, form_exp_f]

namespace Integrates

variable {M N : Type*} [AddCommGroup M] [Module K M] [Module ℚ M] [AddCommGroup N] [Module K N]
  [Module ℚ N] {R : Representation K (SL2 K) M} {S : Representation K (SL2 K) N}
  {ρ : Sl2Mod.Rep K M} {σ : Sl2Mod.Rep K N}

omit [CharZero K] in
/-- **From the Lie algebra to the group**: a map of `sl₂`-modules is a map of representations of
the group that integrate them. -/
theorem intertwines (hR : Integrates R ρ) (hS : Integrates S σ) {φ : M →ₗ[K] N}
    (h : Intertwines ρ σ φ) (g : SL2 K) (x : M) : φ (R g x) = S g (φ x) := by
  refine LinearMap.congr_fun (f := φ ∘ₗ R g) (g := S g ∘ₗ φ) ?_ x
  refine induction (p := fun g => φ ∘ₗ R g = S g ∘ₗ φ) (fun t => ?_) (fun t => ?_) ?_ g
  · change φ ∘ₗ R (SL2.upper t) = S (SL2.upper t) ∘ₗ φ
    rw [hR.upper, hS.upper]
    exact (Module.End.commute_exp_left_of_commute (hR.nil_e.smul t) (hS.nil_e.smul t)
      (by rw [LinearMap.smul_comp, LinearMap.comp_smul, h.e])).symm
  · change φ ∘ₗ R (SL2.lower t) = S (SL2.lower t) ∘ₗ φ
    rw [hR.lower, hS.lower]
    exact (Module.End.commute_exp_left_of_commute (hR.nil_f.smul t) (hS.nil_f.smul t)
      (by rw [LinearMap.smul_comp, LinearMap.comp_smul, h.f])).symm
  · intro g h hg hh
    rw [map_mul, map_mul]
    change (φ ∘ₗ R g) ∘ₗ R h = S g ∘ₗ (S h ∘ₗ φ)
    rw [hg, LinearMap.comp_assoc, hh]

/-- The tensor product of integrating pairs. -/
theorem tensor (hR : Integrates R ρ) (hS : Integrates S σ) :
    Integrates (R.tprod S) (ρ.tensor σ) := by
  have nl : ∀ x : Module.End K M, IsNilpotent x → IsNilpotent (x.rTensor N) := fun x hx =>
    hx.map (Module.End.rTensorAlgHom K M N)
  have nr : ∀ y : Module.End K N, IsNilpotent y → IsNilpotent (y.lTensor M) := fun y hy =>
    hy.map (Module.End.lTensorAlgHom K N M)
  have hc : ∀ (x : Module.End K M) (y : Module.End K N), Commute (x.rTensor N) (y.lTensor M) :=
    fun x y => (LinearMap.rTensor_comp_lTensor (M := M) (Q := N) (f := x) (g := y)).trans
      (LinearMap.lTensor_comp_rTensor (M := M) (Q := N) (f := x) (g := y)).symm
  have key : ∀ (x : Module.End K M) (y : Module.End K N), IsNilpotent x → IsNilpotent y → ∀ t : K,
      TensorProduct.map (IsNilpotent.exp (t • x)) (IsNilpotent.exp (t • y)) =
        IsNilpotent.exp (t • (x.rTensor N + y.lTensor M)) := by
    intro x y hx hy t
    have h1 : (IsNilpotent.exp (t • x)).rTensor N = IsNilpotent.exp ((t • x).rTensor N) :=
      IsNilpotent.map_exp (hx.smul t) (Module.End.rTensorAlgHom K M N)
    have h2 : (IsNilpotent.exp (t • y)).lTensor M = IsNilpotent.exp ((t • y).lTensor M) :=
      IsNilpotent.map_exp (hy.smul t) (Module.End.lTensorAlgHom K N M)
    rw [← LinearMap.rTensor_comp_lTensor, h1, h2, smul_add, ← LinearMap.rTensor_smul,
      ← LinearMap.lTensor_smul]
    exact (IsNilpotent.exp_add_of_commute (hc _ _) (nl _ (hx.smul t)) (nr _ (hy.smul t))).symm
  refine ⟨(hc _ _).isNilpotent_add (nl _ hR.nil_e) (nr _ hS.nil_e),
    (hc _ _).isNilpotent_add (nl _ hR.nil_f) (nr _ hS.nil_f), fun t => ?_, fun t => ?_⟩
  · rw [Representation.tprod_apply, hR.upper, hS.upper]
    exact key _ _ hR.nil_e hS.nil_e t
  · rw [Representation.tprod_apply, hR.lower, hS.lower]
    exact key _ _ hR.nil_f hS.nil_f t

omit [CharZero K] in
/-- **A subspace stable under `sl₂` is stable under the group**. -/
theorem mem_of_stable (hR : Integrates R ρ) {p : Submodule K M} (hp : ρ.Stable p) (g : SL2 K)
    {x : M} (hx : x ∈ p) : R g x ∈ p := by
  have key : ∀ X : Module.End K M, IsNilpotent X → (∀ x ∈ p, X x ∈ p) → ∀ t : K, ∀ x ∈ p,
      IsNilpotent.exp (t • X) x ∈ p := by
    intro X hX hXp t x hx
    obtain ⟨k, hk⟩ := hX
    have hk' : (t • X) ^ k = 0 := by rw [smul_pow, hk, smul_zero]
    rw [IsNilpotent.exp_eq_sum hk', LinearMap.sum_apply]
    refine Submodule.sum_mem _ fun i _ => ?_
    have hm : ∀ i, ((t • X) ^ i) x ∈ p := by
      intro i
      induction i with
      | zero => simpa using hx
      | succ i ih => rw [pow_succ', Module.End.mul_apply]; exact p.smul_mem _ (hXp _ ih)
    have hq : ∀ (r : ℚ) (y : M), r • y = (r : K) • y := fun r y =>
      (map_ratCast_smul (AddMonoidHom.id M) K ℚ r y).symm.trans rfl
    rw [LinearMap.smul_apply, hq]
    exact p.smul_mem _ (hm i)
  refine induction (p := fun g => ∀ x ∈ p, R g x ∈ p) (fun t x hx => ?_) (fun t x hx => ?_) ?_ g x hx
  · rw [hR.upper]; exact key _ hR.nil_e (fun x hx => (hp x hx).1) t x hx
  · rw [hR.lower]; exact key _ hR.nil_f (fun x hx => (hp x hx).2.1) t x hx
  · intro g h hg hh x hx
    rw [map_mul, Module.End.mul_apply]
    exact hg _ (hh _ hx)

/-- The product of a family of representations. -/
def repPi {ι : Type*} {M : ι → Type*} [∀ i, AddCommGroup (M i)] [∀ i, Module K (M i)]
    (R : ∀ i, Representation K (SL2 K) (M i)) : Representation K (SL2 K) (∀ i, M i) where
  toFun g := LinearMap.pi fun i => R i g ∘ₗ LinearMap.proj i
  map_one' := by ext; simp
  map_mul' g h := by ext; simp

omit [CharZero K] in
/-- The product of a finite family of integrating pairs. -/
theorem pi {ι : Type*} [Finite ι] {M : ι → Type*} [∀ i, AddCommGroup (M i)] [∀ i, Module K (M i)]
    [∀ i, Module ℚ (M i)] {R : ∀ i, Representation K (SL2 K) (M i)} {ρ : ∀ i, Sl2Mod.Rep K (M i)}
    (h : ∀ i, Integrates (R i) (ρ i)) : Integrates (repPi R) (Rep.pi ρ) := by
  have nil : ∀ (X : Module.End K (∀ i, M i)) (x : ∀ i, Module.End K (M i)),
      (∀ v i, X v i = x i (v i)) → (∀ i, IsNilpotent (x i)) → IsNilpotent X := by
    intro X x hX hx
    choose k hk using hx
    obtain ⟨N, hN⟩ := (Set.finite_range k).bddAbove
    refine ⟨N, LinearMap.ext fun v => funext fun i => ?_⟩
    have : ∀ m v, (X ^ m) v i = (x i ^ m) (v i) := by
      intro m
      induction m with
      | zero => simp
      | succ m ih => intro v; rw [pow_succ, pow_succ, Module.End.mul_apply, ih, hX]; rfl
    rw [this, pow_eq_zero_of_le (hN ⟨i, rfl⟩) (hk i)]; rfl
  have hE := nil (Rep.pi ρ).e (fun i => (ρ i).e) (fun _ _ => rfl) fun i => (h i).nil_e
  have hF := nil (Rep.pi ρ).f (fun i => (ρ i).f) (fun _ _ => rfl) fun i => (h i).nil_f
  refine ⟨hE, hF, fun t => ?_, fun t => ?_⟩ <;>
    refine LinearMap.ext fun v => funext fun i => ?_
  · have := Module.End.commute_exp_left_of_commute (g := LinearMap.proj i) (hE.smul t)
      ((h i).nil_e.smul t) rfl
    change R i (SL2.upper t) (v i) = _
    rw [(h i).upper]
    exact LinearMap.congr_fun this v
  · have := Module.End.commute_exp_left_of_commute (g := LinearMap.proj i) (hF.smul t)
      ((h i).nil_f.smul t) rfl
    change R i (SL2.lower t) (v i) = _
    rw [(h i).lower]
    exact LinearMap.congr_fun this v

end Integrates

end Forms

end SL2
