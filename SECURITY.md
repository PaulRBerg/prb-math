# Security

## Reporting

Report suspected security issues privately to Paul Razvan Berg via [Telegram](https://t.me/PaulRBerg).

## Audit History

Some code changed after these reviews. Audits cannot guarantee correctness.

| Auditor | Reviewed Version                                                     | Report                                                                                                                            |
| :------ | :------------------------------------------------------------------- | :-------------------------------------------------------------------------------------------------------------------------------- |
| Certora | [prb-math@v4.0.0](https://github.com/PaulRBerg/prb-math/tree/v4.0.0) | [2023-07-12](https://medium.com/certora/problems-in-solidity-fixed-point-libraries-certora-bug-disclosure-987f504daca4)           |
| Cantina | [prb-math@v3.3.2](https://github.com/PaulRBerg/prb-math/tree/v3.3.2) | [2023-06-08](https://github.com/sablier-labs/audits/blob/6567df3fa42b90663e3e694b1e776c6db337a3f2/v2-core/cantina-2023-06-08.pdf) |

### Cantina

Cantina's June 2023 audit of [Sablier Lockup](https://github.com/sablier-labs/v2-core) included PRBMath v3.3.2. Finding 3.2.3 identified inconsistent
`pow()` results. The fix is in [PR #179](https://github.com/PaulRBerg/prb-math/pull/179).

### Certora

Certora identified gaps in the rounding documentation. [v4.0.1](https://github.com/PaulRBerg/prb-math/releases/tag/v4.0.1) clarifies the rounding
modes.
