import MathlibExt.QuantumWeightMultiplicity
import MathlibExt.TypeACasimir
import Mathlib.LinearAlgebra.Eigenspace.Basic

/-!
# Highest-weight modules of `𝔤` with finitely many weights are simple

Let `k` be a field of characteristic `0`, and take the weight modules of
`MathlibExt/QuantumWeightModule.lean` at `q = 1`, which are modules of the Lie algebra `𝔤` of a
symmetrisable Cartan matrix, with finitely many weights.

**Theorem** (`isSimple_of_casimir`). Let `Y` be an operator on a highest-weight module `M` that
kills every vector killed by all `E_i`, and that satisfies `[Y, F_i] = e_i F_i H_i` for positive
integers `e_i` with `e_i a_{ij} = e_j a_{ji}`. Then `M` is
simple.

*Proof.* A stable submodule `L ≠ 0` contains a vector `w ≠ 0` of some weight `μ` killed by all
`E_i`: take `μ` of maximal height. Weights of such vectors are dominant, because there are finitely
many weights (`dominant`), so `λ` and `μ` are dominant. The vector `F_{i_1} ⋯ F_{i_r} v`, of weight
`ν`, is an eigenvector of `Y` for the eigenvalue

  `½ ∑_s e_{i_s} (λ_{i_s} + ν_{i_s} + 2)`.

For `ν = μ` and `r > 0` this is positive. If `μ ≠ λ`, then `w` is a sum of eigenvectors with nonzero
eigenvalues, and `Y w = 0`, so `w = 0`. Hence `μ = λ`, `w` is a multiple of `v`, and `L = M`. ∎

For type `A_n` the operator `Y` is `∑_{i<j} y_{ij} x_{ij}` (`MathlibExt/TypeACasimir.lean`), so
highest-weight modules of `𝔰𝔩_{n+1}` with finitely many weights are simple (`isSimple_typeA`), and
the weight multiplicities of highest-weight `U_q(𝔰𝔩_{n+1})`-modules are the classical ones, with no
hypothesis left (`weight_multiplicity_typeA`).

-- Ref: [humphreys1972introduction] Humphreys, "Introduction to Lie Algebras", §6.2, §22.1
-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

namespace QuantumWeight

namespace QWt

section RingGeneral

variable {k : Type u} [CommRing k]
variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {M : Type*} [AddCommGroup M] [Module k M]
  {lam : I → ℤ} {v : M}

omit [DecidableEq I] [Fintype I] in
lemma ht_wtOf {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) (l : List I) :
    ht (wtOf a lam l) + l.length ≤ ht lam := by
  induction l with
  | nil => simp [wtOf]
  | cons i l ih =>
    have := hht i
    rw [wtOf, map_sub, List.length_cons]; push_cast; omega

/-- The weight of a nonzero weight vector is one of the finitely many weights. -/
lemma mem_S {q : kˣ} {ρ : QWt q a d (Module.End k M)} {μ : I → ℤ} {w : M} (hw : ρ.P μ w = w) (h0 : w ≠ 0) : μ ∈ ρ.S := by
  by_contra h
  rw [ρ.P_eq_zero h] at hw
  exact h0 hw.symm

/-- A nonzero stable submodule contains a weight vector killed by all `E_i`. -/
lemma exists_primitive {q : kˣ} {ρ : QWt q a d (Module.End k M)} {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) {L : Submodule k M}
    (hL : ρ.Stable L) (h : L ≠ ⊥) :
    ∃ μ, ∃ w ∈ L, w ≠ 0 ∧ ρ.P μ w = w ∧ ∀ i, ρ.E i w = 0 := by
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h
  let T : Set (I → ℤ) := {μ | ∃ w ∈ L, w ≠ 0 ∧ ρ.P μ w = w}
  have hfin : T.Finite := ρ.S.finite_toSet.subset fun μ ⟨_, _, h0, h1⟩ => mem_S h1 h0
  have hT : T.Nonempty := by
    by_contra hT
    refine hx0 ?_
    have h1 := LinearMap.congr_fun ρ.P_sum x
    rw [LinearMap.sum_apply] at h1
    refine h1.symm.trans (Finset.sum_eq_zero fun μ _ => ?_)
    by_contra h2
    refine hT ⟨μ, _, hL.P μ x hx, h2, ?_⟩
    rw [← Module.End.mul_apply, ρ.P_mul, if_pos rfl]
  obtain ⟨μ, hμ, hmax⟩ := Set.exists_max_image T ht hfin hT
  obtain ⟨w, hw, hw0, hPw⟩ := hμ
  refine ⟨μ, w, hw, hw0, hPw, fun i => ?_⟩
  by_contra hne
  have h1 : ρ.P (μ + root a i) (ρ.E i w) = ρ.E i w := by
    rw [← Module.End.mul_apply, ← ρ.E_P, Module.End.mul_apply, hPw]
  have h2 := hmax _ ⟨_, hL.E i w hw, hne, h1⟩
  have := hht i
  rw [map_add] at h2
  omega

/-- A vector of weight `μ` is a combination of the words of weight `μ`. -/
lemma mem_span_weight {q : kˣ} {ρ : QWt q a d (Module.End k M)} (hv : ρ.IsHighest lam v)
    {μ : I → ℤ} {w : M} (hw : ρ.P μ w = w) :
    w ∈ Submodule.span k (ρ.word v '' {l | μ = wtOf a lam l}) := by
  have : ∀ x ∈ Submodule.span k (Set.range (ρ.word v)),
      ρ.P μ x ∈ Submodule.span k (ρ.word v '' {l | μ = wtOf a lam l}) := by
    intro x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨l, rfl⟩ := hx
      rw [P_word' hv.P_v]
      split_ifs with h
      · exact Submodule.subset_span ⟨l, h, rfl⟩
      · exact Submodule.zero_mem _
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
    | smul c x _ hx => rw [map_smul]; exact Submodule.smul_mem _ c hx
  rw [← hw]
  exact this w (hv.span ▸ Submodule.mem_top)

/-- Every weight of a highest-weight module is the weight of a word. -/
lemma exists_word {q : kˣ} {ρ : QWt q a d (Module.End k M)} (hv : ρ.IsHighest lam v)
    {μ : I → ℤ} {w : M} (hw : ρ.P μ w = w) (h0 : w ≠ 0) : ∃ l, μ = wtOf a lam l := by
  by_contra h
  push_neg at h
  have h1 := mem_span_weight hv hw
  rw [show {l | μ = wtOf a lam l} = ∅ from Set.eq_empty_iff_forall_notMem.mpr h, Set.image_empty,
    Submodule.span_empty] at h1
  exact h0 ((Submodule.mem_bot k).mp h1)

/-- The highest-weight vector of a nonzero module is not zero. -/
lemma IsHighest.ne_zero {q : kˣ} {ρ : QWt q a d (Module.End k M)} (hv : ρ.IsHighest lam v)
    {w : M} (hw : w ≠ 0) : v ≠ 0 := by
  rintro rfl
  have h1 : ∀ l, ρ.word 0 l = 0 := by
    intro l
    induction l with
    | nil => rfl
    | cons i l ih => rw [word, ih, map_zero]
  have h2 : (⊤ : Submodule k M) = ⊥ := by
    rw [← hv.span, Submodule.span_eq_bot]
    rintro _ ⟨l, rfl⟩
    exact h1 l
  exact hw ((Submodule.mem_bot k).mp (h2 ▸ Submodule.mem_top))

end RingGeneral

variable {k : Type u} [Field k] [CharZero k]

section General

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {M : Type*} [AddCommGroup M] [Module k M]
  {ρ : QWt (1 : kˣ) a d (Module.End k M)} {lam : I → ℤ} {v : M}

/-- The weight of a vector killed by all `E_i` is dominant. -/
lemma dominant {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) (ha : ∀ i, a i i = 2)
    (hv : ρ.P lam v = v) (hE : ∀ i, ρ.E i v = 0) (h0 : v ≠ 0) (i : I) : 0 ≤ lam i := by
  by_contra hneg
  have hwt : ∀ n : ℕ, wtOf a lam (List.replicate n i) i = lam i - 2 * n := by
    intro n
    induction n with
    | zero => simp [wtOf]
    | succ n ih =>
      rw [List.replicate_succ, wtOf, Pi.sub_apply, ih, root, ha]; push_cast; ring
  have hEF : ∀ n : ℕ, ρ.E i (ρ.word v (List.replicate (n + 1) i))
      = (((n + 1) * (lam i - n) : ℤ) : k) • ρ.word v (List.replicate n i) := by
    intro n
    induction n with
    | zero =>
      have := E_F_word hv i i []
      rw [if_pos rfl, one_pow, qIntZ_one] at this
      change ρ.E i (ρ.F i (ρ.word v [])) = _
      rw [this]
      change ρ.F i (ρ.E i v) + _ = _
      rw [hE, map_zero, zero_add]
      simp [wtOf]
    | succ n ih =>
      have := E_F_word hv i i (List.replicate (n + 1) i)
      rw [if_pos rfl, one_pow, qIntZ_one, ih, map_smul, hwt] at this
      change ρ.E i (ρ.F i (ρ.word v (List.replicate (n + 1) i))) = _
      rw [this]
      change _ • ρ.word v (List.replicate (n + 1) i) + _ = _
      rw [← add_smul]
      congr 1
      push_cast; ring
  have hne : ∀ n : ℕ, ρ.word v (List.replicate n i) ≠ 0 := by
    intro n
    induction n with
    | zero => exact h0
    | succ n ih =>
      intro h
      have h1 := hEF n
      rw [h, map_zero, eq_comm, smul_eq_zero] at h1
      refine h1.elim (fun h2 => ?_) ih
      rw [Int.cast_eq_zero, mul_eq_zero] at h2
      omega
  obtain ⟨B, hB⟩ := (ρ.S.image fun ν => -ht ν).exists_le
  have h1 := hB _ (Finset.mem_image_of_mem (fun ν => -ht ν)
    (mem_S (P_word hv _) (hne (ht lam + B + 1).toNat)))
  have h2 := ht_wtOf (lam := lam) hht (List.replicate (ht lam + B + 1).toNat i)
  rw [List.length_replicate] at h2
  (try dsimp only at h1)
  omega

omit [CharZero k] in
/-- A stable submodule with a nonzero vector of the highest weight is the whole module. -/
lemma eq_top_of_mem {q : kˣ} {ρ : QWt q a d (Module.End k M)} {ht : (I → ℤ) →+ ℤ}
    (hht : ∀ i, 0 < ht (root a i)) (hv : ρ.IsHighest lam v) {L : Submodule k M}
    (hL : ρ.Stable L) {w : M} (hwL : w ∈ L) (hw : ρ.P lam w = w) (h0 : w ≠ 0) : L = ⊤ := by
  have hvL : v ∈ L := by
    have hset : ρ.word v '' {l | lam = wtOf a lam l} ⊆ {v} := by
      rintro _ ⟨l, hl, rfl⟩
      have h1 := ht_wtOf (lam := lam) hht l
      have hl : lam = wtOf a lam l := hl
      rw [← hl] at h1
      have h2 : l = [] := List.eq_nil_of_length_eq_zero (by omega)
      rw [h2]; rfl
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp
      (Submodule.span_mono hset (mem_span_weight hv hw))
    have hc0 : c ≠ 0 := by rintro rfl; exact h0 (by rw [← hc, zero_smul])
    rw [← inv_smul_smul₀ hc0 v, hc]
    exact L.smul_mem _ hwL
  rw [eq_top_iff, ← hv.span, Submodule.span_le]
  rintro _ ⟨l, rfl⟩
  induction l with
  | nil => exact hvL
  | cons i l ih => exact hL.F i _ ih

/-- The eigenvalue of `Y` on `F_{i_1} ⋯ F_{i_r} v`. -/
def cas (a : I → I → ℤ) (d : I → ℕ) (lam : I → ℤ) : List I → ℤ
  | [] => 0
  | i :: l => cas a d lam l + d i * wtOf a lam l i

omit [DecidableEq I] [Fintype I] in
lemma two_cas (ha : ∀ i, a i i = 2) (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (l : List I) :
    2 * cas a d lam l = (l.map fun j => (d j : ℤ) * (lam j + wtOf a lam l j + 2)).sum := by
  have hA : ∀ (i : I) (l : List I), (l.map fun j => (d j : ℤ) * a j i).sum
      = d i * (lam i - wtOf a lam l i) := by
    intro i l
    induction l with
    | nil => simp [wtOf]
    | cons m l ih =>
      rw [List.map_cons, List.sum_cons, ih, wtOf, Pi.sub_apply, root, hs m i]; ring
  induction l with
  | nil => simp [cas]
  | cons i l ih =>
    have h1 : (l.map fun j => (d j : ℤ) * (lam j + wtOf a lam (i :: l) j + 2)).sum
        = (l.map fun j => (d j : ℤ) * (lam j + wtOf a lam l j + 2)).sum
          - (l.map fun j => (d j : ℤ) * a j i).sum := by
      have h2 : ∀ l' : List I, (l'.map fun j => (d j : ℤ) * (lam j + wtOf a lam (i :: l) j + 2)).sum
          = (l'.map fun j => (d j : ℤ) * (lam j + wtOf a lam l j + 2)).sum
            - (l'.map fun j => (d j : ℤ) * a j i).sum := by
        intro l'
        induction l' with
        | nil => simp
        | cons j l' ih' =>
          simp only [List.map_cons, List.sum_cons]
          rw [ih', wtOf, Pi.sub_apply, root]; ring
      exact h2 l
    rw [List.map_cons, List.sum_cons, h1, ← ih, hA, cas, wtOf, Pi.sub_apply, root, ha]; ring

/-- **Simplicity from a Casimir operator.** -/
theorem isSimple_of_casimir {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
    (ha : ∀ i, a i i = 2) {e : I → ℕ} (hd : ∀ i, 0 < e i)
    (hs : ∀ i j, (e i : ℤ) * a i j = e j * a j i)
    (Y : Module.End k M) (hYE : ∀ w, (∀ i, ρ.E i w = 0) → Y w = 0)
    (hYF : ∀ i μ w, ρ.P μ w = w → Y (ρ.F i w) = ρ.F i (Y w) + ((e i * μ i : ℤ) : k) • ρ.F i w)
    (hv : ρ.IsHighest lam v) : ρ.IsSimple := by
  intro L hL
  refine or_iff_not_imp_left.mpr fun hbot => ?_
  obtain ⟨μ, w, hwL, hw0, hPw, hEw⟩ := exists_primitive hht hL hbot
  have hv0 : v ≠ 0 := hv.ne_zero hw0
  have hlam := dominant hht ha hv.P_v hv.E_v hv0
  have hmu := dominant hht ha hPw hEw hw0
  have hspan := mem_span_weight hv hPw
  have hY : ∀ l, Y (ρ.word v l) = ((cas a e lam l : ℤ) : k) • ρ.word v l := by
    intro l
    induction l with
    | nil => rw [cas, Int.cast_zero, zero_smul]; exact hYE v hv.E_v
    | cons i l ih =>
      change Y (ρ.F i (ρ.word v l)) = _ • ρ.F i (ρ.word v l)
      rw [hYF i _ _ (P_word hv.P_v l), ih, map_smul, ← add_smul, cas, Int.cast_add]
  by_cases hμ : μ = lam
  · exact eq_top_of_mem hht hv hL hwL (hμ ▸ hPw) hw0
  · exfalso
    refine hw0 ?_
    have h1 : w ∈ Module.End.eigenspace Y 0 := by
      rw [Module.End.mem_eigenspace_iff, zero_smul]; exact hYE w hEw
    have h2 : w ∈ ⨆ c, ⨆ (_ : c ≠ (0 : k)), Module.End.eigenspace Y c := by
      refine Submodule.span_le.mpr ?_ hspan
      rintro _ ⟨l, hl, rfl⟩
      have hl : μ = wtOf a lam l := hl
      have hpos : 0 < 2 * cas a e lam l := by
        rw [two_cas ha hs, ← hl]
        refine List.sum_pos _ (fun z hz => ?_) fun h => hμ ?_
        · obtain ⟨j, -, rfl⟩ := List.mem_map.mp hz
          have h3 := hd j
          have h4 := hlam j
          have h5 := hmu j
          positivity
        · rw [List.map_eq_nil_iff] at h
          rw [hl, h]; rfl
      have hc : ((cas a e lam l : ℤ) : k) ≠ 0 := Int.cast_ne_zero.mpr (by omega)
      exact Submodule.mem_iSup_of_mem _ (Submodule.mem_iSup_of_mem hc
        (Module.End.mem_eigenspace_iff.mpr (hY l)))
    exact (Submodule.mem_bot k).mp
      ((Module.End.eigenspaces_iSupIndep Y 0).le_bot ⟨h1, h2⟩)

end General

/-! ### Type `A` -/

section TypeA

/-- The Cartan matrix of type `A_n`. -/
def cartanA (n : ℕ) (i j : Fin n) : ℤ :=
  if (i : ℕ) = j then 2 else if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then -1 else 0

/-- A family indexed by `Fin n`, extended by zero. -/
def ext0 {R : Type*} [Zero R] {n : ℕ} (f : Fin n → R) (m : ℕ) : R :=
  if h : m < n then f ⟨m, h⟩ else 0

lemma ext0_lt {R : Type*} [Zero R] {n : ℕ} (f : Fin n → R) {m : ℕ} (h : m < n) :
    ext0 f m = f ⟨m, h⟩ := dif_pos h

lemma ext0_ge {R : Type*} [Zero R] {n : ℕ} (f : Fin n → R) {m : ℕ} (h : ¬ m < n) :
    ext0 f m = 0 := dif_neg h

section Relations

variable {A : Type*} [CommRing A]

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QWt (1 : Aˣ) a d 𝓔)

/-- `H_i = ∑_μ μ_i P_μ`. -/
def H (i : I) : 𝓔 := ∑ μ ∈ ρ.S, ((μ i : ℤ) : A) • ρ.P μ

lemma ext_P {x y : 𝓔} (h : ∀ μ, x * ρ.P μ = y * ρ.P μ) : x = y := by
  rw [← mul_one x, ← mul_one y, ← ρ.P_sum, Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun μ _ => h μ

lemma H_P (i : I) (μ : I → ℤ) : ρ.H i * ρ.P μ = ((μ i : ℤ) : A) • ρ.P μ := by
  by_cases h : μ ∈ ρ.S
  · rw [H, Finset.sum_mul, Finset.sum_eq_single_of_mem μ h]
    · rw [smul_mul_assoc, ρ.P_mul, if_pos rfl]
    · intro ν _ hν
      rw [smul_mul_assoc, ρ.P_mul, if_neg hν, smul_zero]
  · rw [ρ.P_eq_zero h, mul_zero, smul_zero]

lemma EF_eq (i j : I) : ρ.E i * ρ.F j - ρ.F j * ρ.E i = if i = j then ρ.H i else 0 := by
  refine ρ.ext_P fun μ => ?_
  rw [ρ.EF]
  split_ifs
  · rw [H_P, one_pow, qIntZ_one]
  · rw [zero_mul]

lemma HE_eq (i j : I) : ρ.H i * ρ.E j - ρ.E j * ρ.H i = ((a i j : ℤ) : A) • ρ.E j := by
  refine ρ.ext_P fun μ => ?_
  rw [sub_mul, mul_assoc, mul_assoc, H_P, ρ.E_P, ← mul_assoc, H_P, mul_smul_comm, ρ.E_P,
    smul_mul_assoc, smul_mul_assoc, ρ.E_P, ← sub_smul]
  congr 1
  rw [Pi.add_apply, root]; push_cast; ring

lemma serre_one {x y : 𝓔} (h : serre (1 : Aˣ) 1 x y = 0) : x * y = y * x := by
  simp only [serre, Finset.sum_range_succ, Finset.sum_range_zero, qBinom_one] at h
  simp at h
  rwa [add_neg_eq_zero] at h

lemma serre_two {x y : 𝓔} (h : serre (1 : Aˣ) 2 x y = 0) :
    Commute (y * x - x * y) x := by
  simp only [serre, Finset.sum_range_succ, Finset.sum_range_zero, qBinom_one] at h
  simp [two_smul, pow_two] at h
  refine sub_eq_zero.mp ?_
  rw [← h]
  noncomm_ring

end Relations

/-- A weight module at `q = 1` for the Cartan matrix `A_n` satisfies the Chevalley–Serre
relations. -/
lemma rel_typeA {n : ℕ} {𝓔 : Type*} [Ring 𝓔] [Algebra k 𝓔] {d : Fin n → ℕ}
    (ρ : QWt (1 : kˣ) (cartanA n) d 𝓔) :
    TypeACasimir.Rel n (ext0 ρ.E) (ext0 ρ.F) (ext0 ρ.H) := by
  have he : ∀ i j (hi : i < n) (hj : j < n), ext0 ρ.H i * ext0 ρ.E j - ext0 ρ.E j * ext0 ρ.H i
      = ((cartanA n ⟨i, hi⟩ ⟨j, hj⟩ : ℤ) : k) • ext0 ρ.E j := by
    intro i j hi hj
    rw [ext0_lt _ hi, ext0_lt _ hj, HE_eq]
  have far : ∀ g : Fin n → 𝓔, (∀ i j, i ≠ j →
      serre ((1 : kˣ) ^ d i) (1 - cartanA n i j).toNat (g i) (g j) = 0) →
      ∀ i j, i + 1 < j → Commute (ext0 g i) (ext0 g j) := by
    intro g hg i j hij
    by_cases hj : j < n
    · have hi : i < n := by omega
      rw [ext0_lt _ hi, ext0_lt _ hj]
      have h := hg ⟨i, hi⟩ ⟨j, hj⟩ (by simp; omega)
      have hc : cartanA n ⟨i, hi⟩ ⟨j, hj⟩ = 0 := by
        rw [cartanA, if_neg (by dsimp only; omega), if_neg (by dsimp only; omega)]
      rw [hc, one_pow] at h
      exact serre_one h
    · rw [ext0_ge _ hj]; exact Commute.zero_right _
  refine ⟨?_, ?_, ?_, ?_, ?_, far _ ρ.serre_E, far _ ρ.serre_F, ?_, ?_, ?_⟩
  · intro i j hij
    by_cases hi : i < n
    · by_cases hj : j < n
      · rw [ext0_lt _ hi, ext0_lt _ hj, EF_eq, if_neg (by simp [hij])]
      · rw [ext0_ge ρ.F hj]; simp
    · rw [ext0_ge ρ.E hi]; simp
  · intro i
    by_cases hi : i < n
    · rw [ext0_lt _ hi, ext0_lt _ hi, ext0_lt _ hi, EF_eq, if_pos rfl]
    · rw [ext0_ge _ hi, ext0_ge _ hi, ext0_ge _ hi]; simp
  · intro m j hm hj
    have h := he m j hm (by omega)
    rw [cartanA, if_neg (by dsimp only; omega), if_neg (by dsimp only; omega), Int.cast_zero,
      zero_smul] at h
    rw [← neg_sub, h, neg_zero]
  · intro j hj
    have h := he (j + 1) j hj (by omega)
    rw [cartanA, if_neg (by dsimp only; omega), if_pos (by dsimp only; omega), Int.cast_neg,
      Int.cast_one, neg_one_smul] at h
    rw [← neg_sub, h, neg_neg]
  · intro m hm
    by_cases hj : m + 1 < n
    · have h := he m (m + 1) hm hj
      rwa [cartanA, if_neg (by dsimp only; omega), if_pos (by dsimp only; omega), Int.cast_neg,
        Int.cast_one, neg_one_smul] at h
    · rw [ext0_ge ρ.E hj]; simp
  · intro i
    by_cases hj : i + 1 < n
    · have hi : i < n := by omega
      rw [ext0_lt _ hi, ext0_lt _ hj]
      have h := ρ.serre_F ⟨i, hi⟩ ⟨i + 1, hj⟩ (by simp)
      rw [cartanA, if_neg (by dsimp only; omega), if_pos (by dsimp only; omega), one_pow] at h
      exact serre_two h
    · rw [ext0_ge _ hj]; simp
  · intro i
    by_cases hj : i + 1 < n
    · have hi : i < n := by omega
      rw [ext0_lt _ hi, ext0_lt _ hj]
      have h := ρ.serre_F ⟨i + 1, hj⟩ ⟨i, hi⟩ (by simp)
      rw [cartanA, if_neg (by dsimp only; omega), if_pos (by dsimp only; omega), one_pow] at h
      have h := (serre_two h).neg_left
      rwa [neg_sub] at h
    · rw [ext0_ge _ hj]; simp
  · intro r hr
    have h : (2 : k) • r = 0 := by rw [two_smul, hr]
    exact (smul_eq_zero_iff_right (two_ne_zero)).mp h

/-- The height on weights of type `A_n`: `λ ↦ ∑_i (i+1)(n−i) λ_i`, equal to `2` on simple roots. -/
def htA (n : ℕ) : (Fin n → ℤ) →+ ℤ where
  toFun μ := ∑ i : Fin n, (((i : ℕ) : ℤ) + 1) * (n - i) * μ i
  map_zero' := by simp
  map_add' μ ν := by rw [← Finset.sum_add_distrib]; simp [mul_add]

lemma htA_root (n : ℕ) (j : Fin n) : htA n (root (cartanA n) j) = 2 := by
  have h1 : htA n (root (cartanA n) j) = ∑ i ∈ Finset.range n,
      ((if i = j then 2 * (((i : ℤ) + 1) * (n - i)) else 0)
        - (if i + 1 = j then ((i : ℤ) + 1) * (n - i) else 0)
        - (if i = j + 1 then ((i : ℤ) + 1) * (n - i) else 0)) := by
    rw [← Fin.sum_univ_eq_sum_range (fun i : ℕ => (if i = (j : ℕ) then (2 : ℤ) * (((i : ℤ) + 1) * (n - i)) else 0)
        - (if i + 1 = j then ((i : ℤ) + 1) * (n - i) else 0)
        - (if i = j + 1 then ((i : ℤ) + 1) * (n - i) else 0)) n]
    change ∑ i : Fin n, (((i : ℕ) : ℤ) + 1) * (n - (i : ℕ)) * root (cartanA n) j i = _
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [root, cartanA]
    split_ifs <;> omega
  obtain ⟨j, hj⟩ := j
  rw [h1, Finset.sum_sub_distrib, Finset.sum_sub_distrib]
  dsimp only
  have e1 : ∑ i ∈ Finset.range n, (if i = j then 2 * (((i : ℤ) + 1) * (n - i)) else 0)
      = 2 * ((j + 1) * (n - j)) := by
    rw [Finset.sum_ite_eq' _ j, if_pos (Finset.mem_range.mpr hj)]
  have e2 : ∑ i ∈ Finset.range n, (if i + 1 = j then ((i : ℤ) + 1) * (n - i) else 0)
      = j * (n - j + 1) := by
    cases j with
    | zero => simp
    | succ j =>
      simp only [Nat.add_right_cancel_iff]
      rw [Finset.sum_ite_eq' _ j, if_pos (Finset.mem_range.mpr (by omega))]
      push_cast; ring
  have e3 : ∑ i ∈ Finset.range n, (if i = j + 1 then ((i : ℤ) + 1) * (n - i) else 0)
      = (j + 2) * (n - j - 1) := by
    rw [Finset.sum_ite_eq' _ (j + 1)]
    split_ifs with h
    · push_cast; ring
    · have : n = j + 1 := by rw [Finset.mem_range] at h; omega
      subst this; push_cast; ring
  rw [e1, e2, e3]; ring

/-- **Weyl's theorem for `𝔰𝔩_{n+1}`, highest-weight form.** Over a field of characteristic `0`, a
highest-weight module of `𝔰𝔩_{n+1}` with finitely many weights is simple. -/
theorem isSimple_typeA {n : ℕ} {M : Type*} [AddCommGroup M] [Module k M]
    {ρ : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k M)} {lam : Fin n → ℤ} {v : M}
    (hv : ρ.IsHighest lam v) : ρ.IsSimple := by
  have R := rel_typeA ρ
  refine isSimple_of_casimir (ht := htA n) (fun i => by rw [htA_root]; norm_num)
    (fun i => if_pos rfl) (fun _ => one_pos) (fun i j => ?_)
    (TypeACasimir.casimirY n (ext0 ρ.E) (ext0 ρ.F)) (fun w hw => ?_) (fun i μ w hw => ?_) hv
  · simp only [cartanA]
    split_ifs <;> first | rfl | omega
  · have hE : ∀ m, ext0 ρ.E m w = 0 := by
      intro m
      by_cases hm : m < n
      · rw [ext0_lt _ hm]; exact hw _
      · rw [ext0_ge _ hm]; rfl
    have hx : ∀ i j, TypeACasimir.x (ext0 ρ.E) i j w = 0 := by
      intro i j
      induction j with
      | zero => rfl
      | succ j ih =>
        unfold TypeACasimir.x
        split_ifs
        · exact hE j
        · rw [LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, hE, ih, map_zero,
            map_zero, sub_zero]
        · rfl
    rw [TypeACasimir.casimirY, LinearMap.sum_apply]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [LinearMap.sum_apply]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [Module.End.mul_apply, hx, map_zero]
  · have h := LinearMap.congr_fun (TypeACasimir.casimirY_f R i.isLt) w
    rw [ext0_lt _ i.isLt, ext0_lt _ i.isLt, LinearMap.sub_apply, Module.End.mul_apply,
      Module.End.mul_apply, Module.End.mul_apply, sub_eq_iff_eq_add'] at h
    have h2 : ρ.H i w = ((μ i : ℤ) : k) • w := by
      conv_lhs => rw [← hw]
      rw [← Module.End.mul_apply, H_P, LinearMap.smul_apply, hw]
    change _ = ρ.F i _ + ρ.F i (ρ.H i w) at h
    rw [h2, map_smul] at h
    simpa using h

end TypeA

/-- **Weight multiplicities for `U_q(𝔰𝔩_{n+1})`.** Let `A` be a principal ideal domain with field
of fractions `K`, `q ∈ Aˣ`, and `k` a field of characteristic `0` that is an `A`-algebra in which
`q` becomes `1`. A highest-weight `U_q(𝔰𝔩_{n+1})`-module over `K` and a highest-weight
`𝔰𝔩_{n+1}`-module over `k` of the same highest weight have the same weight multiplicities. -/
theorem weight_multiplicity_typeA {n : ℕ} {A K V N : Type u} [CommRing A] [IsDomain A]
    [IsPrincipalIdealRing A] {q : Aˣ} [CommRing K] [Algebra A K] [IsFractionRing A K]
    [AddCommGroup V] [Module K V]
    [Algebra A k]
    (hq : Units.map (algebraMap A k).toMonoidHom q = 1) [AddCommGroup N] [Module k N]
    {lam : Fin n → ℤ}
    {ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) (cartanA n) (fun _ => 1) (Module.End K V)}
    {v : V} (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0)
    {σ : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k N)} {w : N}
    (hw : σ.IsHighest lam w) (hw0 : w ≠ 0) (μ : Fin n → ℤ) :
    Module.finrank K (LinearMap.range (ρ.P μ)) = Module.finrank k (LinearMap.range (σ.P μ)) := by
  letI : Module A V := Module.compHom V (algebraMap A K)
  haveI : IsScalarTower A K V := ⟨fun c x y => by rw [Algebra.smul_def, mul_smul]; rfl⟩
  exact weight_multiplicity_classical hq (htA n) (fun i => by rw [htA_root]; norm_num)
    (fun _ _ _ _ _ h => isSimple_typeA h) hv hv0 hw hw0 μ

end QWt

end QuantumWeight
