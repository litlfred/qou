# Preregistration: a γ⁰ grading for the N43 vector well (2026-12-13)

Thread "Find a γ0 grading for the N43 vector well" (attack C3 of the structural-gaps synthesis,
PR 14200). Written and pushed before any probe or Lean is run. Scope (a) unless stated. No measured
value enters any statement; Serot–Walecka (nucl-th/9701058) is a sign template only.

## Literature (read before writing this)
* Dąbrowski–Sitarz, math/0209048 (read §4–5): the spinor space of the Podleś sphere is two copies of
  `H_{1/2} = V_{1/2} ⊕ V_{3/2} ⊕ …`, the grading is `γ = diag(1, −1)`, `[π(a), γ] = 0` for every
  `a ∈ A(S²_q)`, and an equivariant `D` with `Dγ = −γD` is forced to be `D|l,m⟩± = d_l |l,m⟩∓`.
* Corpus: `𝒟 = q⁻¹D + ℏ_q mΓ` on `S = F1 ⊕ F(−1)`, with the Reeb derivation acting as `Γ`
  (audit 2026-12-07-spinor-module-categorical-dirac, S2 and S4, derived).
* Ginocchio, nucl-th/9710019 (via PR 14181): for `H = α·p + β(m+S) + V` the upper component's
  spin-orbit depends on the well only through `V − S`.
* Super-linear algebra: on a ℤ/2-graded object the categorical trace in the super (Koszul-signed)
  braided category is the supertrace `str(W) = tr(ΓW)`; the ordinary trace is the trace after
  forgetting the grading (standard, e.g. Deligne, *Catégories tensorielles*).

## Braided-monoidal setting
`C` = Rep U_q(su(2)) (generic q), ribbon. Spinor object per spin `l`: `S_l = V_l ⊗ (𝟙 ⊕ 𝟙)`, the
second factor the chirality multiplicity space, `Γ = id ⊕ (−id)`. Spin rotations act as `X ⊗ 1`.

## Claims (each is stated before it is tested)
* **G1 (existence).** `Γ` commutes with the image of `U_q(su(2))` on `S_l` and is not in the span of
  that image (`l = 1/2, 1, 3/2`, exact, symbolic `q`). The commutant has dimension 4 (= `M₂`).
* **G2 (uniqueness).** In the multiplicity algebra `M₂(R)`, an involution that is even (commutes
  with `Γ`) and anticommutes with an odd `D` whose off-diagonal entries are nonzerodivisors is `±Γ`.
  So the γ⁰ grading is unique up to sign, and it is the corpus chirality `Γ`.
* **G3 (channel split).** Every even element of `M₂(R)` (2 invertible) is uniquely `W = V·1 + S·Γ`
  with `V = ½ tr W` (vector channel) and `S = ½ str W` (scalar channel). Its value on the `Γ = −1`
  summand is `V − S = wellLS S V` (the PR 14181 quantity).
* **G4 (corpus channel).** The corpus Reeb lift `mΓ`, and any radial profile `MΓ` with `M`
  multiplication by a function (which acts as `M ⊗ 1`), has vector part 0: the corpus potential is
  pure scalar channel.
* **G5 (balance as a projector).** `S = −V` iff `W` vanishes on the `Γ = +1` summand, i.e.
  `W = 2V·P₋`. At fixed trace, the balanced well's lower value is twice the vector-only one, and the
  2 is the rank ratio `rk S_l / rk S_l^− = 2` (equal quantum dimensions `[2l+1]`), not `[2]_q`.

## Predictions and what would count as failure
* Expected: G1–G5 hold. Then the γ⁰ grading EXISTS and is `Γ`, but the corpus couples its potential
  only through `Γ`, so the vector half is absent because no identity-coupled potential is built,
  not because a grading is missing. N43 stays counted; the reduction becomes "the well's weight on
  the identity versus Γ".
* G1 fails (commutant of dimension 2, or `Γ` in the span): the grading does not exist; scope-(a)
  negative for C3.
* G4 fails (corpus Reeb lift has a nonzero trace part): the corpus does carry a vector channel and
  the balance becomes computable; that would be a positive for N43.
