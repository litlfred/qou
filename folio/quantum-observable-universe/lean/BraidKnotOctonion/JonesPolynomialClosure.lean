import BraidKnotOctonion.JonesMarkovTraceAllStrands
import BraidKnotOctonion.StateSumMarkovTrace
import HeckeTemperleyLieb.LinkDiagramBraidMarkov

/-!
# The Markov trace of a braid is the Jones polynomial of its closure

Fix a unit `q` for which every `1 - q^m`, `m ≠ 0`, is a unit. `IsJones q V` says that a function `V`
on link diagrams has the defining properties of the Jones polynomial at `t = q⁻²`, `√t = -q⁻¹`: it
is invariant under the Reidemeister moves, it is `1` on the unknot, and closed braids that differ in
one crossing satisfy `q² V₊ - q⁻² V₋ = (q - q⁻¹) V₀`.

* `jones_eq_trace`: every such `V` is `[2]^m q^{-2w} tr(β)` on the closure of a braid `β` on `m + 1`
  strands with exponent sum `w`, where `tr` is the Markov trace at `z = q³/(q²+1)`.
* `isJones_stateSum`: such a `V` exists, namely the state sum of the quantum `sl₂` vertex model,
  divided by `[2]` and by the framing factor. `value_skein` and `stateSum_skein` are its skein
  relation at a crossing of an arbitrary diagram.
* `jones_markov_trace_closure`: both statements together with `jones_markov_trace`.

Markov's theorem is not used. It would be needed to show that a function of braids is a function of
their closures; here `V` is a function of diagrams from the start.

## The argument

Put `u(β) = q^{2w} V(closure of β)`. The skein relation becomes `u(β σ γ) - u(β σ⁻¹ γ) =
(q - q⁻¹) u(β γ)`, and the closure does not change under the relations of the braid group, so on
positive words `u` respects the relations of the Hecke algebra and is a linear functional on it
(`exists_functional`). Conjugate braids have equivalent closures, so the functional is cyclic. The two
stabilisations do not change the closure, so a positive one multiplies `u` by `q²`; and the skein
relation at the added crossing gives `[2]` for an added strand. So `u/[2]^m` is a Markov trace with
`z = q²/[2]`, and there is only one.

## Base ring (§7c)

`[CommRing R]`, `q : Rˣ`; `GenericUnits q` where the uniqueness of the trace is used.

LaTeX label: `thm:jones-markov-trace`

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [turaev1988] Turaev, "The Yang–Baxter equation and invariants of links", Invent. Math. 92
-/

namespace QOU.SchurWeyl.JonesPolynomialClosure

open PLDiagram QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.JonesMarkovTrace HeckeInclusion
open QOU.Torsion.MassTraceMarkov (signedLength)

variable {R : Type*} [CommRing R]

/-! ## Words in the Hecke algebra -/

section Words

variable (q qi : R) {n : ℕ}

/-- The image of a letter: `σ_i` for a positive crossing, `σ_i - (q - q⁻¹) = σ_i⁻¹` for a negative
one. -/
def heckeLetter (x : Fin n × Bool) : Hecke R q qi n :=
  if x.2 then Hecke.σ R q qi n x.1 else Hecke.σ R q qi n x.1 - (q - qi) • 1

/-- The image of a braid word in the Hecke algebra. -/
def heckeWord (w : List (Fin n × Bool)) : Hecke R q qi n := (w.map (heckeLetter q qi)).prod

@[simp] theorem heckeWord_nil : heckeWord q qi ([] : List (Fin n × Bool)) = 1 := rfl

@[simp] theorem heckeWord_cons (x : Fin n × Bool) (w : List (Fin n × Bool)) :
    heckeWord q qi (x :: w) = heckeLetter q qi x * heckeWord q qi w := rfl

theorem heckeWord_append (u v : List (Fin n × Bool)) :
    heckeWord q qi (u ++ v) = heckeWord q qi u * heckeWord q qi v := by
  simp [heckeWord]

/-- The word with one more strand. -/
def up (w : List (Fin n × Bool)) : List (Fin (n + 1) × Bool) :=
  w.map fun x => (x.1.castSucc, x.2)

theorem heckeWord_up (w : List (Fin n × Bool)) :
    heckeWord q qi (up w) = heckeIncl R q qi n (heckeWord q qi w) := by
  induction w with
  | nil => simp [up]
  | cons x w ih =>
    rw [heckeWord_cons, map_mul, ← ih]
    show heckeLetter q qi (x.1.castSucc, x.2) * _ = _
    congr 1
    rcases x with ⟨i, _ | _⟩ <;> simp [heckeLetter]

/-- The skein relation in the Hecke algebra. -/
theorem heckeWord_skein (u v : List (Fin n × Bool)) (i : Fin n) :
    heckeWord q qi (u ++ (i, true) :: v) - heckeWord q qi (u ++ (i, false) :: v)
      = (q - qi) • heckeWord q qi (u ++ v) := by
  simp [heckeWord_append, heckeLetter, sub_mul, mul_sub]

/-- The positive word spelled by a list of generators. -/
def pos (w : List (Fin n)) : List (Fin n × Bool) := w.map fun i => (i, true)

theorem pos_append (u v : List (Fin n)) : pos (u ++ v) = pos u ++ pos v := by simp [pos]

end Words

/-! ## Linear functionals on the Hecke algebra from functions on positive words -/

section Functional

open FreeAlgebra

variable {n : ℕ}

/-- The monomial of a positive word in the free algebra. -/
def mono (w : List (Fin n)) : FreeAlgebra R (Fin n) := (w.map (ι R)).prod

theorem mono_append (u v : List (Fin n)) :
    mono (R := R) (u ++ v) = mono u * mono v := by simp [mono]

theorem equiv_mono (w : List (Fin n)) :
    equivMonoidAlgebraFreeMonoid (mono (R := R) w)
      = MonoidAlgebra.single (FreeMonoid.ofList w) 1 := by
  induction w with
  | nil => simp [mono, MonoidAlgebra.one_def]
  | cons i w ih =>
    have : mono (R := R) (i :: w) = ι R i * mono w := rfl
    rw [this, map_mul, ih]
    simp [equivMonoidAlgebraFreeMonoid, MonoidAlgebra.of_apply, MonoidAlgebra.single_mul_single,
      FreeMonoid.ofList_cons]

/-- Linear maps out of the free algebra agree when they agree on monomials. -/
theorem mono_ext {M : Type*} [AddCommMonoid M] [Module R M] {L L' : FreeAlgebra R (Fin n) →ₗ[R] M}
    (h : ∀ w, L (mono w) = L' (mono w)) : L = L' := by
  have e : L ∘ₗ equivMonoidAlgebraFreeMonoid.symm.toLinearMap
      = L' ∘ₗ equivMonoidAlgebraFreeMonoid.symm.toLinearMap := by
    refine MonoidAlgebra.lhom_ext' fun w => LinearMap.ext_ring ?_
    have hw : equivMonoidAlgebraFreeMonoid.symm (MonoidAlgebra.single w (1 : R))
        = mono (R := R) w.toList := by
      rw [AlgEquiv.symm_apply_eq, equiv_mono]; rfl
    simpa [hw] using h w.toList
  ext x
  have := LinearMap.congr_fun e (equivMonoidAlgebraFreeMonoid x)
  simpa using this

/-- The functional on the free algebra with given values on monomials. -/
noncomputable def freeFun (g : List (Fin n) → R) : FreeAlgebra R (Fin n) →ₗ[R] R :=
  (Finsupp.linearCombination R fun w : FreeMonoid (Fin n) => g w.toList) ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv R).toLinearMap ∘ₗ
    (equivMonoidAlgebraFreeMonoid (R := R) (X := Fin n)).toLinearMap

theorem freeFun_mono (g : List (Fin n) → R) (w : List (Fin n)) :
    freeFun g (mono (R := R) w) = g w := by
  show Finsupp.linearCombination R _ ((equivMonoidAlgebraFreeMonoid (mono (R := R) w)).coeff) = _
  rw [equiv_mono, MonoidAlgebra.coeff_single]
  exact (Finsupp.linearCombination_single R _ _).trans (one_smul _ _)

variable (q qi : R)

/-- **Descent to the Hecke algebra.** A function on positive words that respects the quadratic,
braid and far-commutation relations inside any word is the restriction of a linear functional on
the Hecke algebra. -/
theorem exists_functional (g : List (Fin n) → R)
    (hquad : ∀ u v i, g (u ++ [i, i] ++ v) = (q - qi) * g (u ++ [i] ++ v) + q * qi * g (u ++ v))
    (hbraid : ∀ u v (i : Fin n) (hi : (i : ℕ) + 1 < n),
      g (u ++ [i, ⟨i + 1, hi⟩, i] ++ v) = g (u ++ [⟨i + 1, hi⟩, i, ⟨i + 1, hi⟩] ++ v))
    (hfar : ∀ u v (i j : Fin n), (j : ℕ) + 2 ≤ i → g (u ++ [i, j] ++ v) = g (u ++ [j, i] ++ v)) :
    ∃ U : Hecke R q qi n →ₗ[R] R, ∀ w, U (heckeWord q qi (pos w)) = g w := by
  set F := freeFun g with hF
  -- a relation holds inside every word, hence between all pairs of elements
  have hext : ∀ a b : FreeAlgebra R (Fin n),
      (∀ u v, F (mono u * a * mono v) = F (mono u * b * mono v)) →
        ∀ x y, F (x * a * y) = F (x * b * y) := by
    intro a b h x y
    have h1 : ∀ v, F ∘ₗ LinearMap.mulRight R (a * mono v) = F ∘ₗ LinearMap.mulRight R (b * mono v) :=
      fun v => mono_ext fun u => by simpa [mul_assoc] using h u v
    have h2 : F ∘ₗ LinearMap.mulLeft R (x * a) = F ∘ₗ LinearMap.mulLeft R (x * b) :=
      mono_ext fun v => by simpa [mul_assoc] using LinearMap.congr_fun (h1 v) x
    exact LinearMap.congr_fun h2 y
  have hrel : ∀ a b, HeckeRel R q qi n a b → ∀ x y, F (x * a * y) = F (x * b * y) := by
    rintro _ _ (i | ⟨i, hi⟩ | ⟨i, j, h⟩) <;> refine hext _ _ fun u v => ?_
    · have e1 : mono u * (ι R i * ι R i) * mono v = mono (R := R) (u ++ [i, i] ++ v) := by
        simp [mono, mul_assoc]
      have e2 : mono u * ((q - qi) • ι R i + (q * qi) • 1) * mono v
          = (q - qi) • mono (R := R) (u ++ [i] ++ v) + (q * qi) • mono (u ++ v) := by
        simp [mono, mul_add, add_mul, mul_assoc]
      rw [e1, e2, map_add, map_smul, map_smul, hF, freeFun_mono, freeFun_mono, freeFun_mono, hquad]
      rfl
    · have e1 : mono u * (ι R i * ι R ⟨(i : ℕ) + 1, hi⟩ * ι R i) * mono v
          = mono (R := R) (u ++ [i, ⟨i + 1, hi⟩, i] ++ v) := by simp [mono, mul_assoc]
      have e2 : mono u * (ι R ⟨(i : ℕ) + 1, hi⟩ * ι R i * ι R ⟨(i : ℕ) + 1, hi⟩) * mono v
          = mono (R := R) (u ++ [⟨i + 1, hi⟩, i, ⟨i + 1, hi⟩] ++ v) := by simp [mono, mul_assoc]
      rw [e1, e2, hF, freeFun_mono, freeFun_mono, hbraid]
    · have e1 : mono u * (ι R i * ι R j) * mono v = mono (R := R) (u ++ [i, j] ++ v) := by
        simp [mono, mul_assoc]
      have e2 : mono u * (ι R j * ι R i) * mono v = mono (R := R) (u ++ [j, i] ++ v) := by
        simp [mono, mul_assoc]
      rw [e1, e2, hF, freeFun_mono, freeFun_mono, hfar u v i j h]
  have hRel : ∀ a b, RingQuot.Rel (HeckeRel R q qi n) a b → ∀ x y, F (x * a * y) = F (x * b * y) := by
    intro a b h
    induction h with
    | of h => exact hrel _ _ h
    | add_left _ ih => intro x y; simp only [mul_add, add_mul, map_add, ih]
    | mul_left _ ih => intro x y; simpa [mul_assoc] using ih x (_ * y)
    | mul_right _ ih => intro x y; simpa [mul_assoc] using ih (x * _) y
  have hgen : ∀ a b, Relation.EqvGen (RingQuot.Rel (HeckeRel R q qi n)) a b → F a = F b := by
    intro a b h
    induction h with
    | rel _ _ h => simpa using hRel _ _ h 1 1
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  have hker : ∀ a b, Hecke.mk R q qi n a = Hecke.mk R q qi n b → F a = F b := by
    intro a b h
    have h' : RingQuot.mkRingHom (HeckeRel R q qi n) a = RingQuot.mkRingHom (HeckeRel R q qi n) b := by
      rw [← RingQuot.mkAlgHom_coe R]; exact h
    rw [RingQuot.mkRingHom_def] at h'
    exact hgen a b (Quot.eqvGen_exact (congrArg RingQuot.toQuot h'))
  have hs : Function.Surjective (Hecke.mk R q qi n).toLinearMap :=
    RingQuot.mkAlgHom_surjective R (HeckeRel R q qi n)
  refine ⟨(LinearMap.ker (Hecke.mk R q qi n).toLinearMap).liftQ F (fun x hx => ?_) ∘ₗ
    ((Hecke.mk R q qi n).toLinearMap.quotKerEquivOfSurjective hs).symm.toLinearMap, fun w => ?_⟩
  · rw [LinearMap.mem_ker] at hx ⊢
    rw [← map_zero F]
    exact hker x 0 (by simpa using hx)
  · have hw : heckeWord q qi (pos w) = (Hecke.mk R q qi n).toLinearMap (mono w) := by
      show _ = Hecke.mk R q qi n (mono w)
      simp [mono, heckeWord, pos, map_list_prod, List.map_map, Function.comp_def, heckeLetter,
        Hecke.σ]
    rw [LinearMap.comp_apply, hw]
    have : ((Hecke.mk R q qi n).toLinearMap.quotKerEquivOfSurjective hs).symm.toLinearMap
        ((Hecke.mk R q qi n).toLinearMap (mono w)) = Submodule.Quotient.mk (mono w) := by
      rw [LinearEquiv.coe_toLinearMap, LinearEquiv.symm_apply_eq]
      exact (LinearMap.quotKerEquivOfSurjective_apply_mk _ hs _).symm
    rw [this]
    exact (Submodule.liftQ_apply _ _ _).trans (freeFun_mono g w)

end Functional

/-! ## Invariants with the Jones skein relation -/

section Unique

variable (q : Rˣ)

/-- **The defining properties of the Jones polynomial** at `t = q⁻²`, `√t = -q⁻¹`, for a function on
link diagrams: it is invariant under the Reidemeister moves; closed braids that differ in one
crossing satisfy `q² V₊ - q⁻² V₋ = (q - q⁻¹) V₀`; and the round circle has value `1`. -/
structure IsJones (V : Bundled.{0} → R) : Prop where
  inv : ∀ {D D' : Bundled.{0}}, ReidemeisterEquiv D D' → V D = V D'
  skein : ∀ {m : ℕ} (u v : List (Fin m × Bool)) (i : Fin m),
    (q : R) ^ 2 * V (bc (u ++ (i, true) :: v)) - (↑q⁻¹ : R) ^ 2 * V (bc (u ++ (i, false) :: v))
      = ((q : R) - (↑q⁻¹ : R)) * V (bc (u ++ v))
  unknot : V (bc ([] : List (Fin 0 × Bool))) = 1

theorem signedLength_append {m : ℕ} (u v : List (Fin m × Bool)) :
    signedLength (u ++ v) = signedLength u + signedLength v := by
  induction u with
  | nil => simp [signedLength]
  | cons x u ih => simp only [List.cons_append, signedLength, ih]; ring

theorem signedLength_up {m : ℕ} (w : List (Fin m × Bool)) :
    signedLength (up w) = signedLength w := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    show (if x.2 then 1 else -1) + signedLength (up w) = _
    rw [ih]; rfl

/-- The value of a closed braid with the writhe factor removed, `q^{2 w} V`. -/
def unframed (V : Bundled.{0} → R) {m : ℕ} (w : List (Fin m × Bool)) : R :=
  ((q ^ (2 * signedLength w) : Rˣ) : R) * V (bc w)

variable {q} {V : Bundled.{0} → R} (hV : IsJones q V)
include hV

theorem unframed_skein {m : ℕ} (u v : List (Fin m × Bool)) (i : Fin m) :
    unframed q V (u ++ (i, true) :: v) - unframed q V (u ++ (i, false) :: v)
      = ((q : R) - (↑q⁻¹ : R)) * unframed q V (u ++ v) := by
  have e₁ : 2 * signedLength (u ++ (i, true) :: v) = 2 * signedLength (u ++ v) + 2 := by
    simp only [signedLength_append, signedLength, if_true]; ring
  have e₂ : 2 * signedLength (u ++ (i, false) :: v) = 2 * signedLength (u ++ v) + (-2) := by
    simp only [signedLength_append, signedLength, Bool.false_eq_true, if_false]; ring
  have h2 : ((q ^ (-2 : ℤ) : Rˣ) : R) = (↑q⁻¹ : R) ^ 2 := by
    rw [zpow_neg, ← inv_zpow, ← Units.val_pow_eq_pow_val]; rfl
  have h3 : ((q ^ (2 : ℤ) : Rˣ) : R) = (q : R) ^ 2 := by
    rw [← Units.val_pow_eq_pow_val]; rfl
  simp only [unframed, e₁, e₂, zpow_add, Units.val_mul, h2, h3]
  linear_combination ((q ^ (2 * signedLength (u ++ v)) : Rˣ) : R) * hV.skein u v i

theorem unframed_congr {m : ℕ} {w w' : List (Fin m × Bool)} (hl : signedLength w = signedLength w')
    (h : ReidemeisterEquiv (bc w) (bc w')) : unframed q V w = unframed q V w' := by
  rw [unframed, unframed, hl, hV.inv h]

/-- On `m + 1` strands the unframed value is a linear functional of the Hecke element. -/
theorem exists_unframed_functional (m : ℕ) :
    ∃ U : Hecke R (q : R) (↑q⁻¹ : R) m →ₗ[R] R,
      ∀ w, U (heckeWord (q : R) (↑q⁻¹ : R) w) = unframed q V w := by
  obtain ⟨U, hU⟩ := exists_functional (q : R) (↑q⁻¹ : R) (n := m) (fun w => unframed q V (pos w))
    (fun u v i => by
      have h := unframed_skein hV (pos u) ((i, true) :: pos v) i
      have hc : unframed q V (pos u ++ (i, false) :: (i, true) :: pos v)
          = unframed q V (pos u ++ pos v) :=
        unframed_congr hV (by simp [signedLength_append, signedLength])
          ((braidClosure_congr (by simp)).trans (braidClosure_cancel (pos u) (pos v) i false))
      rw [hc] at h
      have h1 : pos (u ++ [i, i] ++ v) = pos u ++ (i, true) :: (i, true) :: pos v := by simp [pos]
      have h2 : pos (u ++ [i] ++ v) = pos u ++ (i, true) :: pos v := by simp [pos]
      simp only [h1, h2, pos_append, Units.mul_inv q]
      linear_combination h)
    (fun u v i hi => by
      have h1 : pos (u ++ [i, ⟨i + 1, hi⟩, i] ++ v)
          = pos u ++ [(i, true), (⟨i + 1, hi⟩, true), (i, true)] ++ pos v := by simp [pos]
      have h2 : pos (u ++ [⟨i + 1, hi⟩, i, ⟨i + 1, hi⟩] ++ v)
          = pos u ++ [(⟨i + 1, hi⟩, true), (i, true), (⟨i + 1, hi⟩, true)] ++ pos v := by simp [pos]
      simp only [h1, h2]
      exact unframed_congr hV (by simp [signedLength_append, signedLength])
        (braidClosure_braid (pos u) (pos v) i ⟨i + 1, hi⟩ rfl))
    (fun u v i j h => by
      have h1 : pos (u ++ [i, j] ++ v) = pos u ++ [(i, true), (j, true)] ++ pos v := by simp [pos]
      have h2 : pos (u ++ [j, i] ++ v) = pos u ++ [(j, true), (i, true)] ++ pos v := by simp [pos]
      simp only [h1, h2]
      exact unframed_congr hV (by simp [signedLength_append, signedLength])
        (braidClosure_farComm (pos u) (pos v) j i true true (Or.inl h)))
  refine ⟨U, fun w => ?_⟩
  have key : ∀ (w : List (Fin m × Bool)) (u : List (Fin m)),
      U (heckeWord (q : R) (↑q⁻¹ : R) (pos u ++ w)) = unframed q V (pos u ++ w) := by
    intro w
    induction w with
    | nil => intro u; simpa using hU u
    | cons x w ih =>
      intro u
      obtain ⟨i, b⟩ := x
      have ht : U (heckeWord (q : R) (↑q⁻¹ : R) (pos u ++ (i, true) :: w))
          = unframed q V (pos u ++ (i, true) :: w) := by
        simpa [pos] using ih (u ++ [i])
      cases b
      · have h1 := congrArg U (heckeWord_skein (q : R) (↑q⁻¹ : R) (pos u) w i)
        rw [map_sub, map_smul, ht, ih u, smul_eq_mul] at h1
        linear_combination unframed_skein hV (pos u) w i - h1
      · exact ht
  exact key w []

/-- Adding a strand multiplies the unframed value by `[2]`. -/
theorem unframed_up (hu : (q : R) - (↑q⁻¹ : R) ∈ nonZeroDivisors R) {m : ℕ} (w : List (Fin m × Bool)) :
    unframed q V (up w) = ((q : R) + (↑q⁻¹ : R)) * unframed q V w := by
  have h := hV.skein (up w) [] (Fin.last m)
  have hs : ∀ b, V (bc (up w ++ [(Fin.last m, b)])) = V (bc w) :=
    fun b => (hV.inv (braidClosure_stab w b)).symm
  rw [hs, hs, List.append_nil] at h
  have : V (bc (up w)) = ((q : R) + (↑q⁻¹ : R)) * V (bc w) := by
    refine (mul_cancel_left_mem_nonZeroDivisors hu).1 ?_
    linear_combination -h
  rw [unframed, unframed, signedLength_up, this]; ring

/-- A positive stabilisation multiplies the unframed value by `q²`. -/
theorem unframed_stab {m : ℕ} (w : List (Fin m × Bool)) :
    unframed q V (up w ++ [(Fin.last m, true)]) = (q : R) ^ 2 * unframed q V w := by
  have hs : V (bc (up w ++ [(Fin.last m, true)])) = V (bc w) :=
    (hV.inv (braidClosure_stab w true)).symm
  have e : 2 * signedLength (up w ++ [(Fin.last m, true)]) = 2 * signedLength w + 2 := by
    simp only [signedLength_append, signedLength_up, signedLength, if_true]; ring
  have h3 : ((q ^ (2 : ℤ) : Rˣ) : R) = (q : R) ^ 2 := by
    rw [← Units.val_pow_eq_pow_val]; rfl
  rw [unframed, unframed, hs, e, zpow_add, Units.val_mul, h3]; ring

omit hV in
/-- Linear functionals on the Hecke algebra agree when they agree on braid words. -/
theorem heckeWord_span {m : ℕ} {L L' : Hecke R (q : R) (↑q⁻¹ : R) m →ₗ[R] R}
    (h : ∀ w, L (heckeWord (q : R) (↑q⁻¹ : R) w) = L' (heckeWord (q : R) (↑q⁻¹ : R) w)) :
    L = L' := by
  have hs : Function.Surjective (Hecke.mk R (q : R) (↑q⁻¹ : R) m) :=
    RingQuot.mkAlgHom_surjective R _
  have e : L ∘ₗ (Hecke.mk R (q : R) (↑q⁻¹ : R) m).toLinearMap
      = L' ∘ₗ (Hecke.mk R (q : R) (↑q⁻¹ : R) m).toLinearMap :=
    mono_ext fun w => by
      have hw : heckeWord (q : R) (↑q⁻¹ : R) (pos w) = Hecke.mk R (q : R) (↑q⁻¹ : R) m (mono w) := by
        simp [mono, heckeWord, pos, map_list_prod, List.map_map, Function.comp_def, heckeLetter,
          Hecke.σ]
      simpa [hw] using h (pos w)
  ext x
  obtain ⟨y, rfl⟩ := hs x
  exact LinearMap.congr_fun e y

/-- The value of `m + 1` circles is `[2]^m`. -/
theorem unframed_nil (hu : (q : R) - (↑q⁻¹ : R) ∈ nonZeroDivisors R) : ∀ m : ℕ,
    unframed q V ([] : List (Fin m × Bool)) = ((q : R) + (↑q⁻¹ : R)) ^ m
  | 0 => by simp [unframed, signedLength, hV.unknot]
  | m + 1 => by
    have h := unframed_up hV hu ([] : List (Fin m × Bool))
    rw [unframed_nil hu m] at h
    rw [pow_succ']; exact h

/-- **The Jones polynomial of a closed braid is its normalised Markov trace.** Let `q + q⁻¹` be a unit
and `q - q⁻¹` not a zero divisor. Every link-diagram
invariant with the Jones skein relation and value `1` on the unknot takes the value
`[2]^m q^{-2w} tr(β)` on the closure of a braid `β` on `m + 1` strands with exponent sum `w`. -/
theorem jones_eq_trace (h2 : IsUnit ((q : R) + (↑q⁻¹ : R)))
    (hu : (q : R) - (↑q⁻¹ : R) ∈ nonZeroDivisors R)
    (T : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R)
      ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)))
    {m : ℕ} (w : List (Fin m × Bool)) :
    V (bc w) = ((q : R) + (↑q⁻¹ : R)) ^ m * ((q ^ (-(2 * signedLength w)) : Rˣ) : R)
      * T.tr m (heckeWord (q : R) (↑q⁻¹ : R) w) := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hi2 := Ring.mul_inverse_cancel _ h2
  have hz2 : (q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)
      = (q : R) ^ 2 * Ring.inverse ((q : R) + (↑q⁻¹ : R)) := by
    have e : (q : R) ^ 2 + 1 = (q : R) * ((q : R) + (↑q⁻¹ : R)) := by linear_combination -hqi
    have hs : IsUnit ((q : R) ^ 2 + 1) := e ▸ q.isUnit.mul h2
    refine hs.mul_left_cancel ?_
    linear_combination (q : R) ^ 3 * Ring.mul_inverse_cancel _ hs
      - (q : R) ^ 2 * Ring.inverse ((q : R) + (↑q⁻¹ : R)) * e - (q : R) ^ 3 * hi2
  choose U hU using exists_unframed_functional hV
  let S : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R)
      ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)) :=
    { tr := fun n => (Ring.inverse ((q : R) + (↑q⁻¹ : R))) ^ n • U n
      tr_one := fun n => by
        have h := hU n []
        rw [heckeWord_nil, unframed_nil hV hu] at h
        rw [LinearMap.smul_apply, h, smul_eq_mul, ← mul_pow, mul_comm, hi2, one_pow]
      tr_cyclic := fun n x y => by
        have h1 : ∀ v, (U n) ∘ₗ LinearMap.mulRight R (heckeWord (q : R) (↑q⁻¹ : R) v)
            = (U n) ∘ₗ LinearMap.mulLeft R (heckeWord (q : R) (↑q⁻¹ : R) v) := fun v =>
          heckeWord_span fun u => by
            show U n (_ * _) = U n (_ * _)
            rw [← heckeWord_append, ← heckeWord_append, hU, hU]
            exact unframed_congr hV (by simp [signedLength_append, add_comm])
              (braidClosure_append_comm u v)
        have h2 : (U n) ∘ₗ LinearMap.mulLeft R x = (U n) ∘ₗ LinearMap.mulRight R x :=
          heckeWord_span fun v => LinearMap.congr_fun (h1 v) x
        rw [LinearMap.smul_apply, LinearMap.smul_apply]
        congr 1
        exact LinearMap.congr_fun h2 y
      tr_incl := fun n x => by
        have h : (U (n + 1)) ∘ₗ (heckeIncl R (q : R) (↑q⁻¹ : R) n).toLinearMap = ((q : R) + (↑q⁻¹ : R)) • U n :=
          heckeWord_span fun u => by
            show U (n + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) n _) = ((q : R) + (↑q⁻¹ : R)) * U n _
            rw [← heckeWord_up, hU, hU, unframed_up hV hu]
        have hx : U (n + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) n x) = ((q : R) + (↑q⁻¹ : R)) * U n x :=
          LinearMap.congr_fun h x
        rw [LinearMap.smul_apply, LinearMap.smul_apply, hx, smul_eq_mul, smul_eq_mul, pow_succ]
        linear_combination (Ring.inverse ((q : R) + (↑q⁻¹ : R)) ^ n * U n x) * hi2
      tr_markov := fun n x => by
        have h : (U (n + 1)) ∘ₗ (LinearMap.mulRight R (Hecke.σ R (q : R) (↑q⁻¹ : R) (n + 1) (Fin.last n)))
            ∘ₗ (heckeIncl R (q : R) (↑q⁻¹ : R) n).toLinearMap = (q : R) ^ 2 • U n :=
          heckeWord_span fun u => by
            show U (n + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) n _ * Hecke.σ R (q : R) (↑q⁻¹ : R) (n + 1) (Fin.last n)) =
              (q : R) ^ 2 * U n _
            have e : heckeWord (q : R) (↑q⁻¹ : R) (up u ++ [(Fin.last n, true)])
                = heckeIncl R (q : R) (↑q⁻¹ : R) n (heckeWord (q : R) (↑q⁻¹ : R) u)
                  * Hecke.σ R (q : R) (↑q⁻¹ : R) (n + 1) (Fin.last n) := by
              rw [heckeWord_append, heckeWord_up]; simp [heckeLetter]
            rw [← e, hU, hU, unframed_stab hV]
        have hx : U (n + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) n x
            * Hecke.σ R (q : R) (↑q⁻¹ : R) (n + 1) (Fin.last n)) = (q : R) ^ 2 * U n x :=
          LinearMap.congr_fun h x
        rw [LinearMap.smul_apply, LinearMap.smul_apply, hx, smul_eq_mul, smul_eq_mul, pow_succ,
          hz2]
        ring }
  have h := HeckeCoset.markovTrace_unique T S m (heckeWord (q : R) (↑q⁻¹ : R) w)
  have h' : S.tr m (heckeWord (q : R) (↑q⁻¹ : R) w)
      = Ring.inverse ((q : R) + (↑q⁻¹ : R)) ^ m * unframed q V w := by
    show Ring.inverse ((q : R) + (↑q⁻¹ : R)) ^ m * U m _ = _
    rw [hU]
  have hp : ((q : R) + (↑q⁻¹ : R)) ^ m * Ring.inverse ((q : R) + (↑q⁻¹ : R)) ^ m = 1 := by
    rw [← mul_pow, hi2, one_pow]
  have hz : ((q ^ (-(2 * signedLength w)) : Rˣ) : R) * ((q ^ (2 * signedLength w) : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one]
  rw [h, h', unframed]
  linear_combination (-(((q ^ (-(2 * signedLength w)) : Rˣ) : R)
    * ((q ^ (2 * signedLength w) : Rˣ) : R) * V (bc w))) * hp - V (bc w) * hz

end Unique

/-! ## The state sum has the Jones skein relation -/

section StateSum

variable {E : Type*} [Fintype E] [DecidableEq E] (q : Rˣ)

/-- **The skein relation of the vertex model on any diagram.** Let `D₊` have a positive crossing with
incoming ends `a`, `c` (left, right) and outgoing ends `b`, `d` (left, right), let `D₋` have the
negative crossing with the same ends, and let `D₀` join `a` to `b` and `c` to `d`. Then
`Z(D₊) - Z(D₋) = (q - q⁻¹) Z(D₀)`. -/
theorem value_skein (R₀ : Code E) (a b c d : E) :
    value (sl2Model q) (R₀ + Code.ofXs {⟨c, b, a, d, true⟩})
        - value (sl2Model q) (R₀ + Code.ofXs {⟨a, d, c, b, false⟩})
      = ((q : R) - (↑q⁻¹ : R)) * value (sl2Model q) (R₀ + Code.ofJs {(a, b, 0), (c, d, 0)}) := by
  have hocc : ∀ (L : E → Bool) (S S' : Code E), (∀ e, S.Occurs e ↔ S'.Occurs e) →
      ∏ e, uf (sl2Model q) (R₀ + S) e L = ∏ e, uf (sl2Model q) (R₀ + S') e L := fun L S S' h =>
    Finset.prod_congr rfl fun e _ => by
      have h' : (R₀ + S).Occurs e ↔ (R₀ + S').Occurs e := by rw [occurs_add, occurs_add, h e]
      by_cases hS : (R₀ + S').Occurs e
      · simp only [uf, if_pos hS, if_pos (h'.2 hS)]
      · simp only [uf, if_neg hS, if_neg (mt h'.1 hS)]
  have h₁ : ∀ e, (Code.ofXs {⟨a, d, c, b, false⟩} : Code E).Occurs e
      ↔ (Code.ofXs {⟨c, b, a, d, true⟩} : Code E).Occurs e := fun e => by
    simp [Code.Occurs, Code.ofXs, Crossing.Mentions]; tauto
  have h₂ : ∀ e, (Code.ofJs {(a, b, 0), (c, d, 0)} : Code E).Occurs e
      ↔ (Code.ofXs {⟨c, b, a, d, true⟩} : Code E).Occurs e := fun e => by
    rw [occurs_ofJs_pair]
    simp [Code.Occurs, Code.ofXs, Crossing.Mentions]; tauto
  rw [value, value, value, ← Finset.sum_sub_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun L _ => ?_
  simp only [weight, hocc L _ _ h₁, hocc L _ _ h₂, Code.add_xs, Code.add_js, xw_add, jw_add]
  have key : (sl2Model q).X true (L c) (L b) (L a) (L d)
        - (sl2Model q).X false (L a) (L d) (L c) (L b)
      = ((q : R) - (↑q⁻¹ : R)) * ((if L a = L b then 1 else 0) * if L c = L d then 1 else 0) := by
    cases L a <;> cases L b <;> cases L c <;> cases L d <;> simp [sl2Model, sl2R, sl2Rinv]
  have x₁ : ∀ x : Crossing E, xw (sl2Model q) (Code.ofXs {x}).xs L
      = (sl2Model q).X x.pos (L x.uin) (L x.uout) (L x.oin) (L x.oout) := fun x => by
    simp [xw, Code.ofXs]
  have j₁ : ∀ x : Crossing E, jw (sl2Model q) (Code.ofXs {x}).js L = 1 := fun x => by
    simp [jw, Code.ofXs]
  have x₀ : xw (sl2Model q) (Code.ofJs {(a, b, 0), (c, d, 0)}).xs L = 1 := by
    simp [xw, Code.ofJs]
  have j₀ : jw (sl2Model q) (Code.ofJs {(a, b, 0), (c, d, 0)}).js L
      = (if L a = L b then 1 else 0) * if L c = L d then 1 else 0 := by
    simp [jw, Code.ofJs]
  rw [x₁, x₁, j₁, j₁, x₀, j₀]
  linear_combination (xw (sl2Model q) R₀.xs L * jw (sl2Model q) R₀.js L
    * ∏ e, uf (sl2Model q) (R₀ + Code.ofXs {⟨c, b, a, d, true⟩}) e L) * key

/-- The normalised state sum `[2]⁻¹ q^{-2w} Z`. -/
noncomputable def stateSum (D : Bundled.{0}) : R :=
  Ring.inverse ((q : R) + (↑q⁻¹ : R)) * normValue (sl2Model q) (q ^ 2) D

theorem writhe_braidClosure {m : ℕ} (w : List (Fin m × Bool)) :
    writhe (braidClosure w) = signedLength w := by
  have h : ∀ w : List (Fin m × Bool),
      (w.map fun x => if x.2 then (1 : ℤ) else -1).sum = signedLength w := by
    intro w
    induction w with
    | nil => rfl
    | cons x w ih => rw [List.map_cons, List.sum_cons, ih]; rfl
  rw [← h w, ← Fin.sum_univ_fun_getElem w fun x => if x.2 then (1 : ℤ) else -1, writhe, braidClosure, Multiset.map_map]
  refine Finset.sum_congr rfl fun k _ => ?_
  rcases hk : w.get k with ⟨i, _ | _⟩ <;> simp_all [letterCrossing]

theorem value_closure_skein {m : ℕ} (u v : List (Fin m × Bool)) (i : Fin m) :
    value (sl2Model q) (braidClosure (u ++ (i, true) :: v))
        - value (sl2Model q) (braidClosure (u ++ (i, false) :: v))
      = ((q : R) - (↑q⁻¹ : R)) * value (sl2Model q) (braidClosure (u ++ v)) := by
  simp only [QOU.Knot.StateSumMarkovTrace.value_sl2Model_braidClosure]
  have e : QOU.Torsion.MassTraceMarkov.hol (q : R) (↑q⁻¹ : R) (u ++ (i, true) :: v)
      = QOU.Torsion.MassTraceMarkov.hol (q : R) (↑q⁻¹ : R) (u ++ (i, false) :: v)
        + ((q : R) - (↑q⁻¹ : R)) • QOU.Torsion.MassTraceMarkov.hol (q : R) (↑q⁻¹ : R) (u ++ v) := by
    simp [QOU.Torsion.MassTraceMarkov.hol_append, QOU.Torsion.MassTraceMarkov.transport,
      QOU.MathlibExt.SkeinRelation.negCrossing, Algebra.algebraMap_eq_smul_one, mul_sub, sub_mul]
  rw [e, mul_add]
  simp
  ring

/-- **The Jones polynomial exists**: the normalised state sum has its defining properties. -/
theorem isJones_stateSum (h2 : IsUnit ((q : R) + (↑q⁻¹ : R))) : IsJones q (stateSum q) where
  inv h := by rw [stateSum, stateSum, normValue_eq (sl2Model_invariant q) h]
  skein {m} u v i := by
    have hs := value_closure_skein q u v i
    have e₁ : signedLength (u ++ (i, true) :: v) = signedLength (u ++ v) + 1 := by
      simp only [signedLength_append, signedLength, if_true]; ring
    have e₂ : signedLength (u ++ (i, false) :: v) = signedLength (u ++ v) + (-1) := by
      simp only [signedLength_append, signedLength, Bool.false_eq_true, if_false]; ring
    have hq2 : (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = 1 := by rw [← mul_pow, Units.mul_inv q, one_pow]
    have p₁ : (((q ^ 2)⁻¹ ^ (1 : ℤ) : Rˣ) : R) = (↑q⁻¹ : R) ^ 2 := by simp
    have p₂ : (((q ^ 2)⁻¹ ^ (-1 : ℤ) : Rˣ) : R) = (q : R) ^ 2 := by simp
    simp only [stateSum, normValue, writhe_braidClosure, e₁, e₂, zpow_add _ (signedLength (u ++ v)),
      Units.val_mul, p₁, p₂]
    set c : R := (((q ^ 2)⁻¹ ^ signedLength (u ++ v) : Rˣ) : R)
    linear_combination (Ring.inverse ((q : R) + (↑q⁻¹ : R)) * c) * hs
      + (Ring.inverse ((q : R) + (↑q⁻¹ : R)) * c
        * (value (sl2Model q) (braidClosure (u ++ (i, true) :: v))
          - value (sl2Model q) (braidClosure (u ++ (i, false) :: v)))) * hq2
  unknot := by
    rw [stateSum, normValue, writhe_braidClosure,
      QOU.Knot.StateSumMarkovTrace.value_braidClosure_nil]
    simpa [signedLength] using Ring.inverse_mul_cancel _ h2

omit [Fintype E] [DecidableEq E] in
theorem writhe_ofXs_single (x : Crossing E) :
    writhe (Code.ofXs {x}) = if x.pos then 1 else -1 := by simp [writhe, Code.ofXs]

/-- **The Jones skein relation of the normalised state sum**, at a crossing of any diagram. -/
theorem stateSum_skein {E : Type} [Fintype E] [DecidableEq E] (R₀ : Code E) (a b c d : E) :
    (q : R) ^ 2 * stateSum q ⟨E, R₀ + Code.ofXs {⟨c, b, a, d, true⟩}⟩
        - (↑q⁻¹ : R) ^ 2 * stateSum q ⟨E, R₀ + Code.ofXs {⟨a, d, c, b, false⟩}⟩
      = ((q : R) - (↑q⁻¹ : R)) * stateSum q ⟨E, R₀ + Code.ofJs {(a, b, 0), (c, d, 0)}⟩ := by
  have hs := value_skein q R₀ a b c d
  have hq2 : (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = 1 := by rw [← mul_pow, Units.mul_inv q, one_pow]
  have p₁ : (((q ^ 2)⁻¹ ^ (1 : ℤ) : Rˣ) : R) = (↑q⁻¹ : R) ^ 2 := by simp
  have p₂ : (((q ^ 2)⁻¹ ^ (-1 : ℤ) : Rˣ) : R) = (q : R) ^ 2 := by simp
  simp only [stateSum, normValue, writhe_add, writhe_ofXs_single, writhe_ofJs, if_true,
    Bool.false_eq_true, if_false, zpow_add _ (writhe R₀), Units.val_mul, p₁, p₂, zpow_zero,
    mul_one]
  set c' : R := (((q ^ 2)⁻¹ ^ writhe R₀ : Rˣ) : R)
  linear_combination (Ring.inverse ((q : R) + (↑q⁻¹ : R)) * c') * hs
    + (Ring.inverse ((q : R) + (↑q⁻¹ : R)) * c'
      * (value (sl2Model q) (R₀ + Code.ofXs {⟨c, b, a, d, true⟩})
        - value (sl2Model q) (R₀ + Code.ofXs {⟨a, d, c, b, false⟩}))) * hq2

end StateSum

open QOU.Mathlib QOU.MathlibExt.TemperleyLieb QOU.QBeta.TemperleyLiebTower
open QOU.SchurWeyl.TraceQuotGeneric QOU.SchurWeyl.JimboKernelGeneric QOU.SchurWeyl.MarkovWeights
open QOU.IwahoriHecke.TLKernelEquality QOU.SchurWeyl.GenericParameter

theorem isUnit_sub_inv {R : Type*} [CommRing R] {q : Rˣ} (hq2 : GenericUnits (q : R)) :
    IsUnit ((q : R) - (↑q⁻¹ : R)) := by
  have h := hq2 ((2 : ℕ) : ℤ) (by norm_num)
  rw [rzpow_natCast] at h
  have e : (1 : R) - (q : R) ^ 2 = ((q : R) - (↑q⁻¹ : R)) * -(q : R) := by
    linear_combination -(Units.mul_inv q)
  rw [e] at h
  exact isUnit_of_mul_isUnit_left h

/-- **Jones (1987), for every number of strands, with the link polynomial.** The Markov trace at
`z = q³/(q²+1)` exists and is unique, with the block weights, radical and Temperley–Lieb quotient of
`jones_markov_trace`; a function of link diagrams with the defining properties of the Jones
polynomial exists; and every such function is `[2]^m q^{-2w} tr(β)` on the closure of a braid `β` on
`m + 1` strands with exponent sum `w`. -/
theorem jones_markov_trace_closure [Nontrivial R] (q : Rˣ) (hq2 : GenericUnits (q : R)) :
    ∃ T : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R) ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)),
      (∀ (S : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R) ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)))
        (n : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) n), S.tr n x = T.tr n x) ∧
      (∀ (n : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) n),
        T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
          schurTwo (q : R) (↑q⁻¹ : R) ν.1 * Ring.inverse (((q : R) + (↑q⁻¹ : R)) ^ (n + 1))
            * (SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq2 n ν.2 x).trace) ∧
      (∀ (n : ℕ) (ν : YoungDiagram),
        (0 < ν.rowLen 2 → schurTwo (q : R) (↑q⁻¹ : R) ν * Ring.inverse (((q : R) + (↑q⁻¹ : R)) ^ (n + 1)) = 0) ∧
        (ν.rowLen 2 = 0 → IsUnit (schurTwo (q : R) (↑q⁻¹ : R) ν * Ring.inverse (((q : R) + (↑q⁻¹ : R)) ^ (n + 1))))) ∧
      (∀ n : ℕ, BlockSeparation (q : R) n →
        (∀ x : Hecke R (q : R) (↑q⁻¹ : R) n, (∀ b, T.tr n (x * b) = 0) ↔
          ∀ (ν : YoungDiagram) (hν : ν.cells.card = n + 1), ν.rowLen 2 = 0 →
            SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq2 n hν x = 0) ∧
        ∃ Φ : Hecke R (q : R) (↑q⁻¹ : R) n →ₐ[R] TLFin R ((q : R) + (↑q⁻¹ : R)) n, Function.Surjective Φ ∧
          (∀ i, Φ (Hecke.σ R (q : R) (↑q⁻¹ : R) n i) = algebraMap R _ (q : R) - e R ((q : R) + (↑q⁻¹ : R)) adjFin i) ∧
          (∀ x, Φ x = 0 ↔ ∀ b, T.tr n (x * b) = 0) ∧
          Module.finrank R (TLFin R ((q : R) + (↑q⁻¹ : R)) n) = catalan (n + 1)) ∧
      (∃ V : Bundled.{0} → R, IsJones q V) ∧
      (∀ V : Bundled.{0} → R, IsJones q V → ∀ (m : ℕ) (w : List (Fin m × Bool)),
        V (bc w) = ((q : R) + (↑q⁻¹ : R)) ^ m * ((q ^ (-(2 * signedLength w)) : Rˣ) : R)
          * T.tr m (heckeWord (q : R) (↑q⁻¹ : R) w)) := by
  obtain ⟨T, h₁, h₂, h₃, h₄⟩ := jones_markov_trace (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq2
  exact ⟨T, h₁, h₂, h₃, h₄,
    ⟨stateSum q, isJones_stateSum q (isUnit_two (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq2)⟩,
    fun V hV m w => jones_eq_trace hV (isUnit_two (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq2)
      (isUnit_sub_inv hq2).mem_nonZeroDivisors T w⟩

/-- **The complex case.** For `q ∈ ℂ^×` not a root of unity every hypothesis of
`jones_markov_trace_closure` holds, the separation of the blocks included, so the radical is the sum
of the blocks with three or more rows and the quotient is the Temperley–Lieb algebra. -/
theorem jones_markov_trace_closure_complex (q : ℂˣ) (hq : NotRootOfUnity (q : ℂ)) :
    ∃ T : HeckeCoset.MarkovTraceFamily ℂ (q : ℂ) (↑q⁻¹ : ℂ) ((q : ℂ) ^ 3 * Ring.inverse ((q : ℂ) ^ 2 + 1)),
      (∀ (S : HeckeCoset.MarkovTraceFamily ℂ (q : ℂ) (↑q⁻¹ : ℂ) ((q : ℂ) ^ 3 * Ring.inverse ((q : ℂ) ^ 2 + 1)))
        (n : ℕ) (x : Hecke ℂ (q : ℂ) (↑q⁻¹ : ℂ) n), S.tr n x = T.tr n x) ∧
      (∀ (n : ℕ) (x : Hecke ℂ (q : ℂ) (↑q⁻¹ : ℂ) n),
        T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
          schurTwo (q : ℂ) (↑q⁻¹ : ℂ) ν.1 * Ring.inverse (((q : ℂ) + (↑q⁻¹ : ℂ)) ^ (n + 1))
            * (SeminormalRep.seminormalRepOf (q : ℂ) (↑q⁻¹ : ℂ) (Units.mul_inv q) (notRootOfUnity_iff_genericUnits.1 hq) n ν.2 x).trace) ∧
      (∀ (n : ℕ) (ν : YoungDiagram),
        (0 < ν.rowLen 2 → schurTwo (q : ℂ) (↑q⁻¹ : ℂ) ν * Ring.inverse (((q : ℂ) + (↑q⁻¹ : ℂ)) ^ (n + 1)) = 0) ∧
        (ν.rowLen 2 = 0 → IsUnit (schurTwo (q : ℂ) (↑q⁻¹ : ℂ) ν * Ring.inverse (((q : ℂ) + (↑q⁻¹ : ℂ)) ^ (n + 1))))) ∧
      (∀ n : ℕ,
        (∀ x : Hecke ℂ (q : ℂ) (↑q⁻¹ : ℂ) n, (∀ b, T.tr n (x * b) = 0) ↔
          ∀ (ν : YoungDiagram) (hν : ν.cells.card = n + 1), ν.rowLen 2 = 0 →
            SeminormalRep.seminormalRepOf (q : ℂ) (↑q⁻¹ : ℂ) (Units.mul_inv q) (notRootOfUnity_iff_genericUnits.1 hq) n hν x = 0) ∧
        ∃ Φ : Hecke ℂ (q : ℂ) (↑q⁻¹ : ℂ) n →ₐ[ℂ] TLFin ℂ ((q : ℂ) + (↑q⁻¹ : ℂ)) n, Function.Surjective Φ ∧
          (∀ i, Φ (Hecke.σ ℂ (q : ℂ) (↑q⁻¹ : ℂ) n i) = algebraMap ℂ _ (q : ℂ) - e ℂ ((q : ℂ) + (↑q⁻¹ : ℂ)) adjFin i) ∧
          (∀ x, Φ x = 0 ↔ ∀ b, T.tr n (x * b) = 0) ∧
          Module.finrank ℂ (TLFin ℂ ((q : ℂ) + (↑q⁻¹ : ℂ)) n) = catalan (n + 1)) ∧
      (∃ V : Bundled.{0} → ℂ, IsJones q V) ∧
      (∀ V : Bundled.{0} → ℂ, IsJones q V → ∀ (m : ℕ) (w : List (Fin m × Bool)),
        V (bc w) = ((q : ℂ) + (↑q⁻¹ : ℂ)) ^ m * ((q ^ (-(2 * signedLength w)) : ℂˣ) : ℂ)
          * T.tr m (heckeWord (q : ℂ) (↑q⁻¹ : ℂ) w)) := by
  have hq2 := notRootOfUnity_iff_genericUnits.1 hq
  obtain ⟨T, h₁, h₂, h₃, h₄, h₅, h₆⟩ := jones_markov_trace_closure q hq2
  exact ⟨T, h₁, h₂, h₃, fun n => h₄ n fun lam lam' hne => by
    obtain ⟨m, hm⟩ := QOU.SchurWeyl.contentPowSum_separates (q : ℂ) q.ne_zero hq n lam lam' hne
    exact ⟨m, isUnit_iff_ne_zero.2 (sub_ne_zero.2 (by
      simpa only [contentPowSumR, rzpow_eq_zpow] using hm))⟩, h₅, h₆⟩

end QOU.SchurWeyl.JonesPolynomialClosure
