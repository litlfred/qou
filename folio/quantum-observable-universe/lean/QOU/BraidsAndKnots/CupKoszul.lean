import QOU.BraidsAndKnots.CupAlgebraHilbertInstance
import QOU.GrobnerShirshov.SplayIntegration
import UGB.GrobnerShirshov.AlgOps
import MathlibExt.CupKoszulAbstract

/-!
# The cup algebra is Koszul at every rank

The vacuum algebra `A = k⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)` over a commutative ring `k`, presented
with the rewriting rule `x_a x_b ↦ −E_ab⁻¹ Σ_{(i,j) ≠ (a,b)} E_ij x_i x_j`
(`CupAlgebraHilbertInstance.cupData`: `a ≠ b`, `E_ab` a unit, `x_a x_b` the leading word). Write
`ℓ_j = Σ_i E_ij x_i`. The Koszul complex

`0 → A --ψ--> Aⁿ --φ--> A --ε--> k → 0`,  `ψ h = (h ℓ_j)_j`,  `φ f = Σ_j f_j x_j`,

is exact at every term when `E_bb = 0` and some `x_c` (`c ≠ b`) is a combination of the `ℓ_j`
(`koszul`). This file supplies the ring model `RingQuot (QRel cupData)`, its generators, the
relation, the augmentation, and the basis of words with no factor `a b` (from the Gröbner basis,
`QuadData.exists_ringQuot_basis`). The exactness argument is the ring-level, field-free
`CupAlgebra.Koszul.koszul`.

`koszul_isotropic` covers every cup with an isotropic pair `E_aa = E_bb = 0`, `E_ab` a unit, and
`koszul_quantumPlane` the quantum plane at every `q`.
-/

namespace QOU.BraidsAndKnots.CupKoszul

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.Quadratic QOU.BraidsAndKnots.CupAlgebraHilbertInstance Finset Module
open CupAlgebra.Koszul (Data KoszulExact)

variable {n : ℕ} {k : Type*} [CommRing k] (ord : AdmissibleOrder (Fin n))
  (E : Fin n → Fin n → k) (a b : Fin n) (u : kˣ)
  (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b])

/-! ## The ring model -/

/-- The cup algebra as a ring quotient of Mathlib's free monoid algebra. -/
abbrev Alg := RingQuot (QRel (cupData ord E a b u hlead))

/-- The generator `x_i`. -/
noncomputable def x (i : Fin n) : Alg ord E a b u hlead :=
  RingQuot.mkAlgHom k (QRel (cupData ord E a b u hlead)) (ofW [i])

/-- The class of a word is the product of its letters. -/
theorem mk_ofW (w : Monomial (Fin n)) :
    RingQuot.mkAlgHom k (QRel (cupData ord E a b u hlead)) (ofW w) =
      (w.map (x ord E a b u hlead)).prod := by
  induction w with
  | nil => rw [ofW_nil, map_one, List.map_nil, List.prod_nil]
  | cons i w ih =>
    rw [show (i :: w) = [i] ++ w from rfl, ofW_append, map_mul, ih]
    rfl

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

theorem aug_x (i : Fin n) : aug ord E a b u hlead (x ord E a b u hlead i) = 0 := by
  rw [aug, x, RingQuot.liftAlgHom_mkAlgHom_apply]
  exact lift_ofW_zero [i]

variable (hu : (u : k) = E a b) (hab : a ≠ b)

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

variable [Nontrivial k] [DecidableEq k]

include hab in
/-- **The words with no factor `a b` are a basis of the cup algebra.** -/
theorem exists_basis :
    ∃ B : Basis (CupAlgebra.Koszul.NW a b) k (Alg ord E a b u hlead),
      ∀ m, B m = (m.1.map (x ord E a b u hlead)).prod := by
  obtain ⟨B₀, hB₀⟩ := (cupData ord E a b u hlead).exists_ringQuot_basis
    (CupOneRelationBasis.normalFormBasis_one (cupData ord E a b u hlead) hab rfl)
  refine ⟨B₀.reindex (Equiv.subtypeEquivRight (normalFormMonomial_iff ord E a b u hlead)),
    fun m => ?_⟩
  rw [Basis.reindex_apply, hB₀, mk_ofW]
  rfl

/-- The cup algebra with its data for `CupAlgebra.Koszul`. -/
noncomputable def data : Data k (Alg ord E a b u hlead) n where
  x := x ord E a b u hlead
  E := E
  a := a
  b := b
  u := u
  hu := hu
  hab := hab
  hcup := cup_eq_zero ord E a b u hlead hu
  B := (exists_basis ord E a b u hlead hab).choose
  hB := (exists_basis ord E a b u hlead hab).choose_spec
  ε := aug ord E a b u hlead
  hε := aug_x ord E a b u hlead

/-- **The cup algebra is Koszul.** With `x_a x_b` the leading word (`E_ab` a unit, `a ≠ b`),
`E_bb = 0`, and `x_c` (`c ≠ b`) a combination of the `ℓ_j`, the complex
`0 → A --ψ--> Aⁿ --φ--> A --ε--> k → 0` is exact at every term. -/
theorem koszul (hbb : E b b = 0) {c : Fin n} (hcb : c ≠ b) (γ : Fin n → k)
    (hγ : ∀ i, ∑ j, E i j * γ j = if i = c then 1 else 0) :
    KoszulExact (data ord E a b u hlead hu hab) :=
  CupAlgebra.Koszul.koszul _ hbb hcb γ hγ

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
    KoszulExact (data (pairOrder a b) E a b u (pair_hlead E a b haa hab) hu hab) :=
  koszul (pairOrder a b) E a b u _ hu hab hbb hab γ hγ

/-- The quantum plane's cup, `x₀x₁ − q x₁x₀`. -/
def qPlane (q : k) : Fin 2 → Fin 2 → k := ![![0, 1], ![-q, 0]]

/-- **The quantum plane is Koszul**, for every `q` (unit or not) over every nontrivial
commutative ring. -/
theorem koszul_quantumPlane (q : k) :
    KoszulExact (data (pairOrder 0 1) (qPlane q) 0 1 1
      (pair_hlead (qPlane q) 0 1 (by simp [qPlane]) (by decide)) (by simp [qPlane]) (by decide)) :=
  koszul_isotropic (qPlane q) 0 1 1 (by decide) (by simp [qPlane]) (by simp [qPlane])
    (by simp [qPlane]) ![0, 1] (fun i => by fin_cases i <;> simp [qPlane, Fin.sum_univ_two])

end QOU.BraidsAndKnots.CupKoszul
