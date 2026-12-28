import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.MonoidAlgebra.Support
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Finsupp.Supported
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Algebra.Operations

open Finsupp

namespace GolodShafarevich

variable (K : Type*) [Field K] (X : Type*) [DecidableEq X]

abbrev F := MonoidAlgebra K (FreeMonoid X)

instance : DecidableEq (FreeMonoid X) := inferInstanceAs (DecidableEq (List X))

/-- Degree-`k` part: spanned by words of length `k`. -/
noncomputable def D (k : ℕ) : Submodule K (F K X) :=
  MonoidAlgebra.supported K K {w : FreeMonoid X | w.length = k}

variable {K X}

theorem split_eq {a a' u v : FreeMonoid X} (h : a.length = u.length) :
    a * a' = u * v ↔ a = u ∧ a' = v := by
  constructor
  · intro e
    exact List.append_inj e h
  · rintro ⟨rfl, rfl⟩; rfl

theorem mul_apply_split {p q : ℕ} {f g : F K X} (hf : f ∈ D K X p) (hg : g ∈ D K X q)
    {u v : FreeMonoid X} (hu : u.length = p) :
    (f * g).coeff (u * v) = f.coeff u * g.coeff v := by
  rw [MonoidAlgebra.coeff_mul]
  rw [Finsupp.sum, Finset.sum_eq_single u]
  · rw [Finsupp.sum, Finset.sum_eq_single v]
    · simp
    · intro b _ hb; rw [if_neg]; intro e; exact hb ((split_eq rfl).1 e).2
    · intro hv; simp [Finsupp.notMem_support_iff.1 hv]
  · intro a ha hau
    have hal : a.length = p := hf (by simpa using ha)
    rw [Finsupp.sum]; refine Finset.sum_eq_zero fun b _ => ?_
    rw [if_neg]; intro e; exact hau ((split_eq (hal.trans hu.symm)).1 e).1
  · intro hu'; simp [Finsupp.notMem_support_iff.1 hu']

theorem apply_eq_zero_of_mem {p : ℕ} {f : F K X} (hf : f ∈ D K X p) {u : FreeMonoid X}
    (hu : u.length ≠ p) : f.coeff u = 0 := by
  by_contra h; exact hu (hf (by simpa using h))

theorem sum_smul_apply {ι : Type*} [DecidableEq ι] (S : Finset ι) (g : ι → K) (f : ι → F K X)
    (u : FreeMonoid X) : (∑ i ∈ S, g i • f i).coeff u = ∑ i ∈ S, g i * (f i).coeff u := by
  induction S using Finset.induction_on with
  | empty => rfl
  | insert a S ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, MonoidAlgebra.coeff_add, Finsupp.add_apply, ih]; rfl

/-- Products of independent families in degrees `p` and `q` are independent. -/
theorem linearIndependent_mul {p q : ℕ} {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    {b : ι → F K X} {c : κ → F K X} (hb : LinearIndependent K b) (hc : LinearIndependent K c)
    (hbD : ∀ i, b i ∈ D K X p) (hcD : ∀ j, c j ∈ D K X q) :
    LinearIndependent K (fun ij : ι × κ => b ij.1 * c ij.2) := by
  rw [Fintype.linearIndependent_iff] at hb hc ⊢
  intro g hg
  -- coefficient at `u * v`
  have key : ∀ u v : FreeMonoid X, u.length = p →
      ∑ ij : ι × κ, g ij * ((b ij.1).coeff u * (c ij.2).coeff v) = 0 := by
    intro u v hu
    have := congrArg (fun f : F K X => f.coeff (u * v)) hg
    rw [sum_smul_apply] at this
    have z : (0 : F K X).coeff (u * v) = 0 := rfl
    rw [z] at this
    rw [← this]; refine Finset.sum_congr rfl fun ij _ => ?_
    rw [mul_apply_split (hbD ij.1) (hcD ij.2) hu]
  -- for fixed `v`, the `b`-combination vanishes
  have stepB : ∀ v : FreeMonoid X, ∀ i, ∑ j, g (i, j) * (c j).coeff v = 0 := by
    intro v
    apply hb
    ext u
    rw [sum_smul_apply]; show _ = (0 : K)
    by_cases hu : u.length = p
    · rw [← key u v hu, Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => ?_; ring
    · exact Finset.sum_eq_zero fun i _ => by rw [apply_eq_zero_of_mem (hbD i) hu, mul_zero]
  intro ij
  have := hc (fun j => g (ij.1, j)) (by
    ext v
    rw [sum_smul_apply]; show _ = (0 : K)
    exact stepB v ij.1) ij.2
  simpa using this

/-- **Free multiplication of graded pieces:** for `P` in degree `p` and `Q` in degree
`q`, `dim (P * Q) = dim P * dim Q`. -/
theorem finrank_mul {p q : ℕ} (P Q : Submodule K (F K X)) [FiniteDimensional K P]
    [FiniteDimensional K Q] (hP : P ≤ D K X p) (hQ : Q ≤ D K X q) :
    Module.finrank K (P * Q : Submodule K (F K X)) = Module.finrank K P * Module.finrank K Q := by
  set b := Module.finBasis K P
  set c := Module.finBasis K Q
  let b' : Fin _ → F K X := fun i => (b i : F K X)
  let c' : Fin _ → F K X := fun j => (c j : F K X)
  have hbP : Submodule.span K (Set.range b') = P := by
    rw [show Set.range b' = (Submodule.subtype P) '' Set.range b by
      ext x; simp [b']]
    rw [Submodule.span_image, b.span_eq, Submodule.map_top, Submodule.range_subtype]
  have hcQ : Submodule.span K (Set.range c') = Q := by
    rw [show Set.range c' = (Submodule.subtype Q) '' Set.range c by
      ext x; simp [c']]
    rw [Submodule.span_image, c.span_eq, Submodule.map_top, Submodule.range_subtype]
  have hli := linearIndependent_mul (p := p) (q := q)
    (b.linearIndependent.map' P.subtype (Submodule.ker_subtype P))
    (c.linearIndependent.map' Q.subtype (Submodule.ker_subtype Q))
    (fun i => hP (b i).2) (fun j => hQ (c j).2)
  have hli' : LinearIndependent K (fun ij : Fin _ × Fin _ => b' ij.1 * c' ij.2) := hli
  have hspan0 : Submodule.span K (Set.range b') * Submodule.span K (Set.range c') =
      Submodule.span K (Set.range fun ij : Fin _ × Fin _ => b' ij.1 * c' ij.2) := by
    rw [Submodule.span_mul_span]
    congr 1; ext x; simp [Set.mem_mul]
  have hspan : (P * Q : Submodule K (F K X)) =
      Submodule.span K (Set.range fun ij : Fin _ × Fin _ => b' ij.1 * c' ij.2) := by
    rw [hbP, hcQ] at hspan0; exact hspan0
  rw [hspan, finrank_span_eq_card hli', Fintype.card_prod, Fintype.card_fin, Fintype.card_fin,
    Module.finrank_eq_card_basis b, Module.finrank_eq_card_basis c]

theorem mul_le_D {p q : ℕ} {P Q : Submodule K (F K X)} (hP : P ≤ D K X p) (hQ : Q ≤ D K X q) :
    P * Q ≤ D K X (p + q) := by
  rw [Submodule.mul_le]
  intro f hf g hg w hw
  have hw' := MonoidAlgebra.support_coeff_mul_subset f g (by simpa using hw)
  obtain ⟨a, ha, b, hb, rfl⟩ := Finset.mem_mul.1 hw'
  have hal : a.length = p := hP hf (by simpa using ha)
  have hbl : b.length = q := hQ hg (by simpa using hb)
  show (a * b).length = p + q
  rw [FreeMonoid.length_mul, hal, hbl]

variable (V Rel : Submodule K (F K X))

/-- Degree pieces of the two-sided ideal generated by `Rel ≤ V * V` in the algebra
generated by `V`: `I (k+2) = I (k+1) * V + V^k * Rel`. -/
noncomputable def Irel : ℕ → Submodule K (F K X)
  | 0 => ⊥
  | 1 => ⊥
  | (k + 2) => Irel (k + 1) * V ⊔ V ^ k * Rel

variable {V Rel}

theorem pow_le_D (hV : V ≤ D K X 1) : ∀ k, V ^ k ≤ D K X k
  | 0 => by
      rw [pow_zero]
      intro f hf
      obtain ⟨a, rfl⟩ := (Submodule.mem_one).1 hf
      intro w hw
      have : w ∈ ((algebraMap K (F K X)) a).coeff.support := by simpa using hw
      simp [Algebra.algebraMap_eq_smul_one, MonoidAlgebra.one_def] at this
      have hw1 : w = 1 := by
        by_contra hne; exact this (Finsupp.single_eq_of_ne hne)
      subst hw1; rfl
  | (k + 1) => by rw [pow_succ]; exact mul_le_D (pow_le_D hV k) hV

theorem Irel_le (hV : V ≤ D K X 1) (hR : Rel ≤ V * V) : ∀ k, Irel V Rel k ≤ V ^ k
  | 0 => bot_le
  | 1 => bot_le
  | (k + 2) => by
      have e1 : V ^ (k + 2) = V ^ (k + 1) * V := pow_succ _ _
      have e2 : V ^ (k + 2) = V ^ k * (V * V) := by rw [pow_succ, pow_succ, mul_assoc]
      rw [Irel]
      refine sup_le ?_ ?_
      · rw [e1]; exact mul_le_mul_left (Irel_le hV hR (k + 1)) _
      · rw [e2]; exact mul_le_mul_right hR _

theorem Irel_mul_le (hR : Rel ≤ V * V) : ∀ k, Irel V Rel k * V ≤ Irel V Rel (k + 1)
  | 0 => by simp [Irel]
  | (k + 1) => le_sup_left

theorem fd_mul (P Q : Submodule K (F K X)) [FiniteDimensional K P] [FiniteDimensional K Q] :
    FiniteDimensional K (P * Q : Submodule K (F K X)) := by
  set b := Module.finBasis K P
  set c := Module.finBasis K Q
  let b' : Fin _ → F K X := fun i => (b i : F K X)
  let c' : Fin _ → F K X := fun j => (c j : F K X)
  have hbP : Submodule.span K (Set.range b') = P := by
    rw [show Set.range b' = (Submodule.subtype P) '' Set.range b by ext x; simp [b']]
    rw [Submodule.span_image, b.span_eq, Submodule.map_top, Submodule.range_subtype]
  have hcQ : Submodule.span K (Set.range c') = Q := by
    rw [show Set.range c' = (Submodule.subtype Q) '' Set.range c by ext x; simp [c']]
    rw [Submodule.span_image, c.span_eq, Submodule.map_top, Submodule.range_subtype]
  have hspan0 : Submodule.span K (Set.range b') * Submodule.span K (Set.range c') =
      Submodule.span K (Set.range fun ij : Fin _ × Fin _ => b' ij.1 * c' ij.2) := by
    rw [Submodule.span_mul_span]
    congr 1; ext x; simp [Set.mem_mul]
  rw [hbP, hcQ] at hspan0
  rw [hspan0]; exact FiniteDimensional.span_of_finite K (Set.finite_range _)

theorem fd_pow (V : Submodule K (F K X)) [FiniteDimensional K V] :
    ∀ k, FiniteDimensional K (V ^ k : Submodule K (F K X))
  | 0 => by
      rw [pow_zero, Submodule.one_eq_span]; exact FiniteDimensional.span_of_finite K (Set.finite_singleton _)
  | (k + 1) => by
      rw [pow_succ]; haveI := fd_pow V k; exact fd_mul _ _

/-- **Golod–Shafarevich inequality** for the quotient of the free algebra on the span `V`
of `n` letters by the two-sided ideal generated by `r` quadratic relations `Rel ≤ V * V`:
with `a k = dim V^k − dim I_k` the rank of the degree-`k` part of the quotient,
`a (k+2) ≥ n · a (k+1) − r · a k`. -/
theorem golodShafarevich (hV : V ≤ D K X 1) (hR : Rel ≤ V * V) [FiniteDimensional K V]
    (k : ℕ) :
    let a : ℕ → ℤ := fun j => (Module.finrank K (V ^ j : Submodule K (F K X)) : ℤ) -
      Module.finrank K (Irel V Rel j)
    (Module.finrank K V : ℤ) * a (k + 1) - (Module.finrank K Rel : ℤ) * a k ≤ a (k + 2) := by
  intro a
  have fdk := fd_pow V k
  have fdk1 := fd_pow V (k + 1)
  have fdk2 := fd_pow V (k + 2)
  have fdVV : FiniteDimensional K (V * V : Submodule K (F K X)) := fd_mul V V
  haveI : FiniteDimensional K Rel := Submodule.finiteDimensional_of_le hR
  haveI fI : ∀ j, FiniteDimensional K (Irel V Rel j) := fun j =>
    haveI := fd_pow V j; Submodule.finiteDimensional_of_le (Irel_le hV hR j)
  haveI : FiniteDimensional K (Irel V Rel (k + 1) * V : Submodule K (F K X)) := fd_mul _ _
  haveI : FiniteDimensional K (V ^ k * Rel : Submodule K (F K X)) := fd_mul _ _
  have hR2 : Rel ≤ D K X 2 := hR.trans (mul_le_D hV hV)
  have hDk := pow_le_D hV k
  have hDk1 := pow_le_D hV (k + 1)
  -- dimensions of the free products
  have e2 : Module.finrank K (V ^ (k + 2) : Submodule K (F K X)) =
      Module.finrank K (V ^ (k + 1) : Submodule K (F K X)) * Module.finrank K V := by
    rw [pow_succ]; exact finrank_mul _ _ hDk1 hV
  have f1 : Module.finrank K (Irel V Rel (k + 1) * V : Submodule K (F K X)) =
      Module.finrank K (Irel V Rel (k + 1)) * Module.finrank K V :=
    finrank_mul _ _ ((Irel_le hV hR _).trans hDk1) hV
  have f2 : Module.finrank K (V ^ k * Rel : Submodule K (F K X)) =
      Module.finrank K (V ^ k : Submodule K (F K X)) * Module.finrank K Rel :=
    finrank_mul _ _ hDk hR2
  have f3 : Module.finrank K (Irel V Rel k * Rel : Submodule K (F K X)) =
      Module.finrank K (Irel V Rel k) * Module.finrank K Rel :=
    finrank_mul _ _ ((Irel_le hV hR _).trans hDk) hR2
  -- `I_k * Rel` lies in both pieces of `I_(k+2)`
  have hin : Irel V Rel k * Rel ≤ Irel V Rel (k + 1) * V ⊓ V ^ k * Rel := by
    refine le_inf ?_ (mul_le_mul_left (Irel_le hV hR k) _)
    calc Irel V Rel k * Rel ≤ Irel V Rel k * (V * V) := mul_le_mul_right hR _
      _ = Irel V Rel k * V * V := (mul_assoc _ _ _).symm
      _ ≤ Irel V Rel (k + 1) * V := mul_le_mul_left (Irel_mul_le hR k) _
  haveI : FiniteDimensional K (Irel V Rel (k + 1) * V ⊓ V ^ k * Rel : Submodule K (F K X)) :=
    Submodule.finiteDimensional_of_le inf_le_left
  have hle := Submodule.finrank_mono hin
  have hsi := Submodule.finrank_sup_add_finrank_inf_eq (Irel V Rel (k + 1) * V) (V ^ k * Rel)
  have hI2 : Irel V Rel (k + 2) = Irel V Rel (k + 1) * V ⊔ V ^ k * Rel := rfl
  simp only [a]
  rw [e2, hI2]
  rw [f1, f2, f3] at *
  push_cast
  nlinarith [hle, hsi]

/-! ### The degree pieces of the two-sided ideal

For `V = D 1` (all letters), `Irel (D 1) Rel k` is exactly the degree-`k` part of the
two-sided ideal `⊤ * Rel * ⊤` generated by `Rel`. So `a k` in `golodShafarevich` is the rank of
the degree-`k` part of the quotient algebra `F K X ⧸ (Rel)`. -/

theorem one_mem_D_zero : (1 : F K X) ∈ D K X 0 := by
  intro w hw
  have : w ∈ (Finsupp.single (1 : FreeMonoid X) (1 : K)).support := by
    simpa [MonoidAlgebra.one_def] using hw
  rw [Finsupp.support_single_ne_zero _ one_ne_zero, Finset.mem_singleton] at this
  subst this; rfl

theorem D_zero_le_one : D K X 0 ≤ 1 := by
  intro f hf
  have hsupp : ∀ w ∈ f.coeff.support, w = 1 := fun w hw =>
    FreeMonoid.length_eq_zero.1 (hf (by simpa using hw))
  have : f = algebraMap K (F K X) (f.coeff 1) := by
    ext w
    by_cases hw : w = 1
    · subst hw; simp [Algebra.algebraMap_eq_smul_one, MonoidAlgebra.one_def]
    · have : f.coeff w = 0 := by
        by_contra h; exact hw (hsupp w (by simpa using h))
      rw [this, Algebra.algebraMap_eq_smul_one, MonoidAlgebra.one_def]
      simp [Finsupp.single_apply, Ne.symm hw]
  rw [this]; exact Submodule.algebraMap_mem _

theorem D_succ_le (k : ℕ) : D K X (k + 1) ≤ D K X k * D K X 1 := by
  rw [D, MonoidAlgebra.supported_eq_span_single, Submodule.span_le]
  rintro _ ⟨w, hw, rfl⟩
  have hw : w.length = k + 1 := hw
  let u : FreeMonoid X := FreeMonoid.ofList (w.toList.take k)
  let v : FreeMonoid X := FreeMonoid.ofList (w.toList.drop k)
  have huv : u * v = w := by
    apply FreeMonoid.toList.injective
    simp [u, v, FreeMonoid.toList_mul, List.take_append_drop]
  have hu : u ∈ {w : FreeMonoid X | w.length = k} := by
    show (w.toList.take k).length = k
    rw [List.length_take]; exact min_eq_left (by rw [← FreeMonoid.length]; omega)
  have hv : v ∈ {w : FreeMonoid X | w.length = 1} := by
    show (w.toList.drop k).length = 1
    rw [List.length_drop, ← FreeMonoid.length, hw]; omega
  have hsplit : (MonoidAlgebra.single (u * v) (1 : K) : F K X) =
      MonoidAlgebra.single u 1 * MonoidAlgebra.single v 1 := by
    rw [MonoidAlgebra.single_mul_single, one_mul]
  have h1 : (MonoidAlgebra.single u 1 : F K X) ∈ D K X k := Finsupp.single_mem_supported K _ hu
  have h2 : (MonoidAlgebra.single v 1 : F K X) ∈ D K X 1 := Finsupp.single_mem_supported K _ hv
  have h3 : (MonoidAlgebra.single w (1 : K) : F K X) ∈ D K X k * D K X 1 := by
    rw [← huv, hsplit]; exact Submodule.mul_mem_mul h1 h2
  exact h3

theorem D_le_pow : ∀ k, D K X k ≤ D K X 1 ^ k
  | 0 => by rw [pow_zero]; exact D_zero_le_one
  | (k + 1) => (D_succ_le k).trans (by rw [pow_succ]; exact mul_le_mul_left (D_le_pow k) _)

theorem pow_D_one (k : ℕ) : D K X 1 ^ k = D K X k :=
  le_antisymm (pow_le_D le_rfl k) (D_le_pow k)

omit [DecidableEq X] in
theorem iSup_D : ⨆ k, D K X k = ⊤ := by
  unfold D
  have h := congrArg (Submodule.map (MonoidAlgebra.coeffLinearEquiv (S := K) K).symm.toLinearMap)
    (Finsupp.supported_iUnion (M := K) (R := K) fun k => {w : FreeMonoid X | w.length = k})
  simp only [Submodule.map_iSup, ← MonoidAlgebra.supported_eq_map] at h
  rw [← h, eq_top_iff]
  intro f _ w _
  exact Set.mem_iUnion.2 ⟨w.length, rfl⟩

/-- Each product `D i * Rel * D j` lies in `Irel (D 1) Rel (i + 2 + j)`. -/
theorem D_mul_Rel_mul_D_le (hR : Rel ≤ D K X 1 * D K X 1) (i : ℕ) :
    ∀ j, D K X i * Rel * D K X j ≤ Irel (D K X 1) Rel (i + 2 + j)
  | 0 => by
      calc D K X i * Rel * D K X 0 ≤ D K X i * Rel * 1 := mul_le_mul_right D_zero_le_one _
        _ = D K X 1 ^ i * Rel := by rw [mul_one, pow_D_one]
        _ ≤ Irel (D K X 1) Rel (i + 2 + 0) := by
          show _ ≤ Irel (D K X 1) Rel (i + 2)
          rw [Irel]; exact le_sup_right
  | (j + 1) => by
      calc D K X i * Rel * D K X (j + 1) ≤ D K X i * Rel * (D K X j * D K X 1) :=
            mul_le_mul_right (D_succ_le j) _
        _ = D K X i * Rel * D K X j * D K X 1 := by simp only [mul_assoc]
        _ ≤ Irel (D K X 1) Rel (i + 2 + j) * D K X 1 :=
            mul_le_mul_left (D_mul_Rel_mul_D_le hR i j) _
        _ ≤ Irel (D K X 1) Rel (i + 2 + (j + 1)) := Irel_mul_le hR _

theorem Irel_le_ideal (hR : Rel ≤ D K X 1 * D K X 1) :
    ∀ k, Irel (D K X 1) Rel k ≤ ⊤ * Rel * ⊤
  | 0 => bot_le
  | 1 => bot_le
  | (k + 2) => by
      rw [Irel]
      refine sup_le ?_ ?_
      · calc Irel (D K X 1) Rel (k + 1) * D K X 1 ≤ (⊤ * Rel * ⊤) * ⊤ :=
              mul_le_mul' (Irel_le_ideal hR (k + 1)) le_top
          _ ≤ ⊤ * Rel * ⊤ := by rw [mul_assoc (⊤ * Rel)]; exact mul_le_mul_right le_top _
      · calc D K X 1 ^ k * Rel ≤ ⊤ * Rel * 1 := by rw [mul_one]; exact mul_le_mul_left le_top _
          _ ≤ ⊤ * Rel * ⊤ := mul_le_mul_right le_top _

/-- The projection onto degree `k`. -/
noncomputable def proj (k : ℕ) : F K X →ₗ[K] F K X :=
  (MonoidAlgebra.coeffLinearEquiv K).symm.toLinearMap ∘ₗ (Finsupp.supported K K _).subtype ∘ₗ
    Finsupp.restrictDom K K {w : FreeMonoid X | w.length = k} ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv K).toLinearMap

theorem proj_of_mem {k : ℕ} {f : F K X} (hf : f ∈ D K X k) : proj k f = f := by
  simp only [proj, LinearMap.comp_apply, Submodule.subtype_apply, Finsupp.restrictDom_apply]
  exact congrArg MonoidAlgebra.ofCoeff <| (Finsupp.filter_eq_self_iff _ f.coeff).2 fun w hw => hf (by simpa using hw)

theorem proj_of_mem_ne {j k : ℕ} (hjk : j ≠ k) {f : F K X} (hf : f ∈ D K X j) :
    proj k f = 0 := by
  simp only [proj, LinearMap.comp_apply, Submodule.subtype_apply, Finsupp.restrictDom_apply]
  refine congrArg MonoidAlgebra.ofCoeff <| (Finsupp.filter_eq_zero_iff _ f.coeff).2 fun w hw => ?_
  by_contra h
  exact hjk ((hf (by simpa using h)).symm.trans hw)

/-- **The degree pieces of the ideal.** For relations `Rel ≤ D 1 * D 1`, the degree-`k` part of
the two-sided ideal generated by `Rel` is `Irel (D 1) Rel k`. -/
theorem ideal_inf_D (hR : Rel ≤ D K X 1 * D K X 1) (k : ℕ) :
    (⊤ * Rel * ⊤) ⊓ D K X k = Irel (D K X 1) Rel k := by
  have hR2 : Rel ≤ D K X 2 := hR.trans (mul_le_D le_rfl le_rfl)
  apply le_antisymm
  · rintro x ⟨hxI, hxD⟩
    rw [← proj_of_mem hxD]
    have hI : (⊤ * Rel * ⊤ : Submodule K (F K X)) = ⨆ i, ⨆ j, D K X i * Rel * D K X j := by
      rw [← iSup_D, Submodule.iSup_mul, Submodule.mul_iSup]
      simp_rw [Submodule.iSup_mul]
      exact iSup_comm
    rw [hI] at hxI
    have hmap : Submodule.map (proj k) (⨆ i, ⨆ j, D K X i * Rel * D K X j) ≤
        Irel (D K X 1) Rel k := by
      simp only [Submodule.map_iSup, iSup_le_iff]
      intro i j
      rintro _ ⟨y, hy, rfl⟩
      have hyD : y ∈ D K X (i + 2 + j) := mul_le_D (mul_le_D le_rfl hR2) le_rfl hy
      by_cases hk : i + 2 + j = k
      · subst hk; rw [proj_of_mem hyD]; exact D_mul_Rel_mul_D_le hR i j hy
      · rw [proj_of_mem_ne hk hyD]; exact zero_mem _
    exact hmap ⟨x, hxI, rfl⟩
  · exact le_inf (Irel_le_ideal hR k)
      ((Irel_le le_rfl hR k).trans (pow_le_D le_rfl k))

/-- **Golod–Shafarevich for the quotient algebra.** For the free algebra on the letters `X`
modulo the two-sided ideal generated by quadratic relations `Rel`, with
`a k = dim D k − dim ((Rel) ∩ D k)` the rank of the degree-`k` part of the quotient,
`dim D 1 · a (k+1) − dim Rel · a k ≤ a (k+2)`. -/
theorem golodShafarevich_quotient [FiniteDimensional K (D K X 1)]
    (hR : Rel ≤ D K X 1 * D K X 1) (k : ℕ) :
    let a : ℕ → ℤ := fun j => (Module.finrank K (D K X j) : ℤ) -
      Module.finrank K ((⊤ * Rel * ⊤ : Submodule K (F K X)) ⊓ D K X j : Submodule K (F K X))
    (Module.finrank K (D K X 1) : ℤ) * a (k + 1) - (Module.finrank K Rel : ℤ) * a k ≤
      a (k + 2) := by
  intro a
  have h := golodShafarevich (V := D K X 1) le_rfl hR k
  simp only [a]
  rw [ideal_inf_D hR (k + 1), ideal_inf_D hR k, ideal_inf_D hR (k + 2),
    ← pow_D_one (K := K) (X := X) (k + 1), ← pow_D_one (K := K) (X := X) (k + 2),
    ← pow_D_one (K := K) (X := X) k]
  exact h

end GolodShafarevich
