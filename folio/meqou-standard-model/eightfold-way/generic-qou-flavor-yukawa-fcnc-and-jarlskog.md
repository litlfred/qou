Let $R$ be a :refterm[commutative ring]{#commutative-ring} and let $\iota$ be a finite type with decidable equality. Enter as counting definitions for $N_g, N_H \in \mathbb{N}$ the :refterm[quark]{#quark} parameter formula $\mathrm{quarkFlavorParams}(N_g, N_H) := (4 N_H - 3) N_g^2 + 1$, the Dirac formula $\mathrm{totalDiracFlavorParams}(N_g, N_H) := 2\,\mathrm{quarkFlavorParams}(N_g, N_H)$, the single-Higgs Majorana :refterm[lepton]{#lepton} formula $\mathrm{majoranaLeptonParamsNH1}(N_g) := N_g^2 + N_g$, the single-Higgs total Majorana formula $\mathrm{totalMajoranaFlavorParamsNH1}(N_g) := \mathrm{quarkFlavorParams}(N_g, 1) + \mathrm{majoranaLeptonParamsNH1}(N_g)$, the Euler mixing-angle formula $\mathrm{mixingAngleCount}(N_g) := \lfloor N_g(N_g - 1) / 2 \rfloor$, and the Dirac CP-phase formula $\mathrm{diracCpPhaseCount}(N_g) := \lfloor (N_g - 1)(N_g - 2) / 2 \rfloor$. Over $R$, define the zero-diagonal $3 \times 3$ :refterm[determinant]{#determinant} $\mathrm{det3ZeroDiag}(c_{12}, c_{13}, c_{21}, c_{23}, c_{31}, c_{32}) := c_{12} c_{23} c_{31} + c_{13} c_{32} c_{21}$ \cite{kobayashi-maskawa1973,glashow-iliopoulos-maiani1970,jarlskog1985,weinberg1979}. Then the following algebraic counting, commutator, and determinant identities hold over $R$ and $\mathbb{N}$:

1. *Single-Higgs parameter-counting identities and $N_g = 3$ single-phase threshold.*
   - For every integer $N_g \ge 1$, over $R$ one has

     $$
     2(2 N_g) + N_g(N_g - 1) + (N_g - 1)(N_g - 2) = 2(N_g^2 + 1)
     $$

     and $2(2 N_g) + N_g(N_g - 1) + (N_g - 1)(N_g - 2) + 2(N_g - 1) = 2(N_g^2 + N_g)$; over $\mathbb{N}$, $2 N_g + \mathrm{mixingAngleCount}(N_g) + \mathrm{diracCpPhaseCount}(N_g) = \mathrm{quarkFlavorParams}(N_g, 1)$ and $2 N_g + \mathrm{mixingAngleCount}(N_g) + \mathrm{diracCpPhaseCount}(N_g) + (N_g - 1) = \mathrm{majoranaLeptonParamsNH1}(N_g)$; and

     $$
     \mathrm{diracCpPhaseCount}(N_g) = 0 \iff N_g \in \{1, 2\}, \qquad
     1 \le \mathrm{diracCpPhaseCount}(N_g) \iff 3 \le N_g, \qquad
     \mathrm{diracCpPhaseCount}(N_g) = 1 \iff N_g = 3.
     $$

   - For $N_g = 1, 2, 3, 4, 5$, the triple $\bigl(\mathrm{quarkFlavorParams}(N_g, 1),\, \mathrm{totalDiracFlavorParams}(N_g, 1),\, \mathrm{totalMajoranaFlavorParamsNH1}(N_g)\bigr)$ equals $(2, 4, 4)$, $(5, 10, 11)$, $(10, 20, 22)$, $(17, 34, 37)$, and $(26, 52, 56)$, respectively.
   - At $N_g = 3$, $\mathrm{totalDiracFlavorParams}(3, 1) = 20$, $\mathrm{totalMajoranaFlavorParamsNH1}(3) = 22$, $\mathrm{totalDiracFlavorParams}(3, 2) = 92$, $\mathrm{totalMajoranaFlavorParamsNH1}(3) + 72 = 94$, and $\mathrm{quarkFlavorParams}(3, 2) - \mathrm{quarkFlavorParams}(3, 1) = 36$.

2. *Glashow--Weinberg--Paschos $N_H = 1$ tree-level FCNC absence versus $N_H \ge 2$ parameter explosion and commutator obstruction.*
   - For any $v \in R$ and $M, Y, U_L, U_R, D, Y_{\mathrm{phys}} : \iota \times \iota \to R$ satisfying $M_{ab} = v Y_{ab}$, $\sum_{a, b \in \iota} (U_L)_{ia} M_{ab} (U_R)_{bj} = D_{ij}$, $D_{ij} = 0$ for all $i \ne j$, and $(Y_{\mathrm{phys}})_{ij} = \sum_{a, b \in \iota} (U_L)_{ia} Y_{ab} (U_R)_{bj}$, one has $v (Y_{\mathrm{phys}})_{ij} = 0$ for all $i \ne j$.
   - For all $N_g, N_H \in \mathbb{N}$ with $N_H \ge 1$, any $v_1, v_2 \in R$, $m : \iota \to R$, and $Y_1, Y_2, M, Y_\perp : \iota \times \iota \to R$ satisfying $M_{ij} = v_1 (Y_1)_{ij} + v_2 (Y_2)_{ij}$, $(Y_\perp)_{ij} = -v_2 (Y_1)_{ij} + v_1 (Y_2)_{ij}$, and $M_{ij} = m_i \delta_{ij}$, one has $\mathrm{quarkFlavorParams}(N_g, N_H + 1) = \mathrm{quarkFlavorParams}(N_g, N_H) + 4 N_g^2$, $\mathrm{totalDiracFlavorParams}(N_g, N_H + 1) = \mathrm{totalDiracFlavorParams}(N_g, N_H) + 8 N_g^2$, $\mathrm{quarkFlavorParams}(3, 2) = 46$, $\mathrm{totalDiracFlavorParams}(3, 2) = 92$, and for all $i, j \in \iota$,

     $$
     (m_i - m_j)(Y_\perp)_{ij} = (v_1^2 + v_2^2) \sum_{k \in \iota} \bigl((Y_1)_{ik}(Y_2)_{kj} - (Y_2)_{ik}(Y_1)_{kj}\bigr).
     $$

3. *Jarlskog $3 \times 3$ commutator-determinant factorization, degeneracy vanishing, and $N_g = 2$ versus $N_g = 3$ CP-parity theorem.*
   For all $u_1, u_2, u_3, h_{12}, h_{13}, h_{21}, h_{23}, h_{31}, h_{32} \in R$, set $\mathrm{det}_3 := \mathrm{det3ZeroDiag}\bigl((u_1 - u_2)h_{12},\, (u_1 - u_3)h_{13},\, (u_2 - u_1)h_{21},\, (u_2 - u_3)h_{23},\, (u_3 - u_1)h_{31},\, (u_3 - u_2)h_{32}\bigr)$, let $\mathrm{det}_3^{(-T)}$ be the determinant of the negated transpose entry array, and set $\mathrm{det}_2 := -\bigl((u_1 - u_2)h_{12}\bigr)\bigl((u_2 - u_1)h_{21}\bigr)$ and $\mathrm{det}_2^{(-T)} := -\bigl(-(u_2 - u_1)h_{21}\bigr)\bigl(-(u_1 - u_2)h_{12}\bigr)$. Then:
   - $\mathrm{det}_3 = (u_1 - u_2)(u_2 - u_3)(u_3 - u_1)(h_{12} h_{23} h_{31} - h_{13} h_{32} h_{21})$;
   - if $u_1 = u_2$, $u_2 = u_3$, or $u_3 = u_1$, then $\mathrm{det}_3 = 0$;
   - if $h_{12} = h_{21}$, $h_{23} = h_{32}$, and $h_{31} = h_{13}$, then $\mathrm{det}_3 = 0$;
   - if there exist $d, a_1, a_2, a_3, b_1, b_2, b_3 \in R$ with $h_{ij} = d a_i b_j$ for all six off-diagonal pairs $(i, j)$, then $\mathrm{det}_3 = 0$;
   - $\mathrm{det}_2^{(-T)} = \mathrm{det}_2$ and $\mathrm{det}_2 - \mathrm{det}_2^{(-T)} = 0$ (even under $C \mapsto -C^T$ at $N_g = 2$), whereas $\mathrm{det}_3^{(-T)} = -\mathrm{det}_3$ (odd under $C \mapsto -C^T$ at $N_g = 3$).

*Scope.* The parameter-counting formulas above are entered definitions for fixed $(N_g, N_H)$; this theorem establishes the algebraic identities among those counts, the single- versus two-doublet commutator identities, and the Jarlskog determinant factorization without deriving individual Yukawa eigenvalues, CKM/PMNS angles, or retiring open downstream flavor rows (`F3`, `F9`, `F10`).
