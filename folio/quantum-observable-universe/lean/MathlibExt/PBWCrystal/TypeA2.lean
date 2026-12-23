import MathlibExt.PBWCrystal.Tools
import MathlibExt.UqMinusA2PBW
import MathlibExt.CitedPBWCrystal

/-!
# The two PBW bases of `U_q^-(sl₃)` at `q = 0`

`F₁₂ = F₂F₁ − qF₁F₂` and `F₂₁ = F₁F₂ − qF₂F₁` are the root vectors `T₁(F₂)` and `T₂(F₁)` of the words
`(1,2,1)` and `(2,1,2)` (`T_i = T''_{i,−1}`). Lusztig data are read by roots, `c = (c₁, c₁₂, c₂)`:

  `B c = F₁^{(c₁)} F₁₂^{(c₁₂)} F₂^{(c₂)}`,   `B' c = F₂^{(c₂)} F₂₁^{(c₁₂)} F₁^{(c₁)}`.

**Theorem** (`isCrystalPair`; Salisbury–Schultze–Tingley Lemma 2.16(2), Lusztig). Both families span `L(∞)`, each
represents every element of `B(∞)` once, and the two labels `c`, `c'` of one element satisfy
`c'₁ = max(c₁₂, c₁ + c₁₂ − c₂)`, `c'₁₂ = min(c₁, c₂)`, `c'₂ = max(c₁₂, c₂ + c₁₂ − c₁)`.

*Proof.* The anti-automorphism `σ` that fixes `F₁` and `F₂` exchanges `B` and `B'`. The root vector `F₁₂`
`q`-commutes with `F₁` and `F₂`; at `q = 0` multiplication by it adds `(0,1,0)` to the label of `B` and
`(1,0,1)` to the label of `B'`. This reduces the claim to `c₁₂ = 0`, where
`F₂^{(n)} F₁^{(a)} = ∑ q^{(a−k)(n−k)} F₁^{(a−k)} F₁₂^{(k)} F₂^{(n−k)}`,
and at `q = 0` only the term `k = min(a, n)` is left. ∎
-/

namespace QuantumWeight.PBWCrystal.A2

open UqMinus UqSl2Mod QuantumWeight.A2

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "𝐪" => ((q : Kˣ) : K)
local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

/-- `U_q^-(sl₃)`. -/
abbrev Uq : Type _ := UqMinus cartan q

/-- `F₁`. -/
noncomputable abbrev x1 : Uq q := F cartan q 0
/-- `F₂`. -/
noncomputable abbrev x2 : Uq q := F cartan q 1
/-- `F₁₂ = T₁(F₂) = F₂F₁ − qF₁F₂`. -/
noncomputable def x12 : Uq q := x2 q * x1 q - 𝐪 • (x1 q * x2 q)
/-- `F₂₁ = T₂(F₁) = F₁F₂ − qF₂F₁`. -/
noncomputable def x21 : Uq q := x1 q * x2 q - 𝐪 • (x2 q * x1 q)

theorem x2_x1 : x2 q * x1 q = 𝐪 • (x1 q * x2 q) + x12 q := by rw [x12]; abel
theorem x1_x2 : x1 q * x2 q = 𝐪 • (x2 q * x1 q) + x21 q := by rw [x21]; abel

/-- The two Serre relations, for any two elements. -/
theorem comm_of_rel {A : Type*} [Ring A] [Algebra K A] {x y : A}
    (h : x * x * y - (𝐪 + 𝐩) • (x * y * x) + y * (x * x) = 0) :
    (y * x - 𝐪 • (x * y)) * x = 𝐩 • (x * (y * x - 𝐪 • (x * y))) := by
  simp only [mul_assoc] at h
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
  linear_combination (norm := module) h + pq q • (x * (x * y))

theorem rel_of_comm {A : Type*} [Ring A] [Algebra K A] {x y : A}
    (h : (y * x - 𝐪 • (x * y)) * x = 𝐩 • (x * (y * x - 𝐪 • (x * y)))) :
    x * x * y - (𝐪 + 𝐩) • (x * y * x) + y * (x * x) = 0 := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc] at h
  simp only [mul_assoc]
  linear_combination (norm := module) h - pq q • (x * (x * y))

/-- The same relation, moved past `y`. -/
theorem comm_of_rel' {A : Type*} [Ring A] [Algebra K A] {x y : A}
    (h : y * y * x - (𝐪 + 𝐩) • (y * x * y) + x * (y * y) = 0) :
    y * (y * x - 𝐪 • (x * y)) = 𝐩 • ((y * x - 𝐪 • (x * y)) * y) := by
  simp only [mul_assoc] at h
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
  linear_combination (norm := module) h + pq q • (x * (y * y))

theorem rel_of_comm' {A : Type*} [Ring A] [Algebra K A] {x y : A}
    (h : y * (y * x - 𝐪 • (x * y)) = 𝐩 • ((y * x - 𝐪 • (x * y)) * y)) :
    y * y * x - (𝐪 + 𝐩) • (y * x * y) + x * (y * y) = 0 := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc] at h
  simp only [mul_assoc]
  linear_combination (norm := module) h - pq q • (x * (y * y))

theorem x12_x1 : x12 q * x1 q = 𝐩 • (x1 q * x12 q) := comm_of_rel q (rel q (by decide))
theorem x2_x12 : x2 q * x12 q = 𝐩 • (x12 q * x2 q) := comm_of_rel' q (rel q (by decide))
theorem x21_x2 : x21 q * x2 q = 𝐩 • (x2 q * x21 q) := comm_of_rel q (rel q (by decide))
theorem x1_x21 : x1 q * x21 q = 𝐩 • (x21 q * x1 q) := comm_of_rel' q (rel q (by decide))

theorem x21_x1 : x21 q * x1 q = 𝐪 • (x1 q * x21 q) := by
  rw [x1_x21, smul_smul, qp, one_smul]

theorem x2_x21 : x2 q * x21 q = 𝐪 • (x21 q * x2 q) := by
  rw [x21_x2, smul_smul, qp, one_smul]

theorem x21_x12 : x21 q * x12 q = (1 : K) • (x12 q * x21 q) := by
  have h1 := x21_x1 q
  have h2 := x21_x2 q
  have e1 : x21 q * (x2 q * x1 q) = x2 q * x1 q * x21 q := by
    rw [← mul_assoc, h2, smul_mul_assoc, mul_assoc, h1, mul_smul_comm, smul_smul, pq, one_smul,
      mul_assoc]
  have e2 : x21 q * (x1 q * x2 q) = x1 q * x2 q * x21 q := by
    rw [← mul_assoc, h1, smul_mul_assoc, mul_assoc, h2, mul_smul_comm, smul_smul, qp, one_smul,
      mul_assoc]
  rw [one_smul, x12, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, e1, e2]

/-- Labels `(c₁, c₁₂, c₂)`. -/
abbrev Dat : Type := ℕ × ℕ × ℕ

/-- `F₁^{(c₁)} F₁₂^{(c₁₂)} F₂^{(c₂)}`, the PBW monomial of the word `(1,2,1)`. -/
noncomputable def B (c : Dat) : Uq q := dp q (x1 q) c.1 * dp q (x12 q) c.2.1 * dp q (x2 q) c.2.2

/-- `F₂^{(c₂)} F₂₁^{(c₁₂)} F₁^{(c₁)}`, the PBW monomial of the word `(2,1,2)`. -/
noncomputable def B' (c : Dat) : Uq q := dp q (x2 q) c.2.2 * dp q (x21 q) c.2.1 * dp q (x1 q) c.1

/-- The weight `(c₁ + c₁₂) α₁ + (c₁₂ + c₂) α₂`. -/
def wt (c : Dat) : ℕ × ℕ := (c.1 + c.2.1, c.2.1 + c.2.2)

/-! ### The anti-automorphism `σ` -/

/-- The anti-automorphism `σ` of `U_q^-` with `σ(F_i) = F_i`, as a map to the opposite algebra. -/
noncomputable def sigOp : Uq q →ₐ[K] (Uq q)ᵐᵒᵖ :=
  UqMinus.lift cartan q (fun i => MulOpposite.op (F cartan q i)) fun i j h => by
    have h1 := rel q h
    rw [serreElt, serreLen_cartan h, serre_two]
    apply MulOpposite.unop_injective
    have hd : cartan.d i = 1 := rfl
    simp only [hd, pow_one, MulOpposite.unop_add, MulOpposite.unop_sub, MulOpposite.unop_smul,
      MulOpposite.unop_mul, MulOpposite.unop_op, MulOpposite.unop_zero]
    rw [← h1]
    simp only [mul_assoc]; abel

/-- `σ` as a linear map. -/
noncomputable def sig : Uq q →ₗ[K] Uq q :=
  (MulOpposite.opLinearEquiv K).symm.toLinearMap ∘ₗ (sigOp q).toLinearMap

theorem sig_apply (x : Uq q) : sig q x = (sigOp q x).unop := rfl
theorem sig_mul (x y : Uq q) : sig q (x * y) = sig q y * sig q x := by simp [sig_apply]
@[simp] theorem sig_one : sig q 1 = 1 := by simp [sig_apply]
@[simp] theorem sig_F (i : Fin 2) : sig q (F cartan q i) = F cartan q i := by
  simp [sig_apply, sigOp]
theorem sig_dp (x : Uq q) (n : ℕ) : sig q (dp q x n) = dp q (sig q x) n := by
  rw [sig_apply, dp_op]; rfl

theorem sig_sig (x : Uq q) : sig q (sig q x) = x := by
  have : sig q ∘ₗ sig q = LinearMap.id := by
    have h : ∀ y : Uq q, ∀ x, sig q (sig q x) = x → sig q (sig q (y * x)) = sig q (sig q y) * x := by
      intro y x hx; rw [sig_mul, sig_mul, hx]
    refine linear_ext cartan q (by simp) fun i x hx => ?_
    simp only [LinearMap.comp_apply, LinearMap.id_apply] at hx ⊢
    rw [h _ _ hx, sig_F, sig_F]
  exact LinearMap.congr_fun this x

@[simp] theorem sig_x12 : sig q (x12 q) = x21 q := by simp [x12, x21, sig_mul]
@[simp] theorem sig_x21 : sig q (x21 q) = x12 q := by simp [x12, x21, sig_mul]

theorem sig_B (c : Dat) : sig q (B q c) = B' q c := by
  simp [B, B', sig_mul, sig_dp, mul_assoc]
theorem sig_B' (c : Dat) : sig q (B' q c) = B q c := by rw [← sig_B, sig_sig]

/-! ### Coordinates -/

/-- `F₁` in coordinates. -/
def T1 : Module.End K (Dat → K) where
  toFun f m := qInt q m.1 * f (m.1 - 1, m.2.1, m.2.2)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- `F₂` in coordinates. -/
def T2 : Module.End K (Dat → K) where
  toFun f m := qInt q m.2.1 * f (m.1 + 1, m.2.1 - 1, m.2.2)
    + 𝐪 ^ m.1 * 𝐩 ^ m.2.1 * qInt q m.2.2 * f (m.1, m.2.1, m.2.2 - 1)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- `F₁₂` in coordinates. -/
def W : Module.End K (Dat → K) where
  toFun f m := 𝐩 ^ m.1 * qInt q m.2.1 * f (m.1, m.2.1 - 1, m.2.2)
  map_add' f g := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem T1_apply (f : Dat → K) (a b c : ℕ) : T1 q f (a, b, c) = qInt q a * f (a - 1, b, c) := rfl
theorem T2_apply (f : Dat → K) (a b c : ℕ) : T2 q f (a, b, c) =
  qInt q b * f (a + 1, b - 1, c) + 𝐪 ^ a * 𝐩 ^ b * qInt q c * f (a, b, c - 1) := rfl
theorem W_apply (f : Dat → K) (a b c : ℕ) : W q f (a, b, c) = 𝐩 ^ a * qInt q b * f (a, b - 1, c) :=
  rfl

theorem T_W : T2 q * T1 q - 𝐪 • (T1 q * T2 q) = W q := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c⟩ => ?_
  simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, Pi.sub_apply,
    Pi.smul_apply, smul_eq_mul, T1_apply, T2_apply, W_apply]
  cases a with
  | zero => simp
  | succ a =>
    simp only [Nat.add_sub_cancel]
    have h1 := qInt_succ' q (a + 1)
    linear_combination qInt q b * f (a + 1, b - 1, c) * h1

theorem W_T1 : W q * T1 q = 𝐩 • (T1 q * W q) := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c⟩ => ?_
  simp only [LinearMap.smul_apply, Module.End.mul_apply,
    Pi.smul_apply, smul_eq_mul, T1_apply, W_apply]
  cases a with
  | zero => simp
  | succ a => simp only [Nat.add_sub_cancel]; ring

theorem T2_W : T2 q * W q = 𝐩 • (W q * T2 q) := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c⟩ => ?_
  simp only [LinearMap.smul_apply, Module.End.mul_apply,
    Pi.smul_apply, smul_eq_mul, T2_apply, W_apply]
  cases b with
  | zero => simp
  | succ b => simp only [Nat.add_sub_cancel]; ring

/-- The representation in coordinates. -/
noncomputable def ρ : Uq q →ₐ[K] Module.End K (Dat → K) :=
  UqMinus.lift cartan q ![T1 q, T2 q] fun i j h => by
    rw [serreElt, serreLen_cartan h, serre_two]
    have e1 := T_W q
    fin_cases i <;> fin_cases j
    · exact absurd rfl h
    · simpa [cartan] using rel_of_comm q (x := T1 q) (y := T2 q) (by rw [e1]; exact W_T1 q)
    · simpa [cartan] using rel_of_comm' q (x := T1 q) (y := T2 q) (by rw [e1]; exact T2_W q)
    · exact absurd rfl h

@[simp] theorem ρ_x1 : ρ q (x1 q) = T1 q := by simp [ρ]
@[simp] theorem ρ_x2 : ρ q (x2 q) = T2 q := by simp [ρ]
@[simp] theorem ρ_x12 : ρ q (x12 q) = W q := by rw [← T_W]; simp [x12]
theorem ρ_x21 : ρ q (x21 q) = T1 q * T2 q - 𝐪 • (T2 q * T1 q) := by simp [x21]

/-- The coordinates of an element. -/
noncomputable def co : Uq q →ₗ[K] (Dat → K) :=
  LinearMap.applyₗ (Pi.single (0, 0, 0) 1) ∘ₗ (ρ q).toLinearMap

theorem co_apply (x : Uq q) : co q x = ρ q x (Pi.single (0, 0, 0) 1) := rfl
theorem co_mul (x y : Uq q) : co q (x * y) = ρ q x (co q y) := by simp [co_apply]

theorem single_apply' (m d : Dat) : (Pi.single m 1 : Dat → K) d = if d = m then 1 else 0 := by
  rw [Pi.single_apply]

/-- `F₂₁` in coordinates. -/
theorem ρ_x21_apply (f : Dat → K) (a b c : ℕ) : ρ q (x21 q) f (a, b, c) =
    (1 - 𝐪 ^ 2) * qn q a * 𝐩 ^ b * qInt q c * f (a - 1, b, c - 1)
      - 𝐪 ^ (a + 1) * qInt q b * f (a, b - 1, c) := by
  simp only [ρ_x21, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, Pi.sub_apply,
    Pi.smul_apply, smul_eq_mul, T1_apply, T2_apply]
  cases a with
  | zero => simp [mul_assoc]
  | succ a =>
    simp only [Nat.add_sub_cancel, ← pow_mul_qInt]
    have h1 := qInt_succ q (a + 1)
    linear_combination (-𝐪 * qInt q b * f (a + 1, b - 1, c)) * h1
      - qInt q (a + 1) * qInt q b * f (a + 1, b - 1, c) * qp q

section Units

variable {q} (hu : ∀ n, IsUnit (qInt q (n + 1)))
include hu

theorem co_B (c : Dat) : co q (B q c) = Pi.single c 1 := by
  obtain ⟨a, b, c⟩ := c
  rw [co_apply, B, map_mul, map_mul, dp_map, dp_map, dp_map, ρ_x1, ρ_x2, ρ_x12,
    Module.End.mul_apply, Module.End.mul_apply]
  rw [dp_tower hu (v := fun n => Pi.single (0, 0, n) 1), dp_tower hu (v := fun n => Pi.single (0, n, c) 1),
    dp_tower hu (v := fun n => Pi.single (n, b, c) 1)]
  · intro n; funext ⟨a', b', c'⟩
    simp only [T1_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
    cases a' with
    | zero => simp
    | succ a' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all
  · intro n; funext ⟨a', b', c'⟩
    simp only [W_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
    cases b' with
    | zero => simp
    | succ b' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all
  · intro n; funext ⟨a', b', c'⟩
    simp only [T2_apply, single_apply', Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
    cases c' with
    | zero => simp
    | succ c' => simp only [Nat.add_sub_cancel, Nat.succ_inj]; split_ifs with h <;> simp_all

theorem x1_mul_B (a b c : ℕ) : x1 q * B q (a, b, c) = qInt q (a + 1) • B q (a + 1, b, c) := by
  simp only [B, ← mul_assoc, ← qInt_smul_dp hu, smul_mul_assoc]

theorem x2_mul_B (a b c : ℕ) : x2 q * B q (a, b, c) =
    (𝐪 ^ a * 𝐩 ^ b * qInt q (c + 1)) • B q (a, b, c + 1)
      + qInt q (b + 1) • (dpp q (x1 q) a * dp q (x12 q) (b + 1) * dp q (x2 q) c) := by
  have h1 := dp_comm_add hu (x2_x1 q) (x12_x1 q) a
  have h2 := dp_comm_of (q := q) (x2_x12 q) b
  have h3 := qInt_smul_dp hu (x12 q) b
  have h4 := qInt_smul_dp hu (x2 q) c
  calc x2 q * B q (a, b, c) = x2 q * dp q (x1 q) a * (dp q (x12 q) b * dp q (x2 q) c) := by
        simp only [B, mul_assoc]
    _ = 𝐪 ^ a • (dp q (x1 q) a * ((x2 q * dp q (x12 q) b) * dp q (x2 q) c))
          + dpp q (x1 q) a * ((x12 q * dp q (x12 q) b) * dp q (x2 q) c) := by
        rw [h1]; simp only [add_mul, smul_mul_assoc, mul_assoc]
    _ = _ := by
        rw [h2, ← h3]
        simp only [B, smul_mul_assoc, mul_smul_comm, mul_assoc, ← h4]
        module

theorem coords : Coords (B q) (co q) where
  co_B := co_B hu
  spans := by
    refine top_of_stable cartan q _ (Submodule.subset_span ⟨(0, 0, 0), by simp [B]⟩) ?_
    intro i x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨⟨a, b, c⟩, rfl⟩ := hx
      fin_cases i
      · change x1 q * _ ∈ _
        rw [x1_mul_B hu]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
      · change x2 q * _ ∈ _
        rw [x2_mul_B hu]
        refine Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩))
          (Submodule.smul_mem _ _ ?_)
        cases a with
        | zero => simp
        | succ a => exact Submodule.subset_span ⟨(a, b + 1, c), rfl⟩
    | zero => simp
    | add s t _ _ hs ht => rw [mul_add]; exact Submodule.add_mem _ hs ht
    | smul r s _ hs => rw [mul_smul_comm]; exact Submodule.smul_mem _ r hs

/-- `F₂^{(n)} F₁^{(m)} = ∑ q^{ac} F₁^{(a)} F₁₂^{(b)} F₂^{(c)}`, over `a + b = m`, `b + c = n`. -/
theorem co_x2_x1 (n m a b c : ℕ) : co q (dp q (x2 q) n * dp q (x1 q) m) (a, b, c) =
    if a + b = m ∧ b + c = n then 𝐪 ^ (a * c) else 0 := by
  induction n generalizing a b c with
  | zero =>
    have : dp q (x2 q) 0 * dp q (x1 q) m = B q (m, 0, 0) := by simp [B]
    rw [this, co_B hu, single_apply']
    simp only [Prod.mk.injEq]
    split_ifs with h1 h2 h2
    · obtain ⟨-, -, rfl⟩ := h1; simp
    · omega
    · omega
    · rfl
  | succ n ih =>
    apply (hu n).mul_left_cancel
    rw [← smul_eq_mul, ← Pi.smul_apply, ← map_smul, ← smul_mul_assoc, qInt_smul_dp hu, mul_assoc,
      co_mul, ρ_x2, T2_apply, ih, ih]
    have key : a + b = m ∧ b + c = n + 1 → qInt q (n + 1) * 𝐪 ^ (a * c)
        = qInt q b * 𝐪 ^ ((a + 1) * c) + 𝐪 ^ a * 𝐩 ^ b * qInt q c * 𝐪 ^ (a * (c - 1)) := by
      rintro ⟨-, h⟩
      rw [← h, qInt_add]
      cases c with
      | zero => simp
      | succ c => simp only [Nat.add_sub_cancel]; ring
    by_cases h : a + b = m ∧ b + c = n + 1
    · rw [if_pos h, key h]
      congr 1
      · cases b with
        | zero => simp
        | succ b => rw [if_pos (by omega)]
      · cases c with
        | zero => simp
        | succ c => rw [if_pos (by omega)]
    · rw [if_neg h, mul_zero]
      have h1 : qInt q b * (if a + 1 + (b - 1) = m ∧ b - 1 + c = n then 𝐪 ^ ((a + 1) * c) else 0) = 0 := by
        cases b with
        | zero => simp
        | succ b => rw [if_neg (by omega), mul_zero]
      have h2 : 𝐪 ^ a * 𝐩 ^ b * qInt q c *
          (if a + b = m ∧ b + (c - 1) = n then 𝐪 ^ (a * (c - 1)) else 0) = 0 := by
        cases c with
        | zero => simp
        | succ c => rw [if_neg (by omega), mul_zero]
      rw [h1, h2, add_zero]

end Units

/-! ### Leading terms -/

section Lead

variable {q} {S : Subring K} (hS : AtZero S q)
include hS

theorem lead_x2_x1 (n m : ℕ) : Lead S q (B q) wt (dp q (x2 q) n * dp q (x1 q) m)
    (m - min m n, min m n, n - min m n) := by
  refine (coords (isUnit_qInt hS)).lead ?_ ?_
  · rintro ⟨a, b, c⟩
    rw [co_x2_x1 (isUnit_qInt hS)]
    simp only [Prod.mk.injEq]
    split_ifs with h1 h2 h2
    · refine ⟨0, S.zero_mem, ?_⟩
      have : a * c = 0 := by rcases le_total m n with h | h <;> simp [h] at h2 <;> simp [h2]
      simp [this]
    · refine ⟨𝐪 ^ (a * c - 1), hS.pow_mem _, ?_⟩
      have : a * c ≠ 0 := by
        intro h0
        rcases Nat.mul_eq_zero.1 h0 with rfl | rfl <;> omega
      rw [zero_add, ← pow_succ', Nat.sub_add_cancel (Nat.pos_of_ne_zero this)]
    · omega
    · exact ⟨0, S.zero_mem, by simp⟩
  · rintro ⟨a, b, c⟩ h
    rw [co_x2_x1 (isUnit_qInt hS), if_neg]
    simp only [wt, ne_eq, Prod.mk.injEq] at h
    omega

theorem qn_eq (n : ℕ) : ∃ s ∈ S, qn q (n + 1) = 1 + 𝐪 * s :=
  ⟨𝐪 * qn q n, S.mul_mem hS.mem (qn_mem hS n), by rw [qn_succ]; ring⟩

/-- Multiplication by `F₁₂` on the first basis. -/
theorem lead_x12_mul (a b c : ℕ) : Lead S q (B q) wt (𝐪 ^ (a + b) • (x12 q * B q (a, b, c)))
    (a, b + 1, c) := by
  have hu := isUnit_qInt hS
  have key : 𝐪 ^ (a + b) • (x12 q * B q (a, b, c)) = qn q (b + 1) • B q (a, b + 1, c) := by
    apply (coords hu).injective
    rw [map_smul, map_smul, co_mul, ρ_x12, co_B hu, co_B hu]
    funext ⟨a', b', c'⟩
    simp only [Pi.smul_apply, W_apply, single_apply', smul_eq_mul, Prod.mk.injEq, ← pow_mul_qInt]
    cases b' with
    | zero => simp
    | succ b' =>
      simp only [Nat.add_sub_cancel, Nat.succ_inj]
      split_ifs with h
      · obtain ⟨rfl, rfl, rfl⟩ := h
        have : 𝐪 ^ a' * 𝐩 ^ a' = 1 := by rw [← mul_pow, qp, one_pow]
        linear_combination 𝐪 ^ b' * qInt q (b' + 1) * this
      · simp
  rw [key]
  obtain ⟨s, hs, h⟩ := qn_eq hS b
  exact ⟨s • B q (a, b + 1, c), smul_mem' _ hs (B_mem_Lh S (B q) wt _), by rw [h]; module⟩

omit hS in
theorem x21_mul_B (a b c : ℕ) : x21 q * B q (a, b, c) = (𝐪 ^ a * 𝐩 ^ c) • (B q (a, b, c) * x21 q) := by
  have h1 := dp_comm_of (q := q) (x21_x1 q) a
  have h2 := dp_comm_of (q := q) (x21_x12 q) b
  have h3 := dp_comm_of (q := q) (x21_x2 q) c
  rw [one_pow, one_smul] at h2
  calc x21 q * B q (a, b, c) = x21 q * dp q (x1 q) a * dp q (x12 q) b * dp q (x2 q) c := by
        simp only [B, mul_assoc]
    _ = 𝐪 ^ a • (dp q (x1 q) a * (x21 q * dp q (x12 q) b) * dp q (x2 q) c) := by
        rw [h1]; simp only [smul_mul_assoc, mul_assoc]
    _ = 𝐪 ^ a • (dp q (x1 q) a * dp q (x12 q) b * (x21 q * dp q (x2 q) c)) := by
        rw [h2]; simp only [mul_assoc]
    _ = _ := by rw [h3]; simp only [B, mul_smul_comm, smul_smul, mul_assoc]

/-- Multiplication by `F₂₁` on the right, on the first basis. -/
theorem lead_mul_x21 (a b c : ℕ) : Lead S q (B q) wt (𝐪 ^ (a + b) • (B q (a, b, c) * x21 q))
    (a + 1, b, c + 1) := by
  have hu := isUnit_qInt hS
  have h0 : 𝐪 ^ (a + b) • (B q (a, b, c) * x21 q) = 𝐪 ^ (b + c) • (x21 q * B q (a, b, c)) := by
    rw [x21_mul_B, smul_smul]
    congr 1
    have : 𝐪 ^ c * 𝐩 ^ c = 1 := by rw [← mul_pow, qp, one_pow]
    linear_combination (-𝐪 ^ (a + b)) * this
  have key : 𝐪 ^ (b + c) • (x21 q * B q (a, b, c)) =
      ((1 - 𝐪 ^ 2) * qn q (a + 1) * qn q (c + 1)) • B q (a + 1, b, c + 1)
        + (-(𝐪 ^ (a + 1 + c) * qn q (b + 1))) • B q (a, b + 1, c) := by
    apply (coords hu).injective
    rw [map_smul, map_add, map_smul, map_smul, co_mul, co_B hu, co_B hu, co_B hu]
    funext ⟨a', b', c'⟩
    simp only [Pi.smul_apply, Pi.add_apply, ρ_x21_apply, single_apply', smul_eq_mul, Prod.mk.injEq]
    have h1 : 𝐪 ^ (b + c) * ((1 - 𝐪 ^ 2) * qn q a' * 𝐩 ^ b' * qInt q c' *
        (if a' - 1 = a ∧ b' = b ∧ c' - 1 = c then 1 else 0)) =
        (1 - 𝐪 ^ 2) * qn q (a + 1) * qn q (c + 1) *
          (if a' = a + 1 ∧ b' = b ∧ c' = c + 1 then 1 else 0) := by
      cases a' with
      | zero => simp
      | succ a' =>
        cases c' with
        | zero => simp
        | succ c' =>
          simp only [Nat.add_sub_cancel, Nat.succ_inj]
          split_ifs with h
          · obtain ⟨rfl, rfl, rfl⟩ := h
            have : 𝐪 ^ b' * 𝐩 ^ b' = 1 := by rw [← mul_pow, qp, one_pow]
            rw [← pow_mul_qInt q c']
            linear_combination (1 - 𝐪 ^ 2) * qn q (a' + 1) * 𝐪 ^ c' * qInt q (c' + 1) * this
          · simp
    have h2 : 𝐪 ^ (b + c) * (𝐪 ^ (a' + 1) * qInt q b' *
        (if a' = a ∧ b' - 1 = b ∧ c' = c then 1 else 0)) =
        𝐪 ^ (a + 1 + c) * qn q (b + 1) * (if a' = a ∧ b' = b + 1 ∧ c' = c then 1 else 0) := by
      cases b' with
      | zero => simp
      | succ b' =>
        simp only [Nat.add_sub_cancel, Nat.succ_inj]
        split_ifs with h
        · obtain ⟨rfl, rfl, rfl⟩ := h
          rw [← pow_mul_qInt q b']; ring
        · simp
    linear_combination h1 - h2
  rw [h0, key]
  obtain ⟨s, hs, h⟩ := qn_eq hS a
  obtain ⟨t, ht, h'⟩ := qn_eq hS c
  have hB1 := B_mem_Lh S (B q) wt (a + 1, b, c + 1)
  have hB2 : B q (a, b + 1, c) ∈ Lh S (B q) wt (wt (a + 1, b, c + 1)) := by
    have := B_mem_Lh S (B q) wt (a, b + 1, c)
    have e : wt (a, b + 1, c) = wt (a + 1, b, c + 1) := by simp only [wt, Prod.mk.injEq]; omega
    rwa [e] at this
  refine ⟨(s + t + 𝐪 * s * t - 𝐪 * qn q (a + 1) * qn q (c + 1)) • B q (a + 1, b, c + 1)
    + (-(𝐪 ^ (a + c) * qn q (b + 1))) • B q (a, b + 1, c), Submodule.add_mem _ (smul_mem' _ ?_ hB1)
      (smul_mem' _ ?_ hB2), ?_⟩
  · exact S.sub_mem (S.add_mem (S.add_mem hs ht) (S.mul_mem (S.mul_mem hS.mem hs) ht))
      (S.mul_mem (S.mul_mem hS.mem (qn_mem hS _)) (qn_mem hS _))
  · exact S.neg_mem (S.mul_mem (hS.pow_mem _) (qn_mem hS _))
  · have e1 : (1 - 𝐪 ^ 2) * qn q (a + 1) * qn q (c + 1) =
        1 + 𝐪 * (s + t + 𝐪 * s * t - 𝐪 * qn q (a + 1) * qn q (c + 1)) := by
      linear_combination qn q (c + 1) * h + (1 + 𝐪 * s) * h'
    rw [e1, show a + 1 + c = a + c + 1 by omega, pow_succ]
    module

/-- `c` and `c'` are the labels of the leading terms of `θ` and of `σ(θ)`, for some `θ`. -/
def Link (S : Subring K) (q : Kˣ) (c c' : Dat) : Prop :=
  wt c = wt c' ∧ ∃ θ, Lead S q (B q) wt θ c ∧ Lead S q (B q) wt (sig q θ) c'

omit hS in
theorem Link.symm {c c' : Dat} (h : Link S q c c') : Link S q c' c := by
  obtain ⟨h0, θ, h1, h2⟩ := h
  exact ⟨h0.symm, sig q θ, h2, by rwa [sig_sig]⟩

theorem link_base (a n : ℕ) : Link S q (a, 0, n) (a - min a n, min a n, n - min a n) := by
  refine Link.symm ⟨by simp only [wt, Prod.mk.injEq]; omega, _, lead_x2_x1 hS n a, ?_⟩
  have : sig q (dp q (x2 q) n * dp q (x1 q) a) = B q (a, 0, n) := by simp [B, sig_mul, sig_dp]
  rw [this]; exact Cong.refl _ _

theorem Link.shift {a b c a' b' c' : ℕ} (h : Link S q (a, b, c) (a', b', c')) :
    Link S q (a, b + 1, c) (a' + 1, b', c' + 1) := by
  obtain ⟨h0, θ, h1, h2⟩ := h
  simp only [wt, Prod.mk.injEq] at h0
  refine ⟨by simp only [wt, Prod.mk.injEq]; omega, 𝐪 ^ (a + b) • (x12 q * θ), ?_, ?_⟩
  · refine h1.shift hS (𝐪 ^ (a + b) • LinearMap.mulLeft K (x12 q)) (fun d => (d.1, d.2.1 + 1, d.2.2))
      ?_ ?_
    · rintro ⟨i, j, k⟩ hd; simp only [wt, Prod.mk.injEq] at hd ⊢; omega
    · rintro ⟨i, j, k⟩ hd
      simp only [wt, Prod.mk.injEq] at hd
      rw [← hd.1]; exact lead_x12_mul hS i j k
  · rw [map_smul, sig_mul, sig_x12]
    refine h2.shift hS (𝐪 ^ (a + b) • LinearMap.mulRight K (x21 q))
      (fun d => (d.1 + 1, d.2.1, d.2.2 + 1)) ?_ ?_
    · rintro ⟨i, j, k⟩ hd; simp only [wt, Prod.mk.injEq] at hd ⊢; omega
    · rintro ⟨i, j, k⟩ hd
      simp only [wt, Prod.mk.injEq] at hd
      rw [h0.1, ← hd.1]; exact lead_mul_x21 hS i j k

/-- The transition map, by roots. -/
def M (c : Dat) : Dat :=
  (c.2.1 + (c.1 - min c.1 c.2.2), min c.1 c.2.2, c.2.1 + (c.2.2 - min c.1 c.2.2))

theorem link (c : Dat) : Link S q c (M c) := by
  obtain ⟨a, b, c⟩ := c
  induction b with
  | zero => simpa [M] using link_base hS a c
  | succ b ih =>
    have := Link.shift hS ih
    simp only [M] at this ⊢
    refine (congrArg (Link S q (a, b + 1, c)) ?_).mp this
    simp only [Prod.mk.injEq]; exact ⟨by omega, trivial, by omega⟩

end Lead

/-! ### Kashiwara's operators -/

theorem chi_self (i : Fin 2) : chi cartan q i i = 𝐩 ^ 2 := by
  have : -((cartan.d i : ℤ) * cartan.A i i) = -(2 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_neg, zpow_natCast, ← inv_pow]; rfl

theorem chi_ne {i j : Fin 2} (h : i ≠ j) : chi cartan q i j = 𝐪 := by
  have : -((cartan.d i : ℤ) * cartan.A i j) = (1 : ℕ) := by simp [cartan, h]
  rw [chi, this, zpow_natCast, pow_one]

theorem serre_bos (i j k : Fin 2) (h : j ≠ k) :
    serreElt cartan q j k (bos (chi cartan q i j) (if i = j then 1 else 0) (F cartan q j))
      (bos (chi cartan q i k) (if i = k then 1 else 0) (F cartan q k)) = 0 := by
  have hr := rel q h
  have hd : cartan.d j = 1 := rfl
  rw [serreElt, serreLen_cartan h, serre_two, hd, pow_one]
  have hq := qp q
  refine LinearMap.ext fun ⟨u, v⟩ => Prod.ext ?_ ?_
  · have hi : i = j ∨ i = k := by omega
    have hu := congrArg (· * u) hr
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hu
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
      bos_apply, LinearMap.zero_apply, Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero]
    rcases hi with rfl | rfl
    · rw [chi_self, chi_ne q h, if_pos rfl, if_neg h]
      simp only [mul_add, mul_smul_comm, zero_smul, add_zero, smul_add, one_smul]
      linear_combination (norm := module) (𝐩 ^ 4 * 𝐪) • hu
        - (1 + 𝐩 * 𝐪 + 𝐩 ^ 2) • (hq • (F cartan q i * (F cartan q k * v)))
        + 𝐩 • (hq • (F cartan q k * (F cartan q i * v)))
    · rw [chi_self, chi_ne q h.symm, if_pos rfl, if_neg h.symm]
      simp only [mul_add, mul_smul_comm, zero_smul, add_zero, smul_add, one_smul]
      linear_combination (norm := module) (𝐩 ^ 2 * 𝐪 ^ 2) • hu
        - hq • (F cartan q j * (F cartan q j * v))
  · have hv := congrArg (· * v) hr
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hv
    simpa only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      Module.End.mul_apply, bos_apply, LinearMap.zero_apply, Prod.snd_add, Prod.snd_sub,
      Prod.smul_snd, Prod.snd_zero] using hv

section Ops

variable {q}

theorem e_same {i : Fin 2} (k : KashiwaraOps cartan q i) (x : Uq q) :
    k.e (F cartan q i * x) = x + 𝐩 ^ 2 • (F cartan q i * k.e x) := by
  rw [k.e_F_mul, if_pos rfl]; congr 2; exact chi_self q i

theorem e_other {i j : Fin 2} (h : i ≠ j) (k : KashiwaraOps cartan q i) (x : Uq q) :
    k.e (F cartan q j * x) = 𝐪 • (F cartan q j * k.e x) := by
  rw [k.e_F_mul, if_neg h, zero_add]; congr 1; exact chi_ne q h

/-- `e'_i` passes the root vector `F_jF_i − qF_iF_j` with the factor `q⁻¹`. -/
theorem e_root {i j : Fin 2} (h : i ≠ j) (k : KashiwaraOps cartan q i) (x : Uq q) :
    k.e ((F cartan q j * F cartan q i - 𝐪 • (F cartan q i * F cartan q j)) * x) =
      𝐩 • ((F cartan q j * F cartan q i - 𝐪 • (F cartan q i * F cartan q j)) * k.e x) := by
  simp only [sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, e_same, e_other h, mul_add,
    mul_smul_comm]
  linear_combination (norm := module)
    𝐩 • (qp q • (F cartan q j * (F cartan q i * k.e x)))
      - (𝐩 * 𝐪) • (qp q • (F cartan q i * (F cartan q j * k.e x)))

theorem f0_B (k : KashiwaraOps cartan q 0) (a b c : ℕ) : k.f (B q (a, b, c)) = B q (a + 1, b, c) := by
  have h0 : k.e (dp q (x12 q) b * (dp q (x2 q) c * 1)) = 0 := by
    refine (e_dp_mul (e_root (j := 1) (by decide) k) b _).trans ?_
    rw [e_dp_mul (e_other (by decide) k), k.e_one]; simp
  have h1 := k.f_dp a _ h0
  have hd : q ^ cartan.d 0 = q := pow_one q
  rw [hd] at h1
  simpa only [B, mul_assoc, mul_one] using h1

theorem f1_B' (k : KashiwaraOps cartan q 1) (a b c : ℕ) :
    k.f (B' q (a, b, c)) = B' q (a, b, c + 1) := by
  have h0 : k.e (dp q (x21 q) b * (dp q (x1 q) a * 1)) = 0 := by
    refine (e_dp_mul (e_root (j := 0) (by decide) k) b _).trans ?_
    rw [e_dp_mul (e_other (by decide) k), k.e_one]; simp
  have h1 := k.f_dp c _ h0
  have hd : q ^ cartan.d 1 = q := pow_one q
  rw [hd] at h1
  simpa only [B', mul_assoc, mul_one] using h1

end Ops

section Exist

variable {q}

/-- The family `B'` spans and is independent. -/
theorem coords' (hu : ∀ n, IsUnit (qInt q (n + 1))) : Coords (B' q) (co q ∘ₗ sig q) where
  co_B c := by rw [LinearMap.comp_apply, sig_B', co_B hu]
  spans := by
    have h1 : Set.range (B' q) = sig q '' Set.range (B q) := by
      rw [← Set.range_comp]; exact congrArg _ (funext fun c => (sig_B q c).symm)
    rw [h1, ← Submodule.map_span, (coords hu).spans, Submodule.map_top, LinearMap.range_eq_top]
    exact fun x => ⟨sig q x, sig_sig q x⟩

/-- **Kashiwara's operators exist** on `U_q^-(sl₃)`, for both vertices. -/
theorem exists_kashiwaraOps (hu : ∀ n, IsUnit (qInt q (n + 1))) (i : Fin 2) :
    Nonempty (KashiwaraOps cartan q i) := by
  have hd : ∀ i, q ^ cartan.d i = q := fun i => pow_one q
  let e := ePart cartan q (i := i) (fun j k h => serre_bos q i j k h)
  have he1 : e 1 = 0 := ePart_one cartan q _
  have heF : ∀ j x, e (F cartan q j * x) = (if i = j then x else 0) + chi cartan q i j •
    (F cartan q j * e x) := ePart_F_mul cartan q _
  have hself : ∀ x, e (F cartan q i * x) = x + 𝐩 ^ 2 • (F cartan q i * e x) := fun x => by
    rw [heF, if_pos rfl, chi_self]
  -- a partial structure, to reuse the commutation lemmas
  have key : ∀ (b : Module.Basis (ℕ × ℕ × ℕ) K (Uq q)),
      (∀ n m, b (n, m) = dp q (F cartan q i) n * b (0, m)) → (∀ m, e (b (0, m)) = 0) →
      Nonempty (KashiwaraOps cartan q i) := by
    intro b h1 h2
    obtain ⟨f, hf⟩ := exists_fPart hu hself b h1 h2
    exact ⟨⟨e, f, he1, heF, by rw [hd]; exact hf⟩⟩
  have hoth : ∀ j, i ≠ j → ∀ x, e (F cartan q j * x) = 𝐪 • (F cartan q j * e x) := fun j h x => by
    rw [heF, if_neg h, zero_add, chi_ne q h]
  have hroot : ∀ j, i ≠ j → ∀ x,
      e ((F cartan q j * F cartan q i - 𝐪 • (F cartan q i * F cartan q j)) * x) =
      𝐩 • ((F cartan q j * F cartan q i - 𝐪 • (F cartan q i * F cartan q j)) * e x) := by
    intro j h x
    simp only [sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, hself, hoth j h, mul_add,
      mul_smul_comm]
    linear_combination (norm := module)
      𝐩 • (qp q • (F cartan q j * (F cartan q i * e x)))
        - (𝐩 * 𝐪) • (qp q • (F cartan q i * (F cartan q j * e x)))
  fin_cases i
  · refine key (coords hu).basis (fun n m => ?_) fun m => ?_
    · simp [B, mul_assoc]
    · have := e_dp_mul (q := q) (hroot 1 (by decide)) m.1 (dp q (x2 q) m.2 * 1)
      rw [e_dp_mul (q := q) (hoth 1 (by decide)), he1] at this
      simpa [B, x12] using this
  · let eq : ℕ × ℕ × ℕ ≃ ℕ × ℕ × ℕ :=
      ⟨fun m => (m.2.2, m.2.1, m.1), fun m => (m.2.2, m.2.1, m.1), fun _ => rfl, fun _ => rfl⟩
    refine key ((coords' hu).basis.reindex eq) (fun n m => ?_) fun m => ?_
    · simp [B', eq, mul_assoc]
    · have := e_dp_mul (q := q) (hroot 0 (by decide)) m.1 (dp q (x1 q) m.2 * 1)
      rw [e_dp_mul (q := q) (hoth 0 (by decide)), he1] at this
      simpa [B', x21, eq] using this

end Exist

/-! ### The theorem -/

theorem M_M (c : Dat) : M (M c) = c := by
  obtain ⟨a, b, c⟩ := c
  simp only [M, Prod.mk.injEq]; omega

theorem wt_M (c : Dat) : wt (M c) = wt c := by
  simp only [wt, M, Prod.mk.injEq]; omega

theorem wt_finite (μ : ℕ × ℕ) : {c | wt c = μ}.Finite := by
  refine (Set.finite_Iic ((μ.1, μ.1, μ.2) : Dat)).subset ?_
  rintro ⟨a, b, c⟩ rfl
  simp only [Set.mem_Iic, wt, Prod.mk_le_mk]; omega

/-- **Salisbury–Schultze–Tingley, Lemma 2.16(2)** (Lusztig), for `sl₃`. Let `K` be a commutative ring, `q` a unit of
`K`, and `S` a subring with `q ∈ S` and `1 + qS ⊆ Sˣ`. Let `f̃₁`, `f̃₂` be Kashiwara's operators on
`U_q^-(sl₃)`. Then the PBW basis of each of the two reduced words spans `L(∞)` over `S`; its classes
modulo `q L(∞)` are the elements of `B(∞)`, each once; and the two Lusztig data of one element of `B(∞)`
are related by `M`.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
the last sentence, on a braid move inside a longer reduced word) -/
theorem isCrystalPair [Nontrivial K] {S : Subring K} {q : Kˣ} (hS : AtZero S q)
    (k : ∀ i, KashiwaraOps cartan q i) :
    IsCrystalPair S q (fun i => (k i).f) 1 (B q) (B' q) M := by
  have hu := isUnit_qInt hS
  have hB0 : B q (0, 0, 0) = 1 := by simp [B]
  rw [← hB0]
  refine crystal_of_compare hS wt_finite (coords hu).linearIndependent
    ⟨fun c d h => by rw [← M_M c, h, M_M], fun c => ⟨M c, M_M c⟩⟩ wt_M ?_
    (s₀ := fun c => (c.1 + 1, c.2.1, c.2.2)) (s₁ := fun c => (c.1, c.2.1, c.2.2 + 1))
    (fun c => f0_B (k 0) _ _ _) (fun c => f1_B' (k 1) _ _ _)
    (fun c => by simp only [wt, Prod.mk_add_mk, Prod.mk.injEq]; omega)
    (fun c => by simp only [wt, Prod.mk_add_mk, Prod.mk.injEq]; omega) ?_
  · intro c
    obtain ⟨-, θ, h1, h2⟩ := link hS c
    refine ⟨θ, h1, ?_⟩
    obtain ⟨z, hz, h⟩ := h2
    refine ⟨sig q z, ?_, ?_⟩
    · refine map_span (sig q) ?_ z hz
      rintro _ ⟨d, hd, rfl⟩
      rw [sig_B]; exact Submodule.subset_span ⟨d, hd, rfl⟩
    · rw [← sig_sig q θ, h, map_add, map_smul, sig_B]
  · rintro ⟨a, b, c⟩
    rcases a with _ | a
    · rcases Nat.eq_zero_or_pos (b + c) with h | h
      · left; simp only [Prod.mk.injEq]; exact ⟨trivial, by omega, by omega⟩
      · right; right
        refine ⟨(b, 0, b + c - 1), ?_⟩
        simp only [M, Prod.mk.injEq]; omega
    · right; left; exact ⟨(a, b, c), rfl⟩

/-- The map `M` in the form of the paper. -/
theorem M_eq (c₁ c₁₂ c₂ : ℕ) : let c' := M (c₁, c₁₂, c₂)
    (c'.1 : ℤ) = max (c₁₂ : ℤ) (c₁ + c₁₂ - c₂) ∧ (c'.2.1 : ℤ) = min (c₁ : ℤ) c₂ ∧
      (c'.2.2 : ℤ) = max (c₁₂ : ℤ) (c₂ + c₁₂ - c₁) := by
  simp only [M]; omega

/-- `M` is the positional transition map `moveA2` read by roots. -/
theorem M_eq_moveA2 (a b c : ℕ) : M (a, b, c) =
    ((MathlibExt.CitedPBWCrystal.moveA2 (a, b, c)).2.2, (MathlibExt.CitedPBWCrystal.moveA2 (a, b, c)).2.1,
      (MathlibExt.CitedPBWCrystal.moveA2 (a, b, c)).1) := by
  simp only [M, MathlibExt.CitedPBWCrystal.moveA2, Prod.mk.injEq]; exact ⟨by omega, trivial, by omega⟩

end QuantumWeight.PBWCrystal.A2
