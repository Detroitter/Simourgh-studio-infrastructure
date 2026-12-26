# Simourgh Studio — AI & ComfyUI Infrastructure

This repository documents the studio's local AI-assisted content-creation infrastructure, including ComfyUI, model assets, custom nodes, workflows, environment configuration, and maintenance procedures.

## Goals

- Maintain a reliable, reproducible record of the local AI production environment.
- Track models, custom nodes, versions, installation sources, dependencies, and verification status.
- Document workflows for image generation, video generation, editing, segmentation, depth, audio, and post-processing.
- Automate inventory collection and change detection where practical.
- Support future team onboarding and collaboration.

## Workstation baseline

The following is the currently reported workstation baseline. Revalidate values before treating them as a current machine specification.

| Component | Reported configuration |
|---|---|
| Operating system | Windows 10 Pro |
| CPU | AMD Ryzen 9 9950X |
| Memory | 64 GB RAM |
| GPU | NVIDIA GeForce RTX 4080, 16 GB (user-reported) |
| ComfyUI distribution | ComfyUI Desktop |
| ComfyUI installation | `D:\\Comfy-Desktop\\ComfyUI-Installs\\ComfyUI\\ComfyUI` |
| Shared model directory | `D:\\Comfy-Desktop\\ComfyUI-Shared\\models` |

## Current reported model/component inventory

This is an initial user-reported inventory, not yet a fully audited or independently verified manifest. Installation method, exact model/repository identifiers, versions, file paths, precision, file sizes, checksums, dependencies, and test status remain to be recorded.

| # | Component | Reported production role |
|---:|---|---|
| 1 | Z-Image Turbo | Cinematic keyframes |
| 2 | FLUX.2 Klein 4B | Character and scene continuity |
| 3 | Wan 2.2 TI2V 5B | Main video engine |
| 4 | Qwen-Image-Edit | Continuity corrections |
| 5 | Wan 2.2 I2V A14B | Premium video shots |
| 6 | Chatterbox | Character voices |
| 7 | Kokoro 82M | Narration |
| 8 | ACE-Step 1.5 | Film scoring |
| 9 | SAM 2.1 | Segmentation / rotoscoping |
| 10 | Depth Anything V2 Small | Depth estimation and parallax |
| 11 | Wan 2.2 Fun 5B Control | Controlled video generation |
| 12 | Wan 2.2 Fun A14B Control | Controlled video generation |
| 13 | RelayVSR 2X | Video upscaling |

**Version distinction:** SAM 2.1 is included in the reported inventory. SAM 2.2 has been discussed as a separate pending task and must not be marked installed or verified until confirmed.

## Status vocabulary

Use these statuses separately; they are not interchangeable:

- **Reported** — stated by the operator, not yet checked.
- **Downloaded** — model or package files are present.
- **Installed** — the application or node can locate and load the component.
- **Verified** — version, path, and relevant files have been checked.
- **Tested** — successfully exercised in a representative workflow.

## Repository scope

Store documentation, manifests, scripts, configuration examples, workflow descriptions, test records, and change history here.

Do **not** commit model weights, checkpoints, large generated media, caches, temporary files, credentials, API keys, or private configuration. Keep large assets in their designated local/shared storage and document their identifiers and locations instead.

## Planned documentation structure

The structure will be expanded as the inventory is audited:

- `inventory/` — model and custom-node manifests.
- `workflows/` — workflow documentation and test records.
- `environment/` — ComfyUI, Python, PyTorch, CUDA, and hardware records.
- `scripts/` — PowerShell inventory, validation, and reporting tools.
- `reports/` — generated inventory snapshots and change reports.

## Maintenance approach

1. Capture the actual installed state before changing the environment.
2. Record source, version, precision, file path, size, and verification evidence.
3. Test components in representative workflows.
4. Generate a dated inventory snapshot and review detected changes.
5. Update documentation and the changelog.
6. Commit reviewed documentation and scripts; never upload model weights.

## Initial state

The repository is being initialized. The inventory above is a starting checklist and must be reconciled against the actual ComfyUI installation before it is treated as authoritative.
