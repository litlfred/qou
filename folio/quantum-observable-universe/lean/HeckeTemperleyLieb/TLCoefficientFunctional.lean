import HeckeTemperleyLieb.TLThroughStrands

/-!
# Functionals on the coefficients of Temperley–Lieb morphisms

Let `ι : R → S` be a homomorphism of commutative rings, and `l : S → R` an `R`-linear map. Applied to the coefficients of the
diagrams, `l` takes a morphism over `S` to one over `R`. It commutes with composition with morphisms over `R`
(`red_ext_comp`, `red_comp_ext`), and it keeps the morphisms through few strands (`red_mem_thr`).

So a natural family of endomorphisms over `S` gives a natural family over `R`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open CategoryTheory RTL RTL.Assoc

universe u

variable {R S : Type u} [CommRing R] [CommRing S] (ι : R →+* S) {δ : R}

/-- A morphism over `R`, seen over `S`. -/
def ext {n m : ℕ} (f : obj δ n ⟶ obj δ m) : obj (ι δ) n ⟶ obj (ι δ) m := fun d => ι (f d)

/-- The functional `l` on the coefficients. -/
def red (l : S →+ R) {n m : ℕ} (f : obj (ι δ) n ⟶ obj (ι δ) m) : obj δ n ⟶ obj δ m := fun d => l (f d)

theorem coef_map {n m k : ℕ} (a : TLDiagram n m) (b : TLDiagram m k) (e : TLDiagram n k) :
    coef (ι δ) a b e = ι (coef δ a b e) := by
  unfold coef
  rcases a.comp b with _ | ⟨e', L⟩
  · exact (map_zero ι).symm
  · dsimp only
    split_ifs
    · rw [map_pow]
    · exact (map_zero ι).symm

theorem ext_dg {n m : ℕ} (d : TLDiagram n m) : ext ι (dg (δ := δ) d) = dg d := by
  funext e
  change ι (if e = d then 1 else 0) = if e = d then 1 else 0
  split_ifs
  · exact map_one ι
  · exact map_zero ι

variable {ι} {l : S →+ R} (hl : ∀ r s, l (ι r * s) = r * l s)

theorem red_add {n m : ℕ} (f g : obj (ι δ) n ⟶ obj (ι δ) m) : red ι l (f + g) = red ι l f + red ι l g :=
  funext fun d => map_add l (f d) (g d)

theorem red_sub {n m : ℕ} (f g : obj (ι δ) n ⟶ obj (ι δ) m) : red ι l (f - g) = red ι l f - red ι l g :=
  funext fun d => map_sub l (f d) (g d)

include hl

theorem red_ext_comp {n m k : ℕ} (f : obj δ n ⟶ obj δ m) (g : obj (ι δ) m ⟶ obj (ι δ) k) :
    red ι l (ext ι f ≫ g) = f ≫ red ι l g := by
  funext e
  change l (∑ a, ∑ b, ι (f a) * g b * coef (ι δ) a b e) = ∑ a, ∑ b, f a * l (g b) * coef δ a b e
  rw [map_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [coef_map, show ι (f a) * g b * ι (coef δ a b e) = ι (f a * coef δ a b e) * g b by rw [map_mul]; ring, hl]
  ring

theorem red_comp_ext {n m k : ℕ} (g : obj (ι δ) n ⟶ obj (ι δ) m) (f : obj δ m ⟶ obj δ k) :
    red ι l (g ≫ ext ι f) = red ι l g ≫ f := by
  funext e
  change l (∑ a, ∑ b, g a * ι (f b) * coef (ι δ) a b e) = ∑ a, ∑ b, l (g a) * f b * coef δ a b e
  rw [map_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [coef_map, show g a * ι (f b) * ι (coef δ a b e) = ι (f b * coef δ a b e) * g a by rw [map_mul]; ring, hl]
  ring

omit hl in
theorem red_smul_id (c : S) (n : ℕ) : red ι l (c • 𝟙 (obj (ι δ) n)) = l c • 𝟙 (obj δ n) := by
  funext d
  change l (c * (if d = TLDiagram.id n then 1 else 0)) = l c * (if d = TLDiagram.id n then 1 else 0)
  split_ifs
  · rw [mul_one, mul_one]
  · rw [mul_zero, mul_zero, map_zero]

/-- The functional keeps the morphisms through few strands. -/
theorem red_mem_thr {u n m : ℕ} {x : obj (ι δ) n ⟶ obj (ι δ) m} (hx : x ∈ thr u (obj (ι δ) n) (obj (ι δ) m)) :
    red ι l x ∈ thr u (obj δ n) (obj δ m) := by
  have key : ∀ (c : S) {s : ℕ}, s < u → ∀ (f : obj (ι δ) n ⟶ obj (ι δ) s) (g : obj (ι δ) s ⟶ obj (ι δ) m),
      red ι l (c • (f ≫ g)) ∈ thr u (obj δ n) (obj δ m) := by
    intro c s hs f g
    have h1 : c • (f ≫ g) = ∑ d, ext ι (dg (δ := δ) d) ≫ ((c * f d) • g) := by
      conv_lhs => rw [eq_sum_dg (ι δ) f]
      rw [Preadditive.sum_comp, Finset.smul_sum]
      refine Finset.sum_congr rfl fun d _ => ?_
      rw [ext_dg, Linear.smul_comp, Linear.comp_smul, smul_smul]
    have h2 : red ι l (∑ d, ext ι (dg (δ := δ) d) ≫ ((c * f d) • g)) =
        ∑ d, red ι l (ext ι (dg (δ := δ) d) ≫ ((c * f d) • g)) :=
      map_sum (AddMonoidHom.mk' (red ι l) red_add) _ _
    rw [h1, h2]
    exact Submodule.sum_mem _ fun d _ => by
      rw [red_ext_comp hl]
      exact mem_thr hs _ _
  suffices ∀ c : S, red ι l (c • x) ∈ thr u (obj δ n) (obj δ m) by simpa only [one_smul] using this 1
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨s, hs, f, g, rfl⟩ := h; exact fun c => key c hs f g
  | zero =>
    intro c
    rw [smul_zero]
    have : red ι l (0 : obj (ι δ) n ⟶ obj (ι δ) m) = 0 := funext fun _ => map_zero l
    rw [this]; exact zero_mem _
  | add x y _ _ h1 h2 => intro c; rw [smul_add, red_add]; exact add_mem (h1 c) (h2 c)
  | smul r x _ h => intro c; rw [smul_smul]; exact h _

end QOU.HeckeTemperleyLieb.TLRect
