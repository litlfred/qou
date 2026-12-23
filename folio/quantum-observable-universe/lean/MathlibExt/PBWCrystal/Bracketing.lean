import MathlibExt.PBWCrystal.Saito

/-!
# Brackets and Kashiwara's operator in rank 2

Preparation for Theorem 4.5 of Salisbury, Schultze and Tingley (`theorem_4_5` in `SimplyBraided.lean`).

*Brackets* (`cancel`). In a word of brackets, each `(` is cancelled with a `)` to its right. Only the number of uncancelled `)` of a right part
matters for the part to the left of it (`cancel_append`).

*Blocks* (`Block`). Let `α = α_i` be a simple root and `Δ` a rank 2 root system with simple roots `α` and `β`, of type `A₂` or `B₂`. Data `c` on the
positive roots of `Δ` go from the reduced word that ends at `α` to the reduced word that starts at `α` by the transition map `mv` of Lemmas 2.16
and 2.17, and there `f̃_i` raises the first label. Let `c'` be `c` with the label of `α` set to `0`, `ε = ε_i(c')` and `φ = φ_i(c')`.

* The label of `α` after the transition is `ε + max(0, c_α - φ)`: the number of uncancelled `)` in `)^ε (^φ )^{c_α}` (`mv_alpha`).
* If `c_α ≥ φ`, so that no `(` is left, `f̃_i` raises `c_α` by one. Otherwise it changes `c'` to `f̃_i(c')` and keeps `c_α` (`raise`).

In closed form `φ` is `c_β` in type `A₂`, `c_{β+α} + 2 max(0, c_β - c_{β+2α})` for `α` short and `c_{2β+α} + max(0, c_β - c_{β+α})` for `α` long (`phi_eq`).
The operators in coordinates are `fA` (Lemma 4.19), `fS` (Lemma 4.20) and `fL`.

*Different blocks* with the same `α` have only `α` in common (`disj`): the pairing with `α^∨` and the length tell the roots of a block apart, and a root `β` is
not twice another vector of the root lattice.

-- Ref: Salisbury, Schultze, Tingley, *Combinatorial descriptions of the crystal structure on certain PBW bases*, arXiv 1606.01978, §4
-/

namespace QuantumWeight.PBWCrystal

open UqMinus UqSl2Mod Weyl Weyl.PosDef Submodule

namespace Bracketing

/-! ### Cancellation of brackets -/

section Cancel

variable {κ : Type*}

/-- Cancellation in a word of brackets. The entry `none` is `)` and `some k` is `(` with the label `k`. Each `(` is cancelled with a `)` to its
right, from right to left. The result is the number of uncancelled `)`, and the labels of the uncancelled `(` from left to right. -/
def cancel : List (Option κ) → ℕ × List κ
  | [] => (0, [])
  | none :: t => ((cancel t).1 + 1, (cancel t).2)
  | some k :: t => ((cancel t).1 - 1, if (cancel t).1 = 0 then k :: (cancel t).2 else (cancel t).2)

theorem cancel_close (n : ℕ) (t : List (Option κ)) : cancel (.replicate n none ++ t) = (n + (cancel t).1, (cancel t).2) := by
  induction n with
  | zero => simp
  | succ n ih => simp only [List.replicate_succ, List.cons_append, cancel, ih, Prod.mk.injEq, and_true]; omega

theorem cancel_open (n : ℕ) (k : κ) (t : List (Option κ)) :
    cancel (.replicate n (some k) ++ t) = ((cancel t).1 - n, .replicate (n - (cancel t).1) k ++ (cancel t).2) := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, cancel, ih, Prod.mk.injEq]
    refine ⟨by omega, ?_⟩
    split
    · rw [show n + 1 - (cancel t).1 = n - (cancel t).1 + 1 by omega, List.replicate_succ, List.cons_append]
    · rw [show n + 1 - (cancel t).1 = 0 by omega, show n - (cancel t).1 = 0 by omega]

/-- Only the number of uncancelled `)` of the right part matters for the left part. -/
theorem cancel_append (l t : List (Option κ)) : cancel (l ++ t) =
    ((cancel (l ++ .replicate (cancel t).1 none)).1, (cancel (l ++ .replicate (cancel t).1 none)).2 ++ (cancel t).2) := by
  induction l with
  | nil => have := cancel_close (cancel t).1 ([] : List (Option κ)); simp_all [cancel]
  | cons x l ih =>
    cases x with
    | none => simp only [List.cons_append, cancel, ih]
    | some k => simp only [List.cons_append, cancel, ih]; split <;> rfl

theorem mem_cancel {k : κ} {l : List (Option κ)} (h : k ∈ (cancel l).2) : some k ∈ l := by
  induction l with
  | nil => simp [cancel] at h
  | cons x l ih =>
    cases x with
    | none => simp only [cancel] at h; exact .tail _ (ih h)
    | some j =>
      simp only [cancel] at h
      split at h
      · rcases List.mem_cons.1 h with rfl | h
        · simp
        · exact .tail _ (ih h)
      · exact .tail _ (ih h)

end Cancel

/-! ### Rank 2 -/

/-- `f̃₂` in type `A₂` on data `(c₁, c₁₂, c₂)`: Lemma 4.19. -/
def fA (x y z : ℕ) : A2.Dat := if x ≤ z then (x, y, z + 1) else (x - 1, y + 1, z)

/-- `f̃₂` in type `B₂` on data `(c₁, c₁₂, c₁₂₂, c₂)`, for the short simple root `α₂`: Lemma 4.20. -/
def fS (x y z w : ℕ) : B2.Dat := if y + 2 * (x - z) ≤ w then (x, y, z, w + 1) else
  if 2 * z + (w - y) < 2 * x then (x - 1, y + 1, z, w) else (x, y - 1, z + 1, w)

/-- `f̃₁` in type `B₂` on data `(c₁, c₁₂, c₁₂₂, c₂)`, for the long simple root `α₁`. -/
def fL (x y z w : ℕ) : B2.Dat := if z + (w - y) ≤ x then (x + 1, y, z, w) else
  if w ≤ y + (x - z) then (x, y + 2, z - 1, w) else if w = y + 1 then (x, y + 1, z, w - 1) else (x, y, z + 1, w - 2)

theorem M_fA (x y z : ℕ) : A2.M ((A2.M (x, y, z)).1, (A2.M (x, y, z)).2.1, (A2.M (x, y, z)).2.2 + 1) = fA x y z := by
  rw [fA]; split <;> simp only [A2.M, Prod.mk.injEq] <;> omega

/-- Both operators keep the two minima in Lemma 2.17. -/
theorem pi_fS (x y z w : ℕ) : B2.pi1 (fS x y z w) = B2.pi1 (x, y, z, w) ∧ B2.pi2 (fS x y z w) = B2.pi2 (x, y, z, w) := by
  rw [fS]; split
  · constructor <;> simp only [B2.pi1, B2.pi2] <;> omega
  split <;> constructor <;> simp only [B2.pi1, B2.pi2] <;> omega

theorem pi_fL (x y z w : ℕ) : B2.pi1 (fL x y z w) = B2.pi1 (x, y, z, w) ∧ B2.pi2 (fL x y z w) = B2.pi2 (x, y, z, w) := by
  rw [fL]; split
  · constructor <;> simp only [B2.pi1, B2.pi2] <;> omega
  split
  · constructor <;> simp only [B2.pi1, B2.pi2] <;> omega
  split <;> constructor <;> simp only [B2.pi1, B2.pi2] <;> omega

theorem M_fS (x y z w : ℕ) :
    B2.M ((B2.M (x, y, z, w)).1, (B2.M (x, y, z, w)).2.1, (B2.M (x, y, z, w)).2.2.1, (B2.M (x, y, z, w)).2.2.2 + 1) = fS x y z w := by
  rw [← B2.M_M (fS x y z w)]
  congr 1
  obtain ⟨a1, a2, a3, a4⟩ := B2.M_exact (x, y, z, w)
  obtain ⟨b1, b2, b3, b4⟩ := B2.M_exact (fS x y z w)
  rw [(pi_fS x y z w).1, (pi_fS x y z w).2] at *
  have key : (fS x y z w).1 + (fS x y z w).2.1 + (fS x y z w).2.2.1 = x + y + z ∧
      (fS x y z w).2.1 + 2 * (fS x y z w).2.2.1 + (fS x y z w).2.2.2 = y + 2 * z + w + 1 := by
    rw [fS]; split_ifs <;> constructor <;> simp only <;> omega
  simp only at a1 a2 a3 a4
  simp only [Prod.ext_iff]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

theorem M_fL (x y z w : ℕ) :
    B2.M ((B2.M (x, y, z, w)).1 + 1, (B2.M (x, y, z, w)).2.1, (B2.M (x, y, z, w)).2.2.1, (B2.M (x, y, z, w)).2.2.2) = fL x y z w := by
  rw [← B2.M_M (fL x y z w)]
  congr 1
  obtain ⟨a1, a2, a3, a4⟩ := B2.M_exact (x, y, z, w)
  obtain ⟨b1, b2, b3, b4⟩ := B2.M_exact (fL x y z w)
  rw [(pi_fL x y z w).1, (pi_fL x y z w).2] at *
  have key : (fL x y z w).1 + (fL x y z w).2.1 + (fL x y z w).2.2.1 = x + y + z + 1 ∧
      (fL x y z w).2.1 + 2 * (fL x y z w).2.2.1 + (fL x y z w).2.2.2 = y + 2 * z + w := by
    rw [fL]; split_ifs <;> constructor <;> simp only <;> omega
  simp only at a1 a2 a3 a4
  simp only [Prod.ext_iff]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

theorem fA_eq (x y z : ℕ) : (fA x y z).2.2 = (if x ≤ z then z + 1 else z) ∧ (fA x y z).1 = (if x ≤ z then x else (fA x y 0).1) ∧
    (fA x y z).2.1 = if x ≤ z then y else (fA x y 0).2.1 := by
  simp only [fA]; split_ifs <;> (simp only [true_and, and_true]; try omega)

theorem fS_eq (x y z w : ℕ) : (fS x y z w).2.2.2 = (if y + 2 * (x - z) ≤ w then w + 1 else w) ∧
    (fS x y z w).1 = (if y + 2 * (x - z) ≤ w then x else (fS x y z 0).1) ∧
    (fS x y z w).2.1 = (if y + 2 * (x - z) ≤ w then y else (fS x y z 0).2.1) ∧
    (fS x y z w).2.2.1 = if y + 2 * (x - z) ≤ w then z else (fS x y z 0).2.2.1 := by
  simp only [fS]; split_ifs <;> simp only [true_and, and_true] <;> omega

theorem fL_eq (x y z w : ℕ) : (fL x y z w).1 = (if z + (w - y) ≤ x then x + 1 else x) ∧
    (fL x y z w).2.2.2 = (if z + (w - y) ≤ x then w else (fL 0 y z w).2.2.2) ∧
    (fL x y z w).2.2.1 = (if z + (w - y) ≤ x then z else (fL 0 y z w).2.2.1) ∧
    (fL x y z w).2.1 = if z + (w - y) ≤ x then y else (fL 0 y z w).2.1 := by
  simp only [fL]; split_ifs <;> simp only [true_and, and_true] <;> omega

variable {I : Type*} [Fintype I] [DecidableEq I]

/-- A rank 2 root system that contains the simple root `α = α_i`, given by its other simple root `β`: of type `A₂`, or of type `B₂` with `α` short, or
of type `B₂` with `α` long. -/
inductive Block (I : Type*)
  | simple (β : I → ℤ)
  | short (β : I → ℤ)
  | long (β : I → ℤ)

namespace Block

/-- The simple root of the block that is not `α`. -/
def base : Block I → I → ℤ
  | simple β | short β | long β => β

/-- The positive roots of the block other than `α`, in convex order from `β` to `α`. -/
def pts (α : I → ℤ) : Block I → List (I → ℤ)
  | simple β => [β, β + α]
  | short β => [β, β + α, β + (2 : ℤ) • α]
  | long β => [β, (2 : ℤ) • β + α, β + α]

/-- The transition map between the two reduced words of the block, on data indexed by roots: Lemma 2.16 and Lemma 2.17. -/
def mv (α : I → ℤ) : Block I → ((I → ℤ) → ℕ) → (I → ℤ) → ℕ
  | simple β, c =>
    let d := A2.M (c β, c (β + α), c α)
    fun γ => if γ = α then d.2.2 else if γ = β then d.1 else if γ = β + α then d.2.1 else c γ
  | short β, c =>
    let d := B2.M (c β, c (β + α), c (β + (2 : ℤ) • α), c α)
    fun γ => if γ = α then d.2.2.2 else if γ = β then d.1 else if γ = β + α then d.2.1 else if γ = β + (2 : ℤ) • α then d.2.2.1 else c γ
  | long β, c =>
    let d := B2.M (c α, c (β + α), c ((2 : ℤ) • β + α), c β)
    fun γ => if γ = α then d.1 else if γ = β then d.2.2.2 else if γ = β + α then d.2.1 else if γ = (2 : ℤ) • β + α then d.2.2.1 else c γ

end Block

/-- The label of `α` is raised by one. -/
def up (α : I → ℤ) (c : (I → ℤ) → ℕ) : (I → ℤ) → ℕ := fun γ => if γ = α then c γ + 1 else c γ

/-- The label of `α` is replaced by `n`. -/
def put (α : I → ℤ) (n : ℕ) (c : (I → ℤ) → ℕ) : (I → ℤ) → ℕ := fun γ => if γ = α then n else c γ

namespace Block

/-- `ε_i(c^ℓ)`, where `c^ℓ` are the labels of the block `ℓ` with `0` at `α`: the label of `α` on the reduced word of the block that starts with `α`. -/
def eps (α : I → ℤ) (ℓ : Block I) (c : (I → ℤ) → ℕ) : ℕ := ℓ.mv α (put α 0 c) α

/-- `⟨α_i^∨, wt(c^ℓ)⟩ + ε_i(c^ℓ)`, with `wt(c) = - ∑ c_γ γ`. (`ε_i^*(c^ℓ)` is the last label of `c^ℓ`, that is, `0`.) -/
def phi (C : SymmCartan I) (i : I) (ℓ : Block I) (c : (I → ℤ) → ℕ) : ℕ :=
  (-((ℓ.pts (Weyl.e i)).map fun γ => (c γ : ℤ) * op C γ i).sum + ℓ.eps (Weyl.e i) c).toNat

/-- `c^ℓ` is replaced by `f̃_i(c^ℓ)`, and the label of `α` is kept: on the reduced word of the block that starts with `α`, the first label is raised. -/
def act (α : I → ℤ) (ℓ : Block I) (c : (I → ℤ) → ℕ) : (I → ℤ) → ℕ := put α (c α) (ℓ.mv α (up α (ℓ.mv α (put α 0 c))))

variable {C : SymmCartan I} {i : I}

/-- `β` and `α_i` are the simple roots of a rank 2 root system of the given type. -/
def Ok (C : SymmCartan I) (i : I) (ℓ : Block I) : Prop := (∀ v : I → ℤ, ℓ.base ≠ (2 : ℤ) • v) ∧ match ℓ with
  | simple β => op C β i = -1 ∧ β ⬝[C] β = Weyl.e i ⬝[C] Weyl.e i
  | short β => op C β i = -2 ∧ β ⬝[C] β = 2 * Weyl.e i ⬝[C] Weyl.e i
  | long β => op C β i = -1 ∧ 2 * β ⬝[C] β = Weyl.e i ⬝[C] Weyl.e i

theorem op_e : op C (Weyl.e i) i = 2 := by rw [mul_e, C.diag]

theorem nrm (x y : ℤ) (β : I → ℤ) : (x • β + y • Weyl.e i) ⬝[C] (x • β + y • Weyl.e i)
    = x * x * β ⬝[C] β + 2 * (x * y) * (C.d i * op C β i) + y * y * (2 * C.d i) := by
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, dot_e, e_dot, op_e]; ring

/-- The pairing with `α_i^∨` and the norm of the roots of a block. -/
theorem sig {ℓ : Block I} (h : ℓ.Ok C i) {γ : I → ℤ} (hγ : γ ∈ ℓ.pts (Weyl.e i)) : match (generalizing := false) ℓ with
    | simple β => (γ = β ∧ op C γ i = -1 ∨ γ = β + Weyl.e i ∧ op C γ i = 1) ∧ γ ⬝[C] γ = 2 * C.d i ∨ False
    | short β => (γ = β ∧ op C γ i = -2 ∨ γ = β + (2 : ℤ) • Weyl.e i ∧ op C γ i = 2) ∧ γ ⬝[C] γ = 4 * C.d i ∨
        γ = β + Weyl.e i ∧ op C γ i = 0 ∧ γ ⬝[C] γ = 2 * C.d i
    | long β => (γ = β ∧ op C γ i = -1 ∨ γ = β + Weyl.e i ∧ op C γ i = 1) ∧ γ ⬝[C] γ = C.d i ∨
        γ = (2 : ℤ) • β + Weyl.e i ∧ op C γ i = 0 ∧ γ ⬝[C] γ = 2 * C.d i := by
  have h0 : Weyl.e i ⬝[C] Weyl.e i = 2 * C.d i := by rw [e_dot, op_e]; ring
  have ho : ∀ x y : ℤ, ∀ β : I → ℤ, op C (x • β + y • Weyl.e i) i = x * op C β i + 2 * y := fun x y β => by
    rw [map_add, map_smul, map_smul, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, op_e]; simp only [smul_eq_mul]; ring
  cases ℓ with
  | simple β =>
    obtain ⟨-, h1, h2⟩ := h
    have n := nrm (C := C) (i := i) 1 1 β; have o := ho 1 1 β
    rw [one_smul, one_smul, h1] at n o
    simp only [pts, List.mem_cons, List.not_mem_nil, or_false] at hγ
    rcases hγ with rfl | rfl
    · exact .inl ⟨.inl ⟨rfl, h1⟩, by rw [h2, h0]⟩
    · exact .inl ⟨.inr ⟨rfl, by rw [o]; norm_num⟩, by rw [n, h2, h0]; ring⟩
  | short β =>
    obtain ⟨-, h1, h2⟩ := h
    have n := nrm (C := C) (i := i) 1 1 β; have o := ho 1 1 β
    have n' := nrm (C := C) (i := i) 1 2 β; have o' := ho 1 2 β
    rw [one_smul, one_smul, h1] at n o
    rw [one_smul, h1] at n' o'
    simp only [pts, List.mem_cons, List.not_mem_nil, or_false] at hγ
    rcases hγ with rfl | rfl | rfl
    · exact .inl ⟨.inl ⟨rfl, h1⟩, by rw [h2, h0]; ring⟩
    · exact .inr ⟨rfl, by rw [o]; norm_num, by rw [n, h2, h0]; ring⟩
    · exact .inl ⟨.inr ⟨rfl, by rw [o']; norm_num⟩, by rw [n', h2, h0]; ring⟩
  | long β =>
    obtain ⟨-, h1, h2⟩ := h
    have n := nrm (C := C) (i := i) 1 1 β; have o := ho 1 1 β
    have n' := nrm (C := C) (i := i) 2 1 β; have o' := ho 2 1 β
    rw [one_smul, one_smul, h1] at n o
    rw [one_smul, h1] at n' o'
    simp only [pts, List.mem_cons, List.not_mem_nil, or_false] at hγ
    rcases hγ with rfl | rfl | rfl
    · exact .inl ⟨.inl ⟨rfl, h1⟩, by linarith⟩
    · exact .inr ⟨rfl, by rw [o']; norm_num, by rw [n']; linarith⟩
    · exact .inl ⟨.inr ⟨rfl, by rw [o]; norm_num⟩, by rw [n]; linarith⟩

theorem ne_alpha {ℓ : Block I} (h : ℓ.Ok C i) {γ : I → ℤ} (hγ : γ ∈ ℓ.pts (Weyl.e i)) : γ ≠ Weyl.e i := by
  rintro rfl
  have h1 := sig h hγ
  have h0 : Weyl.e i ⬝[C] Weyl.e i = 2 * C.d i := by rw [e_dot, op_e]; ring
  have := d_pos' (C := C) i
  rw [op_e, h0] at h1
  cases ℓ <;> rcases h1 with ⟨⟨-, h1⟩ | ⟨-, h1⟩, t⟩ | ⟨-, h1, t⟩ <;> omega

/-- Different blocks have only the root `α` in common. -/
theorem disj {ℓ ℓ' : Block I} (h : ℓ.Ok C i) (h' : ℓ'.Ok C i) (hb : ℓ.base ≠ ℓ'.base) {γ : I → ℤ} (hγ : γ ∈ ℓ.pts (Weyl.e i)) :
    γ ∉ ℓ'.pts (Weyl.e i) := by
  intro hγ'
  have h1 := sig h hγ
  have h2 := sig h' hγ'
  have hd := d_pos' (C := C) i
  have two : ∀ v w : I → ℤ, (2 : ℤ) • v + Weyl.e i = (2 : ℤ) • w + Weyl.e i → v = w := fun v w e => by
    funext j; have := congrFun (add_right_cancel e) j; simp only [Pi.smul_apply, smul_eq_mul] at this; omega
  have p := h.1
  have p' := h'.1
  cases ℓ <;> cases ℓ' <;> simp only [base] at h1 h2 hb p p' <;>
    rcases h1 with ⟨⟨e, h1⟩ | ⟨e, h1⟩, t⟩ | ⟨e, h1, t⟩ <;> rcases h2 with ⟨⟨e', h2⟩ | ⟨e', h2⟩, t'⟩ | ⟨e', h2, t'⟩ <;>
    first
    | (exfalso; omega)
    | exact hb (e.symm.trans e')
    | exact hb (add_right_cancel (e.symm.trans e'))
    | exact hb (two _ _ (e.symm.trans e'))
    | exact p _ (add_right_cancel (e.symm.trans e'))
    | exact p' _ (add_right_cancel (e'.symm.trans e))


omit [DecidableEq I] in
theorem mv_off {ℓ : Block I} {c : (I → ℤ) → ℕ} {α γ : I → ℤ} (h1 : γ ≠ α) (h2 : γ ∉ ℓ.pts α) : ℓ.mv α c γ = c γ := by
  cases ℓ <;> simp_all [pts, mv]

omit [DecidableEq I] in
/-- The transition map uses only the labels of the block. -/
theorem mv_congr {ℓ : Block I} {c c' : (I → ℤ) → ℕ} {α : I → ℤ} (h0 : c α = c' α) (h : ∀ γ ∈ ℓ.pts α, c γ = c' γ) {γ : I → ℤ}
    (h1 : γ = α ∨ γ ∈ ℓ.pts α) : ℓ.mv α c γ = ℓ.mv α c' γ := by
  cases ℓ <;> simp only [pts, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h h1 <;>
    simp only [mv, h0, h] <;> rcases h1 with rfl | rfl | rfl | rfl <;> simp

omit [DecidableEq I] in
theorem eps_congr {ℓ : Block I} {c c' : (I → ℤ) → ℕ} {α : I → ℤ} (h : ∀ γ ∈ ℓ.pts α, c γ = c' γ) : ℓ.eps α c = ℓ.eps α c' := by
  refine mv_congr (by simp [put]) (fun γ hγ => ?_) (.inl rfl)
  simp only [put, h γ hγ]

theorem phi_congr {ℓ : Block I} {c c' : (I → ℤ) → ℕ} (h : ∀ γ ∈ ℓ.pts (Weyl.e i), c γ = c' γ) : ℓ.phi C i c = ℓ.phi C i c' := by
  rw [phi, phi, eps_congr h, List.map_congr_left fun γ hγ => by rw [h γ hγ]]

omit [DecidableEq I] in
theorem act_off {ℓ : Block I} {c : (I → ℤ) → ℕ} {α γ : I → ℤ} (h2 : γ ∉ ℓ.pts α) : ℓ.act α c γ = c γ := by
  by_cases h1 : γ = α
  · simp [act, put, h1]
  · simp only [act, put, h1, if_false, mv_off h1 h2, up]

omit [DecidableEq I] in
theorem act_congr {ℓ : Block I} {c c' : (I → ℤ) → ℕ} {α : I → ℤ} (h : ∀ γ ∈ ℓ.pts α, c γ = c' γ) {γ : I → ℤ} (h1 : γ ∈ ℓ.pts α)
    (h2 : γ ≠ α) : ℓ.act α c γ = ℓ.act α c' γ := by
  simp only [act, put, h2, if_false]
  have key : ∀ δ, δ = α ∨ δ ∈ ℓ.pts α → ℓ.mv α (put α 0 c) δ = ℓ.mv α (put α 0 c') δ := fun δ hδ =>
    mv_congr (by simp [put]) (fun γ hγ => by simp only [put, h γ hγ]) hδ
  refine mv_congr ?_ (fun δ hδ => ?_) (.inr h1)
  · simp only [up, key α (.inl rfl)]
  · simp only [up, key δ (.inr hδ)]

/-- The points of a block are distinct. -/
theorem distinct {ℓ : Block I} (h : ℓ.Ok C i) : (Weyl.e i :: ℓ.pts (Weyl.e i)).Nodup := by
  have hd := d_pos' (C := C) i
  have key : ∀ γ ∈ ℓ.pts (Weyl.e i), γ ≠ Weyl.e i := fun γ => ne_alpha h
  have h0 := @sig _ _ _ C i ℓ h
  have hne : ∀ x y : I → ℤ, op C x i ≠ op C y i → x ≠ y := fun x y h e => h (by rw [e])
  refine List.nodup_cons.2 ⟨fun hc => key _ hc rfl, ?_⟩
  obtain ⟨-, h⟩ := h
  have o1 : op C (ℓ.base + Weyl.e i) i = op C ℓ.base i + 2 := by rw [map_add, Pi.add_apply, op_e]
  have o2 : op C (ℓ.base + (2 : ℤ) • Weyl.e i) i = op C ℓ.base i + 4 := by
    rw [map_add, map_smul, Pi.add_apply, Pi.smul_apply, op_e]; rfl
  have o3 : op C ((2 : ℤ) • ℓ.base + Weyl.e i) i = 2 * op C ℓ.base i + 2 := by
    rw [map_add, map_smul, Pi.add_apply, Pi.smul_apply, op_e]; rfl
  cases ℓ <;> simp only [base] at o1 o2 o3 <;> obtain ⟨h, -⟩ := h <;> rw [h] at o1 o2 o3 <;>
    simp only [pts, List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true] <;>
    (repeat' constructor) <;> (apply hne; omega)

omit [DecidableEq I] in
/-- Two sets of data that agree at `α`, at the other points of a block and outside of the block are equal. -/
theorem ext_on (ℓ : Block I) (α : I → ℤ) {f g : (I → ℤ) → ℕ} (h0 : f α = g α) (h1 : ∀ γ ∈ ℓ.pts α, f γ = g γ)
    (h2 : ∀ γ, γ ≠ α → γ ∉ ℓ.pts α → f γ = g γ) : f = g := by
  funext γ
  by_cases h3 : γ = α
  · rw [h3, h0]
  by_cases h4 : γ ∈ ℓ.pts α
  · exact h1 γ h4
  · exact h2 γ h3 h4

variable {ℓ : Block I} (h : ℓ.Ok C i) (c : (I → ℤ) → ℕ)
include h

/-- The transition map is an involution. -/
theorem mv_mv : ℓ.mv (Weyl.e i) (ℓ.mv (Weyl.e i) c) = c := by
  have hn := distinct h
  have hs := List.nodup_reverse.2 hn
  refine ext_on ℓ (Weyl.e i) ?_ ?_ fun γ h1 h2 => by rw [mv_off h1 h2, mv_off h1 h2]
  all_goals
    cases ℓ <;> simp only [pts, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, List.nodup_cons, List.mem_cons,
      List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true, forall_eq_or_imp, forall_eq] at hn hs ⊢
  all_goals
    simp only [mv, hn, hs, if_true, if_false, Prod.mk.eta, A2.M_M, B2.M_M, and_self]

/-- `φ_i(c^ℓ)` in closed form. -/
theorem phi_eq : ℓ.phi C i c = match (generalizing := false) ℓ with
    | simple β => c β
    | short β => c (β + Weyl.e i) + 2 * (c β - c (β + (2 : ℤ) • Weyl.e i))
    | long β => c ((2 : ℤ) • β + Weyl.e i) + (c β - c (β + Weyl.e i)) := by
  have hn := distinct h
  have hs := List.nodup_reverse.2 hn
  have o1 : op C (ℓ.base + Weyl.e i) i = op C ℓ.base i + 2 := by rw [map_add, Pi.add_apply, op_e]
  have o2 : op C (ℓ.base + (2 : ℤ) • Weyl.e i) i = op C ℓ.base i + 4 := by
    rw [map_add, map_smul, Pi.add_apply, Pi.smul_apply, op_e]; rfl
  have o3 : op C ((2 : ℤ) • ℓ.base + Weyl.e i) i = 2 * op C ℓ.base i + 2 := by
    rw [map_add, map_smul, Pi.add_apply, Pi.smul_apply, op_e]; rfl
  obtain ⟨-, h⟩ := h
  cases ℓ <;> simp only [base] at o1 o2 o3 <;> obtain ⟨h, -⟩ := h <;> rw [h] at o1 o2 o3 <;>
    simp only [pts, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, List.nodup_cons, List.mem_cons,
    List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true] at hn hs <;>
    simp only [phi, eps, pts, mv, put, hn, hs, if_true, if_false, h, o1, o2, o3, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  all_goals simp only [A2.M, B2.M, B2.pi1, B2.pi2]; omega

/-- The label of `α` after the move: `ε_i(c^ℓ)`, and the part of the old label that is not used up by `φ_i(c^ℓ)`. -/
theorem mv_alpha : ℓ.mv (Weyl.e i) c (Weyl.e i) = ℓ.eps (Weyl.e i) c + (c (Weyl.e i) - ℓ.phi C i c) := by
  have hn := distinct h
  have hs := List.nodup_reverse.2 hn
  rw [phi_eq h]
  cases ℓ <;>
    simp only [pts, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, List.nodup_cons, List.mem_cons,
    List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true] at hn hs <;>
    simp only [eps, mv, put, hn, hs, if_true, if_false]
  all_goals simp only [A2.M, B2.M, B2.pi1, B2.pi2]; omega

/-- `f̃_i` on the data of the block: the label of `α` is raised when it is at least `φ_i(c^ℓ)`, and `c^ℓ` is changed otherwise. -/
theorem raise : ℓ.mv (Weyl.e i) (up (Weyl.e i) (ℓ.mv (Weyl.e i) c))
    = if ℓ.phi C i c ≤ c (Weyl.e i) then up (Weyl.e i) c else ℓ.act (Weyl.e i) c := by
  have hn := distinct h
  have hs := List.nodup_reverse.2 hn
  have hoff : ∀ γ, γ ≠ Weyl.e i → γ ∉ ℓ.pts (Weyl.e i) → ℓ.mv (Weyl.e i) (up (Weyl.e i) (ℓ.mv (Weyl.e i) c)) γ = c γ :=
    fun γ h1 h2 => by rw [mv_off h1 h2, up, if_neg h1, mv_off h1 h2]
  rw [phi_eq h]
  refine ext_on ℓ (Weyl.e i) ?_ ?_ fun γ h1 h2 => by
    rw [hoff γ h1 h2]; split_ifs <;> first | rw [act_off h2] | rw [up, if_neg h1]
  all_goals
    clear hoff
    cases ℓ <;>
    simp only [pts, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, List.nodup_cons, List.mem_cons,
    List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true] at hn hs
  all_goals
    simp only [pts, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq, act, up, mv, put, hn, hs, if_true, if_false,
      M_fA, M_fS, M_fL, ite_apply]
  · exact (fA_eq _ _ _).1
  · exact (fS_eq _ _ _ _).1
  · exact (fL_eq _ _ _ _).1
  · exact (fA_eq _ _ _).2
  · exact (fS_eq _ _ _ _).2
  · exact (fL_eq _ _ _ _).2

end Block

end Bracketing

end QuantumWeight.PBWCrystal
