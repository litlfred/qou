| Quantity | :refterm[Proton]{#meqou-standard-model:categorical-proton} anchor $q_0$ (primary) | Muon anchor $q_0^{(\mu)}$ (comparison) |
|---|---:|---:|
| $q$ | ${{ qou.computations.delta-q-decoration.parameters.q0 | precision: 11 }}$ | $1.1099785956$ |
| $h = q - q^{-1}$ | ${{ qou.computations.delta-q-decoration.parameters.h | precision: 8 }}$ | $0.20906032$ |
| $\delta^{\mathrm{top}}_q(T_{2,9}) = q^{9} - q^{-9}$ | ${{ qou.computations.delta-q-decoration.data.alpha_em_identity.delta_q_T29 | precision: 9 }}$ | $2.16660039$ |
| $\delta^{\mathrm{top}}_q(T_{3,5}) = q^{10} - q^{-10}$ | ${{ qou.computations.delta-q-decoration.data.alpha_em_identity.delta_q_T35_B2 | precision: 9 }}$ | $2.48662110$ |
| $h^{2} / [q \cdot \delta^{\mathrm{top}}_q(T_{2,9}) \cdot \delta^{\mathrm{top}}_q(T_{3,5})]$ | ${{ qou.computations.delta-q-decoration.data.alpha_em_identity.alpha_em_definition | precision: 9 | scientific }}$ | $7.30870098 \times 10^{-3}$ |
| $\alpha_{EM} = 1/(q\,[9]_q\,[10]_q)$ | ${{ qou.computations.delta-q-decoration.data.alpha_em_identity.alpha_em_definition | precision: 9 | scientific }}$ | $7.30870098 \times 10^{-3}$ |
| Identity match at fixed $q$ | exact | exact |

*Note.* The primary proton-anchored column ($q_0 = 1.109978582751381\ldots$) matches the base term $q\,[9]_q\,[10]_q = 136.823209$ of [Electromagnetic coupling from the antisymmetric braiding and the torus knots of genus $4$](#meqou-standard-model:prop:em-coupling-projection); the muon-anchored column ($q_0^{(\mu)} = 1.109978595642739\ldots$) is shown for anchor comparison ($7.94 \times 10^{-8}$ relative shift between pins).
