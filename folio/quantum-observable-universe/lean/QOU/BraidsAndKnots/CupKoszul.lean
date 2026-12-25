import QOU.BraidsAndKnots.CupAlgebraHilbertInstance
import QOU.GrobnerShirshov.SplayIntegration
import UGB.GrobnerShirshov.AlgOps

/-!
# The cup algebra is Koszul at every rank

The vacuum algebra `A = k⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)` over a commutative ring `k`, presented
with the rewriting rule `x_a x_b ↦ −E_ab⁻¹ Σ_{(i,j) ≠ (a,b)} E_ij x_i x_j`
(`CupAlgebraHilbertInstance.cupData`: `a ≠ b`, `E_ab` a unit, `x_a x_b` the leading word). Write
`ℓ_j = Σ_i E_ij x_i`, so the relation is `Σ_j ℓ_j x_j = 0`. The Koszul complex of free left
`A`-modules is

  `0 → A --ψ--> Aⁿ --φ--> A --ε--> k → 0`,  `ψ h = (h ℓ_j)_j`,  `φ f = Σ_j f_j x_j`.

**What is proved, over any nontrivial commutative ring `k`.**

* `basis`: the ring quotient `RingQuot (QRel d)` has the normal words (no factor `a b`) as a
  basis, transported from the landed `QuotAlg` basis (`CupOneRelationBasis.normalFormBasis_one`).
* `cup_eq_zero`: the cup `Σ E_ij x_i x_j` vanishes in it, so it is the vacuum algebra.
* `exact_mid`: **exactness at `Aⁿ`** when `E_bb = 0`: `Σ_j f_j x_j = 0` forces `f_j = h ℓ_j`.
  The proof splits `Aⁿ = im ψ + C`, `C` = the tuples whose `b`-entry has no normal word ending in
  `a`, and `φ` sends the evident basis of `C` to distinct normal words.
* `psi_injective`: **exactness at `A(−2)`** when some `x_c`, `c ≠ b`, is a combination of the
  `ℓ_j` (for instance `E` invertible): right multiplication by `x_c` sends normal words to normal
  words injectively.

No field, no rank count, no Hilbert series: the normal-word basis alone. The hypotheses hold for
the quantum plane (`a = 0`, `b = 1`) and for every cup in the normal forms of
`CupChangeOfGenerators`. Literature: Zhang, *Non-Noetherian regular rings of dimension 2*, Proc.
AMS 126 (1998) 1645–1653; Anick, *On the homology of associative algebras*, Trans. AMS 296 (1986)
641–659 (the Anick resolution of a one-obstruction Gröbner basis).
-/

namespace QOU.BraidsAndKnots.CupKoszul

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.Quadratic QOU.BraidsAndKnots.CupAlgebraHilbertInstance Finset

variable {n : ℕ} {k : Type*} [CommRing k] (ord : AdmissibleOrder (Fin n))
  (E : Fin n → Fin n → k) (a b : Fin n) (u : kˣ)
  (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b])

/-! ## The ring model and its normal-word basis -/

/-- The cup algebra as a ring quotient of Mathlib's free monoid algebra. -/
abbrev Alg := RingQuot (QRel (cupData ord E a b u hlead))

/-- The generator `x_i`. -/
noncomputable def x (i : Fin n) : Alg ord E a b u hlead :=
  RingQuot.mkAlgHom k (QRel (cupData ord E a b u hlead)) (ofW [i])

/-- The class of a word. -/
noncomputable def word (w : Monomial (Fin n)) : Alg ord E a b u hlead :=
  RingQuot.mkAlgHom k (QRel (cupData ord E a b u hlead)) (ofW w)

theorem word_append (v w : Monomial (Fin n)) :
    word ord E a b u hlead (v ++ w) = word ord E a b u hlead v * word ord E a b u hlead w := by
  rw [word, word, word, ofW_append, map_mul]

theorem word_append_single (v : Monomial (Fin n)) (i : Fin n) :
    word ord E a b u hlead (v ++ [i]) = word ord E a b u hlead v * x ord E a b u hlead i :=
  word_append ord E a b u hlead v [i]

variable [Nontrivial k]

/-- The span of the relations in context is the kernel of the quotient map. -/
theorem mk_eq_zero_iff (X : MA (Fin n) k) :
    RingQuot.mkAlgHom k (QRel (cupData ord E a b u hlead)) X = 0 ↔
      X ∈ ctxSpan (sysRels (cupData ord E a b u hlead).sys) := by
  constructor
  · intro h
    have hI := (cupData ord E a b u hlead).inId_of_mk_eq_zero h
    clear h
    induction hI with
    | gen a' b' r hr => exact Submodule.subset_span ⟨_, ⟨r, hr, rfl⟩, a', b', rfl⟩
    | zero => exact zero_mem _
    | add _ _ h1 h2 => exact add_mem h1 h2
    | smul c _ h => exact Submodule.smul_mem _ c h
  · intro h
    induction h using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨_, ⟨r, ⟨p, rfl⟩, rfl⟩, a', b', rfl⟩ := hy
      rw [(cupData ord E a b u hlead).toMA_rule p, map_mul, map_mul, QuadData.relMA, map_sub,
        RingQuot.mkAlgHom_rel k (QRel.of p), sub_self, mul_zero, zero_mul]
    | zero => exact map_zero _
    | add _ _ _ _ h₁ h₂ => rw [map_add, h₁, h₂, add_zero]
    | smul c _ _ h => rw [map_smul, h, smul_zero]

/-- The normal words: no factor `a b`. -/
abbrev NW := {m : Monomial (Fin n) // NormalFormMonomial ord (cupData ord E a b u hlead).sys m}

variable [DecidableEq k]

/-- **The normal words are a basis of the cup algebra.** -/
theorem exists_basis (hab : a ≠ b) :
    ∃ B : Module.Basis (NW ord E a b u hlead) k (Alg ord E a b u hlead),
      ∀ m, B m = word ord E a b u hlead m.val := by
  obtain ⟨B₀, hB₀⟩ := CupOneRelationBasis.normalFormBasis_one (cupData ord E a b u hlead) hab rfl
  let q := (RingQuot.mkAlgHom k (QRel (cupData ord E a b u hlead))).toLinearMap
  have hker : ctxSpan (sysRels (cupData ord E a b u hlead).sys) = LinearMap.ker q := by
    ext X; rw [LinearMap.mem_ker]; exact (mk_eq_zero_iff ord E a b u hlead X).symm
  let e₁ : QuotAlg (cupData ord E a b u hlead).sys ≃ₗ[k]
      MA (Fin n) k ⧸ ctxSpan (sysRels (cupData ord E a b u hlead).sys) :=
    Submodule.Quotient.equiv _ _ freeAlgEquivMA (systemIdeal_map _)
  let e₂ : (MA (Fin n) k ⧸ ctxSpan (sysRels (cupData ord E a b u hlead).sys)) ≃ₗ[k]
      Alg ord E a b u hlead :=
    (Submodule.quotEquivOfEq _ _ hker).trans
      (LinearMap.quotKerEquivOfSurjective q (RingQuot.mkAlgHom_surjective k _))
  refine ⟨B₀.map (e₁.trans e₂), fun m => ?_⟩
  rw [Module.Basis.map_apply, hB₀, LinearEquiv.trans_apply]
  simp only [e₁, e₂, q, toQuot, Submodule.mkQ_apply, Submodule.Quotient.equiv_apply,
    Submodule.mapQ_apply, LinearEquiv.trans_apply, Submodule.quotEquivOfEq_mk,
    LinearMap.quotKerEquivOfSurjective_apply_mk, AlgHom.toLinearMap_apply]
  rw [LinearEquiv.coe_coe, freeAlgEquivMA_mk, toMA_single]
  rfl


/-! ## Words: appending a letter, dropping the last letter -/

omit [Nontrivial k] [DecidableEq k] in
/-- A factor `a b` of `v ++ [i]` is a factor of `v`, or it is the new last pair. -/
theorem infix_append_single {a b i : Fin n} :
    ∀ v : List (Fin n), [a, b] <:+: v ++ [i] → [a, b] <:+: v ∨ (i = b ∧ v.getLast? = some a)
  | [], h => by
    have := h.length_le
    simp at this
  | x :: v, h => by
    rw [List.cons_append, List.infix_cons_iff] at h
    rcases h with h | h
    · rw [List.cons_prefix_cons] at h
      obtain ⟨rfl, h⟩ := h
      cases v with
      | nil =>
        simp only [List.nil_append, List.cons_prefix_cons, List.nil_prefix, and_true] at h
        exact Or.inr ⟨h.symm, rfl⟩
      | cons y v =>
        simp only [List.cons_append, List.cons_prefix_cons, List.nil_prefix, and_true] at h
        subst h
        exact Or.inl (List.IsPrefix.isInfix (by simp))
    · rcases infix_append_single v h with h | ⟨hi, hl⟩
      · exact Or.inl (h.trans (List.suffix_cons x v).isInfix)
      · cases v with
        | nil => simp at hl
        | cons y v => exact Or.inr ⟨hi, by simpa using hl⟩

variable (hu : (u : k) = E a b) (hab : a ≠ b)

omit [DecidableEq k] in
theorem normal_iff (m : Monomial (Fin n)) :
    NormalFormMonomial ord (cupData ord E a b u hlead).sys m ↔ ¬ [a, b] <:+: m :=
  normalFormMonomial_iff ord E a b u hlead m

omit [DecidableEq k] in
/-- Appending `i` to a normal word `v` keeps it normal unless `v` ends in `a` and `i = b`. -/
theorem normal_append (v : NW ord E a b u hlead) (i : Fin n)
    (h : i ≠ b ∨ v.1.getLast? ≠ some a) :
    NormalFormMonomial ord (cupData ord E a b u hlead).sys (v.1 ++ [i]) := by
  rw [normal_iff]
  intro hv
  rcases infix_append_single v.1 hv with h' | ⟨hi, hl⟩
  · exact (normal_iff ord E a b u hlead v.1).1 v.2 h'
  · rcases h with h | h
    · exact h hi
    · exact h hl

/-- The normal word `v i`. -/
def app (v : NW ord E a b u hlead) (i : Fin n) (h : i ≠ b ∨ v.1.getLast? ≠ some a) :
    NW ord E a b u hlead :=
  ⟨v.1 ++ [i], normal_append ord E a b u hlead v i h⟩

/-- Dropping the last letter of a normal word keeps it normal. -/
def drop (v : NW ord E a b u hlead) : NW ord E a b u hlead :=
  ⟨v.1.dropLast, by
    rw [normal_iff]
    exact fun h => (normal_iff ord E a b u hlead v.1).1 v.2
      (h.trans (List.dropLast_prefix v.1).isInfix)⟩

/-! ## Coordinates in the normal-word basis -/

/-- The normal-word basis. -/
noncomputable def B : Module.Basis (NW ord E a b u hlead) k (Alg ord E a b u hlead) :=
  (exists_basis ord E a b u hlead hab).choose

theorem B_apply (m : NW ord E a b u hlead) : B ord E a b u hlead hab m = word ord E a b u hlead m.1 :=
  (exists_basis ord E a b u hlead hab).choose_spec m

/-- The coefficient of the normal word `m`. -/
noncomputable def coord (m : NW ord E a b u hlead) : Alg ord E a b u hlead →ₗ[k] k :=
  (Finsupp.lapply m).comp (B ord E a b u hlead hab).repr.toLinearMap

theorem coord_B (m v : NW ord E a b u hlead) :
    coord ord E a b u hlead hab m (B ord E a b u hlead hab v) = if v = m then 1 else 0 := by
  simp [coord, Finsupp.single_apply]

theorem ext_coord {y z : Alg ord E a b u hlead}
    (h : ∀ m, coord ord E a b u hlead hab m y = coord ord E a b u hlead hab m z) : y = z :=
  (B ord E a b u hlead hab).ext_elem h

/-- Two linear maps out of the cup algebra agreeing on normal words agree. -/
theorem lin_ext {M : Type*} [AddCommGroup M] [Module k M] {f g : Alg ord E a b u hlead →ₗ[k] M}
    (h : ∀ v, f (B ord E a b u hlead hab v) = g (B ord E a b u hlead hab v)) (y : Alg ord E a b u hlead) :
    f y = g y := by
  rw [(B ord E a b u hlead hab).ext h]

theorem B_mul_x (v : NW ord E a b u hlead) (i : Fin n) (h : i ≠ b ∨ v.1.getLast? ≠ some a) :
    B ord E a b u hlead hab v * x ord E a b u hlead i =
      B ord E a b u hlead hab (app ord E a b u hlead v i h) := by
  rw [B_apply, B_apply, app, word_append_single]

omit [DecidableEq k] in
theorem app_inj {v w : NW ord E a b u hlead} {i : Fin n} {h h'} :
    app ord E a b u hlead v i h = app ord E a b u hlead w i h' ↔ v = w := by
  constructor
  · intro e
    apply Subtype.ext
    have := congrArg Subtype.val e
    simpa [app] using this
  · rintro rfl; rfl

omit [DecidableEq k] in
theorem app_last (v : NW ord E a b u hlead) (i : Fin n) (h) :
    (app ord E a b u hlead v i h).1.getLast? = some i := by
  simp [app]

/-! ## Right multiplication by a generator other than `x_b` -/

theorem coord_mul_x_app {i : Fin n} (hi : i ≠ b) (w : NW ord E a b u hlead)
    (y : Alg ord E a b u hlead) :
    coord ord E a b u hlead hab (app ord E a b u hlead w i (Or.inl hi)) (y * x ord E a b u hlead i) =
      coord ord E a b u hlead hab w y :=
  lin_ext ord E a b u hlead hab
    (f := (coord ord E a b u hlead hab (app ord E a b u hlead w i (Or.inl hi))).comp
      (LinearMap.mulRight k (x ord E a b u hlead i)))
    (g := coord ord E a b u hlead hab w) (fun v => by
      simp only [LinearMap.comp_apply, LinearMap.mulRight_apply,
        B_mul_x ord E a b u hlead hab v i (Or.inl hi), coord_B, app_inj]) y

theorem coord_mul_x_ne {i : Fin n} (hi : i ≠ b) (m : NW ord E a b u hlead)
    (hm : m.1.getLast? ≠ some i) (y : Alg ord E a b u hlead) :
    coord ord E a b u hlead hab m (y * x ord E a b u hlead i) = 0 :=
  lin_ext ord E a b u hlead hab
    (f := (coord ord E a b u hlead hab m).comp (LinearMap.mulRight k (x ord E a b u hlead i)))
    (g := 0) (fun v => by
      simp only [LinearMap.comp_apply, LinearMap.mulRight_apply,
        B_mul_x ord E a b u hlead hab v i (Or.inl hi), coord_B, LinearMap.zero_apply]
      rw [if_neg]
      rintro rfl
      exact hm (app_last ord E a b u hlead v i _)) y


/-! ## Projection away from the words ending in `a`, and stripping a last letter -/

/-- `P` keeps the normal words that do not end in `a` and kills the others. -/
noncomputable def P : Alg ord E a b u hlead →ₗ[k] Alg ord E a b u hlead :=
  (B ord E a b u hlead hab).constr k fun v =>
    if v.1.getLast? = some a then 0 else B ord E a b u hlead hab v

theorem P_B (v : NW ord E a b u hlead) :
    P ord E a b u hlead hab (B ord E a b u hlead hab v) =
      if v.1.getLast? = some a then 0 else B ord E a b u hlead hab v := by
  rw [P, Module.Basis.constr_basis]

theorem coord_P (m : NW ord E a b u hlead) (y : Alg ord E a b u hlead) :
    coord ord E a b u hlead hab m (P ord E a b u hlead hab y) =
      if m.1.getLast? = some a then 0 else coord ord E a b u hlead hab m y := by
  by_cases hm : m.1.getLast? = some a
  · rw [if_pos hm]
    refine lin_ext ord E a b u hlead hab
      (f := (coord ord E a b u hlead hab m).comp (P ord E a b u hlead hab)) (g := 0) (fun v => ?_) y
    simp only [LinearMap.comp_apply, P_B, LinearMap.zero_apply]
    split_ifs with hv
    · simp
    · rw [coord_B, if_neg]; rintro rfl; exact hv hm
  · rw [if_neg hm]
    refine lin_ext ord E a b u hlead hab
      (f := (coord ord E a b u hlead hab m).comp (P ord E a b u hlead hab))
      (g := coord ord E a b u hlead hab m) (fun v => ?_) y
    simp only [LinearMap.comp_apply, P_B]
    split_ifs with hv
    · rw [map_zero, coord_B, if_neg]; rintro rfl; exact hm hv
    · rfl

theorem P_P (y : Alg ord E a b u hlead) :
    P ord E a b u hlead hab (P ord E a b u hlead hab y) = P ord E a b u hlead hab y := by
  apply ext_coord ord E a b u hlead hab
  intro m
  rw [coord_P, coord_P]
  split_ifs <;> rfl

/-- Right multiplication by `x_i`, `i ∉ {a, b}`, lands in the image of `P`. -/
theorem P_mul_x {i : Fin n} (hia : i ≠ a) (hib : i ≠ b) (y : Alg ord E a b u hlead) :
    P ord E a b u hlead hab (y * x ord E a b u hlead i) = y * x ord E a b u hlead i :=
  lin_ext ord E a b u hlead hab
    (f := (P ord E a b u hlead hab).comp (LinearMap.mulRight k (x ord E a b u hlead i)))
    (g := LinearMap.mulRight k (x ord E a b u hlead i)) (fun v => by
      simp only [LinearMap.comp_apply, LinearMap.mulRight_apply,
        B_mul_x ord E a b u hlead hab v i (Or.inl hib), P_B, app_last]
      rw [if_neg]
      simpa using hia) y

theorem coord_P_mul_x_b_app (w : NW ord E a b u hlead) (hw : w.1.getLast? ≠ some a)
    (y : Alg ord E a b u hlead) :
    coord ord E a b u hlead hab (app ord E a b u hlead w b (Or.inr hw))
        (P ord E a b u hlead hab y * x ord E a b u hlead b) =
      coord ord E a b u hlead hab w y := by
  refine lin_ext ord E a b u hlead hab
    (f := ((coord ord E a b u hlead hab (app ord E a b u hlead w b (Or.inr hw))).comp
      (LinearMap.mulRight k (x ord E a b u hlead b))).comp (P ord E a b u hlead hab))
    (g := coord ord E a b u hlead hab w) (fun v => ?_) y
  simp only [LinearMap.comp_apply, LinearMap.mulRight_apply, P_B]
  split_ifs with hv
  · rw [zero_mul, map_zero, coord_B, if_neg]; rintro rfl; exact hw hv
  · rw [B_mul_x ord E a b u hlead hab v b (Or.inr hv), coord_B, coord_B]; simp only [app_inj]

theorem coord_P_mul_x_b_ne (m : NW ord E a b u hlead) (hm : m.1.getLast? ≠ some b)
    (y : Alg ord E a b u hlead) :
    coord ord E a b u hlead hab m (P ord E a b u hlead hab y * x ord E a b u hlead b) = 0 := by
  refine lin_ext ord E a b u hlead hab
    (f := ((coord ord E a b u hlead hab m).comp
      (LinearMap.mulRight k (x ord E a b u hlead b))).comp (P ord E a b u hlead hab))
    (g := 0) (fun v => ?_) y
  simp only [LinearMap.comp_apply, LinearMap.mulRight_apply, P_B, LinearMap.zero_apply]
  split_ifs with hv
  · rw [zero_mul, map_zero]
  · rw [B_mul_x ord E a b u hlead hab v b (Or.inr hv), coord_B, if_neg]
    rintro rfl; exact hm (app_last ord E a b u hlead v b _)

/-- `D j` strips a last letter `j` from a normal word and kills the words not ending in `j`. -/
noncomputable def D (j : Fin n) : Alg ord E a b u hlead →ₗ[k] Alg ord E a b u hlead :=
  (B ord E a b u hlead hab).constr k fun v =>
    if v.1.getLast? = some j then B ord E a b u hlead hab (drop ord E a b u hlead v) else 0

theorem D_B (j : Fin n) (v : NW ord E a b u hlead) :
    D ord E a b u hlead hab j (B ord E a b u hlead hab v) =
      if v.1.getLast? = some j then B ord E a b u hlead hab (drop ord E a b u hlead v) else 0 := by
  rw [D, Module.Basis.constr_basis]

omit [Nontrivial k] [DecidableEq k] in
theorem dropLast_append_of_getLast? {v : List (Fin n)} {j : Fin n} (h : v.getLast? = some j) :
    v.dropLast ++ [j] = v := by
  have hv : v ≠ [] := by rintro rfl; simp at h
  rw [List.getLast?_eq_some_getLast hv, Option.some.injEq] at h
  rw [← h]
  exact List.dropLast_append_getLast hv

theorem D_B_mul_x (j : Fin n) (v : NW ord E a b u hlead) (h : v.1.getLast? = some j) :
    B ord E a b u hlead hab (drop ord E a b u hlead v) * x ord E a b u hlead j =
      B ord E a b u hlead hab v := by
  rw [B_apply, B_apply, ← word_append_single, drop, dropLast_append_of_getLast? h]

/-- `y = P y + D_a(y) x_a`. -/
theorem P_add_D (y : Alg ord E a b u hlead) :
    y = P ord E a b u hlead hab y + D ord E a b u hlead hab a y * x ord E a b u hlead a := by
  refine lin_ext ord E a b u hlead hab (f := LinearMap.id)
    (g := P ord E a b u hlead hab +
      (LinearMap.mulRight k (x ord E a b u hlead a)).comp (D ord E a b u hlead hab a))
    (fun v => ?_) y
  simp only [LinearMap.id_apply, LinearMap.add_apply, LinearMap.comp_apply,
    LinearMap.mulRight_apply, P_B, D_B]
  split_ifs with hv
  · rw [zero_add, D_B_mul_x ord E a b u hlead hab a v hv]
  · rw [zero_mul, add_zero]


/-! ## The relation -/

omit [DecidableEq k] in
omit [Nontrivial k] in
include hu in
/-- **The cup vanishes**: `Σ E_ij x_i x_j = 0`, so the ring model is the vacuum algebra. -/
theorem cup_eq_zero :
    ∑ i, ∑ j, E i j • (x ord E a b u hlead i * x ord E a b u hlead j) = 0 := by
  have hrel : RingQuot.mkAlgHom k (QRel (cupData ord E a b u hlead))
      ((cupData ord E a b u hlead).relMA a b) = 0 := by
    rw [QuadData.relMA, map_sub, sub_eq_zero]
    exact RingQuot.mkAlgHom_rel k (QRel.of ⟨(a, b), Set.mem_singleton _⟩)
  rw [relMA_eq ord E a b u hu hlead, map_smul] at hrel
  have hcup : RingQuot.mkAlgHom k (QRel (cupData ord E a b u hlead)) (cup E) = 0 := by
    have := congrArg (fun z => (u : k) • z) hrel
    simpa [smul_smul] using this
  rw [← hcup, cup, map_sum, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [map_smul, x, x, ← map_mul, ← ofW_append]
  rfl

/-- `ℓ_j = Σ_i E_ij x_i`, so that the relation reads `Σ_j ℓ_j x_j = 0`. -/
noncomputable def ell (j : Fin n) : Alg ord E a b u hlead := ∑ i, E i j • x ord E a b u hlead i

omit [Nontrivial k] [DecidableEq k] in
include hu in
theorem ell_rel : ∑ j, ell ord E a b u hlead j * x ord E a b u hlead j = 0 := by
  rw [← cup_eq_zero ord E a b u hlead hu, Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [ell, Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => smul_mul_assoc _ _ _

/-! ## Exactness at `Aⁿ` -/

/-- **`φ` is injective on `C`**: a tuple whose `b`-entry has no normal word ending in `a`
(`P (g b) = g b`) and with `Σ_j g_j x_j = 0` is zero. -/
theorem C_injective (g : Fin n → Alg ord E a b u hlead) (hg : P ord E a b u hlead hab (g b) = g b)
    (h0 : ∑ i, g i * x ord E a b u hlead i = 0) : g = 0 := by
  have h0' : ∀ m, ∑ i, coord ord E a b u hlead hab m (g i * x ord E a b u hlead i) = 0 :=
    fun m => by rw [← map_sum, h0, map_zero]
  funext j
  apply ext_coord ord E a b u hlead hab
  intro w
  rw [Pi.zero_apply, map_zero]
  by_cases hj : j = b
  · rw [hj]
    by_cases hw : w.1.getLast? = some a
    · rw [← hg, coord_P, if_pos hw]
    · have := h0' (app ord E a b u hlead w b (Or.inr hw))
      rw [Finset.sum_eq_single b] at this
      · rwa [← hg, coord_P_mul_x_b_app ord E a b u hlead hab w hw] at this
      · intro i _ hib
        exact coord_mul_x_ne ord E a b u hlead hab hib _ (by rw [app_last]; simpa using Ne.symm hib) _
      · simp
  · have := h0' (app ord E a b u hlead w j (Or.inl hj))
    rw [Finset.sum_eq_single j] at this
    · rwa [coord_mul_x_app ord E a b u hlead hab hj] at this
    · intro i _ hij
      by_cases hib : i = b
      · rw [hib, ← hg]
        exact coord_P_mul_x_b_ne ord E a b u hlead hab _ (by rw [app_last]; simpa using hj) _
      · exact coord_mul_x_ne ord E a b u hlead hab hib _ (by rw [app_last]; simpa using Ne.symm hij) _
    · simp

include hu in
/-- **Reduction**: every tuple is `(h ℓ_j)_j + g` with `P (g b) = g b`, when `E_bb = 0`. -/
theorem reduce (hbb : E b b = 0) (f : Fin n → Alg ord E a b u hlead) :
    ∃ h : Alg ord E a b u hlead, P ord E a b u hlead hab (f b - h * ell ord E a b u hlead b) =
      f b - h * ell ord E a b u hlead b := by
  set z := D ord E a b u hlead hab a (f b)
  refine ⟨(↑u⁻¹ : k) • z, ?_⟩
  -- `u⁻¹ E_ib = [i = a] + c i`, with `c a = c b = 0`.
  let c : Fin n → k := fun i => if i = a ∨ i = b then 0 else (↑u⁻¹ : k) * E i b
  have hc : ∀ i, (↑u⁻¹ : k) * E i b = (if i = a then 1 else 0) + c i := by
    intro i
    by_cases hia : i = a
    · subst hia; simp [c, ← hu]
    · by_cases hib : i = b
      · subst hib; simp [c, hia, hbb]
      · simp [c, hia, hib]
  have key : f b - ((↑u⁻¹ : k) • z) * ell ord E a b u hlead b =
      P ord E a b u hlead hab (f b) - ∑ i, c i • (z * x ord E a b u hlead i) := by
    have e1 : ((↑u⁻¹ : k) • z) * ell ord E a b u hlead b =
        ∑ i, ((↑u⁻¹ : k) * E i b) • (z * x ord E a b u hlead i) := by
      rw [ell, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [mul_smul_comm, smul_mul_assoc, smul_smul, mul_comm]
    rw [e1]
    simp only [hc, add_smul, Finset.sum_add_distrib, ite_smul, one_smul, zero_smul,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
    conv_lhs => rw [P_add_D ord E a b u hlead hab (f b)]
    abel
  rw [key, map_sub, P_P, map_sum]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul]
  by_cases hi : i = a ∨ i = b
  · simp [c, hi]
  · push_neg at hi
    rw [P_mul_x ord E a b u hlead hab hi.1 hi.2]

include hu hab in
/-- **Exactness at `Aⁿ`** (`E_bb = 0`): `Σ_j f_j x_j = 0` iff `f = (h ℓ_j)_j` for some `h`. -/
theorem exact_mid (hbb : E b b = 0) (f : Fin n → Alg ord E a b u hlead) :
    ∑ j, f j * x ord E a b u hlead j = 0 ↔
      ∃ h : Alg ord E a b u hlead, ∀ j, f j = h * ell ord E a b u hlead j := by
  constructor
  · intro h0
    obtain ⟨h, hP⟩ := reduce ord E a b u hlead hu hab hbb f
    refine ⟨h, fun j => ?_⟩
    have hg := C_injective ord E a b u hlead hab (fun j => f j - h * ell ord E a b u hlead j) hP (by
      simp only [sub_mul, Finset.sum_sub_distrib, h0, mul_assoc, ← Finset.mul_sum,
        ell_rel ord E a b u hlead hu, mul_zero, sub_zero])
    exact sub_eq_zero.mp (congrFun hg j)
  · rintro ⟨h, hf⟩
    simp only [hf, mul_assoc, ← Finset.mul_sum, ell_rel ord E a b u hlead hu, mul_zero]

/-! ## Exactness at `A(−2)` -/

include hab in
/-- **`ψ` is injective** when `x_c` (`c ≠ b`) is a combination `Σ_j γ_j ℓ_j`, i.e.
`Σ_j E_ij γ_j = δ_ic`. -/
theorem psi_injective {c : Fin n} (hcb : c ≠ b) (γ : Fin n → k)
    (hγ : ∀ i, ∑ j, E i j * γ j = if i = c then 1 else 0) (h : Alg ord E a b u hlead)
    (h0 : ∀ j, h * ell ord E a b u hlead j = 0) : h = 0 := by
  have hx : h * x ord E a b u hlead c = 0 := by
    have e : x ord E a b u hlead c = ∑ j, γ j • ell ord E a b u hlead j := by
      simp only [ell, Finset.smul_sum, smul_smul]
      rw [Finset.sum_comm]
      simp only [← Finset.sum_smul, mul_comm (γ _), hγ, ite_smul, one_smul, zero_smul,
        Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rw [e, Finset.mul_sum]
    simp [h0]
  apply ext_coord ord E a b u hlead hab
  intro w
  rw [map_zero, ← coord_mul_x_app ord E a b u hlead hab hcb w h, hx, map_zero]


/-! ## Exactness at `A` and at `k`: the augmentation -/

omit [Nontrivial k] [DecidableEq k] in
theorem word_nil : word ord E a b u hlead [] = 1 := by
  rw [word, ofW, show FreeMonoid.ofList ([] : List (Fin n)) = 1 from rfl, ← MonoidAlgebra.one_def,
    map_one]

omit [Nontrivial k] [DecidableEq k] in
theorem lift_ofW_zero (w : Monomial (Fin n)) :
    MonoidAlgebra.lift k (FreeMonoid (Fin n)) k (FreeMonoid.lift fun _ => (0 : k)) (ofW w) =
      if w = [] then 1 else 0 := by
  rw [ofW, MonoidAlgebra.lift_single, one_smul, FreeMonoid.lift_apply, FreeMonoid.toList_ofList]
  cases w with
  | nil => simp
  | cons i w => simp

/-- The augmentation `ε : A → k`, `x_i ↦ 0`. -/
noncomputable def aug : Alg ord E a b u hlead →ₐ[k] k :=
  RingQuot.liftAlgHom k ⟨MonoidAlgebra.lift k (FreeMonoid (Fin n)) k (FreeMonoid.lift fun _ => 0),
    by
      rintro _ _ ⟨p⟩
      show _ = MonoidAlgebra.lift k (FreeMonoid (Fin n)) k (FreeMonoid.lift fun _ => 0)
        (-((↑u⁻¹ : k) • rest E a b))
      rw [lift_ofW_zero, map_neg, map_smul, rest, map_sum]
      simp [lift_ofW_zero]⟩

omit [Nontrivial k] [DecidableEq k] in
theorem aug_word (w : Monomial (Fin n)) :
    aug ord E a b u hlead (word ord E a b u hlead w) = if w = [] then 1 else 0 := by
  rw [aug, word, RingQuot.liftAlgHom_mkAlgHom_apply]
  exact lift_ofW_zero w

omit [Nontrivial k] [DecidableEq k] in
theorem aug_x (i : Fin n) : aug ord E a b u hlead (x ord E a b u hlead i) = 0 := by
  rw [show x ord E a b u hlead i = word ord E a b u hlead [i] from rfl, aug_word]
  simp

/-- `y = ε(y) · 1 + Σ_j D_j(y) x_j`. -/
theorem aug_decomp (y : Alg ord E a b u hlead) :
    y = algebraMap k _ (aug ord E a b u hlead y) +
      ∑ j, D ord E a b u hlead hab j y * x ord E a b u hlead j := by
  suffices h : (LinearMap.id : Alg ord E a b u hlead →ₗ[k] Alg ord E a b u hlead) y =
      ((Algebra.linearMap k (Alg ord E a b u hlead)).comp (aug ord E a b u hlead).toLinearMap +
        ∑ j, (LinearMap.mulRight k (x ord E a b u hlead j)).comp (D ord E a b u hlead hab j)) y by
    simp only [LinearMap.id_apply, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.coeFn_sum,
      Finset.sum_apply, LinearMap.mulRight_apply, AlgHom.toLinearMap_apply,
      Algebra.linearMap_apply] at h ⊢
    exact h
  suffices h : (LinearMap.id : Alg ord E a b u hlead →ₗ[k] Alg ord E a b u hlead) y =
      ((Algebra.linearMap k (Alg ord E a b u hlead)).comp (aug ord E a b u hlead).toLinearMap +
        ∑ j, (LinearMap.mulRight k (x ord E a b u hlead j)).comp (D ord E a b u hlead hab j)) y by
    simp only [LinearMap.id_apply, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.coeFn_sum,
      Finset.sum_apply, LinearMap.mulRight_apply, AlgHom.toLinearMap_apply,
      Algebra.linearMap_apply] at h ⊢
    exact h
  refine lin_ext ord E a b u hlead hab (f := LinearMap.id)
    (g := (Algebra.linearMap k (Alg ord E a b u hlead)).comp (aug ord E a b u hlead).toLinearMap +
      ∑ j, (LinearMap.mulRight k (x ord E a b u hlead j)).comp (D ord E a b u hlead hab j))
    (fun v => ?_) y
  simp only [LinearMap.id_apply, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.coeFn_sum,
    Finset.sum_apply, LinearMap.mulRight_apply, AlgHom.toLinearMap_apply, Algebra.linearMap_apply,
    D_B]
  rw [show aug ord E a b u hlead (B ord E a b u hlead hab v) = if v.1 = [] then 1 else 0 by
    rw [B_apply, aug_word]]
  rcases hv : v.1.getLast? with _ | l
  · have h0 : v.1 = [] := List.getLast?_eq_none_iff.mp hv
    simp only [h0, if_true, map_one, reduceCtorEq, if_false, zero_mul, Finset.sum_const_zero,
      add_zero]
    rw [B_apply, h0]
    exact word_nil ord E a b u hlead
  · have hne : v.1 ≠ [] := by rintro h; rw [h] at hv; simp at hv
    rw [if_neg hne, map_zero, zero_add, Finset.sum_eq_single l]
    · rw [if_pos rfl, D_B_mul_x ord E a b u hlead hab l v hv]
    · intro j _ hjl
      rw [if_neg (by simpa using Ne.symm hjl), zero_mul]
    · simp

include hab in
/-- **Exactness at `A`**: the kernel of `ε` is `Σ_j A x_j`. -/
theorem exact_low (y : Alg ord E a b u hlead) :
    aug ord E a b u hlead y = 0 ↔ ∃ f : Fin n → Alg ord E a b u hlead,
      y = ∑ j, f j * x ord E a b u hlead j := by
  constructor
  · intro hy
    refine ⟨fun j => D ord E a b u hlead hab j y, ?_⟩
    conv_lhs => rw [aug_decomp ord E a b u hlead hab y, hy, map_zero, zero_add]
  · rintro ⟨f, rfl⟩
    simp [aug_x]

omit [Nontrivial k] [DecidableEq k] in
/-- **Exactness at `k`**: `ε` is onto. -/
theorem aug_surjective : Function.Surjective (aug ord E a b u hlead) :=
  fun r => ⟨algebraMap k _ r, (aug ord E a b u hlead).commutes r⟩

/-! ## The Koszul complex is a resolution -/

/-- Exactness of `0 → A --ψ--> Aⁿ --φ--> A --ε--> k → 0` at every term. -/
def KoszulExact : Prop :=
  (∀ h : Alg ord E a b u hlead, (∀ j, h * ell ord E a b u hlead j = 0) → h = 0) ∧
    (∀ f : Fin n → Alg ord E a b u hlead, ∑ j, f j * x ord E a b u hlead j = 0 ↔
      ∃ h, ∀ j, f j = h * ell ord E a b u hlead j) ∧
    (∀ y : Alg ord E a b u hlead, aug ord E a b u hlead y = 0 ↔
      ∃ f : Fin n → Alg ord E a b u hlead, y = ∑ j, f j * x ord E a b u hlead j) ∧
    Function.Surjective (aug ord E a b u hlead)

include hu hab in
/-- **The cup algebra is Koszul.** With `x_a x_b` the leading word (`E_ab` a unit, `a ≠ b`),
`E_bb = 0`, and `x_c` (`c ≠ b`) a combination of the `ℓ_j`, the complex
`0 → A --ψ--> Aⁿ --φ--> A --ε--> k → 0` is exact at every term. -/
theorem koszul (hbb : E b b = 0) {c : Fin n} (hcb : c ≠ b) (γ : Fin n → k)
    (hγ : ∀ i, ∑ j, E i j * γ j = if i = c then 1 else 0) :
    KoszulExact ord E a b u hlead :=
  ⟨psi_injective ord E a b u hlead hab hcb γ hγ, exact_mid ord E a b u hlead hu hab hbb,
    exact_low ord E a b u hlead hab, aug_surjective ord E a b u hlead⟩

/-! ## Instances: an isotropic pair, and the quantum plane

The paper's cup is `E = τ(coev)`, any invertible `E`. The hypotheses of `koszul` hold as soon as
two generators `x_a, x_b` are isotropic (`E_aa = E_bb = 0`) and pair to a unit `E_ab`: put `a`
on top and `b` second in a degree-lexicographic order. The condition on `x_a` is then column `a`
of a right inverse of `E`, so it holds for every invertible `E`; only that column is needed. -/

/-- Generator ranks with `a` on top and `b` second. -/
def pairRank (a b : Fin n) (i : Fin n) : ℕ :=
  if i = a then n + 1 else if i = b then n else i.val

theorem pairRank_injective (a b : Fin n) : Function.Injective (pairRank a b) := by
  intro i j h
  have := i.isLt; have := j.isLt
  unfold pairRank at h
  split_ifs at h <;> first | (subst_vars; rfl) | omega

/-- Degree-lexicographic order with `a` on top and `b` second. -/
noncomputable def pairOrder (a b : Fin n) : AdmissibleOrder (Fin n) :=
  mkDegLexOrder (pairRank a b) (pairRank_injective a b)

omit [Nontrivial k] [DecidableEq k] in
theorem pair_hlead (haa : E a a = 0) (hab : a ≠ b) :
    ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → (pairOrder a b).lt [i, j] [a, b] := by
  intro i j hij hne
  right
  refine ⟨rfl, ?_⟩
  by_cases hi : i = a
  · have hja : j ≠ a := fun h => hij (by rw [hi, h]; exact haa)
    have hjb : j ≠ b := fun h => hne (by rw [hi, h])
    rw [hi]
    refine List.Lex.cons (List.Lex.rel ?_)
    have := j.isLt
    simp only [pairRank, if_neg hja, if_neg hjb, if_neg (Ne.symm hab), if_true]
    omega
  · refine List.Lex.rel ?_
    have := i.isLt
    simp only [pairRank, if_neg hi, if_true]
    split_ifs <;> omega

/-- **Koszul for an isotropic pair.** If `E_aa = E_bb = 0`, `E_ab` is a unit (`a ≠ b`), and
`x_a` is a combination of the `ℓ_j` (column `a` of a right inverse of `E`), the cup algebra is
Koszul, over any commutative ring. -/
theorem koszul_isotropic (hab : a ≠ b) (haa : E a a = 0) (hbb : E b b = 0)
    (hu : (u : k) = E a b) (γ : Fin n → k)
    (hγ : ∀ i, ∑ j, E i j * γ j = if i = a then 1 else 0) :
    KoszulExact (pairOrder a b) E a b u (pair_hlead E a b haa hab) :=
  koszul (pairOrder a b) E a b u _ hu hab hbb hab γ hγ

/-- The quantum plane's cup, `x₀x₁ − q x₁x₀`. -/
def qPlane (q : k) : Fin 2 → Fin 2 → k := ![![0, 1], ![-q, 0]]

/-- **The quantum plane is Koszul**, for every `q` (unit or not) over every nontrivial
commutative ring. -/
theorem koszul_quantumPlane (q : k) :
    KoszulExact (pairOrder 0 1) (qPlane q) 0 1 1
      (pair_hlead (qPlane q) 0 1 (by simp [qPlane]) (by decide)) :=
  koszul_isotropic (qPlane q) 0 1 1 (by decide) (by simp [qPlane]) (by simp [qPlane])
    (by simp [qPlane]) ![0, 1] (fun i => by fin_cases i <;> simp [qPlane, Fin.sum_univ_two])

end QOU.BraidsAndKnots.CupKoszul
