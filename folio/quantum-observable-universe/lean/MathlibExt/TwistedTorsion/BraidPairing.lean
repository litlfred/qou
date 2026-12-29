import MathlibExt.TwistedTorsion.ClosedBraid

/-!
# The pairing that the twisted Burau map preserves

Let `B` be a bilinear form on `A` and let `X'` be the tuple dual to `X`, so `B(X'ᵢ a, Xᵢ b) = B(a, b)`. The pairs
`(a', z)` act on `R × A` by

  `(r, v) ↦ (r + B((1 - X') a', X v) + B(a', z), X v + z)`.

This is a group of Heisenberg type over the affine group of `A`. Conjugation in the group is the braid action, on `z` by
the twisted Burau map of `X` and on `a'` by the action of the conjugation quandle of `X'`. The product of a tuple does
not change under braids, so its value at `(0, 0)` does not change either. The second entry is the boundary map `∂ z`,
the value of the cocycle on `x₀ x₁ ⋯ xₙ`. The first entry is a bilinear form in `a'` and `z`, the intersection pairing
of the disc with `n + 1` punctures:

  `M(a', z) = ∑ᵢ (B(a'ᵢ, zᵢ) + B((1 - X'ᵢ) a'ᵢ, Xᵢ ∂(zᵢ₊₁, …, zₙ)))`.

* `bdry`: the map `∂`, and `bdry_twistedBurau`: braids preserve it.
* `pairing`: the form `M`, and `pairing_braid`: braids preserve it.
* `pairing_coboundary`: `M(a', δ c) = -B(∂' z', X₀ ⋯ Xₙ c)`, so coboundaries are orthogonal to the kernel of `∂'`.
* `exists_pairing_eq`: every form `∑ᵢ B(a'ᵢ, yᵢ)` is `M(a', z)` for some `z`.
-/

set_option autoImplicit false

namespace TwistedTorsion

open ClosedBraid

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] {n m : ℕ}

/-- The value of the cocycle `z` on the product of the generators. -/
def bdry : {m : ℕ} → (Fin m → (Module.End R A)ˣ) → (Fin m → A) → A
  | 0, _, _ => 0
  | _ + 1, X, z => z 0 + X 0 • bdry (fun k => X k.succ) fun k => z k.succ

/-- The intersection pairing. -/
def pairing (B : A →ₗ[R] A →ₗ[R] R) : {m : ℕ} → (X X' : Fin m → (Module.End R A)ˣ) → (a' z : Fin m → A) → R
  | 0, _, _, _, _ => 0
  | _ + 1, X, X', a', z => B (a' 0) (z 0) +
      pairing B (fun k => X k.succ) (fun k => X' k.succ) (fun k => a' k.succ) (fun k => z k.succ) +
      B (a' 0 - X' 0 • a' 0) (X 0 • bdry (fun k => X k.succ) fun k => z k.succ)

/-- The map `(r, v) ↦ (r + B(z', X v) + s, X v + z)`. -/
def heis (B : A →ₗ[R] A →ₗ[R] R) (X : (Module.End R A)ˣ) (z z' : A) (s : R) : Equiv.Perm (R × A) where
  toFun p := (p.1 + B z' (X • p.2) + s, X • p.2 + z)
  invFun p := (p.1 - s - B z' (p.2 - z), X⁻¹ • (p.2 - z))
  left_inv p := by ext <;> simp
  right_inv p := by ext <;> simp

variable {B : A →ₗ[R] A →ₗ[R] R}

/-- The two tuples are dual with respect to the form. -/
def IsDualTuple (B : A →ₗ[R] A →ₗ[R] R) (X X' : Fin m → (Module.End R A)ˣ) : Prop :=
  ∀ i a b, B (X' i • a) (X i • b) = B a b

/-- The product of the elements `(a'ᵢ, zᵢ)`. -/
theorem total_heis {X X' : Fin m → (Module.End R A)ˣ} (h : IsDualTuple B X X') (a' z : Fin m → A) :
    total (fun k => heis B (X k) (z k) (a' k - X' k • a' k) (B (a' k) (z k))) =
      heis B (total X) (bdry X z) (bdry X' fun k => a' k - X' k • a' k) (pairing B X X' a' z) := by
  induction m with
  | zero => ext p <;> simp [total, heis, bdry, pairing]
  | succ m ih =>
    rw [total_succ, ih (fun i => h i.succ), total_succ X]
    refine Equiv.ext fun p => ?_
    have e : ∀ v, B (X' 0 • bdry (fun k => X' k.succ) fun k => a' k.succ - X' k.succ • a' k.succ) (X 0 • v) =
        B (bdry (fun k => X' k.succ) fun k => a' k.succ - X' k.succ • a' k.succ) v := fun v => h 0 _ _
    refine Prod.ext ?_ ?_
    · simp only [Equiv.Perm.mul_apply, heis, Equiv.coe_fn_mk, bdry, pairing, mul_smul, smul_add, map_add,
        LinearMap.add_apply, e]
      ring
    · simp only [Equiv.Perm.mul_apply, heis, Equiv.coe_fn_mk, bdry, mul_smul, smul_add]
      abel

/-- The action of a crossing on the tuples `a'`, by the conjugation quandle. -/
def stepQuandle : Fin n × Bool → (Fin (n + 1) → (Module.End R A)ˣ) → (Fin (n + 1) → A) → Fin (n + 1) → A
  | (i, true), X, a => put i (a i.castSucc - X i.castSucc • a i.castSucc + X i.castSucc • a i.succ) (a i.castSucc) a
  | (i, false), X, a => put i (a i.succ) ((X i.succ)⁻¹ • (a i.castSucc - (a i.succ - X i.succ • a i.succ))) a

/-- The action of a word on the tuples `a'`. -/
def quandleFun : Word n → (Fin (n + 1) → (Module.End R A)ˣ) → (Fin (n + 1) → A) → Fin (n + 1) → A
  | [], _, a => a
  | g :: w, X, a => stepQuandle g (acts w X) (quandleFun w X a)

/-- With `zᵢ = (1 - Xᵢ) aᵢ` the two actions agree. -/
theorem twistedBurau_sub (w : Word n) (X : Fin (n + 1) → (Module.End R A)ˣ) (a : Fin (n + 1) → A) :
    twistedBurau w X (fun k => a k - X k • a k) = fun k => quandleFun w X a k - acts w X k • quandleFun w X a k := by
  induction w with
  | nil => rfl
  | cons g w ih =>
    rw [twistedBurau, LinearMap.comp_apply, ih]
    obtain ⟨i, _ | _⟩ := g <;> refine funext fun k => ?_ <;> by_cases h2 : k = i.succ <;>
      by_cases h1 : k = i.castSucc
    all_goals first
      | (exact absurd (h1.symm.trans h2) (Fin.castSucc_lt_succ (i := _)).ne)
      | (subst h1; simp only [acts, act, quandleFun, stepQuandle, stepLin, LinearMap.coe_mk, AddHom.coe_mk,
          stepBurau, put_castSucc, mul_smul, smul_add, smul_sub, inv_smul_smul, smul_inv_smul]; try abel)
      | (subst h2; simp only [acts, act, quandleFun, stepQuandle, stepLin, LinearMap.coe_mk, AddHom.coe_mk,
          stepBurau, put_succ, mul_smul, smul_add, smul_sub, inv_smul_smul, smul_inv_smul]; try abel)
      | simp only [acts, act, quandleFun, stepQuandle, stepLin, LinearMap.coe_mk, AddHom.coe_mk, stepBurau,
          put_of_ne h1 h2]

/-- Braids preserve duality of tuples. -/
theorem IsDualTuple.acts {X X' : Fin (n + 1) → (Module.End R A)ˣ} (h : IsDualTuple B X X') (w : Word n) :
    IsDualTuple B (acts w X) (acts w X') := by
  induction w with
  | nil => exact h
  | cons g w ih =>
    have hi : ∀ i a b, B ((ClosedBraid.acts w X' i)⁻¹ • a) ((ClosedBraid.acts w X i)⁻¹ • b) = B a b := fun i a b => by
      rw [← ih i, smul_inv_smul, smul_inv_smul]
    intro k a b
    obtain ⟨i, _ | _⟩ := g <;> by_cases h2 : k = i.succ <;> by_cases h1 : k = i.castSucc
    all_goals first
      | (exact absurd (h1.symm.trans h2) (Fin.castSucc_lt_succ (i := _)).ne)
      | (subst h1; simp only [ClosedBraid.acts, act, put_castSucc, mul_smul, ih _ _ _, hi])
      | (subst h2; simp only [ClosedBraid.acts, act, put_succ, mul_smul, ih _ _ _, hi])
      | (simp only [ClosedBraid.acts, act, put_of_ne h1 h2]; exact ih k a b)

/-- The element `(a, z)` over `X`. -/
def elt (B : A →ₗ[R] A →ₗ[R] R) (X X' : (Module.End R A)ˣ) (a z : A) : Equiv.Perm (R × A) :=
  heis B X z (a - X' • a) (B a z)

private theorem elt_conj {X X' Y Y' : (Module.End R A)ˣ} (hX : ∀ a b, B (X' • a) (X • b) = B a b)
    (hY : ∀ a b, B (Y' • a) (Y • b) = B a b) (a b z w : A) :
    elt B X X' a z * elt B Y Y' b w * (elt B X X' a z)⁻¹ =
      elt B (X * Y * X⁻¹) (X' * Y' * X'⁻¹) (a - X' • a + X' • b) (z + X • w - (X * Y * X⁻¹) • z) := by
  have h1 : ∀ a v, B (X' • a) v = B a (X⁻¹ • v) := fun a v => by rw [← hX a, smul_inv_smul]
  have h2 : ∀ a v, B (Y' • a) v = B a (Y⁻¹ • v) := fun a v => by rw [← hY a, smul_inv_smul]
  have h3 : ∀ a v, B (X'⁻¹ • a) v = B a (X • v) := fun a v => by rw [← hX, smul_inv_smul]
  rw [mul_inv_eq_iff_eq_mul]
  refine Equiv.ext fun p => Prod.ext ?_ ?_
  · simp only [Equiv.Perm.mul_apply, elt, heis, Equiv.coe_fn_mk, mul_smul, smul_add, smul_sub, map_add, map_sub,
      LinearMap.add_apply, LinearMap.sub_apply, inv_smul_smul, smul_inv_smul, h1, h2, h3]
    ring
  · simp only [Equiv.Perm.mul_apply, elt, heis, Equiv.coe_fn_mk, mul_smul, smul_add, smul_sub, inv_smul_smul]
    abel

private theorem elt_conj_inv {X X' Y Y' : (Module.End R A)ˣ} (hX : ∀ a b, B (X' • a) (X • b) = B a b)
    (hY : ∀ a b, B (Y' • a) (Y • b) = B a b) (a b z w : A) :
    (elt B Y Y' b w)⁻¹ * elt B X X' a z * elt B Y Y' b w =
      elt B (Y⁻¹ * X * Y) (Y'⁻¹ * X' * Y') (Y'⁻¹ • (a - (b - Y' • b))) (Y⁻¹ • (z + X • w - w)) := by
  have h1 : ∀ a v, B (X' • a) v = B a (X⁻¹ • v) := fun a v => by rw [← hX a, smul_inv_smul]
  have h2 : ∀ a v, B (Y' • a) v = B a (Y⁻¹ • v) := fun a v => by rw [← hY a, smul_inv_smul]
  have h3 : ∀ a v, B (Y'⁻¹ • a) v = B a (Y • v) := fun a v => by rw [← hY, smul_inv_smul]
  rw [mul_assoc, inv_mul_eq_iff_eq_mul]
  refine Equiv.ext fun p => Prod.ext ?_ ?_
  · simp only [Equiv.Perm.mul_apply, elt, heis, Equiv.coe_fn_mk, mul_smul, smul_add, smul_sub, map_add, map_sub,
      LinearMap.add_apply, LinearMap.sub_apply, inv_smul_smul, smul_inv_smul, h1, h2, h3]
    ring
  · simp only [Equiv.Perm.mul_apply, elt, heis, Equiv.coe_fn_mk, mul_smul, smul_add, smul_sub, smul_inv_smul]
    abel

/-- The braid action on the elements `(a'ᵢ, zᵢ)`. -/
theorem acts_elt {X X' : Fin (n + 1) → (Module.End R A)ˣ} (h : IsDualTuple B X X') (w : Word n)
    (a' z : Fin (n + 1) → A) :
    (acts w fun k => elt B (X k) (X' k) (a' k) (z k)) =
      fun k => elt B (acts w X k) (acts w X' k) (quandleFun w X' a' k) (twistedBurau w X z k) := by
  induction w with
  | nil => rfl
  | cons g w ih =>
    have hd := h.acts w
    rw [acts, ih]
    obtain ⟨i, _ | _⟩ := g <;> refine funext fun k => ?_ <;> by_cases h2 : k = i.succ <;>
      by_cases h1 : k = i.castSucc
    all_goals first
      | (exact absurd (h1.symm.trans h2) (Fin.castSucc_lt_succ (i := _)).ne)
      | (subst h1; simp only [acts, act, quandleFun, stepQuandle, twistedBurau, LinearMap.comp_apply, stepLin,
          LinearMap.coe_mk, AddHom.coe_mk, stepBurau, put_castSucc]
         try exact elt_conj (hd _) (hd _) _ _ _ _)
      | (subst h2; simp only [acts, act, quandleFun, stepQuandle, twistedBurau, LinearMap.comp_apply, stepLin,
          LinearMap.coe_mk, AddHom.coe_mk, stepBurau, put_succ]
         try exact elt_conj_inv (hd _) (hd _) _ _ _ _)
      | simp only [acts, act, quandleFun, stepQuandle, twistedBurau, LinearMap.comp_apply, stepLin, LinearMap.coe_mk,
          AddHom.coe_mk, stepBurau, put_of_ne h1 h2]

/-- **Braids preserve the pairing.** -/
theorem pairing_braid {X X' : Fin (n + 1) → (Module.End R A)ˣ} (h : IsDualTuple B X X') (w : Word n)
    (a' z : Fin (n + 1) → A) :
    pairing B (acts w X) (acts w X') (quandleFun w X' a') (twistedBurau w X z) = pairing B X X' a' z := by
  have h1 := total_acts w fun k => elt B (X k) (X' k) (a' k) (z k)
  rw [acts_elt h w] at h1
  have h2 := (total_heis (h.acts w) _ _).symm.trans (h1.trans (total_heis h _ _))
  simpa [heis] using congrArg (fun e : Equiv.Perm (R × A) => (e (0, 0)).1) h2

/-- **Braids preserve the boundary map.** -/
theorem bdry_twistedBurau (w : Word n) (X : Fin (n + 1) → (Module.End R A)ˣ) (z : Fin (n + 1) → A) :
    bdry (acts w X) (twistedBurau w X z) = bdry X z := by
  have h0 : ∀ Y : Fin (n + 1) → (Module.End R A)ˣ, IsDualTuple (0 : A →ₗ[R] A →ₗ[R] R) Y Y := fun _ _ _ _ => rfl
  have h1 := total_acts w fun k => elt 0 (X k) (X k) ((0 : Fin (n + 1) → A) k) (z k)
  rw [acts_elt (h0 X) w] at h1
  have h2 := (total_heis (h0 _) _ _).symm.trans (h1.trans (total_heis (h0 X) _ _))
  simpa [heis] using congrArg (fun e : Equiv.Perm (R × A) => (e (0, 0)).2) h2

/-- The value of a coboundary on the product of the generators. -/
theorem bdry_coboundary (X : Fin m → (Module.End R A)ˣ) (c : A) :
    bdry X (fun k => c - X k • c) = c - total X • c := by
  induction m with
  | zero => simp [bdry, total]
  | succ m ih => rw [bdry, ih fun k => X k.succ, total_succ, mul_smul, smul_sub]; abel

/-- **Coboundaries are fixed** by the twisted Burau map: the value on a word `g` is `c - g c`. -/
theorem twistedBurau_coboundary (w : Word n) (X : Fin (n + 1) → (Module.End R A)ˣ) (c : A) :
    twistedBurau w X (fun k => c - X k • c) = fun k => c - acts w X k • c := by
  have hq : quandleFun w X (fun _ => c) = fun _ => c := by
    induction w with
    | nil => rfl
    | cons g w ih =>
      rw [quandleFun, ih]
      obtain ⟨i, _ | _⟩ := g <;> refine funext fun k => ?_ <;> by_cases h2 : k = i.succ <;>
        by_cases h1 : k = i.castSucc
      all_goals first
        | (exact absurd (h1.symm.trans h2) (Fin.castSucc_lt_succ (i := _)).ne)
        | (subst h1; simp [stepQuandle, put_castSucc])
        | (subst h2; simp [stepQuandle, put_succ])
        | simp only [stepQuandle, put_of_ne h1 h2]
  rw [twistedBurau_sub w X fun _ => c, hq]

/-- **The pairing with a coboundary.** -/
theorem pairing_coboundary {X X' : Fin m → (Module.End R A)ˣ} (h : IsDualTuple B X X') (a' : Fin m → A) (c : A) :
    pairing B X X' a' (fun k => c - X k • c) = -B (bdry X' fun k => a' k - X' k • a' k) (total X • c) := by
  induction m with
  | zero => simp [bdry, pairing]
  | succ m ih =>
    rw [pairing, ih fun i => h i.succ, bdry, total_succ, bdry_coboundary]
    simp only [map_add, map_sub, smul_sub, mul_smul, LinearMap.add_apply, LinearMap.sub_apply]
    have h0 : ∀ a b, B (X' 0 • a) (X 0 • b) = B a b := h 0
    simp only [h0]
    ring

/-- **The pairing is triangular over the form `B`**: every form `∑ B(a'ₖ, yₖ)` is `M(a', z)` for some `z`. -/
theorem exists_pairing_eq {X X' : Fin m → (Module.End R A)ˣ} (h : IsDualTuple B X X') (y : Fin m → A) :
    ∃ z : Fin m → A, ∀ a', pairing B X X' a' z = ∑ k, B (a' k) (y k) := by
  induction m with
  | zero => exact ⟨0, fun _ => rfl⟩
  | succ m ih =>
    obtain ⟨z, hz⟩ := ih (fun i => h i.succ) fun k => y k.succ
    set e := bdry (fun k => X k.succ) z with he
    refine ⟨Fin.cons (y 0 - X 0 • e + e) z, fun a' => ?_⟩
    have h0 : ∀ a b, B (X' 0 • a) (X 0 • b) = B a b := h 0
    rw [Fin.sum_univ_succ, pairing]
    simp only [Fin.cons_zero, Fin.cons_succ, hz, ← he, map_add, map_sub, LinearMap.sub_apply, h0]
    ring

end TwistedTorsion
