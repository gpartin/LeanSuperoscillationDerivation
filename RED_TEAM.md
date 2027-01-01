# Proof stages and red-team review

## Reuse and authority

The accepted owner source has C19Core pinned at
`0604380407f4bf6806e378802ae226bcc0826383` in lake-manifest.json.
It supplies the complex three-component Psi and chi fields, the flat
sixth-power chi-density well, directed exterior-area bonds and direct
chi spring on C19, and the synchronous centered action update. The
canonical constants are chi0 = kappa = 19 and B = 1. The framework lock
SHA-256 is `aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`.
The specification SHA-256 is
`57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33`.

With `G_i = sum_n w_n (W_i - W_{i+n})`, `W_i = chi_i cross Psi_i`,
`H_i = sum_n w_n (chi_i - chi_{i+n})`, and
`S_i = |Psi_i|^2 + |chi_i|^2`, the unchanged base equations are:

```text
Psi''_i = -S_i Psi_i - (2/361)(G_i cross conj(chi_i))
chi''_i = -[|Psi_i|^2 + 3(|chi_i|^2 - 361)^5/19^8] chi_i
          - (2/361)(conj(Psi_i) cross G_i) - 2 H_i
q_next = 2 q_now - q_previous + dt^2 q''_now,  q = (Psi, chi)
```

The accepted owner's exact Lean 4.37.0 lake-manifest.json pins Moshinsky
`b2216108de9c5ab2a741c7a01c9ef967cc22c42e` for detector rounding, Talbot
`1ff10d20360f9b26996eded7651bb37e2ed1c18b` for native carrier-removed
synthesis and the action bridge, Wigner
`7767063a984b5df7571ce3db84440424f0773471` for unit-phase bounds, tick
rounding and the no-alias theorem, and Quantum Speed Limit
`7135d81a17b7de38b225460d8df198ad1e6d0669` for native Parseval.
The transitive Ehrenfest pin is
`2eb46302bfcd9a310312a8da2253eae2bb25d1e1`; Mathlib is
`b19a33db3379b26e9dd8e640ee93c4f0548fca0a`.
These are the accepted owner package revisions, not a claim that all
historical provider snapshots are identical to later LeanPool ports.

The new implication is a superoscillatory witness with independently
certified bandwidth, tick duration and normalization. The older Fresnel,
revival and Wigner theorems do not supply this witness.

## Checks

- The order N is positive and fixed before detector positions and times are
  chosen. Each integer harmonic 2i-N becomes (2i-N)/N in the physical chart.
  An independently proved width condition 2N < L excludes modular aliasing.
- The proof uses both the negative and positive coefficients from the
  binomial expansion. The apparent frequency 2 is verified by comparison
  of the complex profile on a whole window and by alternating resolved
  signs at half cycles.
- The update uses the action-derived native centered roots. The continuum
  quadratic rate is used only to prove that the exact weighted rate stays
  bounded as the grid is refined. The finite-grid drift inequality uses
  the exact centered rate.
- The duration budget is a sufficient lower bound, not an optimal lifetime.
  For fixed order a budget delta is sufficient at integer tick n whenever
  the product of elapsed slow time and the exact weighted rate is at most
  delta. The positive interval contains arbitrarily many committed ticks
  under refinement.
- Normalization follows from native Parseval in each transverse component
  of the actual packet. Normalizing by the local amplitude would erase
  the exponential intensity cost and is not used.
- Claims apply to the free transverse tangent over its homogeneous
  reference and a bounded observation window. The proof establishes no
  nonlinear persistence, interacting electron, extra Fourier mode, or
  spatially uniform superoscillation.

## Generalized frequency extension

- `general_profile_eq_pow` proves that a selectable target frequency is
  prepared from the same legal harmonic band. The native propagation
  remains the exact centered transverse update; a higher native Fourier
  component is never inserted.
- `general_native_superoscillations` supplies one finite preparation and a
  positive committed-tick interval for every fixed detector window and
  requested accuracy. The order is selected before grid refinement.
- `general_power_sandwich` and `general_native_mean_intensity` quantify the
  growing spectral cost and show the same mean intensity is conserved at
  every tick. `general_native_lifetime_intensity` bounds the normalized
  detector response through the whole certified interval.
- The generalized target frequency is a **prepared readout**, not a new
  eigenfrequency, superluminal signal, nonlinear solution, or interaction
  sector. The native result is a free tangent about the documented background.

## Accepted LeanPool source parity

LeanPool PR #1822 merged at
`c46e2914f17c29874ab66722d78abc7f9799d1b2` (January 1, 2027) from
accepted submission head `e472e0dd1bc724f225146e3d1b158b84e8941d9d`.
All nine production modules were compared against owner snapshot
`36323ac9fb434f7b49a30c01b11ef4904e3a318a`. Differences are downstream
namespace imports, port license and module docs, removed diagnostic
`#check` lines, whitespace, and two proof-only tactic refinements:
`general_profile_at_zero` makes the zero-seed equality explicit, and
`band_no_alias` uses a restricted simplification list. No mathematical
statement or definition changed. The existing owner proof source remains
unchanged.

The project's registered challenge declaration is
`Superoscillation.general_intensity_of_error`; the separately listed
end-to-end production result is `Superoscillation.general_native_lifetime_intensity`.
The acceptance verifies formal mathematics in the documented finite-window
prepared free-transverse regime, not unrestricted physical superoscillation.
