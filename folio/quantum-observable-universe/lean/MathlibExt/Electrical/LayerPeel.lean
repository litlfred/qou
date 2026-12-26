import MathlibExt.Electrical.AlternatingContraction

/-!
# Peeling off a layer of transvections

Let `Y₀, Y₁, …` be linear forms and `a₀, a₁, …` vectors with `Yⱼ(aᵢ) = 0` unless `j = i ± 1`,
`Y_{i-1}(aᵢ) = eᵢ` and `Y_{i+1}(aᵢ) = -eᵢ`, and let `γ` be a form with `γ(aᵢ) = 0` for `i ≥ 1`. For `x`
in the exterior algebra let `val γ Y k r c x` be the degree zero part of
`γ ⌋ Y₀ ⌋ ⋯ Y_{k-1} ⌋ alt Y r c x`. This is linear in `x`.

`val_layer`: if `x` arises from `y` by the transvections `u_c(t_c), …, u_{2ℓ-1}(t_{2ℓ-1})`, then

`val γ Y k (r + 1) c x = (∏ eᵢ tᵢ) · val γ Y k r (c - 1) (Y_{2ℓ-1} ⌋ y)`,

for `y` that is divisible by a vector on which `γ, Y₀, …, Y_{2ℓ-2}` vanish.
-/

namespace MathlibExt.Electrical.Contraction

open ExteriorAlgebra

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-! ## The degree zero part -/

/-- The degree zero part. -/
def deg0 : ExteriorAlgebra R M →ₐ[R] R := algebraMapInv

theorem deg0_ι_mul (m : M) (x : ExteriorAlgebra R M) : deg0 (ι R m * x) = 0 := by
  rw [map_mul, deg0, algebraMapInv, lift_ι_apply, LinearMap.zero_apply, zero_mul]

theorem deg0_map (g : Module.End R M) (x : ExteriorAlgebra R M) : deg0 (map g x) = deg0 x := by
  induction x using induction_ι with
  | h0 r => rw [AlgHom.commutes]
  | h1 x y hx hy => rw [map_add, map_add, map_add, hx, hy]
  | h2 m x _ => rw [map_mul, map_apply_ι, deg0_ι_mul, deg0_ι_mul]

/-! ## Operators that commute with a vector up to sign -/

/-- `A` commutes with the multiplication by `u` up to the sign `(-1)ʳ`. -/
def Par (u : M) (r : ℕ) (A : Module.End R (ExteriorAlgebra R M)) : Prop :=
  ∀ z, A (ι R u * z) = (-1 : R) ^ r • (ι R u * A z)

variable {u : M} {r s : ℕ} {A B : Module.End R (ExteriorAlgebra R M)}

theorem par_one : Par u 0 (1 : Module.End R (ExteriorAlgebra R M)) := fun z => by simp

theorem par_zero : Par u r (0 : Module.End R (ExteriorAlgebra R M)) := fun z => by simp

theorem Par.add (hA : Par u r A) (hB : Par u r B) : Par u r (A + B) := fun z => by
  rw [LinearMap.add_apply, hA, hB, LinearMap.add_apply, mul_add, smul_add]

theorem Par.mul (hA : Par u r A) (hB : Par u s B) : Par u (r + s) (A * B) := fun z => by
  rw [Module.End.mul_apply, hB, map_smul, hA, smul_smul, pow_add, mul_comm, Module.End.mul_apply]

theorem par_ctr {φ : Module.Dual R M} (h : φ u = 0) : Par u 1 (ctr φ) := fun z => by
  rw [ctr_ι_mul, h, zero_smul, zero_sub, pow_one, neg_one_smul]

theorem Par.deg0 (hA : Par u r A) (z : ExteriorAlgebra R M) : deg0 (A (ι R u * z)) = 0 := by
  rw [hA, map_smul, deg0_ι_mul, smul_zero]

/-- The exchange of the last form. -/
theorem Par.exchange (hA : Par u r A) {φ ψ : Module.Dual R M} {x : ExteriorAlgebra R M}
    (hx : ι R u * x = 0) :
    ψ u * Contraction.deg0 (A (ctr φ x)) = φ u * Contraction.deg0 (A (ctr ψ x)) := by
  have h1 : ψ u • x = ι R u * ctr ψ x := by
    have := ctr_ι_mul ψ u x
    rwa [hx, map_zero, eq_comm, sub_eq_zero] at this
  have h2 : ψ u • ctr φ x = φ u • ctr ψ x - ι R u * ctr φ (ctr ψ x) := by
    rw [← map_smul, h1, ctr_ι_mul]
  have h3 := congrArg (fun z => Contraction.deg0 (A z)) h2
  simp only [map_smul, map_sub, hA.deg0, sub_zero, smul_eq_mul] at h3
  exact h3

theorem Par.deg0_eq_zero (hA : Par u r A) {ψ : Module.Dual R M} {x : ExteriorAlgebra R M}
    (hx : ι R u * x = 0) : ψ u * Contraction.deg0 (A x) = 0 := by
  have h1 : ψ u • x = ι R u * ctr ψ x := by
    have := ctr_ι_mul ψ u x
    rwa [hx, map_zero, eq_comm, sub_eq_zero] at this
  have h3 := congrArg (fun z => Contraction.deg0 (A z)) h1
  simpa only [map_smul, hA.deg0, smul_eq_mul] using h3

variable (γ : Module.Dual R M) (Y : ℕ → Module.Dual R M)

theorem par_alt : ∀ (r c : ℕ), (∀ j < c, Y j u = 0) → Par u r (alt Y r c)
  | 0, _ => fun _ => by rw [alt_zero]; exact par_one
  | _ + 1, 0 => fun _ => by rw [alt_succ_zero]; exact par_zero
  | r + 1, 1 => fun h => by
    rw [alt_succ_one]; exact (par_alt r 0 (by omega)).mul (par_ctr (h 0 one_pos))
  | r + 1, c + 2 => fun h => by
    rw [alt_succ_add_two]
    exact (par_alt (r + 1) c fun j hj => h j (by omega)).add
      ((par_alt r (c + 1) fun j hj => h j (by omega)).mul (par_ctr (h _ (by omega))))
termination_by r c => (r, c)

/-! ## The functionals -/

/-- `γ ⌋ Y₀ ⌋ ⋯ Y_{k-1} ⌋`. -/
def flag : ℕ → Module.End R (ExteriorAlgebra R M)
  | 0 => ctr γ
  | k + 1 => flag k * ctr (Y k)

theorem par_flag (hγ : γ u = 0) : ∀ k, (∀ j < k, Y j u = 0) → Par u (k + 1) (flag γ Y k)
  | 0, _ => par_ctr hγ
  | k + 1, h => (par_flag hγ k fun j hj => h j (by omega)).mul (par_ctr (h k (by omega)))

theorem flag_congr {γ' : Module.Dual R M} {Y' : ℕ → Module.Dual R M} (hγ : γ' = γ) :
    ∀ k, (∀ j < k, Y' j = Y j) → flag γ' Y' k = flag γ Y k
  | 0, _ => by rw [flag, flag, hγ]
  | k + 1, h => by
    rw [flag, flag, flag_congr hγ k fun j hj => h j (by omega), h k (by omega)]

/-- A form that occurs in the flag. -/
theorem flag_mul_ctr : ∀ {k j : ℕ}, j < k → flag γ Y k * ctr (Y j) = 0
  | 0, _, h => absurd h (by omega)
  | k + 1, j, h => by
    rw [flag, mul_assoc]
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with h | rfl
    · rw [ctr_mul_comm]
      refine LinearMap.ext fun x => ?_
      change flag γ Y k (-(ctr (Y j) (ctr (Y k) x))) = 0
      rw [map_neg, neg_eq_zero]
      exact LinearMap.congr_fun (flag_mul_ctr h) _
    · rw [ctr_mul_self, mul_zero]

/-- The degree zero part of `γ ⌋ Y₀ ⌋ ⋯ Y_{k-1} ⌋ alt Y r c x`. -/
def val (k r c : ℕ) : ExteriorAlgebra R M →ₗ[R] R := deg0.toLinearMap ∘ₗ (flag γ Y k * alt Y r c)

theorem val_apply (k r c : ℕ) (x : ExteriorAlgebra R M) :
    val γ Y k r c x = deg0 (flag γ Y k (alt Y r c x)) := rfl

theorem flag_map (g : Module.End R M) : ∀ (k : ℕ) (x : ExteriorAlgebra R M),
    flag γ Y k (map g x) = map g (flag (γ ∘ₗ g) (fun j => Y j ∘ₗ g) k x)
  | 0, x => ctr_map _ _ _
  | k + 1, x => by
    rw [flag, Module.End.mul_apply, ctr_map, flag_map g k]; rfl

theorem alt_map (g : Module.End R M) : ∀ (r c : ℕ) (x : ExteriorAlgebra R M),
    alt Y r c (map g x) = map g (alt (fun j => Y j ∘ₗ g) r c x)
  | 0, _, x => by rw [alt_zero, alt_zero]; rfl
  | _ + 1, 0, x => by
    rw [alt_succ_zero, alt_succ_zero, LinearMap.zero_apply, LinearMap.zero_apply, map_zero]
  | r + 1, 1, x => by
    rw [alt_succ_one, alt_succ_one, Module.End.mul_apply, ctr_map, alt_map g r 0]; rfl
  | r + 1, c + 2, x => by
    rw [alt_succ_add_two, alt_succ_add_two, LinearMap.add_apply, Module.End.mul_apply, ctr_map,
      alt_map g r (c + 1), alt_map g (r + 1) c, LinearMap.add_apply, map_add]; rfl
termination_by r c => (r, c)

theorem val_map (g : Module.End R M) (k r c : ℕ) (x : ExteriorAlgebra R M) :
    val γ Y k r c (map g x) = val (γ ∘ₗ g) (fun j => Y j ∘ₗ g) k r c x := by
  rw [val_apply, alt_map, flag_map, deg0_map, val_apply]

/-! ## Chains of forms and vectors -/

/-- The pairing of the forms `Yⱼ` and the vectors `aᵢ` for `1 ≤ i < m`. -/
structure IsChain (a : ℕ → M) (e : ℕ → R) (m : ℕ) : Prop where
  base : ∀ i, 1 ≤ i → i < m → γ (a i) = 0
  pred : ∀ j, j + 1 < m → Y j (a (j + 1)) = e (j + 1)
  succ : ∀ i, 1 ≤ i → i < m → Y (i + 1) (a i) = -e i
  other : ∀ i j, 1 ≤ i → i < m → j + 1 ≠ i → j ≠ i + 1 → Y j (a i) = 0

variable {γ Y} {a : ℕ → M} {e t : ℕ → R} {m : ℕ}

theorem IsChain.isShift (h : IsChain γ Y a e m) {i : ℕ} (h1 : 1 ≤ i) (hm : i < m) (t : R) :
    IsShift Y (fun j => Y j ∘ₗ trans (a i) (Y i) t) i (t * e i) := by
  have key : ∀ j, Y j ∘ₗ trans (a i) (Y i) t = Y j + (t * Y j (a i)) • Y i := fun j =>
    LinearMap.ext fun v => by
      simp only [LinearMap.comp_apply, trans_apply, map_add, map_smul, LinearMap.add_apply,
        LinearMap.smul_apply, smul_eq_mul]
      ring
  refine ⟨fun j hj => ?_, ?_, fun j h2 h3 => ?_⟩
  · subst hj; rw [key, h.pred j hm]
  · change _ ∘ₗ _ = _
    rw [key, h.succ i h1 hm]
    module
  · change _ ∘ₗ _ = _
    rw [key, h.other i j h1 hm h2 h3, mul_zero, zero_smul, add_zero]

/-- `val` does not change under `uᵢ(t)` if `k < i` and `i ≠ c`. -/
theorem IsChain.val_trans (h : IsChain γ Y a e m) {i k c : ℕ} (h1 : k < i) (hm : i < m) (hc : c ≠ i)
    (r : ℕ) (t : R) (x : ExteriorAlgebra R M) :
    val γ Y k r c (map (trans (a i) (Y i) t) x) = val γ Y k r c x := by
  have hs := h.isShift (by omega) hm t
  have hγ : γ ∘ₗ trans (a i) (Y i) t = γ := LinearMap.ext fun v => by
    rw [LinearMap.comp_apply, trans_apply, map_add, map_smul, map_smul, h.base i (by omega) hm]
    simp
  rw [val_map, val_apply, val_apply, alt_shift hs (by omega) r c hc,
    flag_congr γ Y hγ k fun j hj => hs.other j (by omega) (by omega)]

variable (Y a) in
/-- `u_c(t_c) u_{c+1}(t_{c+1}) ⋯`, with `l` factors. -/
def ops (t : ℕ → R) : ℕ → ℕ → Module.End R M
  | _, 0 => 1
  | c, l + 1 => trans (a c) (Y c) (t c) * ops t (c + 1) l

theorem map_mul_apply (f g : Module.End R M) (x : ExteriorAlgebra R M) :
    map (f * g) x = map f (map g x) := by
  rw [Module.End.mul_eq_comp, ← map_comp_map]; rfl

theorem IsChain.val_ops (h : IsChain γ Y a e m) {k c : ℕ} (r : ℕ) (x : ExteriorAlgebra R M) :
    ∀ (l d : ℕ), k < d → d + l ≤ m → (c < d ∨ d + l ≤ c) →
      val γ Y k r c (map (ops Y a t d l) x) = val γ Y k r c x
  | 0, d, _, _, _ => by rw [ops, Module.End.one_eq_id, map_id]; rfl
  | l + 1, d, h1, h2, h3 => by
    rw [ops, map_mul_apply, h.val_trans h1 (by omega) (by omega),
      h.val_ops r x l (d + 1) (by omega) (by omega) (by omega)]

/-- A form that takes the same values after the operations. -/
theorem IsChain.apply_ops (h : IsChain γ Y a e m) {j : ℕ} (v : M) :
    ∀ (l d : ℕ), 1 ≤ d → d + l ≤ m → j + 1 < d → Y j (ops Y a t d l v) = Y j v
  | 0, _, _, _, _ => rfl
  | l + 1, d, h1, h2, h3 => by
    rw [ops, Module.End.mul_apply, trans_apply, map_add, map_smul, map_smul,
      h.other d j h1 (by omega) (by omega) (by omega), smul_zero, smul_zero, add_zero,
      h.apply_ops v l (d + 1) (by omega) (by omega) (by omega)]

theorem IsChain.base_ops (h : IsChain γ Y a e m) (v : M) :
    ∀ (l d : ℕ), 1 ≤ d → d + l ≤ m → γ (ops Y a t d l v) = γ v
  | 0, _, _, _ => rfl
  | l + 1, d, h1, h2 => by
    rw [ops, Module.End.mul_apply, trans_apply, map_add, map_smul, map_smul,
      h.base d h1 (by omega), smul_zero, smul_zero, add_zero,
      h.base_ops v l (d + 1) (by omega) (by omega)]

/-- The first form that does not vanish on the vector. -/
theorem IsChain.apply_ops_pred (h : IsChain γ Y a e m) {v : M} :
    ∀ (l d : ℕ), d + 1 + l ≤ m → (∀ j < d + l, Y j v = 0) →
      Y d (ops Y a t (d + 1) l v) = (∏ i ∈ Finset.Ico (d + 1) (d + 1 + l), t i * e i) * Y (d + l) v
  | 0, d, _, _ => by simp [ops]
  | l + 1, d, h2, h3 => by
    rw [ops, Module.End.mul_apply, trans_apply, map_add, map_smul, map_smul, h.pred d (by omega),
      h.apply_ops v l (d + 2) (by omega) (by omega) (by omega), h3 d (by omega), zero_add,
      h.apply_ops_pred l (d + 1) (by omega) fun j hj => h3 j (by omega),
      Finset.prod_eq_prod_Ico_succ_bot (by omega : d + 1 < d + 1 + (l + 1)), smul_eq_mul,
      smul_eq_mul, show d + 1 + 1 + l = d + 1 + (l + 1) by omega,
      show d + 1 + l = d + (l + 1) by omega]
    ring

variable (Y) in
/-- `Y_{c-1} + Y_{c-3} + ⋯`. -/
def part : ℕ → Module.Dual R M
  | 0 => 0
  | 1 => Y 0
  | c + 2 => part c + Y (c + 1)

theorem alt_one : ∀ c, alt Y 1 c = ctr (part Y c)
  | 0 => by rw [alt_succ_zero, part, ctr, map_zero]
  | 1 => by rw [alt_succ_one, alt_zero, one_mul, part]
  | c + 2 => by rw [alt_succ_add_two, alt_zero, one_mul, alt_one c, part, ctr_add]

theorem part_eq_zero {v : M} : ∀ c, (∀ j < c, Y j v = 0) → part Y c v = 0
  | 0, _ => rfl
  | 1, h => h 0 one_pos
  | c + 2, h => by
    rw [part, LinearMap.add_apply, part_eq_zero c fun j hj => h j (by omega), h _ (by omega), add_zero]

theorem part_succ {v : M} (c : ℕ) (h : ∀ j < c, Y j v = 0) : part Y (c + 1) v = Y c v := by
  cases c with
  | zero => rfl
  | succ c => rw [part, LinearMap.add_apply, part_eq_zero c fun j hj => h j (by omega), zero_add]

theorem ctr_injective : Function.Injective (ctr : Module.Dual R M → _) := fun φ ψ h =>
  LinearMap.ext fun v => by
    have h1 : ∀ φ : Module.Dual R M, deg0 (ctr φ (ι R v * 1)) = φ v := fun φ => by
      rw [ctr_ι_mul, ctr_one, mul_zero, sub_zero, map_smul, map_one, smul_eq_mul, mul_one]
    rw [← h1, h, h1]

theorem IsChain.part_trans (h : IsChain γ Y a e m) {i c : ℕ} (h1 : 1 ≤ i) (hm : i < m) (hc : c ≠ i)
    (t : R) : part Y c ∘ₗ trans (a i) (Y i) t = part Y c := by
  have e1 : ∀ (g : Module.End R M) c, part Y c ∘ₗ g = part (fun j => Y j ∘ₗ g) c := by
    intro g c
    induction c using Nat.twoStepInduction with
    | zero => rfl
    | one => rfl
    | more c h1 _ => rw [part, part, LinearMap.add_comp, h1]
  refine ctr_injective ?_
  rw [e1, ← alt_one, ← alt_one, alt_shift (h.isShift h1 hm t) (by omega) 1 c hc]

theorem IsChain.part_ops (h : IsChain γ Y a e m) {c : ℕ} : ∀ (l d : ℕ), 1 ≤ d → d + l ≤ m →
    (c < d ∨ d + l ≤ c) → part Y c ∘ₗ ops Y a t d l = part Y c
  | 0, _, _, _, _ => rfl
  | l + 1, d, h1, h2, h3 => by
    rw [ops, Module.End.mul_eq_comp, ← LinearMap.comp_assoc, h.part_trans h1 (by omega) (by omega),
      h.part_ops l (d + 1) (by omega) (by omega) (by omega)]

/-- **Peeling off a layer.** -/
theorem IsChain.val_layer (h : IsChain γ Y a e m) {y : ExteriorAlgebra R M} {v : M} {k r c l : ℕ}
    (hy : ι R v * y = 0) (hγ : γ v = 0) (hv : ∀ j < c + l, Y j v = 0) (hq : IsUnit (Y (c + l) v))
    (hk : k ≤ c) (hm : c + 1 + l ≤ m) :
    val γ Y k (r + 1) (c + 1) (map (ops Y a t (c + 1) l) y)
      = (∏ i ∈ Finset.Ico (c + 1) (c + 1 + l), t i * e i) * val γ Y k r c (ctr (Y (c + l)) y) := by
  set g := ops Y a t (c + 1) l
  set ψ := part Y (c + 1 + l)
  have hψ : ψ ∘ₗ g = ψ := h.part_ops l (c + 1) (by omega) hm (Or.inr le_rfl)
  have hψv : ψ v = Y (c + l) v := by
    rw [show ψ = part Y (c + l + 1) from congrArg _ (by omega)]; exact part_succ _ hv
  have hgy : ι R (g v) * map g y = 0 := by rw [← map_apply_ι, ← map_mul, hy, map_zero]
  have hgv : ∀ j < c, Y j (g v) = 0 := fun j hj => by
    rw [h.apply_ops v l (c + 1) (by omega) hm (by omega), hv j (by omega)]
  have hgγ : γ (g v) = 0 := by rw [h.base_ops v l (c + 1) (by omega) hm, hγ]
  have hψg : ψ (g v) = Y (c + l) v := (LinearMap.congr_fun hψ v).trans hψv
  have hcg : ctr ψ (map g y) = map g (ctr ψ y) := by rw [ctr_map, hψ]
  have hflag : Par (g v) (k + 1) (flag γ Y k) := par_flag γ Y hgγ k fun j hj => hgv j (by omega)
  refine hq.mul_left_cancel ?_
  -- the last form
  have h1 : Y (c + l) v * val γ Y k (r + 1) (c + 1) (map g y)
      = Y (c + l) v * deg0 (flag γ Y k (alt Y r c (ctr (Y c) (map g y)))) := by
    cases c with
    | zero => rw [val_apply, alt_succ_one]; rfl
    | succ c =>
      rw [val_apply, alt_succ_add_two, LinearMap.add_apply, map_add, map_add, mul_add]
      have := (hflag.mul (par_alt Y (r + 1) c fun j hj => hgv j (by omega))).deg0_eq_zero (ψ := ψ) hgy
      rw [hψg] at this
      rw [show deg0 (flag γ Y k (alt Y (r + 1) c (map g y)))
        = deg0 ((flag γ Y k * alt Y (r + 1) c) (map g y)) from rfl, this, zero_add]; rfl
  have h2 := (hflag.mul (par_alt Y r c hgv)).exchange (φ := Y c) (ψ := ψ) hgy
  rw [hψg, h.apply_ops_pred l c hm hv, hcg] at h2
  have h3 : deg0 ((flag γ Y k * alt Y r c) (map g (ctr ψ y))) = val γ Y k r c (ctr ψ y) :=
    h.val_ops r _ l (c + 1) (by omega) hm (Or.inl (by omega))
  have h4 := ((par_flag γ Y hγ k fun j hj => hv j (by omega)).mul
    (par_alt Y r c fun j hj => hv j (by omega))).exchange (φ := Y (c + l)) (ψ := ψ) hy
  rw [hψv] at h4
  have h5 : val γ Y k r c (ctr ψ y) = val γ Y k r c (ctr (Y (c + l)) y) := (hq.mul_left_cancel h4).symm
  rw [h3, h5] at h2
  rw [h1]
  refine Eq.trans h2 ?_
  ring

end MathlibExt.Electrical.Contraction
