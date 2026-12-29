import MathlibExt.InvariantOperatorSymbols
import Mathlib.Algebra.Lie.UniversalEnveloping

/-!
# The enveloping algebra is the algebra of left-invariant differential operators

`A` is a commutative bialgebra over a commutative ring `R` in which the positive integers are units, `𝔤` a Lie algebra over `R` with a basis
`b₁, …, b_d`, and `ρ` a homomorphism of Lie algebras from `𝔤` to the operators on `A` for which the `ρ(bᵢ)` are part of a frame
(`InvariantOperators.IsFrame`).

* `enveloping_every_item`: `U(𝔤) → End A` is injective, and its image is the set of the left-invariant differential operators. The ordered
  monomials `b₁^α₁ ⋯ b_d^α_d` are a basis of `U(𝔤)`, and those with `∑ αᵢ ≤ n` are a basis of the elements that act with order `≤ n`.

*Proof.* If two neighbouring letters of a word in the `bᵢ` are exchanged, the product changes by a combination of shorter words. So the
ordered monomials span `U(𝔤)`. Their images in `End A` are linearly independent and span the left-invariant differential operators. ∎
-/

set_option autoImplicit false

open MvPolynomial

namespace MathlibExt.InvariantOperators

open MathlibExt.TangentDerivations

variable {R : Type*} [CommRing R] {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra R 𝔤] {d : ℕ} (b : Module.Basis (Fin d) R 𝔤)

local notation "U" => UniversalEnvelopingAlgebra R 𝔤

attribute [local instance 100] LieRing.ofAssociativeRing

/-- The basis, in the enveloping algebra. -/
noncomputable def gen (i : Fin d) : U := UniversalEnvelopingAlgebra.ι R (b i)

theorem ι_eq (x : 𝔤) : UniversalEnvelopingAlgebra.ι R x = ∑ i, b.repr x i • gen b i := by
  conv_lhs => rw [← b.sum_repr x]
  change (UniversalEnvelopingAlgebra.ι R : 𝔤 →ₗ⁅R⁆ U).toLinearMap _ = _
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => map_smul _ _ _

/-- The span of the words with fewer than `n` letters. -/
noncomputable def short (n : ℕ) : Submodule R U := Submodule.span R {u | ∃ w : List (Fin d), w.length < n ∧ word (gen b) w = u}

theorem word_mem_short {n : ℕ} {w : List (Fin d)} (h : w.length < n) : word (gen b) w ∈ short b n := Submodule.subset_span ⟨w, h, rfl⟩

theorem gen_mul_short (i : Fin d) {n : ℕ} {u : U} (hu : u ∈ short b n) : gen b i * u ∈ short b (n + 1) := by
  change u ∈ (short b (n + 1)).comap (LinearMap.mulLeft R (gen b i))
  refine Submodule.span_le.2 ?_ hu
  rintro _ ⟨w, hw, rfl⟩
  change gen b i * word (gen b) w ∈ short b (n + 1)
  rw [← word_cons]
  exact word_mem_short b (by rw [List.length_cons]; omega)

theorem ι_mul_short (x : 𝔤) {n : ℕ} {u : U} (hu : u ∈ short b n) : UniversalEnvelopingAlgebra.ι R x * u ∈ short b (n + 1) := by
  rw [ι_eq b, Finset.sum_mul]
  refine sum_mem fun i _ => ?_
  rw [smul_mul_assoc]
  exact Submodule.smul_mem _ _ (gen_mul_short b i hu)

/-- **A permutation changes a word by shorter words.** -/
theorem word_perm {v w : List (Fin d)} (h : v.Perm w) : word (gen b) v - word (gen b) w ∈ short b v.length := by
  induction h with
  | nil => rw [sub_self]; exact zero_mem _
  | cons i _ ih => rw [word_cons, word_cons, ← mul_sub, List.length_cons]; exact gen_mul_short b i ih
  | swap i j w =>
    have e : word (gen b) (j :: i :: w) - word (gen b) (i :: j :: w) = UniversalEnvelopingAlgebra.ι R ⁅b j, b i⁆ * word (gen b) w := by
      rw [LieHom.map_lie, LieRing.of_associative_ring_bracket, word_cons, word_cons, word_cons, word_cons, gen, gen]; noncomm_ring
    rw [e]
    exact ι_mul_short b _ (word_mem_short b (Nat.lt_succ_self _))
  | trans h1 _ i1 i2 =>
    rw [← h1.length_eq] at i2
    have := add_mem i1 i2
    rwa [sub_add_sub_cancel] at this

theorem short_le : ∀ n : ℕ, short b n ≤ (Low R d n).map (ord (gen b))
  | 0 => Submodule.span_le.2 fun _ ⟨_, h, _⟩ => absurd h (Nat.not_lt_zero _)
  | n + 1 => Submodule.span_le.2 (by
    rintro _ ⟨w, hw, rfl⟩
    have h1 : word (gen b) w - word (gen b) (wd (cnt w)) ∈ (Low R d (n + 1)).map (ord (gen b)) :=
      Submodule.map_mono (Low_mono n.le_succ) (short_le n (Submodule.span_mono
        (by rintro _ ⟨v, hv, rfl⟩; exact ⟨v, hv.trans_le (Nat.lt_succ_iff.1 hw), rfl⟩) (word_perm b (perm_wd w))))
    have h2 : word (gen b) (wd (cnt w)) ∈ (Low R d (n + 1)).map (ord (gen b)) :=
      ⟨monomial (cnt w) 1, monomial_mem_Low (by rwa [← length_eq]) _, by rw [ord_monomial, one_smul]⟩
    have := add_mem h1 h2
    rwa [sub_add_cancel] at this)

/-- **The ordered monomials span the enveloping algebra.** -/
theorem ord_surjective : Function.Surjective (ord (R := R) (gen b)) := by
  let Q : Submodule R U := Submodule.span R (Set.range (word (gen b)))
  have hQ : ∀ x y, x ∈ Q → y ∈ Q → x * y ∈ Q := fun x y hx hy => by
    have h := Submodule.mul_mem_mul hx hy
    rw [Submodule.span_mul_span] at h
    refine Submodule.span_le.2 ?_ h
    rintro _ ⟨_, ⟨v, rfl⟩, _, ⟨w, rfl⟩, rfl⟩
    exact Submodule.subset_span ⟨v ++ w, word_append _ _ _⟩
  let P : Subalgebra R U := Q.toSubalgebra (Submodule.subset_span ⟨[], rfl⟩) hQ
  have hι : ∀ x : 𝔤, UniversalEnvelopingAlgebra.ι R x ∈ P := fun x => by
    rw [ι_eq b]
    refine sum_mem fun i _ => ?_
    exact Subalgebra.smul_mem _ (Submodule.subset_span ⟨[i], by rw [word_cons]; exact mul_one _⟩ : gen b i ∈ Q) _
  let g : 𝔤 →ₗ⁅R⁆ P := { toLinearMap := (UniversalEnvelopingAlgebra.ι R : 𝔤 →ₗ⁅R⁆ U).toLinearMap.codRestrict (Subalgebra.toSubmodule P) hι
                         map_lie' := fun {x y} => Subtype.ext (LieHom.map_lie (UniversalEnvelopingAlgebra.ι R) x y) }
  have hid : P.val.comp (UniversalEnvelopingAlgebra.lift R g) = AlgHom.id R U :=
    UniversalEnvelopingAlgebra.hom_ext R (LieHom.ext fun x => by
      change P.val (UniversalEnvelopingAlgebra.lift R g (UniversalEnvelopingAlgebra.ι R x)) = UniversalEnvelopingAlgebra.ι R x
      rw [UniversalEnvelopingAlgebra.lift_ι_apply]; rfl)
  intro u
  have hu : u ∈ Q := by
    have h := DFunLike.congr_fun hid u
    change P.val (UniversalEnvelopingAlgebra.lift R g u) = u at h
    rw [← h]; exact (UniversalEnvelopingAlgebra.lift R g u).2
  have hle : Q ≤ LinearMap.range (ord (R := R) (gen b)) := Submodule.span_le.2 (by
    rintro _ ⟨w, rfl⟩
    obtain ⟨p, _, hp⟩ := short_le b (w.length + 1) (word_mem_short b w.length.lt_succ_self)
    exact ⟨p, hp⟩)
  exact hle hu

/-- **The enveloping algebra is the algebra of left-invariant differential operators.** -/
theorem enveloping_every_item {A : Type*} [CommRing A] [Bialgebra R A] {L : Fin d → Derivation R A A} {t : Fin d → A}
    (hF : IsFrame L t) (hu : ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) (ρ : 𝔤 →ₗ⁅R⁆ Module.End R A) (hρ : ∀ i, ρ (b i) = (L i).toLinearMap) :
    -- the action is faithful, and its image consists of the left-invariant differential operators
    Function.Injective (UniversalEnvelopingAlgebra.lift R ρ) ∧
    (∀ P : Module.End R A, P ∈ (UniversalEnvelopingAlgebra.lift R ρ).range ↔ LeftInvariant (R := R) P ∧ ∃ n, DiffOp n P) ∧
    -- the ordered monomials are a basis of `U(𝔤)`, and those of degree `≤ n` one of the elements of order `≤ n`
    (∀ (α : Fin d →₀ ℕ) (r : R), ord (gen b) (monomial α r) = r • (List.ofFn fun i => UniversalEnvelopingAlgebra.ι R (b i) ^ α i).prod) ∧
    Function.Bijective (ord (R := R) (gen b)) ∧
    (∀ n u, DiffOp n (UniversalEnvelopingAlgebra.lift R ρ u) ↔ ∃ p ∈ Low R d (n + 1), ord (R := R) (gen b) p = u) ∧
    -- the product is that of the polynomial ring, up to lower order
    ∀ m n, ∀ p ∈ Low R d (m + 1), ∀ q ∈ Low R d (n + 1), ∃ r ∈ Low R d (m + n),
      ord (R := R) (gen b) p * ord (gen b) q = ord (gen b) (p * q + r) := by
  obtain ⟨-, inj, ops, mul⟩ := operators_every_item hF hu
  have hg : ∀ i, UniversalEnvelopingAlgebra.lift R ρ (gen b i) = op L i := fun i => by
    rw [gen, UniversalEnvelopingAlgebra.lift_ι_apply, hρ]; rfl
  have key : ∀ p, UniversalEnvelopingAlgebra.lift R ρ (ord (gen b) p) = S L p := fun p => by
    have e : (UniversalEnvelopingAlgebra.lift R ρ).toLinearMap ∘ₗ ord (gen b) = S L := (MvPolynomial.basisMonomials (Fin d) R).ext fun α => (by
      rw [MvPolynomial.coe_basisMonomials]
      change UniversalEnvelopingAlgebra.lift R ρ (ord (gen b) (monomial α 1)) = S L (monomial α 1)
      rw [S, ord_monomial, ord_monomial, one_smul, one_smul, word, word, map_list_prod, List.map_map]
      exact congrArg (fun f => ((wd α).map f).prod) (funext hg))
    exact LinearMap.congr_fun e p
  have hsurj := ord_surjective (R := R) b
  have hinj : Function.Injective (UniversalEnvelopingAlgebra.lift R ρ) := fun u v h => by
    obtain ⟨p, rfl⟩ := hsurj u
    obtain ⟨q, rfl⟩ := hsurj v
    rw [key, key] at h
    rw [inj h]
  refine ⟨hinj, fun P => ⟨?_, ?_⟩, fun α r => by rw [ord_monomial, word_wd]; rfl, ⟨fun p q h => inj (by rw [← key, h, key]), hsurj⟩,
    fun n u => ⟨fun h => ?_, ?_⟩, fun m n p hp q hq => ?_⟩
  · rintro ⟨u, rfl⟩
    obtain ⟨p, rfl⟩ := hsurj u
    change LeftInvariant (R := R) (UniversalEnvelopingAlgebra.lift R ρ (ord (gen b) p)) ∧
      ∃ n, DiffOp n (UniversalEnvelopingAlgebra.lift R ρ (ord (gen b) p))
    rw [key]
    refine ⟨S_inv hF p, p.totalDegree, S_diffOp fun α hα => coeff_eq_zero_of_totalDegree_lt ?_⟩
    have : α.degree = ∑ i ∈ α.support, α i := rfl
    omega
  · rintro ⟨h1, n, h2⟩
    obtain ⟨p, _, rfl⟩ := (ops n P).1 ⟨h1, h2⟩
    exact ⟨ord (gen b) p, key p⟩
  · obtain ⟨p, rfl⟩ := hsurj u
    rw [key] at h
    obtain ⟨q, hq, e⟩ := (ops n _).1 ⟨S_inv hF p, h⟩
    exact ⟨q, hq, by rw [inj e]⟩
  · rintro ⟨p, hp, rfl⟩; rw [key]; exact S_diffOp hp
  · obtain ⟨r, hr, h⟩ := mul m n p hp q hq
    exact ⟨r, hr, hinj (by rw [map_mul, key, key, key, h])⟩

end MathlibExt.InvariantOperators
