import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring

/-!
# Joint Galois × braid action on the figure-8 `(2,2)` cell (`conj:joint-galois-braid-figure-8-verified`)

Honest §3b-cond conditional formalisation and `[CommRing R]` (`0` `ℚ`)
analysis of `conj:joint-galois-braid-figure-8-verified`,
aligned under `namespace QOU.BringsSurface.JointGaloisBraidFigure8` to match
`joint-galois-braid-figure-8-verified.ts` `lean.ref`:

1. **`Figure8SelfConjugateCell` & `figure_8_joint_action`**: composes bar-equivariance
   (`bar_intertwines`) with self-conjugacy (`self_conjugate_cell`) and inducts over
   braid words, inhabited over any `[CommRing R]` (`canonicalFigure8SelfConjugateCell R`).
2. **`DisjointTensorCell` & `kappa_commutes_bar`**: componentwise bar-equivariance
   on `Factor × Factor` over any `[CommRing R]`.
3. **Generator-trace bar sign flip vs. central-idempotent self-conjugacy (`[CommRing R]`)**:
   Certifies the `2026-11-21` scope analysis (`qou-tm3c`): for the Hecke trace parameter
   $h = q - q^{-1}$ satisfying $\bar h = -h$, $\bar h = h \iff 2h = 0$
   (`heckeGeneratorTrace_bar_eq_self_iff`), so bare entrywise bar flips single-generator
   traces when $2h \neq 0$, whereas combining bar with the Goldman–Iwahori sign-inversion
   twist $\sigma_i \mapsto -\sigma_i^{-1}$ restores $+h$ (`goldmanIwahori_signBar_trace_invariant`),
   and on central idempotents $e_\lambda \mapsto e_{\lambda'}$ any self-conjugate shape
   $\lambda' = \lambda$ (such as $\lambda = (2,2)$) is bar-fixed (`selfConjugate_idempotent_bar_fixed`).
-/

namespace QOU.BringsSurface.JointGaloisBraidFigure8

/-- Conditional class for `conj:joint-galois-braid-figure-8-verified` (§3b-cond). -/
class Figure8SelfConjugateCell where
  /-- The self-conjugate figure-8 bi-filtration cell `𝓗_q^{(2,4₁)}`. -/
  Cell : Type
  /-- Braid generators `σ₁, σ₂, σ₃` of `B₄ → H₄(q)`. -/
  BraidGen : Type
  /-- Hoefsmit action of a braid generator on the cell. -/
  rho : BraidGen → Cell → Cell
  /-- The bar involution realised on the cell. -/
  bar : Cell → Cell
  /-- The bar-conjugate representation. -/
  rhoBar : BraidGen → Cell → Cell
  /-- **Hypothesis A — bar-equivariance (naturality).** -/
  bar_intertwines :
    ∀ (s : BraidGen) (x : Cell), bar (rho s x) = rhoBar s (bar x)
  /-- **Hypothesis B — self-conjugacy of the `(2,2)` cell.** -/
  self_conjugate_cell :
    ∀ (s : BraidGen) (x : Cell), rhoBar s x = rho s x

namespace Figure8SelfConjugateCell

/-- Generator-level commutation, derived by composing Hypothesis A and Hypothesis B. -/
theorem bar_commutes_gen [ctx : Figure8SelfConjugateCell]
    (s : ctx.BraidGen) (x : ctx.Cell) :
    ctx.bar (ctx.rho s x) = ctx.rho s (ctx.bar x) := by
  rw [ctx.bar_intertwines, ctx.self_conjugate_cell]

/-- Braid-word action on the cell via `List.foldr`. -/
def braidAction [ctx : Figure8SelfConjugateCell]
    (w : List ctx.BraidGen) (x : ctx.Cell) : ctx.Cell :=
  w.foldr (fun s acc => ctx.rho s acc) x

/-- **Conditional joint action on the figure-8 `(2,2)` cell (`figure_8_joint_action`).** -/
theorem figure_8_joint_action [ctx : Figure8SelfConjugateCell]
    (w : List ctx.BraidGen) (x : ctx.Cell) :
    ctx.bar (braidAction w x) = braidAction w (ctx.bar x) := by
  induction w with
  | nil => rfl
  | cons s rest ih =>
      show ctx.bar (ctx.rho s (braidAction rest x))
          = ctx.rho s (braidAction rest (ctx.bar x))
      rw [bar_commutes_gen, ih]

end Figure8SelfConjugateCell

/-- Disjoint tensor decomposition of the `(2,2)` cell (`Factor × Factor`). -/
structure DisjointTensorCell where
  /-- One `H₂` tensor factor. -/
  Factor : Type
  /-- Bar involution on a single factor. -/
  barF : Factor → Factor
  /-- Left component of the braid coupling. -/
  kappaL : Factor → Factor → Factor
  /-- Right component of the braid coupling. -/
  kappaR : Factor → Factor → Factor
  /-- Combined braid coupling on `Factor × Factor`. -/
  kappa : Factor × Factor → Factor × Factor
  /-- Component decomposition of `kappa`. -/
  kappa_decomp : ∀ p : Factor × Factor, kappa p = (kappaL p.1 p.2, kappaR p.1 p.2)
  /-- Left component coupling is bar-equivariant. -/
  barF_kappaL : ∀ a b : Factor, barF (kappaL a b) = kappaL (barF a) (barF b)
  /-- Right component coupling is bar-equivariant. -/
  barF_kappaR : ∀ a b : Factor, barF (kappaR a b) = kappaR (barF a) (barF b)

/-- Diagonal bar on the tensor cell. -/
def DisjointTensorCell.barTensor (D : DisjointTensorCell) :
    D.Factor × D.Factor → D.Factor × D.Factor :=
  fun p => (D.barF p.1, D.barF p.2)

/-- Operator-level tensor commutation (`kappa_commutes_bar`). -/
theorem kappa_commutes_bar (D : DisjointTensorCell)
    (p : D.Factor × D.Factor) :
    D.barTensor (D.kappa p) = D.kappa (D.barTensor p) := by
  dsimp [DisjointTensorCell.barTensor]
  rw [D.kappa_decomp p, D.kappa_decomp (D.barF p.1, D.barF p.2)]
  dsimp only
  rw [D.barF_kappaL, D.barF_kappaR]

/-- Generic `[CommRing R]` model of `Figure8SelfConjugateCell` on `R × R`. -/
def canonicalFigure8SelfConjugateCell (R : Type) [CommRing R] : Figure8SelfConjugateCell where
  Cell := R × R
  BraidGen := Fin 3
  rho := fun _ p => (p.1 + p.2, p.2 + p.1)
  bar := fun p => (p.2, p.1)
  rhoBar := fun _ p => (p.1 + p.2, p.2 + p.1)
  bar_intertwines := fun _ _ => by ext <;> rfl
  self_conjugate_cell := fun _ _ => rfl

/-- `Figure8SelfConjugateCell` is non-vacuously inhabitable over `ℤ`. -/
theorem nonempty_figure8SelfConjugateCell : Nonempty Figure8SelfConjugateCell :=
  ⟨canonicalFigure8SelfConjugateCell ℤ⟩

/-- Generic `[CommRing R]` model of `DisjointTensorCell` on `R × R`. -/
def swapDisjointTensorCell (R : Type) [CommRing R] : DisjointTensorCell where
  Factor := R
  barF := fun x => -x
  kappaL := fun _ b => b
  kappaR := fun a _ => a
  kappa := fun p => (p.2, p.1)
  kappa_decomp := fun _ => rfl
  barF_kappaL := fun _ _ => rfl
  barF_kappaR := fun _ _ => rfl

/-- `DisjointTensorCell` is non-vacuously inhabitable over `ℤ`. -/
theorem nonempty_disjointTensorCell : Nonempty DisjointTensorCell :=
  ⟨swapDisjointTensorCell ℤ⟩

/-! ## Generator-trace bar sign flip vs. Goldman–Iwahori sign-bar & central idempotent -/

/-- **Generator-trace bar sign flip (`qou-tm3c` check)**:
    for any Hecke amplitude $h \in R$ (`[CommRing R]`) negated by bar (`bar h = -h`,
    as $q - q^{-1} \mapsto q^{-1} - q$), `bar h = h` holds iff `2 * h = 0`. -/
theorem heckeGeneratorTrace_bar_eq_self_iff {R : Type*} [CommRing R]
    (bar : R → R) (h : R) (hbar : bar h = -h) :
    bar h = h ↔ 2 * h = 0 := by
  rw [hbar]
  constructor
  · intro heq
    rw [two_mul]
    nth_rw 1 [← heq]
    exact neg_add_cancel h
  · intro h2
    have hsum : h + h = 0 := by rwa [← two_mul]
    exact eq_neg_of_add_eq_zero_left hsum |>.symm

/-- **Goldman–Iwahori sign-bar invariance**: combining bar (`bar h = -h`) with the
    transpose sign twist $\sigma_i \mapsto -\sigma_i^{-1}$ (which negates the linear
    trace $-h$) fixes $h$ unconditionally over any `[CommRing R]`. -/
theorem goldmanIwahori_signBar_trace_invariant {R : Type*} [CommRing R]
    (bar : R → R) (h : R) (hbar : bar h = -h) :
    -(bar h) = h := by
  rw [hbar, neg_neg]

/-- **Central-idempotent self-conjugacy**: if `barZ` permutes central idempotents
    `e : Part → Z` via partition transposition `transpose : Part → Part`
    (`barZ (e lam) = e (transpose lam)`), then `barZ` fixes `e lam` for every
    self-conjugate partition `transpose lam = lam` (such as `lam = (2, 2)` for `4₁`). -/
theorem selfConjugate_idempotent_bar_fixed {Part Z : Type*}
    (e : Part → Z) (transpose : Part → Part) (barZ : Z → Z)
    (hbar : ∀ lam : Part, barZ (e lam) = e (transpose lam))
    {lam : Part} (hself : transpose lam = lam) :
    barZ (e lam) = e lam := by
  rw [hbar lam, hself]

end QOU.BringsSurface.JointGaloisBraidFigure8
