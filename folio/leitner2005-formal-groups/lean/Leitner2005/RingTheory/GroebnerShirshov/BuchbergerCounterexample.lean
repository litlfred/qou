import Leitner2005.RingTheory.GroebnerShirshov.BuchbergerCriterion
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Buchberger's criterion fails when products of basis elements may vanish

`GroebnerShirshov.buchberger_criterion_of_lt_compat` proves Buchberger's criterion for a unital
set `G` under the hypothesis `LT(u · LT(g) · v) = LT(u · g · v)` whenever `u · g · v ≠ 0`. This
file shows that the hypothesis cannot be dropped.

Over any nontrivial commutative ring `R` let
`A = R[x, y, z] / (xy, xz, yz, x², z², y³)`, free on `1 < z < y < x < y²`, and let
`G = {x + y, y² + z}`.

* The order is a monomial ordering (`isMonomialOrdering`) and `G` is unital (`isUnital`).
* Every constructible S-polynomial of `G` has zero remainder (`sPoly_zero_remainder`). The product
  `y · (x + y) = y²` is not controlled by its head, because `y · x = 0`, so no S-polynomial
  compares it with `y² + z`.
* `z = (y² + z) - y · (x + y)` lies in the ideal `(G)`, but no `u · g · v` has leading monomial
  at most `z` unless it vanishes. So `G` is not a Gröbner basis (`not_isGroebnerBasis`).

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, §2, Thm. 8.
-/

namespace GroebnerShirshov.BuchbergerCounterexample

open UGB.UnitalGroebner.Defs

noncomputable section

/-- The algebra `R[x, y, z] / (xy, xz, yz, x², z², y³)`, by its coordinates on
`1, z, y, x, y²` (in this order). -/
def Alg (R : Type*) : Type _ := Fin 5 → R

variable {R : Type*} [CommRing R]

instance : AddCommGroup (Alg R) := inferInstanceAs (AddCommGroup (Fin 5 → R))
instance : Module R (Alg R) := inferInstanceAs (Module R (Fin 5 → R))

instance : Mul (Alg R) :=
  ⟨fun f g => ![f 0 * g 0, f 0 * g 1 + f 1 * g 0, f 0 * g 2 + f 2 * g 0,
    f 0 * g 3 + f 3 * g 0, f 0 * g 4 + f 4 * g 0 + f 2 * g 2]⟩

instance : One (Alg R) := ⟨![1, 0, 0, 0, 0]⟩

theorem mul_def (f g : Alg R) :
    f * g = ![f 0 * g 0, f 0 * g 1 + f 1 * g 0, f 0 * g 2 + f 2 * g 0,
      f 0 * g 3 + f 3 * g 0, f 0 * g 4 + f 4 * g 0 + f 2 * g 2] := rfl

theorem one_def : (1 : Alg R) = ![1, 0, 0, 0, 0] := rfl

@[simp] theorem add_apply (f g : Alg R) (i : Fin 5) : (f + g) i = f i + g i := rfl
@[simp] theorem sub_apply (f g : Alg R) (i : Fin 5) : (f - g) i = f i - g i := rfl
@[simp] theorem zero_apply (i : Fin 5) : (0 : Alg R) i = 0 := rfl
@[simp] theorem smul_apply (r : R) (f : Alg R) (i : Fin 5) : (r • f) i = r * f i := rfl

instance : CommRing (Alg R) :=
  { (inferInstance : AddCommGroup (Alg R)), (inferInstance : Mul (Alg R)),
    (inferInstance : One (Alg R)) with
    left_distrib := fun a b c => by
      funext i; fin_cases i <;> simp [mul_def] <;> ring
    right_distrib := fun a b c => by
      funext i; fin_cases i <;> simp [mul_def] <;> ring
    zero_mul := fun a => by funext i; fin_cases i <;> simp [mul_def]
    mul_zero := fun a => by funext i; fin_cases i <;> simp [mul_def]
    mul_assoc := fun a b c => by
      funext i; fin_cases i <;> simp [mul_def] <;> ring
    one_mul := fun a => by funext i; fin_cases i <;> simp [mul_def, one_def]
    mul_one := fun a => by funext i; fin_cases i <;> simp [mul_def, one_def]
    mul_comm := fun a b => by
      funext i; fin_cases i <;> simp [mul_def] <;> ring }

instance : Algebra R (Alg R) :=
  Algebra.ofModule
    (fun r f g => by funext i; fin_cases i <;> simp [mul_def] <;> ring)
    (fun r f g => by funext i; fin_cases i <;> simp [mul_def] <;> ring)

/-- The monomial basis `1, z, y, x, y²`. -/
def bas (R : Type*) [CommRing R] : Module.Basis (Fin 5) R (Alg R) :=
  (Pi.basisFun R (Fin 5) : Module.Basis (Fin 5) R (Fin 5 → R))

theorem bas_apply (i j : Fin 5) : (bas R i) j = if j = i then 1 else 0 := by
  change (Pi.basisFun R (Fin 5) i) j = _
  rw [Pi.basisFun_apply, Pi.single_apply]

@[simp] theorem repr_apply (f : Alg R) (i : Fin 5) : (bas R).repr f i = f i :=
  Pi.basisFun_repr R (Fin 5) f i

/-- `LM f = i` when `f i ≠ 0` and `f` vanishes above `i`. -/
theorem LM_eq {f : Alg R} {i : Fin 5} (hi : f i ≠ 0) (h : ∀ j, i < j → f j = 0) :
    LM (bas R) f = (i : WithBot (Fin 5)) := by
  refine le_antisymm (Finset.max_le fun j hj => ?_) (Finset.le_max ?_)
  · rw [Finsupp.mem_support_iff, repr_apply] at hj
    exact WithBot.coe_le_coe.mpr (not_lt.mp fun hlt => hj (h j hlt))
  · rwa [Finsupp.mem_support_iff, repr_apply]

variable [Nontrivial R]

theorem LM_bas (i : Fin 5) : LM (bas R) (bas R i) = (i : WithBot (Fin 5)) :=
  LM_eq (by simp [bas_apply]) fun j hj => by simp [bas_apply, hj.ne']

omit [Nontrivial R] in
theorem LC_of_LM {f : Alg R} {i : Fin 5} (h : LM (bas R) f = (i : WithBot (Fin 5))) :
    LC (bas R) f = f i := by simp [LC, h]

omit [Nontrivial R] in
theorem LT_of_LM {f : Alg R} {i : Fin 5} (h : LM (bas R) f = (i : WithBot (Fin 5))) :
    UGB.UnitalGroebner.Defs.LT (bas R) f = f i • bas R i := by
  simp [UGB.UnitalGroebner.Defs.LT, h]

omit [Nontrivial R] in
theorem LT_zero : UGB.UnitalGroebner.Defs.LT (bas R) (0 : Alg R) = 0 := by
  simp [UGB.UnitalGroebner.Defs.LT, (LM_eq_bot_iff (bas R) 0).mpr rfl]

/-- The product of two monomials: `none` stands for zero. -/
def tab : Fin 5 → Fin 5 → Option (Fin 5)
  | 0, j => some j
  | i, 0 => some i
  | 2, 2 => some 4
  | _, _ => none

omit [Nontrivial R] in
theorem bas_mul (i j : Fin 5) : bas R i * bas R j = (tab i j).elim 0 (bas R) := by
  funext k
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [tab, mul_def, bas_apply]

omit [Nontrivial R] in
theorem bas_zero : bas R 0 = 1 := by
  funext k; fin_cases k <;> simp [bas_apply, one_def]

omit [Nontrivial R] in
theorem bas_mul_mul (r i s : Fin 5) :
    bas R r * bas R i * bas R s = ((tab r i).bind fun m => tab m s).elim 0 (bas R) := by
  rw [bas_mul]
  cases h : tab r i with
  | none => simp
  | some m => simp [bas_mul]

/-- `1 < z < y < x < y²` is a monomial ordering. -/
theorem isMonomialOrdering : IsMonomialOrdering (bas R) where
  wf := wellFounded_lt
  mono := by
    intro i j r s hij hi hj
    rw [bas_mul_mul] at hi hj ⊢
    rw [bas_mul_mul]
    have key : ∀ i j r s : Fin 5, i < j → ∀ m n : Fin 5,
        ((tab r i).bind fun m => tab m s) = some m →
        ((tab r j).bind fun m => tab m s) = some n → m < n := by decide
    cases h1 : (tab r i).bind fun m => tab m s with
    | none => simp [h1] at hi
    | some m =>
      cases h2 : (tab r j).bind fun m => tab m s with
      | none => simp [h2] at hj
      | some n =>
        simp only [Option.elim_some, LM_bas]
        exact WithBot.coe_lt_coe.mpr (key i j r s hij m n h1 h2)
  strict := by
    intro i r s j hrs h
    have hrs' : r ≠ 0 ∨ s ≠ 0 := by
      rcases hrs with h | h
      · exact Or.inl fun h0 => h (h0 ▸ bas_zero)
      · exact Or.inr fun h0 => h (h0 ▸ bas_zero)
    have key : ∀ i r s : Fin 5, (r ≠ 0 ∨ s ≠ 0) → ∀ m : Fin 5,
        ((tab r i).bind fun m => tab m s) = some m → i < m := by decide
    rw [bas_mul_mul] at h
    cases h1 : (tab r i).bind fun m => tab m s with
    | none =>
      rw [h1, Option.elim_none, (LM_eq_bot_iff (bas R) 0).mpr rfl] at h
      exact absurd h WithBot.bot_ne_coe
    | some m =>
      rw [h1, Option.elim_some, LM_bas] at h
      exact WithBot.coe_inj.mp h ▸ key i r s hrs' m h1

/-- `g₁ = x + y`. -/
def g₁ (R : Type*) [CommRing R] : Alg R := bas R 3 + bas R 2

/-- `g₂ = y² + z`. -/
def g₂ (R : Type*) [CommRing R] : Alg R := bas R 4 + bas R 1

/-- The generating set `G = {x + y, y² + z}`. -/
def gens (R : Type*) [CommRing R] : Set (Alg R) := {g₁ R, g₂ R}

theorem LM_g₁ : LM (bas R) (g₁ R) = ((3 : Fin 5) : WithBot (Fin 5)) :=
  LM_eq (by simp [g₁, bas_apply]) (by
    intro j hj; fin_cases j <;> simp_all [g₁, bas_apply])

theorem LM_g₂ : LM (bas R) (g₂ R) = ((4 : Fin 5) : WithBot (Fin 5)) :=
  LM_eq (by simp [g₂, bas_apply]) (by
    intro j hj; fin_cases j <;> simp_all [g₂, bas_apply])

omit [Nontrivial R] in
/-- Every product `u · g · v` is `g` itself, or a monomial multiple that is `y²` or `0`. -/
theorem sandwich {g : Alg R} (hg : g ∈ gens R) (u v : Fin 5) :
    (u = 0 ∧ v = 0) ∨ bas R u * g * bas R v = bas R 4 ∨ bas R u * g * bas R v = 0 := by
  have key : ∀ i : Fin 5, bas R u * bas R i * bas R v =
      ((tab u i).bind fun m => tab m v).elim 0 (bas R) := fun i => bas_mul_mul u i v
  rcases hg with rfl | rfl
  · simp only [g₁, mul_add, add_mul, key]
    fin_cases u <;> fin_cases v <;> simp [tab]
  · simp only [g₂, mul_add, add_mul, key]
    fin_cases u <;> fin_cases v <;> simp [tab]

omit [Nontrivial R] in
theorem sandwich_zero (g : Alg R) : bas R 0 * g * bas R 0 = g := by
  rw [bas_zero, one_mul, mul_one]

/-- `G` is unital. -/
theorem isUnital : IsUnital (bas R) (gens R) := by
  have h : ∀ g ∈ gens R, IsUnit (LC (bas R) g) := by
    rintro g (rfl | rfl)
    · rw [LC_of_LM LM_g₁]; simp [g₁, bas_apply]
    · rw [LC_of_LM LM_g₂]; simp [g₂, bas_apply]
  refine fun g hg => ⟨h g hg, fun u v hne => ?_⟩
  rcases sandwich hg u v with ⟨rfl, rfl⟩ | h4 | h0
  · rw [sandwich_zero]; exact h g hg
  · rw [h4, LC_of_LM (LM_bas 4)]; simp [bas_apply]
  · exact absurd h0 hne

/-- The head `LT(u · LT(g) · v)` of a proper multiple of a generator vanishes. -/
theorem head_eq_zero {g : Alg R} (hg : g ∈ gens R) {u v : Fin 5} (h : ¬(u = 0 ∧ v = 0)) :
    UGB.UnitalGroebner.Defs.LT (bas R)
      (bas R u * UGB.UnitalGroebner.Defs.LT (bas R) g * bas R v) = 0 := by
  have k3 : ∀ u v : Fin 5, ¬(u = 0 ∧ v = 0) → ((tab u 3).bind fun m => tab m v) = none := by
    decide
  have k4 : ∀ u v : Fin 5, ¬(u = 0 ∧ v = 0) → ((tab u 4).bind fun m => tab m v) = none := by
    decide
  rcases hg with rfl | rfl
  · rw [LT_of_LM LM_g₁, Algebra.mul_smul_comm, Algebra.smul_mul_assoc, bas_mul_mul, k3 u v h]
    simp [LT_zero]
  · rw [LT_of_LM LM_g₂, Algebra.mul_smul_comm, Algebra.smul_mul_assoc, bas_mul_mul, k4 u v h]
    simp [LT_zero]

/-- The head of a generator is its leading monomial. -/
theorem head_self {g : Alg R} (hg : g ∈ gens R) :
    ∃ m : Fin 5, (m = 3 ∧ g = g₁ R ∨ m = 4 ∧ g = g₂ R) ∧
      UGB.UnitalGroebner.Defs.LT (bas R)
        (bas R 0 * UGB.UnitalGroebner.Defs.LT (bas R) g * bas R 0) = bas R m := by
  rcases hg with rfl | rfl
  · refine ⟨3, Or.inl ⟨rfl, rfl⟩, ?_⟩
    have : g₁ R 3 = 1 := by simp [g₁, bas_apply]
    rw [sandwich_zero, LT_of_LM LM_g₁, this, one_smul, LT_of_LM (LM_bas 3)]
    simp [bas_apply]
  · refine ⟨4, Or.inr ⟨rfl, rfl⟩, ?_⟩
    have : g₂ R 4 = 1 := by simp [g₂, bas_apply]
    rw [sandwich_zero, LT_of_LM LM_g₂, this, one_smul, LT_of_LM (LM_bas 4)]
    simp [bas_apply]

omit [Nontrivial R] in
theorem zero_remainder_zero : HasZeroDivisionRemainder (bas R) (gens R) 0 :=
  ⟨∅, fun _ => 0, by simp, by simp, by simp⟩

/-- A multiple of `y² = y · (x + y)` has zero remainder. -/
theorem zero_remainder_smul (c : R) :
    HasZeroDivisionRemainder (bas R) (gens R) (c • bas R 4) := by
  by_cases hc : c = 0
  · rw [hc, zero_smul]; exact zero_remainder_zero
  have hy : bas R 2 * g₁ R * bas R 0 = bas R 4 := by
    rw [g₁, mul_add, add_mul, bas_mul_mul, bas_mul_mul]; simp [tab]
  refine ⟨{(g₁ R, 2, 0)}, fun _ => c, by simp [gens], by simp [hy], ?_⟩
  intro k hk _
  rw [Finset.mem_singleton.mp hk]
  dsimp only
  rw [hy, LM_bas, LM_eq (f := c • bas R 4) (i := 4)]
  · simpa [bas_apply] using hc
  · intro j hj; exact absurd hj (by omega)

/-- Every constructible S-polynomial of `G` has zero remainder. -/
theorem sPoly_zero_remainder :
    ∀ g ∈ gens R, ∀ g' ∈ gens R, ∀ (u u' v v' : Fin 5) (l l' : R),
      SPolyConstructible (bas R) g g' u u' v v' l l' →
        HasZeroDivisionRemainder (bas R) (gens R) (sPoly (bas R) g g' u u' v v' l l') := by
  have coord : ∀ (l l' : R) (m n : Fin 5), l • bas R m = l' • bas R n → l ≠ 0 →
      m = n ∧ l = l' := by
    intro l l' m n h hl
    have h1 := congrFun h m
    simp only [smul_apply, bas_apply, if_true, mul_one] at h1
    by_cases hmn : m = n
    · exact ⟨hmn, by simpa [hmn] using h1⟩
    · simp [hmn] at h1; exact absurd h1 hl
  have nz : ∀ (l : R) (m : Fin 5), l • bas R m = 0 → l = 0 := by
    intro l m h
    simpa [bas_apply] using congrFun h m
  rintro g hg g' hg' u u' v v' l l' ⟨hl, hl', heq⟩
  by_cases h : u = 0 ∧ v = 0 <;> by_cases h' : u' = 0 ∧ v' = 0
  · obtain ⟨rfl, rfl⟩ := h
    obtain ⟨rfl, rfl⟩ := h'
    obtain ⟨m, hm, hhead⟩ := head_self hg
    obtain ⟨n, hn, hhead'⟩ := head_self hg'
    rw [hhead, hhead'] at heq
    obtain ⟨hmn, rfl⟩ := coord l l' m n heq hl
    have hgg : g = g' := by
      rcases hm with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases hn with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · rw [h2, h4]
      · exact absurd (h1.symm.trans (hmn.trans h3)) (by decide)
      · exact absurd (h1.symm.trans (hmn.trans h3)) (by decide)
      · rw [h2, h4]
    rw [hgg, sPoly, sub_self]
    exact zero_remainder_zero
  · obtain ⟨rfl, rfl⟩ := h
    obtain ⟨m, -, hhead⟩ := head_self hg
    rw [hhead, head_eq_zero hg' h', smul_zero] at heq
    exact absurd (nz l m heq) hl
  · obtain ⟨rfl, rfl⟩ := h'
    obtain ⟨m, -, hhead⟩ := head_self hg'
    rw [hhead, head_eq_zero hg h, smul_zero] at heq
    exact absurd (nz l' m heq.symm) hl'
  · have hS : ∃ c : R, sPoly (bas R) g g' u u' v v' l l' = c • bas R 4 := by
      unfold sPoly
      rcases (sandwich hg u v).resolve_left h with h1 | h1 <;>
        rcases (sandwich hg' u' v').resolve_left h' with h2 | h2 <;> rw [h1, h2]
      · exact ⟨l - l', (sub_smul l l' _).symm⟩
      · exact ⟨l, by simp⟩
      · exact ⟨-l', by simp⟩
      · exact ⟨0, by simp⟩
    obtain ⟨c, hc⟩ := hS
    rw [hc]; exact zero_remainder_smul c

/-- `G` is not a Gröbner basis: `z` lies in `(G)` and has no representation bounded by `z`. -/
theorem not_isGroebnerBasis : ¬ IsGroebnerBasis (bas R) (gens R) := by
  intro hG
  have hy : bas R 2 * g₁ R * bas R 0 = bas R 4 := by
    rw [g₁, mul_add, add_mul, bas_mul_mul, bas_mul_mul]; simp [tab]
  have hz : bas R 1 ∈ idealOf (bas R) (gens R) := by
    have : bas R 1 = bas R 0 * g₂ R * bas R 0 - bas R 2 * g₁ R * bas R 0 := by
      rw [hy, sandwich_zero, g₂]; abel
    rw [this]
    exact sub_mem (Submodule.subset_span ⟨g₂ R, Or.inr rfl, 0, 0, rfl⟩)
      (Submodule.subset_span ⟨g₁ R, Or.inl rfl, 2, 0, rfl⟩)
  obtain ⟨K, l, hK, hsum, hle⟩ := hG _ hz
  have hzero : ∀ k ∈ K, bas R k.2.1 * k.1 * bas R k.2.2 = 0 := by
    intro k hk
    by_contra hne
    have hb := hle k hk hne
    rw [LM_bas] at hb
    rcases sandwich (hK k hk) k.2.1 k.2.2 with ⟨h1, h2⟩ | h4 | h0
    · rw [h1, h2, sandwich_zero] at hb
      rcases hK k hk with h | h
      · rw [h, LM_g₁] at hb; exact absurd (WithBot.coe_le_coe.mp hb) (by decide)
      · rw [Set.mem_singleton_iff.mp h, LM_g₂] at hb
        exact absurd (WithBot.coe_le_coe.mp hb) (by decide)
    · rw [h4, LM_bas] at hb; exact absurd (WithBot.coe_le_coe.mp hb) (by decide)
    · exact hne h0
  rw [Finset.sum_eq_zero fun k hk => by rw [hzero k hk, smul_zero]] at hsum
  exact (bas R).ne_zero 1 hsum

/-- **Buchberger's criterion needs a hypothesis on vanishing products.** Over every nontrivial
commutative ring there is a unital set, in an algebra free on an admissible system, all of whose
S-polynomials have zero remainder and which is not a Gröbner basis. -/
theorem buchberger_converse_fails (R : Type) [CommRing R] [Nontrivial R] :
    ∃ (A : Type) (_ : Ring A) (_ : Algebra R A) (b : Module.Basis (Fin 5) R A) (G : Set A),
      IsMonomialOrdering b ∧ IsUnital b G ∧
      (∀ g ∈ G, ∀ g' ∈ G, ∀ (u u' v v' : Fin 5) (l l' : R),
        SPolyConstructible b g g' u u' v v' l l' →
          HasZeroDivisionRemainder b G (sPoly b g g' u u' v v' l l')) ∧
      ¬ IsGroebnerBasis b G :=
  ⟨Alg R, inferInstance, inferInstance, bas R, gens R, isMonomialOrdering, isUnital,
    sPoly_zero_remainder, not_isGroebnerBasis⟩

end

end GroebnerShirshov.BuchbergerCounterexample
