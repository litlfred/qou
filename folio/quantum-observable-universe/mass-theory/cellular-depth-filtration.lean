import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Algebra.Algebra.Operations
import Mathlib.Tactic
import Mathlib.Algebra.Ring.Invertible
import BraidKnotOctonion.HashBlockIdempotent

/-!
# The cell-depth filtration of the centre of `H_n(q)`

`prop:cellular-depth-filtration`.  `R` is a commutative ring, `q` a unit, and
`[k]_Q = 1 + Q + ⋯ + Q^{k-1}`, `Q = q²`, is a unit for `1 ≤ k ≤ n = m + 1`; over a field this says that
`H_n(q)` is semisimple.  `Z` is the centre and `e_λ`, `λ ⊢ n`, the block idempotents.

* `cellular_depth_filtration` is the statement of the block.  Nothing is assumed beyond the
  hypothesis on `q`; items 3 and 4 say where `2` is invertible.  The conjugation
  `#(e_λ) = e_{λ'}` for `# : σ_i ↦ -σ_i⁻¹` is `HashBlock.hash_blockIdem`.

## Parts

* §1: for orthogonal idempotents `e_i` in a commutative algebra and any `δ : ι → ℕ`, the spans
  `F δ k = span {e_i | δ i ≤ k}` form a filtration by ideals; `1 ∈ F k` iff `δ ≤ k` everywhere.
* §2: an algebra map `φ` with `φ(e_i) = e_{τ i}`, `τ` an involution, sends `F δ k` onto `F (δ ∘ τ) k`;
  the eigenspaces of `φ` (`eigen_ranks`).
* §3: on Young diagrams, `a(μ) = Σ C(μ_i, 2)`, `n(μ) = Σ (i - 1) μ_i`, `a(μ') = n(μ)`, and the maximal
  hook length `μ_1 + μ'_1 - 1`.
* §4: the parity transfer.  (H-match) and (H-parity) are hypotheses of item 4 in the statement
  itself.

That `a(λ)` is the value of Lusztig's `a`-function on the two-sided cell of shape `λ` is not used.
-/

namespace QOU.MassCore.CellularDepth

/-! ## §1 -/

section Filtration

variable {R Z ι : Type*} [CommRing R] [CommRing Z] [Algebra R Z]

/-- A family of pairwise-orthogonal idempotents. -/
structure OrthIdem (e : ι → Z) : Prop where
  idem : ∀ i, e i * e i = e i
  orth : ∀ i j, i ≠ j → e i * e j = 0

/-- If `0` and `1` are the only idempotents of `R`, a basis of orthogonal idempotents consists of
primitive ones: an idempotent `x` with `x e_i = x` is `0` or `e_i`. -/
theorem OrthIdem.primitive {ι R Z : Type*} [Fintype ι] [DecidableEq ι] [CommRing R] [CommRing Z]
    [Algebra R Z] (b : Module.Basis ι R Z) {e : ι → Z} (hb : ∀ i, b i = e i) (he : OrthIdem e)
    (hR : ∀ r : R, r * r = r → r = 0 ∨ r = 1) (i : ι) (x : Z) (hx : x * x = x)
    (hxe : x * e i = x) : x = 0 ∨ x = e i := by
  obtain ⟨c, hc⟩ : ∃ c : R, x = c • e i := by
    refine ⟨b.repr x i, ?_⟩
    have e1 := congrArg (· * e i) (b.sum_repr x)
    simp only [hb, Finset.sum_mul, smul_mul_assoc] at e1
    rw [Finset.sum_eq_single i (fun j _ hn => by rw [he.orth j i hn, smul_zero])
      (fun hS => absurd (Finset.mem_univ i) hS), he.idem, hxe] at e1
    exact e1.symm
  have h2 : (c * c) • e i = c • e i := by
    rw [hc, smul_mul_assoc, mul_smul_comm, he.idem, smul_smul] at hx
    exact hx
  have h3 : c * c = c := by
    have e2 := congrArg (fun y => b.repr y i) h2
    simp only [← hb, map_smul, Module.Basis.repr_self, Finsupp.smul_apply, Finsupp.single_eq_same,
      smul_eq_mul, mul_one] at e2
    exact e2
  rcases hR c h3 with h0 | h1
  · exact Or.inl (by rw [hc, h0, zero_smul])
  · exact Or.inr (by rw [hc, h1, one_smul])

variable (R) in
/-- The cellular depth filtration `F δ k = span {e i | δ i ≤ k}`. -/
def F (e : ι → Z) (δ : ι → ℕ) (k : ℕ) : Submodule R Z :=
  Submodule.span R (e '' {i | δ i ≤ k})

variable {e : ι → Z} {δ : ι → ℕ}

theorem F_mono : Monotone (F R e δ) := fun _ _ hjk =>
  Submodule.span_mono (Set.image_mono fun _ hi => le_trans hi hjk)

theorem gen_mem_F {i : ι} {k : ℕ} (hi : δ i ≤ k) : e i ∈ F R e δ k :=
  Submodule.subset_span ⟨i, hi, rfl⟩

theorem gen_mul_gen_mem (he : OrthIdem e) {j k : ℕ} {a b : ι}
    (ha : δ a ≤ j) (hb : δ b ≤ k) : e a * e b ∈ F R e δ (min j k) := by
  by_cases hab : a = b
  · subst hab
    rw [he.idem]
    exact gen_mem_F (le_min ha hb)
  · rw [he.orth a b hab]
    exact Submodule.zero_mem _

/-- **Multiplicativity.** `F j * F k ⊆ F (min j k)`. -/
theorem mul_mem_F (he : OrthIdem e) {j k : ℕ} {x y : Z}
    (hx : x ∈ F R e δ j) (hy : y ∈ F R e δ k) : x * y ∈ F R e δ (min j k) := by
  have hxy : x * y ∈ F R e δ j * F R e δ k := Submodule.mul_mem_mul hx hy
  rw [F, F, Submodule.span_mul_span] at hxy
  refine (Submodule.span_le.mpr ?_) hxy
  rintro _ ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, rfl⟩
  exact gen_mul_gen_mem he ha hb

/-- In particular `F` is a multiplicative filtration in the usual sense. -/
theorem mul_mem_F_add (he : OrthIdem e) {j k : ℕ} {x y : Z}
    (hx : x ∈ F R e δ j) (hy : y ∈ F R e δ k) : x * y ∈ F R e δ (j + k) :=
  F_mono (min_le_left j k |>.trans (Nat.le_add_right j k)) (mul_mem_F he hx hy)

/-- An idempotent of depth `> k` annihilates `F k`. -/
theorem gen_mul_eq_zero_of_lt (he : OrthIdem e) {i : ι} {k : ℕ} (hi : k < δ i)
    {x : Z} (hx : x ∈ F R e δ k) : e i * x = 0 := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨j, hj, rfl⟩ := hy
      have hne : i ≠ j := by
        rintro rfl
        exact absurd (hj : δ i ≤ k) (not_le.mpr hi)
      exact he.orth i j hne
  | zero => exact mul_zero _
  | add y z _ _ hy hz => rw [mul_add, hy, hz, add_zero]
  | smul a y _ hy => rw [mul_smul_comm, hy, smul_zero]

/-- **The unit sits at the top.** With a complete family of nonzero
orthogonal idempotents, `1 ∈ F k` iff every depth is `≤ k`. -/
theorem one_mem_F_iff [Fintype ι] (he : OrthIdem e) (hsum : ∑ i, e i = 1)
    (hne : ∀ i, e i ≠ 0) (k : ℕ) : (1 : Z) ∈ F R e δ k ↔ ∀ i, δ i ≤ k := by
  constructor
  · intro h1 i
    by_contra hlt
    have := gen_mul_eq_zero_of_lt (R := R) he (not_le.mp hlt) h1
    rw [mul_one] at this
    exact hne i this
  · intro hall
    rw [← hsum]
    exact Submodule.sum_mem _ fun i _ => gen_mem_F (hall i)

/-- Corollary: if some depth is positive, `1 ∉ F 0`; the filtration is not a
unital algebra filtration. -/
theorem one_not_mem_F_zero [Fintype ι] (he : OrthIdem e) (hsum : ∑ i, e i = 1)
    (hne : ∀ i, e i ≠ 0) {i : ι} (hi : 0 < δ i) : (1 : Z) ∉ F R e δ 0 := by
  rw [one_mem_F_iff he hsum hne]
  intro h
  exact absurd (h i) (not_le.mpr hi)

end Filtration

/-! ## §2 -/

section Hash

variable {R Z ι : Type*} [CommRing R] [CommRing Z] [Algebra R Z]
variable {e : ι → Z} {δ : ι → ℕ}

/-- **`#` preserves the filtration** when it permutes the idempotents by a
depth-preserving `τ`. -/
theorem map_mem_F_of_perm (φ : Z →ₐ[R] Z) (τ : ι → ι)
    (hφ : ∀ i, φ (e i) = e (τ i)) (hδ : ∀ i, δ (τ i) = δ i) {k : ℕ} {x : Z}
    (hx : x ∈ F R e δ k) : φ x ∈ F R e δ k := by
  have hle : F R e δ k ≤ (F R e δ k).comap φ.toLinearMap := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, hi, rfl⟩
    show φ (e i) ∈ F R e δ k
    rw [hφ]
    exact gen_mem_F (by rw [hδ]; exact hi)
  exact hle hx

/-- **`#` transports the filtration.** If `φ` permutes the idempotents by an
involution `τ`, then `φ (F δ k) ⊆ F (δ ∘ τ) k` for every depth `δ`. For the
`a`-function this is the statement that `#` carries the `a`-filtration to the
filtration by `a ∘ transpose = n` (`aDepth_transpose`). -/
theorem map_mem_F_comp (φ : Z →ₐ[R] Z) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i)
    (hφ : ∀ i, φ (e i) = e (τ i)) {k : ℕ} {x : Z}
    (hx : x ∈ F R e δ k) : φ x ∈ F R e (δ ∘ τ) k := by
  have hle : F R e δ k ≤ (F R e (δ ∘ τ) k).comap φ.toLinearMap := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, hi, rfl⟩
    show φ (e i) ∈ F R e (δ ∘ τ) k
    rw [hφ]
    exact gen_mem_F (by simp only [Function.comp, hτ]; exact hi)
  exact hle hx

/-- **`#` transports the filtration, as an equality.** Under the hypotheses of
`map_mem_F_comp`, the image of `F δ k` is exactly `F (δ ∘ τ) k`: the reverse
inclusion holds because `e i = φ (e (τ i))`. -/
theorem map_F_eq (φ : Z →ₐ[R] Z) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i)
    (hφ : ∀ i, φ (e i) = e (τ i)) (k : ℕ) :
    (F R e δ k).map φ.toLinearMap = F R e (δ ∘ τ) k := by
  refine le_antisymm ?_ ?_
  · rw [Submodule.map_le_iff_le_comap]
    intro x hx
    exact map_mem_F_comp φ τ hτ hφ hx
  · refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, hi, rfl⟩
    refine ⟨e (τ i), gen_mem_F (show δ (τ i) ≤ k from hi), ?_⟩
    show φ (e (τ i)) = e i
    rw [hφ, hτ]

/-- With nonzero orthogonal idempotents, a generator lies in `F k` exactly when
its depth is at most `k`: the filtration determines the depth function. -/
theorem gen_mem_F_iff (he : OrthIdem e) (hne : ∀ i, e i ≠ 0) {i : ι} {k : ℕ} :
    e i ∈ F R e δ k ↔ δ i ≤ k := by
  refine ⟨fun h => ?_, gen_mem_F⟩
  by_contra hlt
  have := gen_mul_eq_zero_of_lt (R := R) he (not_le.mp hlt) h
  rw [he.idem] at this
  exact hne i this

/-- **`#`-stability criterion.** For a `φ` permuting nonzero orthogonal
idempotents by an involution `τ`, the filtration is `φ`-stable at every level
if and only if the depth is `τ`-invariant. -/
theorem map_F_stable_iff (he : OrthIdem e) (hne : ∀ i, e i ≠ 0)
    (φ : Z →ₐ[R] Z) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i)
    (hφ : ∀ i, φ (e i) = e (τ i)) :
    (∀ k, (F R e δ k).map φ.toLinearMap = F R e δ k) ↔ ∀ i, δ (τ i) = δ i := by
  constructor
  · intro h i
    have h1 : e i ∈ F R e δ (δ (τ i)) := by
      rw [← h, map_F_eq φ τ hτ hφ]
      exact gen_mem_F (show δ (τ i) ≤ δ (τ i) from le_refl _)
    have h2 : e (τ i) ∈ F R e δ (δ i) := by
      rw [← h, map_F_eq φ τ hτ hφ]
      exact gen_mem_F (show δ (τ (τ i)) ≤ δ i by rw [hτ])
    exact le_antisymm ((gen_mem_F_iff he hne).mp h2) ((gen_mem_F_iff he hne).mp h1)
  · intro h k
    rw [map_F_eq φ τ hτ hφ]
    have : δ ∘ τ = δ := funext h
    rw [this]

/-- Orthogonal nonzero idempotents are pairwise distinct. -/
theorem OrthIdem.injective (he : OrthIdem e) (hne : ∀ i, e i ≠ 0) :
    Function.Injective e := by
  intro i j hij
  by_contra h
  apply hne i
  rw [← he.idem i]
  nth_rewrite 2 [hij]
  exact he.orth i j h

/-- `e i` is `φ`-fixed iff its cell is self-conjugate. -/
theorem map_gen_eq_self_iff (he : OrthIdem e) (hne : ∀ i, e i ≠ 0)
    (φ : Z →ₐ[R] Z) (τ : ι → ι) (hφ : ∀ i, φ (e i) = e (τ i)) (i : ι) :
    φ (e i) = e i ↔ τ i = i := by
  rw [hφ]
  exact (he.injective hne).eq_iff

/-- For a chiral pair, `e i - e (τ i)` is a `(-1)`-eigenvector of `φ`. -/
theorem map_gen_sub (φ : Z →ₐ[R] Z) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i)
    (hφ : ∀ i, φ (e i) = e (τ i)) (i : ι) :
    φ (e i - e (τ i)) = -(e i - e (τ i)) := by
  rw [map_sub, hφ, hφ, hτ]; abel

/-- …and `e i + e (τ i)` is a `(+1)`-eigenvector. -/
theorem map_gen_add (φ : Z →ₐ[R] Z) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i)
    (hφ : ∀ i, φ (e i) = e (τ i)) (i : ι) :
    φ (e i + e (τ i)) = e i + e (τ i) := by
  rw [map_add, hφ, hφ, hτ, add_comm]

/-- **Eigenspace decomposition.** If `φ` is an involution and `2` is invertible, every `x`
splits uniquely as `x = x⁺ + x⁻` with `φ x⁺ = x⁺` and `φ x⁻ = -x⁻`: so `Z = Z⁺ ⊕ Z⁻`. -/
theorem hash_eigen_decomposition [Invertible (2 : R)] (φ : Z →ₐ[R] Z)
    (hφφ : ∀ x, φ (φ x) = x) (x : Z) :
    (∃ p m : Z, φ p = p ∧ φ m = -m ∧ x = p + m) ∧
      ∀ p m p' m' : Z, φ p = p → φ m = -m → φ p' = p' → φ m' = -m' →
        p + m = p' + m' → p = p' ∧ m = m' := by
  have h2 : (2 : R) • (⅟(2 : R) • (1 : Z)) = 1 := by
    rw [smul_smul, mul_invOf_self, one_smul]
  have hhalf : φ (⅟(2 : R) • (1 : Z)) = ⅟(2 : R) • (1 : Z) := by
    rw [map_smul, map_one]
  refine ⟨⟨(⅟(2 : R) • (1 : Z)) * (x + φ x), (⅟(2 : R) • (1 : Z)) * (x - φ x), ?_, ?_, ?_⟩, ?_⟩
  · rw [map_mul, hhalf, map_add, hφφ, add_comm]
  · rw [map_mul, hhalf, map_sub, hφφ, ← mul_neg, neg_sub]
  · rw [← mul_add, show x + φ x + (x - φ x) = (2 : R) • x by rw [two_smul]; abel,
      mul_smul_comm, smul_mul_assoc, one_mul, smul_smul, mul_invOf_self, one_smul]
  · intro p m p' m' hp hm hp' hm' heq
    -- apply φ: p - m = p' - m'; add to p + m = p' + m'
    have heq' : p - m = p' - m' := by
      have := congrArg φ heq
      rw [map_add, map_add, hp, hm, hp', hm'] at this
      rw [sub_eq_add_neg, sub_eq_add_neg]; exact this
    have h2p : (2 : R) • p = (2 : R) • p' := by
      rw [two_smul, two_smul]
      calc p + p = (p + m) + (p - m) := by abel
        _ = (p' + m') + (p' - m') := by rw [heq, heq']
        _ = p' + p' := by abel
    have hp_eq : p = p' := by
      have := congrArg (fun y => ⅟(2 : R) • y) h2p
      simpa [smul_smul, invOf_mul_self] using this
    exact ⟨hp_eq, by rw [hp_eq] at heq; exact add_left_cancel heq⟩

/-- **Item 3, bundled.** For `φ` permuting nonzero orthogonal idempotents by an involution `τ`,
with `φ` itself an involution and `2` invertible: `e i` is `φ`-fixed iff `τ i = i`;
`e i + e (τ i)` and `e i - e (τ i)` are `(+1)`- and `(-1)`-eigenvectors; and `Z = Z⁺ ⊕ Z⁻`. -/
theorem hash_eigenvectors [Invertible (2 : R)] (he : OrthIdem e) (hne : ∀ i, e i ≠ 0)
    (φ : Z →ₐ[R] Z) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i)
    (hφ : ∀ i, φ (e i) = e (τ i)) (hφφ : ∀ x, φ (φ x) = x) :
    (∀ i, φ (e i) = e i ↔ τ i = i) ∧
    (∀ i, φ (e i + e (τ i)) = e i + e (τ i)) ∧
    (∀ i, φ (e i - e (τ i)) = -(e i - e (τ i))) ∧
    (∀ x, (∃ p m : Z, φ p = p ∧ φ m = -m ∧ x = p + m) ∧
      ∀ p m p' m' : Z, φ p = p → φ m = -m → φ p' = p' → φ m' = -m' →
        p + m = p' + m' → p = p' ∧ m = m') :=
  ⟨map_gen_eq_self_iff he hne φ τ hφ, map_gen_add φ τ hτ hφ, map_gen_sub φ τ hτ hφ,
    hash_eigen_decomposition φ hφφ⟩

/-! ### Ranks of the eigenspaces -/

section Ranks

variable [Fintype ι] (κ : ι → ℕ)

/-- Functions fixed by an involution `τ` are functions on `{i | κ i ≤ κ (τ i)}`. -/
def fixedEquiv (hκ : Function.Injective κ) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i) :
    {f : ι → R // ∀ i, f (τ i) = f i} ≃ ({i // κ i ≤ κ (τ i)} → R) where
  toFun f i := f.1 i.1
  invFun g := ⟨fun i => if h : κ i ≤ κ (τ i) then g ⟨i, h⟩ else
      g ⟨τ i, by rw [hτ]; exact (not_le.1 h).le⟩, fun i => by
    dsimp only
    by_cases h1 : κ i ≤ κ (τ i)
    · by_cases h2 : κ (τ i) ≤ κ i
      · have : τ i = i := hκ (le_antisymm h2 h1)
        simp only [this]
      · have h3 : ¬ κ (τ i) ≤ κ (τ (τ i)) := by rwa [hτ]
        rw [dif_neg h3, dif_pos h1]
        exact congrArg g (Subtype.ext (hτ i))
    · have h3 : κ (τ i) ≤ κ (τ (τ i)) := by rw [hτ]; exact (not_le.1 h1).le
      rw [dif_neg h1, dif_pos h3]⟩
  left_inv f := Subtype.ext (funext fun i => by
    by_cases h : κ i ≤ κ (τ i)
    · simp only [dif_pos h]
    · simp only [dif_neg h]; exact f.2 i)
  right_inv g := funext fun i => by simp only [dif_pos i.2]

/-- Functions negated by an involution `τ` are functions on `{i | κ i < κ (τ i)}`, when `2` is not a
zero divisor. -/
def negatedEquiv (hκ : Function.Injective κ) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i)
    (h2 : ∀ r : R, r + r = 0 → r = 0) :
    {f : ι → R // ∀ i, f (τ i) = -f i} ≃ ({i // κ i < κ (τ i)} → R) where
  toFun f i := f.1 i.1
  invFun g := ⟨fun i => if h : κ i < κ (τ i) then g ⟨i, h⟩ else
      if h' : κ (τ i) < κ i then -g ⟨τ i, by rwa [hτ]⟩ else 0, fun i => by
    dsimp only
    rcases lt_trichotomy (κ i) (κ (τ i)) with h1 | h1 | h1
    · have h3 : ¬ κ (τ i) < κ (τ (τ i)) := by rw [hτ]; exact h1.le.not_gt
      have h4 : κ (τ (τ i)) < κ (τ i) := by rwa [hτ]
      rw [dif_neg h3, dif_pos h4, dif_pos h1]
      exact congrArg (fun x => -g x) (Subtype.ext (hτ i))
    · have : τ i = i := (hκ h1).symm
      simp only [this, lt_irrefl, dite_false, neg_zero]
    · have h3 : κ (τ i) < κ (τ (τ i)) := by rwa [hτ]
      rw [dif_pos h3, dif_neg h1.le.not_gt, dif_pos h1, neg_neg]⟩
  left_inv f := Subtype.ext (funext fun i => by
    rcases lt_trichotomy (κ i) (κ (τ i)) with h1 | h1 | h1
    · simp only [dif_pos h1]
    · have h3 : τ i = i := (hκ h1).symm
      have h4 := f.2 i
      rw [h3] at h4
      simp only [h3, lt_irrefl, dite_false]
      exact (h2 _ (by nth_rewrite 1 [h4]; exact neg_add_cancel _)).symm
    · simp only [dif_neg h1.le.not_gt, dif_pos h1, f.2 i, neg_neg])
  right_inv g := funext fun i => by simp only [dif_pos i.2]

variable [DecidableEq ι]

theorem card_le_add_card_lt (hκ : Function.Injective κ) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i) :
    Fintype.card {i // κ i ≤ κ (τ i)} + Fintype.card {i // κ i < κ (τ i)} = Fintype.card ι ∧
      Fintype.card {i // κ i ≤ κ (τ i)}
        = Fintype.card {i // κ i < κ (τ i)} + Fintype.card {i // τ i = i} := by
  constructor
  · have e : {i // κ i < κ (τ i)} ≃ {i // ¬ κ i ≤ κ (τ i)} :=
      { toFun := fun i => ⟨τ i, by rw [hτ, not_le]; exact i.2⟩
        invFun := fun i => ⟨τ i, by rw [hτ]; exact not_le.1 i.2⟩
        left_inv := fun i => Subtype.ext (hτ i)
        right_inv := fun i => Subtype.ext (hτ i) }
    rw [Fintype.card_congr e, Fintype.card_subtype_compl]
    exact Nat.add_sub_cancel' (Fintype.card_subtype_le _)
  · rw [Fintype.card_subtype, Fintype.card_subtype, Fintype.card_subtype,
      ← Finset.card_union_of_disjoint]
    · congr 1
      ext i
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union]
      constructor
      · intro h
        rcases h.lt_or_eq with h | h
        · exact Or.inl h
        · exact Or.inr (hκ h).symm
      · rintro (h | h)
        · exact h.le
        · rw [h]
    · rw [Finset.disjoint_left]
      intro i h1 h3
      rw [Finset.mem_filter] at h1 h3
      rw [h3.2] at h1
      exact lt_irrefl _ h1.2

/-- **Ranks.**  Let `b` be a basis and `φ` a linear map with `φ(b_i) = b_{τ i}`, `τ` an involution with
`s` fixed points on `p` indices.  The `(+1)`-eigenspace is free of rank `(p + s)/2`, and the
`(-1)`-eigenspace free of rank `(p - s)/2` when `2` is not a zero divisor. -/
theorem eigen_ranks (b : Module.Basis ι R Z) (φ : Z →ₗ[R] Z) (τ : ι → ι) (hτ : ∀ i, τ (τ i) = i)
    (hφ : ∀ i, φ (b i) = b (τ i)) :
    (∃ r, 2 * r = Fintype.card ι + Fintype.card {i // τ i = i} ∧
      Nonempty (LinearMap.eqLocus φ LinearMap.id ≃ₗ[R] (Fin r → R))) ∧
    ((∀ r : R, r + r = 0 → r = 0) →
      ∃ r, 2 * r + Fintype.card {i // τ i = i} = Fintype.card ι ∧
        Nonempty (LinearMap.eqLocus φ (-LinearMap.id) ≃ₗ[R] (Fin r → R))) := by
  obtain ⟨κ, hκ⟩ : ∃ κ : ι → ℕ, Function.Injective κ :=
    ⟨fun i => (Fintype.equivFin ι i : ℕ), fun i j h => (Fintype.equivFin ι).injective (Fin.ext h)⟩
  obtain ⟨c1, c2⟩ := card_le_add_card_lt κ hκ τ hτ
  have hrep : ∀ x i, b.repr (φ x) i = b.repr x (τ i) := by
    intro x i
    have h1 : φ x = ∑ j, b.repr x (τ j) • b j := by
      conv_lhs => rw [← b.sum_repr x]
      rw [map_sum]
      simp only [map_smul, hφ]
      exact Fintype.sum_equiv ⟨τ, τ, hτ, hτ⟩ _ _ fun j => by simp [hτ]
    rw [h1, b.repr_sum_self]
  have hplus : ∀ x, x ∈ LinearMap.eqLocus φ LinearMap.id ↔ ∀ i, b.repr x (τ i) = b.repr x i := by
    intro x
    rw [LinearMap.mem_eqLocus, LinearMap.id_apply]
    exact ⟨fun h i => by rw [← hrep, h], fun h => b.repr.injective (Finsupp.ext fun i => by
      rw [hrep, h])⟩
  have hminus : ∀ x, x ∈ LinearMap.eqLocus φ (-LinearMap.id) ↔
      ∀ i, b.repr x (τ i) = -b.repr x i := by
    intro x
    rw [LinearMap.mem_eqLocus, LinearMap.neg_apply, LinearMap.id_apply]
    exact ⟨fun h i => by rw [← hrep, h, map_neg, Finsupp.neg_apply],
      fun h => b.repr.injective (Finsupp.ext fun i => by rw [hrep, h, map_neg, Finsupp.neg_apply])⟩
  constructor
  · refine ⟨Fintype.card {i // κ i ≤ κ (τ i)}, by omega, ⟨?_⟩⟩
    refine LinearEquiv.trans (LinearEquiv.ofBijective
      ((LinearMap.pi fun i : {i // κ i ≤ κ (τ i)} =>
        (Finsupp.lapply i.1).comp b.repr.toLinearMap).comp (Submodule.subtype _)) ⟨?_, ?_⟩)
      (LinearEquiv.funCongrLeft R R (Fintype.equivFin _).symm)
    · intro x y hxy
      refine Subtype.ext (b.repr.injective (Finsupp.ext fun i => ?_))
      have := (fixedEquiv (R := R) κ hκ τ hτ).injective
        (a₁ := ⟨fun i => b.repr x.1 i, (hplus _).1 x.2⟩) (a₂ := ⟨fun i => b.repr y.1 i, (hplus _).1 y.2⟩)
        (funext fun i => congrFun hxy i)
      exact congrFun (congrArg Subtype.val this) i
    · intro g
      obtain ⟨f, hf⟩ := (fixedEquiv (R := R) κ hκ τ hτ).surjective g
      refine ⟨⟨b.equivFun.symm f.1, (hplus _).2 fun i => ?_⟩, funext fun i => ?_⟩
      · rw [← b.equivFun_apply, LinearEquiv.apply_symm_apply]; exact f.2 i
      · refine Eq.trans ?_ (congrFun hf i)
        show b.repr (b.equivFun.symm f.1) i.1 = f.1 i.1
        rw [← b.equivFun_apply, LinearEquiv.apply_symm_apply]
  · intro h2
    refine ⟨Fintype.card {i // κ i < κ (τ i)}, by omega, ⟨?_⟩⟩
    refine LinearEquiv.trans (LinearEquiv.ofBijective
      ((LinearMap.pi fun i : {i // κ i < κ (τ i)} =>
        (Finsupp.lapply i.1).comp b.repr.toLinearMap).comp (Submodule.subtype _)) ⟨?_, ?_⟩)
      (LinearEquiv.funCongrLeft R R (Fintype.equivFin _).symm)
    · intro x y hxy
      refine Subtype.ext (b.repr.injective (Finsupp.ext fun i => ?_))
      have := (negatedEquiv (R := R) κ hκ τ hτ h2).injective
        (a₁ := ⟨fun i => b.repr x.1 i, (hminus _).1 x.2⟩)
        (a₂ := ⟨fun i => b.repr y.1 i, (hminus _).1 y.2⟩)
        (funext fun i => congrFun hxy i)
      exact congrFun (congrArg Subtype.val this) i
    · intro g
      obtain ⟨f, hf⟩ := (negatedEquiv (R := R) κ hκ τ hτ h2).surjective g
      refine ⟨⟨b.equivFun.symm f.1, (hminus _).2 fun i => ?_⟩, funext fun i => ?_⟩
      · rw [← b.equivFun_apply, LinearEquiv.apply_symm_apply]; exact f.2 i
      · refine Eq.trans ?_ (congrFun hf i)
        show b.repr (b.equivFun.symm f.1) i.1 = f.1 i.1
        rw [← b.equivFun_apply, LinearEquiv.apply_symm_apply]

end Ranks

end Hash

/-! ## §3 -/

section Young

open YoungDiagram

/-- Hook length of cell `c = (i, j)` (same definition as the corpus's
`TwoFiltrationBridge.hookLength`). -/
def hookLength (μ : YoungDiagram) (c : ℕ × ℕ) : ℕ :=
  (μ.rowLen c.1 - c.2) + (μ.colLen c.2 - c.1) - 1

/-- Maximal hook length. This is the statistic the corpus formerly called
"GB-depth" (`gbDepth`); since the owner ruling of 2026-11-16 GB-depth is
Lusztig's `a`-function (`aDepth` below), so this one is renamed. -/
def maxHookDepth (μ : YoungDiagram) : ℕ :=
  μ.cells.sup fun c => hookLength μ c

theorem hookLength_transpose (μ : YoungDiagram) (c : ℕ × ℕ) :
    hookLength μ.transpose c.swap = hookLength μ c := by
  simp only [hookLength, Prod.fst_swap, Prod.snd_swap, rowLen_transpose,
    colLen_transpose]
  rw [Nat.add_comm (μ.colLen c.2 - c.1)]

/-- **Max-hook depth is transpose-invariant.** -/
theorem maxHookDepth_transpose (μ : YoungDiagram) :
    maxHookDepth μ.transpose = maxHookDepth μ := by
  have hcells : μ.transpose.cells = μ.cells.map (Equiv.prodComm ℕ ℕ).toEmbedding := rfl
  unfold maxHookDepth
  rw [hcells, Finset.sup_map]
  congr 1
  funext c
  exact hookLength_transpose μ c

/-- **Cell depth (GB-depth, owner ruling 2026-11-16): Lusztig's `a`-function**
of the two-sided Kazhdan–Lusztig cell of shape `μ`, in the labelling where the
one-row shape `(n)` is the index representation: `a(μ) = Σ_i C(μ_i, 2)`.
Written as a sum over cells: the cell `(i, j)` contributes its column index
`j`, because row `i` contributes `0 + 1 + ⋯ + (μ_i - 1) = C(μ_i, 2)`.
The identification with the `a`-function is cited (Lusztig; Kazhdan–Lusztig
1979) and checked exactly for `n ≤ 5`; here `aDepth` is the combinatorial
statistic. -/
def aDepth (μ : YoungDiagram) : ℕ :=
  ∑ c ∈ μ.cells, c.2

/-- The statistic `n(μ) = Σ_i (i-1) μ_i`, written as a sum over cells of the
row index. -/
def nStat (μ : YoungDiagram) : ℕ :=
  ∑ c ∈ μ.cells, c.1

/-- **Transposition exchanges `a` and `n`:** `a(μ') = n(μ)`. So `#`, which
sends `e_μ` to `e_{μ'}`, sends the `a`-depth to the `n`-statistic. -/
theorem aDepth_transpose (μ : YoungDiagram) : aDepth μ.transpose = nStat μ := by
  have hcells : μ.transpose.cells = μ.cells.map (Equiv.prodComm ℕ ℕ).toEmbedding := rfl
  unfold aDepth nStat
  rw [hcells, Finset.sum_map]
  rfl

/-- The `#`-symmetrised depth `a(μ) + a(μ')` is transpose-invariant. -/
theorem aDepth_add_transpose (μ : YoungDiagram) :
    aDepth μ.transpose + aDepth μ.transpose.transpose = aDepth μ + aDepth μ.transpose := by
  rw [YoungDiagram.transpose_transpose, Nat.add_comm]

/-- Number of rows. -/
def rows (μ : YoungDiagram) : ℕ := μ.colLen 0

/-- Transposition swaps the number of rows and the length of the first row,
so a "number of rows" filtration is not `#`-stable. -/
theorem rows_transpose (μ : YoungDiagram) : rows μ.transpose = μ.rowLen 0 :=
  colLen_transpose μ 0

theorem sum_cells (μ : YoungDiagram) (g : ℕ × ℕ → ℕ) :
    ∑ c ∈ μ.cells, g c = ∑ i ∈ Finset.range (μ.colLen 0), ∑ j ∈ Finset.range (μ.rowLen i), g (i, j) := by
  refine Finset.sum_finset_product _ _ _ fun c => ?_
  rw [Finset.mem_range, Finset.mem_range, ← mem_iff_lt_rowLen, ← mem_iff_lt_colLen, mem_cells]
  exact ⟨fun h => ⟨μ.up_left_mem le_rfl (Nat.zero_le _) h, h⟩, fun h => h.2⟩

theorem aDepth_eq_sum (μ : YoungDiagram) :
    aDepth μ = ∑ i ∈ Finset.range (μ.colLen 0), (μ.rowLen i).choose 2 := by
  rw [aDepth, sum_cells]
  exact Finset.sum_congr rfl fun i _ => by rw [Finset.sum_range_id, Nat.choose_two_right]

theorem nStat_eq_sum (μ : YoungDiagram) :
    nStat μ = ∑ i ∈ Finset.range (μ.colLen 0), i * μ.rowLen i := by
  rw [nStat, sum_cells]
  exact Finset.sum_congr rfl fun i _ => by simp [mul_comm]

/-- The maximal hook length is that of the corner cell, `μ_1 + μ'_1 - 1`. -/
theorem maxHookDepth_eq (μ : YoungDiagram) : maxHookDepth μ = μ.rowLen 0 + μ.colLen 0 - 1 := by
  refine le_antisymm (Finset.sup_le fun c _ => ?_) ?_
  · have h1 := μ.rowLen_anti 0 c.1 (Nat.zero_le _)
    have h2 := μ.colLen_anti 0 c.2 (Nat.zero_le _)
    simp only [hookLength]; omega
  · by_cases h : (0, 0) ∈ μ
    · refine le_trans (le_of_eq ?_) (Finset.le_sup (f := fun c => hookLength μ c) ((mem_cells _).2 h))
      simp [hookLength]
    · rw [mem_iff_lt_rowLen] at h
      have h' : ¬ (0, 0) ∈ μ := by rwa [mem_iff_lt_rowLen]
      rw [mem_iff_lt_colLen] at h'
      omega

end Young

/-! ### Depths of partitions -/

section Partitions

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.HashBlock

variable {n : ℕ}

theorem rowLens_partitionShape (lam : Nat.Partition n) :
    (partitionShape lam).rowLens = lam.parts.sort (· ≥ ·) :=
  YoungDiagram.rowLens_ofRowLens_eq_self (fun _ hx => lam.parts_pos ((Multiset.mem_sort _).mp hx))

/-- `a(λ) = Σ_i C(λ_i, 2)`. -/
theorem aDepth_partitionShape (lam : Nat.Partition n) :
    aDepth (partitionShape lam) = (lam.parts.map fun p => p.choose 2).sum := by
  have h : (lam.parts.map fun p => p.choose 2) = ((partitionShape lam).rowLens.map fun p => p.choose 2 : List ℕ) := by
    rw [rowLens_partitionShape, ← Multiset.map_coe, Multiset.sort_eq]
  rw [h, aDepth_eq_sum, YoungDiagram.rowLens, List.map_map]
  rfl

/-- `(1^n)`. -/
def ones (n : ℕ) : Nat.Partition n where
  parts := Multiset.replicate n 1
  parts_pos h := by rw [Multiset.eq_of_mem_replicate h]; exact Nat.one_pos
  parts_sum := by simp

/-- The only partition with `a(λ) = 0` is `(1^n)`. -/
theorem aDepth_eq_zero_iff (lam : Nat.Partition n) :
    aDepth (partitionShape lam) = 0 ↔ lam = ones n := by
  rw [aDepth_partitionShape]
  constructor
  · intro h
    have h1 : ∀ p ∈ lam.parts, p = 1 := by
      intro p hp
      have h0 := (Multiset.sum_eq_zero_iff.1 h) _ (Multiset.mem_map_of_mem _ hp)
      have hpos := lam.parts_pos hp
      rw [Nat.choose_eq_zero_iff] at h0
      omega
    have h2 : lam.parts = Multiset.replicate (Multiset.card lam.parts) 1 :=
      Multiset.eq_replicate_card.2 h1
    have h3 : Multiset.card lam.parts = n := by
      have := lam.parts_sum
      rw [h2, Multiset.sum_replicate, smul_eq_mul, mul_one] at this
      exact this
    exact Nat.Partition.ext (by rw [h2, h3]; rfl)
  · rintro rfl
    simp [ones]

/-- The conjugate of `(1^n)` is `(n)`. -/
theorem conj_ones (m : ℕ) : conj (ones (m + 1)) = Nat.Partition.indiscrete (m + 1) := by
  have h0 : nStat (partitionShape (conj (ones (m + 1)))) = 0 := by
    rw [← aDepth_transpose, shape_conj, YoungDiagram.transpose_transpose, aDepth_eq_zero_iff]
  set lam := conj (ones (m + 1))
  have hlen : (partitionShape lam).colLen 0 = Multiset.card lam.parts := by
    rw [← YoungDiagram.length_rowLens, rowLens_partitionShape, Multiset.length_sort]
  have h1 : Multiset.card lam.parts ≤ 1 := by
    by_contra hc
    rw [nStat_eq_sum, Finset.sum_eq_zero_iff] at h0
    have h2 := h0 1 (Finset.mem_range.2 (by omega))
    have h3 : (1, 0) ∈ partitionShape lam := YoungDiagram.mem_iff_lt_colLen.2 (by omega)
    rw [YoungDiagram.mem_iff_lt_rowLen] at h3
    omega
  refine Nat.Partition.ext ?_
  rw [Nat.Partition.indiscrete_parts (Nat.succ_ne_zero m)]
  have hsum := lam.parts_sum
  rcases Nat.lt_or_ge (Multiset.card lam.parts) 1 with h | h
  · have h0 : lam.parts = 0 := Multiset.card_eq_zero.1 (by omega)
    rw [h0] at hsum
    simp at hsum
  · obtain ⟨p, hp⟩ := Multiset.card_eq_one.1 (le_antisymm h1 h)
    rw [hp, Multiset.sum_singleton] at hsum
    rw [hp, hsum]

end Partitions

/-! ## §4 -/

section Transfer

variable {R Z ι P : Type*} [CommRing R] [CommRing Z] [Algebra R Z]
  [AddCommGroup P] [Module R P]
variable {e : ι → Z}

/-- Self-conjugate cell ⇒ its realisation is orientation-even —
conditional on the matching hypothesis `hmatch`. -/
theorem realisation_even_of_intertwines (φ : Z →ₐ[R] Z) (τ : ι → ι)
    (hφ : ∀ i, φ (e i) = e (τ i)) (ι' : P →ₗ[R] P) (Φ : Z →ₗ[R] P)
    (hmatch : ∀ x, Φ (φ x) = ι' (Φ x)) {i : ι} (hi : τ i = i) :
    ι' (Φ (e i)) = Φ (e i) := by
  rw [← hmatch, hφ, hi]

/-- Chiral pair ⇒ orientation reversal swaps the two realisations. -/
theorem realisation_swap_of_intertwines (φ : Z →ₐ[R] Z) (τ : ι → ι)
    (hφ : ∀ i, φ (e i) = e (τ i)) (ι' : P →ₗ[R] P) (Φ : Z →ₗ[R] P)
    (hmatch : ∀ x, Φ (φ x) = ι' (Φ x)) (i : ι) :
    ι' (Φ (e i)) = Φ (e (τ i)) := by
  rw [← hmatch, hφ]

/-- **Odd-depth vanishing for self-conjugate cells**, conditional on the
matching hypothesis `hmatch` and the parity hypothesis `hpar` (orientation
reversal acts on the depth-`d` component by `(-1)^d`), with no 2-torsion. -/
theorem odd_component_eq_zero_of_intertwines_of_parity
    (φ : Z →ₐ[R] Z) (τ : ι → ι) (hφ : ∀ i, φ (e i) = e (τ i))
    (ι' : P →ₗ[R] P) (Φ : Z →ₗ[R] P) (hmatch : ∀ x, Φ (φ x) = ι' (Φ x))
    (π : P →ₗ[R] P) (d : ℕ) (hd : Odd d)
    (hpar : ∀ p, π (ι' p) = ((-1 : R) ^ d) • π p)
    (htwo : ∀ p : P, p + p = 0 → p = 0) {i : ι} (hi : τ i = i) :
    π (Φ (e i)) = 0 := by
  have h1 := realisation_even_of_intertwines φ τ hφ ι' Φ hmatch hi
  have h2 : π (Φ (e i)) = -π (Φ (e i)) := by
    conv_lhs => rw [← h1]
    rw [hpar, hd.neg_one_pow, neg_one_smul]
  apply htwo
  nth_rewrite 1 [h2]
  exact neg_add_cancel _

/-- For a chiral pair, the depth-`d` components are related by `(-1)^d`. -/
theorem component_swap_of_intertwines_of_parity
    (φ : Z →ₐ[R] Z) (τ : ι → ι) (hφ : ∀ i, φ (e i) = e (τ i))
    (ι' : P →ₗ[R] P) (Φ : Z →ₗ[R] P) (hmatch : ∀ x, Φ (φ x) = ι' (Φ x))
    (π : P →ₗ[R] P) (d : ℕ) (hpar : ∀ p, π (ι' p) = ((-1 : R) ^ d) • π p)
    (i : ι) : π (Φ (e (τ i))) = ((-1 : R) ^ d) • π (Φ (e i)) := by
  rw [← realisation_swap_of_intertwines φ τ hφ ι' Φ hmatch i, hpar]

/-- **What "`d_II = 3` on a chiral pair" reduces to.** For odd `d`, the
depth-`d` component of `Φ (e i)` is nonzero iff it differs from that of
`Φ (e (τ i))`. The right-hand side is a non-degeneracy condition that no
hypothesis here supplies: it is the residual conjecture. -/
theorem odd_component_ne_zero_iff_of_intertwines_of_parity
    (φ : Z →ₐ[R] Z) (τ : ι → ι) (hφ : ∀ i, φ (e i) = e (τ i))
    (ι' : P →ₗ[R] P) (Φ : Z →ₗ[R] P) (hmatch : ∀ x, Φ (φ x) = ι' (Φ x))
    (π : P →ₗ[R] P) (d : ℕ) (hd : Odd d)
    (hpar : ∀ p, π (ι' p) = ((-1 : R) ^ d) • π p)
    (htwo : ∀ p : P, p + p = 0 → p = 0) (i : ι) :
    π (Φ (e i)) ≠ 0 ↔ π (Φ (e i)) ≠ π (Φ (e (τ i))) := by
  have hs := component_swap_of_intertwines_of_parity φ τ hφ ι' Φ hmatch π d hpar i
  rw [hd.neg_one_pow, neg_one_smul] at hs
  rw [hs]
  constructor
  · intro h heq
    apply h
    apply htwo
    nth_rewrite 2 [heq]
    exact add_neg_cancel _
  · intro h h0
    apply h
    rw [h0, neg_zero]

end Transfer

/-! ## The statement -/

section Statement

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.HashBlock QOU.SchurWeyl.UniformSplitting

variable {R : Type*} [CommRing R] {q : Rˣ} {m : ℕ}

theorem orthIdem_centreIdem (h : QIntUnits q (m + 1)) : OrthIdem (centreIdem h) where
  idem lam := Subtype.ext (blockIdem_mul_self h lam)
  orth _ _ hne := Subtype.ext (blockIdem_mul_of_ne h hne)

theorem sum_centreIdem (h : QIntUnits q (m + 1)) : ∑ lam, centreIdem h lam = 1 :=
  Subtype.ext (by simpa [centreIdem] using sum_blockIdem h)

theorem centreIdem_ne_zero [Nontrivial R] (h : QIntUnits q (m + 1)) (lam : Nat.Partition (m + 1)) :
    centreIdem h lam ≠ 0 := by
  rw [← blockBasis_apply]; exact (blockBasis h).ne_zero lam

/-- Each `F^δ_k` is an ideal of the centre. -/
theorem mul_mem_F_left (h : QIntUnits q (m + 1)) (δ : Nat.Partition (m + 1) → ℕ) {k : ℕ}
    (z : Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)) {x}
    (hx : x ∈ F R (centreIdem h) δ k) : z * x ∈ F R (centreIdem h) δ k := by
  have hz : z ∈ F R (centreIdem h) δ (max k (Finset.univ.sup δ)) := by
    rw [← (blockBasis h).sum_repr z]
    refine Submodule.sum_mem _ fun lam _ => Submodule.smul_mem _ _ ?_
    rw [blockBasis_apply]
    exact gen_mem_F ((Finset.le_sup (Finset.mem_univ lam)).trans (le_max_right _ _))
  have := mul_mem_F (orthIdem_centreIdem h) hz hx
  rwa [min_eq_right (le_max_left _ _)] at this

/-- **The cell-depth filtration of the centre of `H_n(q)`**, `n = m + 1`, over a commutative ring `R`
in which `q` and `1 + q² + ⋯ + q^{2(k-1)}`, `1 ≤ k ≤ n`, are invertible.  `e_λ = centreIdem h λ` is the
element acting as `1` on the block `λ` and as `0` on the others, `# = hashCentre q m`, and
`F δ k = span {e_λ | δ λ ≤ k}`. -/
theorem cellular_depth_filtration [Nontrivial R] (h : QIntUnits q (m + 1)) :
    let Z := Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)
    let e : Nat.Partition (m + 1) → Z := centreIdem h
    let φ : Z →ₐ[R] Z := hashCentre q m
    let a : Nat.Partition (m + 1) → ℕ := fun lam => aDepth (partitionShape lam)
    let n : Nat.Partition (m + 1) → ℕ := fun lam => nStat (partitionShape lam)
    -- the idempotents, the involution and the two statistics
    ((∀ lam mu, rep h (partitionShape mu) (e lam : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)
          = if mu = lam then 1 else 0) ∧
      (∃ b : Module.Basis (Nat.Partition (m + 1)) R Z, ∀ lam, b lam = e lam) ∧
      ((∀ r : R, r * r = r → r = 0 ∨ r = 1) → ∀ lam, ∀ x : Z, x * x = x → x * e lam = x →
        x = 0 ∨ x = e lam) ∧
      (∀ i, hash q m (Hecke.σ R _ _ m i) = -Hecke.σInv R _ _ m i) ∧
      (∀ x : Z, ((φ x : Z) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) = hash q m x) ∧
      (∀ lam, φ (e lam) = e (conj lam)) ∧
      (∀ lam, a lam = (lam.parts.map fun p => p.choose 2).sum) ∧
      (∀ lam, n lam = ∑ i ∈ Finset.range ((partitionShape lam).colLen 0),
          i * (partitionShape lam).rowLen i) ∧
      ∀ lam, a (conj lam) = n lam) ∧
    -- 1. a filtration by ideals
    (∀ δ : Nat.Partition (m + 1) → ℕ, Monotone (F R e δ) ∧
      (∀ j k x y, x ∈ F R e δ j → y ∈ F R e δ k → x * y ∈ F R e δ (min j k)) ∧
      (∀ k z x, x ∈ F R e δ k → z * x ∈ F R e δ k) ∧
      ∀ k, 1 ∈ F R e δ k ↔ ∀ lam, δ lam ≤ k) ∧
    -- 2. transport by `#`
    ((∀ δ k, (F R e δ k).map φ.toLinearMap = F R e (δ ∘ conj) k) ∧
      (∀ k, (F R e a k).map φ.toLinearMap = F R e n k) ∧
      F R e a 0 = Submodule.span R {e (ones (m + 1))} ∧
      (F R e a 0).map φ.toLinearMap = Submodule.span R {e (Nat.Partition.indiscrete (m + 1))} ∧
      (1 ≤ m → ¬ ∀ k, (F R e a k).map φ.toLinearMap = F R e a k) ∧
      (∀ δ, (∀ k, (F R e δ k).map φ.toLinearMap = F R e δ k) ↔ ∀ lam, δ (conj lam) = δ lam) ∧
      (∀ lam, a (conj lam) + a (conj (conj lam)) = a lam + a (conj lam)) ∧
      ∀ lam : Nat.Partition (m + 1), (partitionShape (conj lam)).rowLen 0 + (partitionShape (conj lam)).colLen 0 - 1
        = (partitionShape lam).rowLen 0 + (partitionShape lam).colLen 0 - 1) ∧
    -- 3. eigenvectors
    ((∀ lam, φ (e lam) = e lam ↔ conj lam = lam) ∧
      (∀ lam, φ (e lam + e (conj lam)) = e lam + e (conj lam)) ∧
      (∀ lam, φ (e lam - e (conj lam)) = -(e lam - e (conj lam))) ∧
      (IsUnit (2 : R) → ∀ x, (∃ p m : Z, φ p = p ∧ φ m = -m ∧ x = p + m) ∧
        ∀ p m p' m' : Z, φ p = p → φ m = -m → φ p' = p' → φ m' = -m' →
          p + m = p' + m' → p = p' ∧ m = m') ∧
      (∃ r, 2 * r = Fintype.card (Nat.Partition (m + 1))
            + Fintype.card {lam : Nat.Partition (m + 1) // conj lam = lam} ∧
        Nonempty (LinearMap.eqLocus φ.toLinearMap LinearMap.id ≃ₗ[R] (Fin r → R))) ∧
      ((∀ r : R, r + r = 0 → r = 0) →
        ∃ r, 2 * r + Fintype.card {lam : Nat.Partition (m + 1) // conj lam = lam}
            = Fintype.card (Nat.Partition (m + 1)) ∧
          Nonempty (LinearMap.eqLocus φ.toLinearMap (-LinearMap.id) ≃ₗ[R] (Fin r → R)))) ∧
    -- 4. conditional parity transfer
    (∀ {P : Type*} [AddCommGroup P] [Module R P] (ι : P →ₗ[R] P) (Φ : Z →ₗ[R] P)
        (π : ℕ → P →ₗ[R] P),
      (∀ p : P, p + p = 0 → p = 0) → (∀ x, Φ (φ x) = ι (Φ x)) →
      (∀ d p, π d (ι p) = ((-1 : R) ^ d) • π d p) →
      (∀ d lam, Odd d → conj lam = lam → π d (Φ (e lam)) = 0) ∧
      (∀ d lam, π d (Φ (e (conj lam))) = ((-1 : R) ^ d) • π d (Φ (e lam))) ∧
      ∀ d lam, Odd d →
        (π d (Φ (e lam)) ≠ 0 ↔ π d (Φ (e lam)) ≠ π d (Φ (e (conj lam))))) := by
  intro Z e φ a n
  have he : OrthIdem e := orthIdem_centreIdem h
  have hne : ∀ lam, e lam ≠ 0 := centreIdem_ne_zero h
  have hφ : ∀ lam, φ (e lam) = e (conj lam) := hashCentre_centreIdem h
  have hcc : ∀ lam : Nat.Partition (m + 1), conj (conj lam) = lam := conj_conj
  have han : ∀ lam, a (conj lam) = n lam := fun lam => by
    show aDepth _ = nStat _
    rw [shape_conj, aDepth_transpose]
  have hφφ : ∀ x, φ (φ x) = x := fun x => Subtype.ext (hash_hash q m x)
  have h0 : F R e a 0 = Submodule.span R {e (ones (m + 1))} := by
    have : {lam | a lam ≤ 0} = {ones (m + 1)} := by
      ext lam
      rw [Set.mem_setOf_eq, Nat.le_zero, Set.mem_singleton_iff]
      exact aDepth_eq_zero_iff lam
    rw [F, this, Set.image_singleton]
  have hmap0 : (F R e a 0).map φ.toLinearMap
      = Submodule.span R {e (Nat.Partition.indiscrete (m + 1))} := by
    rw [h0, Submodule.map_span, Set.image_singleton]
    show Submodule.span R {φ (e _)} = _
    rw [hφ, conj_ones]
  refine ⟨⟨fun lam mu => rep_blockIdem h lam mu, ⟨blockBasis h, blockBasis_apply h⟩,
      fun hR => he.primitive (blockBasis h) (blockBasis_apply h) hR, hash_σ q m,
      fun _ => rfl, hφ, fun lam => aDepth_partitionShape lam, fun lam => nStat_eq_sum _, han⟩,
    fun δ => ⟨F_mono, fun j k x y hx hy => mul_mem_F he hx hy,
      fun k z x hx => mul_mem_F_left h δ z hx, one_mem_F_iff he (sum_centreIdem h) hne⟩,
    ⟨fun δ k => map_F_eq φ conj hcc hφ k, fun k => ?_, h0, hmap0, fun hm hst => ?_,
      fun δ => map_F_stable_iff he hne φ conj hcc hφ, fun lam => by rw [hcc, add_comm],
      fun lam => ?_⟩,
    ⟨map_gen_eq_self_iff he hne φ conj hφ, map_gen_add φ conj hcc hφ, map_gen_sub φ conj hcc hφ,
      fun h2 => ?_, ?_⟩, ?_⟩
  · rw [map_F_eq φ conj hcc hφ, show a ∘ conj = n from funext han]
  · have h1 := (map_F_stable_iff he hne φ conj hcc hφ).1 hst (ones (m + 1))
    rw [show a (ones (m + 1)) = 0 from (aDepth_eq_zero_iff _).2 rfl, conj_ones] at h1
    have h2 := (aDepth_eq_zero_iff _).1 h1
    have h3 := congrArg (fun p => Multiset.card (Nat.Partition.parts p)) h2
    try dsimp only at h3
    rw [Nat.Partition.indiscrete_parts (Nat.succ_ne_zero m)] at h3
    simp [ones] at h3
    omega
  · rw [← maxHookDepth_eq, ← maxHookDepth_eq, shape_conj, maxHookDepth_transpose]
  · haveI := h2.invertible
    exact hash_eigen_decomposition φ hφφ
  · exact eigen_ranks (blockBasis h) φ.toLinearMap conj hcc
      fun lam => by rw [blockBasis_apply, blockBasis_apply]; exact hφ lam
  · intro P _ _ ι Φ π htwo hmatch hpar
    exact ⟨fun d lam hd hl => odd_component_eq_zero_of_intertwines_of_parity φ conj hφ ι Φ hmatch
        (π d) d hd (hpar d) htwo hl,
      fun d lam => component_swap_of_intertwines_of_parity φ conj hφ ι Φ hmatch (π d) d (hpar d) lam,
      fun d lam hd => odd_component_ne_zero_iff_of_intertwines_of_parity φ conj hφ ι Φ hmatch (π d) d
        hd (hpar d) htwo lam⟩

end Statement

end QOU.MassCore.CellularDepth

