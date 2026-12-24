import Mathlib.Algebra.BigOperators.Fin
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# A rank-two crossing that slides past a volume form of loop value `δ² ≠ 4` is a Kauffman crossing

Let `R` be a domain and let `B`, `A` be two-strand kernels on `R²` (`B k l i j` is the coefficient
of `e_k ⊗ e_l` in `B (e_i ⊗ e_j)`), `d` a bilinear form with inverse `c`. Suppose that

* `B ∘ A = 1`;
* a strand slides past the form: `d₂₃ B₁₂ = d₁₂ A₂₃` and `d₂₃ A₁₂ = d₁₂ B₂₃`;
* the form is an eigenvector: `d B = λ d` and `d A = λ' d`;
* the loop value `δ = Σ d i j c i j` satisfies `δ² ≠ 4`.

Then `B = a + b (c ⊗ d)` with `a b = 1`, `a, b ∈ R` (`exists_eq_kauffman`). So the crossing has the
two eigenvalues `a` and `λ`. The condition `δ² ≠ 4` cannot be dropped: at `δ = ±2` there are
crossings with three eigenvalues (`QOU.MassTheory.BridgeASimpleFibreNotHecke`).

The proof passes to a basis in which both basis vectors are isotropic. It exists over an algebraic
closure, because the discriminant of `d(v, v)` is `-(δ + 2) det d`, and it separates the
two orders of `d` because `(δ - 2) det d = -(d₀₁ - d₁₀)²`. There the sliding relations and the
eigenvector relations are linear and leave two parameters (`Std.kauffman`). The braid relation is
not used.
-/

set_option autoImplicit false

namespace MathlibExt.RankTwoCrossing

variable {S : Type*} [CommRing S]

/-- Functions on one, two and three strands of colour `Fin 2`, and two-strand kernels. -/
abbrev F1 (S : Type*) := Fin 2 → S
abbrev F2 (S : Type*) := Fin 2 → Fin 2 → S
abbrev F3 (S : Type*) := Fin 2 → Fin 2 → Fin 2 → S
abbrev Ker (S : Type*) := Fin 2 → Fin 2 → Fin 2 → Fin 2 → S

/-- A kernel acting on two strands. -/
def op (B : Ker S) (f : F2 S) : F2 S := fun k l => ∑ i, ∑ j, B k l i j * f i j
/-- A kernel acting on the first two of three strands. -/
def op₁₂ (B : Ker S) (f : F3 S) : F3 S := fun k l m => ∑ i, ∑ j, B k l i j * f i j m
/-- A kernel acting on the last two of three strands. -/
def op₂₃ (B : Ker S) (f : F3 S) : F3 S := fun m k l => ∑ i, ∑ j, B k l i j * f m i j
/-- The form on two strands. -/
def cap (d : F2 S) (f : F2 S) : S := ∑ i, ∑ j, d i j * f i j
/-- The form on the first two of three strands. -/
def cap₁₂ (d : F2 S) (f : F3 S) : F1 S := fun m => ∑ i, ∑ j, d i j * f i j m
/-- The form on the last two of three strands. -/
def cap₂₃ (d : F2 S) (f : F3 S) : F1 S := fun m => ∑ i, ∑ j, d i j * f m i j

/-- The relations between a crossing `B`, its inverse `A` and a form `d`. -/
structure Slides (B A : Ker S) (d : F2 S) (L M : S) : Prop where
  inv : ∀ f, op B (op A f) = f
  slide : ∀ f, cap₂₃ d (op₁₂ B f) = cap₁₂ d (op₂₃ A f)
  slide' : ∀ f, cap₂₃ d (op₁₂ A f) = cap₁₂ d (op₂₃ B f)
  eig : ∀ f, cap d (op B f) = L * cap d f
  eig' : ∀ f, cap d (op A f) = M * cap d f

/-- The relations follow from their values on basis vectors. -/
theorem Slides.of_coeff {B A : Ker S} {d : F2 S} {L M : S}
    (inv : ∀ k l i j, ∑ p, ∑ q, B k l p q * A p q i j = if k = i ∧ l = j then 1 else 0)
    (slide : ∀ i j k m, ∑ l, B m l i j * d l k = ∑ l, d i l * A l m j k)
    (slide' : ∀ i j k m, ∑ l, A m l i j * d l k = ∑ l, d i l * B l m j k)
    (eig : ∀ i j, ∑ k, ∑ l, B k l i j * d k l = L * d i j)
    (eig' : ∀ i j, ∑ k, ∑ l, A k l i j * d k l = M * d i j) : Slides B A d L M where
  inv f := by
    funext k l
    have e := inv k l
    simp only [op, Fin.sum_univ_two] at e ⊢
    have hf : f k l = ∑ i, ∑ j, f i j * (if k = i ∧ l = j then 1 else 0) := by
      fin_cases k <;> fin_cases l <;> simp [Fin.sum_univ_two]
    rw [hf]; simp only [Fin.sum_univ_two]
    linear_combination f 0 0 * e 0 0 + f 0 1 * e 0 1 + f 1 0 * e 1 0 + f 1 1 * e 1 1
  slide f := by
    funext m
    have e := fun i j k => slide i j k m
    simp only [cap₁₂, cap₂₃, op₁₂, op₂₃, Fin.sum_univ_two] at e ⊢
    linear_combination f 0 0 0 * e 0 0 0 + f 0 0 1 * e 0 0 1 + f 0 1 0 * e 0 1 0
      + f 0 1 1 * e 0 1 1 + f 1 0 0 * e 1 0 0 + f 1 0 1 * e 1 0 1 + f 1 1 0 * e 1 1 0
      + f 1 1 1 * e 1 1 1
  slide' f := by
    funext m
    have e := fun i j k => slide' i j k m
    simp only [cap₁₂, cap₂₃, op₁₂, op₂₃, Fin.sum_univ_two] at e ⊢
    linear_combination f 0 0 0 * e 0 0 0 + f 0 0 1 * e 0 0 1 + f 0 1 0 * e 0 1 0
      + f 0 1 1 * e 0 1 1 + f 1 0 0 * e 1 0 0 + f 1 0 1 * e 1 0 1 + f 1 1 0 * e 1 1 0
      + f 1 1 1 * e 1 1 1
  eig f := by
    simp only [cap, op, Fin.sum_univ_two] at eig ⊢
    linear_combination f 0 0 * eig 0 0 + f 0 1 * eig 0 1 + f 1 0 * eig 1 0 + f 1 1 * eig 1 1
  eig' f := by
    simp only [cap, op, Fin.sum_univ_two] at eig' ⊢
    linear_combination f 0 0 * eig' 0 0 + f 0 1 * eig' 0 1 + f 1 0 * eig' 1 0 + f 1 1 * eig' 1 1

/-! ### The normal form in an isotropic basis -/

namespace Std

/-- A form with isotropic basis vectors. -/
def form (x y : S) : F2 S := fun i j => if i = 0 ∧ j = 1 then x else if i = 1 ∧ j = 0 then y else 0

/-- Basis functions. -/
def e2 (i j : Fin 2) : F2 S := fun a b => if a = i ∧ b = j then 1 else 0
def e3 (i j k : Fin 2) : F3 S := fun a b c => if a = i ∧ b = j ∧ c = k then 1 else 0

variable {B A : Ker S} {x y L M : S}

theorem kauffman [IsDomain S] (h : Slides B A (form x y) L M) (hx : x ≠ 0) (hy : y ≠ 0)
    (hxy : x ^ 2 ≠ y ^ 2) :
    ∃ a b : S, a * b = 1 ∧ ∀ f, (x * y) • op B f =
      (x * y * a) • f + (b * cap (form x y) f) • form x y := by
  have hD : x ^ 2 - y ^ 2 ≠ 0 := sub_ne_zero.mpr hxy
  have key : ∀ {z : S}, (x ^ 2 - y ^ 2) * z = 0 → z = 0 := fun hz =>
    (mul_eq_zero.mp hz).resolve_left hD
  have ha : ∀ i j k m, _ := fun i j k m => congrFun (h.slide (e3 i j k)) m
  have hb : ∀ i j k m, _ := fun i j k m => congrFun (h.slide' (e3 i j k)) m
  have hB : ∀ i j, _ := fun i j => h.eig (e2 i j)
  have hA : ∀ i j, _ := fun i j => h.eig' (e2 i j)
  have hI := congrFun (congrFun (h.inv (e2 0 0)) 0) 0
  simp only [cap₁₂, cap₂₃, cap, op, op₁₂, op₂₃, form, e3, e2, Fin.sum_univ_two, Fin.forall_fin_two]
    at ha hb hB hA hI
  simp [hx, hy] at ha hb hB hA hI
  obtain ⟨⟨⟨⟨a1, a2⟩, a3, a4⟩, ⟨a5, a6⟩, a7, a8⟩, ⟨⟨a9, a10⟩, a11, a12⟩, ⟨a13, a14⟩, a15, a16⟩ := ha
  obtain ⟨⟨⟨⟨b1, b2⟩, b3, b4⟩, ⟨b5, b6⟩, b7, b8⟩, ⟨⟨b9, b10⟩, b11, b12⟩, ⟨b13, b14⟩, b15, b16⟩ := hb
  obtain ⟨⟨-, l1⟩, l2, -⟩ := hB
  obtain ⟨⟨-, m1⟩, m2, -⟩ := hA
  have z1 : B 0 0 0 1 = 0 := key (by
    linear_combination x ^ 2 * a7 + x * b16 + x * y * a13 + y * b11)
  have z2 : B 0 1 1 1 = 0 := key (by
    linear_combination x ^ 2 * a13 + x * b11 + x * y * a7 + y * b16)
  have z3 : B 0 0 1 0 = 0 := key (by
    linear_combination x * a11 + x * y * b7 + y * a16 + y ^ 2 * b13)
  have z4 : B 1 0 1 1 = 0 := key (by
    linear_combination x * a16 + x * y * b13 + y * a11 + y ^ 2 * b7)
  have z5 : B 0 1 0 0 = 0 := key (by
    linear_combination -y * a1 - x * y * b4 - x * a6 - x ^ 2 * b10)
  have z6 : B 1 1 0 1 = 0 := key (by
    linear_combination -y * a6 - x * y * b10 - x * a1 - x ^ 2 * b4)
  have z7 : B 1 0 0 0 = 0 := key (by
    linear_combination -y ^ 2 * a4 - y * b6 - x * y * a10 - x * b1)
  have z8 : B 1 1 1 0 = 0 := key (by
    linear_combination -y ^ 2 * a10 - y * b1 - x * y * a4 - x * b6)
  have z9 : B 0 0 1 1 = 0 := key (by linear_combination x * a15 + y * b15)
  have z10 : B 1 1 0 0 = 0 := key (by linear_combination -y * a2 - x * b2)
  have c1 : B 1 1 1 1 = B 0 0 0 0 := by rw [a3, b8]
  have c2 : B 1 0 0 1 = B 0 1 1 0 := by rw [a9, b3]
  have E1 : x * y * (B 0 1 0 1 - B 1 0 1 0) = (x ^ 2 - y ^ 2) * B 0 1 1 0 := by
    linear_combination y * l1 - x * l2 - y ^ 2 * c2
  have E2 : x ^ 2 * B 1 0 1 0 - y ^ 2 * B 0 1 0 1 = (x ^ 2 - y ^ 2) * B 0 0 0 0 := by
    linear_combination y * m1 - x * m2 - x * b5 + y * b12 + y ^ 2 * a3 + x ^ 2 * b9
  have hP : y * B 0 1 0 1 = y * B 0 0 0 0 + x * B 0 1 1 0 :=
    sub_eq_zero.mp (key (by linear_combination y * E2 + x * E1))
  have hR : x * B 1 0 1 0 = x * B 0 0 0 0 + y * B 0 1 1 0 :=
    sub_eq_zero.mp (key (by linear_combination x * E2 + y * E1))
  refine ⟨B 0 0 0 0, B 0 1 1 0, ?_, fun f => ?_⟩
  · rw [z1, z3, z9] at hI; rw [a9]; linear_combination hI
  · funext k l
    simp only [op, cap, form, Fin.sum_univ_two, Pi.smul_apply, Pi.add_apply, smul_eq_mul]
    fin_cases k <;> fin_cases l <;> simp [z1, z2, z3, z4, z5, z6, z7, z8, z9, z10, c1, c2]
    · ring
    · linear_combination x * f 0 1 * hP
    · linear_combination y * f 1 0 * hR
    · ring

end Std

/-! ### Change of basis -/

section Conj

variable {g h : F2 S}

/-- `g` applied to each strand. -/
def G1 (g : F2 S) (f : F1 S) : F1 S := fun a => ∑ i, g a i * f i
def G2 (g : F2 S) (f : F2 S) : F2 S := fun a b => ∑ i, ∑ j, g a i * g b j * f i j
def G3 (g : F2 S) (f : F3 S) : F3 S := fun a b c => ∑ i, ∑ j, ∑ k, g a i * g b j * g c k * f i j k

/-- `g h = 1`. -/
def IsInv (g h : F2 S) : Prop := ∀ a b, ∑ i, g a i * h i b = if a = b then 1 else 0

/-- The form, and a kernel, in the new basis. -/
def pull (g : F2 S) (d : F2 S) : F2 S := fun i j => ∑ a, ∑ b, d a b * (g a i * g b j)
def conj (g h : F2 S) (B : Ker S) : Ker S := fun k l i j => G2 h (op B fun a b => g a i * g b j) k l

theorem G1_G1 (H : IsInv g h) (f : F1 S) : G1 g (G1 h f) = f := by
  funext a
  have h0 := H a 0; have h1 := H a 1
  simp only [G1, Fin.sum_univ_two] at *
  fin_cases a <;> simp at * <;> linear_combination f 0 * h0 + f 1 * h1

theorem G2_eq (f : F2 S) : G2 g f = fun a b => G1 g (fun i => G1 g (f i) b) a := by
  funext a b; simp only [G1, G2, Fin.sum_univ_two]; ring

theorem G2_G2 (H : IsInv g h) (f : F2 S) : G2 g (G2 h f) = f := by
  have e : ∀ b i, G1 g (fun b' => G1 h (fun i => G1 h (f i) b') i) b = G1 h (fun i => f i b) i := by
    intro b i
    have : ∀ i', G1 g (G1 h (f i')) b = f i' b := fun i' => congrFun (G1_G1 H (f i')) b
    simp only [G1, Fin.sum_univ_two] at this ⊢
    linear_combination h i 0 * this 0 + h i 1 * this 1
  funext a b
  rw [G2_eq, G2_eq]
  show G1 g (fun i => G1 g (fun b' => G1 h (fun i => G1 h (f i) b') i) b) a = f a b
  rw [funext (e b)]
  exact congrFun (G1_G1 H fun i => f i b) a

theorem G2_conj (H : IsInv g h) (B : Ker S) (a b i j : Fin 2) :
    G2 g (fun k l => conj g h B k l i j) a b = op B (fun a b => g a i * g b j) a b :=
  congrFun (congrFun (G2_G2 H _) a) b

theorem op_G2 (H : IsInv g h) (B : Ker S) (f : F2 S) :
    G2 g (op (conj g h B) f) = op B (G2 g f) := by
  funext a b
  have E := G2_conj H B a b
  generalize conj g h B = B' at E ⊢
  simp only [G2, op, Fin.sum_univ_two] at E ⊢
  linear_combination f 0 0 * E 0 0 + f 0 1 * E 0 1 + f 1 0 * E 1 0 + f 1 1 * E 1 1

theorem op₁₂_G3 (H : IsInv g h) (B : Ker S) (f : F3 S) :
    G3 g (op₁₂ (conj g h B) f) = op₁₂ B (G3 g f) := by
  funext a b c
  have E : ∀ m, _ := fun m => congrFun (congrFun (op_G2 H B fun i j => f i j m) a) b
  generalize conj g h B = B' at E ⊢
  simp only [G2, G3, op, op₁₂, Fin.sum_univ_two] at E ⊢
  linear_combination g c 0 * E 0 + g c 1 * E 1

theorem op₂₃_G3 (H : IsInv g h) (B : Ker S) (f : F3 S) :
    G3 g (op₂₃ (conj g h B) f) = op₂₃ B (G3 g f) := by
  funext a b c
  have E : ∀ m, _ := fun m => congrFun (congrFun (op_G2 H B fun i j => f m i j) b) c
  generalize conj g h B = B' at E ⊢
  simp only [G2, G3, op, op₂₃, Fin.sum_univ_two] at E ⊢
  linear_combination g a 0 * E 0 + g a 1 * E 1

theorem cap_pull (d f : F2 S) : cap (pull g d) f = cap d (G2 g f) := by
  simp only [cap, pull, G2, Fin.sum_univ_two]; ring

theorem cap₁₂_pull (d : F2 S) (f : F3 S) : G1 g (cap₁₂ (pull g d) f) = cap₁₂ d (G3 g f) := by
  funext a; simp only [cap₁₂, pull, G1, G3, Fin.sum_univ_two]; ring

theorem cap₂₃_pull (d : F2 S) (f : F3 S) : G1 g (cap₂₃ (pull g d) f) = cap₂₃ d (G3 g f) := by
  funext a; simp only [cap₂₃, pull, G1, G3, Fin.sum_univ_two]; ring

/-- The relations hold in every basis. -/
theorem Slides.conj {B A : Ker S} {d : F2 S} {L M : S} (s : Slides B A d L M) (H : IsInv g h)
    (H' : IsInv h g) :
    Slides (conj g h B) (RankTwoCrossing.conj g h A) (pull g d) L M where
  inv f := by
    have := congrArg (G2 h) (show G2 g _ = G2 g f from by
      rw [op_G2 H, op_G2 H, s.inv])
    rwa [G2_G2 H', G2_G2 H'] at this
  slide f := by
    have := congrArg (G1 h) (show
        G1 g (cap₂₃ (pull g d) (op₁₂ (RankTwoCrossing.conj g h B) f)) =
          G1 g (cap₁₂ (pull g d) (op₂₃ (RankTwoCrossing.conj g h A) f)) from by
      rw [cap₂₃_pull, op₁₂_G3 H, s.slide, ← op₂₃_G3 H, ← cap₁₂_pull])
    rwa [G1_G1 H', G1_G1 H'] at this
  slide' f := by
    have := congrArg (G1 h) (show
        G1 g (cap₂₃ (pull g d) (op₁₂ (RankTwoCrossing.conj g h A) f)) =
          G1 g (cap₁₂ (pull g d) (op₂₃ (RankTwoCrossing.conj g h B) f)) from by
      rw [cap₂₃_pull, op₁₂_G3 H, s.slide', ← op₂₃_G3 H, ← cap₁₂_pull])
    rwa [G1_G1 H', G1_G1 H'] at this
  eig f := by rw [cap_pull, cap_pull, op_G2 H, s.eig]
  eig' f := by rw [cap_pull, cap_pull, op_G2 H, s.eig']

end Conj

/-! ### An isotropic basis -/

/-- Over a domain in which nonzero elements are invertible and quadratics have roots, a form whose
quadratic form has nonzero discriminant has a basis of isotropic vectors. -/
theorem exists_isotropic [IsDomain S] (hinv : ∀ z : S, z ≠ 0 → ∃ z', z * z' = 1)
    (hroot : ∀ a p r : S, a ≠ 0 → ∃ t, a * t ^ 2 + p * t + r = 0) (d : F2 S)
    (hdisc : (d 0 1 + d 1 0) ^ 2 - 4 * d 0 0 * d 1 1 ≠ 0) :
    ∃ g h : F2 S, IsInv g h ∧ IsInv h g ∧ pull g d 0 0 = 0 ∧ pull g d 1 1 = 0 ∧
      g 0 0 * g 1 1 - g 0 1 * g 1 0 ≠ 0 := by
  suffices H : ∃ p q r s : S, p * s - q * r ≠ 0 ∧
      d 0 0 * p ^ 2 + (d 0 1 + d 1 0) * (p * r) + d 1 1 * r ^ 2 = 0 ∧
      d 0 0 * q ^ 2 + (d 0 1 + d 1 0) * (q * s) + d 1 1 * s ^ 2 = 0 by
    obtain ⟨p, q, r, s, hdet, h1, h2⟩ := H
    obtain ⟨z, hz⟩ := hinv _ hdet
    refine ⟨![![p, q], ![r, s]], ![![z * s, -(z * q)], ![-(z * r), z * p]], ?_, ?_, ?_, ?_, ?_⟩
    · intro a b; fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_two] <;>
        first | linear_combination hz | ring1
    · intro a b; fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_two] <;>
        first | linear_combination hz | ring1
    · simp [pull, Fin.sum_univ_two]; linear_combination h1
    · simp [pull, Fin.sum_univ_two]; linear_combination h2
    · simpa using hdet
  by_cases h0 : d 0 0 = 0
  · refine ⟨1, -d 1 1, 0, d 0 1 + d 1 0, ?_, ?_, ?_⟩
    · intro h; apply hdisc; rw [h0]; linear_combination (d 0 1 + d 1 0) * h
    · rw [h0]; ring
    · rw [h0]; ring
  · obtain ⟨t, ht⟩ := hroot (d 0 0) (d 0 1 + d 1 0) (d 1 1) h0
    refine ⟨t, -(d 0 1 + d 1 0) - d 0 0 * t, 1, d 0 0, ?_, ?_, ?_⟩
    · intro h; apply hdisc
      linear_combination (2 * d 0 0 * t + (d 0 1 + d 1 0)) * h - 4 * d 0 0 * ht
    · linear_combination ht
    · linear_combination d 0 0 ^ 2 * ht

/-! ### The theorem -/

theorem G2_comb (g f w : F2 S) (r t : S) : G2 g (r • f + t • w) = r • G2 g f + t • G2 g w := by
  funext a b; simp only [G2, Fin.sum_univ_two, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

theorem G2_smul (g f : F2 S) (r : S) : G2 g (r • f) = r • G2 g f := by
  funext a b; simp only [G2, Fin.sum_univ_two, Pi.smul_apply, smul_eq_mul]; ring

/-- The two forms are inverse to each other: the snake identities in coordinates. -/
structure Snake (d c : F2 S) : Prop where
  left : ∀ i k, ∑ j, d i j * c j k = if i = k then 1 else 0
  right : ∀ i k, ∑ j, c i j * d j k = if i = k then 1 else 0

/-- A one-sided inverse of a `2 × 2` form is two-sided. -/
theorem snake_symm {d c : F2 S} (h00 : c 0 0 * d 0 0 + c 0 1 * d 1 0 = 1)
    (h01 : c 0 0 * d 0 1 + c 0 1 * d 1 1 = 0) (h10 : c 1 0 * d 0 0 + c 1 1 * d 1 0 = 0)
    (h11 : c 1 0 * d 0 1 + c 1 1 * d 1 1 = 1) :
    ∀ i k, ∑ j, d i j * c j k = if i = k then 1 else 0 := by
  have hE : (c 0 0 * c 1 1 - c 0 1 * c 1 0) * (d 0 0 * d 1 1 - d 0 1 * d 1 0) = 1 := by
    linear_combination (c 1 0 * d 0 1 + c 1 1 * d 1 1) * h00 + h11
      - (c 1 0 * d 0 0 + c 1 1 * d 1 0) * h01
  have c00 : c 0 0 = (c 0 0 * c 1 1 - c 0 1 * c 1 0) * d 1 1 := by
    linear_combination c 1 0 * h01 - c 0 0 * h11
  have c01 : c 0 1 = -((c 0 0 * c 1 1 - c 0 1 * c 1 0) * d 0 1) := by
    linear_combination c 1 1 * h01 - c 0 1 * h11
  have c10 : c 1 0 = -((c 0 0 * c 1 1 - c 0 1 * c 1 0) * d 1 0) := by
    linear_combination c 0 0 * h10 - c 1 0 * h00
  have c11 : c 1 1 = (c 0 0 * c 1 1 - c 0 1 * c 1 0) * d 0 0 := by
    linear_combination c 0 1 * h10 - c 1 1 * h00
  intro i k
  fin_cases i <;> fin_cases k <;> simp only [Fin.sum_univ_two] <;> simp
  · linear_combination d 0 0 * c00 + d 0 1 * c10 + hE
  · linear_combination d 0 0 * c01 + d 0 1 * c11
  · linear_combination d 1 0 * c00 + d 1 1 * c10
  · linear_combination d 1 0 * c01 + d 1 1 * c11 + hE

/-- The theorem over a domain in which nonzero elements are invertible and quadratics have roots. -/
theorem exists_eq_kauffman_of_roots [IsDomain S] (hinv : ∀ z : S, z ≠ 0 → ∃ z', z * z' = 1)
    (hroot : ∀ a p r : S, a ≠ 0 → ∃ t, a * t ^ 2 + p * t + r = 0) {B A : Ker S} {d c : F2 S}
    {L M : S} (s : Slides B A d L M) (hc : Snake d c) (hδ : cap d c ^ 2 ≠ 4) :
    ∃ a b : S, a * b = 1 ∧ ∀ f, op B f = a • f + (b * cap d f) • c := by
  have k00 := hc.left 0 0; have k01 := hc.left 0 1
  have k10 := hc.left 1 0; have k11 := hc.left 1 1
  simp only [Fin.sum_univ_two] at k00 k01 k10 k11
  simp at k00 k01 k10 k11
  set D := d 0 0 * d 1 1 - d 0 1 * d 1 0 with hDdef
  have c00 : D * c 0 0 = d 1 1 := by linear_combination d 1 1 * k00 - d 0 1 * k10
  have c01 : D * c 0 1 = -d 0 1 := by linear_combination d 1 1 * k01 - d 0 1 * k11
  have c10 : D * c 1 0 = -d 1 0 := by linear_combination d 0 0 * k10 - d 1 0 * k00
  have c11 : D * c 1 1 = d 0 0 := by linear_combination d 0 0 * k11 - d 1 0 * k01
  have hD : D ≠ 0 := by
    intro h
    rw [h, zero_mul] at c00 c01 c10 c11
    have : (1 : S) = 0 := by linear_combination -k00 - c 0 0 * c11 + c 1 0 * c01
    exact one_ne_zero this
  have hδD : D * cap d c = 2 * (d 0 0 * d 1 1) - d 0 1 ^ 2 - d 1 0 ^ 2 := by
    simp only [cap, Fin.sum_univ_two]
    linear_combination d 0 0 * c00 + d 0 1 * c01 + d 1 0 * c10 + d 1 1 * c11
  obtain ⟨g, h, H, H', h1, h2, hdet⟩ := exists_isotropic hinv hroot d (by
    intro h0
    have : D * (cap d c + 2) = 0 := by linear_combination hδD - h0
    have h3 := (mul_eq_zero.mp this).resolve_left hD
    exact hδ (by linear_combination (cap d c - 2) * h3))
  have sl := s.conj H H'
  set x := pull g d 0 1 with hx
  set y := pull g d 1 0 with hy
  have hform : pull g d = Std.form x y := by
    funext i j; fin_cases i <;> fin_cases j <;> simp [Std.form, h1, h2, hx, hy]
  rw [hform] at sl
  simp only [pull, Fin.sum_univ_two] at h1 h2 hx hy
  set p := g 0 0; set q := g 0 1; set r := g 1 0; set t := g 1 1
  have hxyD : x * y = -(D * (p * t - q * r) ^ 2) := by
    rw [hx, hy, hDdef]
    linear_combination (d 0 0 * (q * q) + d 0 1 * (q * t) + (d 1 0 * (t * q) + d 1 1 * (t * t))) * h1
  have hxy0 : x * y ≠ 0 := by
    rw [hxyD]; exact neg_ne_zero.mpr (mul_ne_zero hD (pow_ne_zero 2 hdet))
  have hx0 := left_ne_zero_of_mul hxy0
  have hy0 := right_ne_zero_of_mul hxy0
  have hne : x ^ 2 ≠ y ^ 2 := by
    intro h0
    have h3 : D ^ 2 * (p * t - q * r) ^ 4 * (cap d c ^ 2 - 4) = 0 := by
      have e1 : D * (cap d c - 2) = -(d 0 1 - d 1 0) ^ 2 := by rw [mul_sub, hδD, hDdef]; ring
      have e2 : D * (cap d c + 2) = 4 * d 0 0 * d 1 1 - (d 0 1 + d 1 0) ^ 2 := by
        rw [mul_add, hδD, hDdef]; ring
      have f1 : x - y = (d 0 1 - d 1 0) * (p * t - q * r) := by rw [hx, hy]; ring
      have f2 : (x + y) ^ 2 = ((d 0 1 + d 1 0) ^ 2 - 4 * d 0 0 * d 1 1) * (p * t - q * r) ^ 2 := by
        rw [hx, hy]
        linear_combination
          4 * (d 0 0 * (q * q) + d 0 1 * (q * t) + (d 1 0 * (t * q) + d 1 1 * (t * t))) * h1
      calc D ^ 2 * (p * t - q * r) ^ 4 * (cap d c ^ 2 - 4)
          = (D * (cap d c - 2)) * (D * (cap d c + 2)) * (p * t - q * r) ^ 4 := by ring
        _ = ((d 0 1 - d 1 0) * (p * t - q * r)) ^ 2 *
              (((d 0 1 + d 1 0) ^ 2 - 4 * d 0 0 * d 1 1) * (p * t - q * r) ^ 2) := by
            rw [e1, e2]; ring
        _ = (x ^ 2 - y ^ 2) ^ 2 := by rw [← f1, ← f2]; ring
        _ = 0 := by rw [h0]; ring
    rcases mul_eq_zero.mp h3 with h4 | h4
    · exact mul_ne_zero (pow_ne_zero 2 hD) (pow_ne_zero 4 hdet) h4
    · exact hδ (sub_eq_zero.mp h4)
  obtain ⟨a, b, hab, hK⟩ := Std.kauffman sl hx0 hy0 hne
  have hW : G2 g (Std.form x y) = (x * y) • c := by
    funext i j
    fin_cases i <;> fin_cases j <;>
      simp only [G2, Std.form, Fin.sum_univ_two, Pi.smul_apply, smul_eq_mul] <;> simp <;>
      rw [hxyD]
    · linear_combination (p * q) * (hx + hy) + (p * t - q * r) ^ 2 * c00 + q ^ 2 * h1 + p ^ 2 * h2
    · linear_combination (p * t) * hx + (q * r) * hy + (p * t - q * r) ^ 2 * c01
        + q * t * h1 + p * r * h2
    · linear_combination (r * q) * hx + (t * p) * hy + (p * t - q * r) ^ 2 * c10
        + q * t * h1 + p * r * h2
    · linear_combination (r * t) * (hx + hy) + (p * t - q * r) ^ 2 * c11 + t ^ 2 * h1 + r ^ 2 * h2
  refine ⟨a, b, hab, fun f => ?_⟩
  have h5 := congrArg (G2 g) (hK (G2 h f))
  rw [G2_smul, G2_comb, op_G2 H, G2_G2 H, ← hform, cap_pull, G2_G2 H, hform, hW] at h5
  funext i j
  have h6 := congrFun (congrFun h5 i) j
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h6 ⊢
  exact mul_left_cancel₀ hxy0 (by linear_combination h6)

section Map

variable {T : Type*} [CommRing T] (φ : S →+* T)

/-- The relations are preserved by a ring map. -/
theorem Slides.map {B A : Ker S} {d : F2 S} {L M : S} (s : Slides B A d L M) :
    Slides (fun k l i j => φ (B k l i j)) (fun k l i j => φ (A k l i j)) (fun i j => φ (d i j))
      (φ L) (φ M) where
  inv f := by
    funext k l
    have e : ∀ i j, _ := fun i j => congrArg φ (congrFun (congrFun (s.inv (Std.e2 i j)) k) l)
    have hf : f k l = ∑ i, ∑ j, f i j * φ (Std.e2 i j k l) := by
      fin_cases k <;> fin_cases l <;> simp [Std.e2, Fin.sum_univ_two]
    rw [hf]
    simp only [← e]
    simp [op, Std.e2, Fin.sum_univ_two]; ring
  slide f := by
    funext m
    have e : ∀ i j k, _ := fun i j k => congrArg φ (congrFun (s.slide (Std.e3 i j k)) m)
    simp [cap₁₂, cap₂₃, op₁₂, op₂₃, Std.e3, Fin.sum_univ_two] at e ⊢
    fin_cases m <;> simp at e ⊢ <;>
    linear_combination f 0 0 0 * e.1.1.1 + f 0 0 1 * e.1.1.2 + f 0 1 0 * e.1.2.1
      + f 0 1 1 * e.1.2.2 + f 1 0 0 * e.2.1.1 + f 1 0 1 * e.2.1.2 + f 1 1 0 * e.2.2.1
      + f 1 1 1 * e.2.2.2
  slide' f := by
    funext m
    have e : ∀ i j k, _ := fun i j k => congrArg φ (congrFun (s.slide' (Std.e3 i j k)) m)
    simp [cap₁₂, cap₂₃, op₁₂, op₂₃, Std.e3, Fin.sum_univ_two] at e ⊢
    fin_cases m <;> simp at e ⊢ <;>
    linear_combination f 0 0 0 * e.1.1.1 + f 0 0 1 * e.1.1.2 + f 0 1 0 * e.1.2.1
      + f 0 1 1 * e.1.2.2 + f 1 0 0 * e.2.1.1 + f 1 0 1 * e.2.1.2 + f 1 1 0 * e.2.2.1
      + f 1 1 1 * e.2.2.2
  eig f := by
    have e : ∀ i j, _ := fun i j => congrArg φ (s.eig (Std.e2 i j))
    simp [cap, op, Std.e2, Fin.sum_univ_two] at e ⊢
    linear_combination f 0 0 * e.1.1 + f 0 1 * e.1.2 + f 1 0 * e.2.1 + f 1 1 * e.2.2
  eig' f := by
    have e : ∀ i j, _ := fun i j => congrArg φ (s.eig' (Std.e2 i j))
    simp [cap, op, Std.e2, Fin.sum_univ_two] at e ⊢
    linear_combination f 0 0 * e.1.1 + f 0 1 * e.1.2 + f 1 0 * e.2.1 + f 1 1 * e.2.2

end Map

/-- **A rank-two crossing that slides past a form of loop value `δ² ≠ 4` is a Kauffman crossing**,
over any domain. -/
theorem exists_eq_kauffman {R : Type*} [CommRing R] [IsDomain R] {B A : Ker R} {d c : F2 R}
    {L M : R} (s : Slides B A d L M) (hc : Snake d c) (hδ : cap d c ^ 2 ≠ 4) :
    ∃ a b : R, a * b = 1 ∧ ∀ f, op B f = a • f + (b * cap d f) • c := by
  let K := AlgebraicClosure (FractionRing R)
  let φ : R →+* K := algebraMap R K
  have hφ : Function.Injective φ := by
    have : φ = (algebraMap (FractionRing R) K).comp (algebraMap R (FractionRing R)) :=
      IsScalarTower.algebraMap_eq R (FractionRing R) K
    rw [this]
    exact (algebraMap (FractionRing R) K).injective.comp (IsFractionRing.injective R _)
  obtain ⟨a, b, hab, h⟩ := exists_eq_kauffman_of_roots (S := K)
    (d := fun i j => φ (d i j)) (c := fun i j => φ (c i j))
    (fun z hz => ⟨z⁻¹, mul_inv_cancel₀ hz⟩)
    (fun a p r ha => by
      obtain ⟨t, ht⟩ := IsAlgClosed.exists_root (Polynomial.C a * Polynomial.X ^ 2 +
        Polynomial.C p * Polynomial.X + Polynomial.C r) (by
          rw [Polynomial.degree_quadratic ha]; decide)
      exact ⟨t, by simpa using ht⟩)
    (s.map φ)
    ⟨fun i k => by simpa [Fin.sum_univ_two, apply_ite φ] using congrArg φ (hc.left i k),
     fun i k => by simpa [Fin.sum_univ_two, apply_ite φ] using congrArg φ (hc.right i k)⟩
    (by
      intro h0; apply hδ; apply hφ
      simpa [cap, Fin.sum_univ_two, map_ofNat] using h0)
  have hk : ∀ k l i j, φ (B k l i j) = a * Std.e2 i j k l + b * φ (d i j) * φ (c k l) := by
    intro k l i j
    have := congrFun (congrFun (h (Std.e2 i j)) k) l
    simp only [op, cap, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at this
    fin_cases i <;> fin_cases j <;> simpa [Std.e2, Fin.sum_univ_two] using this
  have L00 := hc.left 0 0; have L11 := hc.left 1 1
  have R00 := hc.right 0 0; have R11 := hc.right 1 1
  simp only [Fin.sum_univ_two] at L00 L11 R00 R11
  simp at L00 L11 R00 R11
  let b₀ : R := B 0 0 1 1 * (c 1 1 * d 0 0) + B 0 1 1 0 * (2 * (c 0 0 * d 0 0) + c 0 1 * d 1 0)
  have hb : φ b₀ = b := by
    have h1 := hk 0 0 1 1; have h2 := hk 0 1 1 0
    simp [Std.e2] at h1 h2
    have e1 := congrArg φ L00; have e2 := congrArg φ R00; have e3 := congrArg φ R11
    simp only [map_add, map_mul, map_one] at e1 e2 e3
    simp only [b₀, map_add, map_mul, map_ofNat, h1, h2]
    linear_combination b * (φ (c 0 0) * φ (d 0 0)) * (e3 - e1)
      + b * (φ (c 0 0) * φ (d 0 0) + φ (c 0 1) * φ (d 1 0) + 1) * e2
  let a₀ : R := B 0 0 0 0 - b₀ * d 0 0 * c 0 0
  have ha : φ a₀ = a := by
    have h1 := hk 0 0 0 0
    simp [Std.e2] at h1
    simp only [a₀, map_sub, map_mul, h1, hb]; ring
  refine ⟨a₀, b₀, hφ (by rw [map_mul, ha, hb, hab, map_one]), fun f => ?_⟩
  have hk' : ∀ k l i j, B k l i j = a₀ * Std.e2 i j k l + b₀ * d i j * c k l := by
    intro k l i j; apply hφ
    rw [hk]; simp only [map_add, map_mul, ha, hb]
    congr 2; unfold Std.e2; split_ifs <;> simp
  funext k l
  simp only [op, cap, hk', Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_two]
  fin_cases k <;> fin_cases l <;> simp [Std.e2] <;> ring

end MathlibExt.RankTwoCrossing
