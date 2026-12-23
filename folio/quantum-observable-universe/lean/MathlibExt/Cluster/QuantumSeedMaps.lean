import MathlibExt.Cluster.QuantumTorusField
import MathlibExt.Cluster.QuantumSeedPeriodicity

/-!
# The maps between the skew fields of quantum seeds

For a seed `s`, `SeedField q s` is the skew field of its quantum torus and `coord q s i` are its
cluster coordinates. `mutHom q s k : SeedField q (s.mutate k) → SeedField q s` is the quantum
mutation map, and `mutHom_isQMut` is its formula in cluster coordinates, Lemma 3.5.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*, Ann. Sci.
  Éc. Norm. Supér. 42 (2009), 865–930, section 3. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumTorusField

open QuantumMutation QuantumYSystem QuantumSeed Seed

/-- A seed: an exchange matrix `ε` skew-symmetrised by positive multipliers `m`. -/
@[ext] structure QSeed (I : Type*) where
  /-- the exchange matrix -/
  ε : I → I → ℤ
  /-- the multipliers -/
  m : I → ℤ
  skew : IsSkew m ε

variable {I : Type*}

namespace QSeed

/-- The form of the lattice `ℤ^I`, with `(e_i, e_j) = ε i j * m j`. -/
noncomputable def form (s : QSeed I) : (I →₀ ℤ) →+ (I →₀ ℤ) →+ ℤ :=
  Finsupp.liftAddHom fun i => AddMonoidHom.flip <| Finsupp.liftAddHom fun j =>
    AddMonoidHom.mul.compr₂ (AddMonoidHom.mulRight (s.ε i j * s.m j))

theorem form_single (s : QSeed I) (i j : I) (a b : ℤ) :
    s.form (Finsupp.single i a) (Finsupp.single j b) = a * b * (s.ε i j * s.m j) := by
  simp [form, mul_comm a b]

theorem form_swap (s : QSeed I) (v w : I →₀ ℤ) : s.form v w = -s.form w v := by
  have : s.form = -s.form.flip := by
    refine Finsupp.addHom_ext fun i a => Finsupp.addHom_ext fun j b => ?_
    rw [AddMonoidHom.neg_apply, AddMonoidHom.neg_apply, AddMonoidHom.flip_apply, form_single,
      form_single, s.skew.skew]
    ring
  exact DFunLike.congr_fun (DFunLike.congr_fun this v) w

theorem form_self (s : QSeed I) (v : I →₀ ℤ) : s.form v v = 0 := by
  have := s.form_swap v v; omega

variable [DecidableEq I]

/-- The mutated seed. -/
def mutate (s : QSeed I) (k : I) : QSeed I := ⟨mutE s.ε k, s.m, s.skew.mutE k⟩

/-- The change of basis of a mutation, formula (55): `e_k ↦ -e_k` and
`e_i ↦ e_i + [ε i k]₊ e_k`. -/
noncomputable def baseChange (s : QSeed I) (k : I) : (I →₀ ℤ) →+ (I →₀ ℤ) :=
  Finsupp.liftAddHom fun i =>
    if i = k then (Finsupp.singleAddHom k).comp (AddMonoidHom.mulRight (-1))
    else Finsupp.singleAddHom i
      + (Finsupp.singleAddHom k).comp (AddMonoidHom.mulRight (max (s.ε i k) 0))

theorem baseChange_self (s : QSeed I) (k : I) (a : ℤ) :
    s.baseChange k (Finsupp.single k a) = Finsupp.single k (-a) := by
  simp [baseChange]

theorem baseChange_other (s : QSeed I) {i k : I} (h : i ≠ k) (a : ℤ) :
    s.baseChange k (Finsupp.single i a)
      = Finsupp.single i a + Finsupp.single k (a * max (s.ε i k) 0) := by
  simp [baseChange, h]

theorem baseChange_baseChange (s : QSeed I) (k : I) (v : I →₀ ℤ) :
    s.baseChange k (s.baseChange k v) = v := by
  have : (s.baseChange k).comp (s.baseChange k) = AddMonoidHom.id _ := by
    refine Finsupp.addHom_ext fun i a => ?_
    rw [AddMonoidHom.comp_apply, AddMonoidHom.id_apply]
    by_cases hi : i = k
    · rw [hi, baseChange_self, baseChange_self, neg_neg]
    · rw [s.baseChange_other hi, map_add, s.baseChange_other hi, baseChange_self, add_assoc,
        ← Finsupp.single_add, add_neg_cancel, Finsupp.single_zero, add_zero]
  exact DFunLike.congr_fun this v

theorem form_mut (s : QSeed I) (k : I) (v w : I →₀ ℤ) :
    (s.mutate k).form v w = s.form (s.baseChange k v) (s.baseChange k w) := by
  have : (s.mutate k).form = ((s.form.comp (s.baseChange k)).flip.comp (s.baseChange k)).flip := by
    refine Finsupp.addHom_ext fun i a => Finsupp.addHom_ext fun j b => ?_
    simp only [AddMonoidHom.flip_apply, AddMonoidHom.comp_apply, form_single]
    have hd := s.skew.diag k
    change a * b * (mutE s.ε k i j * s.m j) = _
    by_cases hi : i = k
    · subst hi
      by_cases hj : j = i
      · subst hj; rw [mutE_left, baseChange_self, baseChange_self, form_single, hd]; ring
      · rw [mutE_left, baseChange_self, s.baseChange_other hj, map_add, form_single, form_single, hd]
        ring
    · by_cases hj : j = k
      · subst hj
        rw [mutE_right, baseChange_self, s.baseChange_other hi, map_add, AddMonoidHom.add_apply,
          form_single, form_single, hd]
        ring
      · rw [mutE_other _ hi hj, s.baseChange_other hi, s.baseChange_other hj, map_add, map_add,
          AddMonoidHom.add_apply, AddMonoidHom.add_apply, form_single, form_single,
          form_single, form_single, hd, add_mul, s.skew.bump, s.skew.skew k j]
        ring
  exact DFunLike.congr_fun (DFunLike.congr_fun this v) w

/-- The exponents `-ε i k` of the factors. -/
noncomputable def exponent (s : QSeed I) (k : I) : (I →₀ ℤ) →+ ℤ :=
  Finsupp.liftAddHom fun i => AddMonoidHom.mulRight (-s.ε i k)

omit [DecidableEq I] in
theorem exponent_single (s : QSeed I) (k i : I) (a : ℤ) :
    s.exponent k (Finsupp.single i a) = -(a * s.ε i k) := by
  simp [exponent]

theorem exponent_spec (s : QSeed I) (k : I) (v : I →₀ ℤ) :
    s.m k * s.exponent k v = s.form (Finsupp.single k 1) (s.baseChange k v) := by
  have : (AddMonoidHom.mulLeft (s.m k)).comp (s.exponent k)
      = (s.form (Finsupp.single k 1)).comp (s.baseChange k) := by
    refine Finsupp.addHom_ext fun i a => ?_
    rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft,
      exponent_single]
    have hd := s.skew.diag k
    by_cases hi : i = k
    · rw [hi, baseChange_self, form_single, hd]; ring
    · rw [s.baseChange_other hi, map_add, form_single, form_single, hd, s.skew.skew k i]; ring
  exact DFunLike.congr_fun this v

end QSeed

section Maps

variable [DecidableEq I] {K : Type*} [Field K] (q : Kˣ)

/-- **The skew field of a seed.** -/
abbrev SeedField (s : QSeed I) : Type _ := QField q s.form

/-- The cluster coordinates of a seed. -/
noncomputable def coord (s : QSeed I) (i : I) : (SeedField q s)ˣ := gen q s.form (Finsupp.single i 1)

theorem coord_isCoord (s : QSeed I) : IsCoord q s.m s.ε (coord q s) := fun i j => by
  have := (gen_uTorus q s.form).qc s.form_self (Finsupp.single i 1) (Finsupp.single j 1)
  rwa [QSeed.form_single, mul_one, one_mul] at this

theorem gen_neg (s : QSeed I) (v : I →₀ ℤ) : gen q s.form (-v) = (gen q s.form v)⁻¹ := by
  refine eq_inv_of_mul_eq_one_left ?_
  rw [gen_uTorus q s.form, map_neg, AddMonoidHom.neg_apply, s.form_self, neg_zero, zpow_zero,
    sc_one, one_mul, neg_add_cancel, (gen_uTorus q s.form).zero]

theorem gen_single (s : QSeed I) (i : I) (a : ℤ) :
    gen q s.form (Finsupp.single i a) = coord q s i ^ a := by
  have step : ∀ a : ℤ, gen q s.form (Finsupp.single i (a + 1))
      = gen q s.form (Finsupp.single i a) * coord q s i := fun a => by
    rw [coord, gen_uTorus q s.form, QSeed.form_single, s.skew.diag, zero_mul, mul_zero, zpow_zero,
      sc_one, one_mul, Finsupp.single_add]
  refine eq_of_recursion (fun _ => coord q s i)
    (f := fun a => gen q s.form (Finsupp.single i a)) (g := fun a => coord q s i ^ a) ?_ step
    (fun a => zpow_add_one _ _) a
  dsimp only
  rw [Finsupp.single_zero, (gen_uTorus q s.form).zero, zpow_zero]

/-- A binomial `1 + c X_k` is not zero. -/
theorem one_add_ne_zero (s : QSeed I) (k : I) (c : K) :
    (1 : SeedField q s) + c • (coord q s k : SeedField q s) ≠ 0 := by
  have h : (1 : SeedField q s) + c • (coord q s k : SeedField q s)
      = incl q s.form (QTorus.basis q s.form 0
        + c • QTorus.basis q s.form (Finsupp.single k 1)) := by
    rw [map_add, map_smul, (QTorus.isTorus q s.form).zero, map_one]; rfl
  rw [h, map_ne_zero_iff _ (incl_injective q s.form)]
  intro h0
  have := congrArg (fun z => (QTorus.basis q s.form).repr z 0) h0
  simp at this

/-- The units `1 + q_k ^ (2 i + 1) X_k`. -/
noncomputable def facs (s : QSeed I) (k : I) (i : ℤ) : (SeedField q s)ˣ :=
  Units.mk0 _ (one_add_ne_zero q s k (((q ^ s.m k) ^ (2 * i + 1) : Kˣ) : K))

theorem facs_factors (s : QSeed I) (k : I) :
    Factors (q ^ s.m k) (coord q s k : SeedField q s) (facs q s k) := fun _ => rfl

theorem mutFamily_uTorus (s : QSeed I) (k : I) : UTorus q (s.mutate k).form fun v =>
    gen q s.form (s.baseChange k v) * shift (facs q s k) (s.exponent k v) :=
  (gen_uTorus q s.form).mutate s.form_self (facs_factors q s k) (s.baseChange k) (s.exponent k)
    (s.exponent_spec k) (s.form_mut k)

/-- **The quantum mutation map** `SeedField (μ_k s) → SeedField s`. -/
noncomputable def mutHom (s : QSeed I) (k : I) :
    SeedField q (s.mutate k) →ₐ[K] SeedField q s :=
  fieldHom (torusHom (mutFamily_uTorus q s k).isTorus)
    (mutate_injective (facs_factors q s k) (κ := Finsupp.applyAddHom k) (by simp)
      (Function.LeftInverse.injective (s.baseChange_baseChange k)) (s.exponent k) _)

theorem mutHom_gen (s : QSeed I) (k : I) (v : I →₀ ℤ) :
    Units.map (mutHom q s k : SeedField q (s.mutate k) →* SeedField q s) (gen q (s.mutate k).form v)
      = gen q s.form (s.baseChange k v) * shift (facs q s k) (s.exponent k v) :=
  Units.ext ((fieldHom_incl _ _ _).trans (torusHom_basis _ _))

/-- **Lemma 3.5**: the mutation map in cluster coordinates. -/
theorem mutHom_isQMut (s : QSeed I) (k : I) :
    IsQMut q s.m s.ε k (facs q s k) (coord q s) fun i =>
      Units.map (mutHom q s k : SeedField q (s.mutate k) →* SeedField q s) (coord q (s.mutate k) i) where
  factors := facs_factors q s k
  centre := by
    rw [coord, mutHom_gen, QSeed.baseChange_self, QSeed.exponent_single, s.skew.diag, mul_zero,
      neg_zero, shift_zero, mul_one, gen_single, zpow_neg_one]
  other l hl := by
    have c := (commute_shift (fun i => (facs_factors q s k).self_commute i) (-s.ε l k)).zpow_left
      (max (s.ε l k) 0)
    have U := gen_uTorus q s.form (Finsupp.single l 1) (Finsupp.single k (max (s.ε l k) 0))
    rw [QSeed.form_single, one_mul] at U
    have e : gen q s.form (Finsupp.single l 1 + Finsupp.single k (max (s.ε l k) 0))
        = sc (SeedField q s) ((q ^ s.m k) ^ (-(max (s.ε l k) 0 * max (s.ε l k) 0)))
          * (coord q s l * coord q s k ^ max (s.ε l k) 0) := by
      rw [← gen_single, coord, U, ← mul_assoc, ← sc_mul, ← zpow_mul, ← zpow_add]
      have : s.m k * -(max (s.ε l k) 0 * max (s.ε l k) 0)
          + max (s.ε l k) 0 * (s.ε l k * s.m k) = 0 := by
        rcases le_total 0 (s.ε l k) with h | h
        · rw [max_eq_left h]; ring
        · rw [max_eq_right h]; ring
      rw [this, zpow_zero, sc_one, one_mul]
    rw [coord, mutHom_gen, s.baseChange_other hl, QSeed.exponent_single, one_mul, one_mul, e, factor]
    have c2 := (sc_commute (A := SeedField q s)
      ((q ^ s.m k) ^ (-(max (s.ε l k) 0 * max (s.ε l k) 0)))
      (coord q s l * shift (facs q s k) (-s.ε l k))).eq
    generalize sc (SeedField q s) ((q ^ s.m k) ^ (-(max (s.ε l k) 0 * max (s.ε l k) 0))) = w at *
    calc _ = w * (coord q s l * (coord q s k ^ max (s.ε l k) 0 * shift (facs q s k) (-s.ε l k))) := by
          group
      _ = (w * (coord q s l * shift (facs q s k) (-s.ε l k))) * coord q s k ^ max (s.ε l k) 0 := by
          rw [c.eq]; group
      _ = _ := by rw [c2]; group

/-! ### Homomorphisms on coordinates -/

variable {q} {D : Type*} [DivisionRing D] [Algebra K D]

/-- Homomorphisms from the skew field are determined by the images of the coordinates. -/
theorem hom_ext_coord {s : QSeed I} {φ ψ : SeedField q s →ₐ[K] D}
    (h : ∀ i, φ (coord q s i) = ψ (coord q s i)) : φ = ψ := by
  refine hom_ext fun v => ?_
  suffices e : ∀ v, Units.map (φ : SeedField q s →* D) (gen q s.form v)
      = Units.map (ψ : SeedField q s →* D) (gen q s.form v) from congrArg Units.val (e v)
  have hs : ∀ (χ : SeedField q s →ₐ[K] D) (c : Kˣ),
      Units.map (χ : SeedField q s →* D) (sc _ c) = sc D c := fun χ c => Units.ext (χ.commutes _)
  intro v
  induction v using Finsupp.induction_linear with
  | zero => rw [(gen_uTorus q s.form).zero, map_one, map_one]
  | add v w hv hw =>
    have := gen_uTorus q s.form v w
    have a := congrArg (Units.map (φ : SeedField q s →* D)) this
    have b := congrArg (Units.map (ψ : SeedField q s →* D)) this
    rw [map_mul, map_mul, hs] at a b
    rw [hv, hw, b] at a
    exact (mul_left_cancel a).symm
  | single i a =>
    rw [gen_single, map_zpow, map_zpow]
    congr 1; exact Units.ext (h i)

omit [DecidableEq I] in
/-- A homomorphism maps a mutation of coordinates to a mutation of coordinates. -/
theorem _root_.MathlibExt.Cluster.QuantumSeed.IsQMut.map {A B : Type*} [Ring A] [Algebra K A]
    [Ring B] [Algebra K B] {m : I → ℤ} {ε : I → I → ℤ} {k : I} {u : ℤ → Aˣ} {x x' : I → Aˣ}
    (h : IsQMut q m ε k u x x') (φ : A →ₐ[K] B) :
    IsQMut q m ε k (fun i => Units.map (φ : A →* B) (u i)) (fun i => Units.map (φ : A →* B) (x i))
      fun i => Units.map (φ : A →* B) (x' i) where
  factors i := by
    have := congrArg φ (h.factors i)
    rwa [map_add, map_one, map_smul] at this
  centre := by rw [h.centre, map_inv]
  other l hl := by
    have hs : ∀ n, Units.map (φ : A →* B) (shift u n)
        = shift (fun i => Units.map (φ : A →* B) (u i)) n := fun n =>
      eq_of_recursion (fun i => Units.map (φ : A →* B) (u i))
        (f := fun n => Units.map (φ : A →* B) (shift u n)) (by simp)
        (fun n => by simp only [shift_add_one, map_mul]) (shift_add_one _) n
    have hc : ∀ c : Kˣ, Units.map (φ : A →* B) (sc A c) = sc B c := fun c =>
      Units.ext (φ.commutes _)
    rw [h.other l hl, factor, factor, map_mul, map_mul, map_mul, hs, hc, map_zpow]

end Maps

end MathlibExt.Cluster.QuantumTorusField
