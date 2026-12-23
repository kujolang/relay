# Relay v1 integration matrix

This matrix separates required local v1 dependencies, optional proven integrations, experimental adapters, and deferred work. A local fixture or stub result is never external-provider certification. Exact immutable candidate pins live in [`release/dependencies.json`](../release/dependencies.json).

| Integration | Candidate identity | v1 classification | Proven Relay v1 boundary | Not claimed |
| --- | --- | --- | --- | --- |
| Kujo | `1.11.0` / `82c79a67849d8b8c1ddf6998df3a64dea2c7aadc` | required and proven locally | interpreter, process-group cancellation, filesystem/integrity primitives, CLI execution | compatibility with arbitrary Kujo revisions |
| AI SDK | `1.3.0` / `d67d9d953dd186834a191df7979dab2d20e9b1cd` | required and proven for fixture/local boundary | bounded OpenAI-compatible requests, streaming normalization, usage and error normalization | provider-independent production certification |
| Agents SDK | `1.1.4` / `616e0c2f017354ffdc0fb00b680d057b3383b4cd` | required and proven locally | bounded tool registry, approval provider, capability-bound tool execution, replay rejection | remote authenticated tool authority |
| Kujo Agents | `62fbc7306fbba9cad265d30a0724b096ba30a60f` | required and proven locally | Chain of Command role catalog loaded by `agents` commands | hosted identity or tenant directory |
| PackWrite | `1.2.0` / `b4d0f9c9df161d71a974bcc68772db409babaf90` | required and proven locally | packet generation, required `MASTER.md`, recursive packet manifest | signed packet authority |
| RunLedger | `1.2.2` / `ec3588e820f0913d7b296687becb6cbf99a2b831` | required and proven locally | start/finish lifecycle receipt and correlation | hosted ledger or custody guarantee |
| ChangeBucket | `1.1.1` / `ee4b86515657396fb0cdb4f3a57985a2134a5aa0` | required and proven locally | bounded change report required for completion | organization-specific change approval |
| Eval | `2.0.0` / `80d22bea12a7f437bd42498cb1efced17d877b9f` | required and proven locally | deterministic acceptance result required for completion | general model-quality certification |
| Watchdog | `2.0.1` / `e53b30e6066c5c621265154d5d75004c97ca10d9` | optional and proven with local server/stub; external proof blocked until approved | mandatory live route, auth posture, request-ID correlation, usage reconciliation, secret-safe evidence | silent bypass, arbitrary provider certification, hosted proxy operation |
| Workcell | `1.3.0` / `189d7ab6e975301a0e5100b65e8ad3fe4a584573` | required exact-candidate release gate | bounded no-network success/failure execution, manifest and receipt verification when rerun | VM isolation, compromised-daemon defense, universal certification |
| Kennel | `1.2.2` / `4d26faebbb6dd783b4d2b6c4782a56d7046ad130` | required release gate | manifest validation and public export declaration | package publication during preparation |
| ShipCheck | `1.0.3` / `ce73cfec4f3c716c1268e15c7f879d1dedd7389c` | required release gate | 16-check repository readiness gate | test, provider, platform, or security certification |
| Concord | `1.0.0` / `d388c951b7ff0e1e03da1cd252ad5b65e25765b9` | experimental | optional artifact-drift review | v1 runtime dependency |
| CaseFile | `1.0.3` / `00a41adc3568251cd5df9512ca637b41661b6792` | experimental | confirmed, integrity-valid failed-run handoff marked CaseFile-compatible | automatic canonical run evidence ownership |
| Redact | unreleased / `67e66c9e780c2a58419bce6e9fd43803bb379c49` | experimental | policy-selected handoff uses Relay's bounded tested redaction filter | stable upstream dependency or complete data classification |
| Spec | `1.0.3` / `ed837f201c6a7778a250e164ff20335496156d16` | experimental | explicit `1.0.0` envelope version negotiation and compatibility fixtures | complete upstream Spec execution semantics |
| Dispatch | `1.4.1` / `8687407503489bf2df166a00fc2b553d556abe81` | experimental | explicit `1.0.0` envelope version negotiation and compatibility fixtures | Dispatch graph execution or hosted orchestration |

## Required evidence boundaries

Required local dependencies are checked for regular non-symlink paths, bounded version output, and optional configured SHA-256 pins by `doctor`. The release workflow checks out immutable revisions as siblings and never depends on an undocumented workstation layout.

The aggregate acceptance suite proves fixture, local Watchdog/stub, policy, worktree, capability, cancellation, repair, schema, and evidence paths. External provider proof is a separate approval-gated procedure in [`live-provider-verification.md`](live-provider-verification.md). Workcell proof is a separate exact-commit container receipt. ShipCheck, Kennel, platform CI, artifact reproducibility, and local tests remain distinct gates; none substitutes for another.

## Deferred post-v1 capabilities

Hosted authenticated tenancy, durable transactional multi-host storage, hosted orchestration, full upstream Spec/Dispatch execution, automatic CaseFile export, universal provider certification, asymmetric signing/custody, unrestricted shell, and autonomous production access are outside the local v1 contract.
