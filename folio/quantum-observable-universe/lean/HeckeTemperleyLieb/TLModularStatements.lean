import HeckeTemperleyLieb.TLGluedModularRoot
import MathlibExt.RibbonScaledTwist

/-!
# The observable modular category, in one statement

`observable_mtc_modular` states every item of the page `observable-mtc-modular`, over a commutative
ring and with `N = k + 2`, `q = -A²`, for both twists of the category.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory MathlibExt.RibbonTrace
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal

variable {K : Type*} [CommRing K] {k : ℕ} {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {A ι : K}

/-- **The Temperley–Lieb ribbon category at a root of unity is modular**, over every commutative ring
in which `[1], …, [k + 1]` and `2 (k + 2)` are units, `[k + 2] = 0` and `(-A²)^{k+2} = -1`.
(0) The objects `V_0, …, V_k` are a modular family. (1) The endomorphisms of `V_i` are the scalars and
there are no other morphisms between two of them. (2) `V_i` is isomorphic to its dual and has the
dimension `[i + 1]` in the quantum integers of `A²`. (3) The identity of every object is a sum of
morphisms through the `V_i`. (4) The Hopf link of `V_i` and `V_j` is `(-1)^{ij} [(i + 1)(j + 1)]`, and the
square of this matrix, times `(A² - A⁻²)²`, is `-2 (k + 2)` times the identity. (5) For `k ≥ 1` the double
braiding of `V_1` with itself is not the identity. -/
theorem modular_of_units [Nontrivial K] (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (hA : IsUnit A)
    (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (k + 2) = 0)
    (hz : (-A ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    let V : Fin (k + 1) → TLMonObj T hε := fun i => obj T hε hU i (by omega)
    let S : Fin (k + 1) → Fin (k + 1) → K := fun i j => (-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1))
    MathlibExt.IsModularFamily K V ∧
    ((∀ i, Function.Bijective fun r : K => r • 𝟙 (V i)) ∧ ∀ i j, i ≠ j → ∀ f : V i ⟶ V j, f = 0) ∧
    (∀ i, Nonempty (V i ≅ (V i)ᘁ) ∧ dimR (V i) = qint δ (i + 1) • 𝟙 (𝟙_ (TLMonObj T hε))) ∧
    (∀ X : TLMonObj T hε, 𝟙 X ∈ MathlibExt.factoring V X) ∧
    ((∀ i j, sR (V i) (V j) = S i j • 𝟙 (𝟙_ (TLMonObj T hε))) ∧
      ∀ i m, (A ^ 2 - Ring.inverse A ^ 2) ^ 2 * ∑ j, S i j * S j m
        = if i = m then -(2 * ((k : K) + 2)) else 0) ∧
    (1 ≤ k → (β_ (strand T hε) (strand T hε)).hom ≫ (β_ (strand T hε) (strand T hε)).hom ≠ 𝟙 _) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel _ hA, one_pow]
  have hd : IsUnit (A ^ 2 - Ring.inverse A ^ 2) := isUnit_sub huw (hδ ▸ h0) hℓ
  refine ⟨hM, ⟨hM.simple, fun i j hij f => hM.hom_eq_zero hij f⟩,
    fun i => ⟨nonempty_dual hU hA hδ hι hd i (by omega), dimR_obj hU hA hδ hι i (by omega)⟩,
    id_mem_factoring_all hU h0, ⟨fun i j => sR_obj hU hA hδ hι i j (by omega) (by omega), fun i m => ?_⟩,
    fun hk => braiding_sq_ne hU hA hδ hι hk h0 hz hℓ⟩
  have h := sum_S huw hz (hδ ▸ hU) (hδ ▸ h0) hℓ (i := i) (m := m) (by omega) (by omega)
  rw [← hδ, Finset.sum_range] at h
  simpa only [Fin.ext_iff] using h

/-- The sign `(-1)^n` of an object cut out of `n` strands. -/
def strandSign (P : TLMonObj T hε) : K := (-1) ^ (P.X.a + 1)

theorem strandSign_sq (P : TLMonObj T hε) : strandSign P * strandSign P = 1 := by
  rw [strandSign, ← mul_pow, neg_one_mul, neg_neg, one_pow]

theorem strandSign_vpow' (n : ℕ) : strandSign (Vpow' T hε n) = (-1) ^ (n + 1) := by
  have h : (Vpow' T hε n).X.a = n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      show 0 + (Vpow' T hε n).X.a + 1 = n + 1
      rw [ih, zero_add]
  rw [strandSign, h]

/-- The parity of the number of strands is a scalar grading: there are no morphisms between objects of
different parity. -/
theorem scalarGrading_strandSign :
    MathlibExt.ScalarGrading (TLMonObj T hε) (strandSign (T := T) (hε := hε)) where
  unit P := (isUnit_one.neg).pow _
  natural {P Q} f := by
    by_cases h : P.X.a % 2 = Q.X.a % 2
    · have : strandSign P = strandSign Q := by
        rw [strandSign, strandSign, neg_one_pow_eq_pow_mod_two, neg_one_pow_eq_pow_mod_two (Q.X.a + 1)]
        congr 1
        omega
      rw [this]
    · have : f = 0 := TLMonHom.ext (hom_eq_zero_of_parity h f.f)
      rw [this, smul_zero, smul_zero]
  one := by show ((-1 : K)) ^ (1 + 1) = 1; norm_num
  tensor P Q := by
    show ((-1 : K)) ^ (P.X.a + Q.X.a + 1 + 1) = (-1) ^ (P.X.a + 1) * (-1) ^ (Q.X.a + 1)
    rw [← pow_add]
    congr 1
    omega
  dual P := strandSign_vpow' P.X.a

theorem strandSign_obj (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) :
    ∀ (i : ℕ) (hi : i ≤ k + 1), strandSign (obj T hε hU i hi) = (-1) ^ i
  | 0, _ => by show ((-1 : K)) ^ (1 + 1) = (-1) ^ 0; norm_num
  | _ + 1, _ => rfl

/-- **`observable_mtc_modular`**, every item, with `N = k + 2`, `q = -A²`, `q + q⁻¹ = -δ` and
`[n] = qint (-δ) n`.
(a) The twist of `V_1` is `ι A³`, and `(-1)^n θ` on `n` strands is a second twist for the same braiding,
with `-ι A³` on `V_1`. For `A = -ι t`, so that `q = t²`, these two numbers are `-t³` and `t³`.
(b) If `2 N` is a unit and `q` is a root of the cyclotomic polynomial of order `2 N`, then
`[1], …, [N - 1]` are units, `[N] = 0` and `q^N = -1`.
(c) Under the conditions of (b), with the first twist: the objects `V_0, …, V_{N-2}` are a modular family;
the endomorphisms of `V_i` are the scalars and there are no other morphisms between two of them; `V_i` is
isomorphic to its dual and has the dimension `(-1)^i [i + 1]`; the identity of every object is a sum of
morphisms through the `V_i`; the Hopf link of `V_i` and `V_j` is `S i j = (-1)^{i+j} [(i + 1)(j + 1)]`, and
`(q - q⁻¹)² S²` is `-2 N`; for `N ≥ 3` the double braiding of `V_1` with itself is not the identity.
(d) With the second twist the family is modular too, and the dimensions and Hopf links are the same
without the signs. -/
theorem observable_mtc_modular [Nontrivial K] (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)
    (hι : ι ^ 2 = -1) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI R₁ := ribbonCategory (T := T) (hε := hε) hA hδ hι
    letI R₂ := (scalarGrading_strandSign (T := T) (hε := hε)).ribbon (hC := R₁)
    (R₁.twist (strand T hε) = (ι * A ^ 3) • 𝟙 _ ∧ R₂.twist (strand T hε) = (-(ι * A ^ 3)) • 𝟙 _) ∧
    ((Polynomial.cyclotomic (2 * (k + 2)) K).IsRoot (-A ^ 2) → IsUnit (2 * ((k : K) + 2)) →
      (∀ j ≤ k, IsUnit (qint δ (j + 1))) ∧ qint δ (k + 2) = 0 ∧ (-A ^ 2) ^ (k + 2) = -1) ∧
    ∀ hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)), qint δ (k + 2) = 0 → (-A ^ 2) ^ (k + 2) = -1 →
      IsUnit (2 * ((k : K) + 2)) →
    let V : Fin (k + 1) → TLMonObj T hε := fun i => obj T hε hU i (by omega)
    let S : Fin (k + 1) → Fin (k + 1) → K := fun i j => (-1) ^ ((i : ℕ) + j) * qint (-δ) ((i + 1) * (j + 1))
    ((letI := R₁; MathlibExt.IsModularFamily K V) ∧
      ((∀ i, Function.Bijective fun r : K => r • 𝟙 (V i)) ∧ ∀ i j, i ≠ j → ∀ f : V i ⟶ V j, f = 0) ∧
      (∀ i, Nonempty (V i ≅ (V i)ᘁ) ∧ @dimR (TLMonObj T hε) _ _ _ _ R₁ (V i)
        = ((-1) ^ (i : ℕ) * qint (-δ) (i + 1)) • 𝟙 (𝟙_ (TLMonObj T hε))) ∧
      (∀ X : TLMonObj T hε, 𝟙 X ∈ MathlibExt.factoring V X) ∧
      ((∀ i j, @sR (TLMonObj T hε) _ _ _ _ R₁ (V i) (V j) = S i j • 𝟙 (𝟙_ (TLMonObj T hε))) ∧
        ∀ i m, (A ^ 2 - Ring.inverse A ^ 2) ^ 2 * ∑ j, S i j * S j m
          = if i = m then -(2 * ((k : K) + 2)) else 0) ∧
      (1 ≤ k → (β_ (strand T hε) (strand T hε)).hom ≫ (β_ (strand T hε) (strand T hε)).hom ≠ 𝟙 _)) ∧
    (letI := R₂; MathlibExt.IsModularFamily K V) ∧
    (∀ i, @dimR (TLMonObj T hε) _ _ _ _ R₂ (V i) = qint (-δ) (i + 1) • 𝟙 (𝟙_ (TLMonObj T hε))) ∧
    ∀ i j, @sR (TLMonObj T hε) _ _ _ _ R₂ (V i) (V j)
      = qint (-δ) ((i + 1) * (j + 1)) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI R₁ := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have hG := scalarGrading_strandSign (T := T) (hε := hε)
  have hs : ∀ n : ℕ, ((-1 : K)) ^ n * (-1) ^ n = 1 := fun n => by
    rw [← mul_pow, neg_one_mul, neg_neg, one_pow]
  refine ⟨⟨mTwist_strand hA hδ hι, ?_⟩, ?_, ?_⟩
  · show strandSign (strand T hε) • mTwist hA hδ hι (strand T hε) = _
    rw [mTwist_strand, smul_smul]
    show (((-1 : K)) ^ (0 + 1) * _) • _ = _
    rw [zero_add, pow_one, neg_one_mul]
  · intro hζ hℓ
    subst hδ
    exact qint_of_cyclotomic hA hζ hℓ
  · intro hU h0 hz hℓ V S
    obtain ⟨m1, m2, m3, m4, ⟨m5, m6⟩, m7⟩ :=
      modular_of_units (T := T) (hε := hε) (A := A) (ι := ι) hU hA hδ hι h0 hz hℓ
    have hd : ∀ i : ℕ, qint δ (i + 1) = (-1) ^ i * qint (-δ) (i + 1) := fun i => by
      rw [qint_neg', ← mul_assoc, ← pow_add, show i + (i + 1 + 1) = 2 * (i + 1) by ring, pow_mul,
        neg_one_sq, one_pow, one_mul]
    have hS : ∀ i j : Fin (k + 1),
        (-1) ^ ((i : ℕ) * j) * qint δ (((i : ℕ) + 1) * ((j : ℕ) + 1)) = S i j := fun i j => by
      show _ = (-1) ^ ((i : ℕ) + j) * qint (-δ) (((i : ℕ) + 1) * ((j : ℕ) + 1))
      rw [show ((i : ℕ) + 1) * ((j : ℕ) + 1) = ((i : ℕ) * j + (i + j)) + 1 by ring, hd, pow_add,
        ← mul_assoc, ← mul_assoc, hs, one_mul]
    have hχ : ∀ i : Fin (k + 1), strandSign (V i) = (-1 : K) ^ (i : ℕ) := fun i =>
      strandSign_obj (T := T) (hε := hε) hU i (by omega)
    simp only [hS] at m5 m6
    refine ⟨⟨m1, m2, fun i => ⟨(m3 i).1, by rw [← hd]; exact (m3 i).2⟩, m4, ⟨m5, m6⟩, m7⟩,
      hG.isModularFamily m1, fun i => ?_, fun i j => ?_⟩
    · refine (hG.dimR_eq (V i)).trans ?_
      rw [show dimR (V i) = _ from (m3 i).2, smul_smul, hχ, hd, ← mul_assoc, hs, one_mul]
    · refine (hG.sR_eq (V i) (V j)).trans ?_
      rw [show sR (V i) (V j) = _ from m5 i j, smul_smul, hχ, hχ, ← pow_add]
      show ((-1) ^ ((i : ℕ) + j) * ((-1) ^ ((i : ℕ) + j) * _)) • _ = _
      rw [← mul_assoc, hs, one_mul]

end QOU.HeckeTemperleyLieb.TLGluedBraided
