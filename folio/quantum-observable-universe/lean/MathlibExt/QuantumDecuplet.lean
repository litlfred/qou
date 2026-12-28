import MathlibExt.QuantumColourCount
import QOU.EightfoldWay.SymmetricChannelDimension

/-!
# The block `(3)` of three strands has rank ten

`A` is a commutative ring and `q ∈ Aˣ`. On `V ⊗ V ⊗ V`, for the vector module `V` of
`U_q(𝔰𝔩₃)`, the `q`-symmetriser `e = ∑_w q^{ℓ(w)} T_w` satisfies `e² = c e` with
`c = (1 + q²)(1 + q² + q⁴)`. When `c` is a unit, the block `(3)`, on which both crossings act by `q`,
is free of rank ten. The images `e (e_a ⊗ e_b ⊗ e_c)` with `a ≤ b ≤ c` are a basis of weight vectors,
and their ten weights are distinct.

The coordinates are the functionals `lam d`, the sum of `q^{inv(a,b,c)}` times the coefficient of
`e_a ⊗ e_b ⊗ e_c` over the words with letters `d`: they satisfy `lam d ∘ σᵢ = q lam d`.

* `block3Basis`: the basis.
* `symmetric_channel_two`: the words in two of the letters, where the block has rank four.
* `decuplet_every_item`: every item, with the count for two flavours and the balance of quantum
  dimensions.
-/

universe u

open TensorProduct UqSl2Mod

namespace QuantumWeight

namespace QWt

variable {A : Type u} [CommRing A] (q : Aˣ)

/-- The ten sorted words in three letters. -/
def sortedWord : Fin 10 → Fin 3 × Fin 3 × Fin 3 :=
  ![(0, 0, 0), (0, 0, 1), (0, 1, 1), (1, 1, 1), (0, 0, 2), (0, 1, 2), (1, 1, 2), (0, 2, 2),
    (1, 2, 2), (2, 2, 2)]

/-- The number of the sorted word with the letters `a`, `b`, `c`. -/
def slot (a b c : Fin 3) : Fin 10 :=
  let n := fun i : Fin 3 =>
    (if a = i then 1 else 0) + (if b = i then 1 else 0) + if c = i then 1 else (0 : ℕ)
  if n 2 = 0 then (if n 1 = 0 then 0 else if n 1 = 1 then 1 else if n 1 = 2 then 2 else 3)
  else if n 2 = 1 then (if n 1 = 0 then 4 else if n 1 = 1 then 5 else 6)
  else if n 2 = 2 then (if n 1 = 0 then 7 else 8) else 9

/-- The number of inversions of the word `a b c`. -/
def inver (a b c : Fin 3) : ℕ :=
  (if b < a then 1 else 0) + (if c < a then 1 else 0) + if c < b then 1 else 0

/-- The coordinates on the block `(3)`. -/
noncomputable def lam (q : Aˣ) : V3 A →ₗ[A] (Fin 10 → A) :=
  ((bb 2 A).tensorProduct (vb 2 A)).constr A fun p =>
    (q : A) ^ inver p.1.1 p.1.2 p.2 • (Pi.single (slot p.1.1 p.1.2 p.2) 1 : Fin 10 → A)

lemma lam_e3 (a b c : Fin 3) :
    lam q (e3 (A := A) a b c) = (q : A) ^ inver a b c • (Pi.single (slot a b c) 1 : Fin 10 → A) := by
  rw [e3, ← bb_apply, ← vb_apply, ← Module.Basis.tensorProduct_apply, lam,
    Module.Basis.constr_basis]

lemma lam_sig1 (x : V3 A) : lam q (sig1 q x) = (q : A) • lam q x := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have h : lam q ∘ₗ sig1 q = (q : A) • lam (A := A) q := e3_ext fun a b c => by
    rw [LinearMap.comp_apply, LinearMap.smul_apply, sig1_e3]
    fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [lam_e3, inver, slot] <;>
      try match_scalars
    all_goals
      first
      | ring1
      | linear_combination hq
      | linear_combination -hq
      | linear_combination (q : A) * hq
      | linear_combination -(q : A) * hq
      | linear_combination (q : A) ^ 2 * hq
      | linear_combination -(q : A) ^ 2 * hq
  exact LinearMap.congr_fun h x

lemma lam_sig2 (x : V3 A) : lam q (sig2 q x) = (q : A) • lam q x := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have h : lam q ∘ₗ sig2 q = (q : A) • lam (A := A) q := e3_ext fun a b c => by
    rw [LinearMap.comp_apply, LinearMap.smul_apply, sig2_e3]
    fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [lam_e3, inver, slot] <;>
      try match_scalars
    all_goals
      first
      | ring1
      | linear_combination hq
      | linear_combination -hq
      | linear_combination (q : A) * hq
      | linear_combination -(q : A) * hq
      | linear_combination (q : A) ^ 2 * hq
      | linear_combination -(q : A) ^ 2 * hq
  exact LinearMap.congr_fun h x

/-- The coordinates of a symmetrised vector are `c` times its coordinates. -/
lemma lam_ySym (x : V3 A) : lam q (ySym q x) = (dsym q : A) • lam q x := by
  simp only [ySym, HeckeThree.symm, LinearMap.add_apply, LinearMap.smul_apply,
    Module.End.one_apply, Module.End.mul_apply, map_add, map_smul, lam_sig1, lam_sig2, dsym]
  module

/-- Sorting a word costs `q` for each inversion. -/
lemma pr3_sort (a b c : Fin 3) : pr3 (A := A) q (e3 a b c) =
    (q : A) ^ inver a b c •
      pr3 q (e3 (sortedWord (slot a b c)).1 (sortedWord (slot a b c)).2.1 (sortedWord (slot a b c)).2.2) := by
  have s01 := fun c => pr3_swap1 (A := A) (q := q) c (show (0 : Fin 3) < 1 by decide)
  have s02 := fun c => pr3_swap1 (A := A) (q := q) c (show (0 : Fin 3) < 2 by decide)
  have s12 := fun c => pr3_swap1 (A := A) (q := q) c (show (1 : Fin 3) < 2 by decide)
  have t01 := fun a => pr3_swap2 (A := A) (q := q) a (show (0 : Fin 3) < 1 by decide)
  have t02 := fun a => pr3_swap2 (A := A) (q := q) a (show (0 : Fin 3) < 2 by decide)
  have t12 := fun a => pr3_swap2 (A := A) (q := q) a (show (1 : Fin 3) < 2 by decide)
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [inver, slot, sortedWord, s01, s02, s12, t01, t02, t12, smul_smul, pow_succ, mul_assoc]

/-- The symmetrised sorted words. -/
noncomputable def symWord (i : Fin 10) : block3 (A := A) q :=
  pr3 q (e3 (sortedWord i).1 (sortedWord i).2.1 (sortedWord i).2.2)

lemma slot_word (i : Fin 10) : slot (sortedWord i).1 (sortedWord i).2.1 (sortedWord i).2.2 = i := by
  revert i; decide

lemma inver_word (i : Fin 10) : inver (sortedWord i).1 (sortedWord i).2.1 (sortedWord i).2.2 = 0 := by
  revert i; decide

lemma lam_symWord (i : Fin 10) : lam q (symWord (A := A) q i).1 = (dsym q : A) • (Pi.single i 1 : Fin 10 → A) := by
  change lam q (ySym q _) = _
  rw [lam_ySym, lam_e3, slot_word, inver_word, pow_zero, one_smul]

/-- A symmetrised vector is the sum of its coordinates times the symmetrised sorted words. -/
lemma pr3_eq_sum (x : V3 A) : pr3 q x = ∑ i, lam q x i • symWord q i := by
  let g : V3 A →ₗ[A] block3 (A := A) q :=
    ∑ i, (LinearMap.toSpanSingleton A _ (symWord q i)) ∘ₗ (LinearMap.proj i ∘ₗ lam q)
  have h : pr3 q = g := e3_ext fun a b c => by
    simp only [g, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply,
      LinearMap.toSpanSingleton_apply, LinearMap.proj_apply, lam_e3, Pi.smul_apply, smul_eq_mul,
      Pi.single_apply, mul_ite, mul_one, mul_zero, ite_smul, zero_smul, Finset.sum_ite_eq',
      Finset.mem_univ, if_true]
    exact pr3_sort q a b c
  rw [h]
  simp only [g, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply,
    LinearMap.toSpanSingleton_apply, LinearMap.proj_apply]

variable {q}

/-- **The block `(3)` is free of rank ten**, on the symmetrised sorted words, when `c` is a unit. -/
noncomputable def block3Basis (h : IsUnit (dsym q : A)) : Module.Basis (Fin 10) A (block3 (A := A) q) :=
  Module.Basis.ofEquivFun (LinearEquiv.ofLinear
    ((h.unit⁻¹ : Aˣ).1 • (lam q ∘ₗ (block3 q).subtype))
    (∑ i, (LinearMap.toSpanSingleton A _ (symWord q i)) ∘ₗ LinearMap.proj i)
    (LinearMap.pi_ext' fun i => LinearMap.ext_ring (by
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.coeFn_sum, Finset.sum_apply,
        LinearMap.single_apply, LinearMap.proj_apply, LinearMap.toSpanSingleton_apply,
        LinearMap.id_apply, Pi.single_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq',
        Finset.mem_univ, if_true, Submodule.subtype_apply, lam_symWord, smul_smul]
      rw [IsUnit.val_inv_mul, one_smul]))
    (LinearMap.ext fun x => by
      have h1 := pr3_eq_sum q x.1
      have h2 : pr3 q x.1 = dsym q • x := Subtype.ext (ySym_block3 q x.2)
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.coeFn_sum, Finset.sum_apply,
        LinearMap.proj_apply, LinearMap.toSpanSingleton_apply, LinearMap.id_apply, Pi.smul_apply,
        Submodule.subtype_apply, smul_assoc]
      rw [← Finset.smul_sum, ← h1, h2, smul_smul, IsUnit.val_inv_mul, one_smul]))

lemma block3Basis_apply (h : IsUnit (dsym q : A)) (i : Fin 10) :
    block3Basis h i = symWord q i := by
  rw [block3Basis, Module.Basis.coe_ofEquivFun]
  change (∑ j, (LinearMap.toSpanSingleton A _ (symWord q j)) ∘ₗ LinearMap.proj j)
    (Pi.single i 1) = _
  rw [LinearMap.coeFn_sum, Finset.sum_apply, Finset.sum_eq_single i (fun j _ hj => by
      rw [LinearMap.comp_apply, LinearMap.toSpanSingleton_apply, LinearMap.proj_apply,
        Pi.single_eq_of_ne hj, zero_smul]) (fun h => absurd (Finset.mem_univ i) h),
    LinearMap.comp_apply, LinearMap.toSpanSingleton_apply, LinearMap.proj_apply,
    Pi.single_eq_same, one_smul]

/-- The weight of a sorted word. -/
def wordWt (i : Fin 10) : Fin 2 → ℤ := vwt (sortedWord i).1 + vwt (sortedWord i).2.1 + vwt (sortedWord i).2.2

/-- The quark content `(n_u, n_d, n_s)` of a sorted word. -/
def content (i : Fin 10) : ℕ × ℕ × ℕ :=
  let n := fun k : Fin 3 => (if (sortedWord i).1 = k then 1 else 0) +
    (if (sortedWord i).2.1 = k then 1 else 0) + if (sortedWord i).2.2 = k then 1 else 0
  (n 0, n 1, n 2)

lemma wordWt_injective : Function.Injective wordWt := by
  intro i j; revert i j; decide

section TwoLetters

variable (q)

/-- The span of the words in the letters `0` and `1`. -/
def twoLetters (A : Type u) [CommRing A] : Submodule A (V3 A) :=
  Submodule.span A (Set.range fun w : Fin 2 × Fin 2 × Fin 2 =>
    e3 w.1.castSucc w.2.1.castSucc w.2.2.castSucc)

lemma e3_mem_two (a b c : Fin 2) : e3 (A := A) a.castSucc b.castSucc c.castSucc ∈ twoLetters A :=
  Submodule.subset_span ⟨(a, b, c), rfl⟩

lemma sig1_two {x : V3 A} (h : x ∈ twoLetters A) : sig1 q x ∈ twoLetters A := by
  induction h using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨a, b, c⟩, rfl⟩ := hx
    simp only [sig1_e3]
    split_ifs
    · exact Submodule.smul_mem _ _ (e3_mem_two a b c)
    · exact Submodule.add_mem _ (e3_mem_two b a c) (Submodule.smul_mem _ _ (e3_mem_two a b c))
    · exact e3_mem_two b a c
  | zero => rw [LinearMap.map_zero]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [LinearMap.map_add]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [LinearMap.map_smul]; exact Submodule.smul_mem _ _ hx

lemma sig2_two {x : V3 A} (h : x ∈ twoLetters A) : sig2 q x ∈ twoLetters A := by
  induction h using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨a, b, c⟩, rfl⟩ := hx
    simp only [sig2_e3]
    split_ifs
    · exact Submodule.smul_mem _ _ (e3_mem_two a b c)
    · exact Submodule.add_mem _ (e3_mem_two a c b) (Submodule.smul_mem _ _ (e3_mem_two a b c))
    · exact e3_mem_two a c b
  | zero => rw [LinearMap.map_zero]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [LinearMap.map_add]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [LinearMap.map_smul]; exact Submodule.smul_mem _ _ hx

lemma ySym_two {x : V3 A} (h : x ∈ twoLetters A) : ySym q x ∈ twoLetters A := by
  have h1 := sig1_two q h
  have h2 := sig2_two q h
  simp only [ySym, HeckeThree.symm, LinearMap.add_apply, LinearMap.smul_apply,
    Module.End.one_apply, Module.End.mul_apply]
  exact add_mem (add_mem (add_mem (add_mem (add_mem h (Submodule.smul_mem _ _ h1))
    (Submodule.smul_mem _ _ h2)) (Submodule.smul_mem _ _ (sig1_two q h2)))
    (Submodule.smul_mem _ _ (sig2_two q h1)))
    (Submodule.smul_mem _ _ (sig1_two q (sig2_two q h1)))

/-- **The symmetric channel at two flavours is free of rank four.** The crossings preserve the span of
the words in two letters, and the block `(3)` in it has the basis of the symmetrised words `000`, `001`,
`011`, `111`. -/
theorem symmetric_channel_two (hc : IsUnit ((1 + (q : A) ^ 2) * (1 + (q : A) ^ 2 + (q : A) ^ 4))) :
    (∀ x ∈ twoLetters A, sig1 q x ∈ twoLetters A ∧ sig2 q x ∈ twoLetters A) ∧
    ∃ b : Module.Basis (Fin 4) A ↥(block3 (A := A) q ⊓ twoLetters A),
      ∀ i, (b i : V3 A) = ySym q (e3 (sortedWord (i.castLE (by omega))).1
        (sortedWord (i.castLE (by omega))).2.1 (sortedWord (i.castLE (by omega))).2.2) := by
  refine ⟨fun x hx => ⟨sig1_two q hx, sig2_two q hx⟩, ?_⟩
  have hd : (dsym q : A) = (1 + (q : A) ^ 2) * (1 + (q : A) ^ 2 + (q : A) ^ 4) := by
    rw [dsym]; ring
  rw [← hd] at hc
  let f : Fin 4 → V3 A := fun i => ySym q (e3 (sortedWord (i.castLE (by omega))).1
        (sortedWord (i.castLE (by omega))).2.1 (sortedWord (i.castLE (by omega))).2.2)
  have hli : LinearIndependent A f := by
    have h := ((block3Basis hc).linearIndependent.map' (block3 q).subtype
      (Submodule.ker_subtype _)).comp (Fin.castLE (by omega : 4 ≤ 10)) (Fin.castLE_injective _)
    have e : f = (block3 q).subtype ∘ block3Basis hc ∘ Fin.castLE (by omega : 4 ≤ 10) := by
      funext i
      exact (congrArg Subtype.val (block3Basis_apply hc _)).symm
    rw [e]; exact h
  have hsp : Submodule.span A (Set.range f) = block3 q ⊓ twoLetters A := by
    refine le_antisymm (Submodule.span_le.2 ?_) fun x hx => ?_
    · rintro _ ⟨i, rfl⟩
      refine ⟨ySym_mem q _, ySym_two q ?_⟩
      fin_cases i
      · exact e3_mem_two 0 0 0
      · exact e3_mem_two 0 0 1
      · exact e3_mem_two 0 1 1
      · exact e3_mem_two 1 1 1
    · have h1 : ∀ y ∈ twoLetters A, ySym q y ∈ Submodule.span A (Set.range f) := by
        intro y hy
        induction hy using Submodule.span_induction with
        | mem y hy =>
          obtain ⟨⟨a, b, c⟩, rfl⟩ := hy
          have h := congrArg Subtype.val (pr3_sort (A := A) q a.castSucc b.castSucc c.castSucc)
          change ySym q _ = _ • ySym q _ at h
          rw [show ySym q (e3 (a, b, c).1.castSucc (a, b, c).2.1.castSucc (a, b, c).2.2.castSucc) = _ from h]
          refine Submodule.smul_mem _ _ (Submodule.subset_span ?_)
          fin_cases a <;> fin_cases b <;> fin_cases c
          · exact ⟨0, rfl⟩
          · exact ⟨1, rfl⟩
          · exact ⟨1, rfl⟩
          · exact ⟨2, rfl⟩
          · exact ⟨1, rfl⟩
          · exact ⟨2, rfl⟩
          · exact ⟨2, rfl⟩
          · exact ⟨3, rfl⟩
        | zero => rw [LinearMap.map_zero]; exact Submodule.zero_mem _
        | add x y _ _ hx hy => rw [LinearMap.map_add]; exact Submodule.add_mem _ hx hy
        | smul r x _ hx => rw [LinearMap.map_smul]; exact Submodule.smul_mem _ _ hx
      have h2 := ySym_block3 q hx.1
      have h3 : x = (hc.unit⁻¹ : Aˣ).1 • ySym q x := by
        rw [h2, smul_smul, IsUnit.val_inv_mul, one_smul]
      rw [h3]; exact Submodule.smul_mem _ _ (h1 x hx.2)
  refine ⟨(Module.Basis.span hli).map (LinearEquiv.ofEq _ _ hsp), fun i => ?_⟩
  rw [Module.Basis.map_apply]
  exact Module.Basis.span_apply hli i

end TwoLetters

/-- **Every item of the page on the symmetric channel of three flavours.** -/
theorem decuplet_every_item (q : Aˣ) :
    -- the symmetriser, and the number by which it fails to be idempotent
    (ySym (A := A) q * ySym q = ((1 + (q : A) ^ 2) * (1 + (q : A) ^ 2 + (q : A) ^ 4)) • ySym q) ∧
    ((1 : A) + 1 ^ 2) * (1 + 1 ^ 2 + 1 ^ 4) = 6 ∧
    -- its image is the channel, free of rank ten on weight vectors with ten distinct weights
    (∀ hc : IsUnit ((1 + (q : A) ^ 2) * (1 + (q : A) ^ 2 + (q : A) ^ 4)),
      LinearMap.range (ySym (A := A) q) = block3 q ∧
      ∃ b : Module.Basis (Fin 10) A (block3 (A := A) q),
        (∀ i, (b i : V3 A) = ySym q (e3 (sortedWord i).1 (sortedWord i).2.1 (sortedWord i).2.2)) ∧
        ∀ i, (act3 q).P (wordWt i) (b i : V3 A) = b i) ∧
    Function.Injective wordWt ∧
    -- two flavours: the crossings preserve the words in two letters, and the channel has rank four there
    (∀ _ : IsUnit ((1 + (q : A) ^ 2) * (1 + (q : A) ^ 2 + (q : A) ^ 4)),
      (∀ x ∈ twoLetters A, sig1 q x ∈ twoLetters A ∧ sig2 q x ∈ twoLetters A) ∧
      ∃ b : Module.Basis (Fin 4) A ↥(block3 (A := A) q ⊓ twoLetters A),
        ∀ i, (b i : V3 A) = ySym q (e3 (sortedWord (i.castLE (by omega))).1
          (sortedWord (i.castLE (by omega))).2.1 (sortedWord (i.castLE (by omega))).2.2)) ∧
    -- the contents: the ten triples of sum three, isospin and hypercharge of the table
    (∀ d : ℕ × ℕ × ℕ, d.1 + d.2.1 + d.2.2 = 3 ↔ ∃ i, content i = d) ∧
    Function.Injective content ∧
    (List.ofFn fun i => ((((content i).1 : ℚ) - (content i).2.1) / 2, 1 - ((content i).2.2 : ℚ))) =
      [(3 / 2, 1), (1 / 2, 1), (-1 / 2, 1), (-3 / 2, 1), (1, 0), (0, 0), (-1, 0), (1 / 2, -1),
        (-1 / 2, -1), (0, -2)] ∧
    -- the classical forms of degree three in three and in two variables
    (∀ (K : Type*) [CommSemiring K] [StrongRankCondition K],
      Module.finrank K (MvPolynomial.homogeneousSubmodule (Fin 3) K 3) = 10 ∧
      Module.finrank K (MvPolynomial.homogeneousSubmodule (Fin 2) K 3) = 4) ∧
    -- the balance of quantum dimensions
    ((q : A) ^ 2 + ((q⁻¹ : Aˣ) : A) ^ 2) * qInt q 5 + 2 * (qInt q 2 * qInt q 4) + 1 =
      (qInt q 3 : A) ^ 3 := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have hd : (dsym q : A) = (1 + (q : A) ^ 2) * (1 + (q : A) ^ 2 + (q : A) ^ 4) := by
    rw [dsym]; ring
  refine ⟨?_, by norm_num, fun hc => ⟨?_, block3Basis (hd ▸ hc), fun i => ?_, fun i => ?_⟩,
    wordWt_injective, fun hc => symmetric_channel_two q hc, fun d => ⟨fun h => ?_, ?_⟩, ?_, ?_, fun K _ _ =>
      ⟨QOU.EightfoldWay.SymmetricChannelDimension.decuplet_dim,
        QOU.EightfoldWay.SymmetricChannelDimension.quadruplet_dim⟩, ?_⟩
  · refine LinearMap.ext fun x => ?_
    rw [Module.End.mul_apply, LinearMap.smul_apply, ← hd]
    exact ySym_block3 q (ySym_mem q x)
  · refine le_antisymm (by rintro _ ⟨x, rfl⟩; exact ySym_mem q x) fun x hx => ?_
    rw [← hd] at hc
    refine ⟨(hc.unit⁻¹ : Aˣ).1 • x, ?_⟩
    rw [map_smul, ySym_block3 q hx, smul_smul, IsUnit.val_inv_mul, one_smul]
  · rw [block3Basis_apply]; rfl
  · rw [block3Basis_apply]
    exact ((intertwines_symm q (q : A)).P _ _).symm.trans
      (congrArg (ySym q) ((act3_P _ _ _ _ _).trans (if_pos rfl)))
  · obtain ⟨a, b, c⟩ := d
    have ha : a ≤ 3 := by simp only at h; omega
    have hb : b ≤ 3 := by simp only at h; omega
    have hc : c = 3 - a - b := by simp only at h; omega
    subst hc
    interval_cases a <;> interval_cases b <;> first | (exfalso; revert h; decide) | decide
  · rintro ⟨i, rfl⟩; revert i; decide
  · intro i j; revert i j; decide
  · decide +kernel
  · simp only [qInt_succ, qInt_zero]
    generalize ((q⁻¹ : Aˣ) : A) = p at hq ⊢
    linear_combination (-2 * p ^ 4 - 4 * p ^ 3 * (q : A) - 5 * p ^ 2 * (q : A) ^ 2 -
      4 * p * (q : A) ^ 3 - p * (q : A) - 2 * (q : A) ^ 4 - 1) * hq

end QWt

end QuantumWeight
