import HeckeTemperleyLieb.GenericHeckeAlgebra
import HeckeTemperleyLieb.TwRegularRepGeneral
import HeckeTemperleyLieb.CoxeterGeometricRepresentationFull

set_option backward.isDefEq.respectTransparency false

/-!
# The basis `T_w` of the generic Hecke algebra with unequal parameters

Let `a, b : B → R` be parameters that agree on conjugate simple reflections
(`ConjInvariant cs a b`). Then the elements `T_w`, `w ∈ W`, are a basis of the generic Hecke
algebra (`basisTw`), over every commutative ring. In particular the generators are pairwise
different over a nonzero ring (`gen_injective`).

## Proof

The operators of right multiplication `Rop j` on the free module `W →₀ R` are written down by the
multiplication rule. They commute with the operators of left multiplication `Lop i`
(`Lop_Rop_single`). The only case where the parameters of `i` and `j` meet is `s_i w = w s_j`, and
then `s_i` and `s_j` are conjugate. An operator that commutes with every `Lop i` is determined by
its value on `e_1`, and on `e_1` both sides of a braid relation give the same basis vector. So the
`Rop j` satisfy the braid relations, and `T_w` sends `e_1` to `e_{w⁻¹}`. For equal parameters this
is `QOU.IwahoriHecke.TwRegular`, whose lifting lemma and reduced alternating words are used here.

-- Ref: [bourbaki1968] Ch. IV §2, Ex. 23
-- Ref: [geckpfeiffer2000] Thm 4.4.6
-- Ref: [lusztig2003] Prop. 3.3
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.Generic

open CoxeterSystem
open QOU.MathlibExt.IwahoriHecke (altProd altProd_zero altProd_succ map_altProd)
open QOU.IwahoriHecke.BraidWord QOU.IwahoriHecke.TwMatsumoto
open QOU.IwahoriHecke.TwRegular (simple_mul_eq_mul_simple altWord_isReduced altWord_wordProd)

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable {R : Type*} [CommRing R] (a b : B → R)

local prefix:100 "ℓ" => cs.length
local prefix:100 "π" => cs.wordProd
local prefix:100 "σ" => cs.simple

/-- The parameters agree on conjugate simple reflections. For a weight function this holds
because conjugate simple reflections have the same weight. -/
def ConjInvariant : Prop := ∀ i j, IsConj (σ i) (σ j) → a i = a j ∧ b i = b j

omit [CommRing R] in
/-- Constant parameters agree on conjugate simple reflections. -/
theorem conjInvariant_const (c d : R) : ConjInvariant cs (fun _ => c) (fun _ => d) :=
  fun _ _ _ => ⟨rfl, rfl⟩

/-- Right multiplication by `T_j` on `W →₀ R`. -/
noncomputable def Rop (j : B) : (W →₀ R) →ₗ[R] (W →₀ R) :=
  Finsupp.linearCombination R fun x =>
    if ℓ (x * σ j) = ℓ x + 1 then Finsupp.single (x * σ j) 1
    else a j • Finsupp.single x (1 : R) + b j • Finsupp.single (x * σ j) (1 : R)

/-- Left multiplication by `T_i` on `W →₀ R`. -/
noncomputable def Lop (i : B) : (W →₀ R) →ₗ[R] (W →₀ R) :=
  Finsupp.linearCombination R fun x =>
    if ℓ (σ i * x) = ℓ x + 1 then Finsupp.single (σ i * x) 1
    else a i • Finsupp.single x (1 : R) + b i • Finsupp.single (σ i * x) (1 : R)

variable {cs}

/-- `Rop j` on a basis vector, ascending case. -/
theorem Rop_up {j : B} {x : W} (h : ℓ (x * σ j) = ℓ x + 1) :
    Rop cs a b j (Finsupp.single x 1) = Finsupp.single (x * σ j) 1 := by
  simp [Rop, h]

/-- `Rop j` on a basis vector, descending case. -/
theorem Rop_down {j : B} {x : W} (h : ℓ (x * σ j) + 1 = ℓ x) :
    Rop cs a b j (Finsupp.single x 1)
      = a j • Finsupp.single x (1 : R) + b j • Finsupp.single (x * σ j) (1 : R) := by
  have h' : ℓ (x * σ j) ≠ ℓ x + 1 := by omega
  simp [Rop, h']

/-- `Lop i` on a basis vector, ascending case. -/
theorem Lop_up {i : B} {x : W} (h : ℓ (σ i * x) = ℓ x + 1) :
    Lop cs a b i (Finsupp.single x 1) = Finsupp.single (σ i * x) 1 := by
  simp [Lop, h]

/-- `Lop i` on a basis vector, descending case. -/
theorem Lop_down {i : B} {x : W} (h : ℓ (σ i * x) + 1 = ℓ x) :
    Lop cs a b i (Finsupp.single x 1)
      = a i • Finsupp.single x (1 : R) + b i • Finsupp.single (σ i * x) (1 : R) := by
  have h' : ℓ (σ i * x) ≠ ℓ x + 1 := by omega
  simp [Lop, h']

/-- If `s_i x = x s_j`, then `s_i` and `s_j` are conjugate. -/
theorem isConj_of_mul_eq {i j : B} {x : W} (h : σ i * x = x * σ j) : IsConj (σ i) (σ j) :=
  isConj_iff.mpr ⟨x⁻¹, by rw [mul_assoc, inv_inv, h, inv_mul_cancel_left]⟩

variable {a b}

/-- **Left and right multiplication commute**, on basis vectors. -/
theorem Lop_Rop_single (hab : ConjInvariant cs a b) (i j : B) (x : W) :
    Lop cs a b i (Rop cs a b j (Finsupp.single x 1))
      = Rop cs a b j (Lop cs a b i (Finsupp.single x 1)) := by
  have hss : σ i * (σ i * x) = x := by rw [← mul_assoc, cs.simple_mul_simple_self, one_mul]
  have htt : x * σ j * σ j = x := by rw [mul_assoc, cs.simple_mul_simple_self, mul_one]
  have hassoc : σ i * (x * σ j) = σ i * x * σ j := (mul_assoc _ _ _).symm
  have hL := cs.length_simple_mul x i
  have hR := cs.length_mul_simple x j
  have hLR := cs.length_simple_mul (x * σ j) i
  have hRL := cs.length_mul_simple (σ i * x) j
  rw [hassoc] at hLR
  rcases hL with hL | hL <;> rcases hR with hR | hR
  · by_cases h2 : ℓ (σ i * x * σ j) = ℓ x + 2
    · rw [Rop_up a b hR, Lop_up a b hL, Lop_up a b (by rw [hassoc]; omega),
        Rop_up a b (by omega), hassoc]
    · have heq := simple_mul_eq_mul_simple cs hL hR h2
      obtain ⟨ha, hb⟩ := hab i j (isConj_of_mul_eq heq)
      have h1 : σ i * (x * σ j) = x := by rw [← heq, hss]
      have h1' : σ i * x * σ j = x := by rw [heq, htt]
      rw [Rop_up a b hR, Lop_up a b hL, Lop_down a b (by rw [h1]; omega),
        Rop_down a b (by rw [h1']; omega), h1, h1', heq, ha, hb]
  · have hlen : ℓ (σ i * x * σ j) = ℓ x := by omega
    rw [Rop_down a b hR, Lop_up a b hL, map_add, map_smul, map_smul, Lop_up a b hL,
      Lop_up a b (by rw [hassoc]; omega), Rop_down a b (by omega), hassoc]
  · have hlen : ℓ (σ i * x * σ j) = ℓ x := by omega
    rw [Rop_up a b hR, Lop_down a b hL, map_add, map_smul, map_smul, Rop_up a b hR,
      Lop_down a b (by rw [hassoc]; omega), Rop_up a b (by omega), hassoc]
  · rw [Rop_down a b hR, Lop_down a b hL, map_add, map_smul, map_smul, map_add, map_smul,
      map_smul, Lop_down a b hL, Rop_down a b hR]
    by_cases h0 : ℓ (σ i * x * σ j) + 2 = ℓ x
    · rw [Lop_down a b (by rw [hassoc]; omega), Rop_down a b (by omega), hassoc]
      module
    · have hy1 : ℓ (σ i * (σ i * x)) = ℓ (σ i * x) + 1 := by rw [hss]; omega
      have hy2 : ℓ (σ i * x * σ j) = ℓ (σ i * x) + 1 := by omega
      have hy3 : ℓ (σ i * (σ i * x) * σ j) ≠ ℓ (σ i * x) + 2 := by rw [hss]; omega
      have heq := simple_mul_eq_mul_simple cs hy1 hy2 hy3
      obtain ⟨ha, hb⟩ := hab i j (isConj_of_mul_eq heq)
      rw [hss] at heq
      have hwt : x * σ j = σ i * x := by
        calc x * σ j = σ i * x * σ j * σ j := by rw [← heq]
          _ = σ i * x := by rw [mul_assoc (σ i * x), cs.simple_mul_simple_self, mul_one]
      rw [hwt, Lop_up a b (by rw [hss]; omega), Rop_up a b (by rw [← hwt, htt]; omega), hss,
        ← hwt, htt, ha, hb]

/-- **Left and right multiplication commute.** -/
theorem Lop_comm_Rop (hab : ConjInvariant cs a b) (i j : B) :
    Lop cs a b i ∘ₗ Rop cs a b j = Rop cs a b j ∘ₗ Lop cs a b i := by
  apply Finsupp.lhom_ext'
  intro x
  apply LinearMap.ext_ring
  simpa using Lop_Rop_single hab i j x

/-- An operator that commutes with every `Lop i` is determined by its value on `e_1`. -/
theorem eq_of_comm_Lop {X Y : (W →₀ R) →ₗ[R] (W →₀ R)}
    (hX : ∀ i, X ∘ₗ Lop cs a b i = Lop cs a b i ∘ₗ X)
    (hY : ∀ i, Y ∘ₗ Lop cs a b i = Lop cs a b i ∘ₗ Y)
    (h1 : X (Finsupp.single 1 1) = Y (Finsupp.single 1 1)) : X = Y := by
  have key : ∀ n : ℕ, ∀ x : W, ℓ x = n → X (Finsupp.single x 1) = Y (Finsupp.single x 1) := by
    intro n
    induction n with
    | zero => intro x hx; rw [cs.length_eq_zero_iff.mp hx]; exact h1
    | succ n ih =>
        intro x hx
        have hne : x ≠ 1 := by rintro rfl; simp at hx
        obtain ⟨i, hi⟩ := cs.exists_leftDescent_of_ne_one hne
        have hi' : ℓ (σ i * x) < ℓ x := hi
        have hsv : σ i * (σ i * x) = x := by
          rw [← mul_assoc, cs.simple_mul_simple_self, one_mul]
        have hup : ℓ (σ i * (σ i * x)) = ℓ (σ i * x) + 1 := by
          rcases cs.length_simple_mul (σ i * x) i with h | h <;> rw [hsv] at h ⊢ <;> omega
        have hstep : Finsupp.single x (1 : R) = Lop cs a b i (Finsupp.single (σ i * x) 1) := by
          rw [Lop_up a b hup, hsv]
        have hlen : ℓ (σ i * x) = n := by rw [hsv] at hup; omega
        have hX' := LinearMap.congr_fun (hX i) (Finsupp.single (σ i * x) 1)
        have hY' := LinearMap.congr_fun (hY i) (Finsupp.single (σ i * x) 1)
        simp only [LinearMap.comp_apply] at hX' hY'
        rw [hstep, hX', hY', ih _ hlen]
  apply Finsupp.lhom_ext'
  intro x
  apply LinearMap.ext_ring
  exact key _ x rfl

variable (a b)

/-- **The quadratic relation of the operators.** -/
theorem Rop_mul_Rop (i : B) :
    Rop cs a b i * Rop cs a b i = a i • Rop cs a b i + b i • (1 : Module.End R (W →₀ R)) := by
  apply Finsupp.lhom_ext'
  intro x
  apply LinearMap.ext_ring
  have htt : x * σ i * σ i = x := by rw [mul_assoc, cs.simple_mul_simple_self, mul_one]
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, Module.End.mul_apply,
    LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply]
  rcases cs.length_mul_simple x i with h | h
  · rw [Rop_up a b h, Rop_down a b (by rw [htt]; omega), htt]
  · rw [Rop_down a b h, map_add, map_smul, map_smul, Rop_down a b h,
      Rop_up a b (by rw [htt]; omega), htt]

/-- Along a word that stays reduced from `x`, the operators walk through the basis. -/
theorem prod_Rop_single (l : List B) (x : W) (h : ℓ (x * (π l)⁻¹) = ℓ x + l.length) :
    (l.map (Rop cs a b)).prod (Finsupp.single x 1) = Finsupp.single (x * (π l)⁻¹) 1 := by
  induction l with
  | nil => simp
  | cons i l ih =>
    have e : x * (π (i :: l))⁻¹ = x * (π l)⁻¹ * σ i := by
      rw [cs.wordProd_cons, mul_inv_rev, cs.inv_simple, mul_assoc]
    have h1 : ℓ (x * (π l)⁻¹) ≤ ℓ x + l.length :=
      (cs.length_mul_le _ _).trans (by
        rw [cs.length_inv]; exact Nat.add_le_add_left (cs.length_wordProd_le l) _)
    rw [e, List.length_cons] at h
    have h2 : ℓ (x * (π l)⁻¹) = ℓ x + l.length := by
      rcases cs.length_mul_simple (x * (π l)⁻¹) i with h' | h' <;> omega
    rw [List.map_cons, List.prod_cons, Module.End.mul_apply, ih h2, Rop_up a b (by omega), e]

/-- Along a reduced word the operators send `e_1` to the basis vector of the inverse. -/
theorem prod_Rop_one {l : List B} (h : cs.IsReduced l) :
    (l.map (Rop cs a b)).prod (Finsupp.single 1 1) = Finsupp.single (π l)⁻¹ 1 := by
  have := prod_Rop_single (cs := cs) a b l 1 (by
    rw [one_mul, cs.length_inv, cs.length_one, zero_add]; exact h)
  rwa [one_mul] at this

variable {a b}

/-- **The braid relations of the operators.** -/
theorem Rop_braid (hab : ConjInvariant cs a b) (i j : B) :
    altProd (Rop cs a b i) (Rop cs a b j) (M i j)
      = altProd (Rop cs a b j) (Rop cs a b i) (M j i) := by
  have hcomm : ∀ (m : ℕ) (k c d : B), altProd (Rop cs a b c) (Rop cs a b d) m ∘ₗ Lop cs a b k
      = Lop cs a b k ∘ₗ altProd (Rop cs a b c) (Rop cs a b d) m := by
    intro m k
    induction m with
    | zero => intro c d; rfl
    | succ m ih =>
        intro c d
        rw [altProd_succ, Module.End.mul_eq_comp, LinearMap.comp_assoc, ih d c,
          ← LinearMap.comp_assoc, ← Lop_comm_Rop hab, LinearMap.comp_assoc]
  by_cases hij : i = j
  · subst hij; rfl
  by_cases hM : M i j = 0
  · rw [hM, M.symmetric j i, hM]; rfl
  refine eq_of_comm_Lop (fun k => hcomm _ k i j) (fun k => hcomm _ k j i) ?_
  rw [← prod_map_altWord, ← prod_map_altWord,
    prod_Rop_one a b (altWord_isReduced cs hij hM),
    prod_Rop_one a b (altWord_isReduced cs (Ne.symm hij) (by rwa [M.symmetric])),
    altWord_wordProd]

/-- **The regular representation** `T_j ↦ Rop j`. -/
noncomputable def regRep (hab : ConjInvariant cs a b) : H a b M →ₐ[R] Module.End R (W →₀ R) :=
  lift (A := Module.End R (W →₀ R)) (M := fun i j => M i j) R ⟨Rop_mul_Rop a b, Rop_braid hab⟩

/-- `T_w` sends `e_1` to `e_{w⁻¹}`. -/
theorem regRep_Tw_one (hab : ConjInvariant cs a b) (x : W) :
    regRep hab (Tw cs a b x) (Finsupp.single 1 1) = Finsupp.single x⁻¹ 1 := by
  have h : regRep hab (Tw cs a b x) = ((redWord cs x).map (Rop cs a b)).prod := by
    rw [Tw, map_list_prod, List.map_map]
    congr 2
    funext i
    exact lift_T R _ i
  rw [h, prod_Rop_one a b (redWord_isReduced cs x), wordProd_redWord]

/-- **The `T_w` are linearly independent.** -/
theorem linearIndependent_Tw (hab : ConjInvariant cs a b) :
    LinearIndependent R (Tw cs a b) := by
  let φ : H a b M →ₗ[R] (W →₀ R) :=
    (LinearMap.applyₗ (Finsupp.single (1 : W) (1 : R))).comp (regRep hab).toLinearMap
  refine LinearIndependent.of_comp φ ?_
  have hcomp : φ ∘ Tw cs a b = (fun x : W => Finsupp.single x (1 : R)) ∘ (fun x => x⁻¹) := by
    funext x; exact regRep_Tw_one hab x
  rw [hcomp]
  exact (Finsupp.linearIndependent_single_one R W).comp _ inv_injective

/-- **The basis `T_w`** of the generic Hecke algebra of a Coxeter system. -/
noncomputable def basisTw (hab : ConjInvariant cs a b) : Module.Basis W R (H a b M) :=
  Module.Basis.mk (linearIndependent_Tw hab) (span_Tw cs a b).ge

/-- The basis vectors are the `T_w`. -/
@[simp] theorem basisTw_apply (hab : ConjInvariant cs a b) (x : W) :
    basisTw hab x = Tw cs a b x := by
  simp [basisTw]

/-- The `T_w` are pairwise different over a nonzero ring. -/
theorem Tw_injective [Nontrivial R] (hab : ConjInvariant cs a b) :
    Function.Injective (Tw cs a b) :=
  (linearIndependent_Tw hab).injective

/-- **The generators are pairwise different** over a nonzero ring. -/
theorem gen_injective [Nontrivial R] (hab : ConjInvariant cs a b) :
    Function.Injective (gen a b M) := by
  intro i j h
  rw [← Tw_simple cs, ← Tw_simple cs] at h
  exact QOU.Machinery.CoxeterParabolic.simple_injective cs (Tw_injective hab h)

end QOU.IwahoriHecke.Generic
