# Library intake: q-Ehrhart, PBW/crystal bases, 3D R, q-deformed tetrahedra (2026-12-04)

Owner upload: litlfred/qou-private commit `d98adc5f6db9`, 13 PDFs under `uploads/`
(owner, 2026-12-04 16:40Z: "lots to ingest and see if applicable for gaps/exposition/prior art").
PDFs stay in qou-private (owner ruling 2026-11-25). Each document is ingested under
`library/<doc-id>/` (structure, sections, candidates, typed blocks, manifest, licence).
The relevance verdict, key results and proposed actions for each are in the source ledger,
`test/attestations/bib-verification/reference/<ref>.attestations.json`.

| Upload | Identity | Reference | Library | Verdict | Bears on |
|---|---|---|---|---|---|
| 1301.1844v2 | Chapoton, q-analogues of Ehrhart polynomials (PEMS 2016) | `chapoton2016` | `arxiv-1301.1844v2` | core | q-ILP Z(q) (PR #11348): Thm 2.1, dilation n ↦ [n]_q via 1+(q−1)[n]_q = q^n |
| 2505.22900v2 | Beck–Kunze, A closer look at Chapoton's q-Ehrhart polynomials | `beck-kunze2025` | `arxiv-2505.22900v2` | core | q-ILP: Thm 2 Brion vertex formula; ILP optimum = λ-maximal vertex term |
| 1704.05621v2 | Kim–Song, Proof of Chapoton's Newton-polygon conjecture (EJC 2018) | `kim-song2018` | `arxiv-1704.05621v2` | supporting | q-ILP if the feasible region is an order polytope (Prop 2.2) |
| math/0305113v3 | Taylor–Woodward, 6j symbols for U_q(sl_2) and non-Euclidean tetrahedra (Selecta 2005) | `taylor-woodward2005` (existing) | `arxiv-math-0305113v3` | core | QTetrahedronAlgebraBridge / Racah-sum integrality: Prop 4.1.1 q-Schulten–Gordon three-term recursion; Thm 9.0.6 real-q hyperbolic (Transcendental only) |
| math/0611399v4 | Costantino, 6j-symbols, hyperbolic structures and the volume conjecture | `costantino2007` | `arxiv-math-0611399v4` | supporting | prior art: 6j growth = 2 Vol(truncated tetrahedron) (Transcendental only) |
| 1001.0586v3 | Chen–Engel–Glotzer, Dense crystalline dimer packings of regular tetrahedra | `chen-engel-glotzer2010` | `arxiv-1001.0586v3` | supporting | Coulomb radius / q-tetrahedra packing (PR #11341): φ = 4000/4671, optimal within a 3-parameter family only |
| 1208.1586v4 | Kuniba–Okado, Tetrahedron and 3D reflection equations from A_q (JPhysA 2012) | `kuniba-okado2012` | `arxiv-1208.1586v4` | core | StarTriangleDuality ↔ tetrahedron equation (eqs. 2.42–2.45); crystal (q=0) R = tropical birational R (eq. 2.32) |
| 1302.6298v3 | Kuniba–Okado–Yamada, PBW bases and quantized algebra of functions (SIGMA 2013) | `kuniba-okado-yamada2013` | `arxiv-1302.6298v3` | core | PBW transition = 3D R (Thm 5, γ = Φ, in Z[q]); KLR canonical-basis filter |
| 1411.7824v1 | Saito, Quantized coordinate rings, PBW-type bases and q-boson algebras | `saito2014-qboson` | `arxiv-1411.7824v1` | supporting | uniform proof of γ = Φ via Kashiwara's q-boson algebra (crystal B(∞)) |
| 1606.01978v2 | Salisbury–Schultze–Tingley, Crystal structure on certain PBW bases | `salisbury-schultze-tingley2017` | `arxiv-1606.01978v2` | supporting | explicit crystal operators (bracketing rule, Thm 4.5) for the KLR filter |
| 1402.2323v1 | Bonzom–Dupuis–Girelli–Livine, Deformed phase space for 3d loop gravity | `bonzom-dupuis-girelli-livine2014` | `arxiv-14022323v1` | supporting | exposition: real q ↔ hyperbolic triangles |
| 1403.7482v1 | Dupuis–Girelli–Livine, Deformed spinor networks for loop gravity | `dupuis-girelli-livine2014` | `arxiv-1403.7482v1` | tangential | none |
| 1501.00855v1 | Charles–Livine, Closure constraints for hyperbolic tetrahedra | `charles-livine2015` | `arxiv-1501.00855v1` | supporting | exposition: hyperbolic q-tetrahedron from closure data |

Notes.
- The intake brief guessed 1001.0586 and 1208.1586 were crystal-base papers and 1501.00855 a q-gravity paper; the table records what the PDFs actually are.
- 1402.2323's PDF carries no arXiv stamp, so `pdf-structure.py` derived the slug `arxiv-14022323v1`.
- Licences are recorded as unknown: export.arxiv.org was refused by the container proxy (2026-12-04).
- Analytic results (6j asymptotics, volumes) are prior art for `QOU/Transcendental/` only; the packing density's global optimality is numerical evidence and must not enter a proof.
- Wanted, not yet uploaded (from the Coulomb-radius thread): Maridi 2025 (arXiv:2509.13750, 2510.10741), Garai 2011 (arXiv:1101.4478), Lam–Pylyavskyy "Electrical networks and Lie theory" (correct id to be found), Galashin–Pylyavskyy (arXiv:1807.03282), Gorbounov–Talalaev (arXiv:1905.03522).
