import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.PowerBasis
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The loop extension of the vacuum ring, without dividing by two

Let `R` be a commutative ring (the vacuum ring `End(𝟙)`) and `d : R` the value
of a loop. The loop quadratic `q² + d q + 1 = 0` is monic, so

`S = R[X] / (X² + d X + 1)`

is a free `R`-module with basis `{1, q}` over **every** commutative ring
(`basis`). In it:

* `q` is a unit with inverse `qInv = −q − d` (`q_mul_qInv`);
* `q ↦ qInv` extends to an `R`-algebra involution `σ` (`mirror`,
  `mirror_mirror`), the mirror of `q ↔ q⁻¹`;
* `h := q − qInv = 2 q + d` satisfies `h² = d² − 4` (`h_sq`) and is
  mirror-odd, `σ h = −h` (`mirror_h`).

Nothing divides by `2`. Adjoining `h` instead, with `h² = d² − 4`, gives the
same ring only when `2` is invertible: `q` lies in the `R`-span of `1` and `h`
exactly when `2` has an inverse in `R` (`q_mem_span_one_h_iff`). Over `ℤ[d]`
the span of `1, h` has index `2` in `S`.

`QOU.Core.Braid.eigenpair_root` is the same ring written with `t = −d`.

`prop:loop-parameter-lift` (`QOU.PreTranscription.T2LoopParameterLift.loop_parameter_lift`) already
derives `q⁻¹ = −(q + d)` and `(2q + d)² = d² − 4` for a root `q` that is given
inside a ring `S`. This file adds what that statement assumes: the ring exists
over any `R`, it is free of rank `2`, it carries the mirror involution, and
`span{1, h}` has index `2` unless `2` is a unit.

`h = (q + 1)·ħ_q` exactly, with `ħ_q = 1 − q⁻¹`, and the mirror rescales
`ħ_q` by `−q` (`h_eq_succ_mul_hbar`, `mirror_hbar_eq`). When `d² − 4 = r²` and
`2r` is a unit, `e = (r + h)/(2r)` is an idempotent swapped with `1 − e` by the
mirror (`splitIdem_sq`, `mirror_splitIdem`); this is the only place a division
by `2` appears, and it is a hypothesis.

The Hecke-side facts are already in the corpus and are not repeated here:
`σ` has eigenvalues `q` and `−q⁻¹`
(`QOU.PreTranscription.T2HeckeEigenvalues.character_eigenvalue`), and
`σ ↦ σ⁻¹` carries the relation at `(q, q⁻¹)` to the relation at `(q⁻¹, q)`
(`QOU.Core.NamedChoiceWave2Closures.n32_mirror_hecke_bar_isomorphism_and_n34_minimal_twelve`).
That inversion is the mirror; it does not swap `σ`'s two eigenvalues.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.Core.VacuumLoopExtension

open Polynomial

variable {R : Type*} [CommRing R] (d : R)

/-- The loop polynomial `X² + d X + 1`. -/
noncomputable def loopPoly : R[X] := X ^ 2 + C d * X + 1

theorem loopPoly_monic : (loopPoly d).Monic := by
  unfold loopPoly; monicity!

theorem loopPoly_natDegree [Nontrivial R] : (loopPoly d).natDegree = 2 := by
  unfold loopPoly
  rw [add_assoc, natDegree_add_eq_left_of_degree_lt]
  · simp
  · refine lt_of_le_of_lt (degree_add_le _ _) (max_lt ?_ ?_)
    · exact lt_of_le_of_lt (degree_C_mul_X_le d) (by simp)
    · exact lt_of_le_of_lt degree_one_le (by simp)

/-- The loop extension `S = R[X] / (X² + d X + 1)`. -/
abbrev Ext := AdjoinRoot (loopPoly d)

/-- The root `q`. -/
noncomputable def q : Ext d := AdjoinRoot.root (loopPoly d)

/-- The inverse of `q`, written without division: `−q − d`. -/
noncomputable def qInv : Ext d := -q d - AdjoinRoot.of (loopPoly d) d

theorem q_sq : q d ^ 2 + AdjoinRoot.of (loopPoly d) d * q d + 1 = 0 := by
  have h := AdjoinRoot.eval₂_root (loopPoly d)
  simpa [loopPoly, q, Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_X_pow,
    Polynomial.eval₂_C, Polynomial.eval₂_X, Polynomial.eval₂_one] using h

/-- `q · q⁻¹ = 1`. -/
theorem q_mul_qInv : q d * qInv d = 1 := by
  unfold qInv; linear_combination -(q_sq d)

theorem qInv_mul_q : qInv d * q d = 1 := by
  rw [mul_comm, q_mul_qInv]

/-- `q` is a unit of the loop extension. -/
theorem isUnit_q : IsUnit (q d) := IsUnit.of_mul_eq_one _ (q_mul_qInv d)

/-- `q + q⁻¹ = −d`. -/
theorem q_add_qInv : q d + qInv d = -AdjoinRoot.of (loopPoly d) d := by
  unfold qInv; ring

theorem qInv_sq : qInv d ^ 2 + AdjoinRoot.of (loopPoly d) d * qInv d + 1 = 0 := by
  unfold qInv; linear_combination q_sq d

/-- **The mirror involution** `σ : q ↦ q⁻¹`, an `R`-algebra map. -/
noncomputable def mirror : Ext d →ₐ[R] Ext d :=
  AdjoinRoot.liftAlgHom (loopPoly d) (Algebra.ofId R (Ext d)) (qInv d) (by
    simp only [loopPoly, Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_X_pow,
      Polynomial.eval₂_C, Polynomial.eval₂_X, Polynomial.eval₂_one, Algebra.ofId_apply,
      AdjoinRoot.algebraMap_eq]
    have e : (↑(Algebra.ofId R (Ext d)) : R →+* Ext d) d = AdjoinRoot.of (loopPoly d) d := rfl
    linear_combination qInv_sq d + qInv d * e)

theorem mirror_q : mirror d (q d) = qInv d := by
  simp [mirror, q]

theorem mirror_of (r : R) : mirror d (AdjoinRoot.of (loopPoly d) r) = AdjoinRoot.of _ r :=
  (mirror d).commutes r

theorem mirror_qInv : mirror d (qInv d) = q d := by
  rw [qInv, map_sub, map_neg, mirror_q, mirror_of, qInv]; ring

/-- `σ` is an involution. -/
theorem mirror_mirror : (mirror d).comp (mirror d) = AlgHom.id R (Ext d) := by
  apply AdjoinRoot.algHom_ext
  change mirror d (mirror d (q d)) = q d
  rw [mirror_q, mirror_qInv]

/-- `h := q − q⁻¹`. -/
noncomputable def h : Ext d := q d - qInv d

theorem h_eq : h d = 2 * q d + AdjoinRoot.of (loopPoly d) d := by
  unfold h qInv; ring

/-- **`h² = d² − 4`**, over every commutative ring. -/
theorem h_sq : h d ^ 2 = AdjoinRoot.of (loopPoly d) d ^ 2 - 4 := by
  rw [h_eq]; linear_combination 4 * q_sq d

/-- **`h` is mirror-odd:** `σ h = −h`. -/
theorem mirror_h : mirror d (h d) = -h d := by
  rw [h, map_sub, mirror_q, mirror_qInv]; ring

/-! ### The basis `{1, q}` and the index-two phenomenon -/

/-- `ħ_q = 1 − q⁻¹`, the substrate amplitude. -/
noncomputable def hbar : Ext d := 1 - qInv d

/-- `h = (q + 1)·ħ_q` exactly: no half-integer power of `q` enters. -/
theorem h_eq_succ_mul_hbar : h d = (q d + 1) * hbar d := by
  unfold h hbar
  linear_combination (q_mul_qInv d)

/-- The mirror sends `ħ_q` to `1 − q`. -/
theorem mirror_hbar : mirror d (hbar d) = 1 - q d := by
  simp [hbar, mirror_qInv]

/-- The mirror rescales `ħ_q` by `−q`: `σ(ħ_q) = −q·ħ_q`. -/
theorem mirror_hbar_eq : mirror d (hbar d) = -(q d * hbar d) := by
  rw [mirror_hbar]; unfold hbar
  linear_combination -(q_mul_qInv d)

/-- **Splitting idempotent.** When `d² − 4 = r²` and `2r` has an inverse `u` in `R`, the element
`e = u·(r + h)` is idempotent, and the mirror exchanges `e` and `1 − e`. These are the
idempotents of a splitting `S ≅ R × R`; the isomorphism itself is not formalised here. -/
noncomputable def splitIdem (r u : R) : Ext d :=
  AdjoinRoot.of (loopPoly d) u * (AdjoinRoot.of (loopPoly d) r + h d)

theorem splitIdem_sq (r u : R) (hr : r ^ 2 = d ^ 2 - 4) (hu : u * (2 * r) = 1) :
    splitIdem d r u * splitIdem d r u = splitIdem d r u := by
  have hr' : AdjoinRoot.of (loopPoly d) r ^ 2 = h d ^ 2 := by
    rw [h_sq, ← map_pow, hr, map_sub, map_pow, map_ofNat]
  have hu' : AdjoinRoot.of (loopPoly d) u * (2 * AdjoinRoot.of (loopPoly d) r) = 1 := by
    rw [← map_ofNat (AdjoinRoot.of (loopPoly d)) 2, ← map_mul, ← map_mul, hu, map_one]
  unfold splitIdem
  linear_combination -(AdjoinRoot.of (loopPoly d) u) ^ 2 * hr' +
    (AdjoinRoot.of (loopPoly d) u * (AdjoinRoot.of (loopPoly d) r + h d)) * hu'

theorem splitIdem_mul_one_sub (r u : R) (hr : r ^ 2 = d ^ 2 - 4) (hu : u * (2 * r) = 1) :
    splitIdem d r u * (1 - splitIdem d r u) = 0 := by
  rw [mul_sub, mul_one, splitIdem_sq d r u hr hu, sub_self]

theorem mirror_splitIdem (r u : R) (hu : u * (2 * r) = 1) :
    mirror d (splitIdem d r u) = 1 - splitIdem d r u := by
  have hu' : AdjoinRoot.of (loopPoly d) u * (2 * AdjoinRoot.of (loopPoly d) r) = 1 := by
    rw [← map_ofNat (AdjoinRoot.of (loopPoly d)) 2, ← map_mul, ← map_mul, hu, map_one]
  unfold splitIdem
  rw [map_mul, map_add, mirror_of, mirror_of, mirror_h]
  linear_combination hu'

/-! ### The Kauffman step: adjoin `A` with `A² = −q`

Kauffman (1987, Prop. 2.5) uses the loop value `−A² − A⁻²` and the curl
factor `−A³`. With `A² = −q` (the normalisation of Morrison–Peters–Snyder,
where the crossing is `i q^{1/2}·id − i q^{−1/2}·(cup–cap)`), that loop value is
`q + q⁻¹ = −d`. This gives the tower `R ⊂ S ⊂ S[A]/(A² + q)`, each step free
of rank 2. -/

/-- The polynomial `X² + q` over `S`. -/
noncomputable def kauffmanPoly : (Ext d)[X] := X ^ 2 + C (q d)

/-- `S[A]/(A² + q)`. -/
abbrev KExt := AdjoinRoot (kauffmanPoly d)

/-- The Kauffman variable `A`. -/
noncomputable def kA : KExt d := AdjoinRoot.root (kauffmanPoly d)

/-- The image of an element of `S` in `S[A]`. -/
noncomputable abbrev ι : Ext d →+* KExt d := AdjoinRoot.of (kauffmanPoly d)

theorem kA_sq : kA d ^ 2 = -ι d (q d) := by
  have := AdjoinRoot.eval₂_root (kauffmanPoly d)
  simp only [kauffmanPoly, Polynomial.eval₂_add, Polynomial.eval₂_X_pow,
    Polynomial.eval₂_C] at this
  unfold kA ι kauffmanPoly at *; linear_combination this

/-- The inverse of `A` is `−A q⁻¹`. -/
noncomputable def kAInv : KExt d := -(kA d * ι d (qInv d))

theorem kA_mul_kAInv : kA d * kAInv d = 1 := by
  have h1 : ι d (q d) * ι d (qInv d) = 1 := by rw [← map_mul, q_mul_qInv, map_one]
  unfold kAInv
  linear_combination -ι d (qInv d) * kA_sq d + h1

/-- Kauffman's loop value `−A² − A⁻²` equals `q + q⁻¹ = −d`. -/
theorem kauffman_loop :
    -(kA d ^ 2) - kAInv d ^ 2 = -ι d (AdjoinRoot.of (loopPoly d) d) := by
  have h1 : ι d (q d) * ι d (qInv d) = 1 := by rw [← map_mul, q_mul_qInv, map_one]
  have h2 : ι d (q d) + ι d (qInv d) = -ι d (AdjoinRoot.of (loopPoly d) d) := by
    rw [← map_add, q_add_qInv, map_neg]
  unfold kAInv
  linear_combination (-1 - ι d (qInv d) ^ 2) * kA_sq d + h2 + ι d (qInv d) * h1

/-- `X² + q` is monic over `S`. -/
theorem kauffmanPoly_monic : (kauffmanPoly d).Monic := by
  unfold kauffmanPoly; monicity!

/-! ### Coordinates in a quotient by a monic quadratic

For `f` monic of degree `2` over a commutative ring `A`, every element of `A[X]/(f)` is
`c₀ + c₁·root` for exactly one pair `c₀, c₁ ∈ A`: the remainder of division by `f` gives the
pair, and a non-zero polynomial of degree `≤ 1` is not divisible by a monic polynomial of
degree `2`. So `1, root` is a basis and `A[X]/(f)` is free of rank `2` over `A`; the
statements below say this ring-first, as existence and uniqueness of the coordinates. -/

section Coords

variable {A : Type*} [CommRing A] {f : A[X]}

/-- The element with coordinates `c₀, c₁` is the class of `c₁ X + c₀`. -/
theorem sum_coords_eq (c : Fin 2 → A) :
    ∑ i, c i • AdjoinRoot.root f ^ (i : ℕ) = AdjoinRoot.mk f (C (c 1) * X + C (c 0)) := by
  simp [Fin.sum_univ_two, Algebra.smul_def, AdjoinRoot.algebraMap_eq, AdjoinRoot.mk_X, add_comm]

/-- `b X + a` vanishes in `A[X]/(f)` only when `a = b = 0`. -/
theorem coords_eq_zero (hf : f.Monic) (h2 : f.natDegree = 2) {a b : A}
    (h : AdjoinRoot.mk f (C b * X + C a) = 0) : a = 0 ∧ b = 0 := by
  have hdvd := AdjoinRoot.mk_eq_zero.mp h
  have hp : C b * X + C a = 0 := by
    by_contra hne
    refine hf.not_dvd_of_natDegree_lt hne ?_ hdvd
    rw [h2]
    exact lt_of_le_of_lt natDegree_linear_le (by norm_num)
  have h0 := congrArg (coeff · 0) hp
  have h1 := congrArg (coeff · 1) hp
  simp at h0 h1
  exact ⟨h0, h1⟩

/-- Two linear classes agree only when their coefficients agree. -/
theorem coords_eq (hf : f.Monic) (h2 : f.natDegree = 2) {a b a' b' : A}
    (h : AdjoinRoot.mk f (C b * X + C a) = AdjoinRoot.mk f (C b' * X + C a')) :
    a = a' ∧ b = b' := by
  rw [← sub_eq_zero, ← map_sub] at h
  have hz := coords_eq_zero (a := a - a') (b := b - b') hf h2
    (by rw [← h]; congr 1; simp only [C_sub]; ring)
  exact ⟨sub_eq_zero.mp hz.1, sub_eq_zero.mp hz.2⟩

/-- **`1, root` is a basis of `A[X]/(f)`:** every element has exactly one coordinate pair. -/
theorem coords_unique (hf : f.Monic) (h2 : f.natDegree = 2) (x : AdjoinRoot f) :
    ∃! c : Fin 2 → A, ∑ i, c i • AdjoinRoot.root f ^ (i : ℕ) = x := by
  induction x using AdjoinRoot.induction_on with
  | ih p =>
  have hf1 : f ≠ 1 := by rintro rfl; simp at h2
  have hdeg : (p %ₘ f).natDegree ≤ 1 := by
    by_cases hr0 : p %ₘ f = 0
    · simp [hr0]
    have := natDegree_modByMonic_lt p hf hf1
    omega
  have hmk : AdjoinRoot.mk f p =
      AdjoinRoot.mk f (C ((p %ₘ f).coeff 1) * X + C ((p %ₘ f).coeff 0)) := by
    refine AdjoinRoot.mk_eq_mk.mpr ⟨p /ₘ f, ?_⟩
    have e1 := eq_X_add_C_of_natDegree_le_one hdeg
    have e2 := modByMonic_add_div p f
    linear_combination e1 - e2
  refine ⟨fun i => (p %ₘ f).coeff i, ?_, ?_⟩
  · beta_reduce
    rw [sum_coords_eq, hmk]
    rfl
  · intro c hc
    rw [sum_coords_eq, hmk] at hc
    have hz := coords_eq hf h2 hc
    funext i
    fin_cases i
    · exact hz.1
    · exact hz.2

end Coords

variable [Nontrivial R]

/-- The basis `{1, q}` of `S` over `R`: `basis d i = qⁱ`. -/
noncomputable def basis : Fin 2 → Ext d := fun i => q d ^ (i : ℕ)

omit [Nontrivial R] in
theorem basis_apply (i : Fin 2) : basis d i = q d ^ (i : ℕ) := rfl

omit [Nontrivial R] in
theorem basis_zero : basis d 0 = 1 := by simp [basis_apply]

omit [Nontrivial R] in
theorem basis_one : basis d 1 = q d := by simp [basis_apply]

/-- **`S` is free over `R` with basis `{1, q}`:** every element of `S` is `c₀ + c₁ q` for
exactly one pair `c₀, c₁ ∈ R`. -/
theorem basis_unique (x : Ext d) : ∃! c : Fin 2 → R, ∑ i, c i • basis d i = x :=
  coords_unique (loopPoly_monic d) (loopPoly_natDegree d) x

/-- The `q`-coordinate of `1` is `0`. -/
theorem coord_one_one (c : Fin 2 → R) (hc : ∑ i, c i • basis d i = 1) : c 1 = 0 := by
  have hs : ∑ i, c i • AdjoinRoot.root (loopPoly d) ^ (i : ℕ) = 1 := hc
  have hc' : AdjoinRoot.mk (loopPoly d) (C (c 1) * X + C (c 0)) =
      AdjoinRoot.mk (loopPoly d) (C 0 * X + C 1) := by
    rw [← sum_coords_eq, hs]; simp
  exact (coords_eq (loopPoly_monic d) (loopPoly_natDegree d) hc').2

/-- The `q`-coordinate of `q` is `1`. -/
theorem coord_one_q (c : Fin 2 → R) (hc : ∑ i, c i • basis d i = q d) : c 1 = 1 := by
  have hs : ∑ i, c i • AdjoinRoot.root (loopPoly d) ^ (i : ℕ) = AdjoinRoot.root (loopPoly d) := hc
  have hc' : AdjoinRoot.mk (loopPoly d) (C (c 1) * X + C (c 0)) =
      AdjoinRoot.mk (loopPoly d) (C 1 * X + C 0) := by
    rw [← sum_coords_eq, hs]; simp [AdjoinRoot.mk_X]
  exact (coords_eq (loopPoly_monic d) (loopPoly_natDegree d) hc').2

/-- **Adjoining `h` gives all of `S` exactly when `2` is invertible.** The root
`q` is an `R`-combination of `1` and `h = q − q⁻¹` if and only if `2` has an
inverse in `R`. -/
theorem q_mem_span_one_h_iff :
    (∃ a b : R, algebraMap R (Ext d) a + b • h d = q d) ↔ ∃ c : R, 2 * c = 1 := by
  constructor
  · rintro ⟨a, b, hab⟩
    refine ⟨b, ?_⟩
    have hd : AdjoinRoot.of (loopPoly d) d = algebraMap R (Ext d) d := rfl
    have e : algebraMap R (Ext d) a + b • h d =
        ∑ i, (fun i : Fin 2 => if (i : ℕ) = 0 then a + b * d else 2 * b) i • basis d i := by
      rw [h_eq, hd]
      simp only [Fin.sum_univ_two, basis_zero, basis_one, Fin.val_zero, Fin.val_one,
        ite_true, one_ne_zero, ite_false, Algebra.smul_def, map_add, map_mul, map_ofNat, mul_one]
      ring
    exact coord_one_q d _ (e.symm.trans hab)
  · rintro ⟨c, hc⟩
    refine ⟨-(c * d), c, ?_⟩
    rw [h_eq, Algebra.smul_def, map_neg, map_mul]
    have hc' : algebraMap R (Ext d) c * 2 = 1 := by
      rw [← map_ofNat (algebraMap R (Ext d)) 2, ← map_mul, mul_comm, hc, map_one]
    have hd : AdjoinRoot.of (loopPoly d) d = algebraMap R (Ext d) d := rfl
    rw [hd]
    linear_combination (q d) * hc'

/-! ### The Kauffman step is free of rank 2

`A² + q` is monic of degree 2 over `S`, so `S[A]/(A² + q)` is free over `S` with basis
`{1, A}`, by the same power-basis argument as for `S` over `R`. -/

/-- `S` is nontrivial when `R` is: the coordinates of `1` and `0` differ. -/
instance : Nontrivial (Ext d) := by
  refine nontrivial_of_ne (1 : Ext d) 0 fun h10 => one_ne_zero (α := R) ?_
  have h' : AdjoinRoot.mk (loopPoly d) (C 0 * X + C 1) =
      AdjoinRoot.mk (loopPoly d) (C 0 * X + C 0) := by simpa using h10
  exact (coords_eq (loopPoly_monic d) (loopPoly_natDegree d) h').1

theorem kauffmanPoly_natDegree : (kauffmanPoly d).natDegree = 2 := by
  unfold kauffmanPoly; exact natDegree_X_pow_add_C

/-- The basis `{1, A}` of `S[A]/(A² + q)` over `S`: `kBasis d i = Aⁱ`. -/
noncomputable def kBasis : Fin 2 → KExt d := fun i => kA d ^ (i : ℕ)

omit [Nontrivial R] in
theorem kBasis_apply (i : Fin 2) : kBasis d i = kA d ^ (i : ℕ) := rfl

/-- **`S[A]/(A² + q)` is free over `S` with basis `{1, A}`:** every element is `c₀ + c₁ A`
for exactly one pair `c₀, c₁ ∈ S`. -/
theorem kBasis_unique (x : KExt d) : ∃! c : Fin 2 → Ext d, ∑ i, c i • kBasis d i = x :=
  coords_unique (kauffmanPoly_monic d) (kauffmanPoly_natDegree d) x

omit [Nontrivial R] in
theorem kBasis_zero : kBasis d 0 = 1 := by simp [kBasis_apply]

omit [Nontrivial R] in
theorem kBasis_one : kBasis d 1 = kA d := by simp [kBasis_apply]

/-- **Prop. `vacuum-loop-extension`, all seven items.** For a nontrivial commutative ring
`R`, a loop value `d : R` and `S = R[X]/(X² + dX + 1)` with `q` the class of `X`:
1. `S` is free of rank 2 over `R` with basis `1, q`; `q` is a unit with inverse `−q − d`,
   and `d = −(q + q⁻¹)`;
2. `q ↦ q⁻¹` extends to an `R`-algebra involution (the mirror);
3. `h = 2q + d = q − q⁻¹` has `h² = d² − 4` and `σ h = −h`;
4. `q` is in the `R`-span of `1, h` iff `2` is a unit;
5. `h = (q + 1)ħ_q` and `σ ħ_q = −q ħ_q`, with `ħ_q = 1 − q⁻¹`;
6. if `r² = d² − 4` and `u·(2r) = 1`, then `e = u(r + h)` is an idempotent with `σ e = 1 − e`,
   and `e`, `1 − e` are complementary idempotents exchanged by the mirror;
7. adjoining `A` with `A² = −q` gives `A⁻¹ = −A q⁻¹`, `−A² − A⁻² = −d`, and
   `S[A]/(A² + q)` is free of rank 2 over `S` with basis `1, A`. -/
theorem vacuum_loop_extension :
    -- 1
    ((basis d 0 = 1 ∧ basis d 1 = q d) ∧
      (∀ x : Ext d, ∃! c : Fin 2 → R, ∑ i, c i • basis d i = x) ∧
      IsUnit (q d) ∧ q d * (-q d - AdjoinRoot.of (loopPoly d) d) = 1 ∧
      qInv d = -q d - AdjoinRoot.of (loopPoly d) d ∧
      AdjoinRoot.of (loopPoly d) d = -(q d + qInv d)) ∧
    -- 2
    (mirror d (q d) = qInv d ∧ (mirror d).comp (mirror d) = AlgHom.id R (Ext d)) ∧
    -- 3
    (h d = 2 * q d + AdjoinRoot.of (loopPoly d) d ∧ h d = q d - qInv d ∧
      h d ^ 2 = AdjoinRoot.of (loopPoly d) d ^ 2 - 4 ∧ mirror d (h d) = -h d) ∧
    -- 4
    ((∃ a b : R, algebraMap R (Ext d) a + b • h d = q d) ↔ ∃ c : R, 2 * c = 1) ∧
    -- 5
    (hbar d = 1 - qInv d ∧ h d = (q d + 1) * hbar d ∧
      mirror d (hbar d) = -(q d * hbar d)) ∧
    -- 6
    (∀ r u : R, r ^ 2 = d ^ 2 - 4 → u * (2 * r) = 1 →
      splitIdem d r u = AdjoinRoot.of (loopPoly d) u * (AdjoinRoot.of (loopPoly d) r + h d) ∧
      splitIdem d r u * splitIdem d r u = splitIdem d r u ∧
      (1 - splitIdem d r u) * (1 - splitIdem d r u) = 1 - splitIdem d r u ∧
      splitIdem d r u * (1 - splitIdem d r u) = 0 ∧
      mirror d (splitIdem d r u) = 1 - splitIdem d r u ∧
      mirror d (1 - splitIdem d r u) = splitIdem d r u) ∧
    -- 7
    (kA d ^ 2 = -ι d (q d) ∧ kA d * kAInv d = 1 ∧ kAInv d = -(kA d * ι d (qInv d)) ∧
      -(kA d ^ 2) - kAInv d ^ 2 = -ι d (AdjoinRoot.of (loopPoly d) d) ∧
      (kBasis d 0 = 1 ∧ kBasis d 1 = kA d) ∧
      (∀ x : KExt d, ∃! c : Fin 2 → Ext d, ∑ i, c i • kBasis d i = x)) := by
  refine ⟨⟨⟨basis_zero d, basis_one d⟩, basis_unique d, isUnit_q d,
      q_mul_qInv d, rfl, by rw [q_add_qInv, neg_neg]⟩,
    ⟨mirror_q d, mirror_mirror d⟩,
    ⟨h_eq d, rfl, h_sq d, mirror_h d⟩,
    q_mem_span_one_h_iff d,
    ⟨rfl, h_eq_succ_mul_hbar d, mirror_hbar_eq d⟩,
    fun r u hr hu => ?_,
    ⟨kA_sq d, kA_mul_kAInv d, rfl, kauffman_loop d, ⟨kBasis_zero d, kBasis_one d⟩,
      kBasis_unique d⟩⟩
  · have he := splitIdem_sq d r u hr hu
    have hm := mirror_splitIdem d r u hu
    refine ⟨rfl, he, ?_, splitIdem_mul_one_sub d r u hr hu, hm, ?_⟩
    · linear_combination he
    · rw [map_sub, map_one, hm, sub_sub_cancel]

end QOU.Core.VacuumLoopExtension
