import MathlibExt.UqSl2Modules
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.RingTheory.Localization.BaseChange
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.TensorProduct.Free

/-!
# Weight modules of `U_q(𝔤)` over a ring, and their specialisation

Let `a` be a Cartan matrix on a finite set `I`, `d_i` its symmetrising integers, `A` a commutative
ring and `q ∈ Aˣ`. A weight module of the Drinfeld–Jimbo algebra (`QWt`) is given by operators
`E_i, F_i` and orthogonal weight projections `P_μ`, `μ ∈ ℤ^I`, finitely many nonzero, of sum `1`,
with `E_i P_μ = P_{μ+α_i} E_i`, `F_i P_μ = P_{μ−α_i} F_i`, `(α_i)_j = a_{ji}`,

  `(E_i F_j − F_j E_i) P_μ = δ_{ij} [μ_i]_{q_i} P_μ`,  `q_i = q^{d_i}`,

and the quantum Serre relations. Here `K_i = Σ_μ q_i^{μ_i} P_μ`. No denominator `q_i − q_i⁻¹`
occurs, so `q = 1` is allowed, and there these are the relations of Chevalley and Serre for
`𝔤` with `H_i = Σ_μ μ_i P_μ` (`qIntZ_one`, `qBinom_one`).

**Theorem** (`exists_lattice`). Let `A` be a principal ideal domain with field of fractions `K`,
and `V` a highest-weight module over `K` of highest weight `λ`. The `A`-span `L` of the vectors
`F_{i_1} ⋯ F_{i_r} v` is a free `A`-module of finite rank and a weight module over `A`, and
`K ⊗ L ≅ V`. For every nonzero commutative `A`-algebra `B`, `B ⊗ L` is a highest-weight module over
`B` of highest weight `λ`, for the image of `q`, with the weight multiplicities of `V`.

With `B = A/(q − 1)` this is a highest-weight `𝔤`-module with the weight multiplicities of `V`:
the deformation argument of Lusztig.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

open TensorProduct

namespace QuantumWeight

open UqSl2Mod

/-! ### Quantum integers and binomials -/

section Numbers

variable {A B : Type*} [CommRing A] [CommRing B]

/-- `[m]_q` for `m ∈ ℤ`. -/
def qIntZ (q : Aˣ) (m : ℤ) : A := if 0 ≤ m then qInt q m.toNat else -qInt q (-m).toNat

/-- The symmetric quantum binomial, by the `q`-Pascal rule. -/
def qBinom (q : Aˣ) : ℕ → ℕ → A
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, r + 1 => (q : A) ^ (r + 1) * qBinom q n (r + 1) +
      ((q⁻¹ : Aˣ) : A) ^ (n - r) * qBinom q n r

lemma qInt_one (n : ℕ) : qInt (1 : Aˣ) n = n := by
  induction n with
  | zero => simp [qInt]
  | succ n ih => rw [qInt_succ, ih]; simp [add_comm]

lemma qIntZ_one (m : ℤ) : qIntZ (1 : Aˣ) m = m := by
  unfold qIntZ
  split_ifs with h
  · rw [qInt_one, ← Int.cast_natCast, Int.toNat_of_nonneg h]
  · rw [qInt_one, ← Int.cast_natCast, Int.toNat_of_nonneg (by omega)]; simp

lemma qBinom_one (n r : ℕ) : qBinom (1 : Aˣ) n r = n.choose r := by
  induction n generalizing r with
  | zero => cases r <;> simp [qBinom]
  | succ n ih =>
    cases r with
    | zero => simp [qBinom]
    | succ r => simp [qBinom, ih, Nat.choose_succ_succ, add_comm]

variable (φ : A →+* B)

lemma map_qInt (q : Aˣ) (n : ℕ) : φ (qInt q n) = qInt (Units.map φ.toMonoidHom q) n := by
  induction n with
  | zero => simp [qInt]
  | succ n ih => rw [qInt_succ, qInt_succ, map_add, map_mul, map_pow, ih]; rfl

lemma map_qIntZ (q : Aˣ) (m : ℤ) : φ (qIntZ q m) = qIntZ (Units.map φ.toMonoidHom q) m := by
  unfold qIntZ; split_ifs <;> simp [map_qInt]

lemma map_qBinom (q : Aˣ) (n r : ℕ) :
    φ (qBinom q n r) = qBinom (Units.map φ.toMonoidHom q) n r := by
  induction n generalizing r with
  | zero => cases r <;> simp [qBinom]
  | succ n ih =>
    cases r with
    | zero => simp [qBinom]
    | succ r =>
      rw [qBinom, qBinom, map_add, map_mul, map_mul, map_pow, map_pow, ih, ih]; rfl

end Numbers

/-! ### Weight modules -/

section Modules

variable {I : Type*} [DecidableEq I] [Fintype I]

/-- The quantum Serre expression `Σ_r (−1)^r [n choose r] x^{n−r} y x^r`. -/
def serre {A 𝓔 : Type*} [CommRing A] [Ring 𝓔] [Algebra A 𝓔] (q : Aˣ) (n : ℕ) (x y : 𝓔) : 𝓔 :=
  ∑ r ∈ Finset.range (n + 1), ((-1) ^ r * qBinom q n r) • (x ^ (n - r) * y * x ^ r)

/-- The simple root `α_i`, as a weight: `(α_i)_j = a_{ji}`. -/
def root (a : I → I → ℤ) (i : I) : I → ℤ := fun j => a j i

/-- A weight module of `U_q(𝔤)` in an `A`-algebra `𝓔` (a module `M` is `𝓔 = End_A M`). -/
structure QWt {A : Type*} [CommRing A] (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ)
    (𝓔 : Type*) [Ring 𝓔] [Algebra A 𝓔] where
  E : I → 𝓔
  F : I → 𝓔
  /-- A finite set containing the weights. -/
  S : Finset (I → ℤ)
  /-- The projection to weight `μ`. -/
  P : (I → ℤ) → 𝓔
  P_mul : ∀ μ ν, P μ * P ν = if μ = ν then P μ else 0
  P_sum : ∑ μ ∈ S, P μ = 1
  E_P : ∀ i μ, E i * P μ = P (μ + root a i) * E i
  F_P : ∀ i μ, F i * P μ = P (μ - root a i) * F i
  EF : ∀ i j μ, (E i * F j - F j * E i) * P μ =
    if i = j then qIntZ (q ^ d i) (μ i) • P μ else 0
  serre_E : ∀ i j, i ≠ j → serre (q ^ d i) (1 - a i j).toNat (E i) (E j) = 0
  serre_F : ∀ i j, i ≠ j → serre (q ^ d i) (1 - a i j).toNat (F i) (F j) = 0

namespace QWt

variable {A B : Type*} [CommRing A] [CommRing B] {q : Aˣ} {a : I → I → ℤ} {d : I → ℕ}

/-- Change of ring and algebra. -/
def map {𝓔 𝓔' : Type*} [Ring 𝓔] [Algebra A 𝓔] [Ring 𝓔'] [Algebra B 𝓔'] (φ : A →+* B)
    (f : 𝓔 →+* 𝓔') (hf : ∀ (c : A) x, f (c • x) = φ c • f x) (ρ : QWt q a d 𝓔) :
    QWt (Units.map φ.toMonoidHom q) a d 𝓔' :=
  have hs : ∀ (i : I) (n : ℕ) (x y : 𝓔), serre (q ^ d i) n x y = 0 →
      serre (Units.map φ.toMonoidHom q ^ d i) n (f x) (f y) = 0 := by
    intro i n x y h
    have h' := congrArg f h
    rw [serre, map_sum, map_zero] at h'
    rw [serre, ← h']
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [hf, map_mul, map_mul, map_mul, map_pow, map_pow, map_pow, map_neg, map_one, map_qBinom,
      map_pow]
  { E := fun i => f (ρ.E i)
    F := fun i => f (ρ.F i)
    S := ρ.S
    P := fun μ => f (ρ.P μ)
    P_mul := fun μ ν => by rw [← map_mul, ρ.P_mul]; split_ifs <;> simp
    P_sum := by rw [← map_sum, ρ.P_sum, map_one]
    E_P := fun i μ => by rw [← map_mul, ρ.E_P, map_mul]
    F_P := fun i μ => by rw [← map_mul, ρ.F_P, map_mul]
    EF := fun i j μ => by
      rw [← map_mul, ← map_mul, ← map_sub, ← map_mul, ρ.EF]
      split_ifs
      · rw [hf, map_qIntZ, map_pow]
      · exact map_zero f
    serre_E := fun i j h => hs i _ _ _ (ρ.serre_E i j h)
    serre_F := fun i j h => hs i _ _ _ (ρ.serre_F i j h) }

variable {M : Type*} [AddCommGroup M] [Module A M]

/-- `B ⊗ M` as a weight module over `B`. -/
noncomputable def baseChange (B : Type*) [CommRing B] [Algebra A B]
    (ρ : QWt q a d (Module.End A M)) :
    QWt (Units.map (algebraMap A B).toMonoidHom q) a d (Module.End B (B ⊗[A] M)) :=
  ρ.map (algebraMap A B) (Module.End.baseChangeHom A B M).toRingHom fun c x => by
    rw [algebraMap_smul]; exact map_smul (Module.End.baseChangeHom A B M) c x

/-- `F_{i_1} ⋯ F_{i_r} v`. -/
def word (ρ : QWt q a d (Module.End A M)) (v : M) : List I → M
  | [] => v
  | i :: w => ρ.F i (ρ.word v w)

/-- The weight of `F_{i_1} ⋯ F_{i_r} v`, for `v` of weight `lam`. -/
def wtOf (a : I → I → ℤ) (lam : I → ℤ) : List I → (I → ℤ)
  | [] => lam
  | i :: w => wtOf a lam w - root a i

/-- `v` is a highest-weight vector of weight `lam` that generates `M`. -/
structure IsHighest (ρ : QWt q a d (Module.End A M)) (lam : I → ℤ) (v : M) : Prop where
  P_v : ρ.P lam v = v
  E_v : ∀ i, ρ.E i v = 0
  span : Submodule.span A (Set.range (ρ.word v)) = ⊤

section Words

variable {ρ : QWt q a d (Module.End A M)} {lam : I → ℤ} {v : M}

lemma P_self (hv : ρ.P lam v = v) {μ : I → ℤ} : ρ.P μ v = if μ = lam then v else 0 := by
  conv_lhs => rw [← hv]
  rw [← Module.End.mul_apply, ρ.P_mul]
  split_ifs with h
  · rw [h, hv]
  · rfl

lemma P_word (hv : ρ.P lam v = v) (w : List I) :
    ρ.P (wtOf a lam w) (ρ.word v w) = ρ.word v w := by
  induction w with
  | nil => exact hv
  | cons i w ih =>
    change ρ.P (wtOf a lam w - root a i) (ρ.F i _) = ρ.F i _
    rw [← Module.End.mul_apply, ← ρ.F_P, Module.End.mul_apply, ih]

lemma P_word' (hv : ρ.P lam v = v) (μ : I → ℤ) (w : List I) :
    ρ.P μ (ρ.word v w) = if μ = wtOf a lam w then ρ.word v w else 0 :=
  P_self (P_word hv w)

lemma E_F_word (hv : ρ.P lam v = v) (i j : I) (w : List I) :
    ρ.E i (ρ.F j (ρ.word v w)) = ρ.F j (ρ.E i (ρ.word v w)) +
      if i = j then qIntZ (q ^ d i) (wtOf a lam w i) • ρ.word v w else 0 := by
  have h := LinearMap.congr_fun (ρ.EF i j (wtOf a lam w)) (ρ.word v w)
  rw [Module.End.mul_apply, P_word hv, LinearMap.sub_apply, Module.End.mul_apply,
    Module.End.mul_apply, sub_eq_iff_eq_add] at h
  rw [h, add_comm]
  split_ifs
  · rw [LinearMap.smul_apply, P_word hv]
  · rfl

/-- `E_i F_w v` is a combination of vectors `F_{w'} v`, with quantum integers as coefficients. -/
lemma E_word_mem {A₀ : Type*} [CommRing A₀] [Algebra A₀ A] [Module A₀ M] [IsScalarTower A₀ A M]
    {q₀ : A₀ˣ} (hq : Units.map (algebraMap A₀ A).toMonoidHom q₀ = q)
    (hv : ρ.P lam v = v) (hE : ∀ i, ρ.E i v = 0) (i : I) (w : List I) :
    ρ.E i (ρ.word v w) ∈ Submodule.span A₀ (Set.range (ρ.word v)) := by
  have hF : ∀ j, ∀ x ∈ Submodule.span A₀ (Set.range (ρ.word v)),
      ρ.F j x ∈ Submodule.span A₀ (Set.range (ρ.word v)) := by
    intro j x hx
    induction hx using Submodule.span_induction with
    | mem x hx => obtain ⟨w, rfl⟩ := hx; exact Submodule.subset_span ⟨j :: w, rfl⟩
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
    | smul c x _ hx => rw [← algebraMap_smul A c x, map_smul, algebraMap_smul]
                       exact Submodule.smul_mem _ _ hx
  induction w with
  | nil => rw [word, hE]; exact Submodule.zero_mem _
  | cons j w ih =>
    rw [word, E_F_word hv]
    refine Submodule.add_mem _ (hF j _ ih) ?_
    split_ifs
    · subst hq
      rw [← map_pow, ← map_qIntZ, algebraMap_smul]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨w, rfl⟩)
    · exact Submodule.zero_mem _

/-- If some additive function is positive on the simple roots (finite type), only finitely many of
the vectors `F_w v` are nonzero. -/
lemma finite_words (hv : ρ.P lam v = v) (ht : (I → ℤ) →+ ℤ) (hht : ∀ i, 0 < ht (root a i)) :
    (Set.range (ρ.word v)).Finite := by
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ μ ∈ ρ.S, ht lam - ht μ ≤ N := by
    refine ⟨ρ.S.sup fun μ => (ht lam - ht μ).toNat, fun μ hμ => ?_⟩
    have := Finset.le_sup (f := fun μ => (ht lam - ht μ).toNat) hμ
    (try dsimp only at this)
    omega
  have hlen : ∀ w : List I, (w.length : ℤ) ≤ ht lam - ht (wtOf a lam w) := by
    intro w
    induction w with
    | nil => simp [wtOf]
    | cons i w ih => rw [wtOf, map_sub, List.length_cons]; have := hht i; push_cast; omega
  have h0 : ∀ w : List I, N < w.length → ρ.word v w = 0 := by
    intro w hw
    have hS : wtOf a lam w ∉ ρ.S := fun h => by have := hN _ h; have := hlen w; omega
    have h1 : ρ.word v w = ∑ μ ∈ ρ.S, ρ.P μ (ρ.word v w) := by
      rw [← LinearMap.sum_apply, ρ.P_sum]; rfl
    rw [h1]
    refine Finset.sum_eq_zero fun μ hμ => ?_
    rw [P_word' hv, if_neg (by rintro rfl; exact hS hμ)]
  have hfin : (ρ.word v '' {w | w.length ≤ N}).Finite :=
    ((Set.finite_range fun x : Σ n : Fin (N + 1), (Fin n → I) => List.ofFn x.2).subset
      fun w hw => ⟨⟨⟨w.length, Nat.lt_succ_of_le hw⟩, w.get⟩, List.ofFn_get w⟩).image _
  refine (hfin.union (Set.finite_singleton 0)).subset ?_
  rintro _ ⟨w, rfl⟩
  by_cases h : w.length ≤ N
  · exact Or.inl ⟨w, h, rfl⟩
  · exact Or.inr (h0 w (by omega))

end Words

/-! ### Rank of a weight space under change of ring -/

/-- Over a principal ideal domain, the range of an idempotent on a free module of finite rank keeps
its rank under every change of ring. -/
theorem finrank_range_baseChange [IsDomain A] [IsPrincipalIdealRing A] [Module.Free A M]
    [Module.Finite A M] (B : Type*) [CommRing B] [Nontrivial B] [Algebra A B] {e : Module.End A M}
    (he : e * e = e) :
    Module.finrank B (LinearMap.range (e.baseChange B)) = Module.finrank A (LinearMap.range e) := by
  set ι := (LinearMap.range e).subtype
  set π := e.rangeRestrict
  have h1 : π ∘ₗ ι = LinearMap.id := by
    refine LinearMap.ext fun ⟨x, y, hy⟩ => Subtype.ext ?_
    change e x = x
    rw [← hy]; exact LinearMap.congr_fun he y
  have h1' : (π.baseChange B) ∘ₗ (ι.baseChange B) = LinearMap.id := by
    rw [← LinearMap.baseChange_comp, h1, LinearMap.baseChange_id]
  have h2 : e.baseChange B = (ι.baseChange B) ∘ₗ (π.baseChange B) := by
    rw [← LinearMap.baseChange_comp]; rfl
  have hinj : Function.Injective (ι.baseChange B) :=
    Function.LeftInverse.injective (g := π.baseChange B) (LinearMap.congr_fun h1')
  have hsurj : Function.Surjective (π.baseChange B) :=
    Function.RightInverse.surjective (g := ι.baseChange B) (LinearMap.congr_fun h1')
  rw [h2, LinearMap.range_comp, LinearMap.range_eq_top.mpr hsurj, Submodule.map_top,
    ← (LinearEquiv.ofInjective _ hinj).finrank_eq, Module.finrank_baseChange]

/-! ### The lattice -/

section Lattice

variable {K V : Type*} [CommRing K] [Algebra A K] [AddCommGroup V] [Module K V] [Module A V]
  [IsScalarTower A K V] {lam : I → ℤ} {v : V}
  {ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) a d (Module.End K V)}

/-- The `A`-span of the vectors `F_w v`. -/
def lattice (A : Type*) [CommRing A] [Algebra A K] [Module A V] {q' : Kˣ}
    (ρ : QWt q' a d (Module.End K V)) (v : V) : Submodule A V :=
  Submodule.span A (Set.range (ρ.word v))

lemma lattice_stable {T : Module.End K V} (h : ∀ w, T (ρ.word v w) ∈ lattice A ρ v) :
    ∀ x ∈ lattice A ρ v, T.restrictScalars A x ∈ lattice A ρ v := by
  intro x hx
  induction hx using Submodule.span_induction with
  | mem x hx => obtain ⟨w, rfl⟩ := hx; exact h w
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul c x _ hx => rw [map_smul]; exact Submodule.smul_mem _ _ hx

lemma E_stable (hv : ρ.IsHighest lam v) (i : I) :
    ∀ x ∈ lattice A ρ v, (ρ.E i).restrictScalars A x ∈ lattice A ρ v :=
  lattice_stable fun w => E_word_mem rfl hv.P_v hv.E_v i w

lemma F_stable (i : I) : ∀ x ∈ lattice A ρ v, (ρ.F i).restrictScalars A x ∈ lattice A ρ v :=
  lattice_stable fun w => Submodule.subset_span ⟨i :: w, rfl⟩

lemma P_stable (hv : ρ.IsHighest lam v) (μ : I → ℤ) :
    ∀ x ∈ lattice A ρ v, (ρ.P μ).restrictScalars A x ∈ lattice A ρ v :=
  lattice_stable fun w => by
    rw [P_word' hv.P_v]
    split_ifs
    · exact Submodule.subset_span ⟨w, rfl⟩
    · exact Submodule.zero_mem _

lemma serre_restrict {q' : Aˣ} {n : ℕ} {S T : Module.End K V} {L : Submodule A V}
    (hS : ∀ x ∈ L, S.restrictScalars A x ∈ L) (hT : ∀ x ∈ L, T.restrictScalars A x ∈ L)
    (h : serre (Units.map (algebraMap A K).toMonoidHom q') n S T = 0) :
    serre q' n ((S.restrictScalars A).restrict hS) ((T.restrictScalars A).restrict hT) = 0 := by
  have hp : ∀ (k : ℕ) (x : L), (((S.restrictScalars A).restrict hS ^ k) x : V) = (S ^ k) x := by
    intro k
    induction k with
    | zero => intro x; rfl
    | succ k ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, ih]; rfl
  refine LinearMap.ext fun x => Subtype.ext ?_
  have h1 := LinearMap.congr_fun h (x : V)
  simp only [serre, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.zero_apply] at h1 ⊢
  rw [AddSubmonoidClass.coe_finset_sum, ZeroMemClass.coe_zero, ← h1]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [← map_qBinom (algebraMap A K), ← map_one (algebraMap A K), ← map_neg, ← map_pow, ← map_mul,
    algebraMap_smul, Submodule.coe_smul]
  congr 1
  rw [Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, hp]
  exact congrArg (fun y => (S ^ (n - r)) (T y)) (hp r x)

/-- **The lattice is a weight module over `A`.** -/
def latticeRep (hv : ρ.IsHighest lam v) : QWt q a d (Module.End A (lattice A ρ v)) where
  E i := ((ρ.E i).restrictScalars A).restrict (E_stable hv i)
  F i := ((ρ.F i).restrictScalars A).restrict (F_stable i)
  S := ρ.S
  P μ := ((ρ.P μ).restrictScalars A).restrict (P_stable hv μ)
  P_mul μ ν := LinearMap.ext fun x => Subtype.ext (by
    have h := LinearMap.congr_fun (ρ.P_mul μ ν) (x : V)
    split_ifs at h ⊢ <;> exact h)
  P_sum := LinearMap.ext fun x => Subtype.ext (by
    have h := LinearMap.congr_fun ρ.P_sum (x : V)
    rw [LinearMap.sum_apply] at h ⊢
    rw [AddSubmonoidClass.coe_finset_sum]
    exact h)
  E_P i μ := LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun (ρ.E_P i μ) (x : V))
  F_P i μ := LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun (ρ.F_P i μ) (x : V))
  EF i j μ := LinearMap.ext fun x => Subtype.ext (by
    have h := LinearMap.congr_fun (ρ.EF i j μ) (x : V)
    split_ifs at h ⊢
    · rw [← map_pow, ← map_qIntZ, algebraMap_smul] at h
      exact h
    · exact h)
  serre_E i j hij := serre_restrict _ _ (by rw [map_pow]; exact ρ.serre_E i j hij)
  serre_F i j hij := serre_restrict _ _ (by rw [map_pow]; exact ρ.serre_F i j hij)

/-- The highest-weight vector, in the lattice. -/
def latticeVec (ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) a d (Module.End K V)) (v : V) :
    lattice A ρ v := ⟨v, Submodule.subset_span ⟨[], rfl⟩⟩

lemma word_lattice (hv : ρ.IsHighest lam v) (w : List I) :
    (((latticeRep hv).word (latticeVec ρ v) w : lattice A ρ v) : V) = ρ.word v w := by
  induction w with
  | nil => rfl
  | cons i w ih => exact congrArg (ρ.F i) ih

/-- The lattice is a highest-weight module of highest weight `lam`. -/
theorem lattice_isHighest (hv : ρ.IsHighest lam v) :
    (latticeRep hv).IsHighest lam (latticeVec ρ v) where
  P_v := Subtype.ext hv.P_v
  E_v i := Subtype.ext (hv.E_v i)
  span := by
    refine Submodule.map_injective_of_injective (lattice A ρ v).injective_subtype ?_
    rw [Submodule.map_span, Submodule.map_top, Submodule.range_subtype, ← Set.range_comp]
    exact congrArg (Submodule.span A) (congrArg Set.range (funext (word_lattice hv)))

/-- Highest-weight modules keep this property under change of ring. -/
theorem isHighest_baseChange {ρ : QWt q a d (Module.End A M)} {x : M} (hx : ρ.IsHighest lam x)
    (B : Type*) [CommRing B] [Algebra A B] :
    (ρ.baseChange B).IsHighest lam (1 ⊗ₜ[A] x) where
  P_v := by
    change (ρ.P lam).baseChange B _ = _
    rw [LinearMap.baseChange_tmul, hx.P_v]
  E_v i := by
    change (ρ.E i).baseChange B _ = _
    rw [LinearMap.baseChange_tmul, hx.E_v, tmul_zero]
  span := by
    have hw : ∀ w, (ρ.baseChange B).word (1 ⊗ₜ[A] x) w = 1 ⊗ₜ[A] ρ.word x w := by
      intro w
      induction w with
      | nil => rfl
      | cons i w ih =>
        rw [word, ih]
        exact LinearMap.baseChange_tmul _ _ _
    have h := congrArg (Submodule.baseChange B) hx.span
    rw [Submodule.baseChange_span, Submodule.baseChange_top] at h
    rw [← h]
    congr 1
    ext y
    simp only [Set.mem_range, Set.mem_image]
    constructor
    · rintro ⟨w, rfl⟩; exact ⟨_, ⟨w, rfl⟩, (hw w).symm⟩
    · rintro ⟨_, ⟨w, rfl⟩, rfl⟩; exact ⟨w, hw w⟩

end Lattice

section Main

variable [IsDomain A] {K V : Type*} [CommRing K] [Algebra A K] [IsFractionRing A K]
  [AddCommGroup V] [Module K V] [Module A V] [IsScalarTower A K V] {lam : I → ℤ} {v : V}
  {ρ : QWt (Units.map (algebraMap A K).toMonoidHom q) a d (Module.End K V)}

omit [IsDomain A] in
/-- `K ⊗ L ≅ V`: the inclusion of the lattice is a localisation. -/
lemma isBaseChange_lattice (hv : ρ.IsHighest lam v) :
    IsBaseChange K (lattice A ρ v).subtype := by
  have hu : ∀ s : nonZeroDivisors A, IsUnit (algebraMap A K s) := IsLocalization.map_units K
  refine (isLocalizedModule_iff_isBaseChange (nonZeroDivisors A) K _).mp ⟨?_, ?_, ?_⟩
  · intro s
    obtain ⟨u, hu⟩ := hu s
    refine isUnit_iff_exists.mpr
      ⟨(((u⁻¹ : Kˣ) : K) • (1 : Module.End K V)).restrictScalars A,
        LinearMap.ext fun x => ?_, LinearMap.ext fun x => ?_⟩
    · change (s : A) • (((u⁻¹ : Kˣ) : K) • x) = x
      rw [← algebraMap_smul K (s : A), ← hu, smul_smul, Units.mul_inv, one_smul]
    · change ((u⁻¹ : Kˣ) : K) • ((s : A) • x) = x
      rw [← algebraMap_smul K (s : A), ← hu, smul_smul, Units.inv_mul, one_smul]
  · intro y
    have hy : y ∈ Submodule.span K (Set.range (ρ.word v)) := by rw [hv.span]; trivial
    induction hy using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨w, rfl⟩ := hy
      exact ⟨(⟨_, Submodule.subset_span ⟨w, rfl⟩⟩, 1), one_smul _ _⟩
    | zero => exact ⟨(0, 1), by simp⟩
    | add y z _ _ hy hz =>
      obtain ⟨⟨x, s⟩, h1⟩ := hy
      obtain ⟨⟨x', s'⟩, h2⟩ := hz
      refine ⟨(s' • x + s • x', s * s'), ?_⟩
      simp only [Submonoid.smul_def, Submodule.subtype_apply, Submodule.coe_add,
        Submodule.coe_smul, Submonoid.coe_mul] at h1 h2 ⊢
      rw [← h1, ← h2, smul_add, smul_smul, smul_smul, mul_comm (s' : A)]
    | smul c y _ hy =>
      obtain ⟨⟨x, s⟩, h1⟩ := hy
      obtain ⟨⟨b, t⟩, h2⟩ := IsLocalization.surj (nonZeroDivisors A) c
      refine ⟨(b • x, t * s), ?_⟩
      simp only [Submonoid.smul_def, Submodule.subtype_apply, Submodule.coe_smul,
        Submonoid.coe_mul] at h1 h2 ⊢
      rw [← h1, ← algebraMap_smul K b, ← h2, mul_smul, ← algebraMap_smul K (t : A),
        ← algebraMap_smul K (s : A), ← algebraMap_smul K (s : A), smul_smul, smul_smul, smul_smul]
      congr 1; ring
  · intro x y h
    exact ⟨1, by rw [Subtype.ext h]⟩

/-- **Specialisation of highest-weight modules.** Let `A` be a principal ideal domain with field of
fractions `K`, and `V` a highest-weight module over `K` for the image of `q ∈ Aˣ`, for a Cartan
matrix whose simple roots are positive for some additive function (finite type). The `A`-span `L` of
the vectors `F_{i_1} ⋯ F_{i_r} v` is free of finite rank, with `K ⊗ L ≅ V`, and is a weight module
over `A`. For every nonzero commutative `A`-algebra `B` the module `B ⊗ L` over `B` is a
highest-weight module of the same highest weight, with the weight multiplicities of `V`. For
`B = A/(q − 1)` it is a module of `𝔤`. -/
theorem exists_lattice [IsPrincipalIdealRing A]
    (ht : (I → ℤ) →+ ℤ) (hht : ∀ i, 0 < ht (root a i)) (hv : ρ.IsHighest lam v) :
    ∃ (L : Submodule A V) (σ : QWt q a d (Module.End A L)) (x : L),
      Module.Free A L ∧ Module.Finite A L ∧ IsBaseChange K L.subtype ∧ (x : V) = v ∧
      σ.IsHighest lam x ∧
      ∀ (B : Type*) [CommRing B] [Nontrivial B] [Algebra A B],
        (σ.baseChange B).IsHighest lam (1 ⊗ₜ[A] x) ∧
        ∀ μ, Module.finrank B (LinearMap.range ((σ.baseChange B).P μ)) =
          Module.finrank K (LinearMap.range (ρ.P μ)) := by
  haveI : Nontrivial K := (IsFractionRing.injective A K).nontrivial
  haveI : Module.Finite A (lattice A ρ v) :=
    Module.Finite.iff_fg.mpr (Submodule.fg_span (finite_words hv.P_v ht hht))
  haveI : NoZeroSMulDivisors A (lattice A ρ v) := ⟨fun {c x} h => by
    rcases eq_or_ne c 0 with hc | hc
    · exact Or.inl hc
    · refine Or.inr (Subtype.ext ?_)
      have h1 := congrArg Subtype.val h
      rw [Submodule.coe_smul, ← algebraMap_smul K c, ZeroMemClass.coe_zero] at h1
      have hu : IsUnit (algebraMap A K c) :=
        IsLocalization.map_units K (⟨c, mem_nonZeroDivisors_of_ne_zero hc⟩ : nonZeroDivisors A)
      exact hu.smul_left_cancel.mp (h1.trans (smul_zero _).symm)⟩
  haveI : Module.Free A (lattice A ρ v) := Module.free_of_finite_type_torsion_free'
  have hb := isBaseChange_lattice (K := K) hv
  refine ⟨lattice A ρ v, latticeRep hv, latticeVec ρ v, inferInstance, inferInstance, hb, rfl,
    lattice_isHighest hv, fun B _ _ _ => ⟨isHighest_baseChange (lattice_isHighest hv) B,
      fun μ => ?_⟩⟩
  have hP : (latticeRep hv).P μ * (latticeRep hv).P μ = (latticeRep hv).P μ := by
    rw [(latticeRep hv).P_mul, if_pos rfl]
  have h1 : ∀ t, hb.equiv (((latticeRep hv).P μ).baseChange K t) = ρ.P μ (hb.equiv t) := by
    intro t
    induction t with
    | zero => simp
    | add s t hs ht => simp only [map_add, hs, ht]
    | tmul c x =>
      rw [LinearMap.baseChange_tmul, IsBaseChange.equiv_tmul, IsBaseChange.equiv_tmul, map_smul]
      rfl
  have h2 : LinearMap.range (ρ.P μ) =
      (LinearMap.range (((latticeRep hv).P μ).baseChange K)).map hb.equiv.toLinearMap := by
    ext y
    constructor
    · rintro ⟨z, rfl⟩
      exact ⟨_, ⟨hb.equiv.symm z, rfl⟩, by
        change hb.equiv _ = _
        rw [h1, LinearEquiv.apply_symm_apply]⟩
    · rintro ⟨_, ⟨t, rfl⟩, rfl⟩
      exact ⟨hb.equiv t, (h1 t).symm⟩
  rw [h2, LinearEquiv.finrank_map_eq, finrank_range_baseChange K hP]
  exact finrank_range_baseChange B hP

end Main

end QWt

end Modules

end QuantumWeight
