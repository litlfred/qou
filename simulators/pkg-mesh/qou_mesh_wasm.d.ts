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
     * `[pre-period, period]` of the orbit from the current state, or empty if not found
     * within `limit` steps.
     */
    cycle(limit: number): Uint32Array;
    /**
     * `[dirichlet, 2 sum a^2 Q]` as residues; they are equal on a symmetric mesh.
     */
    energy_check(): Uint32Array;
    is_empty(): boolean;
    len(): number;
    modulus(): number;
    /**
     * Neighbour lists as a flat JSON array of arrays (for drawing edges).
     */
    neighbours_json(): string;
    /**
     * `kind` is `"grid"` (`cols`, `rows`), `"ribbon"` (`tetrahedra`) or `"slit"`
     * (`cols`, `rows`, `wall_row`, `openings`); `params` is JSON and may set `weight`.
     */
    constructor(modulus: number, kind: string, params: string);
    /**
     * Residues of the discrete quantum pressure, `-1` where undefined.
     */
    pressure(): BigInt64Array;
    /**
     * Multiplicative order of q (the q-spiral period, a Reading), or 0 if q is not a unit.
     */
    q_order(): number;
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

export function qou_mesh_moduli(): Uint32Array;

export function qou_mesh_version(): string;

export type InitInput = RequestInfo | URL | Response | BufferSource | WebAssembly.Module;

export interface InitOutput {
    readonly memory: WebAssembly.Memory;
    readonly __wbg_meshengine_free: (a: number, b: number) => void;
    readonly meshengine_amplitude: (a: number) => [number, number];
    readonly meshengine_cycle: (a: number, b: number) => [number, number];
    readonly meshengine_energy_check: (a: number) => [number, number];
    readonly meshengine_is_empty: (a: number) => number;
    readonly meshengine_len: (a: number) => number;
    readonly meshengine_modulus: (a: number) => number;
    readonly meshengine_neighbours_json: (a: number) => [number, number];
    readonly meshengine_new: (a: number, b: number, c: number, d: number, e: number) => [number, number, number];
    readonly meshengine_pressure: (a: number) => [number, number];
    readonly meshengine_q_order: (a: number) => number;
    readonly meshengine_set_amplitude: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_set_q: (a: number, b: bigint) => number;
    readonly meshengine_set_rule: (a: number, b: number, c: number) => [number, number];
    readonly meshengine_step: (a: number, b: number) => number;
    readonly meshengine_steps: (a: number) => number;
    readonly qou_mesh_moduli: () => [number, number];
    readonly qou_mesh_version: () => [number, number];
    readonly __wbindgen_externrefs: WebAssembly.Table;
    readonly __wbindgen_free: (a: number, b: number, c: number) => void;
    readonly __wbindgen_malloc: (a: number, b: number) => number;
    readonly __wbindgen_realloc: (a: number, b: number, c: number, d: number) => number;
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
