import MathlibExt.TetrahedronIndex.Holonomic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.Abel

/-!
# The module of tetrahedron indices

`R` is any commutative ring, `t = q^{1/2}`, and series in `t` have finitely many negative powers.
`qLaurent R` is the ring `R((q))` and `qPower R` the ring `R[[q]]`, inside `R((t))`.

A *tetrahedron index* is a solution `f : ℤ → ℤ → R((t))` of the two recursions with
`f(m,e) ∈ q^{em/2} R((q))`. These functions form the `R((q))`-module `indices R`. The ones with no
negative powers of `q` form the `R[[q]]`-module `positiveIndices R`.

* `valuesEquiv`: `f ↦ (f(0,0), f(0,1))` is an isomorphism of `indices R` with `R((q))²`.
* `eq_zero_of_positive`: a `q`-positive index with `f(0,0) = 0` is zero. If `f(0,1) = B`, then
  `f(0,-i-1)` starts with `±B` moved down by `i(i+1)/2` powers of `q`. For large `i` the lowest
  coefficient of `B` lies in a negative degree, so it vanishes.
* `positiveEquiv`: if some `q`-positive index has a unit of `R[[q]]` as its value at `(0,0)`, then
  `f ↦ f(0,0)` is an isomorphism of `positiveIndices R` with `R[[q]]`.

-- Ref: [garoufalidis2012] Garoufalidis, arXiv 1208.1663, Definition 3.1, Theorem 3.2, Section 4.3.
-/

namespace TetrahedronIndex

open HahnSeries

variable (R : Type*) [CommRing R]

/-- The unit `t = q^{1/2}` of `R((t))`. -/
noncomputable def tUnit : (HahnSeries ℤ R)ˣ where
  val := single 1 1
  inv := single (-1) 1
  val_inv := by rw [single_mul_single]; simp
  inv_val := by rw [single_mul_single]; simp

theorem pw_tUnit (k : ℤ) : pw (tUnit R) k = single k (1 : R) := by
  have h1 : pw (tUnit R) 1 = single 1 (1 : R) := by simp [pw, tUnit]
  have h1' : pw (tUnit R) (-1) = single (-1) (1 : R) := by simp [pw, tUnit]
  induction k using Int.induction_on with
  | zero => simp [pw_zero]
  | succ i ih => rw [pw_add, ih, h1, single_mul_single, one_mul]
  | pred i ih => rw [sub_eq_add_neg, pw_add, ih, h1', single_mul_single, one_mul]

variable {R} in
theorem coeff_pw_mul (j k : ℤ) (x : HahnSeries ℤ R) :
    (pw (tUnit R) j * x).coeff k = x.coeff (k - j) := by
  have := coeff_single_mul_add (r := (1 : R)) (x := x) (a := k - j) (b := j)
  rw [sub_add_cancel, one_mul] at this
  rw [pw_tUnit, this]

/-- The substitution `q ↦ t²`, from `R((q))` to `R((t))`. -/
noncomputable def subst : HahnSeries ℤ R →+* HahnSeries ℤ R :=
  embDomainRingHom (AddMonoidHom.mulLeft (2 : ℤ)) (fun a b h => by simpa using h)
    (fun a b => by simp)

theorem subst_coeff_two_mul (x : HahnSeries ℤ R) (k : ℤ) :
    (subst R x).coeff (2 * k) = x.coeff k :=
  embDomain_coeff (f := ⟨⟨(AddMonoidHom.mulLeft (2 : ℤ)), fun a b h => by simpa using h⟩,
    fun {a b} => by simp⟩) (a := k)

theorem subst_coeff_odd (x : HahnSeries ℤ R) {k : ℤ} (hk : ¬ Even k) :
    (subst R x).coeff k = 0 := by
  refine embDomain_notin_range (f := ⟨⟨(AddMonoidHom.mulLeft (2 : ℤ)), fun a b h => by simpa using h⟩,
    fun {a b} => by simp⟩) ?_
  rintro ⟨n, hn⟩
  exact hk ⟨n, by rw [← hn]; simp [two_mul]⟩

/-- `R((q))` inside `R((t))`. -/
noncomputable def qLaurent : Subring (HahnSeries ℤ R) := (subst R).range

/-- `R[[q]]` inside `R((t))`. -/
noncomputable def qPower : Subring (HahnSeries ℤ R) := ((subst R).comp (ofPowerSeries ℤ R)).range

variable {R}

theorem mem_qLaurent {y : HahnSeries ℤ R} :
    y ∈ qLaurent R ↔ ∀ k, ¬ Even k → y.coeff k = 0 := by
  constructor
  · rintro ⟨x, rfl⟩ k hk
    exact subst_coeff_odd R x hk
  · intro h
    obtain ⟨B, hB⟩ : ∃ B : ℤ, ∀ k, y.coeff k ≠ 0 → B ≤ k := ⟨y.order, fun k hk => order_le_of_coeff_ne_zero hk⟩
    refine ⟨ofSuppBddBelow (fun k => y.coeff (2 * k)) ⟨-|B|, fun k hk => ?_⟩, ?_⟩
    · have := hB _ hk
      rcases abs_cases B with h | h <;> omega
    · ext k
      by_cases hk : Even k
      · obtain ⟨j, hj⟩ := hk
        rw [show k = 2 * j by omega, subst_coeff_two_mul]; rfl
      · rw [subst_coeff_odd R _ hk, h k hk]

theorem mem_qPower {y : HahnSeries ℤ R} :
    y ∈ qPower R ↔ y ∈ qLaurent R ∧ ∀ k < 0, y.coeff k = 0 := by
  have neg : ∀ (p : PowerSeries R) (k : ℤ), k < 0 → (ofPowerSeries ℤ R p).coeff k = 0 :=
    fun p k hk => by
      rw [ofPowerSeries_apply, embDomain_notin_range]
      rintro ⟨n, hn⟩
      simp at hn; omega
  constructor
  · rintro ⟨p, rfl⟩
    refine ⟨⟨_, rfl⟩, fun k hk => ?_⟩
    by_cases h : Even k
    · obtain ⟨j, hj⟩ := h
      rw [show k = 2 * j by omega, RingHom.comp_apply, subst_coeff_two_mul]
      exact neg p j (by omega)
    · exact subst_coeff_odd R _ h
  · rintro ⟨h, h0⟩
    refine ⟨PowerSeries.mk fun n => y.coeff (2 * n), ?_⟩
    ext k
    by_cases hk : Even k
    · obtain ⟨j, hj⟩ := hk
      rw [show k = 2 * j by omega, RingHom.comp_apply, subst_coeff_two_mul]
      rcases lt_or_ge j 0 with h' | h'
      · rw [neg _ _ h', h0 _ (by omega)]
      · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le h'
        rw [ofPowerSeries_apply_coeff, PowerSeries.coeff_mk]
    · rw [RingHom.comp_apply, subst_coeff_odd R _ hk, mem_qLaurent.1 h k hk]

theorem qPower_le : qPower R ≤ qLaurent R := fun _ h => (mem_qPower.1 h).1

theorem pw_even_mem (k : ℤ) : pw (tUnit R) (2 * k) ∈ qLaurent R := by
  rw [mem_qLaurent]
  intro j hj
  rw [pw_tUnit, coeff_single_of_ne]
  rintro rfl
  exact hj (even_two_mul k)

/-! ### Parity along the recursion -/

/-- The parity condition on the state `(m, e, f(m,e), f(m,e+1))`. -/
def ParityAt (m e : ℤ) (y : ℤ × ℤ × HahnSeries ℤ R × HahnSeries ℤ R) : Prop :=
  (y.1 = m ∧ y.2.1 = e) ∧ pw (tUnit R) (-(e * m)) * y.2.2.1 ∈ qLaurent R ∧
    pw (tUnit R) (-((e + 1) * m)) * y.2.2.2 ∈ qLaurent R

/-- A combination of two elements of `R((q))` with coefficients that are even powers of `t`. -/
theorem even_comb {x a b : HahnSeries ℤ R} (ha : a ∈ qLaurent R) (hb : b ∈ qLaurent R)
    (r s : HahnSeries ℤ R) (hr : r ∈ qLaurent R) (hs : s ∈ qLaurent R) (hx : x = r * a + s * b) :
    x ∈ qLaurent R := by
  rw [hx]; exact add_mem (mul_mem hr ha) (mul_mem hs hb)

theorem state_parity {A B : HahnSeries ℤ R} (hA : A ∈ qLaurent R) (hB : B ∈ qLaurent R) (m e : ℤ) :
    ParityAt m e (state (tUnit R) A B m e) := by
  have E := pw_even_mem (R := R)
  have P := pw_add (tUnit R)
  refine state_induction (tUnit R) ParityAt ⟨⟨rfl, rfl⟩, by simpa [pw_zero], by simpa [pw_zero]⟩
    ?_ ?_ ?_ ?_ m e
  · rintro m e ⟨m', e', a, b⟩ ⟨⟨rfl, rfl⟩, ha, hb⟩
    dsimp only at ha hb
    refine ⟨⟨rfl, rfl⟩, even_comb ha hb (pw _ (2 * -e')) (-pw _ (2 * -e')) (E _) (neg_mem (E _)) ?_,
      even_comb ha hb (pw _ (2 * -(e' + 1 + m'))) (1 - pw _ (2 * -(e' + 1 + m'))) (E _)
        (sub_mem (one_mem _) (E _)) ?_⟩
    · simp only [stepM, Equiv.coe_fn_mk, mul_sub, neg_mul, ← mul_assoc, ← P]
      ring_nf
    · simp only [stepM, Equiv.coe_fn_mk, mul_sub, mul_add, sub_mul, one_mul, ← mul_assoc, ← P]
      ring_nf
  · rintro m e ⟨m', e', a, b⟩ ⟨⟨rfl, rfl⟩, ha, hb⟩
    dsimp only at ha hb
    refine ⟨⟨rfl, rfl⟩, even_comb ha hb (pw _ (2 * e') - pw _ (2 * -m')) 1
      (sub_mem (E _) (E _)) (one_mem _) ?_,
      even_comb ha hb (-pw _ (2 * -m')) 1 (neg_mem (E _)) (one_mem _) ?_⟩
    · simp only [stepM, cf, Equiv.coe_fn_symm_mk, mul_sub, mul_add, sub_mul, one_mul, ← mul_assoc, ← P]
      ring_nf
    · simp only [stepM, Equiv.coe_fn_symm_mk, mul_sub, neg_mul, one_mul, ← mul_assoc, ← P]
      ring_nf
  · rintro m e ⟨m', e', a, b⟩ ⟨⟨rfl, rfl⟩, ha, hb⟩
    dsimp only at ha hb
    refine ⟨⟨rfl, rfl⟩, hb, even_comb ha hb (-pw _ (2 * -m'))
      (-(pw _ (2 * (e' + 1)) - pw _ (2 * -m') - 1)) (neg_mem (E _))
      (neg_mem (sub_mem (sub_mem (E _) (E _)) (one_mem _))) ?_⟩
    simp only [stepE, cf, Equiv.coe_fn_mk, mul_sub, mul_neg, neg_mul, sub_mul, one_mul, ← mul_assoc, ← P]
    ring_nf
  · rintro m e ⟨m', e', a, b⟩ ⟨⟨rfl, rfl⟩, ha, hb⟩
    dsimp only at ha hb
    refine ⟨⟨rfl, rfl⟩, even_comb ha hb (-(pw _ (2 * (e' + m')) - 1 - pw _ (2 * m')))
      (-pw _ (2 * m')) (neg_mem (sub_mem (sub_mem (E _) (one_mem _)) (E _))) (neg_mem (E _)) ?_, ?_⟩
    · simp only [stepE, cf, Equiv.coe_fn_symm_mk, mul_sub, mul_neg, neg_mul, sub_mul, one_mul,
        ← mul_assoc, ← P]
      ring_nf
    · rw [sub_add_cancel]; exact ha

/-! ### The modules, and part (a) -/

variable (R)

/-- **Tetrahedron indices**: solutions `f` of the two recursions with
`f(m,e) ∈ q^{em/2} R((q))` for all `m` and `e`. -/
noncomputable def indices : Submodule (qLaurent R) (ℤ → ℤ → HahnSeries ℤ R) where
  carrier := {f | IsSolution (tUnit R) f ∧ ∀ m e, pw (tUnit R) (-(e * m)) * f m e ∈ qLaurent R}
  add_mem' {f g} hf hg := by
    refine ⟨⟨fun m e => ?_, fun m e => ?_⟩, fun m e => ?_⟩
    · simp only [Pi.add_apply]; linear_combination hf.1.rec1 m e + hg.1.rec1 m e
    · simp only [Pi.add_apply]; linear_combination hf.1.rec2 m e + hg.1.rec2 m e
    · rw [Pi.add_apply, Pi.add_apply, mul_add]; exact add_mem (hf.2 m e) (hg.2 m e)
  zero_mem' := ⟨⟨fun m e => by simp, fun m e => by simp⟩, fun m e => by simp⟩
  smul_mem' r f hf := by
    refine ⟨⟨fun m e => ?_, fun m e => ?_⟩, fun m e => ?_⟩
    · simp only [Pi.smul_apply, Subring.smul_def, smul_eq_mul]
      linear_combination (r : HahnSeries ℤ R) * hf.1.rec1 m e
    · simp only [Pi.smul_apply, Subring.smul_def, smul_eq_mul]
      linear_combination (r : HahnSeries ℤ R) * hf.1.rec2 m e
    · rw [Pi.smul_apply, Pi.smul_apply, Subring.smul_def, smul_eq_mul, mul_left_comm]
      exact mul_mem r.2 (hf.2 m e)

/-- **`q`-positive tetrahedron indices**: no value has a negative power of `q`. -/
noncomputable def positiveIndices : Submodule (qPower R) (ℤ → ℤ → HahnSeries ℤ R) where
  carrier := {f | f ∈ indices R ∧ ∀ m e, ∀ k < 0, (f m e).coeff k = 0}
  add_mem' {f g} hf hg := ⟨add_mem hf.1 hg.1, fun m e k hk => by
    rw [Pi.add_apply, Pi.add_apply, coeff_add, hf.2 m e k hk, hg.2 m e k hk, add_zero]⟩
  zero_mem' := ⟨zero_mem _, fun m e k _ => rfl⟩
  smul_mem' r f hf := ⟨(indices R).smul_mem ⟨r, qPower_le r.2⟩ hf.1, fun m e k hk => by
    rw [Pi.smul_apply, Pi.smul_apply, Subring.smul_def, smul_eq_mul, coeff_mul]
    refine Finset.sum_eq_zero fun p hp => ?_
    have hp' := (Finset.mem_addAntidiagonal.1 hp).2.2
    rcases lt_or_ge p.1 0 with h | h
    · rw [(mem_qPower.1 r.2).2 _ h, zero_mul]
    · rw [hf.2 m e _ (by omega), mul_zero]⟩

variable {R}

theorem indices_zero_zero {f : ℤ → ℤ → HahnSeries ℤ R} (hf : f ∈ indices R) :
    f 0 0 ∈ qLaurent R := by simpa [pw_zero] using hf.2 0 0

theorem indices_zero_one {f : ℤ → ℤ → HahnSeries ℤ R} (hf : f ∈ indices R) :
    f 0 1 ∈ qLaurent R := by simpa [pw_zero] using hf.2 0 1

theorem solve_mem {A B : HahnSeries ℤ R} (hA : A ∈ qLaurent R) (hB : B ∈ qLaurent R) :
    solve (tUnit R) A B ∈ indices R :=
  ⟨solve_isSolution _ A B, fun m e => (state_parity hA hB m e).2.1⟩

variable (R)

/-- **The `R((q))`-module of tetrahedron indices is `R((q))²`**, by the values at `(0,0)` and
`(0,1)`. -/
noncomputable def valuesEquiv : indices R ≃ₗ[qLaurent R] (qLaurent R × qLaurent R) :=
  LinearEquiv.ofBijective
    { toFun := fun f => (⟨f.1 0 0, indices_zero_zero f.2⟩, ⟨f.1 0 1, indices_zero_one f.2⟩)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
    ⟨fun f g h => Subtype.ext (funext fun m => funext fun e => f.2.1.ext g.2.1
        (congrArg (fun p => (p.1 : HahnSeries ℤ R)) h)
        (congrArg (fun p => (p.2 : HahnSeries ℤ R)) h) m e),
      fun p => ⟨⟨solve (tUnit R) p.1 p.2, solve_mem p.1.2 p.2.2⟩, Prod.ext (Subtype.ext (solve_zero_zero (tUnit R) p.1 p.2))
        (Subtype.ext (solve_zero_one (tUnit R) p.1 p.2))⟩⟩

theorem indices_free : Module.Free (qLaurent R) (indices R) :=
  Module.Free.of_equiv (valuesEquiv R).symm

theorem indices_finrank [Nontrivial R] : Module.finrank (qLaurent R) (indices R) = 2 := by
  rw [(valuesEquiv R).finrank_eq, Module.finrank_prod, Module.finrank_self]

variable {R}

/-! ### Part (b) -/

/-- If the coefficients of `f(0,1)` below `t^n` vanish and `f(0,0) = 0`, then `f(0,-i-1)` starts
with `±f(0,1)`, moved down by `i(i+1)` powers of `t`. -/
theorem coeff_column {f : ℤ → ℤ → HahnSeries ℤ R} (hf : IsSolution (tUnit R) f) (h0 : f 0 0 = 0)
    {n : ℤ} (hn : ∀ k < n, (f 0 1).coeff k = 0) (i : ℕ) :
    (∀ k, k + i * (i + 1) ≤ n →
      (f 0 (-(i + 1))).coeff k = (-1) ^ (i + 1) * (f 0 1).coeff (k + i * (i + 1))) ∧
    ∀ k, k + i * (i + 1) ≤ n → (f 0 (-i)).coeff k = 0 := by
  have rec3 : ∀ e : ℤ, f 0 (e - 1) = f 0 e + f 0 e - pw (tUnit R) (2 * e) * f 0 e - f 0 (e + 1) :=
    fun e => by
      have := hf.threeTerm_e 0 e
      rw [neg_zero, pw_zero, add_zero] at this
      linear_combination this
  induction i with
  | zero =>
    refine ⟨fun k _ => ?_, fun k _ => by simp [h0]⟩
    have := rec3 0
    rw [mul_zero, pw_zero, h0, zero_sub, zero_add] at this
    simp [this]
  | succ i ih =>
    have key : ∀ k, k + (i + 1) * (i + 1 + 1) ≤ n →
        (f 0 (-((i : ℤ) + 1))).coeff k = 0 := fun k hk => by
      have h2 : k + i * (i + 1) < n := by nlinarith
      rw [ih.1 k h2.le, hn _ h2, mul_zero]
    refine ⟨fun k hk => ?_, fun k hk => ?_⟩
    · push_cast at hk ⊢
      have e1 : k - 2 * -((i : ℤ) + 1) + i * (i + 1) = k + (i + 1) * (i + 1 + 1) := by ring
      have := congrArg (fun x => x.coeff k) (rec3 (-((i : ℤ) + 1)))
      simp only [coeff_sub, coeff_add, coeff_pw_mul, key k hk] at this
      rw [ih.1 _ (by rw [e1]; exact hk), e1, show -((i : ℤ) + 1) + 1 = -i by ring,
        ih.2 k (by nlinarith)] at this
      rw [show -((i : ℤ) + 1 + 1) = -((i : ℤ) + 1) - 1 by ring, this]
      ring
    · push_cast at hk ⊢
      exact key k hk

/-- **A `q`-positive tetrahedron index is determined by its value at `(0,0)`.** -/
theorem eq_zero_of_positive {f : ℤ → ℤ → HahnSeries ℤ R} (hf : f ∈ positiveIndices R)
    (h0 : f 0 0 = 0) : f = 0 := by
  have hB : ∀ n : ℕ, ∀ k < (n : ℤ), (f 0 1).coeff k = 0 := by
    intro n
    induction n with
    | zero => exact fun k hk => hf.2 0 1 k (by simpa using hk)
    | succ n ih =>
      intro k hk
      rcases lt_or_ge k n with h | h
      · exact ih k h
      · obtain rfl : k = n := by push_cast at hk; omega
        have := (coeff_column hf.1.1 h0 ih (n + 1)).1 (n - ((n + 1 : ℕ) : ℤ) * ((n + 1 : ℕ) + 1))
          (by linarith)
        rw [hf.2 _ _ _ (by push_cast; nlinarith), sub_add_cancel] at this
        rcases neg_one_pow_eq_or R (n + 1 + 1) with h' | h' <;> rw [h'] at this
        · simpa using this.symm
        · simpa using this.symm
  have h1 : f 0 1 = 0 := by
    ext k
    exact hB (k.toNat + 1) k (by push_cast; omega)
  exact funext fun m => funext fun e => solution_unique hf.1.1 h0 h1 m e

theorem positive_zero_zero {f : ℤ → ℤ → HahnSeries ℤ R} (hf : f ∈ positiveIndices R) :
    f 0 0 ∈ qPower R := mem_qPower.2 ⟨indices_zero_zero hf.1, hf.2 0 0⟩

/-- **The `R[[q]]`-module of `q`-positive tetrahedron indices is `R[[q]]`**, by the value at
`(0,0)`, as soon as one of them has a unit of `R[[q]]` there. -/
noncomputable def positiveEquiv {I : ℤ → ℤ → HahnSeries ℤ R} (hI : I ∈ positiveIndices R)
    (hu : IsUnit (⟨I 0 0, positive_zero_zero hI⟩ : qPower R)) :
    positiveIndices R ≃ₗ[qPower R] qPower R :=
  LinearEquiv.ofBijective
    { toFun := fun f => ⟨f.1 0 0, positive_zero_zero f.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
    ⟨(injective_iff_map_eq_zero _).2 fun f h =>
        Subtype.ext (eq_zero_of_positive f.2 (congrArg Subtype.val h)),
      fun a => ⟨⟨(a * ↑hu.unit⁻¹) • I, (positiveIndices R).smul_mem _ hI⟩, by
        have : (a * ↑hu.unit⁻¹) * (⟨I 0 0, positive_zero_zero hI⟩ : qPower R) = a := by
          rw [mul_assoc, IsUnit.val_inv_mul, mul_one]
        exact this⟩⟩

/-- A series of `R[[q]]` with constant term `1` is a unit of `R[[q]]`. -/
theorem isUnit_qPower {a : qPower R} (h : (a : HahnSeries ℤ R).coeff 0 = 1) : IsUnit a := by
  obtain ⟨_, p, rfl⟩ := a
  have hp : PowerSeries.constantCoeff p = 1 := by
    have h' : ((subst R) (ofPowerSeries ℤ R p)).coeff (2 * 0) = 1 := h
    rw [subst_coeff_two_mul] at h'
    simpa using (ofPowerSeries_apply_coeff (Γ := ℤ) p 0).symm.trans (by simpa using h')
  have hu : IsUnit p := PowerSeries.isUnit_iff_constantCoeff.2 (hp ▸ isUnit_one)
  exact hu.map ((subst R).comp (ofPowerSeries ℤ R)).rangeRestrict

end TetrahedronIndex
