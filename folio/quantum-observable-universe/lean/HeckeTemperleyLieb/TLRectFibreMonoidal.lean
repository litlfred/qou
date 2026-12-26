import HeckeTemperleyLieb.KaroubiTLEquivalence
import HeckeTemperleyLieb.KaroubiTLBraided

/-!
# The fibre functor `ρ : TLCat K δ ⥤ TPComod K p` is strict monoidal (M10, part 2)

`KaroubiTLEquivalence.lean` builds `ρ = rhoC`, the Temperley–Lieb category acting on tensor powers
of `K²` with its `O(SU_p(2))`-comodule structure, and the equivalence of Karoubi envelopes. It
has no monoidal structure on the target. This file supplies one and shows that `ρ` respects it.

## Why it works

An object of `TPComod K p` is a strand count `n`, standing for `(K²)^{⊗n}` with the basis of
words `Fin n → Fin 2`. The tensor product concatenates words: `⟨n⟩ ⊗ ⟨m⟩ = ⟨n + m⟩`, and a word
on `n + m` letters is a pair of words (`wl`, `wr`, `sum_words`). On morphisms, `tensLin F G` has
the coefficient `F_{x y} G_{x' y'}` at the pair of concatenated words; the tensor power of the
fundamental corepresentation on a concatenated word is the ordered product of the two blocks
(`tpow_append`), so `F ⊗ G` is again a comodule map (`isComod_tensLin`). The algebra elements
are multiplied in the order of the letters and never commuted. Associators and unitors re-read
words along `(n + m) + k = n + (m + k)`, `0 + n = n`, `n + 0 = n` (`reidx`); they are `eqToIso`,
exactly as in `TLCat K δ`, so the pentagon and the triangle hold trivially.

`ρ` is the identity on strand counts, and `ρ` of a horizontal juxtaposition of diagrams is the
tensor product of their matrices (`rho_tensD`: the labels of a juxtaposed diagram split into the
two blocks, and so does the product of cup and cap weights). Hence `ρ` is strict monoidal.

## Main statements

* `instance : MonoidalCategory (TPComod K p)`, with `TPComod.tensorHom_val`, the `eqToHom`
  descriptions `TPComod.associator_hom`, `TPComod.leftUnitor_hom`, … .
* `rhoM_tensL : rhoM q (tensL δ f g) = tensLin (rhoM q f) (rhoM q g)`.
* `rhoCCore : (rhoC hq hδ hp).CoreMonoidal` (tensorator and unit the identity) and the instance
  `(rhoC hq hδ hp).Monoidal`.
* `karoubiRhoCore` and the instance `(karoubiMap (rhoC hq hδ hp)).Monoidal`: the induced functor
  on Karoubi envelopes (with the monoidal structure of `KaroubiTLBraided.lean`) is monoidal, so
  the functor of the equivalence `karoubiTLEquivComod` is a monoidal functor.

Hypotheses as in `rhoC`: `q` a unit, `δ = −(q + q⁻¹)`, `p = q⁻¹`. Ring-first: `K` a commutative
ring, `q⁻¹` is `Ring.inverse q`.

No `sorry`, no axiom, no empirical input.

-- Ref: [kassel1995] Quantum Groups, ch. VIII–XIII; [turaev1994] Quantum invariants, ch. XII.
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory CategoryTheory.Idempotents MonoidalCategory RTL RTL.Assoc
open QOU.HeckeTemperleyLieb.TLRect QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open Coproduct

-- Lean v4.32: restore the pre-v4.32 defeq behaviour for definitional synonyms inside
-- `simp`/`rw` (Mathlib idiom).
set_option backward.isDefEq.respectTransparency false

/-! ## Words on `a + b` letters -/

section Words

/-- The first `a` letters of a word on `a + b` letters. -/
def wl {a b : ℕ} (x : Fin (a + b) → Fin 2) : Fin a → Fin 2 := fun i => x (Fin.castAdd b i)

/-- The last `b` letters of a word on `a + b` letters. -/
def wr {a b : ℕ} (x : Fin (a + b) → Fin 2) : Fin b → Fin 2 := fun j => x (Fin.natAdd a j)

@[simp] theorem wl_append {a b : ℕ} (u : Fin a → Fin 2) (v : Fin b → Fin 2) :
    wl (Fin.append u v) = u := funext fun i => Fin.append_left u v i

@[simp] theorem wr_append {a b : ℕ} (u : Fin a → Fin 2) (v : Fin b → Fin 2) :
    wr (Fin.append u v) = v := funext fun j => Fin.append_right u v j

@[simp] theorem append_wl_wr {a b : ℕ} (x : Fin (a + b) → Fin 2) : Fin.append (wl x) (wr x) = x :=
  Fin.append_castAdd_natAdd

theorem word_ext {a b : ℕ} {x y : Fin (a + b) → Fin 2} : x = y ↔ wl x = wl y ∧ wr x = wr y := by
  constructor
  · rintro rfl; exact ⟨rfl, rfl⟩
  · rintro ⟨h1, h2⟩; rw [← append_wl_wr x, ← append_wl_wr y, h1, h2]

/-- A sum over words on `a + b` letters is a double sum over the two halves. -/
theorem sum_words {M : Type*} [AddCommMonoid M] {a b : ℕ} (g : (Fin (a + b) → Fin 2) → M) :
    ∑ x, g x = ∑ u, ∑ v, g (Fin.append u v) := by
  rw [← (Fin.appendEquiv a b).sum_comp, Fintype.sum_prod_type]
  rfl

/-- **Tensor powers split along a concatenation of words**, in order: the first block of
factors stays on the left. The entries of `M` are not assumed to commute. -/
theorem tpow_append {A : Type*} [Semiring A] (M : Fin 2 → Fin 2 → A) {a b : ℕ}
    (v w : Fin a → Fin 2) (v' w' : Fin b → Fin 2) :
    tpow M (a + b) (Fin.append v v') (Fin.append w w') = tpow M a v w * tpow M b v' w' := by
  unfold tpow
  rw [List.ofFn_add, List.prod_append]
  congr 2
  · congr 1; funext i
    have : (i.castLE (Nat.le_add_right a b)) = Fin.castAdd b i := rfl
    rw [this, Fin.append_left, Fin.append_left]
  · congr 1; funext j
    rw [Fin.append_right, Fin.append_right]

end Words

/-! ## The tensor product of linear maps on word modules -/

section TensLin

variable {K : Type u} [CommRing K]

/-- **`F ⊗ G` on words**: `F` acts on the first letters and `G` on the last ones,
`coeff (F ⊗ G) (x, y) = coeff F (x₁, y₁) · coeff G (x₂, y₂)` with `x = x₁x₂`, `y = y₁y₂`.
This is the tensor product of linear maps under `(K²)^{⊗(n+n')} = (K²)^{⊗n} ⊗ (K²)^{⊗n'}`,
written on the word basis so that no `TensorProduct` of modules is needed. -/
noncomputable def tensLin {n m n' m' : ℕ}
    (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)) :
    ((Fin (n + n') → Fin 2) → K) →ₗ[K] ((Fin (m + m') → Fin 2) → K) :=
  ofCoeff fun x y => coeff F (wl x) (wl y) * coeff G (wr x) (wr y)

variable {n m k n' m' k' : ℕ}

theorem coeff_tensLin (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)) (x : Fin (m + m') → Fin 2)
    (y : Fin (n + n') → Fin 2) :
    coeff (tensLin F G) x y = coeff F (wl x) (wl y) * coeff G (wr x) (wr y) :=
  coeff_ofCoeff _ x y

/-- **Interchange law** for `tensLin`: `(F' ⊗ G') ∘ (F ⊗ G) = (F' ∘ F) ⊗ (G' ∘ G)`. On
coefficients the middle sum over words on `m + m'` letters splits into a product of the two
sums over the halves. -/
theorem tensLin_comp (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (F' : ((Fin m → Fin 2) → K) →ₗ[K] ((Fin k → Fin 2) → K))
    (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K))
    (G' : ((Fin m' → Fin 2) → K) →ₗ[K] ((Fin k' → Fin 2) → K)) :
    tensLin F' G' ∘ₗ tensLin F G = tensLin (F' ∘ₗ F) (G' ∘ₗ G) := by
  refine ext_coeff fun x z => ?_
  rw [coeff_comp, coeff_tensLin, coeff_comp, coeff_comp, sum_words, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => ?_
  simp only [coeff_tensLin, wl_append, wr_append]
  ring

theorem tensLin_id (n n' : ℕ) :
    tensLin (LinearMap.id : ((Fin n → Fin 2) → K) →ₗ[K] _)
      (LinearMap.id : ((Fin n' → Fin 2) → K) →ₗ[K] _) = LinearMap.id := by
  refine ext_coeff fun x y => ?_
  rw [coeff_tensLin, coeff_id, coeff_id, coeff_id]
  by_cases h1 : wl x = wl y <;> by_cases h2 : wr x = wr y <;>
    simp [h1, h2, word_ext (x := x) (y := y)]

theorem tensLin_add_left (F F' : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)) :
    tensLin (F + F') G = tensLin F G + tensLin F' G :=
  ext_coeff fun x y => by simp only [coeff_tensLin, coeff_add]; ring

theorem tensLin_add_right (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (G G' : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)) :
    tensLin F (G + G') = tensLin F G + tensLin F G' :=
  ext_coeff fun x y => by simp only [coeff_tensLin, coeff_add]; ring

theorem tensLin_smul_left (r : K) (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)) :
    tensLin (r • F) G = r • tensLin F G :=
  ext_coeff fun x y => by simp only [coeff_tensLin, coeff_smul]; ring

theorem tensLin_smul_right (r : K) (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)) :
    tensLin F (r • G) = r • tensLin F G :=
  ext_coeff fun x y => by simp only [coeff_tensLin, coeff_smul]; ring

/-- **Tensor products of comodule maps are comodule maps.** On the word basis the comodule
equation of `F ⊗ G` is a sum over pairs of words; the tensor power of the corepresentation
splits along the concatenation as `M^{⊗n}_{v w} M^{⊗n'}_{v' w'}` (`tpow_append`), with the `F`
block on the left, so the equation is the product, in this order, of the equations of `F` and
of `G`. Only scalars of `K` are moved; the entries of `M` keep their order. -/
theorem isComod_tensLin {A : Type*} [Ring A] [Algebra K A] {M : Fin 2 → Fin 2 → A}
    {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    {G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)}
    (hF : IsComod A M F) (hG : IsComod A M G) : IsComod A M (tensLin F G) := by
  rw [isComod_iff] at *
  intro w w'
  rw [← append_wl_wr w, ← append_wl_wr w', sum_words, sum_words]
  simp only [coeff_tensLin, wl_append, wr_append, tpow_append]
  have key : ∀ (a b : K) (x y : A), (a * b) • (x * y) = (a • x) * (b • y) := fun a b x y => by
    rw [smul_mul_smul_comm]
  simp only [key, ← Finset.sum_mul_sum, hF, hG]

end TensLin

/-! ## The monoidal category of tensor powers -/

section TPMon

variable {K : Type u} [CommRing K] {p : Kˣ}

/-- Reading words on `b` letters as words on `a = b` letters: the identity of `(K²)^{⊗a}` seen
from a different strand count. Associators and unitors of `TPComod` are these maps. -/
noncomputable def reidx {a b : ℕ} (e : a = b) :
    ((Fin a → Fin 2) → K) →ₗ[K] ((Fin b → Fin 2) → K) :=
  LinearMap.funLeft K K (fun x : Fin b → Fin 2 => x ∘ Fin.cast e)

theorem reidx_rfl (a : ℕ) : reidx (K := K) (rfl : a = a) = LinearMap.id := by
  ext v x
  simp [reidx, LinearMap.funLeft_apply]

/-- If `F` and `F'` have the same coefficients after the words are re-read along `e₁`, `e₂`,
then `F` followed by re-reading equals re-reading followed by `F'`. -/
theorem reidx_comm {a a' b b' : ℕ} (e1 : a = a') (e2 : b = b')
    (F : ((Fin a → Fin 2) → K) →ₗ[K] ((Fin b → Fin 2) → K))
    (F' : ((Fin a' → Fin 2) → K) →ₗ[K] ((Fin b' → Fin 2) → K))
    (h : ∀ x y, coeff F (x ∘ Fin.cast e2) (y ∘ Fin.cast e1) = coeff F' x y) :
    reidx e2 ∘ₗ F = F' ∘ₗ reidx e1 := by
  subst e1 e2
  simp only [reidx_rfl, LinearMap.id_comp, LinearMap.comp_id]
  exact ext_coeff fun x y => h x y

theorem TPComod.eqToHom_val {X Y : TPComod K p} (h : X = Y) :
    (eqToHom h).1 = reidx (congrArg TPComod.n h) := by
  subst h
  rw [eqToHom_refl, reidx_rfl]
  rfl

/-- The data of the monoidal structure on `TPComod K p`: strand counts add
(`(K²)^{⊗n} ⊗ (K²)^{⊗m} = (K²)^{⊗(n+m)}` by concatenating words), morphisms tensor by
`tensLin`, the unit is `(K²)^{⊗0} = K`, and associators and unitors are re-readings of words
(`eqToIso`), exactly as in `TLCat K δ`. -/
noncomputable instance : MonoidalCategoryStruct (TPComod K p) where
  tensorObj X Y := ⟨X.n + Y.n⟩
  whiskerLeft _ _ _ g := ⟨tensLin LinearMap.id g.1, isComod_tensLin (isComod_one _) g.2⟩
  whiskerRight f _ := ⟨tensLin f.1 LinearMap.id, isComod_tensLin f.2 (isComod_one _)⟩
  tensorHom f g := ⟨tensLin f.1 g.1, isComod_tensLin f.2 g.2⟩
  tensorUnit := ⟨0⟩
  associator X Y Z := eqToIso (congrArg TPComod.mk (Nat.add_assoc X.n Y.n Z.n))
  leftUnitor X := eqToIso (congrArg TPComod.mk (Nat.zero_add X.n))
  rightUnitor X := eqToIso (congrArg TPComod.mk (Nat.add_zero X.n))

theorem TPComod.tensorHom_val {X Y X' Y' : TPComod K p} (f : X ⟶ Y) (g : X' ⟶ Y') :
    (f ⊗ₘ g).1 = tensLin f.1 g.1 := rfl

theorem TPComod.tensorObj_n (X Y : TPComod K p) : (X ⊗ Y).n = X.n + Y.n := rfl

theorem TPComod.associator_hom (X Y Z : TPComod K p) :
    (α_ X Y Z).hom = eqToHom (congrArg TPComod.mk (Nat.add_assoc X.n Y.n Z.n)) := rfl

theorem TPComod.leftUnitor_hom (X : TPComod K p) :
    (λ_ X).hom = eqToHom (congrArg TPComod.mk (Nat.zero_add X.n)) := rfl

theorem TPComod.rightUnitor_hom (X : TPComod K p) :
    (ρ_ X).hom = eqToHom (congrArg TPComod.mk (Nat.add_zero X.n)) := rfl

theorem TPComod.associator_inv (X Y Z : TPComod K p) :
    (α_ X Y Z).inv = eqToHom (congrArg TPComod.mk (Nat.add_assoc X.n Y.n Z.n)).symm := rfl

theorem TPComod.leftUnitor_inv (X : TPComod K p) :
    (λ_ X).inv = eqToHom (congrArg TPComod.mk (Nat.zero_add X.n)).symm := rfl

theorem TPComod.rightUnitor_inv (X : TPComod K p) :
    (ρ_ X).inv = eqToHom (congrArg TPComod.mk (Nat.add_zero X.n)).symm := rfl

theorem TPComod.tensLin_eqToHom {a a' b b' : ℕ} (h : (⟨a⟩ : TPComod K p) = ⟨a'⟩)
    (h' : (⟨b⟩ : TPComod K p) = ⟨b'⟩) :
    tensLin (eqToHom h).1 (eqToHom h').1 =
      (eqToHom (congrArg₂ (fun X Y : TPComod K p => (⟨X.n + Y.n⟩ : TPComod K p)) h h')).1 := by
  obtain rfl : a = a' := congrArg TPComod.n h
  obtain rfl : b = b' := congrArg TPComod.n h'
  simp only [eqToHom_refl, TPComod.id_val, tensLin_id]

theorem TPComod.tensorHom_eqToHom {X X' Y Y' : TPComod K p} (h : X = X') (h' : Y = Y') :
    eqToHom h ⊗ₘ eqToHom h' = eqToHom (congrArg₂ (· ⊗ ·) h h') := by
  subst h h'
  apply TPComod.hom_ext
  simp only [eqToHom_refl, TPComod.tensorHom_val, TPComod.id_val, tensLin_id]

section Cast

variable {a b c : ℕ}

theorem wl_wl_cast (x : Fin (a + (b + c)) → Fin 2) :
    wl (wl (x ∘ Fin.cast (Nat.add_assoc a b c))) = wl x := by
  funext i; simp only [wl, Function.comp_apply]; congr 1

theorem wr_wl_cast (x : Fin (a + (b + c)) → Fin 2) :
    wr (wl (x ∘ Fin.cast (Nat.add_assoc a b c))) = wl (wr x) := by
  funext i; simp only [wl, wr, Function.comp_apply]; congr 1

theorem wr_cast (x : Fin (a + (b + c)) → Fin 2) :
    wr (x ∘ Fin.cast (Nat.add_assoc a b c)) = wr (wr x) := by
  funext i; simp only [wr, Function.comp_apply]; congr 1; ext; simp [Nat.add_assoc]

theorem wr_cast_zero (x : Fin a → Fin 2) : wr (x ∘ Fin.cast (Nat.zero_add a)) = x := by
  funext i; simp only [wr, Function.comp_apply]; congr 1; ext; simp

theorem wl_cast_zero (x : Fin a → Fin 2) : wl (x ∘ Fin.cast (Nat.add_zero a)) = x := by
  funext i; simp only [wl, Function.comp_apply]; congr 1

end Cast

theorem coeff_zero_words (G : ((Fin 0 → Fin 2) → K) →ₗ[K] ((Fin 0 → Fin 2) → K))
    (x y : Fin 0 → Fin 2) : coeff G x y = coeff G default default := by
  rw [Subsingleton.elim x default, Subsingleton.elim y default]

theorem coeff_id_zero (x y : Fin 0 → Fin 2) :
    coeff (LinearMap.id : ((Fin 0 → Fin 2) → K) →ₗ[K] _) x y = 1 := by
  rw [coeff_id, if_pos (Subsingleton.elim x y)]

variable {n m n' m' n'' m'' : ℕ}

/-- **Naturality of the associator** for `tensLin`: re-reading the words of `(F₁ ⊗ F₂) ⊗ F₃`
along `(m + m') + m'' = m + (m' + m'')` gives `F₁ ⊗ (F₂ ⊗ F₃)`. -/
theorem tensLin_assoc (f1 : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (f2 : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K))
    (f3 : ((Fin n'' → Fin 2) → K) →ₗ[K] ((Fin m'' → Fin 2) → K)) :
    reidx (Nat.add_assoc m m' m'') ∘ₗ tensLin (tensLin f1 f2) f3 =
      tensLin f1 (tensLin f2 f3) ∘ₗ reidx (Nat.add_assoc n n' n'') := by
  refine reidx_comm _ _ _ _ fun x y => ?_
  simp only [coeff_tensLin, wl_wl_cast, wr_wl_cast, wr_cast]
  ring

theorem tensLin_unit_left (f : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) :
    reidx (Nat.zero_add m) ∘ₗ tensLin (LinearMap.id : ((Fin 0 → Fin 2) → K) →ₗ[K] _) f =
      f ∘ₗ reidx (Nat.zero_add n) := by
  refine reidx_comm _ _ _ _ fun x y => ?_
  rw [coeff_tensLin, wr_cast_zero, wr_cast_zero, coeff_id_zero, one_mul]

theorem tensLin_unit_right (f : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) :
    reidx (Nat.add_zero m) ∘ₗ tensLin f (LinearMap.id : ((Fin 0 → Fin 2) → K) →ₗ[K] _) =
      f ∘ₗ reidx (Nat.add_zero n) := by
  refine reidx_comm _ _ _ _ fun x y => ?_
  rw [coeff_tensLin, wl_cast_zero, wl_cast_zero, coeff_id_zero, mul_one]

/-- **`TPComod K p` is a monoidal category**: tensor powers of `K²` with the
`O(SU_p(2))`-comodule maps, tensored by concatenating words. The interchange law is
`tensLin_comp`; associators and unitors re-read words along `(n + n') + n'' = n + (n' + n'')`,
`0 + n = n`, `n + 0 = n`, and are natural because `tensLin` reads the blocks of a word in order
(`tensLin_assoc`, `tensLin_unit_left`, `tensLin_unit_right`); pentagon and triangle hold because
every arrow in them is an `eqToHom`. -/
noncomputable instance : MonoidalCategory (TPComod K p) :=
  MonoidalCategory.ofTensorHom
    (id_tensorHom_id := fun X Y => TPComod.hom_ext (tensLin_id X.n Y.n))
    (id_tensorHom := fun _ _ _ _ => rfl)
    (tensorHom_id := fun _ _ => rfl)
    (tensorHom_comp_tensorHom := fun f g f' g' => TPComod.hom_ext (tensLin_comp _ _ _ _))
    (associator_naturality := fun f1 f2 f3 => by
      apply TPComod.hom_ext
      rw [TPComod.associator_hom, TPComod.associator_hom, TPComod.comp_val, TPComod.comp_val,
        TPComod.eqToHom_val, TPComod.eqToHom_val]
      exact tensLin_assoc f1.1 f2.1 f3.1)
    (leftUnitor_naturality := fun f => by
      apply TPComod.hom_ext
      rw [TPComod.leftUnitor_hom, TPComod.leftUnitor_hom, TPComod.comp_val, TPComod.comp_val,
        TPComod.eqToHom_val, TPComod.eqToHom_val]
      exact tensLin_unit_left f.1)
    (rightUnitor_naturality := fun f => by
      apply TPComod.hom_ext
      rw [TPComod.rightUnitor_hom, TPComod.rightUnitor_hom, TPComod.comp_val, TPComod.comp_val,
        TPComod.eqToHom_val, TPComod.eqToHom_val]
      exact tensLin_unit_right f.1)
    (pentagon := fun W X Y Z => by
      simp only [TPComod.associator_hom]
      rw [← eqToHom_refl Z rfl, ← eqToHom_refl W rfl, TPComod.tensorHom_eqToHom,
        TPComod.tensorHom_eqToHom, eqToHom_trans, eqToHom_trans, eqToHom_trans])
    (triangle := fun X Y => by
      simp only [TPComod.associator_hom, TPComod.leftUnitor_hom, TPComod.rightUnitor_hom]
      rw [← eqToHom_refl Y rfl, ← eqToHom_refl X rfl, TPComod.tensorHom_eqToHom,
        TPComod.tensorHom_eqToHom, eqToHom_trans])

end TPMon

/-! ## `ρ` of a juxtaposition: `ρ(d ⊗ d') = ρ(d) ⊗ ρ(d')` -/

section RhoTens

variable {K : Type u} [CommRing K]

theorem wordAt_wl {a b : ℕ} (x : Fin (a + b) → Fin 2) {k : ℕ} (hk : k < a) :
    wordAt x k = wordAt (wl x) k := by
  unfold wordAt wl
  rw [dif_pos (by omega), dif_pos hk]
  rfl

theorem wordAt_wr {a b : ℕ} (x : Fin (a + b) → Fin 2) (k : ℕ) :
    wordAt x (a + k) = wordAt (wr x) k := by
  unfold wordAt wr
  by_cases hk : k < b
  · rw [dif_pos (by omega), dif_pos hk]; rfl
  · rw [dif_neg (by omega), dif_neg hk]

variable {n m n' m' : ℕ}

/-- The labels of the left factor of `d ⊗ d'` are read from the first letters of the words. -/
theorem lab_tsh (x : Fin (m + m') → Fin 2) (y : Fin (n + n') → Fin 2) {r : ℕ} (hr : r < n + m) :
    lab x y (tsh n (n' + m') r) = lab (wl x) (wl y) r := by
  unfold lab tsh
  by_cases h : r < n
  · simp only [h, if_true, show r < n + n' by omega]
    exact wordAt_wl y h
  · simp only [h, if_false, show ¬ r + (n' + m') < n + n' by omega]
    rw [show n + n' + (m + m') - 1 - (r + (n' + m')) = n + m - 1 - r by omega]
    exact wordAt_wl x (by omega)

/-- The labels of the right factor of `d ⊗ d'` are read from the last letters of the words. -/
theorem lab_blk (x : Fin (m + m') → Fin 2) (y : Fin (n + n') → Fin 2) {r : ℕ} (hr : r < n' + m') :
    lab x y (n + r) = lab (wr x) (wr y) r := by
  unfold lab
  by_cases h : r < n'
  · simp only [h, if_true, show n + r < n + n' by omega]
    exact wordAt_wr y r
  · simp only [h, if_false, show ¬ n + r < n + n' by omega]
    rw [show n + n' + (m + m') - 1 - (n + r) = m + (n' + m' - 1 - r) by omega]
    exact wordAt_wr x _

/-- Reindex a product over the boundary positions of `d ⊗ d'`: the positions of `d` (moved by
`tsh` past the block) and the block of positions of `d'`. -/
theorem prod_range_tsh {M : Type*} [CommMonoid M] (n N K : ℕ) (hn : n ≤ N) (f : ℕ → M) :
    ∏ p ∈ Finset.range (N + K), f p =
      (∏ r ∈ Finset.range N, f (tsh n K r)) * ∏ r ∈ Finset.range K, f (n + r) := by
  obtain ⟨t, rfl⟩ : ∃ t, N = n + t := ⟨N - n, by omega⟩
  rw [show n + t + K = n + (K + t) by omega, Finset.prod_range_add, Finset.prod_range_add,
    Finset.prod_range_add]
  have h1 : ∏ r ∈ Finset.range n, f (tsh n K r) = ∏ r ∈ Finset.range n, f r :=
    Finset.prod_congr rfl fun r hr => by
      rw [show tsh n K r = r by simp [tsh, Finset.mem_range.mp hr]]
  have h2 : ∏ j ∈ Finset.range t, f (tsh n K (n + j)) = ∏ j ∈ Finset.range t, f (n + (K + j)) :=
    Finset.prod_congr rfl fun j _ => by
      rw [show tsh n K (n + j) = n + (K + j) by simp [tsh]; omega]
  rw [h1, h2]
  ac_rfl

/-- **ρ of a juxtaposition is the tensor product of the ρ's**, on words: the weight of
`d ⊗ d'` at `(x, y)` is the weight of `d` on the first letters times the weight of `d'` on the
last letters. The arcs of `d ⊗ d'` are the arcs of `d` (positions moved by `tsh`) and those of
`d'` (positions in the block), and the labels of each come from the matching halves of the
words (`lab_tsh`, `lab_blk`). -/
theorem rho_tensD (q : K) (d : TLDiagram n m) (d' : TLDiagram n' m') (x : Fin (m + m') → Fin 2)
    (y : Fin (n + n') → Fin 2) :
    rho q (tensD d d') x y = rho q d (wl x) (wl y) * rho q d' (wr x) (wr y) := by
  rw [rho_eq_Wt, rho_eq_Wt, rho_eq_Wt,
    Wt_congr q (π' := tensPi n (n' + m') (partner d.w) (partner d'.w))
      (fun p hp => partner_tensD d d' hp)]
  unfold Wt
  rw [show n + n' + (m + m') = (n + m) + (n' + m') by omega,
    prod_range_tsh n (n + m) (n' + m') (by omega)]
  congr 1
  · refine Finset.prod_congr rfl fun r hr => ?_
    have hr' := Finset.mem_range.mp hr
    obtain ⟨-, -, hlt⟩ := pinv d (p := r) hr'
    rw [tensPi_tsh]
    simp only [tsh_lt_tsh]
    split_ifs with hrr
    · unfold arcW
      rw [lab_tsh x y hr', lab_tsh x y hlt]
      have e1 : tsh n (n' + m') (partner d.w r) < n + n' ↔ partner d.w r < n := by
        unfold tsh; split_ifs <;> omega
      have e2 : n + n' ≤ tsh n (n' + m') r ↔ n ≤ r := by unfold tsh; split_ifs <;> omega
      simp only [e1, e2]
    · rfl
  · refine Finset.prod_congr rfl fun r hr => ?_
    have hr' := Finset.mem_range.mp hr
    obtain ⟨-, -, hlt⟩ := pinv d' (p := r) hr'
    rw [tensPi_blk n (n' + m') _ _ hr']
    simp only [Nat.add_lt_add_iff_left]
    split_ifs with hrr
    · unfold arcW
      rw [lab_blk x y hr', lab_blk x y hlt]
      simp only [Nat.add_lt_add_iff_left, Nat.add_le_add_iff_left]
    · rfl

theorem rhoL_tensD (q : K) (d : TLDiagram n m) (d' : TLDiagram n' m') :
    rhoL q (tensD d d') = tensLin (rhoL q d) (rhoL q d') :=
  ext_coeff fun x y => by rw [coeff_rhoL, coeff_tensLin, coeff_rhoL, coeff_rhoL, rho_tensD]

/-- **`ρ` is monoidal on morphisms**: `ρ(f ⊗ g) = ρ(f) ⊗ ρ(g)`, by bilinearity from
`rhoL_tensD`. This generalises `rhoM_addStrand` (`g` the identity of one strand). -/
theorem rhoM_tensL (q : K) {δ : K} (f : obj δ n ⟶ obj δ m) (g : obj δ n' ⟶ obj δ m') :
    rhoM q (tensL δ f g) = tensLin (rhoM q f) (rhoM q g) := by
  rw [tensL_apply, rhoM_sum]
  simp only [rhoM_smul, rhoM_sum, rhoM_dg, rhoL_tensD]
  refine ext_coeff fun x y => ?_
  simp only [coeff_sum, coeff_smul, coeff_tensLin, coeff_rhoL, Finset.mul_sum]
  erw [coeff_rhoM, coeff_rhoM]
  rw [Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun d' _ => ?_
  ring

end RhoTens

/-! ## `ρ : TLCat K δ ⥤ TPComod K p` is a strict monoidal functor -/

section RhoMonoidal

variable {K : Type u} [CommRing K] {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
  {p : Kˣ} (hp : (p : K) = Ring.inverse q)

@[simp] theorem rhoC_map_tensorHom {X Y X' Y' : TLCat K δ} (f : X ⟶ Y) (g : X' ⟶ Y') :
    (rhoC hq hδ hp).map (f ⊗ₘ g) = (rhoC hq hδ hp).map f ⊗ₘ (rhoC hq hδ hp).map g :=
  TPComod.hom_ext (rhoM_tensL q f g)

@[simp] theorem rhoC_map_whiskerLeft (X : TLCat K δ) {Y Y' : TLCat K δ} (g : Y ⟶ Y') :
    (rhoC hq hδ hp).map (X ◁ g) = (rhoC hq hδ hp).obj X ◁ (rhoC hq hδ hp).map g := by
  rw [← id_tensorHom, rhoC_map_tensorHom, CategoryTheory.Functor.map_id, id_tensorHom]

@[simp] theorem rhoC_map_whiskerRight {X X' : TLCat K δ} (f : X ⟶ X') (Y : TLCat K δ) :
    (rhoC hq hδ hp).map (f ▷ Y) = (rhoC hq hδ hp).map f ▷ (rhoC hq hδ hp).obj Y := by
  rw [← tensorHom_id, rhoC_map_tensorHom, CategoryTheory.Functor.map_id, tensorHom_id]

@[simp] theorem rhoC_map_associator_hom (X Y Z : TLCat K δ) :
    (rhoC hq hδ hp).map (α_ X Y Z).hom =
      (α_ ((rhoC hq hδ hp).obj X) ((rhoC hq hδ hp).obj Y) ((rhoC hq hδ hp).obj Z)).hom := by
  rw [TPComod.associator_hom]
  exact eqToHom_map (rhoC hq hδ hp) (congrArg (obj δ) (Nat.add_assoc X.n Y.n Z.n))

@[simp] theorem rhoC_map_associator_inv (X Y Z : TLCat K δ) :
    (rhoC hq hδ hp).map (α_ X Y Z).inv =
      (α_ ((rhoC hq hδ hp).obj X) ((rhoC hq hδ hp).obj Y) ((rhoC hq hδ hp).obj Z)).inv := by
  rw [← cancel_mono ((rhoC hq hδ hp).map (α_ X Y Z).hom), ← Functor.map_comp,
    Iso.inv_hom_id, CategoryTheory.Functor.map_id, rhoC_map_associator_hom, Iso.inv_hom_id]

@[simp] theorem rhoC_map_leftUnitor_hom (X : TLCat K δ) :
    (rhoC hq hδ hp).map (λ_ X).hom = (λ_ ((rhoC hq hδ hp).obj X)).hom := by
  rw [TPComod.leftUnitor_hom]
  exact eqToHom_map (rhoC hq hδ hp) (congrArg (obj δ) (Nat.zero_add X.n))

@[simp] theorem rhoC_map_rightUnitor_hom (X : TLCat K δ) :
    (rhoC hq hδ hp).map (ρ_ X).hom = (ρ_ ((rhoC hq hδ hp).obj X)).hom := by
  rw [TPComod.rightUnitor_hom]
  exact eqToHom_map (rhoC hq hδ hp) (congrArg (obj δ) (Nat.add_zero X.n))

@[simp] theorem rhoC_map_leftUnitor_inv (X : TLCat K δ) :
    (rhoC hq hδ hp).map (λ_ X).inv = (λ_ ((rhoC hq hδ hp).obj X)).inv := by
  rw [← cancel_mono ((rhoC hq hδ hp).map (λ_ X).hom), ← Functor.map_comp,
    Iso.inv_hom_id, CategoryTheory.Functor.map_id, rhoC_map_leftUnitor_hom, Iso.inv_hom_id]

@[simp] theorem rhoC_map_rightUnitor_inv (X : TLCat K δ) :
    (rhoC hq hδ hp).map (ρ_ X).inv = (ρ_ ((rhoC hq hδ hp).obj X)).inv := by
  rw [← cancel_mono ((rhoC hq hδ hp).map (ρ_ X).hom), ← Functor.map_comp,
    Iso.inv_hom_id, CategoryTheory.Functor.map_id, rhoC_map_rightUnitor_hom, Iso.inv_hom_id]

/-- **`ρ` is a strict monoidal functor** `TLCat K δ ⥤ TPComod K p`: it is the identity on strand
counts, so `ρ(X ⊗ Y) = ρ(X) ⊗ ρ(Y)` and `ρ(𝟙) = 𝟙` on the nose, and the tensorator and unit
are identities. It is monoidal on morphisms by `rhoM_tensL` and sends the associator and unitors
(re-readings of strand counts) to those of `TPComod`. -/
noncomputable def rhoCCore : (rhoC hq hδ hp).CoreMonoidal where
  εIso := Iso.refl _
  μIso _ _ := Iso.refl _
  μIso_hom_natural_left f X' := by
    simp only [Iso.refl_hom, Category.comp_id, Category.id_comp, rhoC_map_whiskerRight]
  μIso_hom_natural_right X' f := by
    simp only [Iso.refl_hom, Category.comp_id, Category.id_comp, rhoC_map_whiskerLeft]
  associativity X Y Z := by
    simp only [Iso.refl_hom, rhoC_map_associator_hom, MonoidalCategory.id_whiskerRight,
      MonoidalCategory.whiskerLeft_id, Category.id_comp, Category.comp_id]
  left_unitality X := by
    simp only [Iso.refl_hom, rhoC_map_leftUnitor_hom, MonoidalCategory.id_whiskerRight,
      Category.id_comp]
  right_unitality X := by
    simp only [Iso.refl_hom, rhoC_map_rightUnitor_hom, MonoidalCategory.whiskerLeft_id,
      Category.id_comp]

noncomputable instance : (rhoC hq hδ hp).Monoidal := (rhoCCore hq hδ hp).toMonoidal

end RhoMonoidal

/-! ## The induced functor on Karoubi envelopes is monoidal -/

section KaroubiRho

open QOU.HeckeTemperleyLieb.KaroubiBraided

@[reassoc (attr := simp)]
theorem map_p_p {C D : Type*} [Category C] [Category D] (F : C ⥤ D) (X : Karoubi C) :
    F.map X.p ≫ F.map X.p = F.map X.p := by
  rw [← F.map_comp, X.idem]

@[reassoc (attr := simp)]
theorem map_f_p {C D : Type*} [Category C] [Category D] (F : C ⥤ D) {X Y : Karoubi C}
    (f : X ⟶ Y) : F.map f.f ≫ F.map Y.p = F.map f.f := by
  rw [← F.map_comp, Karoubi.comp_p]

@[reassoc (attr := simp)]
theorem map_p_f {C D : Type*} [Category C] [Category D] (F : C ⥤ D) {X Y : Karoubi C}
    (f : X ⟶ Y) : F.map X.p ≫ F.map f.f = F.map f.f := by
  rw [← F.map_comp, Karoubi.p_comp]

variable {K : Type u} [CommRing K] {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
  {p : Kˣ} (hp : (p : K) = Ring.inverse q)

/-- **`ρ` on Karoubi envelopes is monoidal.** `karoubiMap ρ` sends `(X, e) ⊗ (Y, f)` to
`(ρX ⊗ ρY, ρ(e ⊗ f))` and `ρ(X, e) ⊗ ρ(Y, f)` to `(ρX ⊗ ρY, ρe ⊗ ρf)`; these agree because `ρ`
is strict monoidal (`rhoC_map_tensorHom`), so the tensorator is the idempotent `ρ(e ⊗ f)` itself,
which is the identity of the summand. The coherence conditions reduce, after absorbing repeated
idempotents (`map_p_p`), to the naturality of the associator and unitors of `TPComod`. -/
noncomputable def karoubiRhoCore : (karoubiMap (rhoC hq hδ hp)).CoreMonoidal where
  εIso :=
    { hom := ⟨𝟙 _, by simp <;> rfl⟩
      inv := ⟨𝟙 _, by simp <;> rfl⟩
      hom_inv_id := by apply Karoubi.hom_ext; simp <;> rfl
      inv_hom_id := by apply Karoubi.hom_ext; simp <;> rfl }
  μIso P Q :=
    { hom := ⟨(rhoC hq hδ hp).map (P.p ⊗ₘ Q.p), by simp <;> rfl⟩
      inv := ⟨(rhoC hq hδ hp).map (P.p ⊗ₘ Q.p), by simp <;> rfl⟩
      hom_inv_id := by apply Karoubi.hom_ext; simp <;> rfl
      inv_hom_id := by apply Karoubi.hom_ext; simp <;> rfl }
  μIso_hom_natural_left f X' := by apply Karoubi.hom_ext; simp <;> rfl
  μIso_hom_natural_right X' f := by apply Karoubi.hom_ext; simp <;> rfl
  associativity P Q R := by
    apply Karoubi.hom_ext
    simp only [Karoubi.comp_f, karoubiMap_map_f, whiskerRight_f, whiskerLeft_f, associator_hom_f,
      karoubiMap_obj_p, karoubiMap_obj_X, tensor_p, tensor_X, Functor.map_comp, rhoC_map_tensorHom,
      rhoC_map_associator_hom]
    simp only [Category.assoc, tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom, map_p_p]
    rw [associator_naturality_assoc]
    simp only [tensorHom_comp_tensorHom, map_p_p]
    rfl
  left_unitality P := by
    apply Karoubi.hom_ext
    simp only [Karoubi.comp_f, karoubiMap_map_f, whiskerRight_f, leftUnitor_hom_f,
      karoubiMap_obj_p, karoubiMap_obj_X, tensor_X, Functor.map_comp, rhoC_map_tensorHom,
      rhoC_map_leftUnitor_hom]
    simp only [unit_p, CategoryTheory.Functor.map_id, unit_X, id_tensorHom]
    erw [← MonoidalCategory.whiskerLeft_comp_assoc, map_p_p, leftUnitor_naturality_assoc, map_p_p]
  right_unitality P := by
    apply Karoubi.hom_ext
    simp only [Karoubi.comp_f, karoubiMap_map_f, whiskerLeft_f, rightUnitor_hom_f,
      karoubiMap_obj_p, karoubiMap_obj_X, tensor_X, Functor.map_comp, rhoC_map_tensorHom,
      rhoC_map_rightUnitor_hom]
    simp only [unit_p, CategoryTheory.Functor.map_id, unit_X, tensorHom_id]
    erw [← MonoidalCategory.comp_whiskerRight_assoc, map_p_p, rightUnitor_naturality_assoc,
      map_p_p]

/-- `karoubiMap ρ` is monoidal, with tensorator `ρ(e ⊗ f)` on `(X, e) ⊗ (Y, f)`. -/
noncomputable instance : (karoubiMap (rhoC hq hδ hp)).Monoidal :=
  (karoubiRhoCore hq hδ hp).toMonoidal

end KaroubiRho

end QOU.HeckeTemperleyLieb.TLRectFibre
