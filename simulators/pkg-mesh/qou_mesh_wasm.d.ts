/* tslint:disable */
/* eslint-disable */

/**
 * A mesh with an amplitude over a chosen finite ring.
 */
export class MeshEngine {
    free(): void;
    [Symbol.dispose](): void;
    /**
     * JSON `{"m2": r, "hbar": r | null, "nu": r | null, "k": k, "levels": n, "tail": b}` for
     * the aether (`m2` is the forced shunt), or `{}` for any other mesh.
     */
    aether_info_json(): string;
    /**
     * Residues of the amplitude.
     */
    amplitude(): Uint32Array;
    /**
     * Current residues along each edge `x -> y` for that potential, as JSON
     * `[[x, y, residue], ...]` with `x < y`.
     */
    currents_json(source: number, sink: number): string;
    /**
     * `[pre-period, period]` of the orbit from the current state, or empty if not found
     * within `limit` steps.
     */
    cycle(limit: number): Uint32Array;
    /**
     * Edge weights as JSON `[[x, y, residue], ...]` with `x < y`.
     */
    edges_json(): string;
    /**
     * `[dirichlet, 2 sum a^2 Q]` as residues; they are equal on a symmetric mesh.
     */
    energy_check(): Uint32Array;
    /**
     * Residues of the field-sum pressure `P = (L + m^2)^{-1} J` of the configuration; empty
     * when `L + m^2` has no unit-pivot inverse in this ring.
     */
    field_sum(): Uint32Array;
    /**
     * The same configuration over the rationals, with q the integer last given to `set_q`:
     * JSON `{"P": ["p/q", ...], "Q": ["p/q" | null, ...]}`, or `{"error": ...}`. Only for the
     * aether with at most 64 levels.
     */
    field_sum_exact_json(): string;
    /**
     * Foster's sum and `2 (|V| - 1)` as residues; empty when the Green function is not found.
     */
    foster(): Uint32Array;
    /**
     * Residues of `(L + m^2) a` for the current amplitude: the sources it would need. For
     * empty aether this is zero in the bulk and non-zero only on the walls.
     */
    implied_sources(): Uint32Array;
    is_empty(): boolean;
    /**
     * Kron-eliminate the last vertex (star-mesh; with a shunt or sources, the Schur complement
     * of `L + m^2` and the effective charges). Returns `false` if the pivot is not a unit.
     * The amplitude loses that vertex.
     */
    kron_step(): boolean;
    len(): number;
    modulus(): number;
    /**
     * Neighbour lists as a flat JSON array of arrays (for drawing edges).
     */
    neighbours_json(): string;
    /**
     * `kind` is `"grid"` (`cols`, `rows`), `"ribbon"` (`tetrahedra`), `"complete"` (`n`),
     * `"bring"` (Bring's map graph, 30 vertices) or `"slit"`
     * (`cols`, `rows`, `wall_row`, `openings`); `params` is JSON and may set `weight`.
     */
    constructor(modulus: number, kind: string, params: string);
    /**
     * What an observer keeping only the first `keep` levels sees: Kron-reduce with the
     * sources and solve. JSON `{"reduced": [...], "full": [...], "agree": bool,
     * "shunt": [...], "charges": [...]}` (residues); `{"error": ...}` when a pivot is not a unit.
     */
    observer_json(keep: number): string;
    /**
     * Potential residues when a unit current enters at `source` and leaves at `sink`
     * (grounded). Empty when the reduced Laplacian has no unit pivot in this ring.
     */
    potential(source: number, sink: number): Uint32Array;
    /**
     * Residues of the discrete quantum pressure, `-1` where undefined.
     */
    pressure(): BigInt64Array;
    /**
     * Multiplicative order of q (the q-spiral period, a Reading), or 0 if q is not a unit.
     */
    q_order(): number;
    /**
     * Effective resistance between `x` and `y`, as JSON
     * `{"residue": n | null, "exact": "p/q" | null}`.
     */
    resistance_json(x: number, y: number): string;
    /**
     * Set every amplitude (values reduced mod N). Resets the step counter.
     */
    set_amplitude(a: BigInt64Array): void;
    /**
     * Set the amplitude to the quantum dimensions `[n + 1]` (empty aether). `false` when q is
     * not a unit. Resets the step counter.
     */
    set_empty_aether(): boolean;
    /**
     * Set the amplitude to the field-sum pressure. `false` when it does not exist here.
     */
    set_field_sum(): boolean;
    /**
     * Set q (reduced mod N). Returns `false` when q is not a unit (the pressure step is then
     * undefined).
     */
    set_q(q: bigint): boolean;
    /**
     * `"pressure"`, `"reemission"` or `"fieldsum"` (relax to the configuration's field-sum
     * pressure at rate `nu_q = hbar_q / 2`).
     */
    set_rule(rule: string): void;
    /**
     * Set the particle sources `J` (values reduced mod N).
     */
    set_sources(j: BigInt64Array): void;
    /**
     * Residues of the shunt to ground at each vertex (the forced aether shunt
     * `[k+1] - (k+1)`, plus `hbar_q` on the last vertex when the tail is kept).
     */
    shunt(): Uint32Array;
    /**
     * Residues of the particle sources `J`.
     */
    sources(): Uint32Array;
    /**
     * Advance `count` steps. Returns the number taken (fewer only if q is not a unit).
     */
    step(count: number): number;
    steps(): number;
}

/**
 * Run a braid word and report the crossing matrix, before and after flipping letter `flip`
 * (`-1` for none), as JSON. `word` is space-separated signed generator indices, 1-based
 * (`1 -2` is sigma_1 sigma_2^{-1}). `gamma` are circulations (residues mod `modulus`) used for
 * twice the mutual helicity; `q` feeds the Hecke crossing projectors.
 */
export function braid_json(strands: number, word: string, flip: number, modulus: number, gamma: BigInt64Array, q: bigint): string;

export function qou_mesh_moduli(): Uint32Array;

export function qou_mesh_version(): string;

export type InitInput = RequestInfo | URL | Response | BufferSource | WebAssembly.Module;

export interface InitOutput {
    readonly memory: WebAssembly.Memory;
    readonly __wbg_meshengine_free: (a: number, b: number) => void;
    readonly braid_json: (a: number, b: number, c: number, d: number, e: number, f: number, g: number, h: bigint) => [number, number];
    readonly meshengine_aether_info_json: (a: number) => [number, number];
    readonly meshengine_amplitude: (a: number) => [number, number];
    readonly meshengine_currents_json: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_cycle: (a: number, b: number) => [number, number];
    readonly meshengine_edges_json: (a: number) => [number, number];
    readonly meshengine_energy_check: (a: number) => [number, number];
    readonly meshengine_field_sum: (a: number) => [number, number];
    readonly meshengine_field_sum_exact_json: (a: number) => [number, number];
    readonly meshengine_foster: (a: number) => [number, number];
    readonly meshengine_implied_sources: (a: number) => [number, number];
    readonly meshengine_is_empty: (a: number) => number;
    readonly meshengine_kron_step: (a: number) => number;
    readonly meshengine_len: (a: number) => number;
    readonly meshengine_modulus: (a: number) => number;
    readonly meshengine_neighbours_json: (a: number) => [number, number];
    readonly meshengine_new: (a: number, b: number, c: number, d: number, e: number) => [number, number, number];
    readonly meshengine_observer_json: (a: number, b: number) => [number, number];
    readonly meshengine_potential: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_pressure: (a: number) => [number, number];
    readonly meshengine_q_order: (a: number) => number;
    readonly meshengine_resistance_json: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_set_amplitude: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_set_empty_aether: (a: number) => number;
    readonly meshengine_set_field_sum: (a: number) => number;
    readonly meshengine_set_q: (a: number, b: bigint) => number;
    readonly meshengine_set_rule: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_set_sources: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_shunt: (a: number) => [number, number];
    readonly meshengine_sources: (a: number) => [number, number];
    readonly meshengine_step: (a: number, b: number) => number;
    readonly meshengine_steps: (a: number) => number;
    readonly qou_mesh_moduli: () => [number, number];
    readonly qou_mesh_version: () => [number, number];
    readonly __wbindgen_externrefs: WebAssembly.Table;
    readonly __wbindgen_malloc: (a: number, b: number) => number;
    readonly __wbindgen_realloc: (a: number, b: number, c: number, d: number) => number;
    readonly __wbindgen_free: (a: number, b: number, c: number) => void;
    readonly __externref_table_dealloc: (a: number) => void;
    readonly __wbindgen_start: () => void;
}

export type SyncInitInput = BufferSource | WebAssembly.Module;

/**
 * Instantiates the given `module`, which can either be bytes or
 * a precompiled `WebAssembly.Module`.
 *
 * @param {{ module: SyncInitInput }} module - Passing `SyncInitInput` directly is deprecated.
 *
 * @returns {InitOutput}
 */
export function initSync(module: { module: SyncInitInput } | SyncInitInput): InitOutput;

/**
 * If `module_or_path` is {RequestInfo} or {URL}, makes a request and
 * for everything else, calls `WebAssembly.instantiate` directly.
 *
 * @param {{ module_or_path: InitInput | Promise<InitInput> }} module_or_path - Passing `InitInput` directly is deprecated.
 *
 * @returns {Promise<InitOutput>}
 */
export default function __wbg_init (module_or_path?: { module_or_path: InitInput | Promise<InitInput> } | InitInput | Promise<InitInput>): Promise<InitOutput>;
