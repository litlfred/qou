import QOU.Transcendental.Representations.SU2Irreducibles
import MathlibExt.SpinLabelsClassification
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Topology.Instances.Matrix
import Mathlib.Analysis.Complex.Basic

/-!
# `SU(2)` itself: its irreducible representations, Clebsch–Gordan, and `Sym²` of the adjoint

The statements for Mathlib's group `SU(2)`, the unitary `2 × 2` matrices of determinant `1`. This
is a thin file: it identifies that group with the unitary elements of `SL₂(ℂ)` (`isSU2`) and reads
off the results of `MathlibExt.SL2ClebschGordan` and
`QOU.Transcendental.Representations.SU2Irreducibles`.

* `spinRep n`: the representation `V_{n/2}` of `SU(2)`, on binary forms of degree `n`.
* `clebsch_gordan`: `V_{m/2} ⊗ V_{n/2} ≅ ⊕_k V_{(m+n)/2−k}`, and the swap for `m = n`.
* `sym2_adjoint`: `Sym²(V_1) ≅ V_0 ⊕ V_2`.
* `spinRep_irreducible`, `exists_iso_spinRep`: the irreducible continuous representations of finite
  dimension are the `spinRep n`, each once.
* `spin_labels`: this together with the simple modules of `U_q(sl₂)`, `q` not a root of unity.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace QOU.SU2

/-- The group `SU(2)`. -/
abbrev SU₂ : Type := ↥(Matrix.specialUnitaryGroup (Fin 2) ℂ)

/-- The entries of an element of `SU(2)`, as an element of `SL₂(ℂ)`. -/
def toSL2 : SU₂ →* SL2 ℂ where
  toFun u := ⟨u.1 0 0, u.1 0 1, u.1 1 0, u.1 1 1, by
    have := (Matrix.mem_specialUnitaryGroup_iff.1 u.2).2
    rwa [Matrix.det_fin_two] at this⟩
  map_one' := by ext <;> simp
  map_mul' u v := by ext <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

instance : ContinuousInv SU₂ :=
  ⟨by
    have : Continuous fun u : SU₂ => star u.1 := continuous_star.comp continuous_subtype_val
    exact this.subtype_mk _⟩

instance : IsTopologicalGroup SU₂ where

open Matrix in
/-- **The elements of `SU(2)`**, over any commutative ring with an involution, are the matrices of
determinant `1` with rows `(a, b)` and `(−b̄, ā)`: the inverse of such a matrix is its adjugate, so
it is unitary exactly when its conjugate transpose is the adjugate. -/
lemma mem_specialUnitaryGroup_fin_two {R : Type*} [CommRing R] [StarRing R]
    {A : Matrix (Fin 2) (Fin 2) R} (hd : A.det = 1) :
    A ∈ specialUnitaryGroup (Fin 2) R ↔ A 1 1 = star (A 0 0) ∧ A 1 0 = -star (A 0 1) := by
  have h : A * A.adjugate = 1 := by rw [A.mul_adjugate, hd, one_smul]
  have hs : A ∈ specialUnitaryGroup (Fin 2) R ↔ star A = A.adjugate := by
    rw [mem_specialUnitaryGroup_iff, and_iff_left hd]
    exact ⟨fun hu => left_inv_eq_right_inv (mem_unitaryGroup_iff'.1 hu) h,
      fun hs => mem_unitaryGroup_iff.2 (hs ▸ h)⟩
  rw [hs, A.adjugate_fin_two, ← Matrix.ext_iff]
  simp only [Fin.forall_fin_two, star_apply, of_apply, cons_val',
    cons_val_zero, cons_val_one, cons_val_fin_one]
  constructor
  · rintro ⟨⟨h1, -⟩, h3, -⟩
    exact ⟨h1.symm, by rw [h3, neg_neg]⟩
  · rintro ⟨h1, h2⟩
    simp [h1, h2]

theorem isSU2 : IsSU2 toSL2 where
  mem u := (mem_specialUnitaryGroup_fin_two (Matrix.mem_specialUnitaryGroup_iff.1 u.2).2).1 u.2
  surj := by
    rintro g ⟨hd, hc⟩
    refine ⟨⟨!![g.a, g.b; g.c, g.d], ?_⟩, by ext <;> simp [toSL2]⟩
    exact (mem_specialUnitaryGroup_fin_two (by rw [Matrix.det_fin_two_of, g.det])).2 ⟨hd, hc⟩
  inj := by
    intro u v h
    ext i j
    fin_cases i <;> fin_cases j
    exacts [congrArg SL2.a h, congrArg SL2.b h, congrArg SL2.c h, congrArg SL2.d h]
  cont_a := (continuous_apply_apply 0 0).comp continuous_subtype_val
  cont_b := (continuous_apply_apply 0 1).comp continuous_subtype_val

/-- `SU(2)` is compact: closed in the matrices, with entries of absolute value at most `1`. -/
instance : CompactSpace SU₂ := by
  refine isCompact_iff_compactSpace (s := (Matrix.specialUnitaryGroup (Fin 2) ℂ :
    Set (Matrix (Fin 2) (Fin 2) ℂ))).1 ?_
  have hcl : IsClosed (Matrix.specialUnitaryGroup (Fin 2) ℂ : Set (Matrix (Fin 2) (Fin 2) ℂ)) := by
    have : (Matrix.specialUnitaryGroup (Fin 2) ℂ : Set (Matrix (Fin 2) (Fin 2) ℂ)) =
        {A | A * star A = 1} ∩ {A | A.det = 1} := by
      ext A
      exact Matrix.mem_specialUnitaryGroup_iff.trans (and_congr_left' Matrix.mem_unitaryGroup_iff)
    rw [this]
    exact (isClosed_eq (continuous_id.mul continuous_star) continuous_const).inter
      (isClosed_eq continuous_id.matrix_det continuous_const)
  refine IsCompact.of_isClosed_subset (isCompact_univ_pi fun _ : Fin 2 =>
    isCompact_univ_pi fun _ : Fin 2 => isCompact_closedBall (0 : ℂ) 1) hcl ?_
  intro A hA i _ j _
  rw [mem_closedBall_zero_iff]
  have h1 := congrFun (congrFun (Matrix.mem_unitaryGroup_iff'.1
    (Matrix.mem_specialUnitaryGroup_iff.1 hA).1) j) j
  rw [Matrix.mul_apply, Matrix.one_apply_eq] at h1
  have h2 : ∑ k, ‖A k j‖ ^ 2 = 1 := by
    have : ((∑ k, ‖A k j‖ ^ 2 : ℝ) : ℂ) = 1 := by
      rw [← h1, Complex.ofReal_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Matrix.star_apply, Complex.star_def, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]
    exact_mod_cast this
  have h3 := Finset.single_le_sum (f := fun k => ‖A k j‖ ^ 2) (fun k _ => sq_nonneg _)
    (Finset.mem_univ i)
  rw [h2] at h3
  exact (sq_le_one_iff₀ (norm_nonneg _)).1 h3

/-- The representation `V_{n/2}` of `SU(2)`, of spin `n/2` and dimension `n + 1`: binary forms of
degree `n`, with `SU(2)` acting by linear substitution. -/
noncomputable def spinRep (n : ℕ) : Representation ℂ SU₂ (Fin (n + 1) → ℂ) :=
  (SL2.repV n).comp toSL2

/-- `V_{n/2}` is irreducible. -/
theorem spinRep_irreducible {n : ℕ} (p : Submodule ℂ (Fin (n + 1) → ℂ))
    (hp : ∀ u, ∀ v ∈ p, spinRep n u v ∈ p) : p = ⊥ ∨ p = ⊤ := isSU2.eq_bot_or_top p hp

/-- **Clebsch–Gordan for `SU(2)`.** Every `V_{n/2}` is irreducible. `V_{m/2} ⊗ V_{n/2}` is the direct sum of the
`V_{(m+n)/2−k}`, `0 ≤ k ≤ min(m,n)`, as representations of `SU(2)`. For `m = n` the swap acts on the
summand with index `k` by `(−1)^k`: it lies in the symmetric square for even `k` and in the
alternating square for odd `k`. -/
theorem clebsch_gordan (m n : ℕ) :
    (∀ (r : ℕ) (p : Submodule ℂ (Fin (r + 1) → ℂ)),
      (∀ u, ∀ v ∈ p, spinRep r u v ∈ p) → p = ⊥ ∨ p = ⊤) ∧
    (∃ Φ : CGDom ℂ m n ≃ₗ[ℂ] (Fin (m + 1) → ℂ) ⊗[ℂ] (Fin (n + 1) → ℂ),
      ∀ (u : SU₂) y, Φ (fun k => spinRep (m + n - 2 * k.val) u (y k)) =
        (spinRep m).tprod (spinRep n) u (Φ y)) ∧
    ∃ Φ : CGDom ℂ m m ≃ₗ[ℂ] (Fin (m + 1) → ℂ) ⊗[ℂ] (Fin (m + 1) → ℂ),
      (∀ (u : SU₂) y, Φ (fun k => spinRep (m + m - 2 * k.val) u (y k)) =
        (spinRep m).tprod (spinRep m) u (Φ y)) ∧
      ∀ (k : Fin (min m m + 1)) (v : Fin (m + m - 2 * k.val + 1) → ℂ),
        TensorProduct.comm ℂ _ _ (Φ (Pi.single k v)) = (-1 : ℂ) ^ k.val • Φ (Pi.single k v) := by
  obtain ⟨⟨Φ, hΦ⟩, Ψ, hΨ, hs⟩ := SL2.clebsch_gordan (K := ℂ) m n
  exact ⟨fun _ p hp => spinRep_irreducible p hp, ⟨Φ, fun u => hΦ (toSL2 u)⟩, Ψ, fun u => hΨ (toSL2 u), hs⟩

/-- **`Sym²(V_1) ≅ V_0 ⊕ V_2` for `SU(2)`**: the symmetric tensors of `V_1 ⊗ V_1` are stable under
`SU(2)`, and isomorphic to `V_0 ⊕ V_2` by a map that commutes with `SU(2)`. -/
theorem sym2_adjoint :
    (∀ u : SU₂, ∀ x ∈ symSq ℂ, (spinRep 2).tprod (spinRep 2) u x ∈ symSq ℂ) ∧
    ∃ Θ : ((Fin 1 → ℂ) × (Fin 5 → ℂ)) ≃ₗ[ℂ] symSq ℂ, ∀ (u : SU₂) y,
      (Θ (spinRep 0 u y.1, spinRep 4 u y.2) : (Fin 3 → ℂ) ⊗[ℂ] (Fin 3 → ℂ)) =
        (spinRep 2).tprod (spinRep 2) u (Θ y) := by
  obtain ⟨h, Θ, hΘ⟩ := SL2.sym2_adjoint_iso (K := ℂ)
  exact ⟨fun u => h (toSL2 u), Θ, fun u => hΘ (toSL2 u)⟩

/-- `V_{n/2}` is a continuous representation. -/
theorem spinRep_continuous (n : ℕ) (v : Fin (n + 1) → ℂ) : Continuous fun u => spinRep n u v :=
  isSU2.cont_repV n v

/-- **The irreducible representations of `SU(2)`.** Every finite-dimensional irreducible continuous
complex representation of `SU(2)` is isomorphic to `V_{n/2}` for exactly one `n`. -/
theorem exists_iso_spinRep {W : Type*} [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    [Nontrivial W] (π : Representation ℂ SU₂ W)
    (hπ : ∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun u => φ (π u w))
    (hirr : ∀ p : Submodule ℂ W, (∀ u, ∀ w ∈ p, π u w ∈ p) → p = ⊥ ∨ p = ⊤) :
    ∃! n, ∃ T : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] W, ∀ u v, T (spinRep n u v) = π u (T v) :=
  isSU2.exists_iso_repV π hπ hirr

/-- **Spin labels.** At `q = 1`: every finite-dimensional irreducible continuous complex
representation of `SU(2)` is isomorphic to `V_{n/2}` for exactly one `n`, and then its dimension is
`n + 1`; every `V_{n/2}` is irreducible. For `q` not a root of unity: every simple
finite-dimensional `U_q(sl₂)`-module is isomorphic to a `V_{ε,n}`, `ε = ±1`, of dimension `n + 1`,
and every `V_{ε,n}` is simple; the type-`1` modules are those with `ε = 1`.
[kassel1995, Ch. V, Ch. VI] -/
theorem spin_labels (q : ℂˣ) (hq : ∀ n : ℕ, 0 < n → (q : ℂ) ^ n ≠ 1) :
    (∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] [Nontrivial W]
        (π : Representation ℂ SU₂ W),
        (∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun u => φ (π u w)) →
        (∀ p : Submodule ℂ W, (∀ u, ∀ w ∈ p, π u w ∈ p) → p = ⊥ ∨ p = ⊤) →
        ∃! n, Module.finrank ℂ W = n + 1 ∧
          ∃ T : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] W, ∀ u v, T (spinRep n u v) = π u (T v)) ∧
      (∀ (n : ℕ) (p : Submodule ℂ (Fin (n + 1) → ℂ)),
        (∀ u, ∀ v ∈ p, spinRep n u v ∈ p) → p = ⊥ ∨ p = ⊤) ∧
      (∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
        (ρ : UqSl2Mod.QRep q W), ρ.IsSimple →
        ∃ n : ℕ, ∃ ε : ℂ, ∃ hε : ε * ε = 1, (ε = 1 ∨ ε = -1) ∧ Module.finrank ℂ W = n + 1 ∧
          ∃ φ : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] W,
            UqSl2Mod.QIntertwines (UqSl2Mod.V q n hε) ρ φ.toLinearMap) ∧
      (∀ (n : ℕ) (ε : ℂ) (hε : ε * ε = 1), (UqSl2Mod.V q n hε).IsSimple) := by
  refine ⟨?_, fun _ p hp => spinRep_irreducible p hp, (UqSl2Mod.spin_labels ℂ q hq).2.2⟩
  intro W _ _ _ _ π hπ hirr
  obtain ⟨n, ⟨T, hT⟩, hn⟩ := exists_iso_spinRep π hπ hirr
  exact ⟨n, ⟨by rw [← T.finrank_eq, Module.finrank_fin_fun], T, hT⟩, fun m hm => hn m hm.2⟩

end QOU.SU2
