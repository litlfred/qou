/* tslint:disable */
/* eslint-disable */

/**
 * A mesh with an amplitude over a chosen finite ring.
 */
export class MeshEngine {
    free(): void;
    [Symbol.dispose](): void;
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
     * Foster's sum and `2 (|V| - 1)` as residues; empty when the Green function is not found.
     */
    foster(): Uint32Array;
    is_empty(): boolean;
    /**
     * Kron-eliminate the last vertex (star-mesh). Returns `false` if its degree is not a unit.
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
     * Set q (reduced mod N). Returns `false` when q is not a unit (the pressure step is then
     * undefined).
     */
    set_q(q: bigint): boolean;
    /**
     * `"pressure"` or `"reemission"`.
     */
    set_rule(rule: string): void;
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
    readonly meshengine_amplitude: (a: number) => [number, number];
    readonly meshengine_currents_json: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_cycle: (a: number, b: number) => [number, number];
    readonly meshengine_edges_json: (a: number) => [number, number];
    readonly meshengine_energy_check: (a: number) => [number, number];
    readonly meshengine_foster: (a: number) => [number, number];
    readonly meshengine_is_empty: (a: number) => number;
    readonly meshengine_kron_step: (a: number) => number;
    readonly meshengine_len: (a: number) => number;
    readonly meshengine_modulus: (a: number) => number;
    readonly meshengine_neighbours_json: (a: number) => [number, number];
    readonly meshengine_new: (a: number, b: number, c: number, d: number, e: number) => [number, number, number];
    readonly meshengine_potential: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_pressure: (a: number) => [number, number];
    readonly meshengine_q_order: (a: number) => number;
    readonly meshengine_resistance_json: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_set_amplitude: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_set_q: (a: number, b: bigint) => number;
    readonly meshengine_set_rule: (a: number, b: number, c: number) => [number, number];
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
